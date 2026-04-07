defmodule Imgx.Router do
  use Plug.Router

  plug(Plug.Logger)
  plug(Plug.Parsers, parsers: [:json], pass: ["*/*"], json_decoder: Jason)
  plug(Plug.MethodOverride)
  plug(Plug.Head)
  plug(Plug.Static, at: "/static", from: "imgx/public")

  plug(&fetch_api_key/2)
  plug(&match_api_key/2)

  get "/health" do
    send_resp(conn, 200, Jason.encode!(%{status: "ok", version: "0.1.0"}))
  end

  get "/" do
    send_resp(conn, 200, "Imgx Image Processing API v0.1.0\n\nEndpoints:\n  GET /health\n  POST /api/v1/transform\n")
  end

  forward "/api", Plug.Pipeline,
    builder: Imgx.ApiPipeline,
    pipeline: [:put, :call]

  match _ do
    send_resp(conn, 404, Jason.encode!(%{error: "not found"}))
  end

  defp fetch_api_key(conn, _opts) do
    auth_header = get_req_header(conn, "authorization")
    api_key =
      case auth_header do
        ["Bearer " <> key] -> key
        _ -> nil
      end
    assign(conn, :api_key, api_key)
  end

  defp match_api_key(conn, _opts) do
    # TODO: Implement API key validation
    conn
  end
end
