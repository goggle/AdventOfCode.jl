# Advent of Code 2024

My solutions for [Advent of Code 2024](https://adventofcode.com/2024/), part of
[AdventOfCode.jl](../../README.md).

Run a day with `AOC2024.dayNN()` (e.g. `AOC2024.day01()`) after `using AdventOfCode`.

## Overview

| Day | Problem | Problem type | Algorithms / Data structures | Time | Allocated memory | Source |
|----:|:-------:|:-------------|:-----------------------------|-----:|-----------------:|:------:|
| 1 | [:white_check_mark:](https://adventofcode.com/2024/day/1) | Array manipulation | Sorting | 459.477 μs | 461.83 KiB | [:white_check_mark:](day01.jl) |
| 2 | [:white_check_mark:](https://adventofcode.com/2024/day/2) | Array manipulation | Brute Force, Linear Search | 2.070 ms | 3.64 MiB | [:white_check_mark:](day02.jl) |
| 3 | [:white_check_mark:](https://adventofcode.com/2024/day/3) | String Parsing | Regular Expressions, Sliding Window | 470.249 μs | 376.73 KiB | [:white_check_mark:](day03.jl) |
| 4 | [:white_check_mark:](https://adventofcode.com/2024/day/4) | Grid | Pattern Matching | 1.798 ms | 3.06 MiB | [:white_check_mark:](day04.jl) |
| 5 | [:white_check_mark:](https://adventofcode.com/2024/day/5) | Graph | Topological Sorting | 2.104 ms | 1.26 MiB | [:white_check_mark:](day05.jl) |
| 6 | [:white_check_mark:](https://adventofcode.com/2024/day/6) | Simulation | Graph Traversal, Cycle Detection | 89.797 ms | 38.00 MiB | [:white_check_mark:](day06.jl) |
| 7 | [:white_check_mark:](https://adventofcode.com/2024/day/7) | Expression Evaluation | Recursion  | 30.710 ms | 1.53 MiB | [:white_check_mark:](day07.jl) |
| 8 | [:white_check_mark:](https://adventofcode.com/2024/day/8) | Grid | Line Tracing, Grid Traversal | 94.050 μs | 46.30 KiB | [:white_check_mark:](day08.jl) |
| 9 | [:white_check_mark:](https://adventofcode.com/2024/day/9) | Array manipulation | Greedy | 28.311 ms | 9.58 MiB | [:white_check_mark:](day09.jl) |
| 10 | [:white_check_mark:](https://adventofcode.com/2024/day/10) | Grid | Recursion, DFS | 578.868 μs | 633.67 KiB | [:white_check_mark:](day10.jl) |
| 11 | [:white_check_mark:](https://adventofcode.com/2024/day/11) | Simulation | Dynamic Programming, Memoization | 8.034 ms | 14.33 MiB | [:white_check_mark:](day11.jl) |
| 12 | [:white_check_mark:](https://adventofcode.com/2024/day/12) | Grid | DFS | 4.995 ms | 5.97 MiB | [:white_check_mark:](day12.jl) |
| 13 | [:white_check_mark:](https://adventofcode.com/2024/day/13) | Linear Algebra | Linear Systems  | 3.101 ms | 1.15 MiB | [:white_check_mark:](day13.jl) |
| 14 | [:white_check_mark:](https://adventofcode.com/2024/day/14) | Simulation | Brute Force | 26.443 ms | 274.98 KiB | [:white_check_mark:](day14.jl) |
| 15 | [:white_check_mark:](https://adventofcode.com/2024/day/15) | Simulation | Flood Fill, BFS | 1.944 ms | 3.16 MiB | [:white_check_mark:](day15.jl) |
| 16 | [:white_check_mark:](https://adventofcode.com/2024/day/16) | Path Finding, Grid | Dijkstra's Algorithm, BFS, Priority Queue, Deque | 20.822 ms | 9.21 MiB | [:white_check_mark:](day16.jl) |
| 17 | [:white_check_mark:](https://adventofcode.com/2024/day/17) | Virtual Machine | Simulation, Reverse Engineering, Backtracking | 6.921 ms | 706.30 KiB | [:white_check_mark:](day17.jl) |
| 18 | [:white_check_mark:](https://adventofcode.com/2024/day/18) | Path Finding | BFS, Binary Search  | 3.007 ms | 5.51 MiB | [:white_check_mark:](day18.jl) |
| 19 | [:white_check_mark:](https://adventofcode.com/2024/day/19) | Strings | Backtracking, Memoization, Recursion  | 57.908 ms | 3.41 MiB | [:white_check_mark:](day19.jl) |
| 20 | [:white_check_mark:](https://adventofcode.com/2024/day/20) | Path Finding | BFS, Grid Traversal | 49.638 ms | 701.11 KiB| [:white_check_mark:](day20.jl) |
| 21 | [:white_check_mark:](https://adventofcode.com/2024/day/21) | Path Finding, Simulation | Memoization, Graph Traversal, Deque  | 296.609 μs | 78.89 KiB | [:white_check_mark:](day21.jl) |
| 22 | [:white_check_mark:](https://adventofcode.com/2024/day/22) | Simulation | Bitwise operations, Hashing, Memoization  | 25.522 ms | 1.18 MiB | [:white_check_mark:](day22.jl) |
| 23 | [:white_check_mark:](https://adventofcode.com/2024/day/23) | Graph | DFS, Clique Detection, Adjacency Matrix | 4.197 ms | 3.82 MiB | [:white_check_mark:](day23.jl) |
| 24 | [:white_check_mark:](https://adventofcode.com/2024/day/24) | Logic | Topological Sorting, Bitwise Operations | 310.021 ms | 2.16 MiB | [:white_check_mark:](day24.jl) |
| 25 | [:white_check_mark:](https://adventofcode.com/2024/day/25) | Matching | Brute Force  | 2.178 ms | 3.47 MiB | [:white_check_mark:](day25.jl) |


The benchmarks (`@btime`, personal input) were measured on this machine:
```
Platform Info:
  OS: Linux (x86_64-linux-gnu)
  CPU: 8 × Intel(R) Core(TM) i5-8250U CPU @ 1.60GHz
  WORD_SIZE: 64
  LIBM: libopenlibm
  LLVM: libLLVM-14.0.6 (ORCJIT, skylake)
  Threads: 1 on 8 virtual cores
```
