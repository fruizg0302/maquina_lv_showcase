defmodule MaquinaLvShowcaseWeb.PageController do
  use MaquinaLvShowcaseWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
