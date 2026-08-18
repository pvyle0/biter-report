import os
import json

STATS_PATH = os.path.expanduser("~/.factorio/script-output/biter-report/stats.json")

def load_stats():
    with open(STATS_PATH, "r") as f:
        return json.load(f)

def search_item(query):
    data = load_stats()
    results = []
    for item_name, count in data["items"].items():
        if query.lower() in item_name.lower():
            results.append((item_name, count))
    return results