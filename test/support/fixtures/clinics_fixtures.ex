defmodule ClinicApi.ClinicsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `ClinicApi.Clinics` context.
  """

  @doc """
  Generate a clinic.
  """
  def clinic_fixture(attrs \\ %{}) do
    {:ok, clinic} =
      attrs
      |> Enum.into(%{
        address: "some address",
        name: "some name",
        phone: "some phone"
      })
      |> ClinicApi.Clinics.create_clinic()

    clinic
  end
end
