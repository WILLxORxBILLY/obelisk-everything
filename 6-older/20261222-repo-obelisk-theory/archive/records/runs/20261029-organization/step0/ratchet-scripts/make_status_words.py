# tracker #104 step 0: seed records/runs/STATUS-WORDS.tsv from inventory B (section 1.3 table and section 3.2).
# One-off seeding script; afterwards STATUS-WORDS.tsv is kept by hand.
import re
B = "records/runs/20261029-organization/inventory/B-records-runs.md"
lines = open(B).read().splitlines()
state = {}
for l in lines[55:173]:
    c = l.split("|")
    if len(c) > 9 and not c[1].strip().startswith("---"):
        state[c[1].strip().strip("`")] = c[8].strip()
CUR = {"20261029-head2-standdown": "latest state note", "20261029-real-text-close": "LESSON.md and QUEUE-CUT.md: the current decision list for queue items 6-41",
       "20261029-merge-3": "latest merge", "20261029-head-note": "latest note to Will", "20261029-rival-dynamics": "first synthetic loop; latest science result",
       "20261029-predictions": "candidate predictions; two questions parked with Will", "20261028-direction-check-run": "the one real-text result, closed by W-049",
       "20261027-corpus-count": "the supply fact", "20261029-organization": "in progress (tracker #104)"}
INFORCE = {"20261024-flow-protocol": "v4 governs the test of record; v5 NOT in force (queue item 7)",
           "20261024-ident-protocol": "v4 governs the test of record; v5 NOT in force; build_cache.py is the cache recipe",
           "20261025-flow-test-rerun": "motion-test result of record", "20261025-ident-test-v4": "identifiability result of record",
           "20261022-what-occupies": "ruling record: Will's 10-22 answers (most-cited folder); DECISIONS.md stale",
           "20261026-pictures-for-will": "ruling record: QUESTIONS.md holds the wording of W-031 to W-039",
           "20261022-schreiber-reading": "ruling record: dialogue.md is the origin of the tent preference",
           "20261026-carrier-integration": "carrier change TC-021", "20261027-theory-place-fix": "carrier change TC-022",
           "20261027-expression-residue": "carrier change TC-023", "20261027-register-reconciliation": "carrier change TC-024",
           "20261027-drawings-in-play": "carrier change TC-025", "20261029-agent-tc": "carrier change TC-026",
           "20261029-l2-supplied-tc": "carrier change TC-027", "20261029-apply-tc026-027": "TC-026/027 applied; holds the current pins",
           "20261027-checker-scope": "live tooling: check_all.py loads resolve_external_modules.mjs from here",
           "20261028-step-classing": "live code: the verdict code the protocol pins", "20261023-flow-tent-default": "live code: _load.py pinned by protocols",
           "20261027-register-guard": "live tooling: the pins check_all enforces", "20261027-ident-test-v5": "work/sector_cache.json is a live input; v5 itself NOT in force"}
for f in ["20261022-lean-cell-rules", "20261024-lean-week-facts", "20261026-lean-registration", "20261027-lean-drawings", "20261027-lean-heredity",
          "20261027-lean-admissibility", "20261027-lean-attraction", "20261027-lean-wedges"]:
    INFORCE[f] = "Lean of record (cited by the claim map)"
HELD = {"20261022-ratification-reader": "held reader protocol; D1-D7 still Will's; real text on Hold (W-058)"}
SUPER = {"20261024-flow-test": "20261025-flow-test-rerun", "20261025-ident-test": "20261025-ident-test-v4",
         "20261027-contract-refresh-2": "20261027-contract-refresh-tc025", "20261027-contract-refresh-tc025": "20261029-apply-tc026-027",
         "20261027-register-check": "20261027-register-guard", "20261027-real-motion-scope": "20261027-real-motion-scope-v2",
         "20261026-lead-handover": "20261029-head2-standdown", "20261027-lead-handover-2": "20261029-head2-standdown"}
RET = {"20261027-rule-floor", "20261027-own-target-pilot", "20261027-settler-test", "20261028-look-counting-rule"}  # B 3.2: real-motion pilots #49, #55, #76, #86 retired with the line
out = ["# tracker #104 (step 0). Hand-kept status word per run folder: folder<TAB>status<TAB>note.",
       "# Words: current / in force / held / superseded by <folder> / history / retired. Seeded 2026-10-29 from",
       "# records/runs/20261029-organization/inventory/B-records-runs.md (section 1.3 'State' column and section 3.2). Not yet reviewed.",
       "folder\tstatus\tnote"]
for f in sorted(state):
    s = state[f]
    if f in CUR: w, n = "current", CUR[f]
    elif f in INFORCE: w, n = "in force", INFORCE[f]
    elif f in HELD: w, n = "held", HELD[f]
    elif f in SUPER: w, n = "superseded by " + SUPER[f], s
    elif re.search(r"retired", s) or f in RET: w, n = "retired", s + ("" if "retired" in s else "; retired with the real-text line (B section 3.2, QUEUE-CUT.md)")
    else: w, n = "history", s
    out.append("\t".join([f, w, n.replace("\t", " ")]))
open("records/runs/STATUS-WORDS.tsv", "w").write("\n".join(out) + "\n")
print(len(out) - 4)
