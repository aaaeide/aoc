defmodule Aoc26.MixProject do
  use Mix.Project

  def project do
    [
      app: :aoc26,
      version: "0.1.0",
      elixir: "~> 1.20",
      # Each day lives in its own NN/ folder next to its examples.
      elixirc_paths: ["lib" | Path.wildcard("[0-9][0-9]")],
      deps: []
    ]
  end
end
