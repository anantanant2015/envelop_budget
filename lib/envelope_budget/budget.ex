defmodule EnvelopeBudget.Budget do
  @moduledoc """
  The Budget context.
  """

  import Ecto.Query, warn: false
  alias EnvelopeBudget.Repo

  alias EnvelopeBudget.Budget.Envelope
  alias EnvelopeBudget.Budget.Allocation

  def allocate_funds(income, envelope, amount) do
    Repo.transaction(fn ->
      # create allocation record
      {:ok, _allocation} =
        %Allocation{}
        |> Allocation.changeset(%{income_id: income.id, envelope_id: envelope.id, amount: amount})
        |> Repo.insert()

      # subtract income
      Ecto.Changeset.change(income, amount: income.amount - amount)
      |> Repo.update!()

      # add to envelope
      Ecto.Changeset.change(envelope, balance: envelope.balance + amount)
      |> Repo.update!()
    end)
  end

  def spend_from_envelope(envelope, amount) do
    if envelope.balance < amount do
      {:error, :insufficient_funds}
    else
      Ecto.Changeset.change(envelope, balance: envelope.balance(-amount))
      |> Repo.update!()
    end
  end

  @doc """
  Returns the list of envelopes.

  ## Examples

      iex> list_envelopes()
      [%Envelope{}, ...]

  """
  def list_envelopes do
    Repo.all(Envelope)
  end

  @doc """
  Gets a single envelope.

  Raises `Ecto.NoResultsError` if the Envelope does not exist.

  ## Examples

      iex> get_envelope!(123)
      %Envelope{}

      iex> get_envelope!(456)
      ** (Ecto.NoResultsError)

  """
  def get_envelope!(id), do: Repo.get!(Envelope, id)

  @doc """
  Creates a envelope.

  ## Examples

      iex> create_envelope(%{field: value})
      {:ok, %Envelope{}}

      iex> create_envelope(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_envelope(attrs) do
    %Envelope{}
    |> Envelope.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a envelope.

  ## Examples

      iex> update_envelope(envelope, %{field: new_value})
      {:ok, %Envelope{}}

      iex> update_envelope(envelope, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_envelope(%Envelope{} = envelope, attrs) do
    envelope
    |> Envelope.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a envelope.

  ## Examples

      iex> delete_envelope(envelope)
      {:ok, %Envelope{}}

      iex> delete_envelope(envelope)
      {:error, %Ecto.Changeset{}}

  """
  def delete_envelope(%Envelope{} = envelope) do
    Repo.delete(envelope)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking envelope changes.

  ## Examples

      iex> change_envelope(envelope)
      %Ecto.Changeset{data: %Envelope{}}

  """
  def change_envelope(%Envelope{} = envelope, attrs \\ %{}) do
    Envelope.changeset(envelope, attrs)
  end

  alias EnvelopeBudget.Budget.Income

  @doc """
  Returns the list of incomes.

  ## Examples

      iex> list_incomes()
      [%Income{}, ...]

  """
  def list_incomes do
    Repo.all(Income)
  end

  @doc """
  Gets a single income.

  Raises `Ecto.NoResultsError` if the Income does not exist.

  ## Examples

      iex> get_income!(123)
      %Income{}

      iex> get_income!(456)
      ** (Ecto.NoResultsError)

  """
  def get_income!(id), do: Repo.get!(Income, id)

  @doc """
  Creates a income.

  ## Examples

      iex> create_income(%{field: value})
      {:ok, %Income{}}

      iex> create_income(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_income(attrs) do
    %Income{}
    |> Income.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a income.

  ## Examples

      iex> update_income(income, %{field: new_value})
      {:ok, %Income{}}

      iex> update_income(income, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_income(%Income{} = income, attrs) do
    income
    |> Income.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a income.

  ## Examples

      iex> delete_income(income)
      {:ok, %Income{}}

      iex> delete_income(income)
      {:error, %Ecto.Changeset{}}

  """
  def delete_income(%Income{} = income) do
    Repo.delete(income)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking income changes.

  ## Examples

      iex> change_income(income)
      %Ecto.Changeset{data: %Income{}}

  """
  def change_income(%Income{} = income, attrs \\ %{}) do
    Income.changeset(income, attrs)
  end

  alias EnvelopeBudget.Budget.Allocation

  @doc """
  Returns the list of allocations.

  ## Examples

      iex> list_allocations()
      [%Allocation{}, ...]

  """
  def list_allocations do
    Repo.all(Allocation)
  end

  @doc """
  Gets a single allocation.

  Raises `Ecto.NoResultsError` if the Allocation does not exist.

  ## Examples

      iex> get_allocation!(123)
      %Allocation{}

      iex> get_allocation!(456)
      ** (Ecto.NoResultsError)

  """
  def get_allocation!(id), do: Repo.get!(Allocation, id)

  @doc """
  Creates a allocation.

  ## Examples

      iex> create_allocation(%{field: value})
      {:ok, %Allocation{}}

      iex> create_allocation(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_allocation(attrs) do
    %Allocation{}
    |> Allocation.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a allocation.

  ## Examples

      iex> update_allocation(allocation, %{field: new_value})
      {:ok, %Allocation{}}

      iex> update_allocation(allocation, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_allocation(%Allocation{} = allocation, attrs) do
    allocation
    |> Allocation.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a allocation.

  ## Examples

      iex> delete_allocation(allocation)
      {:ok, %Allocation{}}

      iex> delete_allocation(allocation)
      {:error, %Ecto.Changeset{}}

  """
  def delete_allocation(%Allocation{} = allocation) do
    Repo.delete(allocation)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking allocation changes.

  ## Examples

      iex> change_allocation(allocation)
      %Ecto.Changeset{data: %Allocation{}}

  """
  def change_allocation(%Allocation{} = allocation, attrs \\ %{}) do
    Allocation.changeset(allocation, attrs)
  end

  alias EnvelopeBudget.Budget.Expense

  @doc """
  Returns the list of expenses.

  ## Examples

      iex> list_expenses()
      [%Expense{}, ...]

  """
  def list_expenses do
    Repo.all(Expense)
  end

  @doc """
  Gets a single expense.

  Raises `Ecto.NoResultsError` if the Expense does not exist.

  ## Examples

      iex> get_expense!(123)
      %Expense{}

      iex> get_expense!(456)
      ** (Ecto.NoResultsError)

  """
  def get_expense!(id), do: Repo.get!(Expense, id)

  @doc """
  Creates a expense.

  ## Examples

      iex> create_expense(%{field: value})
      {:ok, %Expense{}}

      iex> create_expense(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_expense(attrs) do
    %Expense{}
    |> Expense.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a expense.

  ## Examples

      iex> update_expense(expense, %{field: new_value})
      {:ok, %Expense{}}

      iex> update_expense(expense, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_expense(%Expense{} = expense, attrs) do
    expense
    |> Expense.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a expense.

  ## Examples

      iex> delete_expense(expense)
      {:ok, %Expense{}}

      iex> delete_expense(expense)
      {:error, %Ecto.Changeset{}}

  """
  def delete_expense(%Expense{} = expense) do
    Repo.delete(expense)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking expense changes.

  ## Examples

      iex> change_expense(expense)
      %Ecto.Changeset{data: %Expense{}}

  """
  def change_expense(%Expense{} = expense, attrs \\ %{}) do
    Expense.changeset(expense, attrs)
  end
end
