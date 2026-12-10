defmodule ImpostorWeb.RoomLive do
  use ImpostorWeb, :live_view

  alias Impostor.Game.{Engine, Room}
  alias ImpostorWeb.RoomComponents, as: C

  @toast_ms 2500

  # ── Mount ─────────────────────────────────────────────────────────────────

  @impl true
  def mount(%{"code" => raw_code}, _session, socket) do
    code = Impostor.Games.normalize_code(raw_code)

    socket =
      socket
      |> assign(:page_title, code)
      |> assign(:code, code)
      |> assign(:status, :loading)
      |> assign(:s, nil)
      |> assign(:online, [])
      |> assign(:shown, false)
      |> assign(:show_secret, false)
      |> assign(:show_qr, false)
      |> assign(:peek, nil)
      |> assign(:pick, nil)
      |> assign(:confirm_modal, nil)
      |> assign(:drawn, 0)
      |> assign(:toast_ref, nil)
      |> assign(:join_name, socket.assigns.saved_name)

    cond do
      not connected?(socket) ->
        {:ok, socket}

      is_nil(socket.assigns.pid) ->
        # Connected but no identity (should not happen): reload to get one.
        {:ok, socket}

      not Room.exists?(code) ->
        {:ok, assign(socket, :status, :missing)}

      true ->
        {:ok, enter(socket)}
    end
  end

  defp enter(socket) do
    code = socket.assigns.code
    pid = socket.assigns.pid

    case Room.snapshot(code) do
      {:error, :not_found} ->
        assign(socket, :status, :missing)

      %{state: s, online: online} ->
        cond do
          s.kind == :local and s.host_id != pid ->
            socket |> assign(:status, :foreign_local) |> put_room(s, online)

          s.kind == :local or Engine.player?(s, pid) ->
            subscribe(socket, code)
            Room.connect(code, pid, self())
            socket |> assign(:status, :in) |> put_room(s, online)

          s.phase == :lobby ->
            subscribe(socket, code)
            socket |> assign(:status, :joining) |> put_room(s, online)

          true ->
            subscribe(socket, code)
            socket |> assign(:status, :started) |> put_room(s, online)
        end
    end
  end

  defp subscribe(socket, code) do
    if connected?(socket), do: Phoenix.PubSub.subscribe(Impostor.PubSub, Room.topic(code))
  end

  defp put_room(socket, s, online) do
    socket
    |> assign(:s, s)
    |> assign(:online, online)
  end

  # ── Server messages ───────────────────────────────────────────────────────

  @impl true
  def handle_info({:room, %{state: s, online: online}}, socket) do
    prev = socket.assigns.s

    socket =
      socket
      |> put_room(s, online)
      |> maybe_promote()
      |> reset_local_ui(prev, s)
      |> sync_canvas(prev, s)
      |> maybe_vibrate(prev, s)

    {:noreply, socket}
  end

  def handle_info({:clear_toast, ref}, %{assigns: %{toast_ref: ref}} = socket) do
    {:noreply, assign(socket, toast: nil, toast_ref: nil)}
  end

  def handle_info({:clear_toast, _old}, socket), do: {:noreply, socket}

  def handle_info(_msg, socket), do: {:noreply, socket}

  # A joining visitor that has just been added to the room becomes a player.
  defp maybe_promote(%{assigns: %{status: :joining, s: s, pid: pid}} = socket) do
    if Engine.player?(s, pid) do
      Room.connect(socket.assigns.code, pid, self())
      assign(socket, :status, :in)
    else
      if s.phase != :lobby, do: assign(socket, :status, :started), else: socket
    end
  end

  # Room returned to lobby while waiting on the rejoin screen.
  defp maybe_promote(%{assigns: %{status: :started, s: %{phase: :lobby}}} = socket) do
    assign(socket, :status, :joining)
  end

  # Kicked out of the lobby.
  defp maybe_promote(%{assigns: %{status: :in, s: %{kind: :online} = s, pid: pid}} = socket) do
    if Engine.player?(s, pid), do: socket, else: assign(socket, :status, :joining)
  end

  defp maybe_promote(socket), do: socket

  # Private UI state that must not outlive the phase it belongs to.
  defp reset_local_ui(socket, prev, s) do
    cond do
      is_nil(prev) ->
        socket

      prev.phase != s.phase ->
        socket
        |> assign(shown: false, show_secret: false, peek: nil, pick: nil, confirm_modal: nil)

      s.phase == :reveal and s.kind == :local and prev.round.reveal_idx != s.round.reveal_idx ->
        assign(socket, :shown, false)

      true ->
        socket
    end
  end

  defp maybe_vibrate(socket, prev, s) do
    pid = socket.assigns.pid

    my_turn_now? = s.kind == :online and s.phase == :playing and Engine.current_id(s) == pid
    my_turn_before? = prev && prev.phase == :playing && Engine.current_id(prev) == pid

    if my_turn_now? and !my_turn_before?,
      do: push_event(socket, "vibrate", %{pattern: [150, 80, 150]}),
      else: socket
  end

  # ── Canvas sync ───────────────────────────────────────────────────────────

  defp canvas_state(%{assigns: %{s: s, pid: pid}}) do
    cur = Engine.current_id(s)

    can? =
      s.phase == :playing and s.config.mode == :draw and cur != nil and
        (s.kind == :local or cur == pid)

    color = if cur, do: Engine.player(s, cur).color, else: "#ff4f8b"
    %{can: can?, color: color, min_len: Engine.min_stroke_length()}
  end

  defp sync_canvas(socket, prev, s) do
    strokes = if s.round, do: s.round.strokes, else: []
    drawn = socket.assigns.drawn

    socket =
      cond do
        length(strokes) < drawn ->
          socket |> push_event("canvas:clear", %{}) |> assign(:drawn, 0)

        length(strokes) > drawn ->
          socket
          |> push_event("canvas:strokes", %{strokes: Enum.drop(strokes, drawn), reset: false})
          |> assign(:drawn, length(strokes))

        true ->
          socket
      end

    cond do
      (s.round == nil and prev) && prev.round != nil ->
        socket |> push_event("canvas:clear", %{}) |> assign(:drawn, 0)

      s.config.mode == :draw and s.round != nil ->
        push_event(socket, "canvas:state", canvas_state(socket))

      true ->
        socket
    end
  end

  # ── Events ────────────────────────────────────────────────────────────────

  @impl true
  def handle_event("canvas_ready", _params, %{assigns: %{s: %{round: r}}} = socket)
      when r != nil do
    strokes = r.strokes
    reply = %{strokes: strokes, state: canvas_state(socket)}
    {:reply, reply, assign(socket, :drawn, length(strokes))}
  end

  def handle_event("canvas_ready", _params, socket), do: {:reply, %{strokes: []}, socket}

  def handle_event("stroke_too_short", _params, socket) do
    {:noreply, toast(socket, t(socket.assigns.locale, "err.stroke_too_short"))}
  end

  def handle_event("stroke", params, socket) do
    case Room.act(socket.assigns.code, socket.assigns.pid, {:stroke, params}) do
      {:ok, _view} ->
        {:noreply, socket}

      {:error, :stroke_too_short} ->
        {:noreply,
         socket
         |> push_event("canvas:state", canvas_state(socket))
         |> toast(t(socket.assigns.locale, "err.stroke_too_short"))}

      {:error, reason} ->
        {:noreply,
         socket
         |> push_event("canvas:state", canvas_state(socket))
         |> flash_error(reason)}
    end
  end

  def handle_event("claim", %{"id" => target_id}, %{assigns: %{status: st}} = socket)
      when st in [:started, :joining] do
    case Room.claim(socket.assigns.code, target_id, self()) do
      {:ok, %{state: s, online: online}} ->
        player = Engine.player(s, target_id)

        {:noreply,
         socket
         |> assign(:pid, target_id)
         |> assign(:status, :in)
         |> put_room(s, online)
         |> push_event("store", %{pid: target_id, name: player.name})
         |> toast(t(socket.assigns.locale, "rejoin.welcome", name: player.name))}

      {:error, reason} ->
        {:noreply, flash_error(socket, reason)}
    end
  end

  def handle_event("claim", _params, socket), do: {:noreply, socket}

  # Joining
  def handle_event("join", %{"name" => name}, socket) do
    name = String.trim(name)

    if name == "" do
      {:noreply,
       socket
       |> assign(:join_name, name)
       |> push_event("shake", %{id: "join-name"})}
    else
      case Room.join(socket.assigns.code, socket.assigns.pid, name) do
        {:ok, %{state: s, online: online}} ->
          {:noreply,
           socket
           |> push_event("store", %{name: name})
           |> put_room(s, online)
           |> maybe_promote()}

        {:error, reason} ->
          {:noreply, flash_error(socket, reason)}
      end
    end
  end

  def handle_event("join_name", %{"name" => name}, socket),
    do: {:noreply, assign(socket, :join_name, name)}

  # Config
  def handle_event("cfg_set", %{"key" => "mode", "val" => val}, socket)
      when val in ~w(words draw),
      do: {:noreply, act(socket, {:set_config, %{mode: String.to_existing_atom(val)}})}

  def handle_event(
        "cfg_step",
        %{"key" => "players", "delta" => delta},
        %{assigns: %{s: %Engine{} = s}} = socket
      ) do
    case Integer.parse(delta) do
      {d, _} when d > 0 ->
        default_name = t(socket.assigns.locale, "player.default", n: length(s.players) + 1)
        {:noreply, act(socket, {:add_local_player, default_name})}

      {_, _} ->
        last = List.last(s.players)

        if length(s.players) > 3 and last,
          do: {:noreply, act(socket, {:remove, last.id})},
          else: {:noreply, socket}

      :error ->
        {:noreply, socket}
    end
  end

  def handle_event(
        "cfg_step",
        %{"key" => key, "delta" => delta},
        %{assigns: %{s: %Engine{} = s}} = socket
      )
      when key in ~w(impostors max_players strokes) do
    with {d, _} <- Integer.parse(delta) do
      current = Map.fetch!(s.config, String.to_existing_atom(key))
      {:noreply, act(socket, {:set_config, %{String.to_existing_atom(key) => current + d}})}
    else
      _ -> {:noreply, socket}
    end
  end

  def handle_event("cfg_step", _params, socket), do: {:noreply, socket}

  def handle_event("cfg_toggle", %{"key" => key}, %{assigns: %{s: %Engine{} = s}} = socket)
      when key in ~w(hint guess) do
    k = String.to_existing_atom(key)
    {:noreply, act(socket, {:set_config, %{k => not Map.fetch!(s.config, k)}})}
  end

  def handle_event("cfg_toggle", _params, socket), do: {:noreply, socket}

  def handle_event("cat_toggle", %{"id" => id}, %{assigns: %{s: %Engine{} = s}} = socket) do
    cats = s.config.categories
    cats = if id in cats, do: List.delete(cats, id), else: [id | cats]
    {:noreply, act(socket, {:set_config, %{categories: cats}})}
  end

  def handle_event("cat_toggle", _params, socket), do: {:noreply, socket}

  def handle_event("cat_all", _p, socket),
    do: {:noreply, act(socket, {:set_config, %{categories: Impostor.Words.category_ids()}})}

  def handle_event("cat_none", _p, socket),
    do: {:noreply, act(socket, {:set_config, %{categories: []}})}

  # Lobby
  def handle_event("rename", %{"id" => id, "value" => name}, socket),
    do: {:noreply, act(socket, {:rename, id, name})}

  def handle_event("kick", %{"id" => id}, socket), do: {:noreply, act(socket, {:remove, id})}
  def handle_event("take_host", _p, socket), do: {:noreply, act(socket, :take_host)}
  def handle_event("toggle_qr", _p, socket), do: {:noreply, update(socket, :show_qr, &(not &1))}

  def handle_event("copied", _p, socket),
    do: {:noreply, toast(socket, t(socket.assigns.locale, "common.copied"))}

  def handle_event("start", _p, socket), do: {:noreply, act(socket, :start)}

  # Reveal
  def handle_event("show", _p, socket), do: {:noreply, assign(socket, :shown, true)}
  def handle_event("hide", _p, socket), do: {:noreply, assign(socket, :shown, false)}

  def handle_event("ready", _p, socket) do
    {:noreply, socket |> assign(:shown, false) |> act(:ready)}
  end

  def handle_event("reveal_next", _p, socket),
    do: {:noreply, socket |> assign(:shown, false) |> act(:reveal_next)}

  def handle_event("force_play", _p, socket), do: {:noreply, act(socket, :force_play)}

  # Playing
  def handle_event("next_turn", _p, socket), do: {:noreply, act(socket, :next_turn)}
  def handle_event("start_vote", _p, socket), do: {:noreply, act(socket, :start_vote)}

  def handle_event("toggle_secret", _p, socket),
    do: {:noreply, update(socket, :show_secret, &(not &1))}

  def handle_event("peek_open", _p, socket), do: {:noreply, assign(socket, :peek, :pick)}
  def handle_event("peek_close", _p, socket), do: {:noreply, assign(socket, :peek, nil)}

  def handle_event("peek_pick", %{"id" => id}, socket),
    do: {:noreply, assign(socket, :peek, {:ready, id})}

  def handle_event("peek_show", %{"id" => id}, socket),
    do: {:noreply, assign(socket, :peek, {:show, id})}

  # Voting
  def handle_event("vote", %{"id" => id}, socket),
    do: {:noreply, act(socket, {:vote, socket.assigns.pid, id})}

  def handle_event("pick", %{"id" => id}, socket), do: {:noreply, assign(socket, :pick, id)}

  def handle_event("eliminate", _p, %{assigns: %{pick: id}} = socket) when is_binary(id),
    do: {:noreply, socket |> assign(:pick, nil) |> act({:eliminate, id})}

  def handle_event("eliminate", _p, socket), do: {:noreply, socket}
  def handle_event("close_vote", _p, socket), do: {:noreply, act(socket, :close_vote)}

  # Guess
  def handle_event("guess", %{"text" => text}, socket) do
    case Room.act(socket.assigns.code, socket.assigns.pid, {:guess, text}) do
      {:ok, _view} -> {:noreply, socket}
      {:error, :empty_guess} -> {:noreply, push_event(socket, "shake", %{id: "guess-form"})}
      {:error, reason} -> {:noreply, flash_error(socket, reason)}
    end
  end

  def handle_event("skip_guess", _p, socket), do: {:noreply, act(socket, :skip_guess)}

  # Confirm modal
  def handle_event("confirm_open", %{"kind" => "end_game"}, socket),
    do: {:noreply, assign(socket, :confirm_modal, :end_game)}

  def handle_event("confirm_open", %{"kind" => "leave"}, socket),
    do: {:noreply, assign(socket, :confirm_modal, :leave)}

  def handle_event("confirm_close", _p, socket),
    do: {:noreply, assign(socket, :confirm_modal, nil)}

  # Result / end
  def handle_event("continue", _p, socket), do: {:noreply, act(socket, :continue)}

  def handle_event("to_lobby", _p, socket),
    do: {:noreply, socket |> assign(:confirm_modal, nil) |> act(:to_lobby)}

  def handle_event("leave", _p, socket) do
    s = socket.assigns.s

    if (s && s.phase == :lobby) and s.kind == :online and socket.assigns.status == :in do
      Room.act(socket.assigns.code, socket.assigns.pid, {:remove, socket.assigns.pid})
    end

    {:noreply, socket |> assign(:confirm_modal, nil) |> push_navigate(to: ~p"/")}
  end

  # ── Helpers ───────────────────────────────────────────────────────────────

  defp act(socket, action) do
    case Room.act(socket.assigns.code, socket.assigns.pid, action) do
      {:ok, _view} -> socket
      {:error, reason} -> flash_error(socket, reason)
    end
  end

  defp flash_error(socket, reason) do
    key =
      case reason do
        :not_enough_players -> "err.not_enough_players"
        :no_categories -> "err.no_categories"
        :full -> "err.full"
        :started -> "err.started"
        :not_found -> "err.not_found"
        :not_your_turn -> "err.not_your_turn"
        :stroke_too_short -> "err.stroke_too_short"
        :already_online -> "err.already_online"
        _ -> nil
      end

    if key, do: toast(socket, t(socket.assigns.locale, key)), else: socket
  end

  defp toast(socket, text) do
    ref = make_ref()
    Process.send_after(self(), {:clear_toast, ref}, @toast_ms)
    assign(socket, toast: text, toast_ref: ref)
  end

  defp host?(%{s: s, pid: pid}), do: s != nil and s.host_id == pid

  defp room_path(code), do: "/r/" <> code

  # ── Render ────────────────────────────────────────────────────────────────

  @impl true
  def render(assigns) do
    assigns =
      assigns
      |> assign_new(:flash, fn -> %{} end)
      |> assign(:host?, host?(assigns))

    ~H"""
    <Layouts.app flash={@flash} locale={@locale} toast={@toast}>
      <%= case @status do %>
        <% :loading -> %>
          <.simple_message emoji="⏳" text={t(@locale, "common.loading")} />
        <% :missing -> %>
          <.simple_message
            emoji="🕳️"
            text={t(@locale, "room.missing")}
            home={t(@locale, "room.home")}
            locale={@locale}
          />
        <% :foreign_local -> %>
          <.simple_message
            emoji="📱"
            text={t(@locale, "room.foreign_local")}
            home={t(@locale, "room.home")}
            locale={@locale}
          />
        <% :started -> %>
          {rejoin(assigns)}
        <% :joining -> %>
          {joining(assigns)}
        <% :in -> %>
          {game(assigns)}
      <% end %>
    </Layouts.app>
    """
  end

  attr :emoji, :string, required: true
  attr :text, :string, required: true
  attr :home, :string, default: nil
  attr :locale, :string, default: "en"

  defp simple_message(assigns) do
    ~H"""
    <div class="card mt-16 space-y-4 text-center">
      <div class="text-6xl">{@emoji}</div>
      <p class="font-display text-2xl">{@text}</p>
      <.link :if={@home} navigate={~p"/"} class="btn btn-pink">{@home}</.link>
    </div>
    """
  end

  defp topbar(assigns) do
    ~H"""
    <div class="topbar">
      <button
        type="button"
        id="leave-btn"
        class="icon-btn"
        phx-click={if @s.phase == :lobby, do: "leave", else: "confirm_open"}
        phx-value-kind={if @s.phase != :lobby, do: "leave"}
        aria-label={t(@locale, "room.leave")}
      >
        ←
      </button>
      <span class="pill pill-ink font-display text-lg tracking-widest">
        {if @s.kind == :local, do: "📱", else: "🎟️"} {@s.code}
      </span>
      <span class="flex-1"></span>
      <button
        :if={@host? and @s.phase not in [:lobby]}
        type="button"
        id="end-game-btn"
        class="icon-btn"
        phx-click="confirm_open"
        phx-value-kind="end_game"
        aria-label={t(@locale, "room.end")}
        title={t(@locale, "room.end")}
      >
        🏁
      </button>
      <.lang_switcher locale={@locale} />
    </div>
    """
  end

  defp rejoin(assigns) do
    assigns =
      assign(assigns, :offline, Enum.reject(assigns.s.players, &(&1.id in assigns.online)))

    ~H"""
    <div class="topbar justify-between">
      <.link navigate={~p"/"} class="icon-btn">←</.link>
      <span class="pill pill-ink font-display text-lg tracking-widest">🎟️ {@s.code}</span>
      <.lang_switcher locale={@locale} />
    </div>

    <div class="space-y-5">
      <div class="text-center">
        <.mascot
          body="#ffd23f"
          hat="fedora"
          mood={if @offline == [], do: "shock", else: "happy"}
          class="mx-auto w-24 animate-wiggle origin-bottom"
        />
        <h1 class="mt-2 text-4xl">{t(@locale, "rejoin.title")}</h1>
      </div>

      <%= if @offline != [] do %>
        <section class="card space-y-4" id="rejoin-card">
          <p class="text-center font-black">{t(@locale, "rejoin.pick")}</p>
          <div class="grid grid-cols-2 gap-3">
            <button
              :for={p <- @offline}
              type="button"
              id={"claim-#{p.id}"}
              class="vote-tile"
              phx-click="claim"
              phx-value-id={p.id}
            >
              <.avatar player={p} size="lg" />
              <span class="max-w-full truncate text-lg">{p.name}</span>
            </button>
          </div>
        </section>
      <% else %>
        <section class="card space-y-3 text-center" id="rejoin-wait">
          <p class="font-display text-2xl">🚧 {t(@locale, "room.started")}</p>
          <p class="text-sm font-bold opacity-75">{t(@locale, "rejoin.wait_hint")}</p>
        </section>
      <% end %>

      <.link navigate={~p"/"} class="btn btn-white btn-block btn-sm">
        ← {t(@locale, "room.home")}
      </.link>
    </div>
    """
  end

  defp joining(assigns) do
    assigns =
      assign(assigns, :offline, Enum.reject(assigns.s.players, &(&1.id in assigns.online)))

    ~H"""
    <div class="topbar justify-between">
      <.link navigate={~p"/"} class="icon-btn">←</.link>
      <.lang_switcher locale={@locale} />
    </div>

    <div class="space-y-5">
      <div class="text-center">
        <.mascot
          body="#ff4f8b"
          hat="fedora"
          mood="happy"
          class="mx-auto w-24 animate-wiggle origin-bottom"
        />
        <h1 class="mt-2 text-4xl">{t(@locale, "join.title")}</h1>
        <p class="mt-1">
          <span class="pill pill-ink font-display text-xl tracking-widest">🎟️ {@s.code}</span>
        </p>
      </div>

      <section class="card card-flat">
        <p class="label">{t(@locale, "join.here", n: length(@s.players))}</p>
        <div class="flex flex-wrap gap-2">
          <.avatar
            :for={p <- @s.players}
            player={p}
            host={Engine.host?(@s, p.id)}
            off={p.id not in @online}
          />
        </div>
      </section>

      <form
        id="room-join-form"
        phx-submit="join"
        phx-change="join_name"
        class="space-y-4"
        autocomplete="off"
      >
        <section class="card">
          <label class="label" for="join-name">{t(@locale, "home.your_name")}</label>
          <input
            id="join-name"
            name="name"
            type="text"
            class="input"
            maxlength="16"
            value={@join_name}
            placeholder={t(@locale, "home.name_placeholder")}
            phx-hook="Shake"
            autocapitalize="words"
            enterkeyhint="go"
          />
        </section>
        <button type="submit" class="btn btn-pink btn-lg btn-block">🎉 {t(@locale, "join.go")}</button>
      </form>

      <section :if={@offline != []} class="card card-yellow space-y-3" id="lobby-rejoin">
        <p class="text-center font-black">{t(@locale, "rejoin.lobby_pick")}</p>
        <div class="grid grid-cols-2 gap-3">
          <button
            :for={p <- @offline}
            type="button"
            id={"claim-#{p.id}"}
            class="vote-tile"
            phx-click="claim"
            phx-value-id={p.id}
          >
            <.avatar player={p} />
            <span class="max-w-full truncate">{p.name}</span>
          </button>
        </div>
      </section>
    </div>
    """
  end

  defp game(assigns) do
    ~H"""
    <div id="game-root" phx-hook="WakeLock">
      <.topbar s={@s} locale={@locale} host?={@host?} />

      <button
        :if={@s.kind == :online and @s.phase != :lobby and not @host? and @s.host_id not in @online}
        type="button"
        id="take-host-midgame"
        phx-click="take_host"
        class="btn btn-sm btn-block mb-4"
      >
        👑 {t(@locale, "lobby.take_host")}
      </button>

      <%= case @s.phase do %>
        <% :lobby -> %>
          <C.lobby
            s={@s}
            l={@locale}
            me={@pid}
            host?={@host?}
            online={@online}
            show_qr={@show_qr}
            url={room_path(@s.code)}
          />
        <% :reveal -> %>
          <%= if @s.kind == :local do %>
            <C.reveal_local s={@s} l={@locale} shown={@shown} />
          <% else %>
            <C.reveal_online
              s={@s}
              l={@locale}
              me={@pid}
              host?={@host?}
              online={@online}
              shown={@shown}
            />
          <% end %>
        <% :playing -> %>
          <C.playing
            s={@s}
            l={@locale}
            me={@pid}
            host?={@host?}
            online={@online}
            show_secret={@show_secret}
          />
          <C.peek_modal :if={@peek} s={@s} l={@locale} peek={@peek} />
        <% :voting -> %>
          <C.voting s={@s} l={@locale} me={@pid} host?={@host?} online={@online} pick={@pick} />
        <% :guess -> %>
          <C.guess s={@s} l={@locale} me={@pid} host?={@host?} />
        <% :result -> %>
          <C.result s={@s} l={@locale} host?={@host?} />
        <% :ended -> %>
          <C.ended s={@s} l={@locale} me={@pid} host?={@host?} />
      <% end %>

      <C.confirm_modal :if={@confirm_modal} kind={@confirm_modal} l={@locale} />
    </div>
    """
  end
end
