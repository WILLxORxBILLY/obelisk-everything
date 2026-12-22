"""tracker #233, round 2 (after review-233, starscream, at 2bdfaa5c): replacements applied to the pages as round 1 of
apply.py leaves them, just before each page is written. Agent-written (alpha-trion subagent of the head session
b7231f99). Each old text must be found exactly once. Removed text goes to the history file through keep().
GAPS.md and STATUS.md are hand-written and are not touched here.
"""
import json
import re

F = "theory/formalization/"
W091 = "\"the angle test from A has no meaning. it does not belong in the theory.\""
W103 = ("For one point W-103 sets W-091 aside: among the proved results, the cone, continued without end below A, is its "
        "own dual under the pairing measured from A exactly at 45°; \"no meaning is given here to the pairing\".")

# (old, new, how, history heading or None, why)
MD = {
    F + "SYNTAX.md": [
        ("expression and content are no longer units (W-018, W-093), and an expression is what sits at a cell;",
         "expression and content are no longer units (W-018), and an expression is what sits at a cell (W-093);",
         "restated", None, "finding 10: W-018 for 'no longer units', W-093 for 'what sits at a cell'"),
        ("stay as mathematics. No rule of them is restored.",
         "stay as mathematics. No rule of them is restored. " + W103,
         "restated", None, "finding 12: W-103's one-point exception, as GAPS, STATUS and SIGNATURE state it"),
    ],
    F + "SIGNATURE.md": [
        ("| Σ-S9 | `Expression` | What sits at a cell; expression and content are no longer units (W-018, W-093). ",
         "| Σ-S9 | `Expression` | What sits at a cell (W-093); expression and content are no longer units (W-018). ",
         "restated", None, "finding 10"),
        ("| Σ-F27 | `subAgent : Agent → Agent → Prop` | One agent lies within another:",
         "| Σ-F27 | `subAgent : Agent → Agent → Prop` (Lean: the field `nestedIn` of `Agents`, Obelisk/Core.lean) | One "
         "agent lies within another:", "restated", None, "finding 9: the Lean name"),
        ("It is primitive; no detector is supplied. | S48; W-054; W-105 (TC-044) |",
         "It is primitive; no detector is supplied. The docstring of the Lean `GoalDirected` (Obelisk/Core.lean) still "
         "words the reading put to Will on 2026-10-29, which TC-044 reworded under W-105; the Lean is older than the "
         "approved wording and is not edited here. | S48; W-054; W-105 (TC-044) |",
         "restated", None, "finding 9: the Lean docstring is older than TC-044"),
        ("| Σ-F8 | `exprMoment : Expression → Moment` | The moment at which an expression is present. |",
         "| Σ-F8 | `exprMoment : Expression → Moment` (Lean: `Configurations.moment`) | The moment at which an "
         "expression is present. |", "restated", None, "finding 9: the Lean name"),
    ],
    F + "TRACE.md": [
        ("`Geometry.cone`; nothing is defined on the inside | Lean ✓. The approved text says what the inside is, in "
         "Will's words, the interior field of notional factspace with its own dynamics, and chooses no law of it "
         "(W-105); nothing of it is encoded. The constructions of `Interior.lean` are mathematics, not theory |",
         "`Geometry.cone`; nothing of the theory is encoded on the inside | Lean ✓. The constructions of "
         "`Interior.lean` are mathematics kept from the archived interior construction, which W-091 ended. What the "
         "inside holds is open: the approved text says what it is, in Will's words, the interior field of notional "
         "factspace with its own dynamics, and chooses no law of it (W-105) |",
         "restated", None, "finding 11"),
    ],
    F + "ONTOLOGY.md": [
        ("  ST -- \"config projection: cells at its moment\" --> CL",
         "  ST -- \"config projection: the expressions present, each at a cell\" --> CL",
         "restated", None, "finding 7: the configuration is the expressions present (S47)"),
        ("  RD -- \"verdictFor (exactly one per window: G01, G02)\" --> W",
         "  RD -- \"verdictFor (exactly one per well-formed window: G01, G02)\" --> W",
         "restated", None, "finding 3: the well-formed-window qualifier"),
        ("The `contains` edge denotes the configuration projection, not all parts of state.",
         "The diagram's edge \"config projection\" (`contains` in ONTOLOGY.json) denotes the configuration projection, "
         "not all parts of state.", "removed", "Walk-through: the cell layer's sentence on the `contains` edge as it stood",
         "finding 7: name the edge the diagram draws"),
        ("Geometric aggregate, residual and interior constructions use configuration only;",
         "Geometric aggregate and residual constructions use configuration only;", "removed",
         "Walk-through: the cell layer's sentence on the constructions as it stood",
         "finding 7: the interior construction was ended by W-091"),
        ("**Verdict layer.** Every window gets one verdict:",
         "**Verdict layer.** Every well-formed window gets one verdict; a window whose data contradict each other (an "
         "incompatible pairing) \"gets no verdict and is flagged\" (G02). The verdict is",
         "removed", "Walk-through: the verdict layer's first words as they stood", "finding 3"),
        ("\"Exactly one verdict per window\" is the target theorem T1;",
         "\"Exactly one verdict per well-formed window\" is the target theorem T1;", "removed",
         "Walk-through: the verdict layer's sentence on T1 as it stood", "finding 3"),
    ],
    F + "REVIEW.md": [
        ("| **APPROVED**, with expressions allowed exactly on the surface except at the apex, which is reserved for A |",
         "| **APPROVED** on 2026-10-11, with expressions allowed exactly on the surface except at the apex, which is "
         "reserved for A. Since 2026-10-22 (TC-020): A10 is **WITHDRAWN** and D10 has no referent (RULES.md); A13 is "
         "narrowed for cells to height < 1 (W-020); those approvals stand as history and are not re-approved |",
         "restated", None, "finding 1: the table agrees with RULES.md's marks"),
        ("| \"approve\" | **APPROVED**, including the finite-volume condition |",
         "| \"approve\" | **APPROVED** on 2026-10-11, including the finite-volume condition. Since 2026-10-22 (TC-020): "
         "A6's containment of every expression is not settled (W-029: \"Idk yet\") and D9 has no referent (RULES.md); "
         "those approvals stand as history and are not re-approved |",
         "restated", None, "finding 1"),
        ("Items 1, 2 and 5 are untouched by later rulings. In items 3 and 4, as the approved text now has them:",
         "The cell rulings of 2026-10-22 (TC-020) touched items 3 and 4 and left items 1, 2 and 5 untouched; no later "
         "ruling is checked here for those three. In items 3 and 4, these parts no longer stand as approved: A10 is "
         "withdrawn (RULES.md marks it **WITHDRAWN 2026-10-22**); D9 and D10 have no referent (RULES.md); A6's "
         "containment of every cell is not settled (W-029); A13 is narrowed for cells to height < 1 (W-020). The "
         "2026-10-11 approvals of those parts stand as history and are not re-approved; the affected encodings are "
         "marked in RULES.md. As the approved text now has them:",
         "removed", "Items 3 and 4 now: its first sentence as round 1 wrote it", "finding 1"),
    ],
}

