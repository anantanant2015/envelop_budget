defmodule EnvelopeBudget.BudgetTest do
  use EnvelopeBudget.DataCase

  alias EnvelopeBudget.Budget

  describe "envelopes" do
    alias EnvelopeBudget.Budget.Envelope

    import EnvelopeBudget.BudgetFixtures

    @invalid_attrs %{name: nil, balance: nil}

    test "list_envelopes/0 returns all envelopes" do
      envelope = envelope_fixture()
      assert Budget.list_envelopes() == [envelope]
    end

    test "get_envelope!/1 returns the envelope with given id" do
      envelope = envelope_fixture()
      assert Budget.get_envelope!(envelope.id) == envelope
    end

    test "create_envelope/1 with valid data creates a envelope" do
      valid_attrs = %{name: "some name", balance: "120.5"}

      assert {:ok, %Envelope{} = envelope} = Budget.create_envelope(valid_attrs)
      assert envelope.name == "some name"
      assert envelope.balance == Decimal.new("120.5")
    end

    test "create_envelope/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Budget.create_envelope(@invalid_attrs)
    end

    test "update_envelope/2 with valid data updates the envelope" do
      envelope = envelope_fixture()
      update_attrs = %{name: "some updated name", balance: "456.7"}

      assert {:ok, %Envelope{} = envelope} = Budget.update_envelope(envelope, update_attrs)
      assert envelope.name == "some updated name"
      assert envelope.balance == Decimal.new("456.7")
    end

    test "update_envelope/2 with invalid data returns error changeset" do
      envelope = envelope_fixture()
      assert {:error, %Ecto.Changeset{}} = Budget.update_envelope(envelope, @invalid_attrs)
      assert envelope == Budget.get_envelope!(envelope.id)
    end

    test "delete_envelope/1 deletes the envelope" do
      envelope = envelope_fixture()
      assert {:ok, %Envelope{}} = Budget.delete_envelope(envelope)
      assert_raise Ecto.NoResultsError, fn -> Budget.get_envelope!(envelope.id) end
    end

    test "change_envelope/1 returns a envelope changeset" do
      envelope = envelope_fixture()
      assert %Ecto.Changeset{} = Budget.change_envelope(envelope)
    end
  end

  describe "incomes" do
    alias EnvelopeBudget.Budget.Income

    import EnvelopeBudget.BudgetFixtures

    @invalid_attrs %{period: nil, amount: nil}

    test "list_incomes/0 returns all incomes" do
      income = income_fixture()
      assert Budget.list_incomes() == [income]
    end

    test "get_income!/1 returns the income with given id" do
      income = income_fixture()
      assert Budget.get_income!(income.id) == income
    end

    test "create_income/1 with valid data creates a income" do
      valid_attrs = %{period: "some period", amount: "120.5"}

      assert {:ok, %Income{} = income} = Budget.create_income(valid_attrs)
      assert income.period == "some period"
      assert income.amount == Decimal.new("120.5")
    end

    test "create_income/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Budget.create_income(@invalid_attrs)
    end

    test "update_income/2 with valid data updates the income" do
      income = income_fixture()
      update_attrs = %{period: "some updated period", amount: "456.7"}

      assert {:ok, %Income{} = income} = Budget.update_income(income, update_attrs)
      assert income.period == "some updated period"
      assert income.amount == Decimal.new("456.7")
    end

    test "update_income/2 with invalid data returns error changeset" do
      income = income_fixture()
      assert {:error, %Ecto.Changeset{}} = Budget.update_income(income, @invalid_attrs)
      assert income == Budget.get_income!(income.id)
    end

    test "delete_income/1 deletes the income" do
      income = income_fixture()
      assert {:ok, %Income{}} = Budget.delete_income(income)
      assert_raise Ecto.NoResultsError, fn -> Budget.get_income!(income.id) end
    end

    test "change_income/1 returns a income changeset" do
      income = income_fixture()
      assert %Ecto.Changeset{} = Budget.change_income(income)
    end
  end

  describe "allocations" do
    alias EnvelopeBudget.Budget.Allocation

    import EnvelopeBudget.BudgetFixtures

    @invalid_attrs %{amount: nil}

    test "list_allocations/0 returns all allocations" do
      allocation = allocation_fixture()
      assert Budget.list_allocations() == [allocation]
    end

    test "get_allocation!/1 returns the allocation with given id" do
      allocation = allocation_fixture()
      assert Budget.get_allocation!(allocation.id) == allocation
    end

    test "create_allocation/1 with valid data creates a allocation" do
      valid_attrs = %{amount: "120.5"}

      assert {:ok, %Allocation{} = allocation} = Budget.create_allocation(valid_attrs)
      assert allocation.amount == Decimal.new("120.5")
    end

    test "create_allocation/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Budget.create_allocation(@invalid_attrs)
    end

    test "update_allocation/2 with valid data updates the allocation" do
      allocation = allocation_fixture()
      update_attrs = %{amount: "456.7"}

      assert {:ok, %Allocation{} = allocation} = Budget.update_allocation(allocation, update_attrs)
      assert allocation.amount == Decimal.new("456.7")
    end

    test "update_allocation/2 with invalid data returns error changeset" do
      allocation = allocation_fixture()
      assert {:error, %Ecto.Changeset{}} = Budget.update_allocation(allocation, @invalid_attrs)
      assert allocation == Budget.get_allocation!(allocation.id)
    end

    test "delete_allocation/1 deletes the allocation" do
      allocation = allocation_fixture()
      assert {:ok, %Allocation{}} = Budget.delete_allocation(allocation)
      assert_raise Ecto.NoResultsError, fn -> Budget.get_allocation!(allocation.id) end
    end

    test "change_allocation/1 returns a allocation changeset" do
      allocation = allocation_fixture()
      assert %Ecto.Changeset{} = Budget.change_allocation(allocation)
    end
  end

  describe "expenses" do
    alias EnvelopeBudget.Budget.Expense

    import EnvelopeBudget.BudgetFixtures

    @invalid_attrs %{description: nil, amount: nil, spent_at: nil}

    test "list_expenses/0 returns all expenses" do
      expense = expense_fixture()
      assert Budget.list_expenses() == [expense]
    end

    test "get_expense!/1 returns the expense with given id" do
      expense = expense_fixture()
      assert Budget.get_expense!(expense.id) == expense
    end

    test "create_expense/1 with valid data creates a expense" do
      valid_attrs = %{description: "some description", amount: "120.5", spent_at: ~U[2025-11-19 04:59:00Z]}

      assert {:ok, %Expense{} = expense} = Budget.create_expense(valid_attrs)
      assert expense.description == "some description"
      assert expense.amount == Decimal.new("120.5")
      assert expense.spent_at == ~U[2025-11-19 04:59:00Z]
    end

    test "create_expense/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Budget.create_expense(@invalid_attrs)
    end

    test "update_expense/2 with valid data updates the expense" do
      expense = expense_fixture()
      update_attrs = %{description: "some updated description", amount: "456.7", spent_at: ~U[2025-11-20 04:59:00Z]}

      assert {:ok, %Expense{} = expense} = Budget.update_expense(expense, update_attrs)
      assert expense.description == "some updated description"
      assert expense.amount == Decimal.new("456.7")
      assert expense.spent_at == ~U[2025-11-20 04:59:00Z]
    end

    test "update_expense/2 with invalid data returns error changeset" do
      expense = expense_fixture()
      assert {:error, %Ecto.Changeset{}} = Budget.update_expense(expense, @invalid_attrs)
      assert expense == Budget.get_expense!(expense.id)
    end

    test "delete_expense/1 deletes the expense" do
      expense = expense_fixture()
      assert {:ok, %Expense{}} = Budget.delete_expense(expense)
      assert_raise Ecto.NoResultsError, fn -> Budget.get_expense!(expense.id) end
    end

    test "change_expense/1 returns a expense changeset" do
      expense = expense_fixture()
      assert %Ecto.Changeset{} = Budget.change_expense(expense)
    end
  end
end
