"""tracker #223, after review-223: ONTOLOGY.json fixes (findings 1, 3, 6, 7, 8; note N3). Prints each change."""
import json

PATH = "theory/formalization/ONTOLOGY.json"
raw = open(PATH, encoding="utf-8").read()
d = json.loads(raw)
NOTE = " (TC-045, 2026-11-14; agent-written, tracker #223.)"
W101 = ("Will, W-101: \"i want to err on the side of caution calling cells \"fixed\". in the physics sense yes we are "
        "doing coordinate transformation which i want to make clear.\"")
changes = []


def put(obj, key, new, label):
    changes.append((label, key, obj.get(key), new))
    obj[key] = new


# finding 1
put(d, "status", "PROPOSED", "file")
put(d, "status_rule", "Only Will's words change a status. Every node, edge and invariant here is PROPOSED. S52 approved "
    "the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where an entry here restates a RULES.md item, that "
    "item's status is RULES.md's. 'basis' says where its content comes from: R = ruling or approved text; O = older "
    "record edition, agrees but unruled; ADDED = no ruling supplies it; G# = gap in GAPS.md. Since W-090, W-093 and "
    "W-105 a cell is one fixed spot, the same point at every moment at which it is present; expression is what sits at a "
    "cell; there is no content. Entries that say otherwise are marked as history. History: the earlier wording of this "
    "rule is in theory/history/CARRIERS-superseded-20261114.md." + NOTE, "file")

nodes = {n["id"]: n for n in d["node_types"]}
edges = {e["id"]: e for e in d["edge_types"]}

# note N3
cell = nodes["Cell"]
put(cell, "plain", cell["plain"].replace("; 'fixed' in the physics sense is a coordinate transformation, W-101)",
                                         "; " + W101 + ")"), "Cell")

# finding 6: D15 and the labels
agent = nodes["Agent"]
put(agent, "referent_note", "History: W-008's definition (\"what works on content such that, to some varying degree, "
    "that content is expressed\") had no referent after TC-020 (D4: \"Unsure\"; D15: \"i don't know these things.\"). "
    "W-054 (\"3\") answered it with the reading put to him, an agent \"is whatever moves cells toward a target pattern "
    "and back to it when disturbed, and is not itself a cell\", reworded by TC-044 under W-105 to \"drives what is "
    "expressed across cells\". The earlier note's exact words are in theory/history/CARRIERS-superseded-20261114.md."
    + NOTE, "Agent")

# finding 7
if "name_status" in agent:
    put(agent, "name_status", agent["name_status"].replace("Current meaning follows W-008 and S54",
        "Current meaning follows W-054 (TC-044's words under W-105) and S54; W-008 is history"), "Agent")
expr = nodes["Expression"]
put(expr, "plain", "What sits at a cell (W-093); not a unit. History: \"" + expr["plain"] + "\" (no content, W-105).",
    "Expression")
comp = edges["compatibilityOf"]
for key in ("status_note", "plain"):
    if "at its current height" in (comp.get(key) or ""):
        put(comp, key, comp[key].replace("at its current height", "at the cell's height"), "compatibilityOf")

# findings 3 and 8
s = d["cell_rulings_2026_10_22"]
old_tail = s["scope"][s["scope"].index(" TC-045 (2026-11-14):"):]
put(s, "scope", s["scope"].replace(old_tail, " TC-045 (2026-11-14; agent-written, tracker #223): W-090 withdrew W-024 to "
    "W-026, so the parts of these rulings that let a cell's height or direction differ between moments are history; "
    "W-093 makes expression what sits at a cell, and W-105 says there is no content. D12 (directedness toward A, or "
    "intensity; listed by the lead session and not put to Will, TC-020) is not open: W-082, whose approval row is "
    "recorded as superseding \"any earlier record that treats that meaning as open\", with W-083 (\"Given, not an open "
    "question\"); CLAUDE.md, \"What activation means\", records the same. D2 (containment, \"Idk yet\"), D6 (the drawing "
    "rule), D8 (\"unclear\"), D11 (coverage beside L2, \"i'm not sure on 2\"), D13 and D14 stay open as the approved text "
    "has them (§2, §12)."), "cell_rulings_2026_10_22")

open(PATH, "w", encoding="utf-8").write(json.dumps(d, indent=2, ensure_ascii=False) + "\n")
for label, key, old, new in changes:
    print(f"{label}.{key}\n  OLD: {old}\n  NEW: {new}")
