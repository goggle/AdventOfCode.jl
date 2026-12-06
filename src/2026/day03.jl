# https://adventofcode.com/2026/day/3

function day03(input::String)
    lines = split(rstrip(input), '\n')
    grid = [lines[r][c] == '#' for r ∈ eachindex(lines), c ∈ eachindex(lines[1])]
    return [part1(grid), part2(grid)]
end

function part1(grid::Matrix{Bool})::Int
    n = 0
    nrows, ncols = size(grid)
    for a ∈ findall(grid)
        for i ∈ 1:min(nrows-a[1], ncols-a[2])
            if grid[a[1]+i, a[2]] && grid[a[1], a[2]+i] && grid[a[1]+i, a[2]+i]
                n += 1
            end
        end
    end
    return n
end

function part2(grid::Matrix{Bool})::Int
    trees = findall(grid)
    n = 0
    for p ∈ trees, q ∈ trees
        a, b = Tuple(q - p)                # edge vector v = (a, b)
        (a > 0 && b >= 0) || continue      # one edge direction per square
        w = CartesianIndex(b, -a)          # v rotated by 90°
        n += checkbounds(Bool, grid, p + w) && checkbounds(Bool, grid, q + w) && grid[p+w] && grid[q+w]
    end
    return n
end
