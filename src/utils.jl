"""
Helpers available in every day module (via `using ...Utils`).

Names are brought in with a plain `using`, so a day file may still define its own
function with the same name (e.g. `generate_image` in 2016 day 16).
"""
module Utils

using Printf

export readInput, generate_image, inputpath

const DATA_DIR = normpath(joinpath(@__DIR__, "..", "data"))

"""
    inputpath(year, day) -> String

Path of the personal puzzle input, `data/YYYY/dayNN.txt`.
"""
inputpath(year::Integer, day::Integer) = joinpath(DATA_DIR, string(year), @sprintf("day%02d.txt", day))

"""
    readInput(path::AbstractString) -> String

Read a puzzle input from a file.
"""
readInput(path::AbstractString) = read(path, String)

"""
    readInput(year, day) -> String

Read the personal puzzle input for `year`/`day` from the `data` submodule.
"""
function readInput(year::Integer, day::Integer)
    path = inputpath(year, day)
    isfile(path) || error("""
        Input file not found: $path
        Check out the data submodule with `git submodule update --init`, or fetch
        the input with `AdventOfCode.new_day($year, $day)` (needs ENV["AOC_SESSION"]).""")
    return readInput(path)
end

"""
    generate_image(image; toblock='#', toempty='.')

Render a character matrix (indexed `[x, y]`) as block characters, for puzzles whose
answer is ASCII art.
"""
function generate_image(image; toblock='#', toempty='.')
    block = '█'
    empty = ' '
    output = ""
    for i ∈ 1:size(image, 2)
        row = join(image[:, i])
        row = replace(row, toblock => block)
        row = replace(row, toempty => empty)
        output *= row * "\n"
    end
    return output
end

end # module Utils
