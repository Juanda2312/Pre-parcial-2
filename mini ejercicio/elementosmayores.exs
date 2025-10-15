defmodule Mayores do
  def main do
    [1,2,3,4,5,6,7,8,9,10]
    |>mayores(3)
    |>IO.puts()
  end

  def mayores(lista,numero),do: mayores(lista,numero,0)
  def mayores([], _numero, acc), do: acc
  def mayores([ete|resto],numero,acc)do
    if ete>numero do
      mayores(resto,numero,acc+1)
    else
      mayores(resto,numero,acc)
    end
  end
end
Mayores.main()
