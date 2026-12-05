using BenchmarkTools

"""
    benchmark(year, day) -> NamedTuple
    benchmark(year)      -> Vector
    benchmark()          -> Vector

Benchmark solutions on the personal inputs (minimum time, as reported by `@btime`, and allocated memory).
"""
function benchmark(year::Integer, day::Integer)
    f = _dayfunction(year, day)
    input = readInput(year, day)
    result = @benchmark $f($input)
    m = minimum(result)
    return (year = Int(year), day = Int(day), time = time(m), memory = memory(m))
end

function benchmark(year::Integer)
    yearmodule(year)  # validate
    results = []
    for day in DAYS[year]
        try
            push!(results, benchmark(year, day))
        catch e
            @warn "Failed to benchmark $year day $day" exception = e
        end
    end
    return results
end

benchmark() = reduce(vcat, (benchmark(year) for year in YEARS); init = [])

"""
    to_markdown_table(results)

Markdown table with `Year | Day | Time | Allocated memory` columns.
"""
function to_markdown_table(results)
    lines = ["| Year | Day | Time | Allocated memory |",
             "|-----:|----:|-----:|-----------------:|"]
    for r in results
        push!(lines, "| $(r.year) | $(r.day) | $(BenchmarkTools.prettytime(r.time)) | $(BenchmarkTools.prettymemory(r.memory)) |")
    end
    return join(lines, "\n")
end

"""
    benchmark_table(year; results = benchmark(year))

Markdown table for a year README: `Day | Problem | Time | Allocated memory | Source`.
"""
function benchmark_table(year::Integer; results = benchmark(year))
    lines = ["| Day | Problem | Time | Allocated memory | Source |",
             "|----:|:-------:|-----:|-----------------:|:------:|"]
    for r in results
        dd = lpad(r.day, 2, '0')
        push!(lines, "| $(r.day) | [:white_check_mark:](https://adventofcode.com/$(r.year)/day/$(r.day)) | " *
                     "$(BenchmarkTools.prettytime(r.time)) | $(BenchmarkTools.prettymemory(r.memory)) | " *
                     "[:white_check_mark:](day$dd.jl) |")
    end
    return join(lines, "\n")
end
