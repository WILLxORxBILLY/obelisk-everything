# Review: TC-025, the four drawings stay in play (tracker #80)

- **Tracker:** tracker #80
- **Owner:** alpha-trion (carrier, register and Lean work); the head applied the register re-pin in the same commit
- **Reviewer:** starscream
- **Reviewed:** commit `7bd9dfc3375642458defacc2f6909d119d453c32` on `claude/obelisk-head-2-a53011`, diffed against its parent `4cb016f`. The branch head has since moved to `d9e1f37` (tracker #81). That commit touches only `records/runs/20261027-corpus-count/` (checked with `git diff --name-only 7bd9dfc d9e1f37`), so the working tree I checked holds `7bd9dfc`'s content for every file reviewed here.
- **Against:** W-040 in `theory/APPROVALS.jsonl` (verbatim "The four"; the scope and the head's pick read in full), W-031 and W-028, and `records/runs/20261027-theory-place-fix/RESULTS.md` Item 3 (plain words, the Sources table, the derivation).
- **Verdict:** PASS WITH CHANGES (5 findings: 2 medium, 3 low)
- **Probes:** `/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev80/` (`Probe.lean`, `probe-out.txt`, `probe_package_reach_in_sweep.py`, `probe_package_out.txt`, `diff_claims.py`, `check_kept.py`, `claims-diff.txt`, `research_pins.py`, `research_pins_out.txt`, `ctx.py`, `adv/`, `check_all_run/`, and the check outputs `lake-build.txt`, `elab-source.txt`, `axioms.txt`, `reg-*.txt`, `check-proofs.txt`, `test-*.txt`, `tcr-failures.txt`, `check_all.txt`)

## Verdict

The core of the work is right. Every carrier and register change is licensed by W-040 as recorded, and none goes beyond it. No drawing is chosen. W-031 is quoted and kept, and `APPROVALS.jsonl` is not touched. The reach is moved to a witness, not dropped. The cylinder, the bell and "penrosing it" appear only in the sentence that says W-040's reading excludes them.

The old wording is kept wherever a sentence changed. The five carrier edits are pure appends. In `CLAIMS.jsonl`, exactly rows 35, 166, 203 and 216 differ, and only in the fields the record claims. In 166 and 216 the old statement, the old `carrier_note` and the old `tc_applied` are held byte for byte in `statement_before`, `carrier_note_before` and `earlier`. In 35 and 203 the change is an `addendum` added inside `tc_applied`, with every other field identical.

The Lean module builds. Its statements say what the prose says, using the existing definitions. It reports only the three standard axioms, and it adds no `sorry`, `admit`, `axiom` or definition.

The register lanes pass under `check_all.py` with the committed re-pin.

What needs changing is how much the record claims. Two sentences say more than the evidence supports. "Every list names the four" is not true of the theory folder. "The real-motion test as built" describes a test that does not exist, and that phrase is now in a theory carrier (CURRENT-POSITION line 271). The drafted pick for Will also leaves out what the record already holds about the blade, and leaves out a consequence for the identifiability bar. None of these touches the mathematics or the register's integrity.

## What I reproduced

| check | result | matches the record? |
|---|---|---|
| `lake build Obelisk.ReachInSweep` (`theory/proofs/lean/`, elan PATH) | exit 0, "Build completed successfully (8937 jobs)" | yes |
| `lake env lean Obelisk/ReachInSweep.lean` (elaborates the source itself, not the cached .olean) | exit 0, no messages | yes (no warnings in the module) |
| `lake env lean check/ReachInSweepAxioms.lean` | 8 lines, each `[propext, Classical.choice, Quot.sound]`; byte-identical to `axioms.txt` | yes |
| diff scan of `theory/proofs/lean` in `7bd9dfc` for `sorry`/`admit`/`axiom`/`sorryAx`/`native_decide`/`implemented_by`/`extern` | only the 8 `#print axioms` lines match; only the two new files are touched; no existing Lean file, statement or hypothesis changed | yes |
| `claims_register.py check` | exit 1, "stale" only | yes |
| `check --statements` | FAIL, 59 differences (… 9 added …, 28 refused); the one new id is `reach-in-sweep`; output identical to `register-checkstatements-after2.txt` except the temp path; committed map `7cb7728a…`, rebuild map `f9995c4c…` | yes |
| `check --citations` | PASS; 183 TC-, 144 W- citations | yes, but RESULTS' table gives the round-1 counts (176/139); see L2 |
| `check_proofs.py` | PASS | yes |
| `test_claims_register.py` | 62 run, 2 failures + 17 errors; sorted failure list identical to `test-claims-register-before-failures.txt` (the 19 known) | yes (no new failure) |
| `test_check_all.py` | 19 run, 1 failure (`test_register_suite_accepts_only_pinned_outcomes`, a fixture test-id mismatch `test_fixreg.Snap.test_other` vs `Snap.test_snap`, unrelated to the pins) | yes (the known 1) |
| `test_check_proofs.py` | 31 run, OK | yes |
| pins agree | `KNOWN_REGISTER_SHA256` = `check_all.REGISTER_SNAPSHOT.register_sha256` = `shasum theory/CLAIMS.jsonl` = `102a579c…e9`; both map hashes and the differences hash equal what `--statements` prints | yes |
| `check_all.py --output <scratch>` | no FAIL lane; register/statements PASS (59, pinned), register/check KNOWN (stale, sha pinned), register-tests PASS, proofs-structure PASS; overall exit 2 (unavailable node/context coverage only) | not reported by the owner; consistent |
| `check_docs.py` | PASS (397 documents) | not reported; consistent |
| CLAIMS.jsonl row-by-row diff against `4cb016f` (`diff_claims.py`, `check_kept.py`) | 285 = 285 lines; only lines 35, 166, 203, 216 differ; fields as described in TC-025's tables; status, approval, `revised_from` unchanged | yes |
| word diff of THEORY 316, CURRENT-POSITION 271, RULES 139, SIGNATURE 133, LEAN.md 225 | additions only, each a dated TC-025 note at the end of the existing line | yes |

**The Lean statements, read against the definitions.**

- `Reach q p := ‖q.1 − p.1‖ ≤ p.2 − q.2` (Interior.lean:1175).
- `reachFun X := X ∪ {q | 0 ≤ q.2 ∧ ∃ p ∈ X, Reach q p}`, `drawn Dr X := Dr (X ∪ cone)` (Interior:1186, 963).
- `sweep p := {q ∈ slab | ∃ t ∈ [0,1], ‖q.1 − t•p.1‖ ≤ 1 − t(1 − p.2) − q.2}` (WeekFacts:70).
- `unionRule W X := cone ∪ ⋃ p∈X, W p` (CellRules:69).

`#check` confirms `drawn_reach_subset_sweep : X ⊆ slab → drawn reachCl X ⊆ unionRule sweep X`, and `Cells.drawn_reach_subset_sweep_at C s` holds for every `Cells` and every moment, with no finiteness hypothesis. So the main theorem is, as claimed: for any set of places in the slab, the reach drawing is a subset of the sweep drawing. These are the definitions Interior.lean and CellRules use. The package's `in_sweep_of` implements the same set (cone ∪ ([A,p] + C), cut to the slab).

`reach_eq_sweep_last` is exactly the t = 1 slice. The strictness example, the cell (2e₀, 1/2) with witness (e₀, 3/4), is correct. The witness lies in `sweep` only at t = 1/2, where the inequality holds with equality (0 ≤ 0), so it is a boundary point.

**Adversarial probes.**

- **The slab hypothesis carries weight** (`Probe.lean`, compiles). For X = {(0, 2)} the containment is false, so `hX` cannot be dropped and is not decorative.
- **The strictness does not rest on the boundary alone** (`Probe.lean`). (e₀, 7/10) is in the sweep drawing with slack 1/20, and it lies in neither the cone nor the reach drawing. So "the slid cone draws more" holds for an interior point too. That part is my probe, not the module's.
- **The package agrees** (`probe_package_reach_in_sweep.py`, 20,000 random cell and point pairs). Of the 619 reach points, 0 fall outside `in_sweep_of`. 677 sweep points lie in neither the reach nor the cone.
- **Statement edits in the register** (scratch `git archive` copy, `adv/`). A one-space edit to CL-167's statement is caught by `--statements` (60 differences, 1 statement). A tamper limited to a hand field (`tc_applied.text` of CL-166) is not seen by `--statements`, but it changes the register sha256, which `check_all` pins. That is the existing design, working as intended.

## Findings

### M1 (medium). "Every list names the four" is not true of the theory folder

- **Where:** TC-025 "After. Every list names the four."; RESULTS.md "Every list of candidate drawings now names the same four"; the line for Will, "now the drawings in play everywhere they are listed".
- **Evidence:** lists TC-025 does not touch still name other sets:
  - `theory/formalization/ONTOLOGY.json` line 514, entry `DrawingRuleCandidate`: "A candidate rule for drawing the state space (hull, shadow, reach)", with `instances` hull, shadow, reach. This still carries the hull, which W-028 and TC-021 removed. Item 3's Sources table missed it too. ONTOLOGY.md line 115 already lists the four.
  - `theory/proofs/CLAIM-MAP.md` line 456 and `claim-map.json` line 2789, the `attraction` summary: "for the three candidate drawings, the tent …, the sector … and the Minkowski sweep".
  - CLAIM-MAP.md line 73: "The current theory text names hull and shadow and does not name reach".
  - The preserved `Interior.lean` line 19 doc comment: "`reach` below are CANDIDATE drawing rules". This one cannot be edited, because the source is preserved.

  RESULTS' own hedge ("anywhere it was listed in the write scope") is the accurate version. The unhedged sentences, including the one put to Will, are not.
- **Change:** Narrow the three sentences to what was edited, for example "every list in the carriers and the register named in TC-025". Add a "Known residual lists" paragraph to TC-025 naming the four places above. Give ONTOLOGY.json a dated note, or give it a follow-up item, which can be under TC-025 since W-040 licenses it. Leave Interior.lean as preserved history and say so.

### M2 (medium). "The real-motion test as built" describes a test that does not exist, now in a theory carrier

- **Where:** the dated note at `theory/CURRENT-POSITION.md` line 271 ("so the real-motion test as built chooses among three"); TC-025 line 99 and the Consequences row at line 115 ("as built it sees three"); RESULTS.md line 111; the line for Will ("As built, the test would choose among three").
- **Evidence:** W-031's own scope says the selection "requires a route from real text to positions (the ratification-reader protocol, tracker #5) before any such test can be designed". What exists is the package's three drawings (`regions.py` line 115) and the synthetic identifiability apparatus. A carrier now states a property of an unbuilt test as fact. The drafted pick says the same thing correctly ("the real-motion test cannot be designed until …").
- **Change:** Reword to what is true. For example: "the package draws three of the four (tent, sector, sweep); the fin is not built, so a real-motion test built on the package now could choose only among three." Apply this in all four places. The CURRENT-POSITION note is the one that matters most, because it is a carrier. The edit stays an append-only rewording of the TC-025 note itself.

### L1 (low). The drafted pick leaves out what the record already holds about the blade, and the consequence for the identifiability bar

- **Where:** RESULTS.md, "Pick drafted for the head".
- **Evidence:**
  - The record names two members of the fin family, not an undefined family. They are the depth-capped fin (c(t) = t) and the ball-capped fin (`records/runs/20261022-pplx-triage/PACKET.md` lines 76–79).
  - The ball-capped fin "is a sub-rule of the sector" (`records/runs/20261023-members-or-rules/PACKET.md` line 70). The floor and straight-pull properties do not separate it from the sector.
  - #29's identifiability measurement, and the bar Will accepted in W-032 ("a hundredth of the cone's height …"), were measured for three drawings. A fourth drawing changes that measurement.
  - A test that rejects one chosen blade does not reject the family.

  "Build the blade before any real-motion test" does follow from W-040 with W-031. If the test is to decide among the four, the blade must exist in a testable form first. What does not follow is that the only route is for Will to pick a shape by its looks. A family with one parameter could be carried into the test as a parameter.

  The question to Will itself is in plain words, uses no labels he did not make up, and adopts nothing. The pick is marked as drafted, not as decided.
- **Change:** In the pick, name the two members the record has. Say the ball-capped one may not be distinguishable from the own-distance drawing. Add that the "can the drawings be told apart" measurement would have to be redone with the blade in before Will's blur bar applies. Offer the alternative of carrying the family's free size as a fitted quantity. Keep the question to Will as it is.

### L2 (low). RESULTS.md and comments are stale relative to the commit

- **Where:** RESULTS.md, Checks table and "What this does not establish"; the TC-025 header `touches`; the `.github/scripts/test_claims_register.py` comment at lines 387–389.
- **Evidence:**
  - RESULTS says the owner did not re-pin and that "the 5 pin tests … will not [pass] until the head re-pins". The commit applies the re-pin. The head also completed four `check_all.py` fields the owner's patch left at their old values (`differences`, `differences_sha256`, `committed_map_sha256`, `rebuild_map_sha256`), which I confirmed by applying `repin-candidate.patch` to `4cb016f` and diffing. So the patch on its own would have left `check_all`'s register lane failing on the 59-against-58 mismatch, while RESULTS describes it as "verified to restore the baseline".
  - The citations row gives 176 TC- and 139 W- citations. The final counts are 183 and 144.
  - The TC header omits `test_claims_register.py` and `check_all.py`.
  - The test comment still reads "Re-pin candidate" and describes the CL-035 and CL-203 change as "(statement and tc_applied …)", although their statements did not change.
  - RESULTS says the CURRENT-POSITION hash change needs a research-contract refresh. CURRENT-POSITION is not one of the research contract's `readingFiles`; see L3.
- **Change:** Add a short "Committed state (7bd9dfc)" paragraph to RESULTS. It should say: the re-pin is applied, with the head's completion of the four `check_all` fields; the suite gives the 19 known failures; the final citation counts are 183 and 144. Add the two test files to the TC header's `touches`. Fix the comment wording when the file is next touched.

### L3 (low, required follow-up for ratchet). The research contract will fail on THEORY.md

- **Where:** `.github/scripts/research_contract.current-edition.json`; `check_research.mjs` cannot load here (`ERR_MODULE_NOT_FOUND: markdown-it`, confirmed).
- **Evidence:** I wrote a script (`research_pins.py`) that splits THEORY.md into sections and hashes them the way `checkCoverage` does. Before the change it reproduces every currently pinned section digest. After the change, two pins break:
  - The whole-file `theorySha256.successor` pin, `9f8f964f…`, which is now `4ae95d90ec6fbe54fdd61deb17bd53d5092fe02d378923f7b41ab3244cf744c4`.
  - The digest for the section frozen as "8. The interior accounted for by expressions" (current heading "8. The interior accounted for by cells"), which is now `74509552789dfcae88b59b259a7b1b52879efcf0dbf63d6f89ff092ba1754c67`.

  Every other section is unchanged. The count of `$` signs is unchanged (358 before and after), so the math pin is probably unchanged, but I could not render it to confirm.
- **Change (ratchet):**
  1. Append a refresh block with `bindsTheoryText: true` (for example `tc025CarrierRefresh`). Give it the §8 digest above and `theorySha256.successor` = `4ae95d90…`.
  2. Re-render to confirm `theoryMath` is unchanged. If it is not, pin the new value too.
  3. Run `check_research.mjs` and `test_research.mjs` on a machine with `node_modules`.
  4. No research-contract change is needed for CURRENT-POSITION.md.

## Not findings

- **Scope beyond the brief.** The brief named two register rows and four carrier lines. The commit also changes LEAN.md line 225, CL-035, CL-203 and `check_proofs.py`. The first three were added in round 2 on the head's instruction, and RESULTS records that. The `check_proofs.py` edit is flagged in RESULTS as a judgement call; without it, `check_proofs` fails any module that has an axiom report. All are within what W-040 licenses.
- **CL-166 and exterior-links keep approval INTERIOR** while their statements now name the sector, Minkowski and fin. The authority is in `tc_applied` (W-040, with W-028 and W-031). This follows the reviewed TC-021 precedent, and RESULTS lists it under Assumptions. The new statement does not claim the three are dominance-respecting. The RULES and claim-map notes say Lean proves dominance-respect for the hull and the shadow only, which I confirmed by grep. `cdir_domResp` also exists, for `Cdir`, which is not a drawing candidate.
- **The CURRENT-POSITION line 271 `[W-040]` tag** was removed so that the statement check still reads the line as W-029. W-040 approves the candidate list, not that line's main content. Keeping the reading at W-029 is correct.
- **`claim-map.json` declaration names** list `drawn_reach_subset_sweep_at` without its `Cells.` prefix. The map mixes both conventions (`Cells.pt_mem_cellDomS` against an unprefixed `sector_gap_le`), and `check_proofs` passes.
- **The witness is a boundary point.** That is fine for set strictness, which is all the module claims. The claim map lists "how much larger the sweep drawing is" as not covered.
- **Application leakage:** none. No Canonicle motivation appears.

## What I did not check

- The full `theory/proofs/reproduce.sh` and the default `lake build` target. I built only `Obelisk.ReachInSweep` and its imports, from the owner's copied build cache, and elaborated the module's source directly.
- `check_research.mjs` and `test_research.mjs`, which cannot load here (no `markdown-it`). L3 rests on my Python imitation of the section split and hash, and the math pin was not rendered.
- `pytest package/tests`. No package file changed.
- The plain-word descriptions of each drawing against their formal definitions, beyond the reach and the sweep.
- Whether ONTOLOGY.json is read by any checker as a carrier.
- The tracker itself. I do not write it, and I did not read the live artifact.

## Recheck (tracker #80; commit `fe6492f`, diff `44a45fd..fe6492f`)

**Verdict: CLOSED.** M1, M2, L1 and L2 are closed. Two new low wording items (R1, R2 below) are factual slips in the errata text. The owner can fix them without another recheck. L3 is ratchet's under tracker #83 and was not checked here. The research-contract files are uncommitted in the worktree and were not read.

**Reran once at `fe6492f`:**

- `claims_register.py check`: "stale" only.
- `check --statements`: 59 differences. The `refused theory/CURRENT-POSITION.md:271` entry is `1f204e1e…` and the differences hash is `cf97c224…`, both equal to the committed pins in `test_claims_register.py` and `check_all.py`.
- `check --citations`: PASS, with 183 TC- and 144 W- citations.
- `check_proofs.py`: PASS.
- `check_docs.py`: PASS.
- `test_claims_register.py`: the sorted failure list is identical to the 19 known.
- `test_check_all.py`: the known 1 failure.
- Register file still `102a579c…`. THEORY.md is not touched by the errata, so L3's digests stand.
- `ONTOLOGY.json` parses.

**Against the findings:**

- **M1, closed.** "Every list" is narrowed in TC-025, RESULTS and the line for Will. Dated notes, appended and not replacing, are on:
  - `ONTOLOGY.json` (`DrawingRuleCandidate.status_note`; `plain` and `instances` kept);
  - CLAIM-MAP.md line 73;
  - the `wedges` summary (CLAIM-MAP.md lines 458 and 469; claim-map.json line 3093, an assumptions entry).

  My review wrongly called line 456 the `attraction` summary. It is `wedges`, and the owner placed the note correctly. TC-025's "Known residual lists" names Interior.lean line 19 and the other five summaries.

  **Is the reason for leaving five summaries as written sound?** Mechanically, yes. I checked `claims_register.py`: for an unapproved claim-map id the rebuild row's `statement` is the claim-map `summary` (lines 938 and 1093). All six ids carrying "the three candidate drawings" are unapproved and not in the register. Each one's "added" entry hash is pinned in `KNOWN_ENTRIES`, and `check_proofs` requires the summary to appear in CLAIM-MAP.md. But a pin is a cost, one re-pin, not a bar; this TC re-pinned twice. The reason that actually decides it is the keep-the-old-wording rule, the same one TC-020 used for `exterior-links`. The summaries are also not false: the three are still candidates, the list is just incomplete. I accept leaving them as named residuals. A better wording of the reason would be "kept as written under the old-wording rule; editing would also move a pinned rebuild statement".

- **M2, closed.** The CURRENT-POSITION line 271 note now reads "so a test built on the package now could choose only among three". TC-025 (lines 99 and 115), RESULTS and the line for Will match. The edit is inside the TC-025 note only; no older words changed (word diff checked).

- **L1, closed.** The pick is now the head's. It is labelled as the head's and replaces the owner's draft. Its reasons (a) and (b) are my L1 points. The question to Will is three-way (pick a blade now, leave it listed but unbuilt, or drop it), in plain words, with no labels, and adopts nothing. The two blades are described plainly ("cut off at a depth", "rounded off at the cell's own distance from the top point"). The fitting-the-size question is marked as the reviewer's research question, not a pick. Leaving the blade unbuilt until a test is in sight is consistent with W-040 and W-031, provided results that compare three drawings say so beside them, which the pick requires.

- **L2, mostly closed.** RESULTS has a "Committed state and errata" section. The TC header `touches` lists both test files, and the test comment is corrected. What remains is R1.

**New items (low; the owner closes them, no recheck):**

- **R1.** RESULTS ("Not re-pinned (per the head's instruction)", and "`repin-candidate-errata.patch` restores them and is not applied") and TC-025 (the Errata bullet "it is not applied" and the Verification boundary "(…, not applied)") were written before the head applied that patch in `fe6492f`. The committed pins are the patch's values, and the suites are at 19 and 1. **Change:** say the head applied it in `fe6492f`. This is the same class of slip as L2.
- **R2.** The line for Will says the older summaries that still speak of three "now carry a dated note". Only `wedges` does; the other five carry none, as TC-025 itself records. **Change:** "one of them now carries a dated note; the others are listed in the change record", or drop the clause.
- **R3 (cosmetic, for the head).** Pick reason (c) says #81 found "that the corpus cannot supply the population test at all". #81's result is about the corpus it counted, and its conclusion is a drafted pick. **Change:** "on the corpus counted".

**Not rechecked:**

- the research-contract refresh (#83);
- `check_all.py` as a whole at `fe6492f` (the two suites and the register checks above stand in for its register lanes);
- the Lean module, which is unchanged since `7bd9dfc`.
