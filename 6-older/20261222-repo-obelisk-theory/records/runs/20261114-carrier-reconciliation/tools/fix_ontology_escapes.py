"""tracker #223: undo a doubled escape in two ONTOLOGY.json strings written by edit_ontology_json.py."""
import json

PATH = "theory/formalization/ONTOLOGY.json"
raw = open(PATH, encoding="utf-8").read()
d = json.loads(raw)
fixed = 0
for group in ("node_types", "edge_types"):
    for item in d[group]:
        if item["id"] in ("Content", "presentAt") and '\\"' in item.get("plain", ""):
            item["plain"] = item["plain"].replace('\\"', '"')
            fixed += 1
open(PATH, "w", encoding="utf-8").write(json.dumps(d, indent=2, ensure_ascii=False) + "\n")
print("fixed", fixed)
