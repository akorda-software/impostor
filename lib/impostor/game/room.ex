defmodule Impostor.Game.Room do
  @moduledoc """
  One process per room. It owns the `Impostor.Game.Engine` state, tracks which
  players are connected (by monitoring their LiveView processes) and broadcasts
  every change on PubSub topic `"room:CODE"` as `{:room, %{state: state, online: ids}}`.
  Everything lives in memory: when the process dies the room is gone.
  """

  use GenServer, restart: :temporary

  alias Impostor.Game.Engine

  @idle_check :timer.minutes(10)
  @idle_limit :timer.hours(2)

  def start_link({code, state}) do
    GenServer.start_link(__MODULE__, {code, state}, name: via(code))
  end

  def via(code), do: {:via, Registry, {Impostor.Registry, code}}

  def topic(code), do: "room:" <> code

  def exists?(code), do: Registry.lookup(Impostor.Registry, code) != []

  def snapshot(code), do: call(code, :snapshot)

  @doc "Registers `pid` (a LiveView) as a connection of `player_id`."
  def connect(code, player_id, pid), do: call(code, {:connect, player_id, pid})

  @doc "Reclaims a currently disconnected player's seat in an online room."
  def claim(code, player_id, pid), do: call(code, {:claim, player_id, pid})

  def join(code, player_id, name), do: call(code, {:join, player_id, name})

  def act(code, actor, action), do: call(code, {:act, actor, action})

  defp call(code, msg) do
    GenServer.call(via(code), msg)
  catch
    :exit, {:noproc, _} -> {:error, :not_found}
    :exit, {:normal, _} -> {:error, :not_found}
  end

  # ── Server ────────────────────────────────────────────────────────────────

  @impl true
  def init({code, state}) do
    Process.send_after(self(), :idle_check, @idle_check)

    {:ok,
     %{
       code: code,
       game: state,
       # player_id (or host device id) => number of live connections
       conns: %{},
       # monitor ref => {id, pid}
       refs: %{},
       touched: now()
     }}
  end

  @impl true
  def handle_call(:snapshot, _from, st), do: {:reply, view(st), st}

  def handle_call({:connect, id, pid}, _from, st) do
    st = monitor_conn(st, id, pid)
    st = settle(st)
    broadcast(st)
    {:reply, view(st), st}
  end

  def handle_call({:claim, id, pid}, _from, st) do
    cond do
      st.game.kind != :online or not Engine.player?(st.game, id) ->
        {:reply, {:error, :not_found}, st}

      Map.has_key?(st.conns, id) ->
        {:reply, {:error, :already_online}, st}

      true ->
        st = st |> monitor_conn(id, pid) |> settle()
        broadcast(st)
        {:reply, {:ok, view(st)}, st}
    end
  end

  def handle_call({:join, id, name}, _from, st) do
    case Engine.add_player(st.game, id, name) do
      {:ok, game} ->
        st = touch(%{st | game: game})
        broadcast(st)
        {:reply, {:ok, view(st)}, st}

      {:error, _} = err ->
        {:reply, err, st}
    end
  end

  def handle_call({:act, actor, action}, _from, st) do
    case Engine.apply_action(st.game, actor, action) do
      {:ok, game} ->
        st =
          %{st | game: game}
          |> prune_removed_conns()
          |> touch()
          |> settle()

        broadcast(st)
        {:reply, {:ok, view(st)}, st}

      {:error, _} = err ->
        {:reply, err, st}
    end
  end

  @impl true
  def handle_info({:DOWN, ref, :process, _pid, _reason}, st) do
    case Map.pop(st.refs, ref) do
      {nil, _} ->
        {:noreply, st}

      {{id, _pid}, refs} ->
        conns = dec_conn(st.conns, id)
        st = settle(%{st | refs: refs, conns: conns})
        broadcast(st)
        {:noreply, st}
    end
  end

  def handle_info(:idle_check, st) do
    if map_size(st.conns) == 0 and now() - st.touched > @idle_limit do
      {:stop, :normal, st}
    else
      Process.send_after(self(), :idle_check, @idle_check)
      {:noreply, st}
    end
  end

  # ── Helpers ───────────────────────────────────────────────────────────────

  defp monitor_conn(st, id, pid) do
    already? =
      Enum.any?(st.refs, fn {_ref, {existing_id, existing_pid}} ->
        existing_id == id and existing_pid == pid
      end)

    if already? do
      touch(st)
    else
      ref = Process.monitor(pid)

      %{
        st
        | conns: Map.update(st.conns, id, 1, &(&1 + 1)),
          refs: Map.put(st.refs, ref, {id, pid}),
          touched: now()
      }
    end
  end

  defp prune_removed_conns(%{game: %{kind: :online} = game} = st) do
    valid = MapSet.new(Enum.map(game.players, & &1.id))

    {keep_refs, drop_refs} =
      Enum.split_with(st.refs, fn {_ref, {id, _pid}} -> MapSet.member?(valid, id) end)

    for {ref, _} <- drop_refs, do: Process.demonitor(ref, [:flush])

    conns =
      Enum.reduce(drop_refs, st.conns, fn {_ref, {id, _pid}}, acc -> dec_conn(acc, id) end)

    %{st | refs: Map.new(keep_refs), conns: conns}
  end

  defp prune_removed_conns(st), do: st

  defp dec_conn(conns, id) do
    case Map.get(conns, id, 1) do
      n when n <= 1 -> Map.delete(conns, id)
      n -> Map.put(conns, id, n - 1)
    end
  end

  defp settle(st) do
    %{st | game: Engine.settle(st.game, online_ids(st))}
  end

  defp touch(st), do: %{st | touched: now()}

  defp now, do: System.monotonic_time(:millisecond)

  defp online_ids(st), do: Map.keys(st.conns)

  defp view(st), do: %{state: st.game, online: online_ids(st)}

  defp broadcast(st) do
    Phoenix.PubSub.broadcast(Impostor.PubSub, topic(st.code), {:room, view(st)})
  end
end
