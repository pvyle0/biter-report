commands.add_command("export-stats", "Exports production statistics to JSON and prints them to chat", function(command)

    local force = game.forces.player
    local surface = game.surfaces[1]
    local stats = force.get_item_production_statistics(surface)
    local items_to_track = {"iron-plate", "copper-plate", "steel-plate", "iron-ore", "copper-ore"}
    local result = {}

    for _, item_name in pairs(items_to_track) do
        local produced = stats.get_input_count(item_name)
        result[item_name] = produced
    end

    local json_string = helpers.table_to_json(result)

    helpers.write_file("biter-report/stats.json", json_string)
    game.print("--- Biter Report ---")
    for item_name, count in pairs(result) do
        game.print(item_name .. ": " .. count)
    end
    game.print("Stats saved to script-output/biter-report/stats.json")

end)