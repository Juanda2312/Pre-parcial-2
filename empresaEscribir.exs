defmodule Empresa do
  def main do
    reservas = "Ingrese la información de la reserva"
    |> Reserva.ingresar(:reservas)
    |> Reserva.escribir_csv("reservas.csv")
  end
end

Empresa.main()
