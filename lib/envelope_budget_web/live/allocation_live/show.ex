defmodule EnvelopeBudgetWeb.AllocationLive.Show do
  use EnvelopeBudgetWeb, :live_view

  alias EnvelopeBudget.Budget

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Allocation {@allocation.id}
        <:subtitle>This is a allocation record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/allocations"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/allocations/#{@allocation}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit allocation
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Amount">{@allocation.amount}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Allocation")
     |> assign(:allocation, Budget.get_allocation!(id))}
  end
end
