defmodule ClinicApi.Repo.Migrations.CreateClinics do
  use Ecto.Migration

  def change do
    create table(:clinics) do
      add :name, :string
      add :address, :string
      add :phone, :string

      timestamps(type: :utc_datetime)
    end
  end
end
