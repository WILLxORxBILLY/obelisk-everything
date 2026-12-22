# V2: numbers and claims in the Obelisk handoff package, checked against their sources

Agent-written 2026-11-08, about 22:20 CST, by an independent verification agent on Billy's order to check the package before he hands it off. Read-only everywhere except this file. Nothing was fixed. Python was run only as `python3 -E -s -B` (or `-I -B`) on standard-library scripts in this agent's scratchpad, plus two read-only scripts that write nothing: the package's `check_package.py` (its test suite writes no files) and `obelisk-theory-reconciliation/dictionary_check.py`. No pipeline script was run.

Paths: PKG = `/Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261108/`; CM = `/Users/wrm/Developer/billy/notes/cone-model/`; OH = `/Users/wrm/Developer/billy/notes/ontology-handoff-20261107/`. Line numbers are as of 22:20 CST.

## Header: counts

| Item | Checked | Confirmed | Mismatch or wrong | Stale (true at 21:35, false now) | Weaker than stated |
|---|---:|---:|---:|---:|---:|
| 1. Numbers | 96 | 81 | 7 | 6 | 2 |
| 2. [PROVED] claims (28) | 28 | 21 | 1 (test misdescribed) | 0 | 6 |
| 3. [TESTED-*] and [EXPLORATORY] tags (21) | 21 | 21 numbers match | 3 tag or process contradictions | 4 | 0 |
| 4. Staleness and contradiction | 47 sentences | | 9 cross-file contradictions | 38 stale sentences | |
| 5. FIRST-ACTIONS (8 actions, 2 updates) | 10 | 7 executable as written | 0 broken paths | 3 bodies superseded | 2 hazards |

Recomputed from raw files with standard-library Python and matching the package: every generalization number (H1 to H4, both runs, from `episodes_all*.csv` and `law_errors*.csv`); all four chronology row counts and the 586-row BLM chronology; every event-study, dynamics-test, octant-run and tension-test number against its JSON; the zip's 26 Lean modules, 12,058 lines, 952 theorems, 0 `sorry`, 130 approval rows, 285 claim rows; the 260 checksums (0 changed); the 121 test functions (and the suite: 121 tests, OK, 14.3 s).

The most serious findings, in order:
1. The generalization test was scored with no gate in Billy's words, and the package declares that acceptable (STATE §9, OPEN-ITEMS BG-1 "moot"), while FIRST-ACTIONS' own ml-pipeline rule and PROOF-DYNAMICS §9 say scoring is gated. The frozen law also carries a gain fitted on BLM.
2. The amended generalization run changed patterns after the data were seen and is presented as the valid result; FIRST-ACTIONS action 2's Must-not rules make any such run exploratory. Both runs fail, so the conclusion does not change, but the tagging contradicts the package's rule.
3. STATE §9 misquotes run 1: "the rest 1.0" is wrong; H3's Holm p is 0.66 (`results.json`, and the run's own PIPELINE.md).
4. `RULINGS-ALL.md` and `rulings.csv` (21:39) lack Billy's 21:50, 21:51, 22:05 and 22:10 words, two of which re-ordered FIRST-ACTIONS and OPEN-ITEMS; START-HERE says the file holds every word to 2026-11-08. The 22:05 decision was closed on "okay so what now", which the record itself calls "not an explicit ruling".
5. The checksums were regenerated at 22:08:45, not 22:00 as FREEZE says, after three files in OH were edited at 22:08:17; INVENTORY still says nothing in the four folders changed.
6. Many body sentences across START-HERE, STATE, FREEZE, VERIFICATION, INVENTORY, OPEN-ITEMS and FIRST-ACTIONS still say the generalization test is unrun and gun.csv and abortion.csv do not exist; VERIFICATION.md is wholly stale (248, FAIL, 24 missing; now 260, PASS, 0).
7. The [PROVED] horizontal half of Reach names `test_reach_shape_under_bounded_transfer`, which tests the excluded square shape, not Theorem 5's round bound; no test checks Theorem 5.

## 1. Numbers

Verdicts: OK (source agrees), MISMATCH, STALE (agreed at 21:35, not now), NOTE.

