defmodule Aoc26.Day01 do
  alias Aoc26.Read

  def part1(input), do: solve(input, 1)

  def part2(input), do: solve(input, 2)

  defp solve(input, part) do
    input
    |> Read.integers()
    |> Enum.frequencies()
    |> Map.to_list()
    |> Enum.sort_by(&elem(&1, 1))
    |> Enum.take(if part == 1, do: -3, else: 3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.product()
  end
end
