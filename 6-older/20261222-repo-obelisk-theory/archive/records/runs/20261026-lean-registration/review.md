# Review: WeekFacts registration and #31 T3 in Lean (tracker #33)

```text
tracker: #33      reviewer: starscream      owner: alpha-trion      lead: Obelisk head session
reviewed commit: 0e1140e (branch claude/obelisk-head-handover-a8d468, parent 1ea4291)
worktree: .claude/worktrees/obelisk-head-handover-a8d468; theory/ and records/runs/20261026-lean-registration/
  were clean against 0e1140e when I built. I edited nothing except this file and did not commit.
verdict: PASS WITH CHANGES (6 findings: 1 required, 2 recommended, 3 advisory)
```

## Verdict in one paragraph

The Lean is sound. The build is green, the axiom report is clean, nothing is weakened and nothing is adopted. The theorems say what the run record says they say. The one required change is in the bookkeeping that was the point of the run: the repository's own proof-structure checker (`.github/scripts/check_proofs.py`) fails on 0e1140e, and both failures come from the new `week-facts` entry. The rest are wording points about how much of #31 T3 the Lean actually checks, and about the non-vacuity evidence offered. I closed the non-vacuity point myself (see check 4).

## What I reproduced

1. **Build.** From `theory/proofs/lean`, with `export PATH="$HOME/.elan/bin:$PATH"`, I ran `lake build Obelisk.WeekFacts`. It ended with `Build completed successfully (8936 jobs).`, and the only warnings were the existing Cells.lean deprecations. Lake can reuse an olean, so I also re-elaborated the source with `lake env lean Obelisk/WeekFacts.lean`: exit 0, no messages, 24 s. The default `lake build` still ends with `Build completed successfully (8932 jobs).` I did not rerun the full `reproduce.sh`. No other Lean file changed in this commit.
2. **Axioms.** `lake env lean check/WeekFactsAxioms.lean` exited 0 and printed 62 lines. Every line reads `depends on axioms: [propext, Classical.choice, Quot.sound]`. Ignoring the declaration names, my output is identical to `week-facts-axioms-report.txt`. The 62 names in the check file are exactly the 62 top-level declarations in the module (def 12, lemma 10, theorem 40), so nothing escapes the report.
3. **Diff hygiene.** `git diff 0e1140e^ 0e1140e -- theory/proofs/lean` adds no `sorry`, `admit` or `axiom`. It removes only three docstring/comment lines: the header item 2 sentence and two lines of the `straightDown_of_vertical` docstring. No statement or hypothesis of an existing declaration changed. All other changes are additions.
4. **Non-vacuity, done properly.** The owner's `nonvacuity-check.lean` compiles (exit 0). It shows `NeighbourSeparates` only for the sweep, where the hypothesis's premise `q ∉ cone ∪ W p` never fires, so it holds vacuously. That does not show the ⇒ theorem has content: if `NeighbourSeparates` could only ever hold vacuously, it would imply `ContainsTargets` by itself, and `containsTargets_of_neverRaises` would never use `NeverRaises`. So I wrote a toy instance (session scratchpad, `NonVacuous.lean`, not in the repo). Its admissible cells are pa = (0,3) and pb = (0,4). Its only move sends pa to pc = (0,5). Its regions are W pc = the closed unit ball about pc, and ∅ for every other cell. In it, `NeighbourSeparates` holds with its premise met (neighbour pb), `ContainsTargets` fails, and the library theorem yields `¬ NeverRaises`. It compiles with exit 0, and `#print axioms` gives the kernel three only. The general theorem is therefore not vacuous. The toy is not a drawing and says nothing about the tent or the sector.
5. **Claim-map consistency.** `claim-map.json` parses. All 45 named declarations exist in the module with the kinds recorded. The 17 omitted names are helpers, the same pattern as CellRules (69 of 155). The inventory `{def 12, lemma 10, theorem 40}` passes the checker's own count. The 45 names in `CLAIM-MAP.md` match the JSON list in the same order.
6. **The repository checker** (`python3 .github/scripts/check_proofs.py`), run on clean `git archive` exports of both trees:
   - parent 1ea4291: FAIL, 5 errors. WeekFacts was unlisted and had no inventory entry. This is the debt that the #23 review's finding 6 recorded.
   - 0e1140e: FAIL, 2 errors. `Unknown claim status: week-facts` and `CLAIM-MAP.md does not carry claim week-facts`.
   `claims_register.py check` prints the same pre-existing complaints on both trees (stale CLAIMS.jsonl, missing indexes outside the tree). That is not a regression.

