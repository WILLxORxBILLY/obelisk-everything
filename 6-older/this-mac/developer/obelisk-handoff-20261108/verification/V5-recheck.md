Agent-written 2026-11-08 by an independent re-verification agent (V5).

Read only. This file is the only thing written. Nothing was fixed, committed or sent. Gates are named here as the first, second and third gate. Times are CST (UTC-6). Line numbers are from the files as they stood at about 23:15 to 23:45 CST. Scratch work: `/private/tmp/claude-501/-Users-wrm-Developer-billy/cf9ac02c-5098-46b5-b046-b572fbab4f93/scratchpad/v5/`.

## Counts

| Item | Count |
|---|---|
| Earlier findings re-checked (V1 68, V2 about 60 non-confirmed rows, V3 55, V4 22 plus the checker audit) | about 210 |
| Earlier findings not fully resolved (PARTLY or NOT RESOLVED) | 14 (V1 3, V2 5, V3 3, V4 checker 3) |
| Billy's messages in the seven transcripts (deduplicated across forks) | 173 typed messages, plus 17 turns inside two pastes; last one 22:13 CST; none after |
| Of those, missing from RULINGS-ALL.md | 0 |
| RULINGS-ALL.md entries whose words differ from the transcript, or whose minute is wrong | 0 of 173 (one redacted key, disclosed) |
| Quoted strings scanned in the other 10 package files | 417; 244 found in Billy's messages, the rest are agent, box or zip text; about 70 on 2026-11-08 checked by hand for time and session |
| Numbers recomputed from raw result files | 64 (all match) |
| Zip claims re-checked against the zip | 52 |
| New findings: blocking | 1 |
| New findings: misleading | 7 |
| New findings: cosmetic | 11 |
| Checker run | PASS, exit 0: 383 checksums unchanged, 851 paths, 0 missing, 0 ambiguous, 4 excepted, 121 tests OK (14.3 s). The same output VERIFICATION.md records. |

## Most serious findings first

### Blocking

**N1. Two decisions are marked "closed by Billy's words, do not reopen" that his words do not close, and that STATE-OF-THE-MODEL.md marks open.**
- OPEN-ITEMS.md:144 (Z-1): "one clock or two", closed by "You tell me. Reconcile it logically and without violation". STATE-OF-THE-MODEL.md:212 says "An order to reconcile does not rule on the result", and STATE-OF-THE-MODEL.md:221 lists "one clock or two" as [OPEN].
- OPEN-ITEMS.md:147 (Z-4): the horizontal plane as the exchange-loop compass, closed by "Okay prove it then". STATE-OF-THE-MODEL.md:32 tags the compass [DECLARED] and says "An order to prove is not assent."
- Transcript: f489dab1 2026-11-08 17:35, "Okay prove it then", in answer to the box "Is the horizontal plane the compass of the system's exchange loop, with A as its balance?"; cf9ac02c 20:07, "You tell me. Reconcile it logically and without violation".
- Effect: an agent following OPEN-ITEMS will not put these two to Billy; one following STATE treats them as open. "Do not reopen" turns an order into a ruling.

### Misleading

**N2. Which question the 21:25 "yes" answered is open in two files and decided in three.**
- Open: OPEN-ITEMS.md:35 (D-2), FREEZE-20261108.md:9 and :59.
- Decided: RULINGS-ALL.md:1348 (E180 note: "'yes' answers the agent's single text question ... The box question ... is not answered"), RULINGS-ALL.md:3001 (standing-rule basis: "His words, answering 'Shall I seal and write the package now?'"), TIMELINE.md:158 (row 116, "Billy, asked 'Shall I seal ...'").
- D-2 also leaves out his own words that bear on it: "idk what do you think? time to just seal everything up and reconcile and then hand off? there's a lot going on right now" (cf9ac02c 21:23:44, E179). The box ("Run the stranded generalization test as pre-registered now?") was put at 21:21:46; the agent's text question at 21:24:09.

