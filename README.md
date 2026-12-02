# Advent of Code

One folder per year. `plumbing/` is shared and language-agnostic.

| Year | Language | Run | Test |
|---|---|---|---|
| 2020 | Python | `cd 2020 && python d01.py` | — |
| 2021 | Elixir | `cd 2021 && mix run -e "Aoc21.Day01.part1() \|> IO.inspect"` | `mix test` |
| 2022 | Elixir | `cd 2022 && mix run -e "Aoc22.Day01.part1() \|> IO.inspect"` | `mix test` |
| 2023 | Go | `cd 2023 && go run main.go` | `go test ./...` |
| 2024 | Ruby | `cd 2024 && ruby days/2024/day01.rb` | — |
| 2026 | Elixir | `plumbing/aoc run 1` | `plumbing/aoc test 1` |

Inputs are gitignored: puzzle inputs are not to be published.

## Plumbing

```sh
cp .env.template .env           # paste the `session` cookie from adventofcode.com
alias aoc=~/code/aoc/plumbing/aoc

aoc new 3      # scaffold 2026/03/ from 2026/template/, fetch 2026/inputs/03.txt
aoc test 3     # run every 03/*.in, compare with the matching *.out
aoc run 3      # run on the real input
aoc bench 3    # time each part over 10 runs (AOC_BENCH=100 aoc bench 3 for more)
```

`YEAR` defaults to the current year: `aoc test 3 2027`.

Tests: paste the puzzle's example into `NN/example.in` and its answers into
`NN/example.out`, one line per part. Leave line 2 out until part 2 is known.
More examples are more `*.in`/`*.out` pairs.

When a part gives several one-line examples, list them in `NN/part1.cases` (or
`part2.cases`), one per line as `input => answer`; each runs that part only.

A new year opts in with `YEAR/template/` (files and contents may use `__DAY__`)
and an executable `YEAR/run DAY INPUT_PATH [PART]` that prints part 1 and part 2 on
separate lines. With `AOC_BENCH=N` set, it also times each part over N runs
and reports on stderr.
