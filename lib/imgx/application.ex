defmodule Imgx.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {Plug.Cowboy, scheme: :http, plug: Imgx.Router, options: [port: port(), host: "0.0.0.0"]}
    ]

    opts = [strategy: :one_for_one, name: Imgx.Supervisor]
    Supervisor.start_link(children, opts)
  end

  defp port do
    String.to_integer(System.get_env("PORT") || "4000")
  end
end
