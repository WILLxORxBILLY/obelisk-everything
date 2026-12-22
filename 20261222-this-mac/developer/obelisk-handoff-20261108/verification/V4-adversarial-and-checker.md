# V4: adversarial read and checker audit of the Obelisk handoff package

Agent-written 2026-11-08, about 22:15 to 22:30 CST, by an independent review subagent at Billy's request. Read-only everywhere; this file is the only thing written. Nothing was fixed. Line numbers are from `cat -n` at the time of reading. Package folder: `/Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261108/`.

## Counts

| Severity | Count |
|---|---:|
| Blocking (the next agent would act wrongly) | 4 |
| Misleading (wastes work or misleads Billy) | 11 |
| Cosmetic | 7 |
| Total | 22 |

Checker run: `python3 -E -s -B check_package.py` gives VERDICT: PASS (260 of 260 checksums unchanged, 687 paths, 0 missing, 121 tests OK). The PASS is real but narrower than the package says; see the checker audit.
Tests re-run: 121 tests, OK (14.4 s). Server on 8932: `/model/test.html`, `/space3d.html`, `/blm-dynamics.html`, `/asymptote.html` all 200 (also `/model/index.html`, `/space.html` 200).

## Blocking

**B1. The order of first actions conflicts between files.**
- PROMPT.md:5: "When you are oriented, tell me in one or two lines, then bring me the first open decision from OPEN-ITEMS.md".
- START-HERE.md:34: the first two to bring Billy are "which object the word "cell" names" and activation given or computed.
- FIRST-ACTIONS.md:9: "No other reordering." Its order puts action 3 (now the El Niño pre-registration, line 103), action 4 (text edits) and the A to F candidate checks of action 5 before BQ-1: FIRST-ACTIONS.md:65 "**Then.** Put BQ-1 (which object "cell" names) to Billy".
- An agent cannot follow both. Following FIRST-ACTIONS means writing into the model and requesting downloads before asking the question PROMPT says to ask first.

**B2. FIRST-ACTIONS action 2 and its open items still order the generalization test to be run; only an appended section says it is done.**
- FIRST-ACTIONS.md:9: "action 2 waits on chronology agents, so action 4 (writing only) can run while they work."
- FIRST-ACTIONS.md:22: "gun.csv and abortion.csv do not exist" (both exist since 21:51 to 21:53).
- FIRST-ACTIONS.md:24: "brief two chronology agents"; :25 "Write cone-model/generalization/ml_pipeline/PIPELINE.md ... put Gate A ... to Billy (BG-1)"; :26 run `run_test.py`.
- OPEN-ITEMS.md:45 OW-1: "Finish and run the stranded generalization test as written ... missing: gun.csv, abortion.csv"; OPEN-ITEMS.md:32 BG-1 still in the go-ahead table.
- Contradicted only by FIRST-ACTIONS.md:99 ("Do not rerun it") and OPEN-ITEMS.md:122 ("Closed"). The body was not edited, so an agent reading "in order, in full" meets the wrong instruction first, and START-HERE.md:43 repeats "`generalization/` (pre-registered, not run)".

**B3. A decision is presented as made that the package's own source calls unruled.**
- OPEN-ITEMS.md:128: "The new first decision (rethink the law, or test it as it stands on the second unseen set) is closed ... Billy's words: "okay so what now", read as acceptance".
- FIRST-ACTIONS.md:101 to 107: "Action 3 is replaced" with the El Niño shape test and downloads.
- The source entry, `notes/ontology-handoff-20261107/RULINGS-20261107-this-thread.md` (last lines), says: "Read as acceptance of the recommendation (not an explicit ruling in his own words; recorded as such)."
- Under the machine rules (no assumptions; order mode), "okay so what now" is a question, not a choice between the two options. The next agent would start pre-registering and requesting El Niño downloads on an agent's reading.

**B4. The rule that scoring is gated is waived by the package, not by Billy.**
- FIRST-ACTIONS.md:7: "Fitting, scoring and holdout touches go through the ml-pipeline gates, and each gate needs Billy's own words". FIRST-ACTIONS.md:30: "Nothing is fitted ... but scoring is gated."
- FREEZE-20261108.md:33: "The generalization test ran (no fitting, so no gate was needed". STATE-OF-THE-MODEL.md:304: "the folder carries no gate line in Billy's words". OPEN-ITEMS.md:122: "BG-1 ... is moot ... Closed."
- Whether an ungated scored run stands as the record is Billy's decision; the package closes it. The next agent would treat the failure as settled record and the gate question as gone.

## Misleading

