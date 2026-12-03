defmodule Aoc26.Read do
  def chars(input), do: String.trim(input) |> String.graphemes()

  def lines(input), do: String.split(input, "\n", trim: true)

  def integers(input), do: lines(input) |> Enum.map(&String.to_integer/1)
end