**N3. D-25 omits Billy's own earlier words on what the 45 degrees means.**
- OPEN-ITEMS.md:65 (D-25) and CROSSWALK-TO-OBELISK.md:41 give only "the 45 degrees part was painstakingly proven in legacy obelisk" and the zip's agent-drafted "stays OPEN".
- The zip's approved S49 row (zip:theory/APPROVALS.jsonl line 29, 2026-10-12), in his words: "yes, the perfect angles have some meaning. i don't know what that meaning is yet. Maybe Pythagorus knew. so, yes, your rec is correct". It is in the package only as verbatim inside RULINGS-ALL.md:1976. It is the most direct record of his view on the exact question D-25 asks.

**N4. Sentences put in Billy's voice, or called "his standing rule", that the package's own record calls agent readings.**
- PROMPT.md:3 says the message "says only what he has said". PROMPT.md:7: "Every fit goes through the ml-pipeline gates, with my words at each gate." His words are "Run ml-pipeline process" (E068, 2026-11-07 18:56, answering "How should the fitting step proceed?"); RULINGS-ALL.md:2977 says "That this binds every later fit is an agent's reading".
- START-HERE.md:11 (rule 3): "every input is put on a declared, normalised scale before the first fit". RULINGS-ALL.md:2985 calls exactly that "an agent's generalisation" of "You can just normalize tension".
- STATE-OF-THE-MODEL.md:156, OPEN-ITEMS.md:36 (D-3) and START-HERE.md:11 call the ungated scoring a breach of "his standing rule" that every scoring is gated. "Scoring it is fitting" is PROOF-DYNAMICS §9's sentence, agent-written. The fact (no gate line in his words) is right; the attribution of the rule's scope to him is not supported by his words.

**N5. RULINGS-ALL.md:2977 says "the four later runs each went through gates with his words".** The generalization run had no gate line in his words (D-3; `notes/cone-model/generalization/ml_pipeline/PIPELINE.md` has none), and the gating of the octant and event-study runs is itself open (D-23, D-24, OPEN-ITEMS.md:63-64).

**N6. STATE-OF-THE-MODEL.md:93 and :205 tag "Each cell holds a wave amplitude" [RULED] as a premise of the 2026-11-08 law of motion.** His "Wave amplitude" (cf9ac02c 2026-11-07 18:48) answered "What does each cell of the network hold?" about the 2026-11-07 wave-facet network, which STATE itself retires (STATE-OF-THE-MODEL.md:176, :231). What "cell" names (D-10) and whether the wave is a law (D-15) are open. Carrying it onto the excitable network is PROOF-DYNAMICS P7's step (agent-written), so it is an agent reading.

**N7. VERIFICATION.md:52 contradicts itself and FREEZE.** "Nothing in a model folder was changed by this session after the 21:35 freeze", then "the five note files this session wrote". VERIFICATION.md:22 counts `notes/ontology-handoff-20261107/` as a model folder; FREEZE-20261108.md:12, :22, :26 list this session's writes there at 21:39, 21:43, 22:08 and 22:29.

**N8. Frozen notes that the package cites still carry the withdrawn readings, and no package file warns of them.**
- `notes/ontology-handoff-20261107/HANDOFF-CAPSULE-20261107.md:216`: the 22:06 question is called "Verification", and "the obelisk-theory zip on this Mac is the whole of the prior work".
- `notes/ontology-handoff-20261107/IDEA-novelty-and-papers.md:33`: the same reading.
- Only `RULINGS-20261107-this-thread.md` got a correction (22:29). CROSSWALK-TO-OBELISK.md:107 lists the frozen reconciliation files' errors but not these two. OPEN-ITEMS.md cites CAPSULE as provenance about ten times.

### Cosmetic

