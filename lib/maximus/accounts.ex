defmodule Maximus.Accounts do
  @moduledoc """
  Usuários (alunos) e autenticação.
  """

  alias Maximus.Repo
  alias Maximus.Accounts.User

  def get_user(id), do: Repo.get(User, id)

  def register_user(attrs) do
    %User{}
    |> User.registration_changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Autentica pelo e-mail ou pela matrícula.
  """
  def authenticate(login, password) when is_binary(login) and is_binary(password) do
    login = String.trim(login)

    user =
      Repo.get_by(User, email: String.downcase(login)) || Repo.get_by(User, registration: login)

    if User.valid_password?(user, password) do
      {:ok, user}
    else
      {:error, :invalid_credentials}
    end
  end

  def authenticate(_, _), do: {:error, :invalid_credentials}
end
