defmodule EnvelopeBudgetWeb.Router do
  use EnvelopeBudgetWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {EnvelopeBudgetWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", EnvelopeBudgetWeb do
    pipe_through :browser

    get "/", PageController, :home

    live "/envelopes", EnvelopeLive.Index, :index
    live "/envelopes/new", EnvelopeLive.Form, :new
    live "/envelopes/:id", EnvelopeLive.Show, :show
    live "/envelopes/:id/edit", EnvelopeLive.Form, :edit

    live "/incomes", IncomeLive.Index, :index
    live "/incomes/new", IncomeLive.Form, :new
    live "/incomes/:id", IncomeLive.Show, :show
    live "/incomes/:id/edit", IncomeLive.Form, :edit

    live "/allocations", AllocationLive.Index, :index
    live "/allocations/new", AllocationLive.Form, :new
    live "/allocations/:id", AllocationLive.Show, :show
    live "/allocations/:id/edit", AllocationLive.Form, :edit

    live "/expenses", ExpenseLive.Index, :index
    live "/expenses/new", ExpenseLive.Form, :new
    live "/expenses/:id", ExpenseLive.Show, :show
    live "/expenses/:id/edit", ExpenseLive.Form, :edit
  end

  # Other scopes may use custom stacks.
  # scope "/api", EnvelopeBudgetWeb do
  #   pipe_through :api
  # end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:envelope_budget, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: EnvelopeBudgetWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end
