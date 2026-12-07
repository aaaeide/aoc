defmodule Aoc26.Cache do
  def memoize(key, fun) do
    case :ets.lookup(:aoc_cache, key) do
      [{^key, val}] ->
        val

      [] ->
        val = fun.()
        :ets.insert(:aoc_cache, {key, val})
        val
    end
  end
end
