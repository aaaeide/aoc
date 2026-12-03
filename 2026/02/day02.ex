defmodule Aoc26.Day02 do
  alias Aoc26.Read

  @dist %{
    "r" => %{
      "r" => 6,
      "v" => 5,
      "b" => 4,
      "g" => 3,
      "y" => 2,
      "o" => 1,
      sorted: ["r", "v", "b", "g", "y", "o"]
    },
    "o" => %{
      "o" => 6,
      "r" => 5,
      "v" => 4,
      "b" => 3,
      "g" => 2,
      "y" => 1,
      sorted: ["o", "r", "v", "b", "g", "y"]
    },
    "y" => %{
      "y" => 6,
      "o" => 5,
      "r" => 4,
      "v" => 3,
      "b" => 2,
      "g" => 1,
      sorted: ["y", "o", "r", "v", "b", "g"]
    },
    "g" => %{
      "g" => 6,
      "y" => 5,
      "o" => 4,
      "r" => 3,
      "v" => 2,
      "b" => 1,
      sorted: ["g", "y", "o", "r", "v", "b"]
    },
    "b" => %{
      "b" => 6,
      "g" => 5,
      "y" => 4,
      "o" => 3,
      "r" => 2,
      "v" => 1,
      sorted: ["b", "g", "y", "o", "r", "v"]
    },
    "v" => %{
      "v" => 6,
      "b" => 5,
      "g" => 4,
      "y" => 3,
      "o" => 2,
      "r" => 1,
      sorted: ["v", "b", "g", "y", "o", "r"]
    }
  }

  def part1(program) do
    program
    |> Read.chars()
    |> Enum.reduce({"r", 0}, fn to, {at, cnt} -> {to, cnt + @dist[at][to]} end)
    |> elem(1)
  end

  def part2(program) do
    program
    |> Read.chars()
    |> Enum.frequencies()
    |> part2_rec("r")
  end

  def part2_rec(freqs, at, cnt \\ 0) do
    @dist[at].sorted
    |> Enum.find(fn to -> Map.get(freqs, to, 0) > 0 end)
    |> case do
      nil -> cnt
      to -> part2_rec(Map.update!(freqs, to, &(&1 - 1)), to, cnt + @dist[at][to])
    end
  end
end
