# Advent of Code 2015

My solutions for [Advent of Code 2015](https://adventofcode.com/2015/), part of
[AdventOfCode.jl](../../README.md).

Run a day with `AOC2015.dayNN()` (e.g. `AOC2015.day01()`) after `using AdventOfCode`.

## Overview

| Day | Problem | Time | Allocated memory | Source |
|----:|:-------:|-----:|-----------------:|:------:|
| 1 | [:white_check_mark:](https://adventofcode.com/2015/day/1) | 4.679 μs | 80 bytes | [:white_check_mark:](day01.jl) |
| 2 | [:white_check_mark:](https://adventofcode.com/2015/day/2) | 139.417 μs | 551.78 KiB | [:white_check_mark:](day02.jl) |
| 3 | [:white_check_mark:](https://adventofcode.com/2015/day/3) | 16.906 ms | 563.44 KiB | [:white_check_mark:](day03.jl) |
| 4 | [:white_check_mark:](https://adventofcode.com/2015/day/4) | 684.866 ms | 1.93 GiB | [:white_check_mark:](day04.jl) |
| 5 | [:white_check_mark:](https://adventofcode.com/2015/day/5) | 230.583 μs | 83.47 KiB | [:white_check_mark:](day05.jl) |
| 6 | [:white_check_mark:](https://adventofcode.com/2015/day/6) | 26.698 ms | 215.42 MiB | [:white_check_mark:](day06.jl) |
| 7 | [:white_check_mark:](https://adventofcode.com/2015/day/7) | 11.104 ms | 2.10 MiB | [:white_check_mark:](day07.jl) |
| 8 | [:white_check_mark:](https://adventofcode.com/2015/day/8) | 125.375 μs | 221.45 KiB | [:white_check_mark:](day08.jl) |
| 9 | [:white_check_mark:](https://adventofcode.com/2015/day/9) | 11.978 ms | 23.42 MiB | [:white_check_mark:](day09.jl) |
| 10 | [:white_check_mark:](https://adventofcode.com/2015/day/10) | 169.679 ms | 773.38 MiB | [:white_check_mark:](day10.jl) |
| 11 | [:white_check_mark:](https://adventofcode.com/2015/day/11) | 7.498 ms | 336 bytes | [:white_check_mark:](day11.jl) |
| 12 | [:white_check_mark:](https://adventofcode.com/2015/day/12) | 644.750 μs | 1.45 MiB | [:white_check_mark:](day12.jl) |
| 13 | [:white_check_mark:](https://adventofcode.com/2015/day/13) | 12.102 ms | 19.12 MiB | [:white_check_mark:](day13.jl) |
| 14 | [:white_check_mark:](https://adventofcode.com/2015/day/14) | 103.917 μs | 479.47 KiB | [:white_check_mark:](day14.jl) |
| 15 | [:white_check_mark:](https://adventofcode.com/2015/day/15) | 17.271 ms | 115.97 MiB | [:white_check_mark:](day15.jl) |
| 16 | [:white_check_mark:](https://adventofcode.com/2015/day/16) | 227.708 μs | 976.72 KiB | [:white_check_mark:](day16.jl) |
| 17 | [:white_check_mark:](https://adventofcode.com/2015/day/17) | 17.518 ms | 140.45 MiB | [:white_check_mark:](day17.jl) |
| 18 | [:white_check_mark:](https://adventofcode.com/2015/day/18) | 14.361 ms | 2.38 MiB | [:white_check_mark:](day18.jl) |
| 19 | [:white_check_mark:](https://adventofcode.com/2015/day/19) | 2.567 ms | 1.56 MiB | [:white_check_mark:](day19.jl) |
| 20 | [:white_check_mark:](https://adventofcode.com/2015/day/20) | 272.560 ms | 277.81 MiB | [:white_check_mark:](day20.jl) |
| 21 | [:white_check_mark:](https://adventofcode.com/2015/day/21) | 15.458 μs | 1.89 KiB | [:white_check_mark:](day21.jl) |
| 22 | [:white_check_mark:](https://adventofcode.com/2015/day/22) | 5.032 ms | 6.71 MiB | [:white_check_mark:](day22.jl) |
| 23 | [:white_check_mark:](https://adventofcode.com/2015/day/23) | 143.875 μs | 22.33 KiB | [:white_check_mark:](day23.jl) |
| 24 | [:white_check_mark:](https://adventofcode.com/2015/day/24) | 7.786 ms | 62.58 MiB | [:white_check_mark:](day24.jl) |
| 25 | [:white_check_mark:](https://adventofcode.com/2015/day/25) | 77.463 ms | 368 bytes | [:white_check_mark:](day25.jl) |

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
