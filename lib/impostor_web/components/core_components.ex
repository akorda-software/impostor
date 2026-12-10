defmodule ImpostorWeb.CoreComponents do
  @moduledoc """
  Minimal core components: hero icons and the flash/toast helpers.
  """
  use Phoenix.Component

  @doc """
  Renders a [Heroicon](https://heroicons.com).

      <.icon name="hero-x-mark" class="size-5" />
  """
  attr :name, :string, required: true
  attr :class, :any, default: "size-4"

  def icon(%{name: "hero-" <> _} = assigns) do
    ~H"""
    <span class={[@name, @class]} />
    """
  end
end
