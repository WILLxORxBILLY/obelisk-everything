# tracker #158. Checks, character for character, every quotation of Will (and of the approved
# text) used in SURFACE-RULE-RECORD.md and RESULTS.md (CHANGE-DRAFT.md is superseded) against its stated source. Read-only.
# Run: /Users/will/Developer/obelisk/package/.venv/bin/python -I tests/quote_check.py
import json, sys
ROOT = "/Users/will/Developer/obelisk/"
ledger = {}
for l in open(ROOT + "research/history/decisions.jsonl", encoding="utf-8"):
    d = json.loads(l)
    ledger[d["id"]] = [e.get("quote") or "" for e in d.get("evidence", [])] + list(d.get("quotes", []))
appr = {}
for l in open(ROOT + "theory/APPROVALS.jsonl", encoding="utf-8"):
    d = json.loads(l)
    if d.get("key"):
        appr[d["key"]] = d.get("verbatim") or ""
cp = open(ROOT + "theory/CURRENT-POSITION.md", encoding="utf-8").read().splitlines()
brief = open(ROOT + "records/runs/20261111-surface-rule-change/input/handover/swarm/BRIEF.md", encoding="utf-8").read()
checks = [
 ("ledger", "dec-20261111-d4e1903d-l1133", 'i think, just broadly speaking, the "rule" would be something like a tie in to the conservation of energy: whatever energy the cone doesn\'t reflect, it absorbs. and absorbed energy is work that then changes the interior structure'),
 ("ledger", "dec-20261111-d4e1903d-l1029", "so we're treating the interior and exterior of the A cone as two fields meeting at the surface yes?"),
 ("ledger", "dec-20261111-d4e1903d-l1160", "and then make them part of the actual obelisk theory. i mean conceptually, mathematically, in terms of testable hypotheses"),
 ("ledger", "dec-20261111-tight-ship-watch-and-order", "a high bar for what gets adopted and importantly HOW it gets adopted and HOW it becomes authoritative. this is a phd level theory program."),
 ("ledger", "dec-20261111-bookkeeping-session-drafts-first-theory-change-click", "Bookkeeping session"),
 ("ledger", "dec-20261110-field-determined-by-innards", "the shape of the cone is fixed as we know"),
 ("ledger", "dec-20261110-field-determined-by-innards", "the field it generates (as in physics) is very much determined by its innards"),
 ("ledger", "dec-20261110-door-open-interior-exterior-feedback", "we should leave the door open to there being at least some sort of feedback mechanism between interior and exterior dynamics."),
 ("ledger", "dec-20261108-09-gemini-thread-his-statements", "i shouldn't say that it doesn't ever physically impace the outer cone space. i think that it can massively influence the dynamics in a first order way. i just meant that the edges never really meet if that makes sense"),
 ("ledger", "dec-20261110-l3-is-a-reading-hold", "i don't want to go further than that right now."),
 ("ledger", "dec-20261111-law-of-dynamics-is-not-a-pick", "your casual in passing attempt to try to just rule on a law of motion or energy dynamics?"),
 ("ledger", "dec-20261111-d4e1903d-l1160", "this is a serious advancement of obelisk theory if proven and validated."),
 ("ledger", "dec-20261110-inclusion-bar-hypothesis-testable", "the bar for inclusion is just whether there's a hypothesis and whether that's testable"),
 ("ledger", "dec-20261108-09-gemini-thread-his-statements", "those cells don't move but they update with new content"),
 ("cp", 269, "Open work includes empirical mappings, measurement and calibration, reconstruction of the aggregate expression, governing dynamics and work/energy laws, and the correspondence between particular mathematical constructions and the general model."),
 ("cp", 187, "The product does not specify the law that drives the change."),
 ("cp", 126, "The governing dynamics are a separate object: the law that drives that change."),
 ("cp", 73, "The early account treats the reference surface as theoretical and approachable, rather than a completion that must actually occur."),
 ("approvals", "W-082", "in other words it is about a cell or agent's friction against or contribution towards the salience of the A. low activation = something like apathy towards the A or not ever considering it in within-system engagement"),
 ("ledger", "dec-20261108-09-gemini-thread-his-statements", "whereas the inside is the space of order?"),
 ("ledger", "dec-20261108-09-gemini-thread-his-statements", "definitely cell memory."),
 ("approvals", "W-094", "you did nothing to convince me that they should be treated any differently than currently are, so do nothing with them"),
 ("approvals", "W-055", "Keep it given from outside"),
 ("cp", 15, "The axiom is deterministic and invariant with respect to the space it defines. If the axiom under operative observation changes, so too does the interior space, definitionally. Holding an axiom as operatively constant (L1 = 1) while varying the edges of the local domain space would either invalidate that application of the model or reveal that the operatively constant and observed axiom was not actually operative."),
 ("cp", 193, "L2, available capacity, supplied work, required work, and change in residual volume are distinct quantities. The same change in residual volume can require different work. A reduction in the work required does not, by itself, reduce the residual volume."),
 ("cp", 195, "Density describes the energy required to reduce a unit of residual space. This does not by itself select an energy unit, an aggregation rule, or a law that drives the change."),
 ("cp", 197, "A proposed cause does not redefine the geometry."),
 ("cp", 259, "Work changes a shared object or environment, and that change affects subsequent work. Its formal integration and proof remain open."),
 ("cp", 65, "The cone and its interior are theoretical reference geometry."),
 ("cp", 102, "A remains the apex and is not computed from the expressions"),
 ("cp", 199, "The earlier blister, boyle, bruise, and bomb discussion proposes forms associated with exhaustion near a boundary, inactivity and atrophy, shock, and cataclysm. These remain historical hypotheses. They are not formal primitives or an exhaustive classification of residual forms."),
 ("cp", 201, "[S30]"),
 ("cp", 203, "## 6. Formal claims and their limits"),
]
bad = 0
for kind, key, q in checks:
    if kind == "ledger":
        ok = any(q in x for x in ledger.get(key, []))
    elif kind == "approvals":
        ok = q in appr.get(key, "")
    else:
        ok = q in cp[key - 1]
    print(("OK  " if ok else "FAIL"), kind, key, q[:60])
    bad += (not ok)
w16 = "yeah so i think what is really needed is a rule about the surface, where the two fields meet, how they are tied together and things like this."
in_ledger = any(w16 in x for v in ledger.values() for x in v) or any(w16 in v for v in appr.values())
import re
flat = re.sub(r"\s+", " ", brief)
print("W16 in ledger or approvals:", in_ledger, "| in hand-over BRIEF.md (line breaks collapsed):", w16 in flat)
for name, t in [("W17 ending", "i really do not know how and do not want to make leaps that are quacky"),
                ("W6", "each pixel or node on the lattice grid is itself a cone casting energy onto the cone surface and getting some reflected projection back")]:
    inl = any(t in x for v in ledger.values() for x in v)
    print(name, "in ledger:", inl, "| in hand-over BRIEF.md (line breaks collapsed):", t in flat)
print("CP lines:", len(cp))
print("FAILURES:", bad)
sys.exit(1 if bad else 0)
