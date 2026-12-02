defmodule Maximus.Catalog.Course do
  use Ecto.Schema
  import Ecto.Changeset

  schema "courses" do
    field :code, :string
    field :name, :string
    field :credits, :integer
    field :workload, :integer
    field :semester, :integer
    field :syllabus, :string
    field :department, :string

    has_many :sections, Maximus.Catalog.Section

    many_to_many :prerequisites, __MODULE__,
      join_through: "course_prerequisites",
      join_keys: [course_id: :id, prerequisite_id: :id]

    many_to_many :dependents, __MODULE__,
      join_through: "course_prerequisites",
      join_keys: [prerequisite_id: :id, course_id: :id]

    timestamps(type: :utc_datetime)
  end

  def changeset(course, attrs) do
    course
    |> cast(attrs, [:code, :name, :credits, :workload, :semester, :syllabus, :department])
    |> validate_required([:code, :name, :credits, :workload, :department])
    |> validate_number(:credits, greater_than_or_equal_to: 0)
    |> validate_number(:workload, greater_than_or_equal_to: 0)
    |> unique_constraint(:code, message: "já está em uso")
  end
end
