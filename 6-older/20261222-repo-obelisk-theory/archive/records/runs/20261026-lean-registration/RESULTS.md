# Lean registration of WeekFacts, and #31 T3 in Lean: results

```text
run: 20261026-lean-registration      tracker: #33      owner: alpha-trion      reviewer: (lead to assign)
worktree: obelisk-head-handover-a8d468 (branch claude/obelisk-head-handover-a8d468), HEAD 1ea4291 at the
  final run; nothing committed by the owner (the head commits).
brief: from the Obelisk head session, 2026-10-26: housekeeping owed since finding 6 of
  records/runs/20261024-lean-week-facts/review.md (tracker #23); plus #31 T3's converse in Lean if it
  could be done in about an hour.
status: registration done; §7 added to WeekFacts.lean, sorry-free, kernel axioms only. Only the
  abstract form of the T3 converse is in Lean. It is not instantiated for the tent, the sector or
  the sweep. Review: starscream, pass with changes (6 findings), all applied (errata-applied.md);
  check_proofs.py passes.
```

## In pictures first

Take a cell floating outside the cone. Push it straight down toward the floor and leave every other cell where it is. Under the sweep drawing, the cell's new drawn region is part of its old one. Its sweep already covered the whole vertical segment below it, so the total drawn shape can only stay the same or shrink. Under the tent or the sector, the point straight below can lie outside the cell's own region. Packet #31 T3 showed in prose what that means: a neighbour can be placed just beyond the cell, on its line of sight from the apex, so that the cell adds nothing to the drawing. Lowering the cell then adds a new piece of shape near its landing point, and the gap rises. So "lowering never raises the gap, in any arrangement" says exactly what "the segment below each cell already lies in its region or in the cone" says. One statement is about volumes and the other is about shapes.

Before this run, Lean held only the shapes-to-volumes direction (`straightDown_of_vertical`, `sweep_straightDown`). It now also holds the volumes-to-shapes direction, as a general theorem about union rules. The key step that T3 derives (from its facts 1–3, for each drawing) is a neighbour that covers the cell and leaves a piece of positive volume of the target's region uncovered. In Lean that step is an explicit hypothesis, `NeighbourSeparates`, and Lean checks only the final volume comparison that follows from it. Lean does not show that the tent or the sector satisfies that hypothesis. For the sweep on straight-down targets it holds vacuously. The surviving shapes do not change: no drawing gains or loses a point. What changes is the logical status of the equivalence that links the volume test to the shape test.

## Kept apart

- **Will's rulings.** None in this run, and none encoded. The newest relevant ruling is W-031 (2026-10-26): the drawing rule stays unselected, the tent is the working default, and a test on real motion is to decide. The WeekFacts header says "tent is a testing default only". That fits W-031, and nothing in the module encodes anything older than it.
- **Research consequences.** #31 T3 (prose; `records/runs/20261026-lean-proofs/PACKET.md` §2 T3, starscream pass with changes, errata applied) proves that the volume form equals the set form for the tent, the sector and the sweep. It is a research consequence and has not been adopted. In Lean it now appears as an abstract theorem under one explicit hypothesis (below).
- **Carrier integration.** `claim-map.json` and `CLAIM-MAP.md` now register `Obelisk/WeekFacts.lean` and `check/WeekFactsAxioms.lean` as claim `week-facts`. Integrating the module into the claim map adopts nothing.
- **Lean verification.** The full `reproduce.sh` run is green. The WeekFacts axiom report has 62 lines, each naming only `propext, Classical.choice, Quot.sound`. No `sorry`, `admit`, `sorryAx` or `axiom` declaration.

## 1. Registration (carrier integration)

Modelled on the CellRules entry.

