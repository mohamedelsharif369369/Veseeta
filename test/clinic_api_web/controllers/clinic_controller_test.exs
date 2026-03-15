defmodule ClinicApiWeb.ClinicControllerTest do
  use ClinicApiWeb.ConnCase

  import ClinicApi.ClinicsFixtures

  @create_attrs %{name: "some name", address: "some address", phone: "some phone"}
  @update_attrs %{name: "some updated name", address: "some updated address", phone: "some updated phone"}
  @invalid_attrs %{name: nil, address: nil, phone: nil}

  describe "index" do
    test "lists all clinics", %{conn: conn} do
      conn = get(conn, ~p"/clinics")
      assert html_response(conn, 200) =~ "Listing Clinics"
    end
  end

  describe "new clinic" do
    test "renders form", %{conn: conn} do
      conn = get(conn, ~p"/clinics/new")
      assert html_response(conn, 200) =~ "New Clinic"
    end
  end

  describe "create clinic" do
    test "redirects to show when data is valid", %{conn: conn} do
      conn = post(conn, ~p"/clinics", clinic: @create_attrs)

      assert %{id: id} = redirected_params(conn)
      assert redirected_to(conn) == ~p"/clinics/#{id}"

      conn = get(conn, ~p"/clinics/#{id}")
      assert html_response(conn, 200) =~ "Clinic #{id}"
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post(conn, ~p"/clinics", clinic: @invalid_attrs)
      assert html_response(conn, 200) =~ "New Clinic"
    end
  end

  describe "edit clinic" do
    setup [:create_clinic]

    test "renders form for editing chosen clinic", %{conn: conn, clinic: clinic} do
      conn = get(conn, ~p"/clinics/#{clinic}/edit")
      assert html_response(conn, 200) =~ "Edit Clinic"
    end
  end

  describe "update clinic" do
    setup [:create_clinic]

    test "redirects when data is valid", %{conn: conn, clinic: clinic} do
      conn = put(conn, ~p"/clinics/#{clinic}", clinic: @update_attrs)
      assert redirected_to(conn) == ~p"/clinics/#{clinic}"

      conn = get(conn, ~p"/clinics/#{clinic}")
      assert html_response(conn, 200) =~ "some updated name"
    end

    test "renders errors when data is invalid", %{conn: conn, clinic: clinic} do
      conn = put(conn, ~p"/clinics/#{clinic}", clinic: @invalid_attrs)
      assert html_response(conn, 200) =~ "Edit Clinic"
    end
  end

  describe "delete clinic" do
    setup [:create_clinic]

    test "deletes chosen clinic", %{conn: conn, clinic: clinic} do
      conn = delete(conn, ~p"/clinics/#{clinic}")
      assert redirected_to(conn) == ~p"/clinics"

      assert_error_sent 404, fn ->
        get(conn, ~p"/clinics/#{clinic}")
      end
    end
  end

  defp create_clinic(_) do
    clinic = clinic_fixture()

    %{clinic: clinic}
  end
end
