defmodule Aoc26.Utils do
  def lines(input), do: String.split(input, "\n", trim: true)
  def integers(strings), do: Enum.map(strings, &String.to_integer/1)
end
