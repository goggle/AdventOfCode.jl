# https://adventofcode.com/2026/day/5

struct Button
    op::Char   # '0' append digit, '*' multiply, '/' divide, 'r' replace digits, 'o' octal, 'b' backspace
    a::Int
    b::Int
end

function parse_button(t::AbstractString)::Button
    t == "oct" && return Button('o', 0, 0)
    t == "bksp" && return Button('b', 0, 0)
    t[1] == '*' && return Button('*', parse(Int, t[2:end]), 0)
    t[1] == '/' && return Button('/', parse(Int, t[2:end]), 0)
    if occursin("->", t)
        a, b = parse.(Int, split(t, "->"))
        return Button('r', a, b)
    end
    return Button('0', parse(Int, t), 0)   # single digit to append
end

function press(btn::Button, x::Int)::Int
    op, a = btn.op, btn.a
    op == '0' && return 10x + a  # only works if 'a' is a single digit number
    op == '*' && return x * a
    op == '/' && return div(x, a)
    op == 'b' && return div(x, 10)
    op == 'o' && return parse(Int, string(x; base=8))
    return parse(Int, replace(string(x), string(a) => string(btn.b)))   # 'r'
end

# Sum of all numbers reachable from 0 with at most `maxpresses` presses,
# never reaching `limit` or above.
function reachable_sum(buttons; maxpresses=typemax(Int), limit=typemax(Int))
    seen = Set(0)
    frontier = [0]
    for _ ∈ 1:maxpresses
        next = Int[]
        for x ∈ frontier, btn ∈ buttons
            y = press(btn, x)
            if y < limit && y ∉ seen
                push!(seen, y)
                push!(next, y)
            end
        end
        isempty(next) && break
        frontier = next
    end
    return sum(seen)
end

function day05(input::String)
    buttons = [parse_button(m[1]) for m ∈ eachmatch(r"\[([^\]]+)\]", input)]
    return [reachable_sum(buttons; maxpresses=3), reachable_sum(buttons; limit=10_000)]
end
