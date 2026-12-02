defmodule MaximusWeb.SessionController do
  use MaximusWeb, :controller

  alias Maximus.Accounts

  action_fallback MaximusWeb.FallbackController

  def create(conn, params) do
    case Accounts.authenticate(params["login"], params["password"]) do
      {:ok, user} ->
        conn
        |> configure_session(renew: true)
        |> put_session(:user_id, user.id)
        |> json(%{data: user_json(user)})

      {:error, :invalid_credentials} ->
        conn
        |> put_status(:unauthorized)
        |> json(%{errors: %{detail: "E-mail/matrícula ou senha inválidos"}})
    end
  end

  def delete(conn, _params) do
    conn
    |> configure_session(drop: true)
    |> send_resp(:no_content, "")
  end

  def show(conn, _params) do
    json(conn, %{data: user_json(conn.assigns.current_user)})
  end

  defp user_json(user) do
    %{
      id: user.id,
      name: user.name,
      email: user.email,
      registration: user.registration,
      course: user.course,
      required_credits: user.required_credits
    }
  end
end