## Findings, ranked

**F1 (required). The registration fails the repository's proof-structure check.** `check_proofs.py` has a closed vocabulary, `ALLOWED_STATUS = {proved, conditional, candidate_not_selected, hypothesis_not_asserted, absent, encoding_limit}`. The entry's status string "candidate-rule facts, proof status only; no drawing rule selected; nothing adopted" is not in it. The checker also requires each claim's JSON `summary` to appear verbatim in `CLAIM-MAP.md`. The `## week-facts` paragraph is a reworded version of the JSON summary, so it does not appear. RESULTS §1 justifies the free-text status with "Every other claim uses `"status": "proved"`". That premise is false: the map already uses five of the six allowed values (e.g. `cylinder-candidate` is `candidate_not_selected`, `exterior-links` is `conditional`, `header-status` is `encoding_limit`). `theory/PROOFS.md` line 9 does key on the value: "Every declaration that claim-map.json marks `proved` compiled". With a free-text status the 45 declarations fall outside that sentence. **Change:** use an allowed value. The brief named CellRules as the pattern, and CellRules is also candidate-rule material with no rule selected, so `proved` fits, with the candidate-rule wording kept in the summary. Then make `CLAIM-MAP.md` carry the JSON summary verbatim, or copy the md paragraph into the JSON. Rerun `check_proofs.py` until it reports no errors. Also correct the RESULTS sentence about "every other claim". (`theory/claims-bindings.json` has a `cell-rules` entry and no `week-facts` entry. RESULTS says it left this out of scope. The lead should decide whether the pattern requires one.)

**F2 (recommended). Say plainly how much of T3's (⇒) the Lean checks.** `NeighbourSeparates` is not "facts 1–3 combined". It is the conclusion T3 draws from them: a specific admissible neighbour exists that covers p and misses a positive-volume piece of W(q). That conclusion is the existence step, the λ → 1 limit with a separating ball, plus the volume-near-the-cell argument. In Lean that step is a hypothesis. Lean checks only the last paragraph of T3's proof, the comparison of {o, p} with {o, q} via `measure_union'`. RESULTS and the JSON assumption line do say "implied by them, not proved from them", so this is a disclosure-wording point, not a false claim. Two places read as larger than the result: the summary phrase "(#31 T3's facts 1–3, combined into one explicit hypothesis)" in both claim-map files, and the commit title "equivalence stated in general form". **Suggested wording:** "with the separation step of T3's argument (which T3 derives from its facts 1–3 for each drawing) taken as an explicit hypothesis; Lean checks the volume comparison that follows from it". PACKET §4 item 5 also asked for instances for `shadowCl`, `sectorCl` and the sweep. Only the sweep's set-form instance exists, and it is trivial. That gap is disclosed correctly.

**F3 (recommended). The file named "nonvacuity-check" does not establish non-vacuity of the general theorem.** See check 4 above. Its two examples are correct, and RESULTS describes them accurately ("holds, vacuously"). But a reader will take the file name to mean the ⇒ theorem was shown to have content, and the file does not show that. My toy instance does. The owner may add an equivalent non-vacuous instance to the run folder, or rename and re-describe the file. The theorem itself is fine either way.

**F4 (advisory). The sweep sentence in the claim map is slightly off.** The "Not proved in Lean" assumption line, and the md, say Lean does not prove that "the tent, the sector or the sweep" satisfies `NeighbourSeparates`. For the sweep, the owner's scratch file proves it in three lines, vacuously. It is accurate to say that the module does not state it. Suggested: "not proved for the tent or the sector; for the sweep it holds vacuously (scratch check, not in the module) because its set form holds outright". The triviality of the sweep instance is disclosed in all four places (module §7 header, docstring of `sweep_neverRaises_down`, RESULTS, both claim-map files).

**F5 (advisory). The distinct-places point is present, but its consequence is overstated.** Brief item (2): the hypothesis is in the Lean definitions. Configurations are `Set Point`, so they cannot represent two cells at one place, and `NeverRaises` additionally requires `p ∉ Y` and `q ∉ Y`. It is stated in RESULTS ("Encoding choices"), in the JSON assumption line and in the md ("cells sit at distinct places"). The restriction weakens `NeverRaises`, which makes the ⇒ theorem stronger, so it is the conservative direction. RESULTS' claim that with `p ∈ Y` allowed "the volume form would yield the set form directly ... (take Y = {p})" goes too far. Y = {p} gives only `volume (W q \ (cone ∪ W p)) = 0` (when finite). Concluding `q ∈ cone ∪ W p` still needs facts 2–3 (positive volume of W(q) next to q, outside the closed set). What co-location would remove is fact 1, the covering neighbour, not the whole argument. Suggested: "would make the covering neighbour unnecessary". The claim map does not repeat the overstatement.

