defmodule InvictiScannerForeignBackend.Application do
  use Application

  @impl true
  def start(_type, _args) do
    port =
      case System.get_env("INVICTI_SCANNER_FOREIGN_BACKEND_PORT") do
        nil -> 45_900
        value -> String.to_integer(value)
      end

    children = [
      {InvictiScannerForeignBackend.HealthServer, port}
    ]

    opts = [strategy: :one_for_one, name: InvictiScannerForeignBackend.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
