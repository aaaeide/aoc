defmodule Aoc26.Day03 do
  alias Aoc26.{Read, Cache}

  def part1(input) do
    rows = grid(input)

    2..Enum.count(rows)
    |> Enum.map(&inner_squares(&1, rows))
    |> Enum.sum()
  end

  defp inner_squares(width, grid) do
    range = 0..(Enum.count(grid) - width)
    top_lefts = for x <- range, y <- range, do: {x, y}

    top_lefts
    |> Enum.map(&sub_grid(&1, grid, width))
    |> Enum.sum_by(&count/1)
  end

  defp sub_grid({x, y}, grid, width) do
    grid
    |> Enum.slice(x..(x + width - 1))
    |> Enum.map(&Enum.slice(&1, y..(y + width - 1)))
  end

  def part2(_input) do
  end

  defp grid(input) do
    input
    |> Read.lines()
    |> Enum.map(&Read.chars/1)
  end

  defp corners(grid) do
    [
      grid |> List.first() |> List.first(),
      grid |> List.first() |> List.last(),
      grid |> List.last() |> List.first(),
      grid |> List.last() |> List.last()
    ]
  end

  defp count(grid) do
    Cache.memoize(grid, fn -> if(corners(grid) == ["#", "#", "#", "#"], do: 1, else: 0) end)
  end
end