**F6 (advisory). The volume-versus-gap identification holds; one note.** `NeverRaises` compares ENNReal volumes of `unionRule W`. The repository's gap is `gapOf Dr X = (volume (drawn Dr X)).toReal − π/3` (Interior.lean:966). These agree in order when the volumes are finite, as disclosed. For the tent and the sector, `drawn` equals `unionRule` by `drawn_shadow_eq_unionRule` and `drawn_sector_eq`. A future instance for an unbounded W would need finiteness: `toReal ⊤ = 0` would make the gap reading wrong there. None of the three drawings is unbounded within the slab, so this is a note only.

## Brief checks answered

- (1) The Lean statement against T3's prose. `neverRaises_iff_containsTargets` is T3's Consequence (d), the abstract form, with T3's "Setting" encoded faithfully: move type M, volume form over every configuration, set form `M p ⊆ cone ∪ W p`. `straightDown_iff_vertical` is Consequence (a), abstract. The difference is F2: the separation step is assumed, not derived. The general theorem is non-vacuous (check 4, my instance, not the owner's).
- (2) Distinct places: present in Lean and stated in RESULTS and both claim-map files. Its consequence is overstated in RESULTS only (F5).
- (3) `NeighbourSeparates` is nowhere presented as proved for the tent or the sector. I grepped every added line. The sweep's triviality is disclosed. The wording nit is F4.
- (4) Declaration count, names, kinds and assumptions are accurate. The status string breaks `check_proofs.py`, and `PROOFS.md` keys on `proved` (F1).
- (5) The three docstring/comment changes are wording only. They replace "the converse is conjectured" with a pointer to #31 T3 (prose, reviewed pass with changes in `records/runs/20261026-research-packet-review/review.md`, not adopted) and to §7. No Lean statement is touched.
- Approval and adoption: nothing is presented as adopted or Will-approved. W-031 is quoted correctly as keeping the drawing rule unselected. Application leakage: none. The module imports only `Obelisk.CellRules`.

## What I did not check

- I did not rerun the full `theory/proofs/reproduce.sh` or its other 13 build steps. No other Lean file changed. I built the WeekFacts target and the default target only. I did not verify the sha256 values of the three logs.
- I did not attempt `NeighbourSeparates` for the tent or the sector. I did not check T3's prose facts 1–3 beyond reading them. The 2026-10-26 review covered them.
- I did not run `python -m pytest package/tests` or `.github/scripts/test_check_proofs.py`: pytest is not installed for the system python3, and the package changes in this worktree are not part of #33.
- I did not judge whether `proved` or `candidate_not_selected` is the right status. That is the lead's call under F1.

REVIEW: pass with changes (6 findings)

## Recheck, 2026-10-26 (tracker #33)

```text
rechecked: branch tip 785490f (the owner's errata commit) against e91d0af (my review committed).
scope: only what #33 changed in e91d0af..785490f: WeekFacts.lean (comments/docstrings),
  claim-map.json, CLAIM-MAP.md, and the run folder (RESULTS.md, errata-applied.md,
  check-proofs-output.txt, nonvacuity-check.lean/-output.txt, week-facts-axioms-report-errata.txt).
  The rest of the range (#34, #35, #36, #5) is other work and was not reviewed.
  theory/proofs/lean was clean against HEAD when I built. Uncommitted theory/CLAIMS.jsonl in the
  worktree is not #33's, and I did not use it (the checker runs below were on a clean git archive of 785490f).
recheck verdict: PASS WITH CHANGES (2 findings: R1 required, R2 advisory). All of F1–F6 are resolved.
```

### What I reran

