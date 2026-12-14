defmodule Aoc26.Day04 do
  alias Aoc26.Read

  def part1(input) do
    chars = input |> Read.chars() |> IO.inspect()

    chars
    |> Enum.with_index()
    |> Enum.reduce("", &greedy/2)
    |> IO.inspect()
    # |> rotate(chars |> Enum.take_while(&(&1 == "?")) |> length)
    # |> IO.inspect()
    |> reconcile(chars)
    |> IO.inspect()
    |> String.length()
  end

  defp greedy({"?", _}, acc), do: acc
  defp greedy({c, _}, ""), do: c

  defp greedy({char, i}, acc) do
    if mod_at(acc, i) == char,
      do: acc,
      else: acc <> char
  end

  defp rotate(str, dist) do
    with {head, tail} <- String.split_at(str, -dist), do: tail <> head
  end

  defp reconcile(base, chars) do
    chars
    |> Enum.with_index()
    |> Enum.filter(fn {_, i} -> String.length(base) <= i end)
    |> Enum.reduce(base, &greedy/2)
  end

  defp mod_at(str, i), do: String.at(str, Integer.mod(i, String.length(str)))

  def part2(_input) do
  end
end
