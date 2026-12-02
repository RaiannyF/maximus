defmodule Maximus.Catalog.Section do
  use Ecto.Schema
  import Ecto.Changeset

  schema "sections" do
    field :number, :string
    field :vacancies, :integer
    field :term, :string

    belongs_to :course, Maximus.Catalog.Course
    belongs_to :professor, Maximus.Catalog.Professor
    has_many :meetings, Maximus.Catalog.SectionMeeting
    has_many :enrollments, Maximus.Academic.Enrollment

    timestamps(type: :utc_datetime)
  end

  def changeset(section, attrs) do
    section
    |> cast(attrs, [:number, :vacancies, :term, :course_id, :professor_id])
    |> validate_required([:number, :vacancies, :term, :course_id])
    |> validate_number(:vacancies, greater_than_or_equal_to: 0, message: "sem vagas disponíveis")
    |> check_constraint(:vacancies,
      name: :vacancies_must_be_non_negative,
      message: "sem vagas disponíveis"
    )
    |> unique_constraint([:course_id, :term, :number])
    |> foreign_key_constraint(:course_id)
    |> foreign_key_constraint(:professor_id)
  end
end
