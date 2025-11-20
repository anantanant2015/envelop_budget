defmodule EnvelopeBudget.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      EnvelopeBudgetWeb.Telemetry,
      EnvelopeBudget.Repo,
      {DNSCluster, query: Application.get_env(:envelope_budget, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: EnvelopeBudget.PubSub},
      # Start a worker by calling: EnvelopeBudget.Worker.start_link(arg)
      # {EnvelopeBudget.Worker, arg},
      # Start to serve requests, typically the last entry
      EnvelopeBudgetWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: EnvelopeBudget.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    EnvelopeBudgetWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
