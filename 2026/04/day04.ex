defmodule Aoc26.Day04 do
  alias Aoc26.Read

  def part1(input) do
    input
    |> Read.lines()
    |> Enum.sum_by(fn line ->
      line
      |> Read.chars()
      |> map_char_positions()
      |> Map.filter(fn {k, _} -> k != "?" end)
      |> solve_rec()
    end)
  end

  def part2(input) do
    input
    |> String.replace("\n", "")
    |> Read.chars()
    |> map_char_positions()
    |> Map.filter(fn {k, _} -> k != "?" end)
    |> solve_rec()
  end

  defp solve_rec(map), do: solve_rec(map, 1)

  defp solve_rec(map, c) do
    map
    |> Map.values()
    |> Enum.map(&map_mod(&1, c))
    |> Enum.map(&MapSet.new/1)
    |> disjoint_sets?()
    |> case do
      true -> c
      false -> solve_rec(map, c + 1)
    end
  end

  defp map_char_positions(chars) do
    chars
    |> Enum.with_index()
    |> Enum.reduce(%{}, fn {c, i}, acc -> Map.update(acc, c, [i], fn is -> is ++ [i] end) end)
  end

  defp map_mod(is, c), do: Enum.map(is, &Integer.mod(&1, c))

  defp disjoint_sets?(sets) do
    Enum.reduce_while(sets, MapSet.new(), fn set, seen ->
      if MapSet.disjoint?(set, seen),
        do: {:cont, MapSet.union(set, seen)},
        else: {:halt, nil}
    end) != nil
  end
end
