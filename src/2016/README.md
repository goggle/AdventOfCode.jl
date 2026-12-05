# Advent of Code 2016

My solutions for [Advent of Code 2016](https://adventofcode.com/2016/), part of
[AdventOfCode.jl](../../README.md).

Run a day with `AOC2016.dayNN()` (e.g. `AOC2016.day01()`) after `using AdventOfCode`.

## Overview

| Day | Problem | Time | Allocated memory | Source |
|----:|:-------:|-----:|-----------------:|:------:|
| 1 | [:white_check_mark:](https://adventofcode.com/2016/day/1) | 153.000 μs | 224.59 KiB | [:white_check_mark:](day01.jl) |
| 2 | [:white_check_mark:](https://adventofcode.com/2016/day/2) | 15.916 μs | 2.70 KiB | [:white_check_mark:](day02.jl) |
| 3 | [:white_check_mark:](https://adventofcode.com/2016/day/3) | 1.482 ms | 3.28 MiB | [:white_check_mark:](day03.jl) |
| 4 | [:white_check_mark:](https://adventofcode.com/2016/day/4) | 1.070 ms | 3.45 MiB | [:white_check_mark:](day04.jl) |
| 5 | [:white_check_mark:](https://adventofcode.com/2016/day/5) | 7.001 s | 18.37 GiB | [:white_check_mark:](day05.jl) |
| 6 | [:white_check_mark:](https://adventofcode.com/2016/day/6) | 77.875 μs | 715.27 KiB | [:white_check_mark:](day06.jl) |
| 7 | [:white_check_mark:](https://adventofcode.com/2016/day/7) | 4.685 ms | 3.49 MiB | [:white_check_mark:](day07.jl) |
| 8 | [:white_check_mark:](https://adventofcode.com/2016/day/8) | 47.167 μs | 127.62 KiB | [:white_check_mark:](day08.jl) |
| 9 | [:white_check_mark:](https://adventofcode.com/2016/day/9) | 771.333 μs | 1.01 MiB | [:white_check_mark:](day09.jl) |
| 10 | [:white_check_mark:](https://adventofcode.com/2016/day/10) | 148.875 μs | 403.33 KiB | [:white_check_mark:](day10.jl) |
| 11 | [:white_check_mark:](https://adventofcode.com/2016/day/11) | 517.092 ms | 196.93 MiB | [:white_check_mark:](day11.jl) |
| 12 | [:white_check_mark:](https://adventofcode.com/2016/day/12) | 9.642 s | 4.69 GiB | [:white_check_mark:](day12.jl) |
| 13 | [:white_check_mark:](https://adventofcode.com/2016/day/13) | 6.406 μs | 49.08 KiB | [:white_check_mark:](day13.jl) |
| 14 | [:white_check_mark:](https://adventofcode.com/2016/day/14) | 6.415 s | 15.40 GiB | [:white_check_mark:](day14.jl) |
| 15 | [:white_check_mark:](https://adventofcode.com/2016/day/15) | 991.700 ns | 3.34 KiB | [:white_check_mark:](day15.jl) |
| 16 | [:white_check_mark:](https://adventofcode.com/2016/day/16) | 136.859 ms | 26.62 MiB | [:white_check_mark:](day16.jl) |
| 17 | [:white_check_mark:](https://adventofcode.com/2016/day/17) | 112.797 ms | 95.61 MiB | [:white_check_mark:](day17.jl) |
| 18 | [:white_check_mark:](https://adventofcode.com/2016/day/18) | 16.842 ms | 38.16 MiB | [:white_check_mark:](day18.jl) |
| 19 | [:white_check_mark:](https://adventofcode.com/2016/day/19) | 13.885 ms | 98.91 MiB | [:white_check_mark:](day19.jl) |
| 20 | [:white_check_mark:](https://adventofcode.com/2016/day/20) | 551.708 μs | 5.43 MiB | [:white_check_mark:](day20.jl) |
| 21 | [:white_check_mark:](https://adventofcode.com/2016/day/21) | 105.750 μs | 100.00 KiB | [:white_check_mark:](day21.jl) |
| 22 | [:white_check_mark:](https://adventofcode.com/2016/day/22) | 1.110 ms | 846.16 KiB | [:white_check_mark:](day22.jl) |
| 23 | [:white_check_mark:](https://adventofcode.com/2016/day/23) | 10.581 ms | 6.03 MiB | [:white_check_mark:](day23.jl) |
| 24 | [:white_check_mark:](https://adventofcode.com/2016/day/24) | 1.434 ms | 7.88 MiB | [:white_check_mark:](day24.jl) |
| 25 | [:white_check_mark:](https://adventofcode.com/2016/day/25) | 2.439 s | 1.04 GiB | [:white_check_mark:](day25.jl) |

The benchmarks (`@btime`, personal input) were measured on this machine:
```
Julia Version 1.13.4
Platform Info:
  OS: macOS (arm64-apple-darwin27.2.0)
  CPU: 12 × Apple M4 Pro
  WORD_SIZE: 64
  LLVM: libLLVM-20.1.8 (ORCJIT, apple-m4)
  Threads: 1 default, 1 interactive, 1 GC (on 12 virtual cores)
```
