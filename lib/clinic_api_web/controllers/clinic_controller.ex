defmodule ClinicApiWeb.ClinicController do
  use ClinicApiWeb, :controller

  alias ClinicApi.Clinics
  alias ClinicApi.Clinics.Clinic

  def index(conn, _params) do
    clinics = Clinics.list_clinics()
    render(conn, :index, clinics: clinics)
  end

  def new(conn, _params) do
    changeset = Clinics.change_clinic(%Clinic{})
    render(conn, :new, changeset: changeset)
  end

  def create(conn, %{"clinic" => clinic_params}) do
    case Clinics.create_clinic(clinic_params) do
      {:ok, clinic} ->
        conn
        |> put_flash(:info, "Clinic created successfully.")
        |> redirect(to: ~p"/clinics/#{clinic}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :new, changeset: changeset)
    end
  end

  def show(conn, %{"id" => id}) do
    clinic = Clinics.get_clinic!(id)
    render(conn, :show, clinic: clinic)
  end

  def edit(conn, %{"id" => id}) do
    clinic = Clinics.get_clinic!(id)
    changeset = Clinics.change_clinic(clinic)
    render(conn, :edit, clinic: clinic, changeset: changeset)
  end

  def update(conn, %{"id" => id, "clinic" => clinic_params}) do
    clinic = Clinics.get_clinic!(id)

    case Clinics.update_clinic(clinic, clinic_params) do
      {:ok, clinic} ->
        conn
        |> put_flash(:info, "Clinic updated successfully.")
        |> redirect(to: ~p"/clinics/#{clinic}")

      {:error, %Ecto.Changeset{} = changeset} ->
        render(conn, :edit, clinic: clinic, changeset: changeset)
    end
  end

  def delete(conn, %{"id" => id}) do
    clinic = Clinics.get_clinic!(id)
    {:ok, _clinic} = Clinics.delete_clinic(clinic)

    conn
    |> put_flash(:info, "Clinic deleted successfully.")
    |> redirect(to: ~p"/clinics")
  end
end
