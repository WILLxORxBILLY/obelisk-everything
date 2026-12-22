# Results: the companion documents restate the approved text (tracker #223)

Agent-written by alpha-trion for the head session `b7231f99`, 2026-11-14. Tracker #223 (with tracker #220's guard merged). Branch `worktree-agent-afa59b971781b3748`, base `main` `5cbe6e17`, guard merged at `3f7543a0`. Change record: [TC-045](../../../theory/changes/TC-045-carriers-restate-the-approved-text.md). Brief: [brief.md](brief.md).

## Result

The nine companion files (THEORY.md; SIGNATURE, SYNTAX, RULES, ONTOLOGY.md and ONTOLOGY.json, GAPS, LEAN; current.md, decisions.md) now restate the approved text as it stands after TC-044 (W-105): each cell the same point at every moment; expression what sits at a cell; no content; an agent drives what is expressed across cells; the interior field, the expressionspace and the boundary in Will's words with no law chosen; no outer wall and no cylinder; the angle test out except W-103's one self-duality condition; the cast, arrivals that add, the trunk choices, the top point as now approved, the energy sentence as his meaning with the balance to be derived; the six proved results scoped as approved; L3 in the approved form, with L1, a measured zero and no reading kept apart. October's sentences are kept where they stood, marked as history with the ruling that ended them. GAPS and THEORY list what the approved text leaves open (what L3 reads, his question on A, what the inside holds, the energy balance, the top point, the 45° meaning, containment and the other §12 items, the drawing rule), with no pick. GAPS's "All others OPEN" is replaced, and current.md and decisions.md point at the live approvals. *Corrected after review-223:* the first pass also replaced the three PROPOSED headers of SIGNATURE, SYNTAX and ONTOLOGY with an S52 approval; S52 covers RULES.md and LEAN.md §3 only, so they are PROPOSED again, with a sentence on S52's scope ([ROUND2.md](ROUND2.md)).

**The approved text is unchanged.** `git diff 5cbe6e17 HEAD -- theory/CURRENT-POSITION.md theory/APPROVALS.jsonl theory/claims-bindings.json theory/proofs/lean` is empty, at the final commit named below and at `32e8e379` (`main` `719ba0a4` touches none of these either).

## After review-223

The review is [review.md](review.md) (starscream, verdict hold at `32e8e379`). Every finding except 5 (the guard's code, ratchet's) is applied; [ROUND2.md](ROUND2.md) lists each one and what was done. The exact replaced passages, unabridged, are in [`theory/history/CARRIERS-superseded-20261114.md`](../../../theory/history/CARRIERS-superseded-20261114.md). Commits: `f3ee6692` (the fixes and the review copy), `99f73f64` (merge of `main` `719ba0a4`), then the commit that records this section. Checks after the merge: guard exit 0 (27 formulas, 0 differing), `claims_register.py check` exit 0, `make pins` twice (tree clean after the second), `make check` exit 0, `check_all.py` overall exit 0 at `97ea1479` (every lane PASS, `register/statements` KNOWN with the 19 known refused entries; a run before `97ea1479` failed only `docs/index`, the run index being stale after an edit of this file, and `make pins` fixed it).

Per document, every statement changed or marked, with old words, new words and the ruling it follows: [THEORY.md](THEORY.md), [SIGNATURE.md](SIGNATURE.md), [SYNTAX.md](SYNTAX.md), [RULES.md](RULES.md), [ONTOLOGY.md](ONTOLOGY.md) (with [ONTOLOGY-json-changes.txt](ONTOLOGY-json-changes.txt)), [GAPS.md](GAPS.md), [LEAN.md](LEAN.md), [CURRENT-AND-DECISIONS.md](CURRENT-AND-DECISIONS.md). The exact replacements are in `tools/` (`apply.py` refuses any old text that does not occur exactly once).

| Document | Restated | Marked history | Added (notes, sections) | Left |
|---|---|---|---|---|
| THEORY.md | 16 | 9 | 5 (one subsection in §4, two in §11, notes in §8, §9) | §2, the State Law, the bound blocks, archived bodies |
| SIGNATURE.md | 12 | 7 | 2 (§6 note, new §7) | 40 or so rows unchanged |
| SYNTAX.md | 3 | 2 | 2 (note, new §5) | typing rules, formulas, abbreviations |
| RULES.md | 4 | 6 | (counted in restated) | every register-bound statement cell |
| ONTOLOGY.md | 9 | 5 | 1 (three nodes, four edges) | reference, observation, verdict layers |
| ONTOLOGY.json | 11 fields | 6 fields | 0 | structure, other fields |
| GAPS.md | 5 | 6 | 1 section (O1 to O8) | every quotation of Will; most sections |
| LEAN.md | 2 | 6 | (reading note counted) | build receipts, dated module notes, theorem table |
| current.md | 2 | 3 | 0 | the rest |
| decisions.md | 2 | 2 | 1 note | the rest |

## The six formula lines (tracker #220's guard)

