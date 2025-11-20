defmodule EnvelopeBudget.Budget.Expense do
  use Ecto.Schema
  import Ecto.Changeset

  schema "expenses" do
    field :amount, :decimal
    field :description, :string
    field :spent_at, :utc_datetime
    field :envelope_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(expense, attrs) do
    expense
    |> cast(attrs, [:amount, :description, :spent_at])
    |> validate_required([:amount, :description, :spent_at])
  end
end
