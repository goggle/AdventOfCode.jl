function day19(input::String = readInput(joinpath(@__DIR__, "..", "..", "data", "day19.txt")))
    blueprints = parse_input(input)

    p1_results = Vector{Int}(undef, length(blueprints))
    p2_results = Vector{Int}(undef, min(length(blueprints), 3))

    Threads.@threads for i ∈ eachindex(blueprints)
        blueprint = blueprints[i]
        result = solve(
            Int8(24), 
            (Int8(blueprint[2]), Int8(blueprint[3]), Int8(blueprint[4]), Int8(blueprint[5]), Int8(blueprint[6]), Int8(blueprint[7])),
            (Int8(0), Int8(0), Int8(0), Int8(0)),
            (Int8(1), Int8(0), Int8(0), Int8(0)),
            0,
            (true, true, true, true)
        )
        p1_results[i] = blueprint[1] * result
    end

    Threads.@threads for i ∈ 1:min(length(blueprints), 3)
        blueprint = blueprints[i]
        p2_results[i] = solve(
            Int8(32), 
            (Int8(blueprint[2]), Int8(blueprint[3]), Int8(blueprint[4]), Int8(blueprint[5]), Int8(blueprint[6]), Int8(blueprint[7])),
            (Int8(0), Int8(0), Int8(0), Int8(0)),
            (Int8(1), Int8(0), Int8(0), Int8(0)),
            0,
            (true, true, true, true)
        )
    end

    return [sum(p1_results), prod(p2_results)]
end

function parse_input(input::AbstractString)
    blueprints = Vector{Vector{Int}}()
    for line in eachsplit(input, "\n", keepempty = false)
        numbers = [parse(Int, m.match) for m in eachmatch(r"\d+", line)]
        push!(blueprints, numbers)
    end
    return blueprints
end

@inline function solve(time_left::Int8, build_costs::NTuple{6, Int8}, material_inventory::NTuple{4, Int8}, robot_inventory::NTuple{4, Int8}, max_geode::Int, allow::NTuple{4, Bool})
    # Base case
    time_left == 0 && return Int(material_inventory[4])
    
    # Pre-compute what we can build
    can_build = (
        material_inventory[1] >= build_costs[1],
        material_inventory[1] >= build_costs[2],
        material_inventory[1] >= build_costs[3] && material_inventory[2] >= build_costs[4],
        material_inventory[1] >= build_costs[5] && material_inventory[3] >= build_costs[6],
    )

    # Collect materials
    new_materials = (
        material_inventory[1] + robot_inventory[1],
        material_inventory[2] + robot_inventory[2], 
        material_inventory[3] + robot_inventory[3],
        material_inventory[4] + robot_inventory[4]
    )

    # Enhanced pruning: estimate maximum possible geodes
    if can_build[4]
        max_additional_geode = time_left * robot_inventory[4] + time_left * (time_left - 1) ÷ 2
    else
        max_additional_geode = time_left * robot_inventory[4] + (time_left - 1) * (time_left - 2) ÷ 2
    end
    
    material_inventory[4] + max_additional_geode <= max_geode && return max_geode

    # Always build geode robot if possible
    if can_build[4]
        return solve(
            time_left - Int8(1), 
            build_costs,
            (new_materials[1] - build_costs[5], new_materials[2], new_materials[3] - build_costs[6], new_materials[4]),
            (robot_inventory[1], robot_inventory[2], robot_inventory[3], robot_inventory[4] + Int8(1)),
            max_geode, 
            (true, true, true, true)
        )
    end
    
    # Pre-compute max costs to avoid repeated calculations
    max_ore_cost = max(build_costs[1], build_costs[2], build_costs[3], build_costs[5])
    
    # Try building other robots
    local_max = max_geode
    
    if can_build[3] && allow[3] && robot_inventory[3] < build_costs[6]
        geode = solve(
            time_left - Int8(1), 
            build_costs,
            (new_materials[1] - build_costs[3], new_materials[2] - build_costs[4], new_materials[3], new_materials[4]),
            (robot_inventory[1], robot_inventory[2], robot_inventory[3] + Int8(1), robot_inventory[4]),
            local_max, 
            (true, true, true, true)
        )
        local_max = max(local_max, geode)
    end
    
    if can_build[2] && allow[2] && robot_inventory[2] < build_costs[4]
        geode = solve(
            time_left - Int8(1), 
            build_costs,
            (new_materials[1] - build_costs[2], new_materials[2], new_materials[3], new_materials[4]),
            (robot_inventory[1], robot_inventory[2] + Int8(1), robot_inventory[3], robot_inventory[4]),
            local_max, 
            (true, true, true, true)
        )
        local_max = max(local_max, geode)
    end
    
    if can_build[1] && allow[1] && robot_inventory[1] < max_ore_cost
        geode = solve(
            time_left - Int8(1), 
            build_costs,
            (new_materials[1] - build_costs[1], new_materials[2], new_materials[3], new_materials[4]),
            (robot_inventory[1] + Int8(1), robot_inventory[2], robot_inventory[3], robot_inventory[4]),
            local_max, 
            (true, true, true, true)
        )
        local_max = max(local_max, geode)
    end
    
    # Wait option (only if we can't build geode robot)
    geode = solve(
        time_left - Int8(1), 
        build_costs, 
        new_materials, 
        robot_inventory, 
        local_max, 
        (!can_build[1], !can_build[2], !can_build[3], !can_build[4])
    )
    
    return max(local_max, geode)
end