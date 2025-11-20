defmodule EnvelopeBudgetWeb.ExpenseLive.Show do
  use EnvelopeBudgetWeb, :live_view

  alias EnvelopeBudget.Budget

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.header>
        Expense {@expense.id}
        <:subtitle>This is a expense record from your database.</:subtitle>
        <:actions>
          <.button navigate={~p"/expenses"}>
            <.icon name="hero-arrow-left" />
          </.button>
          <.button variant="primary" navigate={~p"/expenses/#{@expense}/edit?return_to=show"}>
            <.icon name="hero-pencil-square" /> Edit expense
          </.button>
        </:actions>
      </.header>

      <.list>
        <:item title="Amount">{@expense.amount}</:item>
        <:item title="Description">{@expense.description}</:item>
        <:item title="Spent at">{@expense.spent_at}</:item>
      </.list>
    </Layouts.app>
    """
  end

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Show Expense")
     |> assign(:expense, Budget.get_expense!(id))}
  end
end
