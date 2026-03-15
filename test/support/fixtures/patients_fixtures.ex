defmodule ClinicApi.PatientsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `ClinicApi.Patients` context.
  """

  @doc """
  Generate a patient.
  """
  def patient_fixture(attrs \\ %{}) do
    {:ok, patient} =
      attrs
      |> Enum.into(%{
        email: "some email",
        name: "some name",
        phone: "some phone"
      })
      |> ClinicApi.Patients.create_patient()

    patient
  end
end
