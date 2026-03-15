defmodule ClinicApi.ClinicsTest do
  use ClinicApi.DataCase

  alias ClinicApi.Clinics

  describe "clinics" do
    alias ClinicApi.Clinics.Clinic

    import ClinicApi.ClinicsFixtures

    @invalid_attrs %{name: nil, address: nil, phone: nil}

    test "list_clinics/0 returns all clinics" do
      clinic = clinic_fixture()
      assert Clinics.list_clinics() == [clinic]
    end

    test "get_clinic!/1 returns the clinic with given id" do
      clinic = clinic_fixture()
      assert Clinics.get_clinic!(clinic.id) == clinic
    end

    test "create_clinic/1 with valid data creates a clinic" do
      valid_attrs = %{name: "some name", address: "some address", phone: "some phone"}

      assert {:ok, %Clinic{} = clinic} = Clinics.create_clinic(valid_attrs)
      assert clinic.name == "some name"
      assert clinic.address == "some address"
      assert clinic.phone == "some phone"
    end

    test "create_clinic/1 with invalid data returns error changeset" do
      assert {:error, %Ecto.Changeset{}} = Clinics.create_clinic(@invalid_attrs)
    end

    test "update_clinic/2 with valid data updates the clinic" do
      clinic = clinic_fixture()
      update_attrs = %{name: "some updated name", address: "some updated address", phone: "some updated phone"}

      assert {:ok, %Clinic{} = clinic} = Clinics.update_clinic(clinic, update_attrs)
      assert clinic.name == "some updated name"
      assert clinic.address == "some updated address"
      assert clinic.phone == "some updated phone"
    end

    test "update_clinic/2 with invalid data returns error changeset" do
      clinic = clinic_fixture()
      assert {:error, %Ecto.Changeset{}} = Clinics.update_clinic(clinic, @invalid_attrs)
      assert clinic == Clinics.get_clinic!(clinic.id)
    end

    test "delete_clinic/1 deletes the clinic" do
      clinic = clinic_fixture()
      assert {:ok, %Clinic{}} = Clinics.delete_clinic(clinic)
      assert_raise Ecto.NoResultsError, fn -> Clinics.get_clinic!(clinic.id) end
    end

    test "change_clinic/1 returns a clinic changeset" do
      clinic = clinic_fixture()
      assert %Ecto.Changeset{} = Clinics.change_clinic(clinic)
    end
  end
end
