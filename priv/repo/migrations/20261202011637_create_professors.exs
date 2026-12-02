defmodule Maximus.Repo.Migrations.CreateProfessors do
  use Ecto.Migration

  def change do
    create table(:professors) do
      add :name, :string, null: false
      add :email, :string
      add :phone, :string
      add :office, :string
      add :department, :string, null: false
      add :education, {:array, :string}, null: false, default: []
      add :interests, {:array, :string}, null: false, default: []

      timestamps(type: :utc_datetime)
    end

    create index(:professors, [:department])
  end
end
