defmodule ImpostorWeb.Plugs.Locale do
  @moduledoc """
  Chooses the UI language for the first (dead) render: the `locale` cookie if
  valid, otherwise the browser's `Accept-Language`. Stored in the session so
  LiveViews can read it.
  """

  import Plug.Conn

  alias Impostor.I18n

  def init(opts), do: opts

  def call(conn, _opts) do
    conn = fetch_cookies(conn)
    cookie = conn.cookies["locale"]

    locale =
      if I18n.supported?(cookie) do
        cookie
      else
        conn |> get_req_header("accept-language") |> List.first() |> I18n.from_accept_language()
      end

    conn |> put_session(:locale, locale) |> assign(:locale, locale)
  end
end
