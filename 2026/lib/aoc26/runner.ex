defmodule Aoc26.Runner do
  def main([day, path]), do: main([day, path, "1", "2"])

  def main([day, path | parts]) do
    module = Module.concat(Aoc26, "Day" <> day)
    input = File.read!(path)
    bench = System.get_env("AOC_BENCH")

    for part <- Enum.map(parts, &String.to_atom("part" <> &1)) do
      IO.puts(to_string(apply(module, part, [input])))
      if bench, do: bench(module, part, input, String.to_integer(bench))
    end
  end

  # Timings go to stderr so stdout stays answers only.
  defp bench(module, part, input, runs) do
    times = for _ <- 1..runs, do: elem(:timer.tc(module, part, [input]), 0)
    IO.puts(:stderr, "#{part}: min #{ms(Enum.min(times))}, avg #{ms(Enum.sum(times) / runs)} (#{runs} runs)")
  end

  defp ms(us), do: "#{Float.round(us / 1000, 3)} ms"
end
