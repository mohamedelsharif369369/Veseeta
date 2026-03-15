defmodule ClinicApi.Repo.Migrations.CreateDoctors do
  use Ecto.Migration

  def change do
    create table(:doctors) do
      add :name, :string
      add :specialty, :string
      add :clinic_id, references(:clinics, on_delete: :nothing)

      timestamps(type: :utc_datetime)
    end

    create index(:doctors, [:clinic_id])
  end
end
