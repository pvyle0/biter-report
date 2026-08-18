commands.add_command("export-stats", "Exports production statistics to JSON and prints them to chat", function(command)

    local force = game.forces.player
    local surface = game.surfaces[1]
    local stats = force.get_item_production_statistics(surface)

    local result = {}
    for item_name, count in pairs(stats.input_counts) do
        result[item_name] = count
    end

    local json_string = helpers.table_to_json(result)

    helpers.write_file("biter-report/stats.json", json_string)
    game.print("Biter Report: stats exported to script-output/biter-report/stats.json")

end)