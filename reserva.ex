defmodule Reserva do
  defstruct codigo: "",
  fechareserva: Date.utc_today(),
  total: 0.0,
  fechaentrada: Date.utc_today(),
  cliente: nil,
  habitaciones: []

  def crear(codigo,fechareserva,total,fechaentrada,cliente,habitaciones) do
    %Reserva{codigo: codigo, fechareserva: fechareserva, total: total, fechaentrada: fechaentrada, cliente: cliente, habitaciones: habitaciones}
  end

  def ingresar(mensaje) do
    mensaje
    |> Util.mostrar_mensaje()

    codigo = "Ingrese el código:"
    |> Util.ingresar(:entero)
    |> to_string()

    fechareserva = "Ingrese la fecha de la reserva:"
    |> Util.ingresar(:fecha)

    total = "Ingrese el total:"
    |> Util.ingresar(:real)

    fechaentrada = "Ingrese la fecha de entrada:"
    |> Util.ingresar(:fecha)

    cliente = "Ingrese los datos del cliente:"
    |> Cliente.ingresar()

    habitaciones = "Ingrese las habitaciones:"
    |> Habitacion.ingresar(:habitaciones)

    crear(codigo,fechareserva,total,fechaentrada,cliente,habitaciones)
  end

  def ingresar(mensaje,:reservas) do
    mensaje
    |> ingresar([],:reservas)
  end

  def ingresar(mensaje,lista,:reservas) do
    reserva =
      mensaje
      |> ingresar()

    nueva_lista = lista ++[reserva]
    mas_reservas =
      "\nIngresar más reservas(s/n)? :"
      |> Util.ingresar(:boolean)
    case mas_reservas do
      true ->
        mensaje
        |> ingresar(nueva_lista,:clientes)
      false -> nueva_lista
    end
  end

  def escribir_csv(reservas, nombre_archivo) do
    reservas
    |> Enum.map(&convertir_reserva_linea_csv/1)
    |> Enum.join("\n")
    |> (&("codigo,fecha_reserva,total,fecha_entrada,tipo,cliente,habitaciones\n" <> &1)).()
    |> (&File.write(nombre_archivo, &1)).()
  end

defp convertir_reserva_linea_csv(reserva) do
  cliente_str =
    if reserva.cliente != nil do
      "#{reserva.cliente.nombre}-#{reserva.cliente.edad}-#{reserva.cliente.altura}"
    else
      "sin_cliente"
    end

  habitaciones_str =
    reserva.habitaciones
    |> Enum.map(fn h -> "#{h.numero}-#{h.tipo}" end)
    |> Enum.join("|")

  "#{reserva.codigo},#{Date.to_string(reserva.fechareserva)},#{reserva.total}," <>
    "#{Date.to_string(reserva.fechaentrada)}  ,#{cliente_str},#{habitaciones_str}"
end


  def leer_csv(nombre_archivo) do
    nombre_archivo
    |> File.stream!()
    |> Stream.drop(1)
    |> Enum.map(&convertir_cadena_reserva/1)
  end

  defp convertir_cadena_reserva(cadena) do
    [codigo, fechareserva, total, fechaentrada, cliente_str, habitaciones_str] =
      cadena
      |> String.trim()
      |> String.split(",", trim: true)

    # Parseo de datos
    {:ok, fechareserva} = Date.from_iso8601(fechareserva)
    {:ok, fechaentrada} = Date.from_iso8601(fechaentrada)
    total = String.to_float(total)

    cliente =
      case String.split(cliente_str, "-") do
        [nombre, edad, altura] ->
          Cliente.crear(nombre, String.to_integer(edad), String.to_float(altura))
        _ -> nil
      end

    habitaciones =
      if habitaciones_str == "" do
        []
      else
        String.split(habitaciones_str, "|")
        |> Enum.map(fn h ->
          [numero_str, tipo_str] = String.split(h, "-")
          Habitacion.crear(numero_str, String.to_atom(tipo_str))
        end)
      end

    crear(codigo, fechareserva, total, fechaentrada, cliente, habitaciones)
  end

end
