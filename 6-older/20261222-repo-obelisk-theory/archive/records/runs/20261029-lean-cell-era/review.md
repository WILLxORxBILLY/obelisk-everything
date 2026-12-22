# Review: TC-030, the seven oldest Lean modules into the cell era

tracker #107 · reviewer starscream · owner alpha-trion · reviewed commit `01b4849b90d659e384b2f5e90eeb188bc89ca396` (tip of `claude/obelisk-head-handover-a8d468`; the worktree's tracked files were clean, and the only untracked file was the head's `records/runs/20261029-organization/HANDOVER.md`, which is not part of this commit) · 2026-10-29

## Verdict: PASS WITH FIXES

The Lean is sound and does what W-071 allows. The build succeeds, the axiom reports name only the standard three, there are no placeholders, the dated copy is byte-exact, and every changed statement is either the old statement plus exactly `(hR : P.OlderEncodingFixedRay)` or textually unchanged. The register and claim map change only in note fields, and the check numbers reproduce exactly. Two things should change before the merge: the plain-words table overstates what the change gained for cells (F2), and four unbound carriers will describe Lean that no longer exists (F1). The other findings are wording or guard improvements.

## What I reran (evidence)

| Check | Result |
|---|---|
| `lake build` (incremental, no clean) | `Build completed successfully (8951 jobs)`, exit 0, 5 s (all replayed from hash-traced outputs) |
| Forced recompile from source: `lake env lean Obelisk/{Core,Geometry,StateLaw,Interior}.lean` | all exit 0, no error, no sorry |
| `lake env lean check/CellEraUpdateAxioms.lean`, `check/Axioms.lean`, `check/InteriorAxioms.lean` | exit 0; 346 / 26 / 69 lines; the union of axioms is {propext, Classical.choice, Quot.sound}; each output is identical (apart from whitespace) to the recorded `outputs/axioms/*.txt` |
| `#print axioms` lines in CellEraUpdateAxioms | 346 = ledger rows; includes `Agents`, `OlderEncodingFixedRay`, `MA_/MB_olderEncodingFixedRay` |
| `grep sorry/admit/^axiom` in `Obelisk/`, `Obelisk.lean`, and the added lines of the diff | nothing (one docstring sentence reads "no global `axiom` is declared") |
| Dated copy vs `git show HEAD~1:` blobs (8 files) | `cmp` identical for all 8; sha256 = `SOURCE-MANIFEST.json` pins for all 8 |
| `ledger.py . \| diff - outputs/20-ledger-raw.tsv` | identical |
| check-script suite | **21 failed / 117 passed**; the failing set is identical to `outputs/01-failing-before.txt` and `outputs/52-failing.txt` |
| `claims_register.py check --statements` | 56 differences (0 statement, 0 status, 1 approval, 18 gone, 10 added, 27 refused); maps c22b8420 / 63653029; differences e5f6979f; register 1a0eda34 unchanged; identical to before |
| `--citations` | PASS (285 rows) |
| `check_proofs.py` | PASS |
| `CLAIMS.jsonl` row diff (HEAD~1 vs HEAD) | 285 = 285 rows, same keys; only `tc_applied` changed, on exactly CL-034, CL-035, CL-101, CL-162, CL-163, CL-168, CL-169, interior-core and exterior-links. No status, statement or approval changed |
| `claim-map.json` diff | `assumptions` of reference-geometry, interior-core and exterior-links; `summary` of header-status; inventory, lean_files, added_files, new updated_files. Every status is unchanged |

**Statements (brief item 2).** I read the whole diff of all seven modules, not a sample. The 18 restated results are `same_content_place_eq_iff` plus the 17 in Interior (`no_migration`, `dominated_of_outerLE`, `exprInterior_outerLE`, `exprInterior_eq_of_outerLE`, `outermost_place_unique`, `exprInterior_outermost`, `exprInterior_outermost_iInter`, `irv_le_of_outerLE`, `interior_two_routes`, `interior_growth_routes`, `erased_place_route`, `two_routes`, `growth_routes`, `two_routes_window`, `residuals_oppose_needs_mixed`, `growth_only_no_fall`, `shrink_only_no_rise`). In each, the only signature change is the inserted `(hR : P.OlderEncodingFixedRay)`. Proofs change only to thread `hR` through or to destructure it. `OlderEncodingFixedRay` is `∃ ray, ∀ e, height = (ray (expresses e)).1 ∧ direction = (ray (expresses e)).2`, which is exactly the old `ray` and `on_ray` fields, so the new hypothesis is equivalent to the old fields in both directions. The 22 generalised theorems have unchanged text. No old statement mentioned `P.ray` (grep), so each still type-checks over the smaller structure, and the old instances follow by forgetting the fields. The 3 new declarations are the named hypothesis and two trivial model lemmas. No hypothesis was weakened and no conclusion changed. Coverage, `check/Axioms.lean` and `check/InteriorAxioms.lean` are unchanged.

**W-073.** Nothing in the record calls the nine 22 October results rechecked or adopted. The only references are the build log, the warning count, the fact that the one root builds all 26 modules, and the Interior header citing `Arrangement.lean` as the source of a cell witness.

## Findings, ranked