HIST_NODES = {"Content", "DualInterior", "InteriorResidual", "IRV", "Iota", "Pairing", "DrawingRuleCandidate"}
HIST_EDGES = {"fills", "expresses", "clusterOf", "recognizedBy", "dualInteriorOf", "insideOf", "accountedBy", "opposes",
              "originOf", "interiorResidualOf", "volumeOfInterior", "shareOf", "conditionFor"}
HIST_INV = {"I19", "I25", "I27", "I28", "I29", "I30", "I31", "I32", "I34"}
PROSE = ("plain", "status_note", "referent_note", "name_status", "definition")

# current entries: (section, id, key, new value or None to remove the field, why)
JSON_RESTATE = [
    ("node_types", "ReferenceCone", "status_note", "There is no outer wall and no cylinder: Will, \"No cylinder. No need "
     "for it\" (W-092).", "inline history clause out"),
    ("node_types", "Exterior", "plain", "The space outside the cone: the expressionspace, with its own dynamics (W-105: "
     "\"the exterior is the expressionspace with its own dynamics.\"). No law of it is chosen.", "inline history clause out"),
    ("node_types", "Expression", "plain", "What sits at a cell (W-093); not a unit.", "inline history clause out"),
    ("node_types", "Expression", "status_note", "\"The cell is the one unit; expression and content are no longer "
     "units.\" (W-018) Lean identifiers are not renamed.", "restated (approved section 2)"),
    ("node_types", "Cell", "plain", "The unit of space: one fixed spot, the same as a pixel or voxel (W-093), at a point "
     "on or beyond the lateral surface, below A's level, the same point at every moment at which it is present (W-018, "
     "W-090; Will, W-101: \"i want to err on the side of caution calling cells \"fixed\". in the physics sense yes we "
     "are doing coordinate transformation which i want to make clear.\"). Expression is what sits at a cell (W-093).",
     "inline history clause out"),
    ("node_types", "AggregateExpression", "plain", "The aggregate expression of a state. The state space \"surrounds the "
     "cone and the configuration's expressions, stays between base and apex levels, and has finite volume\"; "
     "\"Containment of every cell is not settled\" (W-029); \"Its drawing rule stays open\".",
     "restated (approved section 2): containment not settled"),
    ("node_types", "L2", "plain", "The system-level scalar; activation is what L2 is measuring (W-019), and L2 is a "
     "degree (W-027); activation is its magnitude. Given from outside (W-055).", "inline history clause out"),
    ("node_types", "L2", "status_note", "TC-020 (W-019, W-027): \"activation is what L2 is measuring.\"; \"L2 is a "
     "degree\". W-055: \"Keep it given from outside\"; received per window, never computed by the theory. W-082, W-083: "
     "what activation is, in his words, is in the approved text section 3.", "inline history clause out"),
    ("node_types", "Agent", "referent_note", None, "a history field of a current entry, moved out"),
    ("edge_types", "locatedIn", "status_note", "Expression is what sits at a cell (W-093); for the cell's point see "
     "placedAt.", "restated as current"),
    ("edge_types", "placedAt", "plain", "Each cell sits at one fixed point on or outside the cone's surface, below A's "
     "level, the same point at every moment at which it is present (W-090, W-093).", "inline history clause out"),
    ("edge_types", "presentAt", "plain", "The moments at which a cell is present. Each application declares cell "
     "identity across records (approved section 2).", "inline history clause out"),
    ("invariants", "I20", "plain", "The state space surrounds the cone and the configuration's expressions, stays "
     "between base and apex levels, and has finite volume; the gap is the state space minus the cone (approved "
     "section 2).", "restated (approved section 2)"),
]
TOP_RESTATE = [
    ("status_rule", "Only Will's words change a status. Every node, edge and invariant here is PROPOSED. S52 approved "
     "the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where an entry here restates a RULES.md item, that "
     "item's status is RULES.md's. 'basis' says where its content comes from: R = ruling or approved text; O = older "
     "record edition, agrees but unruled; ADDED = no ruling supplies it; G# = gap in GAPS.md. Since W-090, W-093 and "
     "W-105 a cell is one fixed spot, the same point at every moment at which it is present; expression is what sits "
     "at a cell; there is no content. Every node, edge and invariant is either current or marked \"History: \" in all "
     "its prose fields (TC-047).", "inline history sentence out; the marking rule stated"),
]