| Claim | Package location | Source location | Verdict | Note |
|---|---|---|---|---|
| Run 1 "(H1 Holm p 0.54, the rest 1.0)" | STATE §9 l.306 | CM generalization/ml_pipeline/results.json H3.p_holm 0.6626; PIPELINE.md run-1 table "0.66" | MISMATCH | H2 and H4 are 1.0; H3 is 0.66. |
| CHECKSUMS.sha256 "regenerated at 22:00 CST" | FREEZE final seal l.33; START-HERE l.8 ("frozen at 22:00") | file mtime 22:08:45; it matches OH HANDOFF-CAPSULE, IDEA-novelty-and-papers, RULINGS-20261107-this-thread, all modified 22:08:17 | MISMATCH | Regenerated at or after 22:08:45, over files edited after 22:00. |
| "yes. connect all the dots ..." at 21:35 | TIMELINE event 116 | OH RULINGS-20261107-this-thread.md l.48: 21:25 CST (03:25:48 UTC); PKG RULINGS-ALL.md l.152: 21:25 | MISMATCH | Ruling 21:25; freeze effective 21:35. |
| Handover "Alright I'm strictly working from in here now" 21:20 | TIMELINE event 113 | RULINGS-this-thread l.47: 21:19 CST (03:19:20 UTC) | MISMATCH (1 min) | |
| Permission to intervene 21:05 to 21:08 | TIMELINE event 109 | RULINGS-this-thread l.46: 21:03 CST (03:03:05 UTC) | MISMATCH (minor) | TIMELINE gives the message window; the words were at 21:03. |
| Billy's Obelisk_real verification "22:10 CST" | FIRST-ACTIONS update l.109; OPEN-ITEMS update l.130; START-HERE l.3 quotes it | FIRST-ACTIONS and START-HERE mtime 22:08:17; OPEN-ITEMS mtime 22:07:14 | MISMATCH | The files quoting it were written before 22:10; the clock label is late by 2 to 3 minutes or more. |
| "FREEZE-20261108.md, written at 21:30, still says the folder holds only the brief" | FIRST-ACTIONS l.22 | FREEZE title "21:35 to 21:45"; FREEZE l.22 lists immigration.csv and israel_palestine.csv, "Corrected 21:45 CST" | MISMATCH | Contradicts FREEZE as it stands. |
| "recorded 248", "662 distinct paths", "24 do not exist", "VERDICT: FAIL" | VERIFICATION l.19 to 51 | `check_package.py` rerun 22:20: recorded 260, 687 paths, 0 missing, PASS, exit 0 | STALE | VERIFICATION has no update section. |
| 248 of 248 unchanged at 21:51 | FREEZE l.29 | now 260 recorded, 260 present, 0 changed (own recomputation) | STALE (true then) | 248 + 12 new covered files = 260; `run_amended.log` is not a covered extension. |
| PROOF-DYNAMICS.md 28945 bytes, 20:58 | INVENTORY l.12 | 30096 bytes, 21:56 | STALE | §14 added. |
| PREREGISTRATION.md 4713 bytes, 21:01 | INVENTORY l.98 | 6017 bytes, 21:55 | STALE | Amendment 1. |
| HANDOFF-CAPSULE 61634 / 21:21; IDEA-novelty 5057 / 20:28; RULINGS-this-thread 14709 / 21:26; START-HERE (OH) 9123 / 21:21; INTERVENTION 5749 / 21:04 | INVENTORY, OH section | 64985 / 22:08; 5486 / 22:08; 16748 / 22:08; 9389 / 21:43; 5749 / 21:39 | STALE | Not mentioned in INVENTORY's "Added after the first inventory" list; the other 247 listed sizes and times match. |
| Counts: "354" files, cone-model "266 files, 219.2 MB" | INVENTORY l.7, l.445 | now cone-model 280 files (268 without `__pycache__`), 219.8 MB; total 368 | STALE | The addendum lists the 13 new files but does not update the counts. |
| Counts "(a) 18 open (12, 6); (b) 26; (c) 17; 19 closed" | OPEN-ITEMS l.7 | body rows: BQ-1..12, BG-1..6, OW-1..26, RQ-1..17, Z-1..19 | OK for the body; STALE after updates | BG-1 and BG-5 closed, a new decision added and closed, OW-1 done but never closed. |
| Gun 142, abortion 88, immigration 113, Israel-Palestine 107 rows | STATE §9; TIMELINE; INVENTORY; PIPELINE | CSV row counts recomputed: 142, 88, 113, 107 | OK | Sum 450, as PROOF-DYNAMICS §14 says. |
| Qualifying events 95, 55, 60, 53 | STATE §9 | results.json and results_amended.json `data` | OK | |
| "142 episodes" | STATE §9; FREEZE; PROOF-DYNAMICS §14 | results.json `data`: 55 + 37 + 32 + 26 = 150 episodes drawn; 142 scored (per movement 51, 35, 31, 25) | NOTE | 8 episodes fall outside the window; the package never says 150. |
| Run 2 H1: 26 after, 29 before, 22 same week; Holm p 1.0; sign in 1 of 4 | STATE §9 | results_amended.json; recomputed from episodes_all_amended.csv: 26, 29, 22, sign-test p 0.705 | OK | |
| Run 2 H2 rho -0.22 (n 141); H3 -0.07 (n 109) | STATE §9 | recomputed Spearman: -0.2175 (141), -0.0655 (109) | OK | |
| H4 61 better, 81 worse (both runs) | STATE §9 | recomputed from law_errors*.csv: 61, 81, p 0.961 | OK | |
| Run 1 H1 31 / 22 / 23, p_holm 0.54; H2 -0.19 (141); H3 +0.08 (108) | PIPELINE.md (run record) | recomputed from episodes_all.csv: identical | OK | |
| Event study 31 episodes from 53 qualifying events, 586 rows, split 16 / 10 / 5 | STATE §3; START-HERE l.44 | event-study prep_log.json, inspection.json; chronology rows 413 + 71 + 102 = 586 | OK | |
| Validation 0.797, 0.751, 0.594, 0.857; holdout 0.961, 0.820, 0.894, 1.015 | STATE §3 table; TIMELINE 91 | results_val_tuned.json, results_val.json, holdout_result.json | OK | Table mixes the tuned directed (0.797) with the untuned undirected (0.751), as PIPELINE step 11 selects; the tuned undirected was 0.677. |
| First grid 0.573 | STATE §3 | results_val.json law_directed 0.5729 | OK | |
| Searches after attention 9 of 14, 4 of 10, 5 of 5; pro-police 4 of 5; attention before protests 6 of 10, 2 of 5 | STATE §3 | results_val.json sign tests; holdout_result.json | OK | |
| Floyd 5.59 against 2.70 | STATE §3 | errors_val_by_episode.csv 5.5937, 2.6976 | OK | |
| Weekly run 469 weeks, 157 / 104 / 208 | STATE §3 | dynamics-test prep_log.json; weekly.csv 469 rows | OK | |
| 1.000; S1 1.016 and 1.006; self-exciting 8.17 | STATE §3 | law_val.json; law_val_s1.json; baselines_val.json 8.166 | OK | |
| Octant run 40 transitions, 7 facts, 24 / 8 / 8; 1.34, 2.03, 2.21, 2.74; holdout 1.60, worse on 7 of 8 | STATE §3 | transitions_raw.csv (40 rows, 7 facts); validation_summary.json (tuned); holdout_result.json per_row | OK | 2.74 is the tuned gap-years value (default was 3.34). |
| Tension +0.56 (p 0.018), +0.51, +0.66 (p 0.002), adjusted about 0.11 | STATE §3 | tension_results.json; PIPELINE caution "adjusted for the six tension tests" | OK | 0.018 x 6 = 0.11. |
| EPU -0.37 / -0.61; autocorrelation -0.11, 0.19, 0.91 against 0.54; attention +0.33 (p 0.15) | STATE §3 | tension_results.json | OK | |
| Law with tension 0.628 / 0.756 / 0.594; tension 5.59 at Floyd | STATE §3 | law_tension_val.json | OK | |
| Normalised 0.663 / 0.682; per part 0.663 / 0.641; gain -1.25 | STATE §3 | law_norm_val.json; law_norm_parts_val.json | OK | |
| Frozen background 0.95 x 2.412 | STATE §3 | run_test*.py BSTAR = 2.2914 = law_norm_parts b_star (undirected) | OK | |
| Peaks E 6.0, S 6.0, I 7.0, O 7.8, C 9.5; turn -269° | STATE §2 | PROOF-DYNAMICS Prop. 5 l.126-127 | OK | |
| 61% diffusion leak; under 10^-6; 0.27 in 4 moments; -0.71 / -0.14 / +0.43 | STATE §2 | PROOF-DYNAMICS l.37, l.100, l.153 | OK | |
| b ≈ 2.45; floor 0.03 to 0.41; recovery 14.5 to 48.5; 1.12 against 0.03; tension 2.75 | STATE §2 | PROOF-DYNAMICS §13 | OK | Tests assert ratios (over 10x, over 3x, over 20x), not these values. |
| Parameters w_f 9, w_s 4, w_c 12, w_i 6, θ 5, g 8, τ_v 5, τ; α, u_y, s, β; γ; k₀, k₁ | STATE §2 | PROOF-DYNAMICS §10 | OK | |
| 121 tests: 8, 7, 19, 8, 60, 11, 8; 116 at 14 dynamics tests | STATE §5; START-HERE; FIRST-ACTIONS 4 | static count of `def test_`; PROOF-DYNAMICS l.7; suite run 22:20: 121 OK | OK | |
| SPEC 250 of 250, 358 of 358, 24 and 110 vectors | STATE §5 | model/SPEC.md l.104, 311, 525, 590 | OK | |
| 130 rulings, 285 claims, 952 Lean theorems; 26 modules, 12,058 lines, no sorry | START-HERE l.23; FIRST-ACTIONS 6 | recounted inside the zip: APPROVALS.jsonl 130 rows, CLAIMS.jsonl 285, 26 modules, 12,058 lines, 952 theorem/lemma, 0 sorry | OK | 130 rows include correction rows (INVENTORY-REPOSITORY l.16). |
| 20,000 of 20,000 agreements | FIRST-ACTIONS 5 | `dictionary_check.py` run: 20000 of 20000, max error 4.4e-16 | OK | |
| aperture in drawn units "about 53.13°" | FIRST-ACTIONS 6 | 2 x atan(1/2) = 53.13° | OK | |
| Zip "202 MB" | START-HERE l.47; FIRST-ACTIONS 6; TIMELINE 99 | 202,258,991 bytes; INVENTORY "192.9 MB" | NOTE | Same bytes; decimal against binary units. |
| Fifteen files written 21:35 to 21:56 | FREEZE final | 13 new + 2 modified, mtimes 21:51 to 21:56 | OK | |
| Run times 21:54 and 21:55; §14 at 21:56; "why all these failures?" 21:51 | FREEZE; TIMELINE | file mtimes; Three-axis transcript export 11: 21:51:53 | OK | |
| 117 events | TIMELINE l.150 | 117 numbered rows | OK | |
| Server PID 63840; page suite 508 of 508; page load times | FREEZE l.10 to 16 | not re-verifiable read-only without a browser | NOT CHECKED | |
| Capsule "16 files and a tools folder" | OH HANDOFF-CAPSULE l.208 (record, not package) | package holds 15 files and `tools/` (plus `verification/` now) | MISMATCH | |

