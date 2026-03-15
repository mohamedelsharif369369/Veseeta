defmodule ClinicApiWeb.PageController do
  use ClinicApiWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
