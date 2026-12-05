function day01(input::String)
    frequencies = parse.(Int, split(input))
    p1 = frequencies |> sum
    seen = Set{Int}(0)
    s = 0
    while true
        for freq ∈ frequencies
            s += freq
            if s ∈ seen
                return [p1, s]
            end
            push!(seen, s)
        end
    end
end
