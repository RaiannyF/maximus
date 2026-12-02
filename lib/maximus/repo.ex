defmodule Maximus.Repo do
  use Ecto.Repo,
    otp_app: :maximus,
    adapter: Ecto.Adapters.Postgres
end
