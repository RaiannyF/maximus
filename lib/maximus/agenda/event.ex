defmodule Maximus.Agenda.Event do
  use Ecto.Schema
  import Ecto.Changeset

  schema "events" do
    field :title, :string
    field :date, :date
    field :kind, :string

    timestamps(type: :utc_datetime)
  end

  def changeset(event, attrs) do
    event
    |> cast(attrs, [:title, :date, :kind])
    |> validate_required([:title, :date, :kind])
  end
end
