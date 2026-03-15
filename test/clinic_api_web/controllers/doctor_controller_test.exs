defmodule ClinicApiWeb.DoctorControllerTest do
  use ClinicApiWeb.ConnCase

  import ClinicApi.DoctorsFixtures

  @create_attrs %{name: "some name", specialty: "some specialty"}
  @update_attrs %{name: "some updated name", specialty: "some updated specialty"}
  @invalid_attrs %{name: nil, specialty: nil}

  describe "index" do
    test "lists all doctors", %{conn: conn} do
      conn = get(conn, ~p"/doctors")
      assert html_response(conn, 200) =~ "Listing Doctors"
    end
  end

  describe "new doctor" do
    test "renders form", %{conn: conn} do
      conn = get(conn, ~p"/doctors/new")
      assert html_response(conn, 200) =~ "New Doctor"
    end
  end

  describe "create doctor" do
    test "redirects to show when data is valid", %{conn: conn} do
      conn = post(conn, ~p"/doctors", doctor: @create_attrs)

      assert %{id: id} = redirected_params(conn)
      assert redirected_to(conn) == ~p"/doctors/#{id}"

      conn = get(conn, ~p"/doctors/#{id}")
      assert html_response(conn, 200) =~ "Doctor #{id}"
    end

    test "renders errors when data is invalid", %{conn: conn} do
      conn = post(conn, ~p"/doctors", doctor: @invalid_attrs)
      assert html_response(conn, 200) =~ "New Doctor"
    end
  end

  describe "edit doctor" do
    setup [:create_doctor]

    test "renders form for editing chosen doctor", %{conn: conn, doctor: doctor} do
      conn = get(conn, ~p"/doctors/#{doctor}/edit")
      assert html_response(conn, 200) =~ "Edit Doctor"
    end
  end

  describe "update doctor" do
    setup [:create_doctor]

    test "redirects when data is valid", %{conn: conn, doctor: doctor} do
      conn = put(conn, ~p"/doctors/#{doctor}", doctor: @update_attrs)
      assert redirected_to(conn) == ~p"/doctors/#{doctor}"

      conn = get(conn, ~p"/doctors/#{doctor}")
      assert html_response(conn, 200) =~ "some updated name"
    end

    test "renders errors when data is invalid", %{conn: conn, doctor: doctor} do
      conn = put(conn, ~p"/doctors/#{doctor}", doctor: @invalid_attrs)
      assert html_response(conn, 200) =~ "Edit Doctor"
    end
  end

  describe "delete doctor" do
    setup [:create_doctor]

    test "deletes chosen doctor", %{conn: conn, doctor: doctor} do
      conn = delete(conn, ~p"/doctors/#{doctor}")
      assert redirected_to(conn) == ~p"/doctors"

      assert_error_sent 404, fn ->
        get(conn, ~p"/doctors/#{doctor}")
      end
    end
  end

  defp create_doctor(_) do
    doctor = doctor_fixture()

    %{doctor: doctor}
  end
end
