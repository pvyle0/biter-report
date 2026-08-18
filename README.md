# Biter Report

> Check your Factorio factory's stats without opening the game.

Biter Report pairs a lightweight Factorio mod (exports production statistics to JSON) with a Telegram bot that lets you check your factory's numbers remotely.

## How it works

1. A Factorio mod (Lua) adds a console command that reads production statistics and writes them to a JSON file
2. A Python bot reads that JSON and sends the numbers to you on Telegram

## Roadmap

Mod
- [x] Export all produced items to JSON
- [x] Export fluid production
- [x] Export kill count statistics
- [x] Export electricity production/consumption
- [x] Export runs on demand via /export-stats
- [ ] Localization (English / Russian)
- [ ] Publish on mods.factorio.com

Bot
- [x] Read the JSON file
- [x] Search for an item by name/substring (e.g. "plate" finds iron-plate, copper-plate, steel-plate)
- [ ] Telegram command that sends current stats
- [ ] Inline keyboard buttons instead of typed commands
- [ ] Snapshot history: compare stats now vs N minutes/hours ago (with % change)
- [ ] Discord version of the bot

## Mod installation

1. Copy the mod/ folder into your Factorio mods directory:
   - Windows: %APPDATA%\Factorio\mods
   - Linux: ~/.factorio/mods
2. Rename the copied folder to biter-report
3. Enable the mod in Factorio's mod menu
4. In-game, open the console (~) and run: /export-stats

This saves current production stats to script-output/biter-report/stats.json.

## Bot

Reads the exported JSON and lets you query stats via Telegram. Requires a bot token from @BotFather stored in a local .env file.

## License

MIT