**M1. Obelisk_real dependencies survive in the bodies; only appended updates strike them.**
- START-HERE.md:18: "the reconciliation protocol you will run once `Obelisk_real` is in hand" (same file, lines 3 and 47, say it is not needed).
- FIRST-ACTIONS.md:79 to 86: action 7, "The `Obelisk_real` clone", including :85 "assume his ruling on the zip ... covers `Obelisk_real` without his word". Struck only at :111.
- OPEN-ITEMS.md:36 BG-5 (access to Obelisk_real), :67 OW-23 (blocked by BG-5), :116 Z-17 ("`Obelisk_real` may hold more"). Closed only by :132.
- CROSSWALK-TO-OBELISK.md:17 ("Whether the zip ruling also covers `Obelisk_real` is his to say"), :91 to :97 (a whole column "Still to do with `Obelisk_real`"). Overridden by :101.
- INVENTORY.md:441 still lists it as an external input, "not available".
- What remains of OW-23 (the merge plan, MERGE-PLAN.md) is named at FIRST-ACTIONS.md:111 but belongs to no numbered action now that action 7 is struck.

**M2. The crosswalk's own list of what the zip lacks is left unreconciled with the 22:10 correction.**
- CROSSWALK-TO-OBELISK.md:11 names paths "no agent here reached" and says "Also missing from the zip: the arkenOS supplement, the Canonicle oversight workspace, the "Three cones in one cone" session (W-080), the complete September archive."
- CROSSWALK-TO-OBELISK.md:101: "every row above that defers a check to Obelisk_real is to be read as "check in the zip"".
- Billy's word is verification and is not questioned here; the point is that the package keeps both statements with no note on what the agent should do when a row's item is not in the zip (OPEN-ITEMS RQ-9 cites W-080).

**M3. RULINGS-ALL.md and rulings.csv stop at 21:25 and miss four later words of Billy's.**
- START-HERE.md:14 calls RULINGS-ALL.md "every word of Billy's on this model ... across every session from 2026-10-31 to 2026-11-08". Its last entry is 21:25 CST; files last written 21:39:49.
- Absent from both files and from `tools/entries.py` (grep): 21:50 "well "three-axis" session is still running so you shouldn't consider this finished yet"; 21:51 "why all these failures?"; 22:05 "okay so what now"; 22:10 "obelisk_real? isn't obelisk theory everything from obelisk_real and more?". All four are quoted elsewhere in the package (TIMELINE.md:156 to 157, FREEZE-20261108.md:29 and :33, OPEN-ITEMS.md:128 and :132).
- The standing-rules section still says "The model folders are frozen as of 2026-11-08 21:35 CST". CROSSWALK-TO-OBELISK.md:96 says DECISIONS.md runs "through 2026-11-08 21:00 CST".

**M4. The checksummed state is 22:08, not the 22:00 seal, and includes post-seal edits.**
- START-HERE.md:8: "The model folders were frozen at 2026-11-08 22:00 CST ... `CHECKSUMS.sha256` is that state."
- `CHECKSUMS.sha256` mtime is 22:08:45. Three covered files were written at 22:08:17: `notes/ontology-handoff-20261107/HANDOFF-CAPSULE-20261107.md`, `IDEA-novelty-and-papers.md`, `RULINGS-20261107-this-thread.md`. Their changes were absorbed into the list, so the checker cannot show they changed after the seal.
- FREEZE-20261108.md:3 lists the frozen folders as cone-model, reconciliation-20261107 and ontology-cube only; the checksum set also covers ontology-handoff-20261107, where `INTERVENTION-20261108.md` (21:39) and `START-HERE.md` (21:43) were also written after the 21:35 freeze.

**M5. Time labels are later than the files that carry them.**
- OPEN-ITEMS.md:130 "Update, 2026-11-08 22:10 CST" is in a file last written 22:07:14. FIRST-ACTIONS.md:109 (22:10) in a file written 22:08:17. CROSSWALK-TO-OBELISK.md:99 (22:10) in a file written 22:08:45.
- CROSSWALK-TO-OBELISK.md:103: "Verified from the zip at 22:15 CST" in a file last written 22:08:45 (this review read the clock at 22:15:17).
- So the time recorded for Billy's Obelisk_real words (22:10) cannot be the moment he said them. The claim itself checks out: the zip holds `theory/proofs/lean/Obelisk/Aperture.lean` with `theorem aperture_selfDual_iff (s : ℝ) (hs : 0 < s)` (line 33), `lemma selfDual_cone_rescaled` (76), `theorem interior_share_aperture` (93), the check file `check/ApertureAxioms.lean`, and WeekFacts.lean's `lpair_eq_pair_reflectA` (417); the README quotes "private catalogue of recovered sources" and "a separate lineage holding the raw recovery record" are present.

