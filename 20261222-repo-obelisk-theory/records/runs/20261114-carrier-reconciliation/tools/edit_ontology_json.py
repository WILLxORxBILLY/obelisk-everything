"""tracker #223: ONTOLOGY.json edits under TC-045 (W-105). --check only tests that a round trip is byte-identical."""
import json
import sys

PATH = "theory/formalization/ONTOLOGY.json"
raw = open(PATH, encoding="utf-8").read()
d = json.loads(raw)


def dump(obj):
    return json.dumps(obj, indent=2, ensure_ascii=False) + ("\n" if raw.endswith("\n") else "")


if "--check" in sys.argv:
    print("round trip identical:", dump(d) == raw)
    sys.exit(0)

NOTE = " (TC-045, 2026-11-14; agent-written, tracker #223.)"
nodes = {n["id"]: n for n in d["node_types"]}
edges = {e["id"]: e for e in d["edge_types"]}
changes = []


def set_field(obj, key, new, label):
    old = obj.get(key)
    obj[key] = new
    changes.append((label, key, old, new))


set_field(d, "status", "APPROVED in five items (S52, 2026-10-11), not ratified", "file")
set_field(d, "status_rule", "Only Will's words change a status. Will approved the formal encoding in five items (S52, "
          "2026-10-11), not ratified; the blanket PROPOSED label this file carried does not reverse that approval "
          "(STATUS.md). 'basis' says where its content comes from: R = ruling or approved text; O = older record "
          "edition, agrees but unruled; ADDED = no ruling supplies it; G# = gap in GAPS.md. Since W-090, W-093 and "
          "W-105 a cell is one fixed spot, the same point at every moment at which it is present; expression is what "
          "sits at a cell; there is no content. Entries that say otherwise are marked as history." + NOTE, "file")

n = nodes["ReferenceCone"]
set_field(n, "status_note", "There is no outer wall and no cylinder: Will, \"No cylinder. No need for it\" (W-092). "
          "History: from 2026-11-10 to 2026-11-11 the cylinder was an invariant of the model (W-088, TC-033); no node "
          "or edge of this file encoded it." + NOTE, "ReferenceCone")

n = nodes["Exterior"]
set_field(n, "plain", "The space outside the cone: the expressionspace, with its own dynamics (W-105: \"the exterior "
          "is the expressionspace with its own dynamics.\"). History: \"being filled\" (nothing fills a cell, W-090, "
          "W-105).", "Exterior")

n = nodes["Content"]
set_field(n, "plain", "History: what fills the space. There is no content (W-105: \"there is no more \\\"content\\\". "
          "Content is newtonian physics thinking. the space exists or does not. the space may have expression.\").",
          "Content")

n = nodes["Cell"]
set_field(n, "plain", "The unit of space: one fixed spot, the same as a pixel or voxel (W-093), at a point on or beyond "
          "the lateral surface, below A's level, the same point at every moment at which it is present (W-018, "
          "W-090; 'fixed' in the physics sense is a coordinate transformation, W-101). Expression is what sits at a "
          "cell (W-093). History: from 2026-10-22 to W-090 a cell had a label and one point per moment whose height, "
          "direction and departure might differ between moments, a turned cell being the same cell.", "Cell")

