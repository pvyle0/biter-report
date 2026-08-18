commands.add_command("export-stats", "Exports production statistics to JSON and prints them to chat", function(command)

    local force = game.forces.player
    local surface = game.surfaces[1]
    local stats = force.get_item_production_statistics(surface)

    local result = {}
    for item_name, count in pairs(stats.input_counts) do
        result[item_name] = count
    end

    local fluid_stats = force.get_fluid_production_statistics(surface)
    local fluids = {}
    for fluid_name, count in pairs(fluid_stats.input_counts) do
        fluids[fluid_name] = count
    end

    local kill_stats = force.get_kill_count_statistics(surface)
    local kills = {}
    for entity_name, count in pairs(kill_stats.input_counts) do
        kills[entity_name] = count
    end

    local export_data = {
        items = result,
        fluids = fluids,
        kills = kills
    }
    local json_string = helpers.table_to_json(export_data)

    helpers.write_file("biter-report/stats.json", json_string)
    game.print("Biter Report: stats exported to script-output/biter-report/stats.json")

end)