| Line at `5cbe6e17` | Was | Now |
|---|---|---|
| THEORY.md:189 | `L3(W)=n(\Delta g(W))` | `L3(W)=n(\text{gap at }t'-\text{gap at }t)` (the raw change now said in words) |
| ONTOLOGY.md:79 | `L3((L3 ∈ −1,1))` (read as "L3 ∈ −1") | `L3(("L3, with values from −1 to 1"))`; the walk-through states "L3(W) = n(gap at t′ − gap at t), with L3 ∈ [−1, 1]" |
| GAPS.md:95 (G12) | "rawChange(W) = residual volume at t′ − residual volume at t, and L3(W) = n(rawChange(W))" | "the raw change is the residual volume at t′ minus the residual volume at t, and L3(W) = n(gap at t′ − gap at t). This is the approved text's form (S45)." |
| GAPS.md:111 (G11) | "The candidate normalization is L3(W) = (gap at t′ − gap at t) / (cylinder volume − cone volume)." | "The candidate normalization divided the change in gap, the gap at t′ minus the gap at t, by the cylinder's volume minus the cone's volume. *History: there is no cylinder (W-092).*" |
| GAPS.md:127 (G16) | "L3(W) = n(gap in the record at t′ − gap in the record at t)." | "L3(W) = n(gap at t′ − gap at t), each gap read from the record at that end." |
| GAPS.md:158 (G13) | "L3(W) = n(gap shown in the record at t′ − gap shown in the record at t)." | "L3(W) = n(gap at t′ − gap at t), each gap as the record at that end shows it." |

Guard after: "carriers: 8; formulas compared: 27; differing: 0", exit 0.

## Register

`make pins`, run twice at the end: 382 rows {approved 206, retired 57, unapproved 119}, the same as `main`. Against `main`'s register, row by row (`tools/regdiff.py`): only carrier line positions moved, plus CL-137 (RULES T10), whose `plain` field is the new plain-words cell. No row retired, none minted, no succession, no `refused_rewordings` declaration, no approval row. Refused entries 19, all known at the base. The bound texts of THEORY.md and every RULES statement cell are unchanged word for word, which is why none was needed.

## Stopped on, left as they were

- **RULES.md statement cells that still name October's objects**: A13's "i.e. tilt from A in [45°, 90°)", T10's statement ("the cylinder room is `2π/3`; the candidate `n x = x / (2π/3)` satisfies A11 on gaps within the cylinder"), E4's content-identity bullet (CL-178), the archived §E rows. Rewording one would retire its S52 or INTERIOR register row and mint a successor approved under S52, an approval of words Will did not see: the register has no way to carry it under W-105 for RULES rows (successions require the successor's approval to equal the row's section approval). Each is marked as history in its plain-words cell or the section note instead. To change their words needs a change record his approval covers by name, or a decision of the head on the register's rule.
- **THEORY.md's bound blocks** (the §10 list, CL-188, W-010; the §8 construction sentence, CL-186, W-002): kept word for word, read by the notes beside them; same reason.
- **No Lean gap is closed**: LEAN.md lists four (moment-indexed `Cells`; no Lean for the two fields; W-103's results in candidate modules; L3's reading open). Closing them is Lean work, not this brief.
- **D12 in ONTOLOGY.json** is noted as answered by W-082 *as CLAUDE.md records it*; no approval row says so in those words. Flagged for the head.

## Checks (2026-11-14, this working copy, files staged)

Ignored material cloned with `cp -cR` from the main checkout: `.github/scripts/node_modules`, `package/.venv`, `.arkenos`, `tools/context/.venv`, `package/viewer/node_modules`. Nothing downloaded or installed. No Lean built (no Lean source changed).

| Command | Exit |
|---|---|
| `python3 .github/scripts/check_state_law.py` | 0 |
| `python3 .github/scripts/claims_register.py check` | 0 |
| `node .github/scripts/check_research.mjs` | 0 (PASS) |
| `python3 .github/scripts/check_docs.py` | 0 |
| `python3 .github/scripts/check_proofs.py` | 0 |
| `make pins` (twice) | 0, 0 (second run changes nothing) |
| `make check` | 0 |
| `python3 .github/scripts/check_all.py` | 0 (overall exit=0 at `e8a9d4bd`; every lane PASS, `register/statements` KNOWN with the 19 known refused entries and no other difference; first run, before the fix below, exit 1 on the docs lanes) |

First `check_all.py` run: every lane passed except `docs` (links, render-guards, render), all on one cause: the table `CURRENT-AND-DECISIONS.md` quoted the old Markdown links to `../sources/primary/...`, which resolve wrongly from the run folder. The quotations were replaced by plain words and the run repeated.

## What this does not establish

It does not say the approved text is right, complete or consistent; it does not settle anything the approved text leaves open; it adopts no claim and gives nothing a meaning. It does not review the wording against Will's intent (he asked for none, W-105); no independent review (starscream) has been run on it yet.

## How to check

`git diff 5cbe6e17..HEAD -- theory/` (the approved text, APPROVALS, bindings and Lean show no change); read the per-document tables against the diff; rerun the commands above after `git add` and `make pins`.
