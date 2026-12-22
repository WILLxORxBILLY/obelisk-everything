# Results: the four drawings stay in play (TC-025)

tracker #80. Owner alpha-trion. Reviewer: to be named by the head (never the owner). Brief: `brief.md` (the head's message, verbatim). Worktree `obelisk-head-2-a53011`, built at HEAD `4cb016f` (brief named `e6c0f6d` or later; `4cb016f` adds only tracker #81's files). Nothing committed; the head commits by explicit path.

## Result

Will's answer "The four" (W-040) is applied. Every list of candidate drawings that this work edits (the carrier lines, register rows and claim-map passages in the table below) now names the same four [errata M1: was "Every list of candidate drawings now names the same four"; the lists not edited are named in TC-025, "Known residual lists"]: the tent (shadow), the own-distance drawing (sector), the slid cone (Minkowski sweep) and the blade (fin). The straight-down cone (the reach) is no longer a candidate anywhere it was listed in the write scope; it is kept as a witness inside the proofs. Old sentences are kept word for word with dated notes beside them, and the register keeps its old wording in the rows' history fields. A new Lean module proves what the account rests on: for any set of cells (finite or not), the straight-down cone's drawing lies inside the slid cone's, and strictly so for one example cell. Lean build PASS, kernel axioms only.

### The picture, before and after

One cell, two units out from the axis and halfway up, `(2, 0, 1/2)`.

- **Tent:** the cell joined to every point of the cone by straight lines.
- **Own-distance drawing:** everything in the fan of directions from A between the cone and the cell, out to the cell's own distance from A.
- **Slid cone:** a copy of the cone with its tip slid from A to the cell; everything the copy passes through, cut to the slab.
- **Blade:** a thin blade from the cone toward the cell (a family of shapes in the record; not defined in any carrier, in Lean or in the package).
- **Straight-down cone:** a 45° cone with its tip at the cell, pointing down to the floor. It is the slid cone's last position. The slid cone also holds every earlier position: the point `(1, 0, 3/4)`, halfway along the slide, is in the slid cone's region and in neither the cone nor the straight-down cone (`sweep_not_subset_drawn_reach`).

Before: the list of claims named the tent and the straight-down cone; the theory text named the four. After: all name the four, and the straight-down cone is a witness. No region of the four changes and no volume changes. The only change is which drawings the test on real motion may choose among.

## Will's words relied on (verbatim)

- **W-040** (2026-10-27), to "Which drawings stay in play: the four in the theory text, the three being tested, all five, or another set?": "The four"
- **W-031** (2026-10-26): "Keep the tent as the working default; let a test on real motion decide the drawing."
- **W-028** (2026-10-22): "no i don't believe so" (the hull stays out; unchanged since TC-021).

Kept apart:

- **Approved by Will:** the four stay in play; the straight-down cone is a proof witness, not a candidate; nothing is chosen (W-040, W-031). Approved, not ratified.
- **Research consequence (now Lean-checked):** the straight-down drawing lies inside the slid cone's drawing for places in the slab.
- **Carrier integration:** the dated notes and register revisions below.
- **Not decided:** which of the four is right; whether to build the blade.

## What changed (file:line)

