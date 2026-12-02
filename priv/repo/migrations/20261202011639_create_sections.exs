defmodule Maximus.Repo.Migrations.CreateSections do
  use Ecto.Migration

  def change do
    create table(:sections) do
      add :number, :string, null: false
      add :vacancies, :integer, null: false
      add :term, :string, null: false
      add :course_id, references(:courses, on_delete: :delete_all), null: false
      add :professor_id, references(:professors, on_delete: :nilify_all)

      timestamps(type: :utc_datetime)
    end

    create index(:sections, [:course_id])
    create index(:sections, [:professor_id])
    create unique_index(:sections, [:course_id, :term, :number])
    create constraint(:sections, :vacancies_must_be_non_negative, check: "vacancies >= 0")
  end
end
