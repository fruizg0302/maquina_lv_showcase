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

    live_session :showcase, on_mount: [MaquinaLvShowcaseWeb.Hooks.CurrentPath] do
      live "/", HomeLive
    end
  end

  # Other scopes may use custom stacks.
  # scope "/api", MaquinaLvShowcaseWeb do
  #   pipe_through :api
  # end
end
