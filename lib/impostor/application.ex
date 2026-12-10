defmodule Impostor.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      ImpostorWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:impostor, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Impostor.PubSub},
      {Registry, keys: :unique, name: Impostor.Registry},
      {DynamicSupervisor, strategy: :one_for_one, name: Impostor.RoomSupervisor},
      # Start to serve requests, typically the last entry
      ImpostorWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Impostor.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    ImpostorWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