## 2. [PROVED] claims in STATE-OF-THE-MODEL.md

All named theorems exist in the named files and every named test function exists in `py/`. Verdicts: OK; WEAK (exists but checks less than stated, or the source carries a caveat STATE drops); MISDESCRIBED.

| Claim | STATE line | Source | Verdict | Note |
|---|---|---|---|---|
| Monotone quality puts A at a pole | 29 | PROOF-HORIZONTAL-PLANE Prop. 1; test_plane `test_monotone_quality_puts_A_at_a_pole` (200 systems) | OK | |
| A = (0, 1, 0): y = 1 | 33-34 | pass3 SYNTHESIS §1 item 2 | WEAK | The source lists it under "What is proved (Q1, Q5; to be re-checked before the model uses them)"; STATE drops the caveat. |
| A's lean 0 by the half-turn | 35 | PROOF-HORIZONTAL-PLANE Thm 3; `test_A_is_at_the_centre` | OK | The test's comment calls it "Theorem 2". |
| Vertical half of Reach | 43 | pass3 SYNTHESIS §1 item 1 | WEAK | Same "to be re-checked" caveat dropped. |
| Horizontal half: lean at most ck in every direction | 44 | PROOF-HORIZONTAL-PLANE Lemma 4, Thm 5; tests `test_lean_is_one_lipschitz`, `test_reach_shape_under_bounded_transfer` | MISDESCRIBED | The first test checks Lemma 4 (its comment says "Lemma 3"). The second checks that bounded transfer of content between classes gives a square with corners 2c at the poles and sqrt2 c at the links (Remark 6, first bullet, the excluded shape), not Theorem 5's disc; no test checks Theorem 5. The source itself labels the square "(P4)" in Remark 6 while Theorem 5 derives the disc from P4, and its last section says the shape "is a premise to choose" while Remark 6 says it is ruled. |
| Square alternatives recorded as excluded | 46 | Remark 6; `test_per_axis_budget_gives_corners_at_the_links` | OK | Checks one of the two squares; the other is the test above. |
| Facts inside K | 54 | THE-SPACE Thm 2.2; `test_reach_puts_downstream_facts_inside` | OK | |
| Inside necessary, not sufficient | 55 | THE-SPACE Cor. 2.3, FORMAL-MODEL Lemma 2; test none | OK | |
| Level coordinates; hyperbolic levels | 58 | THE-SPACE Thm 3.2; three named tests | OK | |
| Π_w through A, geodesics, splits | 64 | THE-SPACE Thm 4.2; test none dedicated | OK | |
| Standing as distance; invariance | 66 | THE-SPACE Thm 4.4; two named tests | OK | |
| The 360° limit | 70 | THE-SPACE Thm 5.1; `test_surface_expressions_are_reference_points` | OK | |
| Content is the pairing | 74 | THE-SPACE Thm 6.1; `test_content_is_the_pairing` | WEAK | The test asserts `standing(f, w1) == standing(tuple(f), w1)` (the same input twice) and that two expressions differ. It never builds a following and a contradicting fact. STATE l.186 also says this test "checks the consequence" of FORMAL-MODEL Lemma 1. |
| Fact on its mirror's line | 80 | THE-SPACE Thm 7.2; `test_mirror_is_the_standard_the_fact_exactly_meets` | OK | |
| Dynamics Theorem 1 | 101 | PROOF-DYNAMICS §2; three named tests | OK | |
| Dynamics Theorem 2 (Barato and Seifert) | 102 | PROOF-DYNAMICS l.64: "exact for uniform rings, checked; conjectured in general" | WEAK | STATE gives the caveat but tags [PROVED]. |
| Dynamics Theorem 3 | 103 | four named tests | OK | |
| Dynamics Theorem 4 (Hopfield) | 104 | `test_symmetric_network_has_an_energy` | OK | |
| A recognisable loop cannot be four-cell probability flow | 107 | PROOF-DYNAMICS §3, from Theorem 2 | WEAK | Rests on Theorem 2, conjectured beyond uniform rings. |
| FORMAL-MODEL Lemmas 1, 2 | 186 | FORMAL-MODEL l.62, l.66 | OK | See the Thm 6.1 note on the test. |
| FORMAL-MODEL §12 (12.0 to 12.3) | 188-192 | FORMAL-MODEL l.605 to 645; all 8 tests in test_asymptote.py | OK | |
| FORMAL-MODEL Theorem 13.1 | 193 | FORMAL-MODEL l.699; numerical check, no test file | OK | Source statement has a typo ("each with gap τe^{−t}"); its proof gives σe^{−t}, as STATE says. |
| Playground theorem, Lemmas 1 to 4 | 194 | ontology-cube FORMAL-FOUNDATIONS-PASS-2 §3.3, §3.6 | OK | |
| Corollary 12.4 correction | 201 | FORMAL-MODEL §12 correction | OK | |
| Vocabulary: A [PROVED]; de Sitter [PROVED] | 232, 241 | THE-SPACE §1; FORMAL-MODEL §13.1 | OK | |
| C1, no escape | 270 | CLOCKS §3 = PROOF-DYNAMICS Thm 3; `test_every_cell_is_inside_the_cone` | OK | |
| C2, order preservation | 271 | CLOCKS §3 Statement 2 | WEAK | Source says Reach "can fail"; STATE says it "fails". |
| Minkowski unit cell, Reach by summing | 281 | CLOCKS §4 | OK | |

