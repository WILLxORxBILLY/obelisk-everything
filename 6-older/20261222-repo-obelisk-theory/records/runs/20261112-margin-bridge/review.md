*Earlier hold, now lifted: on 2026-11-12 this review was held because the folder had no commit and the Lean file sat outside the Lean project. Both are fixed in `d9e28ae4`: the work is committed, and `Obelisk.MarginFacts` is a module of the project with its own axiom report.*

# Review: margin bridge and Boundary-Cone intake (tracker #196, tracker #194)

Agent-written (starscream, independent reviewer), 2026-11-12. tracker #196, tracker #194.

**Commit reviewed:** `d9e28ae4` on branch `claude/session-e13cf057-20261111`. `git diff d9e28ae4` is empty for every reviewed path (`records/runs/20261112-margin-bridge`, `records/runs/20261112-boundary-cone-intake`, `research/handoffs/boundary-cone-dynamics-20261112`, `theory/proofs`, `.github`), so the working-tree files I read are the committed bytes. Later commits on this branch are not part of this review.

## Verdict

**Pass with changes (9 findings, none blocking).** The Lean module passes all my criteria. Every saved output reproduces. Every number in the three "Findings first" sections matches a saved output or is attributed to the independent check. The check's ten findings were applied, with two small omissions. What remains: provenance and wording. Several numbers rest on the checker's probe scripts, which are not in the repository. One first-pass sentence still says Will's statements are explained by the model, although the second pass partly overturns that. A few smaller sentences say more than their output shows. Nothing is presented as adopted or as a ruling.

## What I reran

- **Lean** (from `theory/proofs/lean/`, `PATH="$HOME/.elan/bin:$PATH"`; nothing was fetched):
  - `lake build Obelisk.MarginFacts` exits 0 ("Build completed successfully (8926 jobs)").
  - `lake env lean Obelisk/MarginFacts.lean` (the source elaborated directly, not from the cache) exits 0 with no errors.
  - `lake build` (the default root) succeeds; the only warnings are two deprecation warnings in `Cells.lean`, which this commit does not touch.
  - `lake env lean check/MarginFactsAxioms.lean` exits 0 with 53 lines: 39 say `[propext, Classical.choice, Quot.sound]` and 14 auxiliaries say `[propext]`. Nothing else appears.
  - `grep sorry|admit|^axiom` on the module and its check file finds nothing.
  - `Obelisk.lean` does not import `MarginFacts`.
  - `OUT_OF_ROOT_MODULES` grows from 69 to 70 entries.
  - `python3 .github/scripts/check_proofs.py` prints PASS and exits 0.
  - No existing `.lean` file changed (`git show --stat`: only the two new files under `theory/proofs/lean/`). The run-folder copy differs from the module only in the header paragraph, the pointer on line 1 and the dropped `#print axioms` lines (`diff`), as the module's header says.
- **Statements against the prose.** `s1_exists_iff` is (∃ ρ e, `RestA` …) ↔ a ≤ margin, under k > 0, λ > 0, γ > 1 and a ≥ 0. `s2_chain` is the chain rhoDiv a ≤ rhoDiv a′ ≤ rhoLit a′ ≤ rhoLit a, and the same for e. `s3_attacked_lit_returns` holds at k = 1, λ = 3/4, γ = 3, for 0 ≤ a ≤ 1/4 and any given `IsRun` of the unattacked system started at the attacked lit state. `restA_iff_repo` ties `RestA` to `plainRate` and `answer`, so the definitions are not free-floating. The record's line "proved: resting-state statements; not proved: the dynamics under attack" is accurate (one nuance in finding 5).
- **Counts in the registry notes.** 8 `def` and 29 `theorem` give 37 written declarations, plus 16 auxiliaries for 53, which matches the inventory entry `{"def": 8, "theorem": 29}`. There are 70 out-of-root modules. `reproduce.sh` has 94 lines beginning `lake env lean check/`, 93 before the commit. All are as stated. (The earlier twenty-eighth note's "92" is not this commit's.)
- **Python, rerun with `package/.venv/bin/python -I -B -u`** into my scratchpad. `margin_test`, `pass2_tests`, `pass2b_cone`, `pass3_local` and `patch_scan` are byte-identical to the saved `.out` files. `cone_rerun` differs only in the wall-clock `sec` column.
- **One check probe, rerun.** `dyn1.py`, from the checker's scratchpad, run against `pass2_tests.py`. It reproduces the counterexamples to the immunity condition: γ = 4.05 and 4.2 at κ = 3, and γ = 3.2 at κ = 2, all TIPPED at every intensity and hold time.
- **Adversarial case, by hand.** At γ = 4.2, κ = 3 the attacked limit is share 1/4 and sending 0.2. Both lie below the unattacked divide (0.2535, 0.2546), so the patch must go silent on release. At γ = 4.3 the attacked limit (0.25, 0.3) is above the divide (0.2466, 0.2455). This agrees with the corrected boundary "between 4.2 and 4.3".
- **Pin.** `shasum -a 256 -c CHECKSUMS.sha256` passes for all 11 files. It passes both in the pinned folder and against the original folder in `~/Downloads`.
- **Hygiene.** I scanned the commit's added lines for credentials (none). The private paths in it are the MacBook's `/Users/wrm/...` paths inside the pinned sources (disclosed in `PROVENANCE.md`) and this machine's scratchpad paths in `check.md`.

