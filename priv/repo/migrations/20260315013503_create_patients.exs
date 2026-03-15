defmodule ClinicApi.Repo.Migrations.CreatePatients do
  use Ecto.Migration

  def change do
    create table(:patients) do
      add :name, :string
      add :phone, :string
      add :email, :string

      timestamps(type: :utc_datetime)
    end
  end
end
