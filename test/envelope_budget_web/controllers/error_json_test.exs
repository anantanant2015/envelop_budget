defmodule EnvelopeBudgetWeb.ErrorJSONTest do
  use EnvelopeBudgetWeb.ConnCase, async: true

  test "renders 404" do
    assert EnvelopeBudgetWeb.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert EnvelopeBudgetWeb.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
