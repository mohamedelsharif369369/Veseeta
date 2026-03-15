defmodule ClinicApiWeb.DoctorHTML do
  use ClinicApiWeb, :html

  embed_templates "doctor_html/*"

  @doc """
  Renders a doctor form.

  The form is defined in the template at
  doctor_html/doctor_form.html.heex
  """
  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :return_to, :string, default: nil

  def doctor_form(assigns)
end
