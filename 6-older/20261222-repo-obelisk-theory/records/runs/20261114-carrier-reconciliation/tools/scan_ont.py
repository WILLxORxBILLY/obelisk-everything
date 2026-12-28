"""tracker #223: list strings in ONTOLOGY.json that may restate October's model. Read-only."""
import json
import re
import sys

d = json.load(open(sys.argv[1]))
print(list(d))
PAT = re.compile(r"fill|per moment|between moments|D12|cylinder|PROPOSED|moves cells|works on content|"
                 r"on its content|turn|by label|D4|D5", re.I)


def walk(o, path=""):
    if isinstance(o, dict):
        for k, v in o.items():
            walk(v, path + "/" + str(k))
    elif isinstance(o, list):
        for i, v in enumerate(o):
            walk(v, path + "/" + str(i))
    elif isinstance(o, str) and PAT.search(o) and "/source/" not in path:
        print(path, "::", o[:500])


walk(d)