- **C1.** Stale "version 7" labels: STATE-OF-THE-MODEL.md:189 names three files; OPEN-ITEMS.md:111 (OW-28), FIRST-ACTIONS.md:39 and START-HERE.md:20 name two. The third is `notes/cone-model/py/test_space.py:1` ("model version 7"). Housekeeping done as ordered would leave it.
- **C2.** CROSSWALK-TO-OBELISK.md:11 "128 rows carry a verbatim text, 2 are null"; RULINGS-ALL.md:57 "128 rows ... with words of his". In the zip, 2 rows are null and 9 are empty strings (W-067-tc, W-069-note and seven "-input" rows), so 119 carry words. RULINGS-ALL.md:69 itself counts the 9 empty. (V3 A5 made the same slip.)
- **C3.** OPEN-ITEMS.md:37 (D-4), CROSSWALK-TO-OBELISK.md:13, STATE-OF-THE-MODEL.md:181, INVENTORY.md:456: "since 2026-11-06 it [Obelisk_real] holds the restored Obelisk git repository". zip:research/history/report.md:77-78 says `~/Developer/obelisk` holds it since 6 November, and two branches were pushed to Obelisk_real.
- **C4.** CROSSWALK-TO-OBELISK.md:22: "Earlier the same day: 'i know your instinct ...'". It is the same 20:31 message (bf9d51e7), earlier in it.
- **C5.** CROSSWALK-TO-OBELISK.md:109 and VERIFICATION.md:80 call `blob/agent-pulldowns/how-will-reasons.md` "Billy's own 2026-10-16 draft". The file is a Hermes compilation (header: "Final, 2026-10-18 ... Compiled by Hermes"), which quotes his screenshot draft and records his confirmation (line 288: "It is his.").
- **C6.** VERIFICATION.md:90-93: "The three that come first: D-1, D-3, D-4". OPEN-ITEMS.md order is D-1, D-2, D-3, D-4.
- **C7.** START-HERE.md:39: the law "was scored in four runs (the gating of two of them is itself an open question, D-23 and D-24)". The octant run (D-24) scored the 2026-11-07 octant operator and wave facet, not this law; the weekly run covered 2017 to 2025, not 2012.
- **C8.** OPEN-ITEMS.md:54 (D-21), column "His words so far (verbatim, timed)": a paraphrase. His words exist: "... then we'll make one unified model" (cf9ac02c 2026-11-07 17:58, E053).
- **C9.** START-HERE.md:20, FIRST-ACTIONS.md:40, OPEN-ITEMS.md:110: "the two claims tagged proved that no test checks". STATE now tags those two [PROVED-PARTIAL], and tags about ten others [PROVED-UNTESTED].
- **C10.** RULINGS-ALL.md E118 (15:56, "Show me first", a button pick that defers) has KIND "ruling"; the package's own rule is that a deferral rules nothing. STATE-OF-THE-MODEL.md:156 tags the no-gate fact [DECLARED].
- **C11.** Times and lists of the checker: check_package.py:4-5 says rewritten 22:40; FREEZE-20261108.md:27 and INVENTORY.md say 22:31:27; the file time is 23:04:20, and FREEZE does not record the 23:04 change. INVENTORY.md's package table omits `path-exceptions.tsv` and still says `tools/` is "being changed".

## Task 1: the earlier findings, by report

### V1 (Billy's words)

