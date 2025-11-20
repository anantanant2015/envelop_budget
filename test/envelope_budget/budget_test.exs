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
end
