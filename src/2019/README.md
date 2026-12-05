# Advent of Code 2019

My solutions for [Advent of Code 2019](https://adventofcode.com/2019/), part of
[AdventOfCode.jl](../../README.md).

Run a day with `AOC2019.dayNN()` (e.g. `AOC2019.day01()`) after `using AdventOfCode`.

The Intcode virtual machine shared by the Intcode puzzles lives in [`intcode.jl`](intcode.jl).

## Overview

| Day | Problem | Time | Allocated memory | Intcode Challenge | Source |
|----:|:-------:|-----:|-----------------:|:-----------------:|:------:|
| 1 |  [:white_check_mark:](https://adventofcode.com/2019/day/1) | 18.415 μs | 10.98 KiB | | [:white_check_mark:](day01.jl) |
| 2 |  [:white_check_mark:](https://adventofcode.com/2019/day/2) | 1.363 ms | 10.80 KiB | :white_check_mark: | [:white_check_mark:](day02.jl) |
| 3 |  [:white_check_mark:](https://adventofcode.com/2019/day/3) | 445.030 μs | 209.16 KiB | | [:white_check_mark:](day03.jl) |
| 4 |  [:white_check_mark:](https://adventofcode.com/2019/day/4) | 24.145 μs | 576 bytes | | [:white_check_mark:](day04.jl) |
| 5 |  [:white_check_mark:](https://adventofcode.com/2019/day/5) | 81.015 μs | 57.17 KiB | :white_check_mark: | [:white_check_mark:](day05.jl) |
| 6 |  [:white_check_mark:](https://adventofcode.com/2019/day/6) | 173.107 ms | 193.03 MiB | | [:white_check_mark:](day06.jl) |
| 7 |  [:white_check_mark:](https://adventofcode.com/2019/day/7) | 10.347 ms | 9.21 MiB | :white_check_mark: | [:white_check_mark:](day07.jl) |
| 8 |  [:white_check_mark:](https://adventofcode.com/2019/day/8) | 1.626 ms | 2.97 MiB | | [:white_check_mark:](day08.jl) |
| 9 |  [:white_check_mark:](https://adventofcode.com/2019/day/9) | 23.784 ms | 72.92 KiB | :white_check_mark: | [:white_check_mark:](day09.jl) |
| 10 | [:white_check_mark:](https://adventofcode.com/2019/day/10) | 253.410 ms | 62.58 MiB | | [:white_check_mark:](day10.jl) |
| 11 | [:white_check_mark:](https://adventofcode.com/2019/day/11) | 61.687 ms | 1.73 MiB | :white_check_mark: | [:white_check_mark:](day11.jl) |
| 12 | [:white_check_mark:](https://adventofcode.com/2019/day/12) | 109.007 ms | 187.87 MiB | | [:white_check_mark:](day12.jl) |
| 13 | [:white_check_mark:](https://adventofcode.com/2019/day/13) | 76.086 ms | 712.30 KiB | :white_check_mark: | [:white_check_mark:](day13.jl) |
| 14 | [:white_check_mark:](https://adventofcode.com/2019/day/14) | 2.650 ms | 964.63 KiB | | [:white_check_mark:](day14.jl) |
| 15 | [:white_check_mark:](https://adventofcode.com/2019/day/15) | 11.352 ms | 318.86 KiB | :white_check_mark: | [:white_check_mark:](day15.jl) |
| 16 | [:white_check_mark:](https://adventofcode.com/2019/day/16) | 302.481 ms | 52.11 MiB | | [:white_check_mark:](day16.jl) |
| 17 | [:white_check_mark:](https://adventofcode.com/2019/day/17) | 31.891 ms | 4.22 MiB | :white_check_mark: | [:white_check_mark:](day17.jl) |
| 18 | [:white_check_mark:](https://adventofcode.com/2019/day/18) | 1.228 s | 678.39 MiB | | [:white_check_mark:](day18.jl) |
| 19 | [:white_check_mark:](https://adventofcode.com/2019/day/19) | 2.356 s | 185.80 MiB | :white_check_mark: | [:white_check_mark:](day19.jl) |
| 20 | [:white_check_mark:](https://adventofcode.com/2019/day/20) | 1.081 s | 436.88 MiB | | [:white_check_mark:](day20.jl) |
| 21 | [:white_check_mark:](https://adventofcode.com/2019/day/21) | 35.018 ms | 280.50 KiB | :white_check_mark: | [:white_check_mark:](day21.jl) |
| 22 | [:white_check_mark:](https://adventofcode.com/2019/day/22) | 136.020 μs | 96.19 KiB | | [:white_check_mark:](day22.jl) |
| 23 | [:white_check_mark:](https://adventofcode.com/2019/day/23) | 14.125 ms | 2.17 MiB | :white_check_mark: | [:white_check_mark:](day23.jl) |
| 24 | [:white_check_mark:](https://adventofcode.com/2019/day/24) | 67.635 ms | 10.39 MiB | | [:white_check_mark:](day24.jl) |
| 25 | [:white_check_mark:](https://adventofcode.com/2019/day/25) | 291.869 ms | 2.58 MiB | :white_check_mark: | [:white_check_mark:](day25.jl) |


The benchmarks (`@btime`, personal input) were measured on this machine:
```
Platform Info:
  OS: Linux (x86_64-pc-linux-gnu)
  CPU: Intel(R) Core(TM) i7-3770 CPU @ 3.40GHz
  WORD_SIZE: 64
  LIBM: libopenlibm
  LLVM: libLLVM-6.0.1 (ORCJIT, ivybridge)
```