| Finding | Status | Evidence |
|---|---|---|
| A1, A2 (slurs cut by ellipsis) | RESOLVED | RULINGS-ALL.md E032, E033 whole and verbatim |
| A3 (key redacted) | RESOLVED (disclosed) | RULINGS-ALL.md E047 and "How it was built"; no copy of the key anywhere in the package or notes (grep, 0 files) |
| A4 (two messages joined) | RESOLVED | separate entries E074, E075 |
| A5 ("why are there dots" cut) | RESOLVED | E048 whole; TIMELINE.md:64 quotes only the question, as a quote |
| A6, A7, A8 | RESOLVED | STATE-OF-THE-MODEL.md:229 "what ???"; :212 and OPEN-ITEMS.md:87, :144 without the added period; TIMELINE.md:63 "This one" |
| A9 (Z-13 truncated) | PARTLY | still cut, now disclosed: OPEN-ITEMS.md:154 "sentence cut here" |
| A10, A11, A12 | RESOLVED | TIMELINE.md:119, :149, :158 whole |
| T1 to T5 (playground heading times) | RESOLVED | every RULINGS-ALL entry minute equals the transcript (my script: 173 of 173) |
| T6, T7, T8 | RESOLVED | TIMELINE.md:59 (17:53), :122 (18:35), :158 (21:25) |
| M1 to M34 (missing messages) | RESOLVED, except M12 PARTLY | all present (my extraction found no Billy message outside RULINGS-ALL). M12: E049 records the 5,080-character paste by its first line only; its "map 1:1 to an invariant" principle is in no package file |
| R1 ("okay so what now") | RESOLVED | OPEN-ITEMS.md:34 (D-1); TIMELINE.md:170 |
| R2 (Obelisk_real question) | RESOLVED in the package | OPEN-ITEMS.md:37 (D-4); START-HERE.md:3; PROMPT.md no longer asserts it. Frozen notes still do (N8) |
| R3, R4, R5, R6, R8, R11 | RESOLVED | STATE-OF-THE-MODEL.md:26, :34, :35, :50, :75, :91, :92; OPEN-ITEMS.md D-5 to D-9, D-12 |
| R7 ("one message only") | RESOLVED | OPEN-ITEMS.md:62 (D-22); RULINGS-ALL.md standing-rule basis |
| R9, R12 | RESOLVED | OPEN-ITEMS.md:63, :64 (D-23, D-24); STATE-OF-THE-MODEL.md:123, :132 |
| R10 (two open questions at 21:25) | PARTLY | D-2 open, but RULINGS-ALL.md:1348, :3001 and TIMELINE.md:158 decide it (N2) |
| Note: self-check compared against notes | RESOLVED | RULINGS-ALL.md built from transcripts by `tools/build.py`; my independent extraction agrees |
| Note: session-name mapping | RESOLVED | transcript ids and paths given in RULINGS-ALL.md and TIMELINE.md tables; fork parentage checked (5a73fd01 entries carry sessionId bcdfd124; bf9d51e7, 620507ce, ced04a9b carry cf9ac02c) |

### V2 (numbers and claims)

| Finding | Status | Evidence |
|---|---|---|
| 1. Ungated scoring declared acceptable | RESOLVED (but see N4 on whose rule) | STATE-OF-THE-MODEL.md:156; OPEN-ITEMS.md:36, :77 |
| 2. Amended run presented as valid | RESOLVED | STATE-OF-THE-MODEL.md:158 [EXPLORATORY] |
| 3. H3 Holm p | RESOLVED | STATE-OF-THE-MODEL.md:157 "0.66"; results.json 0.6626 |
| 4. Missing late words | RESOLVED | RULINGS-ALL.md E183 to E190; rulings.csv rows to 22:13 |
| 5. Checksum time | RESOLVED | FREEZE-20261108.md:23, :29 |
| 6. Stale bodies across files | RESOLVED | START-HERE.md table row for generalization; FREEZE rewritten; VERIFICATION rewritten; OW-1 gone, OPEN-ITEMS.md:160 |
| 7. Theorem 5 test misdescribed | RESOLVED | STATE-OF-THE-MODEL.md:49; OPEN-ITEMS.md:110 |
| Numbers table: 21:35 and 21:20 and 21:05 times, 22:10 label, 150 against 142, zip units, counts | RESOLVED | TIMELINE.md:21; STATE-OF-THE-MODEL.md:155; INVENTORY.md:453; OPEN-ITEMS.md:26 (recounted: 25, 7, 30, 17, 13, 2, all match the tables) |
| [PROVED] weaker-than-stated rows | RESOLVED | STATE retagged PROVED-UNTESTED / PROVED-PARTIAL (:39, :48, :65, :77, :100, :101, :217) |
| test_dynamics `unittest.main()` | RESOLVED as open work | OPEN-ITEMS.md:112 (OW-29); STATE-OF-THE-MODEL.md:188 |
| Stale version labels | PARTLY | three files, two named in the housekeeping (C1) |
| asymptote.html status contradiction | PARTLY | STATE-OF-THE-MODEL.md:186 says "INVENTORY in this package calls it history"; INVENTORY.md:18 now calls `notes/cone-model/asymptote.html` "current" (only the legacy copy at INVENTORY.md:140 is "history"). STATE's sentence is now wrong |
| Test-comment mislabels (`test_plane` "Theorem 2", "Lemma 3") | NOT RESOLVED | `notes/cone-model/py/test_plane.py:103`; frozen, not listed for later |
| Capsule "16 files" and other stale sentences in frozen model files | NOT RESOLVED (by design, frozen) | not listed for later except the version labels; see also N8 |
| Missing `-B` in the test command | RESOLVED | START-HERE.md "Its tests" row has `-B` |
| Bytecode side effect | RESOLVED as record | FREEZE-20261108.md:51 |

