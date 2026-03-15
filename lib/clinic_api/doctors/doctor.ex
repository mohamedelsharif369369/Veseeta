defmodule ClinicApi.Doctors.Doctor do
  use Ecto.Schema
  import Ecto.Changeset

  schema "doctors" do
    field :name, :string
    field :specialty, :string
    field :clinic_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(doctor, attrs) do
    doctor
    |> cast(attrs, [:name, :specialty])
    |> validate_required([:name, :specialty])
  end
end
