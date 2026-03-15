defmodule ClinicApi.DoctorsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `ClinicApi.Doctors` context.
  """

  @doc """
  Generate a doctor.
  """
  def doctor_fixture(attrs \\ %{}) do
    {:ok, doctor} =
      attrs
      |> Enum.into(%{
        name: "some name",
        specialty: "some specialty"
      })
      |> ClinicApi.Doctors.create_doctor()

    doctor
  end
end
