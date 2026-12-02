defmodule Maximus.Accounts.User do
  use Ecto.Schema
  import Ecto.Changeset

  schema "users" do
    field :name, :string
    field :email, :string
    field :registration, :string
    field :course, :string
    field :required_credits, :integer
    field :password, :string, virtual: true, redact: true
    field :hashed_password, :string, redact: true

    has_many :enrollments, Maximus.Academic.Enrollment

    timestamps(type: :utc_datetime)
  end

  def registration_changeset(user, attrs) do
    user
    |> cast(attrs, [:name, :email, :registration, :course, :required_credits, :password])
    |> validate_required([:name, :email, :registration, :course, :required_credits, :password])
    |> update_change(:email, &String.downcase/1)
    |> validate_format(:email, ~r/^[^\s]+@[^\s]+$/, message: "deve ser um e-mail válido")
    |> validate_length(:password, min: 6, message: "deve ter pelo menos 6 caracteres")
    |> validate_number(:required_credits, greater_than: 0)
    |> unique_constraint(:email, message: "já está em uso")
    |> unique_constraint(:registration, message: "já está em uso")
    |> hash_password()
  end

  defp hash_password(%Ecto.Changeset{valid?: true, changes: %{password: password}} = changeset) do
    changeset
    |> put_change(:hashed_password, Bcrypt.hash_pwd_salt(password))
    |> delete_change(:password)
  end

  defp hash_password(changeset), do: changeset

  def valid_password?(%__MODULE__{hashed_password: hashed}, password)
      when is_binary(hashed) and is_binary(password) do
    Bcrypt.verify_pass(password, hashed)
  end

  def valid_password?(_, _) do
    Bcrypt.no_user_verify()
    false
  end
end
