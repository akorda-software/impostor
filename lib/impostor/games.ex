defmodule Impostor.Games do
  @moduledoc "Public API to create and find rooms. Everything is kept in memory."

  alias Impostor.Game.{Engine, Room}

  @alphabet ~c"BCDFGHJKLMNPQRSTVWXZ"
  @code_len 4

  @doc """
  Creates a room. `kind` is `:online` or `:local`. `host_id` is the player id
  (online) or the device id (local). Online rooms need the host's `name`;
  local rooms receive the default player `names`.
  """
  def create(kind, host_id, opts \\ []) do
    code = unique_code()
    state = Engine.new(code, kind, host_id)

    state =
      case kind do
        :online ->
          {:ok, s} = Engine.add_player(state, host_id, Keyword.get(opts, :name, ""))
          s

        :local ->
          Enum.reduce(Keyword.get(opts, :names, []), state, fn name, acc ->
            {:ok, s} =
              Engine.add_player(
                acc,
                "p" <> Integer.to_string(:erlang.unique_integer([:positive])),
                name
              )

            s
          end)
      end

    case DynamicSupervisor.start_child(Impostor.RoomSupervisor, {Room, {code, state}}) do
      {:ok, _pid} -> {:ok, code}
      {:error, _} = err -> err
    end
  end

  @doc "Normalizes what a user typed into a room code."
  def normalize_code(code) when is_binary(code) do
    code |> String.upcase() |> String.replace(~r/[^A-Z0-9]/, "") |> String.slice(0, @code_len)
  end

  def normalize_code(_), do: ""

  def exists?(code), do: Room.exists?(code)

  defp unique_code do
    code = for _ <- 1..@code_len, into: "", do: <<Enum.random(@alphabet)>>
    if Room.exists?(code), do: unique_code(), else: code
  end
end
