defmodule ClinicApi.Clinics.Clinic do
  use Ecto.Schema
  import Ecto.Changeset

  schema "clinics" do
    field :name, :string
    field :address, :string
    field :phone, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(clinic, attrs) do
    clinic
    |> cast(attrs, [:name, :address, :phone])
    |> validate_required([:name, :address, :phone])
  end
end
