defmodule ImpostorWeb.Layouts do
  @moduledoc "Root and app layouts."
  use ImpostorWeb, :html

  embed_templates "layouts/*"

  @doc """
  Page shell: playful background doodles, centered mobile-first column and a
  connection banner.

      <Layouts.app flash={@flash} locale={@locale}> ... </Layouts.app>
  """
  attr :flash, :map, required: true
  attr :locale, :string, default: "en"
  attr :toast, :string, default: nil
  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <div class="doodles" aria-hidden="true">
      <span style="left: 6%; top: 10%; animation-delay: -1s">🕵️</span>
      <span style="left: 82%; top: 6%; animation-delay: -2s; font-size: 2.4rem">🔍</span>
      <span style="left: 90%; top: 52%; animation-delay: -3s">🤫</span>
      <span style="left: 4%; top: 58%; animation-delay: -0.5s; font-size: 2.4rem">🎭</span>
      <span style="left: 70%; top: 88%; animation-delay: -1.5s">❓</span>
      <span style="left: 18%; top: 90%; animation-delay: -2.5s; font-size: 2.2rem">🎨</span>
    </div>

    <main class="screen">
      {render_slot(@inner_block)}
    </main>

    <div
      id="conn-banner"
      class="toast hidden"
      phx-disconnected={JS.remove_class("hidden")}
      phx-connected={JS.add_class("hidden")}
    >
      🔌 {t(@locale, "common.reconnecting")}
    </div>

    <div :if={@toast} id="toast" class="toast">
      {@toast}
    </div>
    """
  end
end