for nid, n in nodes.items():
    if "the expression of the state of the content filling the space" in (n.get("plain") or "").lower():
        set_field(n, "plain", "The system-level scalar; activation is what L2 is measuring (W-019), and L2 is a degree "
                  "(W-027); activation is its magnitude. Given from outside (W-055). History: the S24 gloss \"The "
                  "expression of the state of the content filling the space\" (no content, W-105).", nid)
        set_field(n, "status_note", "TC-020 (W-019, W-027): \"activation is what L2 is measuring.\"; \"L2 is a "
                  "degree\". W-055: \"Keep it given from outside\"; received per window, never computed by the theory. "
                  "W-082, W-083: what activation is, in his words, is in the approved text section 3. History: D5 "
                  "(\"Unsure\") was open from 2026-10-22 to 2026-10-29." + NOTE, nid)
    if nid == "Agent" or "works on content" in (n.get("plain") or ""):
        set_field(n, "plain", "an agent is whatever drives what is expressed across cells toward a target pattern and "
                  "back to it when disturbed, and is not itself a cell. Its reference configuration is an attractor: "
                  "the target pattern toward which what it drives tends and returns when disturbed. The reference "
                  "configuration is distinct from the present configuration and from A. An agent is not one cell and "
                  "not a cluster of cells. History-dependent response does not itself establish target change. If an "
                  "application gives a target its own dynamics, those dynamics and their evidence must be explicit in "
                  "its state model; no universal target-adaptation law is selected, and the fixed-target case "
                  "remains. (W-054; TC-044's words under W-105.)", nid)
        if "referent_note" in n:
            set_field(n, "referent_note", "History: W-008's definition (\"what works on content such that, to some "
                      "varying degree, that content is expressed\") had no referent after TC-020 (D4: \"Unsure\"); "
                      "W-054 (\"3\") answered it with a reading that said \"moves cells\", reworded by TC-044 under "
                      "W-105 to \"drives what is expressed across cells\"." + NOTE, nid)

for nid, n in nodes.items():
    for c in n.get("candidates", []):
        if c.get("name") == "fixedCylinder":
            set_field(c, "status_note", "History. There is no cylinder: Will, \"No cylinder. No need for it\" (W-092), "
                      "replacing W-088; so the cylinder is not a rule or normalization of the model and this is no "
                      "longer a candidate. No formula is selected (S45). cylinderNorm stays in Lean as mathematics."
                      + NOTE, f"{nid}.fixedCylinder")

e = edges["fills"]
set_field(e, "status_note", "History. Superseded by TC-020 (\"cells fill the exterior\"), itself history: nothing fills "
          "a cell (W-090: \"who ever said fills?\"), and there is no content (W-105)." + NOTE, "fills")

for eid, e in edges.items():
    if e.get("out") == "1 per moment present":
        set_field(e, "out", "1, the same at every moment present", eid)
        set_field(e, "plain", "Each cell sits at one fixed point on or outside the cone's surface, below A's level, the "
                  "same point at every moment at which it is present (W-090, W-093). History: \"Height, direction and "
                  "departure may differ between moments.\"", eid)
    if "identity across moments is by label" in (e.get("plain") or ""):
        set_field(e, "plain", "The moments at which a cell is present. Each application declares cell identity across "
                  "records (approved section 2). History: \"identity across moments is by label (\\\"same cell\\\")\" "
                  "(W-026, withdrawn by W-090).", eid)

for i, inv in enumerate(d["invariants"]):
    if (inv.get("plain") or "").startswith("A cell's height and direction may differ between moments"):
        set_field(inv, "plain", "History since W-090: \"A cell's height and direction may differ between moments; a "
                  "turned cell is the same cell.\" Now: a cell is the same point at every moment (W-090). Departure is "
                  "measured from the surface at the cell's height; the measuring frame is A.", f"invariant {inv.get('id', i)}")

s = d["cell_rulings_2026_10_22"]
set_field(s, "scope", s["scope"] + " TC-045 (2026-11-14): W-090 withdrew W-024 to W-026, so the parts of these rulings "
          "that let a cell's height or direction differ between moments are history; W-093 makes expression what sits "
          "at a cell, and W-105 says there is no content. D12 (activation as directedness toward A, or as intensity) is "
          "answered by W-082, as the project's working agreement records it (CLAUDE.md, \"What activation means\"); D2 "
          "(containment, \"Idk yet\"), D8, D13 and D14 stay open as the approved text section 12 has them.",
          "cell_rulings_2026_10_22")

open(PATH, "w", encoding="utf-8").write(dump(d))
for label, key, old, new in changes:
    print(f"{label}.{key}\n  OLD: {old}\n  NEW: {new}")
