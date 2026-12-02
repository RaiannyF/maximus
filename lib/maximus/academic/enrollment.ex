defmodule Maximus.Academic.Enrollment do
  use Ecto.Schema
  import Ecto.Changeset

  @statuses ~w(em_andamento aprovado reprovado)

  schema "enrollments" do
    field :status, :string
    field :grade, :integer
    field :period, :string

    belongs_to :user, Maximus.Accounts.User
    belongs_to :section, Maximus.Catalog.Section

    timestamps(type: :utc_datetime)
  end

  def statuses, do: @statuses

  def changeset(enrollment, attrs) do
    enrollment
    |> cast(attrs, [:status, :grade, :period, :user_id, :section_id])
    |> validate_required([:status, :period, :user_id, :section_id])
    |> validate_inclusion(:status, @statuses)
    |> validate_number(:grade, greater_than_or_equal_to: 0, less_than_or_equal_to: 100)
    |> foreign_key_constraint(:user_id)
    |> foreign_key_constraint(:section_id)
  end
end
