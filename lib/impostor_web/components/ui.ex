defmodule ImpostorWeb.UI do
  @moduledoc "Reusable playful UI pieces: mascot, avatars, language switcher, confetti."
  use Phoenix.Component

  alias Impostor.I18n

  @ink "#1d1136"

  @doc """
  The mascot: an egg-shaped detective. `hat` is `fedora`, `bowler`, `party` or `none`;
  `mood` is `sly`, `shock` or `happy`.
  """
  attr :body, :string, default: "#ff4f8b"
  attr :hat, :string, default: "fedora"
  attr :mood, :string, default: "sly"
  attr :mustache, :boolean, default: true
  attr :question, :boolean, default: false
  attr :class, :string, default: "w-28"

  def mascot(assigns) do
    assigns = assign(assigns, :ink, @ink)

    ~H"""
    <svg viewBox="0 0 140 168" class={@class} role="img" aria-hidden="true">
      <ellipse cx="70" cy="160" rx="40" ry="6" fill={@ink} opacity=".16" />
      <%!-- feet --%>
      <ellipse cx="50" cy="150" rx="16" ry="9" fill="#fff" stroke={@ink} stroke-width="5" />
      <ellipse cx="90" cy="150" rx="16" ry="9" fill="#fff" stroke={@ink} stroke-width="5" />
      <%!-- body --%>
      <path
        d="M70 30C100 30 120 64 120 98C120 130 100 148 70 148C40 148 20 130 20 98C20 64 40 30 70 30Z"
        fill={@body}
        stroke={@ink}
        stroke-width="5"
        stroke-linejoin="round"
      />
      <path
        d="M36 92C36 74 44 58 56 48"
        fill="none"
        stroke="#fff"
        stroke-width="6"
        stroke-linecap="round"
        opacity=".45"
      />
      <%!-- arms --%>
      <circle cx="18" cy="104" r="10" fill={@body} stroke={@ink} stroke-width="5" />
      <circle cx="122" cy="104" r="10" fill={@body} stroke={@ink} stroke-width="5" />
      <%!-- eyes --%>
      <%= case @mood do %>
        <% "happy" -> %>
          <path
            d="M40 86Q52 70 64 86"
            fill="none"
            stroke={@ink}
            stroke-width="6"
            stroke-linecap="round"
          />
          <path
            d="M76 86Q88 70 100 86"
            fill="none"
            stroke={@ink}
            stroke-width="6"
            stroke-linecap="round"
          />
        <% "shock" -> %>
          <circle cx="53" cy="82" r="14" fill="#fff" stroke={@ink} stroke-width="5" />
          <circle cx="89" cy="82" r="14" fill="#fff" stroke={@ink} stroke-width="5" />
          <circle cx="53" cy="82" r="3.5" fill={@ink} />
          <circle cx="89" cy="82" r="3.5" fill={@ink} />
        <% _ -> %>
          <circle cx="52" cy="84" r="13" fill="#fff" stroke={@ink} stroke-width="5" />
          <circle cx="88" cy="84" r="13" fill="#fff" stroke={@ink} stroke-width="5" />
          <circle cx="58" cy="86" r="6" fill={@ink} />
          <circle cx="94" cy="86" r="6" fill={@ink} />
          <path d="M36 66L64 72" stroke={@ink} stroke-width="5" stroke-linecap="round" />
          <path d="M76 72L104 66" stroke={@ink} stroke-width="5" stroke-linecap="round" />
      <% end %>
      <%!-- mustache --%>
      <path
        :if={@mustache}
        d="M70 108C62 98 46 100 44 112C52 112 60 118 70 112C80 118 88 112 96 112C94 100 78 98 70 108Z"
        fill={@ink}
      />
      <path
        :if={!@mustache}
        d="M56 110Q70 122 84 110"
        fill="none"
        stroke={@ink}
        stroke-width="5"
        stroke-linecap="round"
      />
      <%!-- hats --%>
      <%= case @hat do %>
        <% "fedora" -> %>
          <ellipse cx="70" cy="40" rx="52" ry="11" fill={@ink} />
          <path
            d="M44 38C44 14 56 8 70 8C84 8 96 14 96 38Z"
            fill="#3b2a66"
            stroke={@ink}
            stroke-width="5"
            stroke-linejoin="round"
          />
          <path d="M44 32H96" stroke="#ffd23f" stroke-width="9" />
          <ellipse cx="70" cy="40" rx="52" ry="11" fill="none" stroke={@ink} stroke-width="5" />
        <% "bowler" -> %>
          <ellipse cx="70" cy="38" rx="46" ry="9" fill={@ink} />
          <path
            d="M46 36C46 10 58 6 70 6C82 6 94 10 94 36Z"
            fill="#2a2a2a"
            stroke={@ink}
            stroke-width="5"
            stroke-linejoin="round"
          />
          <path d="M46 30H94" stroke="#fff" stroke-width="7" />
        <% "party" -> %>
          <path
            d="M70 -2L96 42H44Z"
            fill="#ffd23f"
            stroke={@ink}
            stroke-width="5"
            stroke-linejoin="round"
          />
          <circle cx="70" cy="-2" r="7" fill="#ff4f8b" stroke={@ink} stroke-width="4" />
          <circle cx="62" cy="28" r="4" fill="#ff4f8b" />
          <circle cx="78" cy="22" r="4" fill="#4dabf7" />
        <% _ -> %>
      <% end %>
      <%!-- question mark --%>
      <text
        :if={@question}
        x="70"
        y="138"
        text-anchor="middle"
        font-family="Lilita One, sans-serif"
        font-size="30"
        fill={@ink}
      >
        ?
      </text>
    </svg>
    """
  end

  @doc "Round emoji avatar with the player's colour."
  attr :player, :map, required: true
  attr :size, :string, default: "md", values: ~w(sm md lg xl)
  attr :off, :boolean, default: false
  attr :turn, :boolean, default: false
  attr :host, :boolean, default: false
  attr :class, :string, default: nil

  def avatar(assigns) do
    ~H"""
    <span
      class={["avatar", size_class(@size), @class]}
      style={"--c: #{@player.color}"}
      data-off={to_string(@off)}
      data-turn={to_string(@turn)}
      aria-hidden="true"
    >
      {@player.avatar}<span :if={@host} class="crown">👑</span>
    </span>
    """
  end

  defp size_class("sm"), do: "avatar-sm"
  defp size_class("lg"), do: "avatar-lg"
  defp size_class("xl"), do: "avatar-xl"
  defp size_class(_), do: nil

  @doc "Language dropdown. Emits the `set_locale` event."
  attr :locale, :string, required: true

  def lang_switcher(assigns) do
    assigns = assign(assigns, :locales, I18n.locales())

    ~H"""
    <details class="lang" id="lang-switcher" phx-hook="Dropdown">
      <summary class="pill" aria-label="Language">
        <span>{I18n.flag(@locale)}</span>
        <span class="uppercase">{@locale}</span>
        <span class="text-xs">▾</span>
      </summary>
      <div class="lang-menu">
        <button
          :for={l <- @locales}
          type="button"
          phx-click="set_locale"
          phx-value-locale={l.code}
          aria-current={to_string(l.code == @locale)}
        >
          <span class="text-xl">{l.flag}</span>
          <span>{l.name}</span>
        </button>
      </div>
    </details>
    """
  end

  @colors ~w(#ff4f8b #ffd23f #38d9a9 #4dabf7 #8b5cf6 #ff922b)

  @doc "Falling confetti, pure CSS."
  attr :count, :integer, default: 36

  def confetti(assigns) do
    assigns = assign(assigns, :pieces, confetti_pieces(assigns.count))

    ~H"""
    <div class="confetti" aria-hidden="true">
      <i :for={p <- @pieces} style={p}></i>
    </div>
    """
  end

  defp confetti_pieces(count) do
    for i <- 1..count do
      x = rem(i * 37, 100)
      dx = rem(i * 53, 160) - 80
      d = Float.round(rem(i * 17, 20) / 10, 1)
      t = Float.round(3 + rem(i * 7, 25) / 10, 1)
      c = Enum.at(@colors, rem(i, length(@colors)))
      "--x: #{x}%; --dx: #{dx}px; --d: #{d}s; --t: #{t}s; --c: #{c}"
    end
  end

  @doc "Inline SVG QR code for `text`."
  attr :text, :string, required: true
  attr :class, :string, default: "w-44"

  def qr(assigns) do
    svg =
      assigns.text
      |> EQRCode.encode()
      |> EQRCode.svg(width: 220, background_color: "#fff", color: @ink, viewbox: true)

    assigns = assign(assigns, :svg, svg)

    ~H"""
    <div class={["bg-white p-2 border-[3px] border-ink rounded-2xl", @class]} aria-hidden="true">
      {Phoenix.HTML.raw(@svg)}
    </div>
    """
  end
end
