defmodule ClinicApiWeb.AppointmentHTML do
  use ClinicApiWeb, :html

  embed_templates "appointment_html/*"

  @doc """
  Renders a appointment form.

  The form is defined in the template at
  appointment_html/appointment_form.html.heex
  """
  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :return_to, :string, default: nil

  def appointment_form(assigns)
end
