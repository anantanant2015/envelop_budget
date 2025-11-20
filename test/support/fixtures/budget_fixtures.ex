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
end
