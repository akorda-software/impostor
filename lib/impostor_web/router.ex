defmodule ImpostorWeb.Router do
  use ImpostorWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug ImpostorWeb.Plugs.Locale
    plug :fetch_live_flash
    plug :put_root_layout, html: {ImpostorWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", ImpostorWeb do
    get "/healthz", HealthController, :index
  end

  scope "/", ImpostorWeb do
    pipe_through :browser

    live_session :default, on_mount: [{ImpostorWeb.LiveHooks, :default}] do
      live "/", HomeLive
      live "/r/:code", RoomLive
    end
  end

  # Other scopes may use custom stacks.
  # scope "/api", ImpostorWeb do
  #   pipe_through :api
  # end
end
