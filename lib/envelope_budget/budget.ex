defmodule EnvelopeBudget.Budget do
  @moduledoc """
  The Budget context.
  """

  import Ecto.Query, warn: false
  alias EnvelopeBudget.Repo

  alias EnvelopeBudget.Budget.Envelope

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
end