| file | line(s) | change |
|---|---|---|
| `theory/THEORY.md` | 316 | dated note "**TC-025 (2026-10-27, W-040):** …" appended after "…stays open."; old text unchanged |
| `theory/CURRENT-POSITION.md` | 271 | dated note "**TC-025 (2026-10-27, W-040):** …" appended after "[W-016–W-029]", including that the package draws three of the four; errata M2: inside that note, "so the real-motion test as built chooses among three" became "so a test built on the package now could choose only among three" |
| `theory/formalization/RULES.md` | 139 | dated note "**TC-025 (2026-10-27):** …" appended after "…no rule is selected."; "The hull, shadow and reach rules are **candidates**." kept |
| `theory/formalization/SIGNATURE.md` | 133 (Σ-F34) | dated note appended inside the description cell after the TC-020 note |
| `theory/CLAIMS.jsonl` | 166 (CL-166) | `statement`: "The shadow and reach rules are **candidates**." → "The shadow, sector, Minkowski and fin rules are **candidates**; the reach rule is not a candidate and stays as a witness."; `carrier_note` updated; `tc_applied` is now the TC-025 object, holding `statement_before`, `carrier_note_before` and TC-021's object whole in `earlier`; `revised_from` (the adopted wording) unchanged |
| `theory/formalization/LEAN.md` | 225 | round 2: dated note "**TC-025 (2026-10-27, tracker #80):** …" appended after "Applied to this line by TC-021, tracker #38.)"; "hull, shadow and reach are candidates, not selected" kept |
| `theory/CLAIMS.jsonl` | 35 (CL-035) | round 2: `tc_applied.addendum` (TC-025, #80, W-040): the shadow rule is one of the four; statement, `tc_note` and the TC-021 fields of `tc_applied` unchanged |
| `theory/CLAIMS.jsonl` | 203 (CL-203) | round 2: `tc_applied.addendum` (TC-025, #80, W-040): W-040 has now settled which list is right; TC-024's note kept word for word; statement unchanged |
| `theory/CLAIMS.jsonl` | 216 (exterior-links) | `statement` mirrors CL-166; `tc_applied` TC-025 object with `statement_before` and `earlier`; `proof_summary` unchanged |
| `theory/changes/TC-025-the-four-drawings-stay-in-play.md` | new | the change record |
| `theory/changes/README.md` | 45 | index row TC-025 |
| `theory/formalization/ONTOLOGY.json` | 524 (beside 514) | errata M1: `"status_note": "TC-025 (W-040, 2026-10-27, tracker #80): …"` added to `DrawingRuleCandidate` after its `basis` (line 523 gains a comma); `plain` and `instances` (hull, shadow, reach) kept; the file is still valid JSON and round-trips byte for byte |
| `theory/proofs/CLAIM-MAP.md` | 73 | errata M1: dated note appended after "The current theory text names hull and shadow and does not name reach." |
| `theory/proofs/CLAIM-MAP.md` | 458, 469 | errata M1: dated paragraph beside the `wedges` summary (line 456, unchanged) and the same text as an assumptions bullet |
| `theory/proofs/claim-map.json` | 3093 | errata M1: the same text as an assumptions entry of the `wedges` claim; its summary (line 2789) unchanged, since the summary is the register's pinned rebuild statement |
| `.github/scripts/test_claims_register.py` | 387–390 | errata L2: comment only ("Re-pinned", commit 7bd9dfc; CL-035 and CL-203 changed in `tc_applied` only) |
| `theory/proofs/CLAIM-MAP.md` | 77 | dated TC-025 paragraph beside the sentence "The reach candidate is not dominance-respecting" (sentence kept) |
| `theory/proofs/CLAIM-MAP.md` | 491–506 (488–503 before the errata) | new section `reach-in-sweep` |
| `theory/proofs/claim-map.json` | 49–50, 99–100, 139–140, 3440–3494 | `lean_files`, `inventory`, `added_files` entries; claim `reach-in-sweep` (proved); `exterior-links` untouched |
| `theory/claims-bindings.json` | 207–211 | `claim_map.reach-in-sweep`: `bound_to: []`, unapproved, "Registration only" note (as for `attraction`) |
| `theory/proofs/reproduce.sh` | 109–112 | build step and axiom report for `Obelisk.ReachInSweep` |
| `.github/scripts/check_proofs.py` | 81, 90 | `"Obelisk/ReachInSweep.lean"` added to `AXIOM_REPORT_MODULES`, comment updated. **Judgement call, noted:** this file is not on the brief's write list, but check_proofs fails any module that has an axiom report and is not on this list, so registering the module needs it. The head can drop it together with the module. |
| `theory/proofs/lean/Obelisk/ReachInSweep.lean` | new | 8 theorems, imports `Obelisk.WeekFacts` only, no definitions |
| `theory/proofs/lean/check/ReachInSweepAxioms.lean` | new | 8 `#print axioms` lines |
| `records/runs/20261027-drawings-in-play/` | new | brief, this file, check outputs, logs, `repin-candidate.patch` |

The four carrier edits only append text on the existing line. No line was added, removed or moved, and no old word changed. `carrier-notes.txt` records each append; the script asserts that removing the note gives back the original file. The register edit changes only lines 166 and 216; in each row it changes only `statement`, `tc_applied` (plus `carrier_note` in CL-166); `register-edits.txt` has the hashes. Status, approval key and quote, `revised_from`, `supersedes`, `key`, `carriers`, `claim_map`, `bound_rows` and `proof_summary` are asserted unchanged. No other row changed.

## Lean

`Obelisk/ReachInSweep.lean` (sha256 `841509bd…`):

- `reach_mem_sweep`: if `p ∈ slab`, `0 ≤ q.2` and `Reach q p`, then `q ∈ sweep p` (take t = 1).
- `reach_eq_sweep_last`: if `p.2 ≤ 1`, then `{q | 0 ≤ q.2 ∧ Reach q p}` is exactly the t = 1 slice of `sweep p`.
- `reach_mem_cone`: reach images of cone points at or above the floor stay in the cone.
- `drawn_reach_subset_sweep`: `X ⊆ slab → drawn reachCl X ⊆ unionRule sweep X`. `volume_drawn_reach_le_sweep` is the volume form.
- `Cells.drawn_reach_subset_sweep_at`, `Cells.volume_drawn_reach_le_sweep_at`: the same for `C.placesAt s`, at any moment, with no finiteness hypothesis. The brief asked for finite sets; finiteness is not needed.
- `sweep_not_subset_drawn_reach`: strictness, for the cell `(2·e₀, 1/2)`, with witness `(e₀, 3/4)`.

Build receipt:

- Toolchain (`toolchain.txt`): Lean 4.34.0 (commit 293d5d0c0c3f), Lake 5.0.0-src+293d5d0, Mathlib `5ed2965256430c3649e86755f9576b54eca72435` (the `lake-manifest.json` pin, v4.34.0).
- Commit: worktree HEAD `4cb016fb91da…`, with the uncommitted files above.
- How Mathlib was obtained: the worktree had no `.lake`. A first `lake build` began a cold Mathlib compile, and I stopped it. I then copied the already-built `.lake/packages` from the handover worktree (`obelisk-head-handover-a8d468`, the same manifest and toolchain) with an APFS clone copy. That worktree was only read. Nothing was downloaded.
- Commands, from `theory/proofs/lean/` with `PATH=$HOME/.elan/bin:$PATH`: `lake build Obelisk.ReachInSweep`, then `lake env lean check/ReachInSweepAxioms.lean`.
- `lake build Obelisk.ReachInSweep`: exit 0, "Build completed successfully (8937 jobs)" (`lake-build.log`, sha256 `f9d9f70f61155498a8b863aaafe4760fcea6aab233baa41a23e88debca8e863f`).
- Warnings: none in `ReachInSweep.lean`. An earlier build warned once about a deprecated `Set.mem_setOf_eq`, and I replaced it. The warnings in the log come from existing modules (CircleSegment, Cells and others).
- Axiom report (`axioms.txt`, sha256 `274cd4c1…`): all 8 declarations depend on `[propext, Classical.choice, Quot.sound]`. No `sorry`, `admit`, `sorryAx` or `axiom` anywhere in the change; check_proofs scans for these and passes.
- Not run: the full `reproduce.sh`, and `lake build` of the default target. Only this module and its imports were built.

## Checks, before and after

All Python scripts were run with `python3 -I` except the test suites, which used `PYTHONPATH=package/src ~/.venvs/obelisk/bin/python` as the brief says.

| check | before | after |
|---|---|---|
| `claims_register.py check` | exit 1: "theory/CLAIMS.jsonl is stale" only | exit 1: "theory/CLAIMS.jsonl is stale" only. The TC-025 header and index row raise no error. While the new claim-map id had no binding, the check also reported "claim-map id reach-in-sweep has no row binding and no stated reason"; the `claims-bindings.json` entry cleared it. |
| `claims_register.py check --statements` | FAIL: 58 differences (0 statement, 0 status, 1 approval, 21 gone, 0 returned, 8 added, 0 duplicate, 0 pointer_missing, 28 refused) | FAIL: 59 differences (… 9 added …, 28 refused). The +1 is the claim-map id `reach-in-sweep`. The other changes are new content hashes for CL-166 and exterior-links (gone) and for the refused lines CURRENT-POSITION 271 and RULES 139; their counts are unchanged. CURRENT-POSITION 271 is still read as "would be approved under W-029". A trailing `[W-040]` tag had moved that reading to W-040, so I removed it. |
| `claims_register.py check --citations` | PASS (165 TC-, 132 W- citations) | PASS (176 TC-, 139 W- citations) |
| `check_proofs.py` | PASS | PASS |
| `test_claims_register.py` | 62 run; 2 failures, 17 errors (the 19 known) | 62 run; 7 failures, 17 errors. The 19 known are unchanged. 5 are new: `test_committed_register_matches_the_pinned_hash`, `test_current_repository_matches_the_pinned_snapshot`, `test_fixture_copy_matches_the_snapshot`, `test_statement_check_never_changes_the_committed_register` and `test_scratch_rebuild_refuses_the_noted_lines`. |
| `test_check_proofs.py` | not run before | OK |
| `test_check_all.py` | at HEAD (git archive copy): 2 failures (`test_node_environment_local_external_and_skip`, `test_register_suite_accepts_only_pinned_outcomes`) | 1 failure (`test_register_suite_accepts_only_pinned_outcomes`), already failing at HEAD |

**The 5 new test failures.** They are the snapshot and pin guards. By design they fail after any deliberate register or carrier edit until someone re-pins them (the comment at `test_claims_register.py` line 375 says so). They fire here for three reasons: CL-166 and exterior-links changed, two refused carrier lines changed, and the new claim-map id is minted. #66 and #72 needed the same re-pin.

I did **not** re-pin, because `test_claims_register.py` and `check_all.py` are outside the write scope. `repin-candidate.patch` is ready to apply (`git apply --check` passes). It changes the register sha256, both map hashes and the entry list, and adds `reach-in-sweep` to the minted list in `test_claims_register.py`. It also changes the `register_sha256` pin in `check_all.py`; while that pin disagrees, `check_all.py` will not accept the "stale" state. With the patch applied to a scratch copy, the suite gives exactly the 19 known failures. The head decides whether to apply it.

Outputs are in this folder: `register-*-before.txt` and `register-*-after.txt`, `check-proofs-*.txt`, `test-claims-register-*.txt` (with sorted `*-failures.txt`), and `sha256-before.txt` and `sha256-after.txt`.

**Not run:**

- `claims_register.py build`: forbidden.
- `check_research.mjs`: it stops with `ERR_MODULE_NOT_FOUND` here, and also on a HEAD copy, so the environment cannot run it. THEORY.md and CURRENT-POSITION.md hashes changed (THEORY `9f8f964f…` → `4ae95d90…`; CURRENT-POSITION `e08a2c9d…` → `1f7f3442…`), so the research contract will need ratchet's refresh for THEORY.md (tracker #83; review L3). [errata L2: CURRENT-POSITION.md is not one of the contract's reading files, so its hash change needs no contract refresh.] The registration also adds a new claim-map summary, which earlier registrations noted needs a statement snapshot re-pin.
- `pytest package/tests`: no package file was touched.

## Committed state and errata (L2, M1, M2)

**Committed at 7bd9dfc by the head.** The head applied the re-pin itself: `test_claims_register.py` and `check_all.py` now pin register sha256 `102a579c1829ef4852227b57ff12a21855b7bf90f66216e486b72bd6c9e340e9`, 59 differences, committed map `7cb7728a…` and rebuild map `f9995c4c…`. The head also completed four `check_all.py` fields that `repin-candidate.patch` had left at their old values (`differences`, `differences_sha256`, `committed_map_sha256`, `rebuild_map_sha256`). The patch on its own would have left `check_all`'s register lane failing on the 59-against-58 mismatch, so the earlier statement in this file that it was "verified to restore the baseline" held for `test_claims_register.py` only [errata L2]. At 7bd9dfc the reviewer reproduced `test_claims_register.py` at the known 19 failures and `test_check_all.py` at the known 1, and final citation counts of 183 TC- and 144 W- (the table above gives round 1's 176 and 139).