def _js(s):
    return json.dumps(s, ensure_ascii=False)


def scoped(page, t, i, old, new, log_rep, how, why):
    """Replace old by new inside the entry whose id is i (between its "id" line and the next "id" line)."""
    marks = [m.start() for m in re.finditer(r'"id": ' + re.escape(_js(i)) + r',', t)]
    if len(marks) != 1:
        raise SystemExit(f"{page}: id {i} found {len(marks)} times")
    a = marks[0]
    nxt = t.find('"id": ', a + 1)
    b = nxt if nxt != -1 else len(t)
    seg = t[a:b]
    seg2 = log_rep(page + f" [{i}]", seg, old, new, how, why=why)
    return t[:a] + seg2 + t[b:]


def apply_json(page, t, rep, keep):
    d = json.loads(t)

    def ent(sec, i):
        return next(e for e in d[sec] if e["id"] == i)

    for sec, i, k, new, why in JSON_RESTATE:
        old = ent(sec, i)[k]
        keep(page, f"{sec} {i}: `{k}` as it stood (round 2)", _js(old))
        if new is None:
            m = re.search(r",\n\s*\"" + re.escape(k) + r"\": " + re.escape(_js(old)), t)
            if not m:
                raise SystemExit(f"{page}: cannot find field {k} of {i}")
            t = scoped(page, t, i, m.group(0), "", rep, "logged", f"{sec}.{i}.{k}: {why}")
        else:
            t = scoped(page, t, i, f"\"{k}\": " + _js(old), f"\"{k}\": " + _js(new), rep, "logged",
                       f"{sec}.{i}.{k}: {why}")
    for k, new, why in TOP_RESTATE:
        old = d[k]
        keep(page, f"top level: `{k}` as it stood (round 2)", _js(old))
        t = rep(page, t, f"\"{k}\": " + _js(old), f"\"{k}\": " + _js(new), "logged", why=f"{k}: {why}")
    for sec, ids in (("node_types", HIST_NODES), ("edge_types", HIST_EDGES), ("invariants", HIST_INV)):
        for i in sorted(ids):
            e = ent(sec, i)
            for k in PROSE:
                v = e.get(k)
                if isinstance(v, str) and v and not v.startswith("History"):
                    t = scoped(page, t, i, f"\"{k}\": " + _js(v), f"\"{k}\": " + _js("History: " + v), rep,
                               "marked", f"{sec}.{i}.{k}: history entry (finding 6), marked in every prose field")
    json.loads(t)
    return t


def census(t):
    """Each node, edge and invariant: 'history' if every non-empty prose field begins 'History', 'current' if none
    does and no field carries an inline 'History:' clause, else 'mixed'."""
    d = json.loads(t)
    out = {}
    for sec in ("node_types", "edge_types", "invariants"):
        for e in d[sec]:
            vals = [e[k] for k in PROSE if isinstance(e.get(k), str) and e.get(k)]
            vals += [v for k, v in e.items() if k.startswith("note_") and isinstance(v, str)]
            if vals and all(v.startswith("History") for v in vals if not v.startswith("Note 2026-11-13")):
                kind = "history"
            elif any(v.startswith("History") or "History:" in v for v in vals):
                kind = "mixed"
            else:
                kind = "current"
            out.setdefault(sec, {}).setdefault(kind, []).append(e["id"])
    return out


def apply(path, text, rep, keep):
    for old, new, how, heading, why in MD.get(path, []):
        text = rep(path, text, old, new, how, heading, why=why)
    if path.endswith("ONTOLOGY.json"):
        text = apply_json(path, text, rep, keep)
    return text