**M6. VERIFICATION.md was never updated at the final seal.**
- VERIFICATION.md:19 "recorded 248"; :51 "VERDICT: FAIL (24 problems; see above)"; :65 to :66 gun and abortion chronologies missing, generalization test "has not been run"; :62 "three run logs".
- START-HERE.md:19 and :27 send the agent to it as the test and page record. Today's checker gives 260 files and PASS.

**M7. Pre-seal state left in document bodies.**
- STATE-OF-THE-MODEL.md:177: "[OPEN] Written, not run." (contradicted by §9, :302 onward).
- INVENTORY.md:98 "current (pre-registered test, not yet run)", :114 "current (written, not yet run)" (contradicted by the addendum at :448). INVENTORY.md:446 counts 354 files.
- FREEZE-20261108.md:18 "stays unrun for the next agent"; :22 "gun.csv, abortion.csv, which do not exist ... Nothing run".
- OPEN-ITEMS.md:7 counts "18 open (12 model decisions, 6 go-aheads)", before BG-1 and BG-5 were closed and before the 22:00 decision was added and closed.

**M8. The El Niño update contradicts itself on tension.**
- FIRST-ACTIONS.md:104: "Pre-register the excitable-with-background law's predictions (threshold, recovery, the background's effect on persistence)".
- FIRST-ACTIONS.md:106: "Tension stays a hypothesis, not a term in the law".
- STATE-OF-THE-MODEL.md:125: "Background b = T enters every cell", T being tension (§13). The background is the tension term, so the agent cannot both keep it out of the law and pre-register its effect.

**M9. The headline generalization result is the amended run, which the package's own must-not forbids without saying so.**
- FIRST-ACTIONS.md:29: "Must not. ... change patterns, rules, frozen gains or the tension definition after seeing anything; re-run with altered choices and report the best".
- STATE-OF-THE-MODEL.md:304 and :306 report run 2 ("with the data bugs corrected") first; Amendment 1 changed the patterns after run 1 was seen. Both runs fail every hypothesis, so no result was chosen for being better, but the package does not note the conflict with its own rule.

**M10. "The 2022-2025 weekly holdout is untouched" hides a calendar overlap.**
- STATE-OF-THE-MODEL.md:298: "The 2022-2025 weekly holdout is untouched."
- `notes/cone-model/event-study/ml_pipeline/PIPELINE.md`:19: the event study's holdout is 5 episodes "2022-02-24 to 2025-07-21", touched at Gate C (TIMELINE.md:122). The weekly holdout (`dynamics-test/ml_pipeline/PIPELINE.md`:23, 208 weeks from 2022) covers the same span of the same BLM series, so it is not a clean holdout for any law shaped after 20:04.

**M11. START-HERE overstates what the checker establishes.**
- START-HERE.md:28: "Every file's checksum is recorded"; :29 "Every path named in this package is checked to exist by the same script." Neither is true as written (checker audit (a) and (d)).

## Cosmetic

- **C1.** STATE-OF-THE-MODEL.md:306: "Run 1, as written, failed the same four tests (H1 Holm p 0.54, the rest 1.0)". `generalization/ml_pipeline/results.json` and its PIPELINE.md give H3 Holm p 0.663.
- **C2.** TIMELINE.md:147 puts "yes. connect all the dots ..." at 21:35; RULINGS-ALL.md and the source put it at 21:25 CST (transcript 03:25:48 UTC), with the freeze effective 21:35.
- **C3.** Headers still say 21:35: STATE-OF-THE-MODEL.md:1 ("as frozen 2026-11-08 21:35 CST"), OPEN-ITEMS.md:3, FIRST-ACTIONS.md:3, CROSSWALK-TO-OBELISK.md:3, INVENTORY.md:1, against START-HERE.md:8 (22:00). STATE-OF-THE-MODEL.md:3 "Nothing was run to write this" predates its §9.
- **C4.** The test command in START-HERE.md:41 and FIRST-ACTIONS.md:49 lacks `-B`, so following it writes `__pycache__` into the frozen `py/` folder (one exists, 20:38). The 21:54 to 21:55 runs also left `__pycache__` in `generalization/ml_pipeline/` and `tension-test/ml_pipeline/`. Not checksummed, so harmless to the check.
- **C5.** FIRST-ACTIONS.md:73 and CROSSWALK-TO-OBELISK.md:9, :29 call the theorem `aperture`; its Lean name is `aperture_selfDual_iff` (CROSSWALK-TO-OBELISK.md:103 has it right).
- **C6.** CROSSWALK-TO-OBELISK.md:9 calls the zip the "state of 2026-11-07"; its members are stamped 2026-11-08 19:16 (export time). Not wrong, but untraced.
- **C7.** README.md:3 says the package was "Sealed at 2026-11-08 21:35 CST"; the seal moved to 22:00 (and the checksums to 22:08, M4).