### V3 (the zip)

| Finding | Status | Evidence |
|---|---|---|
| 1. Aperture as the meaning of 45° | RESOLVED | CROSSWALK-TO-OBELISK.md:38-41; STATE-OF-THE-MODEL.md:56-58; OPEN-ITEMS.md:65 (but N3) |
| 2. S8 | RESOLVED in the package | CROSSWALK-TO-OBELISK.md:42; STATE-OF-THE-MODEL.md:55; THE-SPACE (frozen) still says "(S8)" and STATE says so |
| 3. Obelisk_real from the README | RESOLVED | OPEN-ITEMS.md:37 (with a small misreading, C3) |
| 4. Current position not conveyed | RESOLVED | CROSSWALK-TO-OBELISK.md:19-21; all quotes found in zip:CURRENT.md:23, :25, zip:theory/current.md:9, :11, :31, :33 |
| 5. W-054's verbatim | RESOLVED | CROSSWALK-TO-OBELISK.md:56; OPEN-ITEMS.md:94; zip row verbatim "3" |
| A1 to A4, A6 to A10, A12 to A15, A17 to A24, A26, A28 to A34 | RESOLVED | CROSSWALK-TO-OBELISK.md §1 to §5; each re-checked below |
| A5 (approvals row breakdown) | PARTLY | breakdown now right except "128 rows carry a verbatim text" (C2) |
| A11 ("only self-dual one") | RESOLVED | START-HERE no longer says it |
| A16 (T15 arithmetic) | NO LONGER APPLIES | not cited in the package |
| A25 (CL-186 cut before "and common unit") | PARTLY | CROSSWALK-TO-OBELISK.md:39 states the common unit; the frozen INVENTORY-REPOSITORY still truncates; CROSSWALK.md:107 does not list this one |
| A27 ("nothing the model needs") | RESOLVED | D-4 open |
| B1 to B8 | RESOLVED | CROSSWALK-TO-OBELISK.md:27-34; OPEN-ITEMS.md:114 (OW-31) |
| C1 to C12 | RESOLVED | CROSSWALK-TO-OBELISK.md:19-21, :48-66; OPEN-ITEMS.md D-9, D-10, D-11, OW-30, RQ-4, RQ-9 |
| D ("rules = entropy") | PARTLY | found and attributed (CROSSWALK-TO-OBELISK.md:109), but the blob file is misdescribed (C5) |

### V4 (adversarial read and checker)

