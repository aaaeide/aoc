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
aoc test 3     # check every example in 03/examples.txt
aoc test 3:4   # only example #4 (several: 3:4,6,9)
aoc run 3      # run on the real input
aoc bench 3    # time each part over 10 runs (AOC_BENCH=100 aoc bench 3 for more)
```

`YEAR` defaults to the current year: `aoc test 3 2027`.

Tests: all of a day's examples go in `NN/examples.txt`. Each starts with a
`>>>` line naming the parts it checks, followed by its input:

```
>>> p1=11
roygbv
>>> p1=186276 p2=
57
57
```

Only the parts named run. An empty answer (`p2=`) shows the result unchecked.
Blank lines before the next `>>>` are ignored. Examples run in parallel.

A new year opts in with `YEAR/template/` (files and contents may use `__DAY__`)
and an executable `YEAR/run DAY INPUT_PATH [PART...]` that prints the answer to each PART
(default 1 2) as the last lines of its output, one per line; anything printed
before them is shown as debug output. With `AOC_BENCH=N` set, it also times each part over N runs
and reports on stderr. An optional executable `YEAR/build` runs once before
any `run`, so parallel runs do not each compile.
