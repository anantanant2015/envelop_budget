defmodule EnvelopeBudget.Repo.Migrations.CreateExpenses do
  use Ecto.Migration

  def change do
    create table(:expenses) do
      add :amount, :decimal
      add :description, :string
      add :spent_at, :utc_datetime
      add :envelope_id, references(:envelopes, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:expenses, [:envelope_id])
  end
end
