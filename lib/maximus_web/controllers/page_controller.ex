defmodule MaximusWeb.PageController do
  use MaximusWeb, :controller

  def index(conn, _params) do
    redirect(conn, to: "/pages/schedule.html")
  end
end
