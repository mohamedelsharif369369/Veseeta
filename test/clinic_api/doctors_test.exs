defmodule ClinicApi.DoctorsTest do
  use ClinicApi.DataCase

  alias ClinicApi.Doctors

  describe "doctors" do
    alias ClinicApi.Doctors.Doctor

    import ClinicApi.DoctorsFixtures

    @invalid_attrs %{name: nil, specialty: nil}

    test "list_doctors/0 returns all doctors" do
      doctor = doctor_fixture()
      assert Doctors.list_doctors() == [doctor]
    end

    test "get_doctor!/1 returns the doctor with given id" do
      doctor = doctor_fixture()
      assert Doctors.get_doctor!(doctor.id) == doctor
    end

    test "create_doctor/1 with valid data creates a doctor" do
      valid_attrs = %{name: "some name", specialty: "some specialty"}

      assert {:ok, %Doctor{} = doctor} = Doctors.create_doctor(valid_attrs)
      assert doctor.name == "some name"
      assert doctor.specialty == "some specialty"
    end

    test "create_doctor/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Doctors.create_doctor(@invalid_attrs)
    end

    test "update_doctor/2 with valid data updates the doctor" do
      doctor = doctor_fixture()
      update_attrs = %{name: "some updated name", specialty: "some updated specialty"}

      assert {:ok, %Doctor{} = doctor} = Doctors.update_doctor(doctor, update_attrs)
      assert doctor.name == "some updated name"
      assert doctor.specialty == "some updated specialty"
    end

    test "update_doctor/2 with invalid data returns error changeset" do
      doctor = doctor_fixture()
      assert {:error, %Ecto.Changeset{}} = Doctors.update_doctor(doctor, @invalid_attrs)
      assert doctor == Doctors.get_doctor!(doctor.id)
    end

    test "delete_doctor/1 deletes the doctor" do
      doctor = doctor_fixture()
      assert {:ok, %Doctor{}} = Doctors.delete_doctor(doctor)
      assert_raise Ecto.NoResultsError, fn -> Doctors.get_doctor!(doctor.id) end
    end

    test "change_doctor/1 returns a doctor changeset" do
      doctor = doctor_fixture()
      assert %Ecto.Changeset{} = Doctors.change_doctor(doctor)
    end
  end
end
