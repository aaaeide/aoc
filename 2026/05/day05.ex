defmodule Aoc26.Day05 do
  alias Aoc26.{Read, Utils}

  def part1(input), do: solve(input)

  def part2(input), do: solve(input)

  defp solve(input), do: input |> parse_keys() |> walk([{0, 0}], %{}) |> Map.keys() |> Enum.sum()

  defp parse_keys(input) do
    input
    |> Read.words()
    |> Map.new(fn key -> {key, parse_key(key)} end)
  end

  defp walk(_, [], been), do: been

  defp walk(paths, [{at, dst} | frontier], been) do
    with :ok <- check(at, dst, been, Utils.part()) do
      walk(
        paths,
        frontier ++ Enum.map(paths, fn {_, fun} -> {fun.(at), dst + 1} end),
        Map.put(been, at, dst)
      )
    else
      _ -> walk(paths, frontier, been)
    end
  end

  defp check(_, dst, _, :part1) when dst > 3, do: :halt

  defp check(at, dst, been, :part1) do
    case Map.get(been, at) do
      nil -> :ok
      prev when prev <= dst -> :ok
      _ -> :halt
    end
  end

  defp check(at, _, _, :part2) when at > 9999, do: :halt
  defp check(at, _, been, :part2), do: if(not Map.has_key?(been, at), do: :ok, else: :halt)

  defp parse_key("[oct]"), do: &oct/1
  defp parse_key("[bksp]"), do: &bksp/1

  defp parse_key(key) do
    ~r/(\[(?<app>\d)\])|(\[\*(?<mlt>\d)\])|(\[\/(?<div>\d)\])|(\[(?<rep_x>\d)->(?<rep_y>\d)\])/
    |> Regex.named_captures(key)
    |> Map.filter(fn {_, v} -> v != "" end)
    |> case do
      %{"app" => x} -> app(int(x))
      %{"mlt" => x} -> mlt(int(x))
      %{"div" => x} -> div(int(x))
      %{"rep_x" => x, "rep_y" => y} -> rep(x, y)
    end
  end

  defp int(x), do: String.to_integer(x)

  defp app(x), do: &(&1 * 10 + x)
  defp mlt(x), do: &(&1 * x)
  defp div(x), do: &div(&1, x)
  defp rep(x, y), do: &int(String.replace("#{&1}", x, y))

  defp oct(int) do
    int
    |> Integer.to_string(8)
    |> int()
  end

  defp bksp(int) do
    int
    |> Integer.to_string()
    |> String.split("", trim: true)
    |> case do
      [] -> ["0"]
      [_] -> ["0"]
      lst -> Enum.slice(lst, 0..-2//1)
    end
    |> Enum.join()
    |> int()
  end
end
