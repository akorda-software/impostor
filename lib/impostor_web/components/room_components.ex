defmodule ImpostorWeb.RoomComponents do
  @moduledoc "Function components for every screen of a room (one per game phase)."
  use ImpostorWeb, :html

  alias Impostor.Game.Engine
  alias Impostor.Words

  # ── Small building blocks ────────────────────────────────────────────────

  attr :label, :string, required: true
  attr :value, :integer, required: true
  attr :key, :string, required: true
  attr :min, :integer, default: 1
  attr :max, :integer, required: true
  attr :editable, :boolean, default: true
  attr :hint, :string, default: nil

  def stepper(assigns) do
    ~H"""
    <div class="flex items-center justify-between gap-3 py-1">
      <div>
        <span class="block font-black">{@label}</span>
        <span :if={@hint} class="block text-sm opacity-60">{@hint}</span>
      </div>
      <div class="stepper">
        <button
          type="button"
          class="icon-btn"
          phx-click="cfg_step"
          phx-value-key={@key}
          phx-value-delta="-1"
          disabled={not @editable or @value <= @min}
          aria-label="−"
        >
          −
        </button>
        <span class="val">{@value}</span>
        <button
          type="button"
          class="icon-btn"
          phx-click="cfg_step"
          phx-value-key={@key}
          phx-value-delta="1"
          disabled={not @editable or @value >= @max}
          aria-label="+"
        >
          +
        </button>
      </div>
    </div>
    """
  end

  attr :label, :string, required: true
  attr :desc, :string, default: nil
  attr :key, :string, required: true
  attr :on, :boolean, required: true
  attr :editable, :boolean, default: true

  def toggle(assigns) do
    ~H"""
    <button
      type="button"
      class="row-toggle"
      phx-click="cfg_toggle"
      phx-value-key={@key}
      disabled={not @editable}
      aria-pressed={to_string(@on)}
    >
      <span>
        <span class="block font-black">{@label}</span>
        <span :if={@desc} class="block text-sm font-bold opacity-60">{@desc}</span>
      </span>
      <span class="switch" data-on={to_string(@on)}></span>
    </button>
    """
  end

  attr :player, :map, required: true
  attr :me, :boolean, default: false
  attr :host, :boolean, default: false
  attr :off, :boolean, default: false
  attr :dead, :boolean, default: false
  attr :turn, :boolean, default: false
  slot :inner_block
  slot :action

  def player_row(assigns) do
    ~H"""
    <div class="player-row" data-me={to_string(@me)} data-dead={to_string(@dead)}>
      <.avatar player={@player} size="sm" off={@off} host={@host} turn={@turn} />
      <span class="name">{@player.name}</span>
      {render_slot(@inner_block)}
      {render_slot(@action)}
    </div>
    """
  end

  attr :l, :string, required: true
  attr :secret, :map, required: true
  attr :class, :string, default: nil

  @doc "The private card with the player's role and word."
  def secret_card(%{secret: %{role: :impostor}} = assigns) do
    ~H"""
    <div class={["secret secret-impostor", @class]}>
      <.mascot body="#ffffff" hat="bowler" mood="sly" question class="w-24" />
      <h2 class="text-4xl leading-none">{t(@l, "secret.impostor")}</h2>
      <p class="text-lg font-black opacity-95">{t(@l, "secret.impostor_hint")}</p>
      <p :if={@secret.category} class="pill text-ink">
        {Words.category_emoji(@secret.category)} {t(@l, "secret.category")}: {Words.category_name(
          @secret.category,
          @l
        )}
      </p>
    </div>
    """
  end

  def secret_card(assigns) do
    ~H"""
    <div class={["secret secret-crew", @class]}>
      <p class="pill">{t(@l, "secret.crew")}</p>
      <p class="text-sm font-black uppercase tracking-widest opacity-60">{t(@l, "secret.word")}</p>
      <div class="word">{@secret.word}</div>
      <p :if={@secret.category} class="pill">
        {Words.category_emoji(@secret.category)} {t(@l, "secret.category")}: {Words.category_name(
          @secret.category,
          @l
        )}
      </p>
    </div>
    """
  end

  attr :id, :string, default: "canvas"

  def drawing_canvas(assigns) do
    ~H"""
    <div id={@id} class="canvas-box" phx-hook="Canvas" phx-update="ignore" data-can="false">
      <canvas></canvas>
    </div>
    """
  end

  defp cat_label(id, l), do: "#{Words.category_emoji(id)} #{Words.category_name(id, l)}"

  defp name_of(s, id) do
    case Engine.player(s, id) do
      nil -> "?"
      p -> p.name
    end
  end

  # ── Lobby ────────────────────────────────────────────────────────────────

  attr :s, :map, required: true
  attr :l, :string, required: true
  attr :me, :string, required: true
  attr :host?, :boolean, required: true
  attr :online, :list, required: true
  attr :show_qr, :boolean, default: false
  attr :url, :string, required: true

  def lobby(assigns) do
    assigns = assign(assigns, :count, length(assigns.s.players))

    ~H"""
    <div class="space-y-5">
      <%!-- Invite --%>
      <section :if={@s.kind == :online} class="space-y-3">
        <button
          type="button"
          id="copy-code"
          class="ticket"
          phx-hook="Share"
          data-url={@url}
          data-native="false"
          aria-label={t(@l, "lobby.copy")}
        >
          <span class="label m-0 text-center">{t(@l, "lobby.code")}</span>
          <span class="code block">{@s.code}</span>
          <span class="text-sm font-bold opacity-70">{t(@l, "lobby.tap_copy")}</span>
        </button>

        <div class="grid grid-cols-2 gap-3">
          <button
            type="button"
            id="share-link"
            class="btn btn-mint btn-sm"
            phx-hook="Share"
            data-url={@url}
            data-native="true"
            data-text={t(@l, "lobby.share_text", code: @s.code)}
          >
            🔗 {t(@l, "lobby.share")}
          </button>
          <button type="button" class="btn btn-white btn-sm" phx-click="toggle_qr">
            ▦ {t(@l, "lobby.qr")}
          </button>
        </div>

        <div :if={@show_qr} class="flex justify-center reveal-pop">
          <.qr text={absolute(@url)} class="w-52" />
        </div>
      </section>

      <%!-- Players --%>
      <section class="card">
        <div class="mb-3 flex items-center justify-between">
          <h2 class="text-2xl">
            👥 {t(@l, "lobby.players")}
            <span class="opacity-50">
              {@count}<span :if={@s.kind == :online}>/{@s.config.max_players}</span>
            </span>
          </h2>
          <div :if={@s.kind == :local} class="stepper">
            <button
              type="button"
              class="icon-btn"
              phx-click="cfg_step"
              phx-value-key="players"
              phx-value-delta="-1"
              disabled={@count <= 3}
              aria-label="−"
            >
              −
            </button>
            <span class="val">{@count}</span>
            <button
              type="button"
              class="icon-btn"
              phx-click="cfg_step"
              phx-value-key="players"
              phx-value-delta="1"
              disabled={@count >= 20}
              aria-label="+"
            >
              +
            </button>
          </div>
        </div>

        <div class="space-y-2">
          <%= for p <- @s.players do %>
            <%= if @s.kind == :local do %>
              <div class="player-row">
                <.avatar player={p} size="sm" />
                <input
                  type="text"
                  class="input !min-h-0 flex-1 !border-2 !py-1"
                  id={"name-#{p.id}"}
                  value={p.name}
                  maxlength="16"
                  phx-blur="rename"
                  phx-value-id={p.id}
                  enterkeyhint="done"
                  aria-label={t(@l, "lobby.name")}
                />
              </div>
            <% else %>
              <.player_row
                player={p}
                me={p.id == @me}
                host={Engine.host?(@s, p.id)}
                off={p.id not in @online}
              >
                <span :if={p.id == @me} class="pill">{t(@l, "lobby.you")}</span>
                <:action>
                  <button
                    :if={@host? and p.id != @me}
                    type="button"
                    class="icon-btn !h-9 !w-9"
                    phx-click="kick"
                    phx-value-id={p.id}
                    aria-label={t(@l, "lobby.kick")}
                  >
                    ✕
                  </button>
                </:action>
              </.player_row>
            <% end %>
          <% end %>
        </div>

        <p :if={@s.kind == :online and @count < 3} class="mt-3 text-center text-sm opacity-60">
          {t(@l, "lobby.need_players", n: 3 - @count)}
        </p>
      </section>

      <.config_panel s={@s} l={@l} editable={@host?} />

      <section class="space-y-3">
        <button
          :if={@host?}
          type="button"
          phx-click="start"
          class="btn btn-pink btn-lg btn-block"
          disabled={@count < 3}
        >
          🚀 {t(@l, "lobby.start")}
        </button>

        <p
          :if={!@host?}
          class="card card-flat animate-wiggle text-center text-lg [animation-duration:3s]"
        >
          ⏳ {t(@l, "lobby.waiting_host", name: name_of(@s, @s.host_id))}
        </p>

        <button
          :if={!@host? and @s.host_id not in @online}
          type="button"
          phx-click="take_host"
          class="btn btn-white btn-block btn-sm"
        >
          👑 {t(@l, "lobby.take_host")}
        </button>

        <p
          :if={@host? and Engine.effective_impostors(@s) < @s.config.impostors}
          class="text-center text-sm opacity-70"
        >
          ⚠️ {t(@l, "lobby.impostors_reduced", n: Engine.effective_impostors(@s))}
        </p>
      </section>
    </div>
    """
  end

  defp absolute(path), do: ImpostorWeb.Endpoint.url() <> path

  attr :s, :map, required: true
  attr :l, :string, required: true
  attr :editable, :boolean, default: true

  def config_panel(assigns) do
    c = assigns.s.config

    assigns =
      assigns
      |> assign(:c, c)
      |> assign(:limit, Engine.impostor_limit(assigns.s))
      |> assign(:cats, Words.categories())

    ~H"""
    <section class="card">
      <h2 class="mb-3 text-2xl">🎛️ {t(@l, "cfg.title")}</h2>

      <div class="seg" role="group" aria-label={t(@l, "cfg.mode")}>
        <button
          type="button"
          phx-click="cfg_set"
          phx-value-key="mode"
          phx-value-val="words"
          aria-pressed={to_string(@c.mode == :words)}
          disabled={not @editable}
        >
          <span class="em">🗣️</span>{t(@l, "cfg.mode_words")}
        </button>
        <button
          type="button"
          phx-click="cfg_set"
          phx-value-key="mode"
          phx-value-val="draw"
          aria-pressed={to_string(@c.mode == :draw)}
          disabled={not @editable}
        >
          <span class="em">🎨</span>{t(@l, "cfg.mode_draw")}
        </button>
      </div>
      <p class="mt-2 text-sm opacity-65">
        {t(@l, if(@c.mode == :draw, do: "cfg.mode_draw_desc", else: "cfg.mode_words_desc"))}
      </p>

      <hr class="divider" />

      <.stepper
        label={t(@l, "cfg.impostors")}
        key="impostors"
        value={@c.impostors}
        min={1}
        max={@limit}
        editable={@editable}
      />
      <.stepper
        :if={@s.kind == :online}
        label={t(@l, "cfg.max_players")}
        key="max_players"
        value={@c.max_players}
        min={max(3, length(@s.players))}
        max={20}
        editable={@editable}
      />
      <.stepper
        :if={@c.mode == :draw}
        label={t(@l, "cfg.strokes")}
        hint={t(@l, "cfg.strokes_hint")}
        key="strokes"
        value={@c.strokes}
        min={1}
        max={3}
        editable={@editable}
      />

      <hr class="divider" />

      <.toggle
        label={t(@l, "cfg.hint")}
        desc={t(@l, "cfg.hint_desc")}
        key="hint"
        on={@c.hint}
        editable={@editable}
      />
      <.toggle
        label={t(@l, "cfg.guess")}
        desc={t(@l, "cfg.guess_desc")}
        key="guess"
        on={@c.guess}
        editable={@editable}
      />

      <hr class="divider" />

      <details class="group">
        <summary class="flex cursor-pointer items-center justify-between font-black">
          <span>📚 {t(@l, "cfg.categories")} ({length(@c.categories)}/{length(@cats)})</span>
          <span class="text-sm transition group-open:rotate-180">▾</span>
        </summary>
        <div class="mt-3 flex flex-wrap gap-2">
          <button
            :for={cat <- @cats}
            type="button"
            class="chip"
            phx-click="cat_toggle"
            phx-value-id={cat.id}
            data-on={to_string(cat.id in @c.categories)}
            disabled={not @editable}
          >
            {cat.emoji} {Words.category_name(cat.id, @l)}
          </button>
        </div>
        <div :if={@editable} class="mt-3 flex gap-2">
          <button type="button" class="btn btn-white btn-sm" phx-click="cat_all">
            {t(@l, "cfg.all")}
          </button>
          <button type="button" class="btn btn-white btn-sm" phx-click="cat_none">
            {t(@l, "cfg.none")}
          </button>
        </div>
      </details>
    </section>
    """
  end

  # ── Reveal ───────────────────────────────────────────────────────────────

  attr :s, :map, required: true
  attr :l, :string, required: true
  attr :me, :string, required: true
  attr :host?, :boolean, required: true
  attr :online, :list, required: true
  attr :shown, :boolean, required: true

  def reveal_online(assigns) do
    r = assigns.s.round
    secret = Engine.secret(assigns.s, assigns.me, assigns.l)

    assigns =
      assigns
      |> assign(:secret, secret)
      |> assign(:ready?, assigns.me in r.ready)
      |> assign(
        :ready_count,
        Enum.count(r.ready, &(&1 in Enum.map(assigns.s.players, fn p -> p.id end)))
      )

    ~H"""
    <div class="space-y-5">
      <h2 class="text-center text-3xl">🤫 {t(@l, "reveal.title")}</h2>

      <%= if @shown do %>
        <.secret_card l={@l} secret={@secret} />
        <p class="text-center text-sm opacity-65">{t(@l, "reveal.keep_secret")}</p>
        <div class="grid gap-3">
          <button :if={!@ready?} type="button" phx-click="ready" class="btn btn-mint btn-lg btn-block">
            ✅ {t(@l, "reveal.got_it")}
          </button>
          <button type="button" phx-click="hide" class="btn btn-white btn-block btn-sm">
            🙈 {t(@l, "reveal.hide")}
          </button>
        </div>
      <% else %>
        <button type="button" phx-click="show" class="secret secret-hidden w-full">
          <span class="text-7xl animate-float">👀</span>
          <span class="font-display text-3xl">{t(@l, "reveal.tap")}</span>
          <span class="text-sm font-bold opacity-80">{t(@l, "reveal.nobody_looks")}</span>
        </button>
      <% end %>

      <section class="card card-flat">
        <div class="mb-2 flex items-center justify-between">
          <span class="font-black">{t(@l, "reveal.waiting")}</span>
          <span class="pill">{@ready_count}/{length(@s.players)}</span>
        </div>
        <div class="flex flex-wrap gap-2">
          <span :for={p <- @s.players} class="relative" title={p.name}>
            <.avatar player={p} off={p.id not in @s.round.ready} />
            <span :if={p.id in @s.round.ready} class="absolute -right-1 -top-1 text-sm">✅</span>
          </span>
        </div>
      </section>

      <button :if={@host?} type="button" phx-click="force_play" class="btn btn-white btn-block btn-sm">
        ⏩ {t(@l, "reveal.start_anyway")}
      </button>
    </div>
    """
  end

  attr :s, :map, required: true
  attr :l, :string, required: true
  attr :shown, :boolean, required: true

  def reveal_local(assigns) do
    r = assigns.s.round
    id = Enum.at(r.order, r.reveal_idx)
    player = Engine.player(assigns.s, id)
    last? = r.reveal_idx + 1 >= length(r.order)

    assigns =
      assigns
      |> assign(:player, player)
      |> assign(:secret, Engine.secret(assigns.s, id, assigns.l))
      |> assign(:last?, last?)
      |> assign(:idx, r.reveal_idx + 1)
      |> assign(:total, length(r.order))

    ~H"""
    <div class="space-y-5">
      <div class="flex items-center justify-between">
        <h2 class="text-2xl">🤫 {t(@l, "reveal.title")}</h2>
        <span class="pill">{@idx}/{@total}</span>
      </div>

      <%= if @shown do %>
        <.secret_card l={@l} secret={@secret} />
        <p class="text-center text-sm opacity-65">{t(@l, "reveal.keep_secret_local")}</p>
        <button type="button" phx-click="reveal_next" class="btn btn-mint btn-lg btn-block">
          {if @last?, do: "🚀 " <> t(@l, "reveal.start_game"), else: "🙈 " <> t(@l, "reveal.hide_pass")}
        </button>
      <% else %>
        <div class="card card-yellow space-y-4 py-8 text-center reveal-pop">
          <p class="font-black uppercase tracking-widest opacity-70">{t(@l, "reveal.pass_to")}</p>
          <div class="flex justify-center"><.avatar player={@player} size="xl" /></div>
          <p class="font-display text-4xl leading-none">{@player.name}</p>
        </div>
        <button type="button" phx-click="show" class="btn btn-pink btn-lg btn-block">
          👀 {t(@l, "reveal.i_am", name: @player.name)}
        </button>
      <% end %>
    </div>
    """
  end

  # ── Playing ──────────────────────────────────────────────────────────────

  attr :s, :map, required: true
  attr :l, :string, required: true
  attr :me, :string, required: true
  attr :host?, :boolean, required: true
  attr :online, :list, required: true
  attr :show_secret, :boolean, default: false

  def playing(assigns) do
    s = assigns.s
    r = s.round
    cur = Engine.current_id(s)
    cur_player = Engine.player(s, cur)
    my_turn? = if s.kind == :local, do: true, else: cur == assigns.me

    assigns =
      assigns
      |> assign(:cur, cur)
      |> assign(:cur_player, cur_player)
      |> assign(:my_turn?, my_turn?)
      |> assign(:draw?, s.config.mode == :draw)
      |> assign(:alive?, s.kind == :local or assigns.me in r.alive)
      |> assign(:first_round?, r.out == [])
      |> assign(:secret, if(s.kind == :online, do: Engine.secret(s, assigns.me, assigns.l)))

    ~H"""
    <div class="space-y-4">
      <%!-- Turn banner --%>
      <section
        class={[
          "card card-flat flex items-center gap-3",
          @my_turn? && @s.kind == :online && "card-yellow"
        ]}
        id="turn-banner"
      >
        <.avatar player={@cur_player} size="lg" turn={true} />
        <div class="min-w-0 flex-1">
          <p class="text-sm font-black uppercase tracking-widest opacity-60">
            <%= cond do %>
              <% @draw? -> %>
                {t(@l, "play.draw_turn")}
              <% @first_round? and @s.round.turns_taken == 0 -> %>
                {t(@l, "play.starts")}
              <% true -> %>
                {t(@l, "play.turn")}
            <% end %>
          </p>
          <p class="truncate font-display text-3xl leading-tight">
            {@cur_player.name}
            <span :if={@s.kind == :online and @cur == @me}>({t(@l, "lobby.you")})</span>
          </p>
          <p :if={@s.kind == :local} class="text-sm opacity-70">
            📱 {t(@l, "play.pass_phone", name: @cur_player.name)}
          </p>
        </div>
      </section>

      <%!-- Drawing mode canvas --%>
      <div :if={@draw?} class="space-y-3">
        <.drawing_canvas />
        <p :if={@s.kind == :online and @cur == @me} class="text-center font-black text-pink">
          ✏️ {t(@l, "play.your_stroke")}
        </p>
        <p :if={@s.kind == :local} class="text-center text-sm font-black opacity-70">
          ✏️ {t(@l, "play.local_stroke", name: @cur_player.name)}
        </p>
      </div>

      <%!-- Legend / order --%>
      <section class="card card-flat">
        <div class="mb-2 flex items-center justify-between">
          <h3 class="text-xl">{t(@l, "play.order")}</h3>
          <span :if={!@draw?} class="pill">{t(@l, "play.round",
            n: div(@s.round.turns_taken, max(length(@s.round.order), 1)) + 1
          )}</span>
          <span :if={@draw?} class="pill">
            ✏️ {@s.round.turns_taken}/{length(@s.round.order) * @s.config.strokes}
          </span>
        </div>
        <div class="grid gap-2">
          <div :for={{id, i} <- Enum.with_index(@s.round.order)} class="contents">
            <.player_row
              player={Engine.player(@s, id)}
              me={@s.kind == :online and id == @me}
              turn={id == @cur}
              off={@s.kind == :online and id not in @online}
            >
              <span class="pill">{i + 1}</span>
              <span :if={id == @cur} class="animate-wiggle text-xl">👉</span>
            </.player_row>
          </div>
          <.player_row
            :for={id <- @s.round.out}
            player={Engine.player(@s, id)}
            dead={true}
          >
            <span>💀</span>
          </.player_row>
        </div>
      </section>

      <%!-- My secret (online) --%>
      <div :if={@s.kind == :online and @show_secret} class="reveal-pop">
        <.secret_card l={@l} secret={@secret} />
      </div>

      <%!-- Actions --%>
      <section class="grid gap-3">
        <button
          :if={!@draw? and (@my_turn? or @host?) and @alive?}
          type="button"
          phx-click="next_turn"
          class="btn btn-mint btn-lg btn-block"
        >
          ➡️ {t(@l, "play.next")}
        </button>

        <button
          :if={@draw? and @host?}
          type="button"
          phx-click="next_turn"
          class="btn btn-white btn-sm btn-block"
        >
          ⏭️ {t(@l, "play.skip")}
        </button>

        <button
          :if={@s.kind == :online}
          type="button"
          phx-click="toggle_secret"
          class="btn btn-sky btn-block btn-sm"
        >
          {if @show_secret, do: "🙈 " <> t(@l, "reveal.hide"), else: "👀 " <> t(@l, "play.see_mine")}
        </button>

        <button
          :if={@s.kind == :local}
          type="button"
          phx-click="peek_open"
          class="btn btn-sky btn-block btn-sm"
        >
          👀 {t(@l, "play.peek_local")}
        </button>

        <button
          :if={@host?}
          type="button"
          phx-click="start_vote"
          class="btn btn-pink btn-lg btn-block"
        >
          🗳️ {t(@l, "play.vote")}
        </button>
      </section>
    </div>
    """
  end

  # ── Confirm modal (end game / leave) ─────────────────────────────────────

  attr :kind, :atom, required: true, values: [:end_game, :leave]
  attr :l, :string, required: true

  def confirm_modal(assigns) do
    ~H"""
    <div
      class="modal-backdrop"
      id="confirm-modal"
      role="dialog"
      aria-modal="true"
      aria-labelledby="confirm-modal-title"
      phx-window-keydown="confirm_close"
      phx-key="Escape"
    >
      <div class="card space-y-4 text-center" phx-click-away="confirm_close">
        <div class="flex justify-center">
          <.mascot
            body={if @kind == :end_game, do: "#ffd23f", else: "#4dabf7"}
            hat="fedora"
            mood="shock"
            class="w-20"
          />
        </div>
        <h3 id="confirm-modal-title" class="text-3xl leading-none">
          {if @kind == :end_game,
            do: "🏁 " <> t(@l, "room.end"),
            else: "🚪 " <> t(@l, "room.leave")}
        </h3>
        <p class="font-bold opacity-80">
          {if @kind == :end_game,
            do: t(@l, "room.end_confirm"),
            else: t(@l, "room.leave_confirm")}
        </p>
        <div class="grid gap-3 pt-1">
          <button
            type="button"
            id="confirm-accept"
            phx-click={if @kind == :end_game, do: "to_lobby", else: "leave"}
            class="btn btn-pink btn-block"
          >
            {if @kind == :end_game,
              do: "🏁 " <> t(@l, "room.end"),
              else: "🚪 " <> t(@l, "room.leave")}
          </button>
          <button
            type="button"
            id="confirm-cancel"
            phx-click="confirm_close"
            class="btn btn-white btn-sm btn-block"
          >
            {t(@l, "common.cancel")}
          </button>
        </div>
      </div>
    </div>
    """
  end

  # ── Local peek modal ─────────────────────────────────────────────────────

  attr :s, :map, required: true
  attr :l, :string, required: true
  attr :peek, :any, required: true

  def peek_modal(assigns) do
    ~H"""
    <div
      class="modal-backdrop"
      id="peek-modal"
      role="dialog"
      aria-modal="true"
      phx-window-keydown="peek_close"
      phx-key="Escape"
    >
      <div class="card space-y-4" phx-click-away="peek_close">
        <%= case @peek do %>
          <% :pick -> %>
            <h3 class="text-2xl">👀 {t(@l, "peek.who")}</h3>
            <div class="grid grid-cols-2 gap-3">
              <button
                :for={p <- @s.players}
                type="button"
                class="vote-tile"
                phx-click="peek_pick"
                phx-value-id={p.id}
              >
                <.avatar player={p} />
                <span class="max-w-full truncate">{p.name}</span>
              </button>
            </div>
            <button type="button" phx-click="peek_close" class="btn btn-white btn-block btn-sm">
              {t(@l, "common.cancel")}
            </button>
          <% {:ready, id} -> %>
            <% p = Engine.player(@s, id) %>
            <div class="space-y-4 text-center">
              <p class="font-black uppercase tracking-widest opacity-70">{t(@l, "reveal.pass_to")}</p>
              <div class="flex justify-center"><.avatar player={p} size="xl" /></div>
              <p class="font-display text-4xl leading-none">{p.name}</p>
              <button
                type="button"
                phx-click="peek_show"
                phx-value-id={id}
                class="btn btn-pink btn-block btn-lg"
              >
                👀 {t(@l, "reveal.i_am", name: p.name)}
              </button>
              <button type="button" phx-click="peek_close" class="btn btn-white btn-block btn-sm">
                {t(@l, "common.cancel")}
              </button>
            </div>
          <% {:show, id} -> %>
            <.secret_card l={@l} secret={Engine.secret(@s, id, @l)} class="!min-h-[16rem]" />
            <button type="button" phx-click="peek_close" class="btn btn-mint btn-block btn-lg">
              🙈 {t(@l, "peek.hide")}
            </button>
        <% end %>
      </div>
    </div>
    """
  end

  # ── Voting ───────────────────────────────────────────────────────────────

  attr :s, :map, required: true
  attr :l, :string, required: true
  attr :me, :string, required: true
  attr :host?, :boolean, required: true
  attr :online, :list, required: true
  attr :pick, :string, default: nil

  def voting(assigns) do
    s = assigns.s
    r = s.round
    my_vote = Map.get(r.votes, assigns.me)
    voters = r.alive

    assigns =
      assigns
      |> assign(:my_vote, my_vote)
      |> assign(:alive?, assigns.me in r.alive)
      |> assign(:voted, Enum.count(voters, &Map.has_key?(r.votes, &1)))
      |> assign(:voters, length(voters))
      |> assign(:draw?, s.config.mode == :draw)

    ~H"""
    <div class="space-y-5">
      <h2 class="text-center text-4xl">🗳️ {t(@l, "vote.title")}</h2>

      <.drawing_canvas :if={@draw?} />

      <%= if @s.kind == :online do %>
        <p :if={!@alive?} class="card card-flat text-center">💀 {t(@l, "vote.you_are_out")}</p>

        <div class="grid grid-cols-2 gap-4">
          <button
            :for={id <- @s.round.alive}
            :if={id != @me}
            type="button"
            class="vote-tile"
            phx-click="vote"
            phx-value-id={id}
            data-picked={to_string(@my_vote == id)}
            disabled={!@alive?}
          >
            <.avatar player={Engine.player(@s, id)} size="lg" />
            <span class="max-w-full truncate text-lg">{name_of(@s, id)}</span>
            <span :if={@my_vote == id} class="tag">👉</span>
          </button>
        </div>

        <section class="card card-flat space-y-2">
          <div class="flex items-center justify-between">
            <span class="font-black">{t(@l, "vote.votes")}</span>
            <span class="pill">{@voted}/{@voters}</span>
          </div>
          <div class="flex flex-wrap gap-2">
            <span
              :for={id <- @s.round.alive}
              class="relative"
              title={name_of(@s, id)}
            >
              <.avatar
                player={Engine.player(@s, id)}
                off={id not in @online or not Map.has_key?(@s.round.votes, id)}
              />
              <span :if={Map.has_key?(@s.round.votes, id)} class="absolute -right-1 -top-1 text-sm">
                ✅
              </span>
            </span>
          </div>
        </section>

        <button :if={@host?} type="button" phx-click="close_vote" class="btn btn-pink btn-block">
          🔨 {t(@l, "vote.close")}
        </button>
      <% else %>
        <p class="text-center font-black opacity-75">{t(@l, "vote.local_hint")}</p>
        <div class="grid grid-cols-2 gap-4">
          <button
            :for={id <- @s.round.alive}
            type="button"
            class="vote-tile"
            phx-click="pick"
            phx-value-id={id}
            data-picked={to_string(@pick == id)}
          >
            <.avatar player={Engine.player(@s, id)} size="lg" />
            <span class="max-w-full truncate text-lg">{name_of(@s, id)}</span>
          </button>
        </div>

        <button
          type="button"
          phx-click="eliminate"
          class="btn btn-pink btn-lg btn-block"
          disabled={is_nil(@pick)}
        >
          🔨 {if @pick,
            do: t(@l, "vote.eliminate", name: name_of(@s, @pick)),
            else: t(@l, "vote.pick_one")}
        </button>
        <button type="button" phx-click="close_vote" class="btn btn-white btn-sm btn-block">
          🤝 {t(@l, "vote.tie")}
        </button>
      <% end %>
    </div>
    """
  end

  # ── Guess (Mr. White's last chance) ──────────────────────────────────────

  attr :s, :map, required: true
  attr :l, :string, required: true
  attr :me, :string, required: true
  attr :host?, :boolean, required: true

  def guess(assigns) do
    r = assigns.s.round
    guesser = Engine.player(assigns.s, r.last.id)
    mine? = assigns.s.kind == :local or r.last.id == assigns.me

    assigns =
      assigns
      |> assign(:guesser, guesser)
      |> assign(:mine?, mine?)
      |> assign(:draw?, assigns.s.config.mode == :draw)
      |> assign(:category, if(assigns.s.config.hint, do: r.category))

    ~H"""
    <div class="space-y-5">
      <div class="card card-pink space-y-3 text-center reveal-pop">
        <div class="flex justify-center">
          <.mascot body="#ffffff" hat="bowler" mood="shock" question class="w-24" />
        </div>
        <h2 class="text-4xl leading-none">{t(@l, "guess.caught", name: @guesser.name)}</h2>
        <p class="font-black opacity-95">{t(@l, "guess.chance")}</p>
      </div>

      <.drawing_canvas :if={@draw?} />

      <%= if @mine? do %>
        <p :if={@s.kind == :local} class="text-center font-black opacity-75">
          📱 {t(@l, "guess.pass_to", name: @guesser.name)}
        </p>
        <p :if={@category} class="pill mx-auto w-fit">
          {Words.category_emoji(@category)} {Words.category_name(@category, @l)}
        </p>
        <form id="guess-form" phx-submit="guess" phx-hook="Shake" class="space-y-3" autocomplete="off">
          <input
            type="text"
            name="text"
            id="guess-input"
            class="input text-center"
            placeholder={t(@l, "guess.placeholder")}
            maxlength="40"
            phx-hook="Focus"
            autocomplete="off"
            autocapitalize="off"
            autocorrect="off"
            spellcheck="false"
          />
          <button type="submit" class="btn btn-mint btn-lg btn-block">🎯 {t(@l, "guess.submit")}</button>
        </form>
        <button type="button" phx-click="skip_guess" class="btn btn-white btn-sm btn-block">
          🏳️ {t(@l, "guess.give_up")}
        </button>
      <% else %>
        <p class="card card-flat animate-wiggle text-center text-lg [animation-duration:3s]">
          🤔 {t(@l, "guess.waiting", name: @guesser.name)}
        </p>
        <button
          :if={@host?}
          type="button"
          phx-click="skip_guess"
          class="btn btn-white btn-sm btn-block"
        >
          ⏭️ {t(@l, "play.skip")}
        </button>
      <% end %>
    </div>
    """
  end

  # ── Result of a vote ─────────────────────────────────────────────────────

  attr :s, :map, required: true
  attr :l, :string, required: true
  attr :host?, :boolean, required: true

  def result(assigns) do
    r = assigns.s.round
    last = r.last

    assigns =
      assigns
      |> assign(:last, last)
      |> assign(:out, if(last.kind == :out, do: Engine.player(assigns.s, last.id)))
      |> assign(:draw?, assigns.s.config.mode == :draw)

    ~H"""
    <div class="space-y-5">
      <%= if @last.kind == :tie do %>
        <div class="card card-yellow space-y-3 text-center reveal-pop">
          <div class="text-7xl">🤝</div>
          <h2 class="text-4xl leading-none">{t(@l, "result.tie")}</h2>
          <p class="font-black opacity-80">{t(@l, "result.tie_desc")}</p>
        </div>
      <% else %>
        <div class={[
          "card space-y-3 text-center reveal-pop",
          @last.role == :impostor && "card-mint",
          @last.role == :crew && "card-sky"
        ]}>
          <div class="flex justify-center"><.avatar player={@out} size="xl" /></div>
          <h2 class="text-4xl leading-none">{t(@l, "result.out", name: @out.name)}</h2>
          <p class="font-display text-3xl">
            {if @last.role == :impostor,
              do: "🎭 " <> t(@l, "result.was_impostor"),
              else: "😇 " <> t(@l, "result.was_crew")}
          </p>
          <p
            :if={@s.round.guess && !@s.round.guess.correct && @s.round.guess.text != ""}
            class="font-black opacity-80"
          >
            ❌ {t(@l, "result.guess_failed", text: @s.round.guess.text)}
          </p>
        </div>
      <% end %>

      <.drawing_canvas :if={@draw?} />

      <p class="text-center font-black opacity-75">
        {t(@l, "result.alive", n: length(@s.round.alive))}
      </p>

      <button :if={@host?} type="button" phx-click="continue" class="btn btn-mint btn-lg btn-block">
        ➡️ {t(@l, "result.continue")}
      </button>
      <p :if={!@host?} class="card card-flat text-center">⏳ {t(@l, "result.waiting_host")}</p>
    </div>
    """
  end

  # ── End ──────────────────────────────────────────────────────────────────

  attr :s, :map, required: true
  attr :l, :string, required: true
  attr :me, :string, required: true
  attr :host?, :boolean, required: true

  def ended(assigns) do
    s = assigns.s
    r = s.round

    ranking =
      s.players
      |> Enum.map(&{&1, Map.get(s.scores, &1.id, 0)})
      |> Enum.sort_by(fn {_, pts} -> -pts end)

    assigns =
      assigns
      |> assign(:winner, r.winner)
      |> assign(:word, Words.form(r.concept, assigns.l))
      |> assign(:ranking, ranking)
      |> assign(:draw?, s.config.mode == :draw)

    ~H"""
    <div class="space-y-5">
      <.confetti />

      <div class={[
        "card space-y-2 text-center reveal-pop",
        @winner == :crew && "card-mint",
        @winner == :impostors && "card-pink"
      ]}>
        <div class="flex justify-center">
          <%= if @winner == :crew do %>
            <.mascot
              body="#ffd23f"
              hat="party"
              mood="happy"
              mustache={false}
              class="w-28 animate-wiggle origin-bottom"
            />
          <% else %>
            <.mascot body="#ffffff" hat="bowler" mood="sly" class="w-28 animate-wiggle origin-bottom" />
          <% end %>
        </div>
        <h2 class="text-5xl leading-none">
          {if @winner == :crew, do: t(@l, "end.crew_wins"), else: t(@l, "end.impostors_win")}
        </h2>
        <p :if={@s.round.guess && @s.round.guess.correct} class="font-black">
          🎯 {t(@l, "end.guessed", name: name_of(@s, @s.round.guess.id), text: @s.round.guess.text)}
        </p>
      </div>

      <section class="card card-yellow text-center">
        <p class="text-sm font-black uppercase tracking-widest opacity-60">{t(@l, "end.the_word")}</p>
        <p class="word">{@word}</p>
        <p class="pill mx-auto mt-2 w-fit">{cat_label(@s.round.category, @l)}</p>
      </section>

      <.drawing_canvas :if={@draw?} />

      <section class="card">
        <h3 class="mb-3 text-2xl">🎭 {t(@l, "end.roles")}</h3>
        <div class="grid gap-2">
          <.player_row
            :for={p <- @s.players}
            player={p}
            me={@s.kind == :online and p.id == @me}
            dead={false}
          >
            <span class={["pill", Engine.role(@s, p.id) == :impostor && "!bg-pink !text-white"]}>
              {if Engine.role(@s, p.id) == :impostor,
                do: "🎭 " <> t(@l, "end.impostor"),
                else: "😇 " <> t(@l, "end.crew")}
            </span>
          </.player_row>
        </div>
      </section>

      <section class="card">
        <h3 class="mb-3 text-2xl">🏆 {t(@l, "end.scores")}</h3>
        <div class="grid gap-2">
          <.player_row :for={{p, pts} <- @ranking} player={p} me={@s.kind == :online and p.id == @me}>
            <span class="pill pill-ink">{pts} {t(@l, "end.pts")}</span>
          </.player_row>
        </div>
      </section>

      <button :if={@host?} type="button" phx-click="to_lobby" class="btn btn-pink btn-lg btn-block">
        🔁 {t(@l, "end.again")}
      </button>
      <p :if={!@host?} class="card card-flat text-center">⏳ {t(@l, "result.waiting_host")}</p>
    </div>
    """
  end
end