Also found: `py/test_dynamics.py` l.215 runs `unittest.main()` before the Background and Tension classes are defined, so running the file directly runs 14 tests; discovery (the package's command) runs all 19.

## 3. [TESTED-*] and [EXPLORATORY] tags

Every number under these tags matches its run's PIPELINE.md and result files (Item 1). The table lists tag and process findings.

| Claim | Package location | Source location | Verdict | Note |
|---|---|---|---|---|
| Generalization: "[OPEN] Written, not run" | STATE §3 l.177 | §9 of the same file; results.json, results_amended.json | STALE, contradicts §9 | |
| "[TESTED-SUPPORTED] The countermovement link" | STATE §3 l.162 | §9 l.308 re-tags it "as a general one" | STALE | §9 handles it; the body tag is unchanged. |
| "[EXPLORATORY] Tension ... persistence +0.56 ... size +0.66" | STATE §3 l.169 | results_amended.json H2 -0.22, H3 -0.07, 0 and 1 of 4 movements | STALE | §9's "Consequences for the tags" re-tags only the countermovement item; the tension items it refutes as general are not marked. |
| "Nothing was fitted ... so the ml-pipeline guard had nothing to block"; BG-1 "moot" | STATE §9 l.304; OPEN-ITEMS l.122 | FIRST-ACTIONS l.7 ("Fitting, scoring and holdout touches go through the ml-pipeline gates"), l.30 ("Nothing is fitted ..., but scoring is gated"); PROOF-DYNAMICS §9 ("Scoring it is fitting, which goes through the ml-pipeline gates"); generalization PIPELINE.md has no gate line | CONTRADICTION | The run was scored with no gate in Billy's words. The frozen law also uses G_OUTPUT = 2.993 (run_test*.py), a gain fitted on BLM training episodes in the tension test's post hoc variant (law_norm_parts_val.json, "post hoc variant, chosen after the first normalisation was scored"). |
| Run 2 (Amendment 1) presented as the result, "with the data bugs corrected" | STATE §9 l.306; PIPELINE; PREREGISTRATION Amendment 1 ("the valid measurement") | FIRST-ACTIONS action 2 Must-not: "change patterns ... after seeing anything; re-run with altered choices ...; call any later analysis anything but exploratory" | CONTRADICTION | The patterns were changed after a look at the run-1 series. By the package's rule run 2 is exploratory; both runs fail, so the verdict stands. |
| "All parameters are declared and none is fitted" | STATE §2 l.132 | event-study PIPELINE step 10 (size, lag-scale by grid; gains by least squares); generalization frozen gain | STALE wording | True of PROOF-DYNAMICS §10's table; not of the law as scored. |
| "Tested four times under gates" | START-HERE l.23 | octant PIPELINE l.23-25: Gate A, then Gates B and C overridden on "skull fuck the guard" | NOTE | STATE §3 says so; START-HERE does not. |
| Octant, weekly, event-study, tension tags and splits | STATE §3 | the four PIPELINE.md files and JSONs | OK | All splits and numbers confirmed. |
| §9 versus the earlier sections | STATE | | | §9 does not contradict §1 or §2's geometry or premises, as it says. It contradicts l.162, l.169 and l.177 above, and l.1 ("as frozen 21:35"). |

Earlier sentences in package files that the generalization result makes false or stale:
- START-HERE l.43: "`generalization/` (pre-registered, not run)".
- STATE l.1 "as frozen 2026-11-08 21:35 CST"; l.162; l.169; l.177 "[OPEN] Written, not run"; l.135 refutation list is met (undirected as good, countermovement does not lag) without comment.
- FREEZE l.18 "the pre-registered generalization test ..., which stays unrun for the next agent"; l.22 "gun.csv, abortion.csv, which do not exist", "no PIPELINE.md", "Nothing run".
- VERIFICATION l.36-44 and l.65-66: gun.csv, abortion.csv, PIPELINE.md, results.json, episodes_all.csv, law_errors.csv missing, "has not been run", "two of the four pre-registered movements have no chronology on disk".
- INVENTORY l.98 "current (pre-registered test, not yet run)"; l.114 `run_test.py` "current (written, not yet run)".
- OPEN-ITEMS l.32 BG-1 (closed by update); l.45 OW-1 "Finish and run the stranded generalization test", "missing: gun.csv, abortion.csv" (no update closes OW-1); l.33 BG-2 (re-ordered by the 22:05 update).
- FIRST-ACTIONS l.9 "action 2 waits on chronology agents"; l.19-30 action 2 in full; l.22 "gun.csv and abortion.csv do not exist"; l.34 action 3 input "the frozen law from action 2"; l.92 "a second system tested under the same gates (actions 2, 3)".
- Model files (frozen, not package, listed for completeness): THE-SPACE §8 "its parameters await the pipeline" and §9 presenting the law as current; PROOF-DYNAMICS §8 prediction 2 ("The countermovement lags the movement's output") without a pointer to §14.

## 4. Staleness and contradiction across the package

| Claim | Package location | Source or other location | Verdict | Note |
|---|---|---|---|---|
| THE-SPACE is version 8 | START-HERE, STATE, FIRST-ACTIONS | CM THE-SPACE.md l.3 "Model version 8"; space3d.html title "The space, version 8" | OK | |
| cone-model README "THE-SPACE.md is the model (version 7)" | CM README.md l.3 | THE-SPACE v8 | WRONG (known) | STATE §5 and VERIFICATION §5 record it. |
| FORMAL-MODEL header "Superseded ... by THE-SPACE.md (model version 7)" | CM FORMAL-MODEL.md l.1 | THE-SPACE v8 | WRONG (known) | STATE §5 records it. |
| "version" names three schemes (model/FORMAL-MODEL v1-6, THE-SPACE v7-8, SPEC v1-10) and a page version | TIMELINE 44-57, 81 "Billy on version 7" (SPEC v7) | | NOTE | Unqualified "version 7" in TIMELINE can be read as THE-SPACE v7. |
| Seal time 21:35 | README l.3; STATE l.1; INVENTORY l.1; OPEN-ITEMS l.3; FIRST-ACTIONS l.3 | START-HERE l.8 (22:00); FREEZE final; CHECKSUMS 22:08:45 | CONTRADICTION | README has no final-seal update. |
| START-HERE "Agent-written ... 21:40 CST" | START-HERE l.3 | file mtime 22:08:17; content from 22:00 to 22:10 | STALE label | |
| "From 21:35 CST no file under cone-model/, reconciliation-20261107/ or ontology-cube/ is edited by any agent" | FREEZE l.3 | 15 files written 21:35 to 21:56 (FREEZE l.33) | WRONG in the body | Contradicted by the same file's final section. |
| "Read-only over the four folders below; nothing in them was changed" | INVENTORY l.3 | OH files changed 21:39 to 22:08 (Item 1) | WRONG | The freeze list in FREEZE names three folders; checksums and INVENTORY cover four. |
| asymptote.html status | INVENTORY l.18 "history"; l.127 legacy copy "superseded by notes/cone-model/asymptote.html" | STATE l.210 "current for S10 geometry"; the two files are byte-identical | CONTRADICTION | |
| RULINGS-ALL.md: "every word of Billy's ... from 2026-10-31 to 2026-11-08" | START-HERE l.14 | RULINGS-ALL.md and rulings.csv (21:39, 262 rows) lack: 21:50 "well "three-axis" session is still running ...", 21:51 "why all these failures?", 22:05 "okay so what now", 22:10 "obelisk_real? isn't obelisk theory everything from obelisk_real and more?" | STALE, material | The 22:05 and 22:10 words re-ordered FIRST-ACTIONS and OPEN-ITEMS. Present in OH RULINGS-20261107-this-thread l.49-51. |
| 22:05 decision closed on "okay so what now" | OPEN-ITEMS l.128; FIRST-ACTIONS l.101-107 | RULINGS-this-thread l.50: "Read as acceptance of the recommendation (not an explicit ruling in his own words; recorded as such)" | NOTE | An agent reading of an ambiguous reply closes a model decision. |
| TIMELINE ends at 22:00 | TIMELINE l.152-162 | the 22:05 and 22:10 rulings and the 22:05 to 22:08 package and OH edits | STALE | |
| VERIFICATION.md as a whole | VERIFICATION | checker now PASS, 260 files, 687 paths, 0 missing | STALE | START-HERE l.27-29 still cite it. |
| VERIFICATION item 2: MERGE-PLAN.md a "package file ... not yet written" | VERIFICATION l.64 | FIRST-ACTIONS l.83, OPEN-ITEMS OW-23: a Phase 4 deliverable "never yet written" | CONTRADICTION (minor) | |
| FREEZE l.22 and FIRST-ACTIONS l.22 on what FREEZE says | | | CONTRADICTION | Item 1. |
| Chronologies arrived "after the model session went idle" | FIRST-ACTIONS l.22 | FREEZE l.29: Three-axis background agents still working until 21:51 | CONTRADICTION | |
| Obelisk_real: BG-5, OW-23, Z-17 ("`Obelisk_real` may hold more"), action 7 | OPEN-ITEMS l.36, 67, 116; FIRST-ACTIONS l.79-86 | OPEN-ITEMS 22:10 update; FIRST-ACTIONS 22:10 update (action 7 struck); Billy's 22:10 verification | STALE bodies | Z-17's sentence is now false; OW-23's merge plan survives against the zip. |
| OPEN-ITEMS 22:00 update: "New decision for Billy, to be asked first" | OPEN-ITEMS l.123 | 22:05 update closes it | STALE inside the same file | |
| BG-2 "Whether to run the second pre-registered set (the Floyd week ...; Sandy Hook ...; El Niño)" and FIRST-ACTIONS action 3 order (Floyd first) | OPEN-ITEMS l.33; FIRST-ACTIONS l.32-42 | FIRST-ACTIONS 22:05 update: El Niño first, social cases only after | STALE bodies | |
| OW-1 open | OPEN-ITEMS l.45 | test ran 21:54 to 21:55 | STALE, not closed by any update | |
| PROOF-DYNAMICS "14 tests; ... 116" against "19 dynamics tests pass" | CM PROOF-DYNAMICS l.7 and l.263 | 19 now | Internal (known) | STATE §5 records it. |
| PROMPT.md | PROMPT | updated 22:07; consistent with OPEN-ITEMS updates | OK | |
| START-HERE l.42 page versions | START-HERE | titles and headers of space3d.html, space.html, model/SPEC.md | OK | |

## 5. FIRST-ACTIONS.md: executable as written

| Action | Files and commands named | Verdict | Note |
|---|---|---|---|
| 1. Orientation | package files; `check_package.py` | OK | Ran 22:20: PASS, exit 0. Its "resolve by name search" accepts any file of that name under notes/ or handoffs/ (62 of 687 paths), so "every path exists" is weaker than it reads. |
| 2. Generalization test | PREREGISTRATION.md, both BRIEF.md, run_test.py, 02_prep.py, tension-test files, `/Users/wrm/Developer/boyd-jeff/.venv/bin/python` (exists, python3.13) | Superseded (done) | The body command is well-formed; run now it would overwrite run 1's results.json, episodes_all.csv and law_errors.csv. Only the 22:00 update says not to rerun. |
| 3. Second pre-registered set | IDEA-test-cases.md (§4 El Niño exists), INTERVENTION-20261108.md, PROOF-DYNAMICS §13 | Superseded by the 22:05 update | Data are downloads that need Billy's yes; nothing to run yet. |
| 4. One meaning per word; two clocks | R-red-team-principles.md §2 (the eight words present), survey SYNTHESIS.md wrong 9 (the six words present), CLOCKS §3 to §5 | OK | `cd cone-model/py && python3 -E -s -m unittest discover -s . -p 'test_*.py'` is well-formed from notes/, but without `-B` it writes `__pycache__` into the frozen `py/` (the checker adds `-B` for that reason; START-HERE l.41 and FREEZE l.9 give the same command). |
| 5. Crosswalk A to F | CROSSWALK.md, INVENTORY-LEAN.md §5 and §6, dictionary_check.py | OK | `python3 -I dictionary_check.py` ran: 20000 of 20000. |
| 6. Lean work | zip (exists, 202,258,991 bytes); Aperture.lean and WeekFacts.lean exist inside it; `lpair`, `lpair_eq_pair_reflectA`, `irvL_eq_irv`, `iotaL_eq_iotaE` present | OK for inputs | "Each statement compiles" is not achievable on this Mac without BG-6 (no lean, lake or elan), as the action says. |
| 7. Obelisk_real clone | RECONCILIATION-PROTOCOL.md, DECISIONS.md exist | Struck by the 22:10 update | Body left in place. |
| 8. Papers | IDEA-novelty-and-papers.md exists | OK | Not an executable action. |
| Update 22:05 | IDEA-test-cases.md §4 | OK | |
| Update 22:10 | zip path theory/proofs/lean/Obelisk/Aperture.lean | OK | Inside the zip it is under `obelisk-theory-main/`. |

Side effect noted, not fixed: the generalization run imported `tension-test/ml_pipeline/01_tension.py` and wrote `tension-test/ml_pipeline/__pycache__/01_tension.cpython-313.pyc` at 21:54, and wrote `generalization/ml_pipeline/__pycache__/`. Neither is checksummed.
