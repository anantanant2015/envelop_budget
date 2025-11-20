defmodule EnvelopeBudgetWeb.PageController do
  use EnvelopeBudgetWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