**F1 (medium; fix before merge or track it). After the merge, four carriers state false facts about the Lean.** `theory/formalization/LEAN.md:264` says "no cell-form agent is encoded, see TC-026", but `Agents` is now the W-054 form. `LEAN.md:69` names `Placement.on_ray` as a field. `SIGNATURE.md:64` (Σ-F26 `cluster : Agent → Set Content`) and line 62 (Σ-F28 `ray`) list fields that are gone. `TRACE.md:70,72,104` describe `Agents (cluster, …)` and `on_ray`. `RULES.md:26` says `Placement.on_ray` "is kept as the encoding of the old unit". TC-030 lists all of these honestly. The four non-RULES files are bound to no register row (0 references in `CLAIMS.jsonl`), so a dated one-line TC-030 note in each costs nothing in the register. `RULES.md` is bound to 103 references, and line 26 sits in a refused span; the CL-101 note already corrects it, and editing the line has register consequences, so leaving RULES for a follow-up is defensible. **Fix:** add dated pointer notes to LEAN.md, TRACE.md, SIGNATURE.md and REPRODUCTION.md in this change, or at least open a tracker issue for the carrier refresh and name it in the merge comment. Without one of these, "merge only completed work" (W-079) is not met in substance, because a reader of the merged formalization documents is told the Lean imposes the fixed ray.

**F2 (medium; fix before merge). WILL-TABLE §(c) overstates the gain for cells.** Its heading, "Results that now hold for cells, with height and direction free", and "now they hold for every placement, which covers cells' places at a moment" imply these results did not cover cells before. They did. The old fixed-ray field could be met for any family of places by giving each expression its own content (`expresses := id`, ray = its own height and direction), so the positional results (zero at the surface, hull and shadow zero sets, the H1 equivalences) already applied to any set of places, cells included. TC-020 had already restated them for cells in `Cells.lean`. RESULTS.md itself says "No result is newly shown to hold for cells". W-071 requires the plain-words listing to Will to be accurate. **Fix:** retitle §(c) as "Results that never used the fixed height: unchanged, and true of any set of places, including cells' places at a moment, as recorded on 22 October". Smaller points: row 7 says "Each says the encoding is approved", but only five of the seven headers say so (Interior has its own status-by-part, and Coverage has no status line). The three-sentence summary is otherwise true, and the three questions in §(d) are in plain words with no labels.

**F3 (low-medium). The `Agents` docstring claims more than the Lean encodes, and is silent on persistence.** (a) "`Agent` is its own type … so an agent is not one cell and not a cluster of cells." The structure does not prevent `Agent :=` the cell index type; the Lean is silent here, not prohibitive. Reword to "nothing in the structure identifies an agent with a cell or a set of cells". (b) `target : Agent → M → Pattern` gives every agent a target at every moment. W-054's binding and CURRENT-POSITION line 35 say whether agents persist across moments is not decided. Add a sentence that a target at a moment does not assert the agent exists or acts then. The per-moment index is an encoding choice. It is put to Will as question 2, which is correct; it is "least deciding" only in the sense that a constant field is one case.

**F4 (low). The header status is broader than S52.** The five live headers now say "approved encoding, not ratified (S52)". S52 approved the RULES.md encoding of 2026-10-11/12. The TC-030 `Agents` form and the `OlderEncodingFixedRay` formulation postdate it and have W-071 behind them, not an approval of their own. Suggested wording: "approved as encoded on 2026-10-12 (S52), not ratified; TC-030's changes encode later rulings under W-071". Separately, `RULES.md` line 3 still says "The encoding itself stays PROPOSED until Will approves it". That conflict predates TC-030 but is now visible against the new headers, so add it to F1's follow-up.

**F5 (low; a guard, not a defect in this commit). The live updated files are now unpinned.** Adversarial test: in a scratch export of HEAD I added `(hFalse : False)` to `interior_residual_zero_iff` in the live Interior.lean. `check_proofs.py` still printed PASS. It would also build and pass the axiom report, because a vacuous hypothesis needs no axiom. Before TC-030 the byte pin caught any such edit. Altering the dated copy is caught: appending one byte to it gave `FAIL: Preserved bytes differ`. Nothing slipped in this commit, since I read the full diff, but future silent weakening of the six live files has no mechanical guard. **Fix (follow-up):** record `live_sha256` per entry in `claim-map.json` `updated_files` and check it in `check_proofs.py`, or make the `ledger.py` signature TSV a checked artifact.

**F6 (nit).** The Interior header says that for cells the restated results "do not hold as claims (the witnesses are in Cells.lean and Arrangement.lean)". For the W9 outermost results (T23) there is no witness; they are vacuous for cells. THEOREMS.md says this precisely and the header should match. Optionally, add one sentence to RESULTS.md that building the nine 22 October modules under the new root is a build fact, not a recheck in W-073's sense. The research contract's `atCommit` is `66a4d52`, not the commit that carries the pins; its note explains this.

## Brief item 6 (stale carriers)

Leaving RULES line 26 for later is acceptable, because the register note on CL-101 corrects it and the line is register-bound. Leaving LEAN.md, TRACE.md, SIGNATURE.md and REPRODUCTION.md uncorrected with no tracked follow-up would make the merged formalization text misleading. LEAN.md:264 in particular becomes a direct contradiction. See F1.

## Not checked

- A clean rebuild. I relied on Lake's hash-traced replay plus forced source recompiles of Core, Geometry, StateLaw and Interior; I did not recompile Residual, Model or the 19 later modules from source.
- The other 19 `check/*Axioms.lean` reports. I compared three against the recorded outputs and relied on `outputs/axioms/` for the rest.
- `check_research.mjs`, `node --test test_research.mjs`, `pins_candidate.py` and `reproduce.sh`. I did not run them; the 125-document pin is unverified by me.
- Whether "whether a cell with activation 0 is present is not yet said" (Core docstring, WILL-TABLE row 4) matches an open item in the records.
- I did not read the tracker; the issue number comes from the brief.

REVIEW: pass with changes (6 findings)
