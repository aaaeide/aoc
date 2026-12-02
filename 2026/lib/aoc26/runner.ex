defmodule Aoc26.Runner do
  def main([day, path]) do
    module = Module.concat(Aoc26, "Day" <> day)
    input = File.read!(path)

    for part <- [:part1, :part2] do
      IO.puts(to_string(apply(module, part, [input])))
    end
  end
end