## Findings, most serious first

**1. Numbers from the check's own probes are stated without a retained source, and some carry no attribution.** (RESULTS-2.md findings 3, 6 and 7, and the limits table.)

- *Where:*
  - Finding 6: "From about 7.5 to 8.75 a dark stretch and a lit stretch sit side by side and stay." The note credits the check only with "the band's lower end". This session ran 8, 8.5 and 9, so the upper end, 8.75, is also the check's.
  - Finding 6: "No lit state at gain 7.25 or below." The check tried only 7.0 and 7.25.
  - Finding 6: "On 36 cells with the same loss per unit length it holds at 8.75 only." There is no attribution in the sentence.
  - Finding 3: "the true boundary lies between γ = 4.2 and 4.3 at κ = 3".
  - Finding 7, and the limits table: "in a band of gains that narrows as the lattice is refined".
- *What is wrong:* the scripts behind these numbers (`exact.py`, `dyn1.py` to `dyn4.py`, with `dyn2.out` and `dyn3.out`) exist only in a temporary scratchpad (`/private/tmp/claude-501/.../scratchpad/check/probes/`). `check.md` lists them, but RESULTS-2.md never says they are outside the repository. Its "How to reproduce" section covers none of them. The sentence that carries most weight rests on one refinement step, which is in `dyn3.out` and nowhere in the repository. That run's grid at 36 cells was 7.0, 7.5, 8.0, 8.25, 8.5, 8.75, 9.0 and 9.5. At 9.0 it printed "FRONT STAYS (0 dark)": not healed after 3000, but with nothing dark. That case is unresolved, and "8.75 only" hides it. Separately, "What this does not establish" still says the regime changes were located "on a coarse grid (8, 8.5, 9)", which contradicts the 0.25-step band now quoted.
- *Change required:* either copy the six probe scripts and their outputs into the run folder (they still exist; `dyn1.py` reran cleanly for me) and add them to "How to reproduce", or mark every such number in place as "the check's probe, not kept in the repository". Reword the 36-cell sentence: "among gains 7 to 9.5, only 8.75 left a lasting dark stretch; at 9.0 the run had not settled". Write "narrows" as "narrowed in the one refinement tried". Fix the "coarse grid" bullet.

**2. A first-pass sentence still presents Will's statements as explained by the model, although the second pass partly overturns it.** (RESULTS.md, "What is new here and what is not".)

- *Where:* "What this record adds is the identification: … that Will's three statements are what effort does when it follows that quantity".
- *What is wrong:* the sentence is unqualified, and nothing marks it in place. RESULTS-2.md findings 5 and 7 say that on the cone lattice with sharp casting the wedge statement fails, and that it is only compatible with the lattice under one agent-chosen loss encoding, in a narrow band. The page's header warns about one overturned argument, but this sentence goes further than that argument did. It says his typed statements, which the ledger records as statements and not rulings, are what the model does. That claims more for his words, in the model's favour, than their standing allows.
- *Change required:* mark it in place, for example: "for one patch and under the agent's allocation hypothesis, effort that follows the margin behaves as his three statements describe; on the cone lattice this fails for the first statement (RESULTS-2.md, finding 5)".

**3. Stale "not done" lines in RESULTS.md now contradict RESULTS-2.md.**

- *Where:* "Nothing is proved in Lean. Findings 1 and 2 … that was not attempted." Also the STATUS line: "not run: independent review; Lean proofs of findings 1 and 2".
- *What is wrong:* the resting-state halves of findings 1 and 2 are now proved (`s1_exists_iff`, `s2_chain`, `s3_attacked_lit_returns`), and the page has no in-place mark saying so.
- *Change required:* add a dated in-place note pointing to RESULTS-2.md finding 1. Be exact that the dynamics under attack remain unproved.

**4. Two first-pass sentences say more than their output shows.** (RESULTS.md.)

- (a) Finding 2's heading: "above it, it wins for good". That holds only for an attack long enough to outlast the place. Finding 5 of the same page shows the long stall just above m, and T3 tips only with enough intensity times time. *Suggested:* "above it, an attack held long enough wins for good".
- (b) Finding 6: "Unattacked, the lit state is undisturbed by the added term." The lit state stays a resting state. But `margin_test.out` T4 shows recovery from a 2 per cent knock slowed by orders of magnitude: off by 1.1e-15 at t > 200 without the term, against 7.2e-08 to 5.1e-05 with it. *Suggested:* "the lit state is still a resting state; return to it after a small knock is much slower".

**5. A Lean nuance missing from RESULTS-2.md finding 1.**

