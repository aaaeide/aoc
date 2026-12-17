defmodule Aoc26.Runner do
  @cache :aoc_cache

  def main([day, path]), do: main([day, path, "1", "2"])

  def main([day, path | parts]) do
    :erlang.system_flag(:backtrace_depth, 50)
    :ets.new(@cache, [:set, :public, :named_table])

    module = Module.concat(Aoc26, "Day" <> day)
    input = File.read!(path)
    bench = System.get_env("AOC_BENCH")

    answers =
      for part <- Enum.map(parts, &String.to_atom("part" <> &1)) do
        :ets.delete_all_objects(@cache)
        :ets.insert(:aoc_cache, {:part, part})

        answer = apply(module, part, [input])
        if bench, do: bench(module, part, input, String.to_integer(bench))
        answer
      end

    # Answers come last, after any debug output printed while solving.
    Enum.each(answers, &IO.puts(to_string(&1)))
  end

  defp bench(module, part, input, runs) do
    times =
      for _ <- 1..runs do
        :ets.delete_all_objects(@cache)

        elem(:timer.tc(module, part, [input]), 0)
      end

    IO.puts(
      :stderr,
      "#{part}: min #{ms(Enum.min(times))}, avg #{ms(Enum.sum(times) / runs)} (#{runs} runs)"
    )
  end

  defp ms(us), do: "#{Float.round(us / 1000, 3)} ms"
end
