defmodule MaximusWeb.FallbackController do
  @moduledoc """
  Converte os retornos de erro dos contextos em respostas HTTP.

  Nos controllers, use `action_fallback MaximusWeb.FallbackController` e devolva:

    * `{:error, %Ecto.Changeset{}}`   -> 422 com os erros por campo
    * `{:error, :not_found}`          -> 404
    * `{:error, :forbidden}`          -> 403
    * `{:error, :unauthorized}`       -> 401
    * `{:error, "mensagem"}`          -> 422 com a mensagem (regras de negócio)
  """

  use MaximusWeb, :controller

  alias MaximusWeb.ErrorJSON

  def call(conn, {:error, %Ecto.Changeset{} = changeset}) do
    conn
    |> put_status(:unprocessable_entity)
    |> put_view(json: ErrorJSON)
    |> render(:changeset, changeset: changeset)
  end

  def call(conn, {:error, status}) when status in [:not_found, :forbidden, :unauthorized] do
    conn
    |> put_status(status)
    |> put_view(json: ErrorJSON)
    |> render(:"#{Plug.Conn.Status.code(status)}")
  end

  def call(conn, {:error, message}) when is_binary(message) do
    conn
    |> put_status(:unprocessable_entity)
    |> put_view(json: ErrorJSON)
    |> render(:message, message: message)
  end
end
