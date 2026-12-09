defmodule Aoc26.Day03 do
  alias Aoc26.Read

  def part1(input), do: input |> solve(with_rotation: false)
  def part2(input), do: input |> solve(with_rotation: true)

  defp solve(input, opts) do
    map = grid(input)
    pnts = points(map)
    width = Enum.count(map)

    pnts
    |> Enum.sum_by(fn {x, y} ->
      1..width
      |> Enum.sum_by(fn w ->
        corner_sets(x, y, w, with_rotation: opts[:with_rotation])
        |> Enum.sum_by(fn corners ->
          if MapSet.subset?(corners, pnts), do: 1, else: 0
        end)
      end)
    end)
  end

  defp corner_sets(x, y, w, opts) do
    0..((opts[:with_rotation] && w - 1) || 0)
    |> Enum.map(fn i ->
      MapSet.new([
        {x, y},
        {x + w - i, y + i},
        {x + w - 2 * i, y + w},
        {x - i, y + w - i}
      ])
    end)
  end

  defp grid(input) do
    input
    |> Read.lines()
    |> Enum.map(&Read.chars/1)
  end

  defp points(map) do
    map
    |> Enum.with_index()
    |> Enum.reduce(MapSet.new(), fn {row, y}, points ->
      row
      |> Enum.with_index()
      |> Enum.reduce(points, fn {v, x}, acc ->
        if v == "#", do: MapSet.put(acc, {x, y}), else: acc
      end)
    end)
  end
end
