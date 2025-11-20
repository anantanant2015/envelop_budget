defmodule EnvelopeBudget.Repo.Migrations.CreateAllocations do
  use Ecto.Migration

  def change do
    create table(:allocations) do
      add :amount, :decimal
      add :income_id, references(:incomes, on_delete: :nothing)
      add :envelope_id, references(:envelopes, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:allocations, [:income_id])
    create index(:allocations, [:envelope_id])
  end
end
