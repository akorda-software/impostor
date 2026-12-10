defmodule ImpostorWeb.LiveHooks do
  @moduledoc """
  `on_mount` hook shared by every LiveView: language, player identity (a random
  id kept in the browser, no login) and the language switcher event.
  """

  import Phoenix.Component
  import Phoenix.LiveView

  alias Impostor.I18n

  def on_mount(:default, _params, session, socket) do
    locale = session["locale"] || I18n.default()
    params = if connected?(socket), do: get_connect_params(socket) || %{}, else: %{}

    socket =
      socket
      |> assign(:locale, if(I18n.supported?(locale), do: locale, else: I18n.default()))
      |> assign(:pid, clean_id(params["pid"]))
      |> assign(:saved_name, to_string(params["name"] || ""))
      |> assign(:toast, nil)
      |> attach_hook(:locale, :handle_event, &handle_locale/3)

    {:cont, socket}
  end

  defp handle_locale("set_locale", %{"locale" => locale}, socket) do
    if I18n.supported?(locale) do
      {:halt,
       socket
       |> assign(:locale, locale)
       |> push_event("set-locale", %{locale: locale})}
    else
      {:halt, socket}
    end
  end

  defp handle_locale(_event, _params, socket), do: {:cont, socket}

  defp clean_id(id) when is_binary(id) do
    case String.replace(id, ~r/[^A-Za-z0-9_-]/, "") |> String.slice(0, 40) do
      "" -> nil
      id -> id
    end
  end

  defp clean_id(_), do: nil
end
