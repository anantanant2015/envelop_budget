defmodule EnvelopeBudget.BudgetFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `EnvelopeBudget.Budget` context.
  """

  @doc """
  Generate a envelope.
  """
  def envelope_fixture(attrs \\ %{}) do
    {:ok, envelope} =
      attrs
      |> Enum.into(%{
        balance: "120.5",
        name: "some name"
      })
      |> EnvelopeBudget.Budget.create_envelope()

    envelope
  end

  @doc """
  Generate a income.
  """
  def income_fixture(attrs \\ %{}) do
    {:ok, income} =
      attrs
      |> Enum.into(%{
        amount: "120.5",
        period: "some period"
      })
      |> EnvelopeBudget.Budget.create_income()

    income
  end
end
