using AdventOfCode
using Test

# Run everything:        julia --project -e 'using Pkg; Pkg.test()'
# Run selected years:    julia --project -e 'using Pkg; Pkg.test(test_args=["2023", "2024"])'
const SELECTED = isempty(ARGS) ? AdventOfCode.YEARS : parse.(Int, ARGS)

@testset "AdventOfCode.jl" begin
    for year in SELECTED
        testfile = joinpath(@__DIR__, string(year), "runtests.jl")
        isfile(testfile) || continue
        if !isdir(joinpath(pkgdir(AdventOfCode), "data", string(year)))
            @warn "No input data for $year, skipping its tests. Run `git submodule update --init`."
            continue
        end
        include(testfile)
    end
end