- **Comments-only claim.** I stripped comments from `WeekFacts.lean` at 0e1140e and at 785490f using the checker's own `strip_lean_comments`, which also removes `/-- -/` and `/-! -/`, and dropped blank lines. Both results are identical (367 code lines). `check/WeekFactsAxioms.lean` is unchanged since 0e1140e. The owner's claim holds: no statement, hypothesis or proof changed.
- **Build.** `lake build Obelisk.WeekFacts` ends with `Build completed successfully (8936 jobs).` Re-elaborating with `lake env lean Obelisk/WeekFacts.lean` exits 0 with no messages. `lake env lean check/WeekFactsAxioms.lean` exits 0 and prints 62 lines, none naming anything beyond `propext, Classical.choice, Quot.sound`. It is byte-identical to `week-facts-axioms-report-errata.txt`. There is no `sorry`, `admit` or `axiom` in the module or in the non-vacuity file.
- **Non-vacuity file.** `lake env lean records/runs/20261026-lean-registration/nonvacuity-check.lean` exits 0. `ReviewInstance.raises` and `ReviewInstance.sep_nonvacuous` both report the kernel three. Part B is my instance, and it still derives `¬ NeverRaises` from the library theorem `containsTargets_of_neverRaises`. `review-nonvacuous-instance.lean` is kept alongside it.
- **`check_proofs.py`.** PASS on a clean `git archive` of 785490f, and PASS in the worktree. The owner says the parent's five errors all came from WeekFacts being unregistered. That is correct. The five were: unlisted files, the manifest/added-files mismatch, two missing inventory entries, and "Obelisk.lean does not import WeekFacts". The last clears because the checker skips the root-import test for a file listed in `added_files` and instead requires `lake build Obelisk.WeekFacts` in `reproduce.sh`, which is present.

### F1–F6

| finding | status | note |
|---|---|---|
| F1 status / verbatim summary | **resolved** | Status is `proved`, matching the CellRules pattern, and the candidate-rule wording is kept in the summary ("none is selected and nothing is adopted"). The JSON summary is carried verbatim in the md (the checker passes). RESULTS corrects the "every other claim" sentence. |
| F2 scope of the ⇒ check | **resolved** | The WeekFacts header item 7, the §7 comment, the `NeighbourSeparates` docstring, the claim-map summary and assumption line, and RESULTS now say the separation step is a hypothesis that T3 derives from facts 1–3, and that Lean checks the volume comparison. One leftover comment is R2. |
| F3 non-vacuity | **resolved** | Part A is labelled vacuous. Part B is the non-vacuous instance, labelled a toy and not a drawing. |
| F4 sweep wording | **resolved** | "not proved for the tent or the sector; for the sweep … holds vacuously (not stated in the module)", in the summary, the assumption line, the header and §7. |
| F5 distinct places | **resolved** | RESULTS now says co-location would make only fact 1 unnecessary, and that the restriction is the conservative direction. |
| F6 volume vs gap | **resolved** | A finiteness note is in the claim map (JSON and md), the §7 comment and RESULTS. It cites `gapOf` correctly and states the `drawn_sector_eq` slab condition. |

### New findings

**R1 (required). `claims_register.py check` requires a `week-facts` entry in `theory/claims-bindings.json`. This is a checker requirement, not a convention.** `.github/scripts/claims_register.py` lines 880–884 loop over every claim-map id and emit `claim-map id <id> has no row binding and no stated reason` when `bindings["claim_map"]` has no entry for it. On clean archives, the parent 1ea4291 gives 3 lines of output and no such error. Both 0e1140e and 785490f add exactly this error for `week-facts`. The other lines (two `../experiments/register/... missing index` and "CLAIMS.jsonl is stale") were there before. **Correction to my first pass:** check 6 above said the `claims_register.py check` output was the same on both trees and "not a regression". I compared only the last three lines and missed the new first line. The registration introduced a second checker failure, and I did not report it then. The fix follows the pattern: `cell-rules` has `{"bound_to": [], "status": "unapproved", "note": "… Proof and registration only; no drawing rule is selected and no carrier adoption of any definition is asserted (…RESULTS.md)."}`. A `week-facts` entry of the same form adopts nothing and clears the error. An entry with a stated `reason` (as `e7a-gap-distance` and three others have) would also satisfy the checker. Regenerating `theory/CLAIMS.jsonl` with `claims_register.py build` is a theory-of-record write. It was already stale before #33, so the lead should decide whether it happens in this merge. The bindings file sits under `theory/` and the owner left it out of the brief, so the lead should decide who writes it.

**R2 (advisory). One old phrase remains in `check/WeekFactsAxioms.lean` line 59.** The comment still says "with #31's facts 1-3 as one explicit hypothesis (NeighbourSeparates)". F2 asked for that wording to change, and it was changed everywhere else. It is only a comment in the axiom check file. Suggested replacement: "with T3's separation step as one explicit hypothesis (NeighbourSeparates)".

### Not checked in the recheck

I did not rerun the full `reproduce.sh`, which is not needed because the code is identical. I did not check the parts of `e91d0af..785490f` that belong to other tracker issues. I did not run `claims_register.py build`, because it writes `theory/CLAIMS.jsonl`.

REVIEW (recheck): pass with changes (2 findings)
