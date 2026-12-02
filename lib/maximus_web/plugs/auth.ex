defmodule MaximusWeb.Plugs.Auth do
  @moduledoc """
  `fetch_current_user/2` carrega o aluno logado (pela sessão) em `conn.assigns.current_user`.
  `require_auth/2` devolve 401 quando não há aluno logado.
  """

  import Plug.Conn
  import Phoenix.Controller

  alias Maximus.Accounts

  def fetch_current_user(conn, _opts) do
    user = get_session(conn, :user_id) && Accounts.get_user(get_session(conn, :user_id))
    assign(conn, :current_user, user)
  end

  def require_auth(%{assigns: %{current_user: %{}}} = conn, _opts), do: conn

  def require_auth(conn, _opts) do
    conn
    |> put_status(:unauthorized)
    |> put_view(json: MaximusWeb.ErrorJSON)
    |> render(:"401")
    |> halt()
  end
end
