using Downloads

const PKG_DIR = normpath(joinpath(@__DIR__, ".."))
const TEMPLATE = joinpath(@__DIR__, "templates", "day.jl")

"""
    new_day(year, day; download = true)

Scaffold a new puzzle:

1. create `src/YYYY/dayNN.jl` from `src/templates/day.jl` (never overwrites),
2. add a `@testset "Day N"` stub to `test/YYYY/runtests.jl` (created if needed),
3. if `download` is true and `ENV["AOC_SESSION"]` is set, download the personal
   input to `data/YYYY/dayNN.txt` (skipped if the file already exists).

Restart Julia afterwards (or re-run `using AdventOfCode` in a fresh session) so the new
day is picked up: years and days are discovered when the package is loaded.
"""
function new_day(year::Integer, day::Integer; download::Bool = true)
    1 <= day <= 25 || throw(ArgumentError("day must be between 1 and 25"))
    dd = lpad(day, 2, '0')

    src = joinpath(PKG_DIR, "src", string(year), "day$dd.jl")
    if isfile(src)
        @info "Solution file already exists, leaving it untouched" src
    else
        mkpath(dirname(src))
        content = replace(read(TEMPLATE, String),
                          "{{YEAR}}" => string(year), "{{DAY}}" => string(day), "{{DD}}" => dd)
        write(src, content)
        @info "Created $src"
    end

    _add_test_stub(year, day)

    if download
        _download_input(year, day)
    end

    println("""

        Next steps:
          • implement `day$dd` in src/$year/day$dd.jl
          • restart Julia, then: using AdventOfCode; AOC$year.day$dd()
          • fill in the expected answers in test/$year/runtests.jl
          • commit the input inside the data submodule (see README)""")
    return src
end

function _add_test_stub(year::Integer, day::Integer)
    dd = lpad(day, 2, '0')
    file = joinpath(PKG_DIR, "test", string(year), "runtests.jl")
    stub = """
        @testset "Day $day" begin
            # sample = \"\"\"
            # \"\"\"
            # @test AOC$year.day$dd(sample) == [0, 0]
            @test_skip AOC$year.day$dd() == [0, 0]
        end
    """
    if !isfile(file)
        mkpath(dirname(file))
        write(file, "@testset \"AOC$year\" begin\n$(stub)end\n")
        @info "Created $file"
        return
    end
    text = read(file, String)
    if occursin("@testset \"Day $day\"", text)
        @info "Test set for day $day already exists in $file"
        return
    end
    body = rstrip(text)
    endswith(body, "end") || error("Cannot find the closing `end` of the year test set in $file")
    write(file, body[1:end-3] * "\n" * stub * "end\n")
    @info "Added test stub for day $day to $file"
end

function _download_input(year::Integer, day::Integer)
    path = Utils.inputpath(year, day)
    if isfile(path)
        @info "Input already present" path
        return
    end
    session = get(ENV, "AOC_SESSION", "")
    if isempty(session)
        @warn "ENV[\"AOC_SESSION\"] is not set, not downloading the input. " *
              "Save it to $path yourself."
        return
    end
    url = "https://adventofcode.com/$year/day/$day/input"
    headers = ["Cookie" => "session=$session",
               "User-Agent" => get(ENV, "AOC_USER_AGENT", "AdventOfCode.jl input downloader (Julia)")]
    mkpath(dirname(path))
    tmp = path * ".part"
    try
        Downloads.download(url, tmp; headers)
        mv(tmp, path; force = true)
        @info "Downloaded input to $path"
    catch e
        rm(tmp; force = true)
        @warn "Could not download $url (is the puzzle unlocked and the session cookie valid?)" exception = e
    end
end
