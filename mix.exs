defmodule Imgx.MixProject do
  use Mix.Project

  def project do
    [
      app: :imgx,
      version: "0.1.0",
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      description: "Developer image processing API"
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {Imgx.Application, []}
    ]
  end

  defp deps do
    [
      {:plug_cowboy, "~> 2.7"},
      {:jason, "~> 1.4"},
      {:vix, "~> 0.3.0"}
    ]
  end
end
