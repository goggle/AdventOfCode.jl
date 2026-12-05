# Advent of Code 2017

My solutions for [Advent of Code 2017](https://adventofcode.com/2017/), part of
[AdventOfCode.jl](../../README.md).

Run a day with `AOC2017.dayNN()` (e.g. `AOC2017.day01()`) after `using AdventOfCode`.

## Overview

| Day | Problem | Time | Allocated memory | Source |
|----:|:-------:|-----:|-----------------:|:------:|
| 1 | [:white_check_mark:](https://adventofcode.com/2017/day/1) | 185.798 μs | 176.77 KiB | [:white_check_mark:](day01.jl) |
| 2 | [:white_check_mark:](https://adventofcode.com/2017/day/2) | 65.876 μs | 49.12 KiB | [:white_check_mark:](day02.jl) |
| 3 | [:white_check_mark:](https://adventofcode.com/2017/day/3) | 3.357 ms | 4.79 MiB | [:white_check_mark:](day03.jl) |
| 4 | [:white_check_mark:](https://adventofcode.com/2017/day/4) | 2.408 ms | 2.56 MiB | [:white_check_mark:](day04.jl) |
| 5 | [:white_check_mark:](https://adventofcode.com/2017/day/5) | 56.069 ms | 82.45 KiB | [:white_check_mark:](day05.jl) |
| 6 | [:white_check_mark:](https://adventofcode.com/2017/day/6) | 2.695 ms | 1.64 MiB | [:white_check_mark:](day06.jl) |
| 7 | [:white_check_mark:](https://adventofcode.com/2017/day/7) | 1.790 ms | 1.21 MiB | [:white_check_mark:](day07.jl) |
| 8 | [:white_check_mark:](https://adventofcode.com/2017/day/8) | 1.772 ms | 780.52 KiB | [:white_check_mark:](day08.jl) |
| 9 | [:white_check_mark:](https://adventofcode.com/2017/day/9) | 129.488 ms | 27.20 KiB | [:white_check_mark:](day09.jl) |
| 10 | [:white_check_mark:](https://adventofcode.com/2017/day/10) | 718.053 μs | 2.58 MiB | [:white_check_mark:](day10.jl) |
| 11 | [:white_check_mark:](https://adventofcode.com/2017/day/11) | 1.649 ms | 2.36 MiB | [:white_check_mark:](day11.jl) |
| 12 | [:white_check_mark:](https://adventofcode.com/2017/day/12) | 20.707 ms | 2.90 MiB | [:white_check_mark:](day12.jl) |
| 13 | [:white_check_mark:](https://adventofcode.com/2017/day/13) | 52.078 ms | 27.47 KiB | [:white_check_mark:](day13.jl) |
| 14 | [:white_check_mark:](https://adventofcode.com/2017/day/14) | 91.108 ms | 116.98 MiB | [:white_check_mark:](day14.jl) |
| 15 | [:white_check_mark:](https://adventofcode.com/2017/day/15) | 1.794 s | 1.33 KiB | [:white_check_mark:](day15.jl) |
| 16 | [:white_check_mark:](https://adventofcode.com/2017/day/16) | 732.694 ms | 174.12 MiB | [:white_check_mark:](day16.jl) |
| 17 | [:white_check_mark:](https://adventofcode.com/2017/day/17) | 1.168 s | 20.56 KiB | [:white_check_mark:](day17.jl) |
| 18 | [:white_check_mark:](https://adventofcode.com/2017/day/18) | 149.145 ms | 11.49 MiB | [:white_check_mark:](day18.jl) |
| 19 | [:white_check_mark:](https://adventofcode.com/2017/day/19) | 3.976 ms | 5.51 MiB | [:white_check_mark:](day19.jl) |
| 20 | [:white_check_mark:](https://adventofcode.com/2017/day/20) | 97.166 ms | 10.67 MiB | [:white_check_mark:](day20.jl) |
| 21 | [:white_check_mark:](https://adventofcode.com/2017/day/21) | 792.754 ms | 475.72 MiB | [:white_check_mark:](day21.jl) |
| 22 | [:white_check_mark:](https://adventofcode.com/2017/day/22) | 842.253 ms | 7.17 MiB | [:white_check_mark:](day22.jl) |
| 23 | [:white_check_mark:](https://adventofcode.com/2017/day/23) | 41.619 ms | 2.83 MiB | [:white_check_mark:](day23.jl) |
| 24 | [:white_check_mark:](https://adventofcode.com/2017/day/24) | 70.683 ms | 26.58 KiB | [:white_check_mark:](day24.jl) |
| 25 | [:white_check_mark:](https://adventofcode.com/2017/day/25) | 674.128 ms | 390.34 KiB | [:white_check_mark:](day25.jl) |


The benchmarks (`@btime`, personal input) were measured on this machine:
```
Platform Info:
  OS: Linux (x86_64-pc-linux-gnu)
  CPU: Intel(R) Core(TM) i5-8250U CPU @ 1.60GHz
  WORD_SIZE: 64
  LIBM: libopenlibm
  LLVM: libLLVM-13.0.0 (ORCJIT, skylake)
```