| Finding | Status | Evidence |
|---|---|---|
| B1 order of first actions | RESOLVED | START-HERE.md:17-20, PROMPT.md:7, FIRST-ACTIONS.md:13-17 give one order |
| B2 run the generalization test | RESOLVED | FIRST-ACTIONS.md:24 "Must not ... rerun"; OPEN-ITEMS.md:77, :160 |
| B3 decision closed on "okay so what now" | RESOLVED | OPEN-ITEMS.md:34 |
| B4 gate waived by the package | RESOLVED | OPEN-ITEMS.md:36 |
| M1, M2, M3, M6, M7, M8, M9, M10, M11 | RESOLVED | D-4; CROSSWALK-TO-OBELISK.md:15; RULINGS-ALL E183 to E190; VERIFICATION rewritten; FIRST-ACTIONS.md §4 (tension "say plainly"); STATE-OF-THE-MODEL.md:158, :162; START-HERE.md:11 rule 5 |
| M4 checksum state includes post-seal edits | RESOLVED as record | FREEZE-20261108.md:22-29; the 23:11 list again absorbed the 22:29 edit, and says so |
| M5 time labels later than files | NO LONGER APPLIES | the "Update" sections are gone |
| C1 to C7 | RESOLVED | STATE :157; TIMELINE :158; headers; `-B`; `aperture_selfDual_iff`; CROSSWALK :11; README |
| Checker (a): package, raw, pickles, logs, figures not covered | RESOLVED | check_package.py:61-77; 383 files = 356 in the four folders + 27 package files (my count) |
| Checker (a): zip, transcripts, venv not hashed | NOT RESOLVED | INVENTORY.md:453 "No checksum is recorded for it" |
| Checker (a): list regenerated by the same session, no date, absorbs edits | NOT RESOLVED | check_package.py:285-288; FREEZE-20261108.md:29 |
| Checker (b): name search, first base wins | RESOLVED | check_package.py:151-164 (ambiguous now fails) |
| Checker (c): block-quote skip, unbackticked paths | RESOLVED | check_package.py:181-187 (only `~~~~` fences, used only in RULINGS-ALL.md and VERIFICATION.md); unbackticked tokens now matched |
| Checker (d): `:N` and "line N" references not checked | NOT RESOLVED | check_package.py:118, :207, :219, :231 strip `:N`; prose "line 104" is never read. I checked them by hand: every zip line number cited in CROSSWALK, OPEN-ITEMS and STATE is right, and all 130 APPROVALS line numbers in RULINGS-ALL.md are right |

## Task 2, fresh checks

### (a) Billy's words

- Extraction: my own script over the seven JSONL files, V1's method (user entries that are not tool results, reminders, task notifications, cross-session messages, interruption markers or harness records; plus queued prompts), deduplicated by text and second, credited to the first session that typed it.
- Result: 173 typed messages. Every one is an entry of RULINGS-ALL.md, with the same text (whitespace and quote style normalised) and the same CST minute. Session credit right for all, playground against playground fork included. The 21 transcript items not in RULINGS-ALL are all non-Billy (side-session events, "[Request interrupted by user]", subagent hand-backs, the agent-written playground seed).
- After 22:11 CST: only the side chat's "have we done anything with divergence theorem yet?" (22:11:48) and "what about queen's rule and king's property?" (22:13:02); both are E189, E190, both in rulings.csv and TIMELINE.md:174. The main transcript has no message of his after 22:11:07 (checked to 23:12).
- In the other files: 417 quoted strings; the 244 that occur in his messages all match verbatim. Hand-checked for time and session, weighted to 2026-11-08: D-1 to D-4 (21:25:48, 21:59:17, 21:59:55, 22:06:19, 22:11:07), Z-1 to Z-11, every [RULED] line of STATE (14:06, 15:10, 15:38, 16:12, 16:31, 16:35, 17:07, 17:35, 17:40, 18:28, 18:31, 18:50, 19:42, 19:45, 19:58, 20:04, 20:07, 20:10, 20:21, 20:27, 20:32, 20:37, 20:57, 21:00), FREEZE rows (21:50, 21:51), TIMELINE rows 113 to 137, CROSSWALK's 20:31 and 20:55 quotes. All right to the minute.
- The agent and box questions quoted beside his answers (16:12, 17:07, 17:35, 17:40, 20:04, 21:21, 21:24, 21:56, 21:58) match the transcripts.
- Not verbatim: OPEN-ITEMS.md:154 (cut, disclosed); STATE-OF-THE-MODEL.md:113 (ellipsis); OPEN-ITEMS.md:54 (paraphrase, C8); "Founder rulings, verbatim: None." (OPEN-ITEMS.md:38, CROSSWALK-TO-OBELISK.md:42) joins the zip's heading and the next line.

### (b) Decisions presented as made, and Billy's voice

N1, N2, N4, N5, N6 above. Also: STATE-OF-THE-MODEL.md:200 tags the definition "downstream: within or on a fact's cone" [RULED]; his words are "the ontology is determined downstream of the axiom" (15:10), and the definition is FORMAL-MODEL's. No other [RULED] tag rests on a question or a shrug.

