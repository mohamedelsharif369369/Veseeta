defmodule ClinicApiWeb.ClinicHTML do
  use ClinicApiWeb, :html

  embed_templates "clinic_html/*"

  @doc """
  Renders a clinic form.

  The form is defined in the template at
  clinic_html/clinic_form.html.heex
  """
  attr :changeset, Ecto.Changeset, required: true
  attr :action, :string, required: true
  attr :return_to, :string, default: nil

  def clinic_form(assigns)
end
