defmodule Maximus.Catalog.Professor do
  use Ecto.Schema
  import Ecto.Changeset

  schema "professors" do
    field :name, :string
    field :email, :string
    field :phone, :string
    field :office, :string
    field :department, :string
    field :education, {:array, :string}, default: []
    field :interests, {:array, :string}, default: []

    has_many :sections, Maximus.Catalog.Section

    timestamps(type: :utc_datetime)
  end

  def changeset(professor, attrs) do
    professor
    |> cast(attrs, [:name, :email, :phone, :office, :department, :education, :interests])
    |> validate_required([:name, :department])
  end
end