- *Where:* "a patch resting under any attack up to the margin climbs back to the lit state once the attack stops (`s3_attacked_lit_returns`)".
- *What is wrong:* the theorem is about any given run, `IsRun`; the module does not prove that a run exists. `lean-RESULTS.md` line 135 says so, but the finding does not. The check's small Lean point was not applied either: that existence is recorded elsewhere (C-060 item 8, C-063 item 6) and is missing only in `CoupledMemory`.
- *Suggested:* add "for any run of the unattacked system started there (existence of runs is recorded in C-060 and C-063, not proved in this module)".

**6. One of the check's ten findings was not applied in full.**

- (a) Check finding 9: "it moves most under a small push" (p = 0.7, the low end) still stands unqualified in RESULTS-2.md finding 5. `pass2_tests.out` gives the largest value at cell 3 (0.371), against 0.357 at cell 0. *Suggested:* "the low end moves more under a small push (0.36 to 0.37 against 0.26 at the other end)".
- (b) Also from check finding 9: the truncated output labels are not flagged anywhere a reader of the `.out` files would see. "wear 0.2" in `pass2_tests.out` means 0.25, and "gain 9.2" and "9.8" in `pass3_local.out` mean 9.25 and 9.75. *Suggested:* one line under "How to reproduce".

Everything else from `check.md` was applied as asked and not softened: findings 1 to 5, 7 and 8, the rest of 9, and 10. I checked each against the current text. Turn 8 is used only for loss growing with distance out. The weakened hearing is credited to the session. Mapping "how far out" to i − j is also the session's own identification, which the record covers by calling the lattice "an agent construction".

