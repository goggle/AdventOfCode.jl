# AdventOfCode.jl

[![CI](https://github.com/goggle/AdventOfCode.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/goggle/AdventOfCode.jl/actions/workflows/CI.yml?query=branch%3Amain)

My solutions for [Advent of Code](https://adventofcode.com/), written in
[Julia](https://julialang.org/). All years live in a single Julia package.

| Year | Days solved | Solutions, notes and benchmarks |
|-----:|:-----------:|:--------------------------------|
| [2015](https://adventofcode.com/2015) | 25/25 | [src/2015](src/2015/README.md) |
| [2016](https://adventofcode.com/2016) | 25/25 | [src/2016](src/2016/README.md) |
| [2017](https://adventofcode.com/2017) | 25/25 | [src/2017](src/2017/README.md) |
| [2018](https://adventofcode.com/2018) | 25/25 | [src/2018](src/2018/README.md) |
| [2019](https://adventofcode.com/2019) | 25/25 | [src/2019](src/2019/README.md) |
| [2020](https://adventofcode.com/2020) | 25/25 | [src/2020](src/2020/README.md) |
| [2021](https://adventofcode.com/2021) | 25/25 | [src/2021](src/2021/README.md) |
| [2022](https://adventofcode.com/2022) | 25/25 | [src/2022](src/2022/README.md) |
| [2023](https://adventofcode.com/2023) | 25/25 | [src/2023](src/2023/README.md) |
| [2024](https://adventofcode.com/2024) | 25/25 | [src/2024](src/2024/README.md) |


## Repository layout

```
src/
  AdventOfCode.jl     package entry point; discovers years and days automatically
  utils.jl            readInput, generate_image (available in every day module)
  benchmark.jl        benchmark, benchmark_table, to_markdown_table
  scaffold.jl         new_day: scaffolding for a new puzzle
  templates/day.jl    template for new solution files
  YYYY/
    README.md         overview and benchmarks for that year
    dayNN.jl          solution for day NN
    *.jl              helpers shared within a year (e.g. 2019/intcode.jl)
test/
  runtests.jl
  YYYY/runtests.jl    tests per year (examples from the puzzles + personal answers)
data/                 git submodule with the personal puzzle inputs (private)
```

When the package loads, every `src/YYYY/dayNN.jl` becomes:

* a module `AOCYYYY.DayNN` that contains the code of the file, and
* an exported function `AOCYYYY.dayNN(input = <personal input>)`.

You never have to register a new day or year anywhere: adding the file is enough.


## Getting the input data

Advent of Code asks people not to publish their puzzle inputs, so they live in a
separate **private** repository,
[`goggle/advent-of-code-input`](https://github.com/goggle/advent-of-code-input),
which is included as a git submodule at `data/`. Its layout is
`data/YYYY/dayNN.txt`. You need SSH access to that repository.

**Fresh clone (code and data):**
```sh
git clone --recurse-submodules git@github.com:goggle/AdventOfCode.jl.git
```

**Existing clone with an empty `data/` folder:**
```sh
git submodule update --init
```
This checks out `data/` at the commit recorded in this repository.

**Adding new inputs** (`new_day` downloads them for you, see below):
```sh
cd data
git switch main                  # submodules are checked out on a detached HEAD
git add 2025/day01.txt
git commit -m "Add 2025 day 1"
git push
cd ..
git add data                     # record the new submodule commit
git commit -m "Update input data"
```

**Pulling changes later:**
```sh
git pull --recurse-submodules    # or: git submodule update --init after a pull
git submodule update --remote data   # move data/ to the newest commit of its main branch
```

Tip: `git config --global submodule.recurse true` makes `pull`, `switch` etc. update
submodules automatically.

**CI:** GitHub Actions checks out the submodule over SSH with a read-only
[deploy key](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/managing-deploy-keys#deploy-keys):
the public key is a deploy key of `goggle/advent-of-code-input`, the private key is
the secret `DATA_DEPLOY_KEY` of this repository. Without the secret (e.g. pull
requests from forks), CI still runs but skips the tests that need input data.

**Dependency updates:** [CompatHelper](https://github.com/JuliaRegistries/CompatHelper.jl)
runs every Monday (or by hand from the Actions tab). When a dependency releases a
version that `[compat]` in `Project.toml` doesn't allow yet, it opens a pull request
that updates the entry, and CI runs on it. It pushes with an SSH deploy key with
write access to this repository (secret `COMPATHELPER_PRIV`), because pull requests
opened with the default `GITHUB_TOKEN` don't trigger CI.


## Usage

Requires Julia 1.12 or newer.

```sh
cd AdventOfCode.jl
julia --project
```
```julia
julia> using Pkg; Pkg.instantiate()   # first time only

julia> using AdventOfCode

julia> AOC2023.day01()                # uses data/2023/day01.txt
2-element Vector{Int64}:
 54708
 54087

julia> AOC2023.day01(readInput("/path/to/other/input.txt"))   # any other input

julia> solve(2023, 1)                 # same, with year and day as numbers

julia> AOC2023.Day01.solve            # helper functions are reachable through the day module
```

### Benchmarks

```julia
julia> benchmark(2023, 1)             # (year, day, time, memory); minimum time like @btime
julia> benchmark(2023)                # all days of a year
julia> println(benchmark_table(2023)) # Markdown table, ready to paste into src/2023/README.md
```


## Adding a new puzzle

```julia
julia> ENV["AOC_SESSION"] = "<session cookie>"   # optional, see below

julia> using AdventOfCode

julia> new_day(2025, 1)
```

This does three things:

1. creates `src/2025/day01.jl` from [`src/templates/day.jl`](src/templates/day.jl),
   with a `day01(input::String)` that returns `[part1, part2]`;
2. adds a `@testset "Day 1"` stub to `test/2025/runtests.jl`, creating the file if needed;
3. downloads your input to `data/2025/day01.txt`, if `AOC_SESSION` is set and the file
   is not there yet.

Existing files are never overwritten. Then:

* **Restart Julia** and run `using AdventOfCode` again. New days and years are
  discovered when the package loads, and the precompile cache is invalidated
  automatically. `AOC2025.day01()` is now available.
* Write the solution. Packages that are already dependencies (DataStructures,
  StaticArrays, Combinatorics, …) can be used directly with `using`. Add new
  ones with `] add PackageName`.
* Fill in the expected answers in the test stub, and commit the input in the
  submodule (see above).

You can also do all of this by hand: create `src/YYYY/dayNN.jl` with a function
`dayNN(input::String)`, and that's it.

**Session cookie:** log in at adventofcode.com and copy the value of the `session`
cookie from your browser's developer tools. Keep it out of the repository, e.g. in
your shell profile (`export AOC_SESSION=...`). Since 2025, Advent of Code has 12
puzzles per year instead of 25; nothing in this package assumes 25.

**Helpers:** `readInput` and `generate_image` (turns ASCII-art answers into readable
blocks) are available in every day module. Code shared by several days of one year
goes into another file in the year folder, e.g. `src/2019/intcode.jl` defines
`module IntCode`, which the 2019 days load with `using ..IntCode`.


## Tests

```sh
julia --project -e 'using Pkg; Pkg.test()'                               # everything
julia --project -e 'using Pkg; Pkg.test(test_args=["2023", "2024"])'     # some years
```

Years without input data in `data/` are skipped with a warning.
