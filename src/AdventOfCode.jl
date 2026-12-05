"""
    AdventOfCode

Solutions for [Advent of Code](https://adventofcode.com/), all years in one package.

Years and days are discovered automatically from the files in `src/`:

    src/YYYY/dayNN.jl   →   AOCYYYY.DayNN (module)  and  AOCYYYY.dayNN(input) (exported)

Any other `.jl` file in a year directory (e.g. `src/2019/intcode.jl`) is a shared
helper. It is included once into the year module, before the days, so day files can
pick it up with `using ..HelperModule`.

Use [`new_day`](@ref) to scaffold a new puzzle.
"""
module AdventOfCode

using Printf

export readInput, generate_image
export solve, benchmark, benchmark_table, to_markdown_table, new_day

include("utils.jl")
using .Utils

# --------------------------------------------------------------------------
# Discovery of years and days
# --------------------------------------------------------------------------

const SRC_DIR = @__DIR__
const DAY_FILE = r"^day(\d{2})\.jl$"

# Adding a new year directory invalidates the precompile cache.
include_dependency(SRC_DIR)

_isyeardir(name) = occursin(r"^\d{4}$", name) && isdir(joinpath(SRC_DIR, name))

"""Years that have a directory in `src/`."""
const YEARS = sort!([parse(Int, d) for d in readdir(SRC_DIR) if _isyeardir(d)])

"""Days with a solution file, per year (`DAYS[2019] == 1:25`, ...)."""
const DAYS = Dict(
    year => sort!([parse(Int, m[1]) for m in
                   (match(DAY_FILE, f) for f in readdir(joinpath(SRC_DIR, string(year))))
                   if m !== nothing])
    for year in YEARS)

function _year_module_expr(year::Int)
    ydir = joinpath(SRC_DIR, string(year))
    # Adding/removing a file in the year directory invalidates the precompile cache.
    include_dependency(ydir)

    stmts = Any[:(using ..Utils)]

    # Shared helpers (every non-day file), included once at year level.
    for f in sort(readdir(ydir))
        if endswith(f, ".jl") && !occursin(DAY_FILE, f)
            push!(stmts, :(include($(joinpath(ydir, f)))))
        end
    end

    # One module per day plus an exported convenience wrapper that defaults to
    # the personal puzzle input from the `data` submodule.
    for day in DAYS[year]
        dd = lpad(day, 2, '0')
        M = Symbol("Day", dd)
        f = Symbol("day", dd)
        file = joinpath(ydir, "day$dd.jl")
        push!(stmts, Expr(:module, true, M, Expr(:block,
            :(using ...Utils),
            :(include($file)))))
        push!(stmts, :($f(input::AbstractString = readInput($year, $day)) = $M.$f(String(input))))
        push!(stmts, :(export $f))
    end

    return Expr(:module, true, Symbol("AOC", year), Expr(:block, stmts...))
end

for year in YEARS
    Core.eval(@__MODULE__, _year_module_expr(year))
    mod = Symbol("AOC", year)
    @eval export $mod
end

"""
    yearmodule(year) -> Module

Return the module `AOC<year>`.
"""
function yearmodule(year::Integer)
    year in YEARS || throw(ArgumentError("no solutions for year $year (available: $(join(YEARS, ", ")))"))
    return getfield(@__MODULE__, Symbol("AOC", year))
end

function _dayfunction(year::Integer, day::Integer)
    ymod = yearmodule(year)
    day in DAYS[year] || throw(ArgumentError("no solution for $year day $day"))
    return getfield(ymod, Symbol("day", lpad(day, 2, '0')))
end

"""
    solve(year, day; input = readInput(year, day))

Run the solution for `year`/`day` and return its result (usually `[part1, part2]`).
"""
function solve(year::Integer, day::Integer; input::AbstractString = readInput(year, day))
    return _dayfunction(year, day)(input)
end

include("benchmark.jl")
include("scaffold.jl")

end # module AdventOfCode