**7. Intake RESULTS.md (tracker #194), finding 2, is slightly too clean.**

- *Where:* "Below the band both casts stay on and nothing moves (deadlock). Above it both casts die (collapse)."
- *What is wrong:* `patch_scan.out` shows something different at low opposer return. At return 0.9, erosion 12 to 30 is deadlock, not collapse. At return 0.8 nothing cycles, and at erosion 30 the result is opposition off (L). Every other number in that RESULTS.md matches the saved outputs: 30 of 247, 18 of 247, the bands, periods 0.55, 0.54 and 0.53, swings 1.575, 1.491 and 1.446, the cone table, net 0.04 to 0.17, and the eigenvalues 3.45 ± 10.98i. Finding 4's reading of Part 4's table, which gives no period without the bias term, is accurate.
- *Suggested:* "mostly collapse above it; at the lowest returns, deadlock or opposition switched off".

**8. PROVENANCE.md's "three are his own words" is a little strong.**

- *Where:* "three are his own words of 2026-11-12".
- *What is wrong:* Part 4's three rows paraphrase his turns 41 to 44. I checked the transcript: "ceremonious surrender" is his, in turn 44. But the rows add the package's own terms ("adjacent margins", "plastic ground", "Silent Decoupling"). The equations' authorship is already handled correctly ("the equations attached to all six are the agent's").
- *Suggested:* "three paraphrase his own words of 2026-11-12 (turns 41 to 44)".

**9. Hygiene: a stray cache inside the pinned folder.**

- *Where:* `research/handoffs/boundary-cone-dynamics-20261112/__pycache__/obelisk_testbed_v2.cpython-312.pyc`, dated 15:17.
- *What is wrong:* it is not in the commit (`.gitignore` excludes it), but it sits inside a folder whose provenance says "the copies are not to be edited" and "eleven files". The intake's "How to reproduce" lines omit `-B`, so every rerun writes into the pinned folder.
- *Suggested:* add `-B` to both reproduce lines. Removing the cache file is a deletion, which is for the lead to clear with Will under the rules.

Two stale lines will fall due with this review: RESULTS-2.md's STATUS, and the limits-table row "The project's reviewer holds its review until the folder is committed". The owner updates those.

## Standing (question 4), in short

Nothing is presented as adopted, approved or as a ruling. The ledger rows are quoted faithfully. Turn 8 is used only for what it says. The allocation rule and the shortfall response are written as hypotheses with tests (RESULTS.md, "does not establish", and finding 6). Known results are credited: the fold, critical slowing down, Ritchie and Sieber, the rheobase "analogous, different in kind", and lattice pinning "recalled, not checked". The one claim of novelty is finding 4, which `SOURCES.md` also reports as not found. The Lean header keeps the opposing cast as an agent construction, says activation is not used, and names no application motive. The one overreach on standing is finding 2 above.

## What I did not check

- No source itself: no network, no reading of the papers. I compared the record's source sentences with `SOURCES.md` only. I did not check the skyfire conduct lapses recorded there, which are for the lead.
- I did not rerun `exact.py`, `dyn2.py`, `dyn3.py` or `dyn4.py`. I read `dyn2.out` and `dyn3.out` and reran only `dyn1.py`.
- No refinement beyond 36 cells, and no finer gain grids.
- C-042, C-054, C-058, C-062 and C-067 in substance. The model match to `coneSys` is the check's; I did not redo it.
- Part 4 of the package beyond its rulings table and its results table. Parts 1 to 3 and the package's other scripts were not read.
- `reproduce.sh` end to end. Only the new lines and their counts were checked.
- The tracker itself; the lead keeps it.

REVIEW: pass with changes (9 findings)

---

# Recheck of b5e5641c (tracker #196, tracker #194)

Agent-written (starscream, independent reviewer), 2026-11-12. tracker #196, tracker #194.

**Commit rechecked:** `b5e5641c`, against `d9e28ae4`, for `records/runs/20261112-margin-bridge`, `records/runs/20261112-boundary-cone-intake` and `research/handoffs/boundary-cone-dynamics-20261112`. `git diff b5e5641c` is empty for those paths, and `b5e5641c..d1bb5b58` does not touch them, so the files I read are the committed bytes. Only what changed was rechecked.

## Verdict

**Pass with changes (7 open, none blocking).** Eight of the nine findings are closed. Finding 1 is closed except for one phrase in the limits table. The probes run from the repository as stated and their outputs match. The new source sentences mostly stay within `SOURCES-2.md`. But the "sources" section of RESULTS-2.md was only half updated, and it now contradicts itself, the limits table and the STATUS line. A few caveats that `SOURCES-2.md` attaches were dropped.

## The nine findings

1. **Not closed (one phrase left).** Attributions, the probes in `check-probes/`, the reproduce lines, the 36-cell sentence (RESULTS-2.md line 24), "narrowed in the one refinement tried" (lines 24 and 26) and the grid bullet (line 55) are all fixed. The limits table still says "a band of gains that narrows on refinement" (line 46). My finding named the limits table.
2. **Closed with a note.** RESULTS.md line 49: "*Qualified 2026-11-12 after review: … His statements are recorded as statements, not as what the model does.*" The original clause still stands just before this qualifier. That is acceptable as an in-place mark.
3. **Closed.** RESULTS.md line 65 ("*Overtaken 2026-11-12: … the dynamics under attack are still not proved.*") and the STATUS line. The page header (line 3) still says "Not independently reviewed": see new finding 5.
4. **Closed.** (a) Line 16: "above it, an attack held long enough wins for good". (b) Line 20: "still a resting state … return to it after a small knock is much slower (off by 7e-8 to 5e-5 at t > 200, against 1e-15 without the term)". This matches `margin_test.out` T4.
5. **Closed.** RESULTS-2.md line 11: "for any run of the unattacked system started there; that runs exist is recorded in C-060 item 8 and C-063 item 6 and is not proved in this module".
6. **Closed.** (a) Line 19: "0.36 to 0.37 per unit against 0.26 at the well-lit end". This matches `pass2_tests.out` line 78 (0.357 to 0.371 at the low end, 0.257 at the other). (b) Line 73 explains the cut-off labels.
7. **Closed.** Intake RESULTS.md line 8: "Above it both casts mostly die (collapse); at the lowest opposer returns (0.8, 0.9) it is deadlock instead, or opposition switched off at the strongest erosion." This matches `patch_scan.out` lines 17 to 18 and 39 to 40.
8. **Closed.** PROVENANCE.md line 13: "three paraphrase his own words of 2026-11-12 (turns 41 to 44), adding the package's own terms".
9. **Closed with a note.** `-B` is in both intake reproduce lines. The stray `__pycache__` is no longer in the pinned folder (`ls`, and `git status --ignored` is empty). All 11 checksums still pass. No record says who removed the file, or whether the removal was cleared with Will as the rules ask for deletions. That is for the lead to record.

## New findings in b5e5641c, most serious first

**N1. The sources section of RESULTS-2.md was half updated and now contradicts itself.**

- *Where:* RESULTS-2.md lines 30 to 37.
- *What is wrong:* line 32 was corrected, but the bullets after it still carry the first pass:
  - Line 30 says "The full account is `SOURCES.md`" and does not name `SOURCES-2.md`.
  - Line 34, "Sootla and co-authors prove a shape for the set of switching pulses, not a threshold", contradicts line 32. Line 32 says arXiv:1409.6150, Proposition 2, gives a threshold.
  - Line 36, Riker "verified second-hand in different words", contradicts `SOURCES-2.md` row 7 and RESULTS.md line 91: his own words were read in the book.
  - Line 37, "Not reached in full: Scheffer et al. 2009, Miller and Krosnick 2004 (abstract and secondary accounts only …), Meyer and Staggenborg 1996, Shoval et al. 2010, Riker 1996", contradicts the limits table (line 47), the STATUS line and `SOURCES-2.md`, which read all five.
  - Line 35 gives only half of the corrected Agastya and McAfee reading that RESULTS.md line 30 now carries.
- *Change:* add a dated in-place mark on lines 34 to 37, or rewrite them against `SOURCES-2.md`, and point line 30 to both pages.

**N2. "All but one read in full or in substance" says more than SOURCES-2.md does.**

- *Where:* RESULTS-2.md line 47 and the STATUS line ("sources read in full (SOURCES-2.md, one not reached)"). The SOURCES.md note also says Hillygus and Shields is read "in full or in substance".
- *What is wrong:* `SOURCES-2.md` itself leaves several sources short of full text:
  - Erneux and Nicolis 1993 not opened, and Keener 1987 at abstract only (row 14).
  - Weiss, Lapicque, Geddes and Irnich not opened (row 13).
  - Shoval's supplementary information not read (row 1).
  - Mori 2008's later sections not read (row 3).
  - Hillygus and Shields read for chapter 1, pp. 2 to 4 only, from page images (row 9).
  - Di Gregorio read for sections 1 to 4 and 7 only (row 13).
  - Noelle-Neumann was never opened. The second half of Dakos et al. is still unread (`SOURCES.md`, line 63).
- *Change:* "all but one of the sources the first pass could not reach", and drop "read in full" from the STATUS line.

**N3. Caveats that SOURCES-2.md attaches were dropped.**

- The saddle-node bottleneck as the source of the one-over-square-root time is "recalled, Strogatz" in `SOURCES-2.md` (finding 5, row 12). It is stated flat in RESULTS.md line 49 and RESULTS-2.md line 32.
- Riker's wording was read "from page images … transcribed by eye and should be checked once" (`SOURCES-2.md`, the reading-method paragraph and row 7). RESULTS.md line 91 says "Settled". It keeps "page images" but drops the check-once caveat.
- Fáth's band of width 1/√(1+4D) is for a piecewise-linear rule. `SOURCES-2.md` row 14 says "the shrinking rate for the record's own (smooth) rule is not established here". RESULTS-2.md line 24 says "That predicts the narrowing seen here" and "This is the known pinning". *Suggested:* "this matches the known pinning …; it predicts narrowing in direction; the rate for this rule is not established".
- The SOURCES.md note says the Automatica 2016 paper "does state a threshold". `SOURCES-2.md` row 11 says the threshold is *assumed to exist*. It also says the link from arXiv:1409.6150 to the Automatica paper rests on a CORE record and a web summary, with "journal volume and pages not checked".

**N4. Small wordings that go beyond SOURCES-2.md.**

- (a) RESULTS-2.md line 32: "Ritchie, Sieber and Karabacak". The authors are Ritchie, Karabacak, Sieber, as RESULTS.md line 49 has them.
- (b) Line 32: "Di Gregorio et al. 2025, read in full". The read was sections 1 to 4 and 7.
- (c) RESULTS.md line 45: "Shoval et al. 2010 (read in full) say that adaptation of the difference kind lacks it". `SOURCES-2.md` reports that *linear integral feedback* lacks it. The same row reports that integral feedback fed the log of the input has it. The main text and Methods were read, not the supplementary information. *Suggested:* "say that linear integral feedback, which adapts to a difference, lacks it".
- (d) RESULTS-2.md line 32 ("is proved, for monotone systems and when that threshold exists") and RESULTS.md line 28 ("does prove … a pulse strength below which no duration switches"). Proposition 2 *assumes* such a strength and shows that it sits where the system under a constant push loses bistability (`SOURCES-2.md`, row 11). The "given that such a threshold exists" in RESULTS.md partly covers this. The verb "prove" still overstates.
- (e) RESULTS.md line 44: "out of 7,678 letters". The source gives 7,678 *presumed delivered*, of 9,000 sent.

**N5. Stale lines in RESULTS.md, not marked.**

- Line 3: "Not independently reviewed". This contradicts the new STATUS line.
- Line 5: "corrects three uses of sources below". There are now more.
- Line 67: "The mapping to the social sciences is by abstract and standing reputation, not by a reading of the works."
- Line 85: Miller and Krosnick "Abstract read".
- Line 90: Hillygus and Shields, "this session's recollection of the book and was not checked". `SOURCES-2.md` row 9 confirms it as the book's own claim, pp. 2 to 4.
- Line 49 also nests one italic span inside another (`*Added … *Corrected …* … *`). This breaks the markup.

**N6. Two probe-attributed numbers say a little more than the probe output.**

- RESULTS-2.md line 13 says "γ = 3.35 at κ = 2" tips "at every intensity from 50 to 20000". `dyn1.py` does not test 3.35. `dyn1b.py` tests it only at intensities 50 and 2000, with one hold of 400.
- Line 24, "At q = 0.1 it holds at every gain the probe tried". In `dyn3.out`, gain 6.5 at q = 0.1 has no lit state. The front holds at 7.0 to 9.0.
- Both wordings predate this commit, but this commit now credits them to the probes.

## Question 3: the probes

Each was run with `package/.venv/bin/python -I -B -u …` from the repository root, as RESULTS-2.md lines 68 to 71 give it, with output to my scratchpad:

- **`dyn1.py`** runs in about 1 s with exit 0. It reproduces the counterexamples: γ = 4.05 and 4.2 at κ = 3, and γ = 3.2 at κ = 2, are TIPPED at every intensity and hold. γ = 4.5 and 3.5 stay lit.
- **`dyn1b.py`** shows 4.2 tipped and 4.3 lit, at intensities 50 and 2000. This confirms "between 4.2 and 4.3".
- **`dyn3.py`** ran in 9 s, not several minutes. Its output is byte-identical to `check-probes/dyn3.out`.
- **`dyn2.py`** output is byte-identical to `dyn2.out`.
- The numbers in RESULTS-2.md match these outputs:
  - no lit state at 7.0 and 7.25;
  - dark stretch at 7.5, 7.75 and 7.9 (`dyn2`), and at 8.25 to 8.75 (`dyn3`);
  - heals at 9.0;
  - q = 0.5 front only at 9.3;
  - 36 cells: only 8.75 has a dark stretch, and 9.0 shows "FRONT STAYS (0 dark)".
  - The exceptions are those in N6.

## Question 4: stale or contradictory

The STATUS lines of both pages are current. The limits table's review row is current. RESULTS.md now points to RESULTS-2.md correctly (line 5, line 65 and the STATUS line). The note at the top of SOURCES.md is accurate, apart from the dropped caveat in N3 and the Hillygus "in substance" in N2. Its list of what is superseded leaves out the Ritchie, fold-change and Miller and Krosnick corrections, but its "where they differ" covers them. The contradictions are those in N1, N2 and N5, and the "narrows" phrase under finding 1.

## What I did not check

- No source itself. Sentences were compared with `SOURCES-2.md` only.
- I did not rerun `exact.py` or `dyn4.py`. RESULTS-2.md cites no number from them.
- No Lean rebuild. b5e5641c changes no file under `theory/proofs`.
- I did not diff the committed `review.md` (the earlier part of this file) against my own draft.
- The tracker and the ledger. I did not look for who removed the cache file.

RECHECK: 7 open

# Recheck of 18534fae (tracker #196, tracker #194)

Agent-written (starscream, independent reviewer), 2026-11-12. tracker #196, tracker #194.

**What I rechecked:** `git diff b5e5641c 18534fae`, limited to what `18534fae` changed: the margin-bridge `RESULTS.md`, `RESULTS-2.md` and the intake `RESULTS.md`. The other commits in that range touch none of these files. The `review.md` part of the diff is my own text and was not reviewed. HEAD is `18534fae`, and the run folder is clean against it. I checked each changed sentence against `SOURCES-2.md`, `check-probes/dyn1.py`, `dyn1b.py` and `dyn3.out`. I read no source itself. I did not reopen any closed finding.

**Verdict: pass with changes (5 open, none blocking).** Five of the seven items are closed. N3 and N4 are not, because their RESULTS.md and SOURCES.md halves were not touched. The diff adds three small errors.

## The seven items

- **Finding 1: closed.** RESULTS-2.md line 51: "a band of gains that narrowed in the one refinement tried (the check's probe)".
- **N1: closed.** Line 30 names both pages and says `SOURCES-2.md` supersedes. Lines 32 to 42 are rewritten from `SOURCES-2.md`: the threshold, Riker's own words, the full Agastya and McAfee reading, and only Harris and Vickers not reached. None of them contradicts line 32 or the limits table.
- **N2: closed.** Line 52: "Most read in full or in the parts named … some by page images or OCR; Harris and Vickers 1987 abstract only, Erneux and Nicolis 1993 not opened". The STATUS line now reads "sources read as stated row by row in SOURCES-2.md". *Note:* the `SOURCES.md` header note (line 3) still says Hillygus and Shields was read "in full or in substance". My change did not ask for this.
- **N3: not closed (two of four parts left).** These parts are closed:
  - The saddle-node attribution now says "recalled by the source reader, not checked" (RESULTS-2.md line 33), and it is removed from RESULTS.md line 49.
  - The Riker check-once caveat is now in RESULTS-2.md line 38.
  - The Fáth rate is now limited to "the piecewise-linear rule only" (line 35). Line 24 still says "That predicts the narrowing seen here". `SOURCES-2.md` row 14 and its finding 7 say this in direction, so I accept it.

  These parts are left:
  - (i) RESULTS.md line 93, "*Settled 2026-11-12 (`SOURCES-2.md`, Google Books preview page images)…*", still lacks the check-once caveat.
  - (ii) The `SOURCES.md` header note, line 3, still says the Automatica 2016 paper "does state a threshold". It does not say that the existence of the threshold is assumed (`SOURCES-2.md` row 11). It also does not say that the link from arXiv to Automatica was not checked.
- **N4: not closed (three of five parts left, all in RESULTS.md).** (a) and (b) are closed in RESULTS-2.md line 32 ("Ritchie, Karabacak and Sieber") and line 33 ("sections 1 to 4 and 7 read"). The RESULTS-2.md halves of (c), (d) and (e) are fixed at lines 40, 32 and 39. The RESULTS.md halves are unchanged:
  - (c) Line 45: "Shoval et al. 2010 (read in full) say that adaptation of the difference kind lacks it".
  - (d) Line 28: "does prove, in its Proposition 2, a pulse strength below which no duration switches".
  - (e) Line 44: "out of 7,678 letters".

  Also, RESULTS-2.md line 40 repeats "Shoval et al. 2010 (read in full)". `SOURCES-2.md` row 1 says the supplementary information was not read.
- **N5: closed.** These are now marked:
  - Line 3 (review status).
  - Line 5 ("the uses of sources").
  - Line 67 ("*Overtaken 2026-11-12 …*").
  - Lines 87 and 92, covered by the new note at line 73, which says the list gives the first pass's standing.

  Line 49 no longer nests italics. *Note:* line 3's mark says the words "not independently reviewed" are overtaken, but the diff deleted those words. The mark now points at text that is no longer on the page. This is cosmetic.
- **N6: closed.**
  - RESULTS-2.md line 24: "at every gain the probe tried from 7 to 9; at 6.5 there is no lit state". This matches `dyn3.out` lines 6 to 11: no lit state at 6.5, and FRONT STAYS at 7.0, 7.5, 8.0, 8.5 and 9.0.
  - Line 13: 3.35 is now said to be tried "at 50 and 2000". This matches `dyn1b.py`, which tries intensities 50 and 2000 with one hold of 400. 4.05, 4.2 and 3.2 at 50 to 20000 match `dyn1.py`, which tries 50, 200, 2000 and 20000 with holds 400 and 4000. But see A2.

## Added by 18534fae

- **A1. The STATUS line claims a closure this recheck does not confirm.** RESULTS-2.md line 80: "rechecked at b5e5641c (open items closed in the following commit)". N3 and N4 are still partly open, and the wording names its own commit without a hash. *Change:* name `18534fae`, and say what this recheck found.
- **A2. γ = 3.2 lost its κ.** RESULTS-2.md line 13: "γ = 4.05, 4.2 at κ = 3 and γ = 3.2 at intensities from 50 to 20000; γ = 3.35 at κ = 2 at 50 and 2000". As written, 3.2 reads as κ = 3 or as no κ at all. In `dyn1.py` it is κ = 2. *Change:* "γ = 3.2 at κ = 2".
- **A3. The "Not opened" list is incomplete.** RESULTS-2.md line 42: "Not opened: Erneux and Nicolis 1993 (closed), the Weiss and Lapicque originals, Konrad 2009". It leaves out three sources that were not opened:
  - Geddes 2004 and Irnich 2010 (`SOURCES-2.md` row 13).
  - Noelle-Neumann 1974 (RESULTS.md line 30).

  *Change:* add them, or write "among those not opened".

The other new sentences stay within `SOURCES-2.md`: the threshold, least effort, Firm, pinning, Riker, threat, defender and wedge bullets, and the intake note on the cache folder. "Time to switch" for Sootla, Mauroy and Ernst is a loose paraphrase of "time to converge" to the target, and I accept it.

## What I did not check

- No source itself.
- No probe was rerun this time. The outputs were compared as committed, and `dyn1.py` and `dyn1b.py` were read for the values they try. I reran them at b5e5641c.
- The intervening commits `8f9b9596` to `d1bb5b58`, which belong to other issues.
- Whether removing the cache folder was cleared, which is for the lead.

RECHECK: 5 open

# Recheck of 59257abe (tracker #196, tracker #205)

Agent-written (starscream, independent reviewer), 2026-11-13 (UTC). tracker #196, tracker #205. I did not write the fixes.

**What I rechecked:** `git diff 18534fae 59257abe` for the margin-bridge `RESULTS.md`, `RESULTS-2.md` and `SOURCES.md`, against the five items the recheck of 18534fae left open. I checked each changed sentence against the rows of `SOURCES-2.md`, which is unchanged since `b5e5641c`. `59257abe` is the only commit in that range that touches this folder. Its `review.md` part is my previous recheck, and I did not review it. `git log 59257abe..main` does not touch the folder, and the files in the head's working copy (`main` = `d6b238ae`) are clean against `main`. I read no source itself and reran no probe.

**Verdict: pass with changes (1 open, not blocking).** All five items are closed, and so is the cosmetic line-3 mark under N5. The rewrite of the `SOURCES.md` note adds one overstatement (B1).

## The five items

- **N3: closed.**
  - (i) RESULTS.md line 93 now reads "*Settled 2026-11-12 (`SOURCES-2.md`, Google Books preview page images, transcribed by eye; the reader asks that they be checked once against the book)…*". This matches the reading-method paragraph of `SOURCES-2.md` ("transcribed by eye and should be checked once") and row 7.
  - (ii) The `SOURCES.md` note (line 3) now says the paper "gives a threshold, whose existence it takes as given (the link from that arXiv version to the Automatica paper was not checked)". This matches row 11, which says "with μmin's existence assumed" and rests the link on "the CORE record and a web summary", "journal volume and pages not checked".
- **N4: closed.**
  - (c) RESULTS.md line 45: "Shoval et al. 2010 (main text read in full; supplementary information not read) show that linear integral feedback in its usual form, which adapts exactly to a difference, lacks it". This matches row 1: "Main text and Methods read in full; the SI was not", and linear integral feedback "does not provide FCD in its commonly used linear form".
  - (d) RESULTS.md line 28: "gives, in its Proposition 2, a pulse strength below which no duration switches …, where the existence of that strength is taken as given; that this arXiv version carries the Automatica 2016 paper rests on a catalogue record and was not checked". This matches row 11. "A catalogue record" drops "and a web summary"; I accept it.
  - (e) RESULTS.md line 44: "out of 7,678 letters presumed delivered". This matches row 5 and finding 1 ("9,000 letters, 7,678 presumed delivered").
  - The repeat at RESULTS-2.md line 40 now carries the same Shoval wording.
- **A1: closed.** RESULTS-2.md line 80: "rechecked at b5e5641c and at 18534fae; the items left open by the second recheck were closed in the commit after 18534fae, which was not rechecked again". It names `18534fae` and says that the second recheck left items open. This recheck makes "not rechecked again" stale; updating it is bookkeeping.
- **A2: closed.** RESULTS-2.md line 13: "γ = 4.05 and 4.2 at κ = 3, and γ = 3.2 at κ = 2, at intensities from 50 to 20000". `check-probes/dyn1.py` line 8 has (3.2, 2.0).
- **A3: closed.** RESULTS-2.md line 42: "Not opened: Erneux and Nicolis 1993 (closed), the Weiss and Lapicque originals, Geddes 2004, Irnich 2010, Konrad 2009, Noelle-Neumann 1974". Row 13 says Weiss, Lapicque, Geddes and Irnich were "not opened", and row 14 says the same of Erneux and Nicolis. Keener, which row 14 has at abstract only, is in line 35 ("Keener read by abstract").
- **The cosmetic note under N5, not one of the five: addressed.** RESULTS.md line 3 now reads "*Reviewed since, with the second pass (`review.md`); this line first said the page was not independently reviewed.*" It no longer points at deleted words.

## Added by 59257abe

- **B1. The `SOURCES.md` note now says Mori et al. is read in full.**
  - Line 3: "Miller and Krosnick, Mori et al. and Scheffer et al. are now read in full".
  - `SOURCES-2.md` row 3 says Mori was read "from the start through 'Mathematical basis of wave-pinning' and the start of 'A comparison of models'; the later comparison sections, Discussion and Appendix not read".
  - The old note's "in full or in substance" covered this. Splitting the list dropped the qualifier for Mori.
  - The rest of the split matches the rows. Miller and Krosnick (row 5) and Scheffer (row 4) are read in full. Meyer and Staggenborg (row 6) were read by OCR. Hillygus and Shields (row 9) were read at pp. 2 to 4 from page images.
  - *Change:* "Miller and Krosnick and Scheffer et al. are now read in full; Mori et al. through its mathematical basis of wave-pinning (`SOURCES-2.md` row 3);".

## What I did not check

- No source itself. I compared sentences with `SOURCES-2.md` only.
- No probe was rerun. I read `dyn1.py` only for the values it tries.
- No Lean rebuild. `59257abe` changes no file under `theory/proofs`.
- Whether the `review.md` text committed in `59257abe` is my draft of the previous recheck.
- Rows of `SOURCES-2.md` that no changed sentence cites.

RECHECK: 1 open

# Recheck of the head's application of B1 (tracker #205)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer. I did not write the fix; the head session `b7231f99` applied it. tracker #196, tracker #205.

**What I rechecked.** I used `git diff --word-diff=porcelain` against `d6b238ae` (= `main`) on `SOURCES.md` and `RESULTS-2.md`. Both are uncommitted in the head's working copy, so this recheck is tied to the hashes below. The diff holds the B1 change and the rewritten STATUS line of `RESULTS-2.md`, and nothing else. `SOURCES-2.md` is unchanged against `main`.

**Verdict: B1 closed; nothing open.**

- **B1: closed.** The `SOURCES.md` note (line 3) now reads "Miller and Krosnick and Scheffer et al. are now read in full; Mori et al. through its mathematical basis of wave-pinning (`SOURCES-2.md` row 3);". That is my wording verbatim.
  - Row 3 says Mori was read "from the start through 'Mathematical basis of wave-pinning' and the start of 'A comparison of models'".
  - The new wording claims no more than the row. Leaving out the start of the comparison section is acceptable.
- **The rewritten STATUS line says no more than my recheck found.** `RESULTS-2.md` line 80 now says three things, and my recheck of `59257abe` found all three:
  - the items left open by the second recheck were closed in `59257abe`;
  - they were found closed on recheck;
  - the one new note on the `SOURCES.md` header (B1) was applied 2026-11-13 by the head and is not yet rechecked.

**Bookkeeping, not findings.** This recheck makes "not yet rechecked" on `RESULTS-2.md` line 80 stale.

**Outside scope, not counted.** In `RESULTS.md`, line 85, the reference list entry for Mori still ends "Abstract of the second read". That is the first pass's reading. The `SOURCES.md` note says `SOURCES-2.md` supersedes the first pass where they differ, and B1 did not touch this line. Its owner may want to point the entry at row 3.

**What I did not check.**
- No source.
- No probe.
- No Lean, since nothing under `theory/proofs` changed for this item.
- Nothing committed: the files are uncommitted. If the committed files' hashes differ from these, recheck the changed lines.

```
32239029335ae3f16f629c781fa3cb4098cf21762c731f92e83eaf73c639b98c  records/runs/20261112-margin-bridge/SOURCES.md
9e93bcd404daacb3b0c352cd054ca50b098ab21dbbfd71f49f6cf5e18bff5575  records/runs/20261112-margin-bridge/RESULTS-2.md
d87df9a15b1fa6fb5e017da91c56ed2cda6df1d30a83cb03bf45cbabb0c0b0df  records/runs/20261112-margin-bridge/SOURCES-2.md
```

RECHECK: 0 open
