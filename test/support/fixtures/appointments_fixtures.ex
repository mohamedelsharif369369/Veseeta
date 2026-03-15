defmodule ClinicApi.AppointmentsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `ClinicApi.Appointments` context.
  """

  @doc """
  Generate a appointment.
  """
  def appointment_fixture(attrs \\ %{}) do
    {:ok, appointment} =
      attrs
      |> Enum.into(%{
        date: ~U[2026-03-14 01:35:00Z]
      })
      |> ClinicApi.Appointments.create_appointment()

    appointment
  end
end
