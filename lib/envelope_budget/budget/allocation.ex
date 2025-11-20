defmodule EnvelopeBudget.Budget.Allocation do
  use Ecto.Schema
  import Ecto.Changeset

  schema "allocations" do
    field :amount, :decimal
    field :income_id, :id
    field :envelope_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(allocation, attrs) do
    allocation
    |> cast(attrs, [:amount])
    |> validate_required([:amount])
  end
end
