defmodule Maximus.Catalog.SectionMeeting do
  use Ecto.Schema
  import Ecto.Changeset

  # weekday: 1 = segunda ... 5 = sexta (mesma convenção de Date.day_of_week/1)
  schema "section_meetings" do
    field :weekday, :integer
    field :starts_at, :time
    field :ends_at, :time
    field :room, :string

    belongs_to :section, Maximus.Catalog.Section

    timestamps(type: :utc_datetime)
  end

  def changeset(meeting, attrs) do
    meeting
    |> cast(attrs, [:weekday, :starts_at, :ends_at, :room, :section_id])
    |> validate_required([:weekday, :starts_at, :ends_at, :section_id])
    |> validate_inclusion(:weekday, 1..7)
    |> validate_time_range()
    |> foreign_key_constraint(:section_id)
  end

  defp validate_time_range(changeset) do
    starts_at = get_field(changeset, :starts_at)
    ends_at = get_field(changeset, :ends_at)

    if starts_at && ends_at && Time.compare(starts_at, ends_at) != :lt do
      add_error(changeset, :ends_at, "deve ser depois do horário de início")
    else
      changeset
    end
  end
end