## Checker audit (`check_package.py`, read in full, 242 lines)

### (a) The checksum set

What it covers (lines 33 to 53): regular files under `notes/cone-model/`, `notes/reconciliation-20261107/`, `notes/ontology-handoff-20261107/`, `notes/ontology-cube/` with extension in {.md .py .js .html .json .jsonl .csv .svg .txt .yaml .lean}, skipping any directory named `raw` or `__pycache__` at any depth, `.DS_Store` and symlinks. Today: 260 files.

What it misses:
- **The package folder itself.** No entry under `handoffs/` (grep count 0). PROMPT.md, START-HERE.md, OPEN-ITEMS.md, FIRST-ACTIONS.md, RULINGS-ALL.md, rulings.csv, `tools/entries.py`, `tools/build.py` and `check_package.py` can change without the checker noticing. The package text, which is what the next agent acts on, is unverified.
- **Raw data: 19 files, 222.6 MB** under the `raw/` folders (FRED ICSA, VIXCLS, USEPUINDXD, Google Trends, CCC). The inputs of every gated run are outside the seal.
- **The splits: 9 `.pkl` files**, including `cone-model/ml_pipeline/split_holdout.pkl` and `event-study/ml_pipeline/split_*.pkl`. The package's holdout claims (spent, untouched) cannot be checked against these.
- **4 `.log` files**, including `generalization/ml_pipeline/run_amended.log`, which STATE-OF-THE-MODEL.md:304 and FREEZE-20261108.md:33 cite as part of the record. VERIFICATION.md:62 says three.
- 50 `.png` figures, 11 `.jpg` screenshots, 3 `.gitignore` files, 12 `.pyc`, 2 `.DS_Store`.
- External inputs the package rests on: `/Users/wrm/Downloads/obelisk-theory-main.zip` (size only in INVENTORY.md:439, no hash), `/Users/wrm/Developer/obelisk-research-preview/`, the boyd-jeff venv.
- "New" detection (line 84) uses the same filter, so a new `.pkl`, `.log`, `.png` or anything under `raw/` never shows as new.
- The list is regenerated by the same script with `--print-checksums` and has no date line; regenerating it after an edit (as at 22:08, M4) erases the evidence of that edit.

### (b) The path check and name search

`resolve()` (lines 113 to 132) accepts a backticked relative path in two ways:
1. **exact** if it exists joined to any of about ten bases, tried in order: the package folder, the current heading's folder, `billy/`, `billy/notes/`, `billy/handoffs/`, `/Users/wrm/Developer/`, then each model folder. The first base that hits wins, regardless of which base the text meant.
2. **search** if any file or folder under `notes/` or `handoffs/` matches `want` or `*/want` by `fnmatch`, where `*` also crosses `/`. Any file anywhere with the same tail passes.

So yes, it accepts a path that does not exist where the text means it, when some other file has the same name. Concrete cases from the package's own text:
- **FIRST-ACTIONS.md:22** and **OPEN-ITEMS.md:32**: "`cone-model/generalization/` has no `PIPELINE.md`". At 21:39 that file did not exist, yet the bare `PIPELINE.md` resolved by search to the other PIPELINE.md files (five candidates now). The checker counted as existing a path the sentence says does not exist.
- **STATE-OF-THE-MODEL.md:226**: "`README.md` and the FORMAL-MODEL header still call THE-SPACE version 7" means `notes/cone-model/README.md`; it resolves exact against the package's own `README.md` (first base). Deleting the cone-model README would not be caught.
- **INVENTORY.md:16**: under the heading "### `cone-model/`", the row `README.md` again resolves to the package's README.md before the heading's folder is tried; **INVENTORY.md:334** `START-HERE.md` (meaning the ontology-handoff one) resolves to the package's START-HERE.md.
- **FIRST-ACTIONS.md:21** `chronology/BRIEF.md` matches both `generalization/chronology/BRIEF.md` and `dynamics-test/chronology/BRIEF.md`; **FIRST-ACTIONS.md:46** `SYNTHESIS.md` matches four SYNTHESIS files; **FREEZE-20261108.md:18** `01_eda.py`, `02_prep.py`, `04_eval.py` match two or three each.
- Tokens with `*` are globbed (lines 98 to 99): `03_*.py`, `law_errors*.csv`, `figures/*.png` pass if anything matches.
- 62 of 687 paths resolve only by search today (35 at 21:39).

