"""tracker #223: print selected fields of one register row from two register files."""
import json
import sys

rid, fields = sys.argv[3], sys.argv[4].split(",")
for p in sys.argv[1:3]:
    for r in map(json.loads, open(p, encoding="utf-8")):
        if r["id"] == rid:
            print(p, {f: r.get(f) for f in fields})
