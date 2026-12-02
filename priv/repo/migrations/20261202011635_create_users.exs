defmodule Maximus.Repo.Migrations.CreateUsers do
  use Ecto.Migration

  def change do
    create table(:users) do
      add :name, :string, null: false
      add :email, :string, null: false
      add :registration, :string, null: false
      add :hashed_password, :string, null: false
      add :course, :string, null: false
      add :required_credits, :integer, null: false

      timestamps(type: :utc_datetime)
    end

    create unique_index(:users, [:registration])
    create unique_index(:users, [:email])
  end
end
