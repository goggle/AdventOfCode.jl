function day01(input::String)
    sums = map(x -> parse.(Int, eachsplit(x)) |> sum, eachsplit(input, "\n\n"))
    partialsort!(sums, 1:3, rev = true)
    return [sums[1], sums[1:3] |> sum]
end
