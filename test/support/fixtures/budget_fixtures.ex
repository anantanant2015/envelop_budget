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

  @doc """
  Generate a allocation.
  """
  def allocation_fixture(attrs \\ %{}) do
    {:ok, allocation} =
      attrs
      |> Enum.into(%{
        amount: "120.5"
      })
      |> EnvelopeBudget.Budget.create_allocation()

    allocation
  end

  @doc """
  Generate a expense.
  """
  def expense_fixture(attrs \\ %{}) do
    {:ok, expense} =
      attrs
      |> Enum.into(%{
        amount: "120.5",
        description: "some description",
        spent_at: ~U[2025-11-19 04:59:00Z]
      })
      |> EnvelopeBudget.Budget.create_expense()

    expense
  end
end
