defmodule EnvelopeBudget.Budget.Envelope do
  use Ecto.Schema
  import Ecto.Changeset

  schema "envelopes" do
    field :name, :string
    field :balance, :decimal

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(envelope, attrs) do
    envelope
    |> cast(attrs, [:name, :balance])
    |> validate_required([:name, :balance])
  end
end
