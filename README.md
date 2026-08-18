# Biter Report

> Check your Factorio factory's stats without opening the game.

Biter Report pairs a lightweight Factorio mod (exports production statistics to JSON) with a Telegram bot that lets you check your factory's numbers remotely.

> Very early stage. The mod exports full production stats to JSON. The bot is not built yet.

## How it works

1. A Factorio mod (Lua) adds a console command that reads production statistics and writes them to a JSON file
2. A Python bot (planned) reads that JSON and sends the numbers to you on Telegram/Discord

## Roadmap

Mod
- [x] Console command that exports all produced items to JSON
- [x] Export runs on demand via /export-stats
- [ ] Track fluid production (not just items)
- [ ] Localization (English / Russian)
- [ ] Publish on mods.factorio.com

Bot
- [ ] Read the JSON file and print stats to console
- [ ] Search for an item by name/substring (e.g. "plate" finds iron-plate, copper-plate, steel-plate)
- [ ] Telegram command that sends current stats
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

## Bot (coming soon)

Not implemented yet.

## License

MIT
