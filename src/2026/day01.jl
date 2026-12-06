# https://adventofcode.com/2026/day/1

using StatsBase

function day01(input::String)
    counts = countmap(parse.(Int, split(rstrip(input), '\n')))
    sorted_by_val = sort(collect(keys(counts)), by=k -> counts[k], rev=true)
    return [prod(sorted_by_val[1:3]), prod(sorted_by_val[(end-2):end])]
end