### (c) Numbers, recomputed from the raw files (all match)

- Generalization run 1, from `episodes_all.csv` and `law_errors.csv`: H1 31 after, 22 before, 23 same week; sign-test p 0.1358, Holm 0.543; H2 rho -0.1894 (n 141); H3 rho +0.0752 (n 108), Holm 0.663; H4 61 better, 81 worse, p 0.961; 142 scored (51, 35, 31, 25), 150 drawn (55, 37, 32, 26); predicted sign 3, 1, 3, 1 of 4.
- Run 2, from the amended files: 26, 29, 22; p 0.705; rho -0.2175 (141), -0.0655 (109); 61 against 81; signs 1, 0, 1, 1.
- Chronologies: 142, 88, 113, 107 rows; qualifying 95, 55, 60, 53; BLM 413 + 71 + 102 = 586.
- Frozen constants in `run_test.py`: G_OUTPUT 2.993 (= law_norm_parts_val.json undirected output gain 2.9928); BSTAR 0.95 x 2.412 (= 2.2914, the undirected b_star).
- Event study: 0.797, 0.751, 0.677 (tuned undirected), 0.594, 0.857; holdout 0.961, 0.820, 0.894, 1.015; 9 of 14, 4 of 10, 5 of 5; pro-police 4 of 5; attention before protests 6 of 10, 2 of 5; Floyd 5.59 against 2.70.
- Weekly: 469 weeks, 157 / 104 / 208; 1.000; S1 1.016 and 1.006; Hawkes 8.17.
- Tension: +0.557 (p 0.018; x 6 = 0.11), +0.508, +0.663 (p 0.002); EPU -0.375, -0.609; autocorrelation -0.11, 0.19, 0.91 against 0.54; attention +0.336 (p 0.145, n 12); law with tension 0.628, 0.756; tension 5.59 at Floyd; normalised 0.663, 0.682; per part 0.663, 0.641; gain -1.25.
- Octant: tuned 1.34, 2.03, 2.21, 2.74; holdout 1.60; 40 transitions.
- Not checked: "size 4, lag-scale 1" of the frozen law (not found in `run_test.py`; it may come from an imported module); "worse on 7 of 8"; the 508-test page suite (needs a browser).

### (d) Obelisk claims

Re-checked in the zip with zipfile (nothing extracted or run): 10,528 files; members stamped 2026-11-08 19:16 CST (UT extra field); CURRENT.md:5 "As of 2026-11-07. Owner: optimus."; 130 approval rows (33 S keys with S54, INTERIOR, INTERIOR-SCOPE, W-001 to W-084, 11 correction rows; 2 null, 9 empty, C2); 285 claims (199, 64, 22); 26 modules, 12,058 lines, 952 theorems and lemmas, 0 `sorry`; Interior.lean 181; TC-001 to TC-030; C-001 to C-039 all "status: open"; HANDOVER.md:51 "238 passed, 1 known failure, 2 skipped"; WILLS-WORDS 1,305 lines; Markdown 15,964,523 bytes.

Aperture and the 45 degrees: `aperture_selfDual_iff` at Aperture.lean:33 (s > 0, round cone, Euclidean `pair`, iff s = 1); `selfDual_iff` at Interior.lean:125; `selfDual_only_slope_one` at Consequences.lean:143; `dual_trunc` in Interior.lean (not in Aperture.lean, as CROSSWALK implies by context; harmless); W-073 binding names "aperture" among the nine, "not adopted", fixed-ray encoding, not rechecked under TC-030, "The tenth item (CL-209) is not decided". RULES.md:114 (D11, G33), :152 "(part of the ruling)", :157 "The meaning of the 45° angles stays OPEN ... moves the question rather than answering it", = CL-177 (approved). What the zip says the 45 degrees means: nothing settled; its approved text says open, and Billy's own S49 words say "i don't know what that meaning is yet" (N3).

