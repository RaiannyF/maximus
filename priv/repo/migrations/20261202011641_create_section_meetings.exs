defmodule Maximus.Repo.Migrations.CreateSectionMeetings do
  use Ecto.Migration

  def change do
    create table(:section_meetings) do
      add :weekday, :integer, null: false
      add :starts_at, :time, null: false
      add :ends_at, :time, null: false
      add :room, :string
      add :section_id, references(:sections, on_delete: :delete_all), null: false

      timestamps(type: :utc_datetime)
    end

    create index(:section_meetings, [:section_id])
  end
end