### (c) Skipping block-quoted lines

Lines 144 to 147 skip any line starting with `>`. In the package the only block quote is RULINGS-ALL.md:584 to 592 (an Obelisk APPROVALS text). It names `trace-repair/MAIN-TRIAGE.md`, which does not exist on this Mac; VERIFICATION.md:46 listed it as missing at 21:39, and today's run does not, consistent with the skip being added after that run (checker written 21:42, VERIFICATION 21:39). It is a path in Billy's other repository, so hiding it is defensible; but the rule hides every path in any block quote, including a real local path an agent quotes from a source.

A larger hole than the block-quote rule: **paths written without backticks are not checked at all** (only absolute `/Users/wrm/...` paths and backticked tokens are). Since 21:39, names the checker had flagged now appear without backticks: MERGE-PLAN.md (FIRST-ACTIONS.md:83, :111; OPEN-ITEMS.md:67; CROSSWALK-TO-OBELISK.md:97), the zip paths Interior.lean, WeekFacts.lean, Cells.lean, theory/APPROVALS.jsonl (CROSSWALK-TO-OBELISK.md:9, :11, :21, :27, :101), "Write cone-model/generalization/ml_pipeline/PIPELINE.md" (FIRST-ACTIONS.md:25). VERIFICATION.md:63 says names there were written "without backticks so that this file does not count them again". MERGE-PLAN.md does not exist and is now invisible to the check; the drop from 24 missing to 0 is partly files that now exist and partly paths that are no longer looked at.

### (d) Claims it does not meet

- START-HERE.md:28 "Every file's checksum is recorded": about 110 files in the four folders and the whole package are not (a).
- START-HERE.md:29 "Every path named in this package is checked to exist": only backticked or absolute paths in the package's top-level `.md` files; not unbackticked paths, not `tools/*.py`, not `rulings.csv`; and "exists" means "some file of that name exists somewhere" for search hits (b).
- It does not check the `:N` line numbers that RULINGS-ALL.md cites (LINE_SUFFIX_RE strips them, line 92); that check lives in `tools/build.py`, which the checker does not run.
- Docstring line 2 "never writes": true of the script; the test suite it runs writes nothing that I found (no file writes in `py/*.py`; `-B` blocks bytecode).
- It does not compare the package text with the model state, so every stale body in M6 and M7 passes.

### Its output today (from the package folder)

```
check_package.py: /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261108

(a) checksums
  recorded 260, present now 260; changed 0, missing 0, new 0

(b) paths in the package's .md files
  687 distinct paths checked: 54 absolute paths exist, 571 relative paths resolve exactly, 62 resolve by name search under notes/ or handoffs/, 0 do not exist

(c) test suite: -E -s -B -m unittest discover -s /Users/wrm/Developer/billy/notes/cone-model/py -p test_*.py
  Ran 121 tests in 14.248s; OK

VERDICT: PASS (checksums unchanged, every path exists, tests OK)
```
Exit code 0, 14.5 s.

## Tests and server

- `cd /Users/wrm/Developer/billy/notes/cone-model/py && python3 -E -s -B -m unittest discover -s . -p 'test_*.py'`: "Ran 121 tests in 14.436s", OK. Static count of `def test_` agrees: test_space 8, test_plane 7, test_dynamics 19, test_asymptote 8, test_cone_model 60, test_slice_wave 11, test_wave_facet 8.
- `curl` status on `http://localhost:8932`: `/model/test.html` 200, `/space3d.html` 200, `/blm-dynamics.html` 200, `/asymptote.html` 200 (extra: `/model/index.html` 200, `/space.html` 200). Page contents and the 508-test page suite were not re-run.

## Where this review looked

All 13 package `.md` files (RULINGS-ALL.md by structure, the 2026-11-08 section and the standing rules in full), `check_package.py` in full, `CHECKSUMS.sha256`, the generalization `PIPELINE.md`, `results.json` and PREREGISTRATION headings, the three PIPELINE.md holdout lines, the tail of `RULINGS-20261107-this-thread.md`, `DECISIONS.md` lines 1 to 12, file modification times of the package and the four folders, and the zip's README, Aperture.lean and WeekFacts.lean read by `unzip -p` to standard output (nothing extracted). A probe script that imports the checker's own `resolve()` is at `/private/tmp/claude-501/-Users-wrm-Developer-billy/cf9ac02c-5098-46b5-b046-b572fbab4f93/scratchpad/v4/probe.py`.
