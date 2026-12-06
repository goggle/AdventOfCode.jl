# https://adventofcode.com/2026/day/2

const ORDER = "roygbv"
dist(a, b) = mod(b - a - 1, 6) + 1
walk(rs) = sum(dist.([1; rs[1:(end-1)]], rs))

function day02(input::String)
    rs = [findfirst(c, ORDER) for c in rstrip(input)]
    blocks = filter(in(rs), [1, 6, 5, 4, 3, 2])
    return [walk(rs), walk(blocks) + 6 * (length(rs) - length(blocks))]
end

