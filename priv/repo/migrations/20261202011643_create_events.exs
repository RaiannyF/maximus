defmodule Maximus.Repo.Migrations.CreateEvents do
  use Ecto.Migration

  def change do
    create table(:events) do
      add :title, :string, null: false
      add :date, :date, null: false
      add :kind, :string, null: false

      timestamps(type: :utc_datetime)
    end

    create index(:events, [:date])
  end
end