**After this round's errata (uncommitted; outputs `*-errata.txt`):**

- `CLAIMS.jsonl` is unchanged (sha256 `102a579c…`, checked before and after).
- `claims_register.py check`: "stale" only.
- `check --citations`: PASS, 183 TC- and 144 W- citations, 490 approval keys.
- `check_proofs.py`: PASS.
- `check --statements`: 59 differences; committed map `7cb7728a…` and rebuild map `f9995c4c…` unchanged. One entry moves: `refused theory/CURRENT-POSITION.md:271`, from `57d002a6…` to `1f204e1e81ac386f9cd9d5f67066834ec5b9e9deeb45b3e50026c8a1f0384b23`. The cause is the M2 rewording, because that line is a refused carrier line whose rebuild-side text is pinned. With it, the differences hash moves from `be409d6f…` to `cf97c22468d51d0da28c1b6388ccdf77591192f6d33055728624948c29128f26`.
- `test_claims_register.py`: the 19 known failures plus 2 pin tests (`test_current_repository_matches_the_pinned_snapshot`, `test_fixture_copy_matches_the_snapshot`).
- `test_check_all.py`: the known 1 failure.
- The ONTOLOGY.json, CLAIM-MAP.md and claim-map.json notes move no pin: the builder reads only claim-map `status`, `summary` and `declarations`, and the summaries are untouched.

