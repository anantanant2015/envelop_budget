defmodule EnvelopeBudget.Budget.Income do
  use Ecto.Schema
  import Ecto.Changeset

  schema "incomes" do
    field :amount, :decimal
    field :period, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(income, attrs) do
    income
    |> cast(attrs, [:amount, :period])
    |> validate_required([:amount, :period])
  end
end
