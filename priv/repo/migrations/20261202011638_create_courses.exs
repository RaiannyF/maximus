defmodule Maximus.Repo.Migrations.CreateCourses do
  use Ecto.Migration

  def change do
    create table(:courses) do
      add :code, :string, null: false
      add :name, :string, null: false
      add :credits, :integer, null: false
      add :workload, :integer, null: false
      add :semester, :integer
      add :syllabus, :text
      add :department, :string, null: false

      timestamps(type: :utc_datetime)
    end

    create unique_index(:courses, [:code])
  end
end
