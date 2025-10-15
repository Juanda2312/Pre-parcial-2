defmodule Habitacion do
  defstruct numero: "", tipo: :sencilla

  def crear(numero,tipo) do
    %Habitacion{numero: numero, tipo: tipo}
  end

  def ingresar(mensaje) do
    mensaje
    |> Util.mostrar_mensaje()

    numero = "Ingrese el número de habitación"
    |> Util.ingresar(:entero)
    |> to_string()

    tipo = "Ingrese el tipo(sencilla o doble):"
    |>ingresar(:tipo)

    crear(numero,tipo)
  end

  def ingresar(mensaje, :habitaciones)do
    mensaje
    |> ingresar([],:habitaciones)
  end

  defp ingresar(mensaje,lista,:habitaciones)do
    habitacion =
      mensaje
      |>ingresar()

    nueva_lista = lista ++ [habitacion]
    mas_habitaciones =
      "\nIngresar más habitaciones(s/n)?:"
      |> Util.ingresar(:boolean)
    case mas_habitaciones do
      true->
        mensaje
        |>ingresar(nueva_lista,:habitaciones)
      false ->
        nueva_lista
    end
  end

    def ingresar(mensaje, :tipo) do
    valor =
      mensaje
      |> Util.ingresar(:texto)
      |> String.downcase()
    case valor do
      "sencilla"->:sencilla
      "doble" -> :doble
      _ ->
        Util.mostrar_error("Tipo no reconocido")
        ingresar(mensaje,:tipo)
    end
  end
end