**Not re-pinned (per the head's instruction).** `repin-candidate-errata.patch` (sha256 `880ea23e…`) changes that one entry hash in `test_claims_register.py` and `differences_sha256` in `check_all.py`, and adds a comment. On scratch copies, it gives `test_claims_register.py` the 19 known failures, and `check_all.REGISTER_SNAPSHOT` agrees with the test's register sha, entry count and both map hashes. I have not run `check_all.py` itself with the patch.

## The package implements three of the four

`package/src/obelisk/regions.py` line 115: `DRAWINGS = ("tent", "sector", "sweep")`. There is no fin, so **a test built on the package now could choose only among three drawings, not four** [errata M2: was "the real-motion test as built chooses among three drawings"; no real-motion test exists, and W-031's scope says none can be designed before a route from real text to positions]. Will's answer keeps four in play and says the test decides among them. Whether to build the blade is a question for Will, which the head puts to him; this task did not build it. The record holds two blades: the depth-capped fin and the ball-capped fin (`records/runs/20261022-pplx-triage/PACKET.md` lines 76–79); the ball-capped fin is a sub-rule of the own-distance drawing and is not separated from it by the floor and straight-pull properties (same packet, line 79; `records/runs/20261023-members-or-rules/PACKET.md` line 70). No carrier defines either [errata L1: was "the fin family … not one shape"].

## Round 2 (head's message: apply the three items found)

Applied on the head's instruction, within TC-025: LEAN.md line 225 (dated note), CL-203 (dated addendum: W-040 has settled which list is right; TC-024's note kept), CL-035 (dated addendum: the shadow rule is one of the four; statement unchanged). Each register addendum is one `addendum` object added inside the row's existing `tc_applied`; the script (`round2-edits.txt`) asserts every other field and every existing `tc_applied` field unchanged. Register sha256 `18ec5e74…` → `102a579c1829ef4852227b57ff12a21855b7bf90f66216e486b72bd6c9e340e9`; LEAN.md `d48a4d03…` → `3aafb1e3…`.

Checks after round 2 (`*-after2.txt`): plain check "stale" only; `--statements` 59 differences, identical to round 1 except the register file hash (committed map `7cb7728a…` and rebuild map `f9995c4c…` unchanged: addenda are not compared fields, and LEAN.md is not a register carrier); `--citations` PASS; `check_proofs.py` PASS; `test_claims_register.py` the same 24 failures as round 1 (19 known + the 5 pin tests). **`repin-candidate.patch` was regenerated** for the new register hash (sha256 `18e52d67…`); applied to a scratch copy it restores exactly the 19 known failures. The earlier patch is superseded: it pins `18ec5e74…` and would leave `test_committed_register_matches_the_pinned_hash` failing.

## Found, not changed (for the head)

- **`claim-map.json` `exterior-links` summary** is left word for word. The dated note is in CLAIM-MAP.md, as TC-020's note on that section is. If the head wants the note in the JSON too, the summary and CLAIM-MAP.md must change together, and the register row's `proof_summary` must follow.
- **Application leakage:** none found. Nothing here is motivated by Canonicle or another application.

## Assumptions

- **Candidate names in the register.** The register's candidate sentence uses the carriers' names (shadow, sector, Minkowski, fin). The plain names (tent, own-distance drawing, slid cone, blade) are the head's words to Will. W-040's binding text equates the two.
- **The approval stays INTERIOR.** CL-166 and exterior-links keep approval key INTERIOR and status approved; W-040 is their `tc_applied` authority, following TC-021, which applied W-028 the same way.
- **One `tc_applied` object per row.** The earlier TC-021 object is nested whole under `earlier`. A list or a second field name would break the one-object convention (TC-024) or the hand-field rule. The citation check resolves the nested citations.

## What this does not establish

- No drawing is chosen, ranked or preferred. The tent remains the working default for testing only.
- That the blade can be defined, or how. That any of the sector, the sweep or the blade is "dominance-respecting": Lean proves this for the hull and the shadow only, and refutes it for the reach.
- Anything about real motion, or about which drawing fits real data.
- That the pin tests pass after the errata: the M2 rewording moves one pinned entry (see "Committed state and errata"); `repin-candidate-errata.patch` restores them; the head applied it in fe6492f, and both suites are at the known baseline (19 and 1) [recheck R1].
- That the full `reproduce.sh` passes. Only this module and its imports were built.

## How to check

1. `python3 -I .github/scripts/claims_register.py check` should print only "stale". `check --statements` should report 59 differences. `check --citations` should PASS. `python3 -I .github/scripts/check_proofs.py` should PASS.
2. From `theory/proofs/lean/`, run `lake build Obelisk.ReachInSweep && lake env lean check/ReachInSweepAxioms.lean`. Expect 8 lines of `[propext, Classical.choice, Quot.sound]`.
3. `git diff --word-diff` on the four carrier files should show additions only.
4. On the committed state, `git apply records/runs/20261027-drawings-in-play/repin-candidate-errata.patch`, then run `test_claims_register.py`: expect exactly the 19 known failures (`test-claims-register-before-failures.txt`); `test_check_all.py`: expect the 1 known failure. (`repin-candidate.patch` is the round-2 candidate, superseded by the head's commit.)

## For Will, in plain words

You said "The four". So the tent, the own-distance drawing, the slid cone and the blade are now the drawings in play in the theory text, the rules and the list of claims, wherever they listed drawings [errata M1: was "everywhere they are listed"; a few older summaries inside the proof notes still speak of three; one of them now carries a dated note and the others are listed as left as written [recheck R2]]. The straight-down cone is no longer one of them. It stays only inside the proofs, because it is the last position of the slid cone and so always lies inside the slid cone's region; the computer has now checked that. Nothing is chosen among the four, and the test on real motion still decides.

One thing is left. The software can draw only three of the four so far (the tent, the own-distance drawing and the slid cone), not the blade, so a test built on it now could choose only among three [errata M2: was "As built, the test would choose among three"]. The record holds two blades, not one: one cut off at a depth, and one rounded off at the cell's own distance from the top point, and that second one may not be tellable apart from the own-distance drawing. What would you like: pick one blade shape now so it can be built later; leave the blade listed but unbuilt until a test is in sight; or drop it?

**The head's pick** (the head's, recorded here on its instruction; it replaces the pick drafted earlier in this file) [errata L1]: leave the blade listed but unbuilt, and say so beside any result that compares three drawings. Do not build a blade before a real test is designed, because:

- (a) the record holds two blades (depth-capped and ball-capped), and the ball-capped one may not be tellable from the own-distance drawing;
- (b) a fourth drawing means redoing the identifiability measurement behind Will's blur bar (W-032, "Ok"), which was measured for three drawings;
- (c) #81 has just found that the corpus counted cannot supply the population test, so no test is near [recheck R3].

**A research question, the reviewer's (starscream, review L1), not a pick:** instead of fixing one blade by its looks, the blade family's free size could be carried into a test as a quantity to fit, so that a test would judge the family rather than one chosen member.
