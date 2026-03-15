defmodule ClinicApi.Repo do
  use Ecto.Repo,
    otp_app: :clinic_api,
    adapter: Ecto.Adapters.Postgres
end
