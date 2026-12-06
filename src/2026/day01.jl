# https://adventofcode.com/2026/day/1

using DataStructures

function day01(input::String)
    lines = split(rstrip(input), '\n')
    dd = DefaultDict{Int,Int}(0)
    for line ∈ lines
        dd[parse(Int, line)] += 1
    end
    sorted_by_val = sort(keys(dd), by=k -> dd[k], rev=true)
    p1 = sorted_by_val[1:3] |> prod
    p2 = sorted_by_val[(end-2):end] |> prod
    return [p1, p2]
end