- `theory/proofs/claim-map.json`:
  - `lean_files` gains `Obelisk/WeekFacts.lean` and `check/WeekFactsAxioms.lean`.
  - `inventory` gains `Obelisk/WeekFacts.lean: {def 12, lemma 10, theorem 40}`, which is 62, counted the same way the CellRules inventory was counted (that method reproduces CellRules' 25/32/97/1).
  - `added_files` gains entries for both files. The ruling field gives the origin: tracker #23, the 2026-10-24 lead brief, PLAN §3, packets #17/#18/#19 as narrowed by the 2026-10-23 review, the run record and review.md, and §7 under tracker #33 from #31 T3. It states that no Will ruling is encoded (W-031 noted).
  - `claims` gains `week-facts`, with status `proved`, a summary, 45 named declarations and 11 assumption lines. The assumption lines cover origin and imports (`Obelisk.CellRules` only), the ADDED encodings, the hypotheses of each item, what is not proved, and the kernel-axiom result with its count of 62.
  - The file is hand-formatted, so the entries were inserted as text. The result parses as JSON.
- `theory/proofs/CLAIM-MAP.md` gains a section `## week-facts`, placed after `cell-rules` and before `header-status`. It has the same parts as the CellRules entry.
- Status (corrected by review F1): `proved`. The repository checker `.github/scripts/check_proofs.py` allows only `proved`, `conditional`, `candidate_not_selected`, `hypothesis_not_asserted`, `absent` and `encoding_limit`, so the free-text status first briefed failed it. My earlier sentence that "every other claim uses `proved`" was wrong: the map already uses five of the six values (for example `cylinder-candidate` is `candidate_not_selected` and `exterior-links` is `conditional`). `proved` is right because every listed declaration is a sorry-free theorem or definition, as for CellRules, which is also candidate-rule material with no rule selected. `theory/PROOFS.md` line 9 keys on that value. `candidate_not_selected` would describe the drawings, not the proof status of the declarations. The candidate-rule wording ("none is selected and nothing is adopted") stays in the summary. The JSON summary and the first paragraph of the `## week-facts` section of `CLAIM-MAP.md` are now identical word for word, as the checker requires.
- `theory/proofs/reproduce.sh` already built `Obelisk.WeekFacts` and ran `check/WeekFactsAxioms.lean` (its last two steps, added under #23), so it is **unchanged**. `Obelisk.lean` is unchanged. Like CellRules, the module stays outside the preserved root.
- Not touched: `theory/claims-bindings.json` (outside the brief), and the CLAIM-MAP preamble sentence that names only three axiom reports (it predates every added module).

## 2. #31 T3 in Lean (WeekFacts.lean §7)

Added declarations (all in `Obelisk.Interior`):

| name | kind | content |
|---|---|---|
| `NeverRaises W Adm M` | def | volume form: for admissible `p`, target `q ∈ M p`, every **finite** configuration `Y` of admissible cells with `p ∉ Y`, `q ∉ Y`: `volume (unionRule W (insert q Y)) ≤ volume (unionRule W (insert p Y))` |
| `ContainsTargets W Adm M` | def | set form: `∀ p, Adm p → M p ⊆ cone ∪ W p` |
| `NeighbourSeparates W Adm M` | def | the separation step of T3's (⇒) argument, taken as a hypothesis (T3 derives it from its facts 1–3 for each drawing): for admissible `p`, `q ∈ M p`, `q ∉ cone ∪ W p`, some admissible `o ≠ p` has `W p ⊆ cone ∪ W o`, `MeasurableSet (cone ∪ W o)`, `volume (cone ∪ W o) ≠ ⊤`, `0 < volume (W q \ (cone ∪ W o))` |
| `containsTargets_of_neverRaises` | theorem | T3 ⇒, abstract: `NeighbourSeparates → NeverRaises → ContainsTargets` |
| `neverRaises_of_containsTargets` | theorem | T3 ⇐, abstract: heredity relative to the cone (`hW`, `hc`) and `ContainsTargets → NeverRaises` |
| `neverRaises_iff_containsTargets` | theorem | the equivalence under `hW`, `hc`, `NeighbourSeparates` |
| `downTargets` | def | the straight-down targets: `(p.1, h)` with `0 ≤ h ≤ p.2`, outside the cone |
| `straightDown_iff_vertical` | theorem | **the converse of #17 F4, abstract**: under `hW`, `hc` and `NeighbourSeparates W Adm downTargets`, `NeverRaises W Adm downTargets ↔ ∀ p, Adm p → ∀ h, 0 ≤ h → h ≤ p.2 → (p.1, h) ∈ cone ∪ W p` |
| `sweep_neverRaises_down` | theorem | the sweep satisfies the volume form for straight-down moves of slab cells |

The proof of ⇒ follows T3. It takes the configuration made of the cell and one neighbour. The drawn region with `p` is `cone ∪ W o`, and the drawn region with `q` adds a disjoint piece of positive volume. `measure_union'` and `ENNReal.lt_add_right` then give a strict rise, which contradicts the volume form. Docstring edits in the same file are wording only, and no statement changed: header item 2 no longer calls the converse "conjectured" (T3 proved it in prose), and header item 7 and the `straightDown_of_vertical` docstring point to §7. No existing theorem's statement or hypotheses changed.

Encoding choices (reviewed by starscream, `review.md`):
- Configurations are sets of places, with `p ∉ Y` and `q ∉ Y`, so cells sit at distinct places. This weakens `NeverRaises`, which makes the ⇒ theorem stronger, so it is the conservative direction. (Corrected by review F5.) Allowing `Y` to contain `p` would make only the covering neighbour, fact 1, unnecessary: `Y = {p}` gives `volume (W q \ (cone ∪ W p)) = 0` when the volumes are finite. Concluding `q ∈ cone ∪ W p` would still need facts 2 and 3, positive volume of `W q` next to `q` outside a closed set, so the argument would not become trivial. Whether two cells may share a place is a theory question that is not decided here. The encoding assumes the strict reading the packet uses.
- `NeverRaises` compares ENNReal volumes of `unionRule W`, while the repository's gap is `gapOf Dr X = (volume (drawn Dr X)).toReal − π/3` (Interior.lean). (Note added for review F6.) The two agree in order while the volumes are finite. For the tent and the sector, `drawn` equals `unionRule` (`drawn_shadow_eq_unionRule`, and `drawn_sector_eq` for cells in the slab). An instance for an unbounded region would also need finiteness, because `toReal ⊤ = 0` would make the gap reading wrong there. None of the three drawings is unbounded within the slab.
- `NeighbourSeparates` is the separation step of T3's (⇒) argument, not facts 1–3 themselves (reworded for review F2). It asserts an admissible neighbour that covers the cell and leaves a piece of positive volume of the target's region uncovered. T3 derives this, for each drawing, from facts 1–3 (the λ → 1 limit with a separating ball, and volume next to the cell). In Lean the step is a hypothesis, and Lean checks only the last paragraph of T3's proof: the comparison of {o, p} with {o, q} via `measure_union'`.
- Non-vacuity (review F3). `nonvacuity-check.lean` part B is the reviewer's toy instance: cells pa = (0,3) and pb = (0,4), one move pa → pc = (0,5), W pc the closed unit ball about pc and ∅ elsewhere. There `NeighbourSeparates` holds with its premise met (neighbour pb), `ContainsTargets` fails, and `containsTargets_of_neverRaises` yields `¬ NeverRaises`. So the general theorem has content. The toy is not a drawing and says nothing about the tent or the sector. Part A, the sweep instance, holds only vacuously and does not by itself show content.

### What of T3 is not in Lean, and the exact obstacle

- **The instances for the tent and the sector**, meaning a Lean statement that lowering a cell can raise their gap. This needs `NeighbourSeparates` for `shadowOf` and `Sec` at a straight-down target outside the cell's region. Fact 1 (the covering neighbour) is easy: `p` lies on the segment from A to `o_λ`, and for the sector `aDom_iff_mem_Sec` applies. Two parts are hard. The first is fact 2, a quantitative separation: for `o_λ` close to `p`, a ball around `q` must miss `cone ∪ shadowOf o_λ`, and for the tent that means a separating linear functional between `q` and `convexHull (cone ∪ {o_λ})`, uniform in λ. The second is fact 3, an explicit set of positive volume inside `shadowOf q` (or `Sec q`) near `q`, together with its measurability. The development has no Hausdorff-continuity lemmas for these hulls and no ready lower bound on the volume near a cell. Within the hour I judged this a multi-hour job and did not start it. A concrete alternative, one explicit configuration with exact volumes such as #31's `o = A + 1.02(p − A)` example, would need hull volume computations of the kind `hull_gap_cellQ_bracket` could not close in CellRules.
- **The sweep instance of the converse is trivially true**, and it is not stated as a separate theorem. The sweep's set form for straight-down targets holds outright (`mem_sweep_below`), so both sides of `straightDown_iff_vertical` hold for the sweep. A separate "converse for the sweep" theorem would be vacuous, and stating it would suggest content it does not have. Part A of `nonvacuity-check.lean` confirms that `NeighbourSeparates sweep (· ∈ slab) downTargets` holds, vacuously, so `straightDown_iff_vertical` does instantiate for the sweep and returns `mem_sweep_below`'s content. That fact is not stated in the module (review F4). The brief's "at least for the sweep" therefore carries no new mathematics. The content of the converse is in the abstract theorem and in the tent and sector instances, and those instances are the open part.
- #31's consequences (b) to (d) (the straight pull, #16's minimal rule V, other hereditary rules) and T1, T2 and T4 are not in Lean.

## 3. Build and axiom report (Lean verification)

Toolchain `leanprover/lean4:v4.34.0` (Lean 4.34.0, commit 293d5d0c), Lake 5.0.0-src+293d5d0, Mathlib rev `5ed2965256430c3649e86755f9576b54eca72435`. Run from the worktree root with `export PATH="$HOME/.elan/bin:$PATH"; sh theory/proofs/reproduce.sh`.

- `reproduce-attempt1-network-fail.log` (sha256 `c513b1bc…6b`): the first attempt in a fresh `.lake`. Mathlib cloned, then cloning `plausible` from GitHub timed out (`Recv failure: Operation timed out`), exit 1. The retry succeeded, so the failure was transient.
- `reproduce-baseline.log` (sha256 `d570f9f9…831e`): the full run **before** the §7 edit, with WeekFacts as committed under #23. `lake exe cache get` reported "No files to download" (the Mathlib oleans were already in `~/.cache/mathlib`). The default target built "(8932 jobs)", then each added module in turn, the last "✔ [8936/8936] Built Obelisk.WeekFacts (10s) / Build completed successfully (8936 jobs)". exit 0, 5 min 04 s wall.
- `reproduce-final.log` (sha256 `f0dce999ba5968bb5bd08394229537b08ca1522046d206a38eb1f02311a934b0`): the full run **after** the §7 edit and the axiom-check update, at HEAD 1ea4291 plus the uncommitted changes listed below. The commits between a3c8a32 and 1ea4291 touch nothing under `theory/proofs`. Results: 14 `lake build` steps, all "Build completed successfully" (job counts 8928 to 8936); WeekFacts rebuilt within the step, "(8936 jobs)"; exit 0, 2 min 10 s wall. Every axiom report in the log was checked: across 486 report lines the only axioms named anywhere are `propext`, `Classical.choice` and `Quot.sound`, and two older declarations depend on none.
- Warnings: 549 warning lines in the final log, all from pre-existing files (Interior.lean 406, CircleSegment.lean 60, Cells.lean 27, plus 56 hint lines for unused bindings). None comes from WeekFacts.lean.
- `week-facts-axioms-report.txt` (sha256 `217f4083ba2d02c2b065b42ce97c2172992693f734327d53b1b94ff452d25450`): the WeekFacts report extracted from the final log. It has 62 lines, one per declaration in the module (def 12, lemma 10, theorem 40), and every line reads `depends on axioms: [propext, Classical.choice, Quot.sound]`.
- `grep -nE "sorry|admit|^axiom|sorryAx"` on `Obelisk/WeekFacts.lean` and `check/WeekFactsAxioms.lean` gives no output.
- File hashes at the final run: `Obelisk/WeekFacts.lean` `1311dde8…cdb8`, `check/WeekFactsAxioms.lean` `4ffb0225…e2c3`.
- `nonvacuity-check.lean`: a check file importing `Obelisk.WeekFacts`, not part of the build. Part A is the vacuous sweep instance. Part B is the reviewer's non-vacuous instance (copied from `review-nonvacuous-instance.lean`, inside `namespace ReviewInstance`, without the reviewer's trivial `example` placeholder). It compiles with `lake env lean`, exit 0 (`nonvacuity-check-output.txt`). The only messages are two Mathlib deprecation warnings in part B's proof, and `#print axioms` for `ReviewInstance.raises` and `ReviewInstance.sep_nonvacuous` gives `[propext, Classical.choice, Quot.sound]`. The reviewer's own file also compiles, exit 0, with the same axioms for `raises`.
- After the review errata (docstring edits only; checked by stripping comments, after which the code is identical to the reviewed commit): `lake build Obelisk.WeekFacts` gives "✔ [8936/8936] Built Obelisk.WeekFacts (36s) / Build completed successfully (8936 jobs)", with no warnings from WeekFacts. `lake env lean check/WeekFactsAxioms.lean` exits 0 with 62 lines, all `[propext, Classical.choice, Quot.sound]` (`week-facts-axioms-report-errata.txt`). The sorry/admit/axiom grep gives no output. The full `reproduce.sh` was not rerun after the errata: no statement changed, and the earlier final run stands for the other 13 modules.
- `check-proofs-output.txt`: `python3 .github/scripts/check_proofs.py`, run three ways. (a) The working tree: PASS, rc 0. (b) A clean `git archive` of the parent 1ea4291: FAIL, 5 errors. (c) A clean `git archive` of HEAD 2212968 with this errata's `theory/proofs` files overlaid: PASS, rc 0. The parent's 5 errors are listed in §4.
- Method: no remote search tool, no external prover. Proofs were checked locally with `lake env lean` and `lake build`.

## 4. Proof-structure checker: the parent commit's errors

`check_proofs.py` on a clean export of the parent 1ea4291 (before tracker #33) reported five errors:

1. `Unlisted Lean files: Obelisk/WeekFacts.lean, check/WeekFactsAxioms.lean`
2. `Lean files on disk do not match the preserved manifest and the added files`
3. `No inventory entry: Obelisk/WeekFacts.lean`
4. `No inventory entry: check/WeekFactsAxioms.lean`
5. `Obelisk.lean does not import WeekFacts`

All five come from WeekFacts.lean (tracker #23) landing without registration, the debt that #23's review finding 6 recorded. None comes from elsewhere in the tree. This registration clears all five: with `added_files` entries the module counts as added after preservation, so the root does not need to import it, and the checker now passes. Nothing remains for the head to file from this checker. Separately, the reviewer saw pre-existing complaints from `claims_register.py check` on both trees (a stale CLAIMS.jsonl and missing indexes outside the tree). I did not run it; it is outside #33.

## 5. Review errata

starscream's review (`review.md`, pass with changes, 6 findings) is applied. The mapping from finding to change is in `errata-applied.md`.

## What this does not establish

- It adopts nothing and selects no drawing rule. The four new definitions in §7 are encodings with proof status only.
- It does not prove that lowering a cell can raise the tent's or the sector's gap. In Lean that still depends on `NeighbourSeparates` for those drawings.
- It does not derive `NeighbourSeparates` from #31's facts 1–3, and it does not decide whether two cells may share a place.
- `reproduce.sh` still builds the added modules one by one. The plain `lake build` (the root `Obelisk`) does not cover WeekFacts.

## How to check

```bash
cd theory/proofs/lean && export PATH="$HOME/.elan/bin:$PATH"
lake build Obelisk.WeekFacts && lake env lean check/WeekFactsAxioms.lean   # 62 lines, kernel axioms only
grep -nE "sorry|admit|^axiom|sorryAx" Obelisk/WeekFacts.lean               # no output
lake env lean ../../../records/runs/20261026-lean-registration/nonvacuity-check.lean
python3 -c "import json; json.load(open('../claim-map.json'))"
cd ../../.. && python3 .github/scripts/check_proofs.py                    # PASS
```

or `sh theory/proofs/reproduce.sh` from the worktree root (the last step is this module).

## Files changed (uncommitted; the head commits)

- `theory/proofs/lean/Obelisk/WeekFacts.lean` (§7 added, three docstring lines updated)
- `theory/proofs/lean/check/WeekFactsAxioms.lean` (nine `#print axioms` lines added)
- `theory/proofs/claim-map.json`, `theory/proofs/CLAIM-MAP.md` (registration)
- `records/runs/20261026-lean-registration/` (this file, three run logs, the axiom report, the non-vacuity check)
- Review errata, uncommitted on top of e91d0af: `WeekFacts.lean` (docstrings only), `claim-map.json`, `CLAIM-MAP.md`, this file, `nonvacuity-check.lean` (part B added), plus the new files `errata-applied.md`, `check-proofs-output.txt`, `nonvacuity-check-output.txt` and `week-facts-axioms-report-errata.txt`.

Other uncommitted changes in this worktree (`package/…`, `records/runs/20261026-software-housekeeping/`) are not part of tracker #33 and were not touched.
