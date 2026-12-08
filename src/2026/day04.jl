# https://adventofcode.com/2026/day/4

function day04(input::String)
    lines = split(rstrip(input), '\n')
    p1 = sum(shortest_generator, lines)
    p2 = shortest_generator(join(lines))
    return [p1, p2]
end

function shortest_generator(s::AbstractString)::Int
    known = [(i, c) for (i, c) ∈ enumerate(codeunits(s)) if c ≠ UInt8('?')]
    gen = Vector{UInt8}(undef, length(s))
    minlen = max(count(c -> any(k -> k[2] == c, known), b"roygbv"), 1)
    for len ∈ minlen:length(s)
        fits(known, gen, len) && return len
    end
    return length(s)
end

function fits(known, gen, len)
    fill!(view(gen, 1:len), 0x00)
    for (i, c) ∈ known
        k = mod1(i, len)
        if gen[k] == 0x00
            gen[k] = c
        elseif gen[k] ≠ c
            return false
        end
    end
    return true
end
