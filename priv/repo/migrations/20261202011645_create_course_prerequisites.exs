defmodule Maximus.Repo.Migrations.CreateCoursePrerequisites do
  use Ecto.Migration

  def change do
    create table(:course_prerequisites, primary_key: false) do
      add :course_id, references(:courses, on_delete: :delete_all), null: false
      add :prerequisite_id, references(:courses, on_delete: :delete_all), null: false
    end

    create unique_index(:course_prerequisites, [:course_id, :prerequisite_id])
    create index(:course_prerequisites, [:prerequisite_id])
  end
end
