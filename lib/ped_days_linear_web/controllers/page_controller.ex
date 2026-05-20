defmodule PedDaysLinearWeb.PageController do
  use PedDaysLinearWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
