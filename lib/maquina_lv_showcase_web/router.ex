defmodule MaquinaLvShowcaseWeb.Router do
  use MaquinaLvShowcaseWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {MaquinaLvShowcaseWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", MaquinaLvShowcaseWeb do
    pipe_through :browser

    live_session :showcase,
      layout: {MaquinaLvShowcaseWeb.Layouts, :app},
      on_mount: [MaquinaLvShowcaseWeb.Hooks.CurrentPath] do
      live "/", HomeLive

      # Simple
      live "/components/badge", ComponentLive.BadgeLive
      live "/components/dropdown", ComponentLive.DropdownLive
      live "/components/header", ComponentLive.HeaderLive
      live "/components/icon", ComponentLive.IconLive
      live "/components/separator", ComponentLive.SeparatorLive

      # Composite
      live "/components/alert", ComponentLive.AlertLive
      live "/components/breadcrumbs", ComponentLive.BreadcrumbsLive
      live "/components/card", ComponentLive.CardLive
      live "/components/empty", ComponentLive.EmptyLive
      live "/components/form", ComponentLive.FormLive
      live "/components/pagination", ComponentLive.PaginationLive
      live "/components/stats", ComponentLive.StatsLive
      live "/components/table", ComponentLive.TableLive

      # Interactive
      live "/components/calendar", ComponentLive.CalendarLive
      live "/components/combobox", ComponentLive.ComboboxLive
      live "/components/date-picker", ComponentLive.DatePickerLive
      live "/components/dropdown-menu", ComponentLive.DropdownMenuLive
      live "/components/menu-button", ComponentLive.MenuButtonLive
      live "/components/sidebar", ComponentLive.SidebarLive
      live "/components/toast", ComponentLive.ToastLive
      live "/components/toggle-group", ComponentLive.ToggleGroupLive
    end
  end

  # Other scopes may use custom stacks.
  # scope "/api", MaquinaLvShowcaseWeb do
  #   pipe_through :api
  # end
end
