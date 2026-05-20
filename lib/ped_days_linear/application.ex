defmodule PedDaysLinear.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      PedDaysLinearWeb.Telemetry,
      PedDaysLinear.Repo,
      {DNSCluster, query: Application.get_env(:ped_days_linear, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: PedDaysLinear.PubSub},
      # Start a worker by calling: PedDaysLinear.Worker.start_link(arg)
      # {PedDaysLinear.Worker, arg},
      # Start to serve requests, typically the last entry
      PedDaysLinearWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: PedDaysLinear.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    PedDaysLinearWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
