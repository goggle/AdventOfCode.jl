# https://adventofcode.com/2026/day/6

function parse_graph(input::AbstractString)::Dict{Int,Set{Int}}
    graph = Dict{Int,Set{Int}}()
    for line ∈ eachsplit(rstrip(input), '\n')
        left, right = split(line, '-')
        a = parse(Int, left)
        for b ∈ parse.(Int, split(right, ','))
            push!(get!(Set{Int}, graph, a), b)
            push!(get!(Set{Int}, graph, b), a)
        end
    end
    return graph
end

function distances(graph::Dict{Int,Set{Int}}, start::Int)::Dict{Int,Int}
    dist = Dict(start => 0)
    queue = [start]
    for id ∈ queue
        for nb ∈ graph[id]
            haskey(dist, nb) && continue
            dist[nb] = dist[id] + 1
            push!(queue, nb)
        end
    end
    return dist
end

# Position [row, col] (0-based) of every light, in a frame with corner A at [0, 0]
# and an adjacent corner B at [0, n-1]:  dA = r + c,  dB = r + (n-1-c)
function positions(graph::Dict{Int,Set{Int}})::Dict{Int,Vector{Int}}
    n = isqrt(length(graph))
    corners = [id for (id, nbs) ∈ graph if length(nbs) == 2]
    @assert n^2 == length(graph) && length(corners) == 4
    dA = distances(graph, corners[1])
    B = first(c for c ∈ corners if dA[c] == n - 1)    # adjacent corner, not the opposite one
    dB = distances(graph, B)
    pos = Dict{Int,Vector{Int}}()
    for id ∈ keys(graph)
        c = (dA[id] - dB[id] + n - 1) ÷ 2
        pos[id] = [dA[id] - c, c]
    end
    return pos
end

const ORIENTATIONS = [[a b; c d] for a ∈ -1:1, b ∈ -1:1, c ∈ -1:1, d ∈ -1:1 if [a b; c d]' * [a b; c d] == [1 0; 0 1]]

function day06(input::String; targets = ([47, 30], [29, 59], [56, 35]), light = 2026)
    graph = parse_graph(input)
    pos = positions(graph)
    m = isqrt(length(graph)) ÷ 2
    p1 = findfirst(==([m, m]), pos)
    p2 = place(pos, targets, light)
    return [p1, p2]
end

# Rotate/mirror and shift the grid so that lights 1, 2, 3 land on `targets`;
# return the coordinates of `light` as "x,y".
function place(pos, targets, light)
    for M ∈ ORIENTATIONS
        t = targets[1] - M * pos[1]
        if M * pos[2] + t == targets[2] && M * pos[3] + t == targets[3]
            return join(M * pos[light] + t, ',')
        end
    end
    error("no orientation puts lights 1, 2, 3 on $targets")
end
