defmodule EnvelopeBudgetWeb.ErrorHTMLTest do
  use EnvelopeBudgetWeb.ConnCase, async: true

  # Bring render_to_string/4 for testing custom views
  import Phoenix.Template, only: [render_to_string: 4]

  test "renders 404.html" do
    assert render_to_string(EnvelopeBudgetWeb.ErrorHTML, "404", "html", []) == "Not Found"
  end

  test "renders 500.html" do
    assert render_to_string(EnvelopeBudgetWeb.ErrorHTML, "500", "html", []) == "Internal Server Error"
  end
end
