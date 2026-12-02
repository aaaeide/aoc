defmodule Aoc26.Day01 do
  import Aoc26.Utils

  def part1(input), do: solve(input, 1)

  def part2(input), do: solve(input, 2)

  defp solve(input, part) do
    input
    |> lines()
    |> integers()
    |> map_cnt()
    |> Map.to_list()
    |> Enum.sort_by(&elem(&1, 1))
    |> Enum.take(if part == 1, do: -3, else: 3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.product()
  end

  defp map_cnt(list), do: Enum.reduce(list, %{}, &inc_map/2)
  defp inc_map(key, map), do: Map.update(map, key, 1, fn v -> v + 1 end)
end
