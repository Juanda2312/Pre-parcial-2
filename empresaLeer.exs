defmodule Empresa do
  def main do
    "reservas.csv"
    |> Reserva.leer_csv()
    |> filtrar_fecha("2025-12-23")
    |> IO.inspect()
    |> filtrar_fecha("2025-12-25")
    |> IO.inspect()
  end

  def filtrar_fecha([],_),do: []
  def filtrar_fecha([x],fecha)do
    if Date.to_string(x.fechareserva) == fecha do
      [x]
    else
      []
    end
  end
  def filtrar_fecha(lista, fecha)do
    mitad = div(length(lista),2)
    {a,b} = Enum.split(lista,mitad)
    fechas_a = filtrar_fecha(a,fecha)
    fechas_b = filtrar_fecha(b,fecha)
    fechas_a ++ fechas_b
  end

end
Empresa.main()
