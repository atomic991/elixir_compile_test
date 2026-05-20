defmodule PedDaysLinear.Repo do
  use Ecto.Repo,
    otp_app: :ped_days_linear,
    adapter: Ecto.Adapters.Postgres
end
