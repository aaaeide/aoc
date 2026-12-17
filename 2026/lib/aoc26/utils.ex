defmodule Aoc26.Utils do
  def part do
    with [{:part, i}] <- :ets.lookup(:aoc_cache, :part), do: i
  end
end
