# Advent of Code 2018

My solutions for [Advent of Code 2018](https://adventofcode.com/2018/), part of
[AdventOfCode.jl](../../README.md).

Run a day with `AOC2018.dayNN()` (e.g. `AOC2018.day01()`) after `using AdventOfCode`.

## Overview

| Day | Problem | Time | Allocated memory | Source |
|----:|:-------:|-----:|-----------------:|:------:|
| 1 | [:white_check_mark:](https://adventofcode.com/2018/day/1) | 1.766 ms | 3.07 MiB | [:white_check_mark:](day01.jl) |
| 2 | [:white_check_mark:](https://adventofcode.com/2018/day/2) | 770.000 μs | 3.34 MiB | [:white_check_mark:](day02.jl) |
| 3 | [:white_check_mark:](https://adventofcode.com/2018/day/3) | 721.917 μs | 2.41 MiB | [:white_check_mark:](day03.jl) |
| 4 | [:white_check_mark:](https://adventofcode.com/2018/day/4) | 482.917 μs | 1.10 MiB | [:white_check_mark:](day04.jl) |
| 5 | [:white_check_mark:](https://adventofcode.com/2018/day/5) | 440.913 ms | 1.48 GiB | [:white_check_mark:](day05.jl) |
| 6 | [:white_check_mark:](https://adventofcode.com/2018/day/6) | 44.322 ms | 487.61 MiB | [:white_check_mark:](day06.jl) |
| 7 | [:white_check_mark:](https://adventofcode.com/2018/day/7) | 23.750 μs | 78.17 KiB | [:white_check_mark:](day07.jl) |
| 8 | [:white_check_mark:](https://adventofcode.com/2018/day/8) | 328.541 μs | 1.54 MiB | [:white_check_mark:](day08.jl) |
| 9 | [:white_check_mark:](https://adventofcode.com/2018/day/9) | 279.098 ms | 910.73 MiB | [:white_check_mark:](day09.jl) |
| 10 | [:white_check_mark:](https://adventofcode.com/2018/day/10) | 487.061 ms | 1.50 GiB | [:white_check_mark:](day10.jl) |
| 11 | [:white_check_mark:](https://adventofcode.com/2018/day/11) | 13.732 ms | 9.16 MiB | [:white_check_mark:](day11.jl) |
| 12 | [:white_check_mark:](https://adventofcode.com/2018/day/12) | 1.361 ms | 2.07 MiB | [:white_check_mark:](day12.jl) |
| 13 | [:white_check_mark:](https://adventofcode.com/2018/day/13) | 8.768 ms | 29.41 MiB | [:white_check_mark:](day13.jl) |
| 14 | [:white_check_mark:](https://adventofcode.com/2018/day/14) | 640.157 ms | 2.05 GiB | [:white_check_mark:](day14.jl) |
| 15 | [:white_check_mark:](https://adventofcode.com/2018/day/15) | 167.416 ms | 332.74 MiB | [:white_check_mark:](day15.jl) |
| 16 | [:white_check_mark:](https://adventofcode.com/2018/day/16) | 4.318 ms | 11.06 MiB | [:white_check_mark:](day16.jl) |
| 17 | [:white_check_mark:](https://adventofcode.com/2018/day/17) | 2.745 ms | 10.73 MiB | [:white_check_mark:](day17.jl) |
| 18 | [:white_check_mark:](https://adventofcode.com/2018/day/18) | 351.915 ms | 1.13 GiB | [:white_check_mark:](day18.jl) |
| 19 | [:white_check_mark:](https://adventofcode.com/2018/day/19) | 25.250 μs | 29.34 KiB | [:white_check_mark:](day19.jl) |
| 20 | [:white_check_mark:](https://adventofcode.com/2018/day/20) | 952.875 μs | 5.72 MiB | [:white_check_mark:](day20.jl) |
| 21 | [:white_check_mark:](https://adventofcode.com/2018/day/21) | 1.690 ms | 650.84 KiB | [:white_check_mark:](day21.jl) |
| 22 | [:white_check_mark:](https://adventofcode.com/2018/day/22) | 814.423 ms | 410.07 MiB | [:white_check_mark:](day22.jl) |
| 23 | [:white_check_mark:](https://adventofcode.com/2018/day/23) | 9.084 ms | 858.95 KiB | [:white_check_mark:](day23.jl) |
| 24 | [:white_check_mark:](https://adventofcode.com/2018/day/24) | 20.098 ms | 35.98 MiB | [:white_check_mark:](day24.jl) |
| 25 | [:white_check_mark:](https://adventofcode.com/2018/day/25) | 73.826 ms | 27.39 MiB | [:white_check_mark:](day25.jl) |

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