Obelisk_real: F-git-topology-roots.md:104 ("private raw record", 176,178 records, 17 GB, on the old founder account); README.md:234 and :226; obelisk-program-review.md:137; history/report.md:78 and :122 (with C3). S8: an unrelated staging ruling; the 2026-09-30 sentence is at seal.md:19 under "## Founder rulings, verbatim" / "None. Will did not say "let me rule."". S19, W-019, W-034, W-039, W-055, W-054, W-029, W-053, W-036, W-037, W-038, W-056, W-014, W-050, S31, S46, S49, W-081, W-016 verbatims and dates match. CL-070, CL-172, CL-180, CL-186, CL-011, CL-184 (retired), CL-194 match. WeekFacts.lean:404-406 "candidate reading ... Not adopted; the adopted interior result uses `pair`". theory/current.md:31-33 research proposal wording. Current position (CURRENT.md:13, :23, :25; operating-state.json:8-21) matches CROSSWALK-TO-OBELISK.md:21.

### (e) Internal consistency

N1, N2, N7, C1, C6, C9 above. An agent reading START-HERE, then PROMPT, then FIRST-ACTIONS now meets one order (orient, check, D-1 first, one at a time, no modelling). The one place it would act wrongly is N1: it would skip Z-1 and Z-4. It would also cite CAPSULE lines that N8 says are withdrawn.

### (f) The checker

Read in full (331 lines). Run once: PASS, output identical to VERIFICATION.md:33-50. VERIFICATION's PASS claim is honest as output; its description is accurate except where noted. What it still does not check:
- **Each path is checked once per file, in the first section it appears in** (check_package.py:234-237, key `(md, tok)`, regardless of the heading's folder). My probe (`scratchpad/v5/scripts/probe.py`, importing the checker's own functions) finds 15 later occurrences in INVENTORY.md that would not resolve in their own section (for example INVENTORY.md:185, :194-205, :294-307, :435). Most are prose mentions, so nothing is broken today, but "every path resolves to exactly one existing file" holds only for first occurrences.
- **Exceptions are keyed by file and token, not line** (check_package.py:239, :264-265): any later use of the same token in RULINGS-ALL.md would be excepted silently.
- Line references (`:N`, "line N") are stripped or never read.
- Billy's words: not checked; the builder's self-check (`tools/build.py`) is not run by the checker (correctly, since it writes files).
- `rulings.csv`, `tools/*.py` and `verification/*.md` are not path-checked (only top-level `.md`).
- The zip, the transcripts and the interpreter are not hashed; the checksum list is regenerated by the same session and has no date line.
- Agreement between files, and between the text and the model (N1, N2, N7 all pass).

`path-exceptions.tsv`, each line:
- RULINGS-ALL.md `no/`: fair (his own words, L14).
- RULINGS-ALL.md `tools/context/`: fair reason, but not needed: the folder is in the zip (`tools/context/`), and the row sits under a heading with `zip:`, so the zip lookup would have passed it.
- RULINGS-ALL.md `PROTOCOL.md`: fair; the zip has five files of that name.
- RULINGS-ALL.md `records/runs/20261030-activation-measurement-scope/WILL-CLARIFICATION.md`: fair; the folder is in the zip (brief.md and three reviews), the file is not.

## Where I could not check, and why

- Obelisk_real: not on this Mac.
- The 508-test page suite and page contents: need a browser; not re-run.
- The 34 legacy Obelisk quotes and the two blob lines in RULINGS-ALL.md: only S49, S8's source sentence and the blob lines 195 and 288 re-read; the builder reports 34 of 34 and 2 of 2.
- The 9 machine-rule quotes from `/Users/wrm/Developer/AGENTS.md`: outside the seven transcripts.
- The frozen law's "size 4, lag-scale 1": not located in the run script.
- No pipeline script and no builder script was run.

## Verdict

Not ready to hand off yet. The record of Billy's words is now sound: complete through 22:13 CST, verbatim and to the minute. The numbers hold. The zip claims hold, apart from small slips. Before handoff: N1 must be fixed. It is two rows in OPEN-ITEMS that close decisions his words do not close. N2 to N8 are short edits, and each changes what an agent or Billy would read as decided or as his. The cosmetic items can wait.
