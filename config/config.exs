import Config

config :imgx,
  endpoint: [
    port: System.get_env("PORT") || 4000,
    host: "0.0.0.0"
  ]

config :logger, level: :info
