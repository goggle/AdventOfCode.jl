# https://adventofcode.com/2026/day/7

using SparseArrays

const AT = r"^([A-Z]+) is at (-?\d+),(-?\d+)$"
const FROM = r"^([A-Z]+) is ([-+]\d+),([-+]\d+) from ([A-Z]+)$"
const BETWEEN = r"^([A-Z]+) is between ([A-Z]+) and ([A-Z]+)$"

# One instruction as a linear equation:  sum(coef * position[name]) == (dx, dy)
struct Equation
    terms::Vector{Pair{String,Int}}
    rhs::NTuple{2,Int}
end

function parse_equation(line::AbstractString)::Equation
    if (m = match(AT, line)) !== nothing             # Z = (x, y)
        return Equation([m[1] => 1], (parse(Int, m[2]), parse(Int, m[3])))
    elseif (m = match(FROM, line)) !== nothing       # Z - X = (dx, dy)
        return Equation([m[1] => 1, m[4] => -1], (parse(Int, m[2]), parse(Int, m[3])))
    elseif (m = match(BETWEEN, line)) !== nothing    # 2Z - X - Y = 0
        return Equation([m[1] => 2, m[2] => -1, m[3] => -1], (0, 0))
    end
    error("Unexpected input line: $line")
end

# Solve all instructions as one linear system; returns name -> "x,y".
# The system is underdetermined, but every name that is uniquely determined
# (like SHOVEL and X) gets the same value in every solution.
function locate(input::AbstractString)
    eqs = parse_equation.(eachsplit(rstrip(input), '\n'))
    idx = Dict{String,Int}()
    for eq ∈ eqs, (name, _) ∈ eq.terms
        get!(idx, name, length(idx) + 1)
    end
    rows, cols, coefs = Int[], Int[], Int[]
    for (r, eq) ∈ enumerate(eqs), (name, coef) ∈ eq.terms
        push!(rows, r)
        push!(cols, idx[name])
        push!(coefs, coef)
    end
    A = sparse(rows, cols, Float64.(coefs), length(eqs), length(idx))
    B = Float64[eq.rhs[k] for eq ∈ eqs, k ∈ 1:2]
    P = round.(Int, A \ B)
    return name -> join(P[idx[name], :], ',')
end

function day07(input::String)
    pos = locate(input)
    return [pos("SHOVEL"), pos("X")]
end
