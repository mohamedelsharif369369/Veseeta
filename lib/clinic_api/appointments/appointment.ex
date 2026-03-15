defmodule ClinicApi.Appointments.Appointment do
  use Ecto.Schema
  import Ecto.Changeset

  schema "appointments" do
    field :date, :utc_datetime
    field :doctor_id, :id
    field :patient_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(appointment, attrs) do
    appointment
    |> cast(attrs, [:date])
    |> validate_required([:date])
  end
end
