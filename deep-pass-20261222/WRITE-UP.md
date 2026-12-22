# What the Obelisk algorithm is

Agent-written. Version 4, 2026-12-22. Readers are still working through the older folders, so this can change. `COVERAGE.csv` shows what has been read. `NOT-READ.md` lists what each reader skipped.

A script checked every quote here word for word against its file. Times are UTC, from the saved session files where they exist. "Proved" means that the source says it is proved. No proof and no program was run again.

## In short

The Obelisk algorithm is **one test, run in a loop**. The clearest written version is from Dec 18, 19:23. It says "The entire algorithm follows." and gives six steps (Q35).

| Step, as written | In plain words |
|---|---|
| 1. Specify what is admissible. | Say which cases are possible. |
| 2. Specify what survives observation. | Say what you keep of each case. That is the record. |
| 3. Find two possibilities that collide. | Find two cases that look the same in the record. |
| 4. Determine whether they disagree on something required. | See if they need different answers. |
| 5. Derive the least additional distinction that separates them. | If they do, add the smallest thing that tells them apart. |
| 6. Repeat after composition. | Put things together, and run it again. |

If there is no such pair, the record forces the answer.

**Every run ends with four answers** (Q4 to Q7, Q32): what is forced, what you supplied yourself, the smallest repair, and the next thing that cannot be reduced. To find what you supplied, take away each assumption in turn and see if the result survives (Q42).

**A "no" is a result.** When the test fails, it gives the pair that breaks the claim, and then the exact thing that must be added (Q36).

**Where it starts.** One axiom: "The singular axiom from which it has all propagated." (Q53). Charge and otherness: one thing is other than another (Q10). The algebra is "binary x sign" (Q51). There is no clock, no distance and no number at the start (Q11). Shape and motion must come out of it.

**What it cannot do.** It cannot choose the question (Q12, Q13). It cannot say whether nature supplies the missing thing (Q37).

## How the parts fit

On Dec 13 a session was asked to "compile the actual Obelisk algorithm from binary × sign in its entirety" (Q50). It built Core (Q49). Its answers describe one machine with two parts.

1. **The algebra.** "binary x sign" (Q51): an exchange, and a sign. "The crossing bit implements AND. Disagreement implements XOR. With constants, those operations can express any finite Boolean function." (Q52, Q45)
2. **The test.** The same session's first answer: "it determines whether the record contains enough information to recover that answer. If it doesn't, it produces a counterexample exposing the missing distinction." (Q47, Q1, Q38)

The `.obl` language writes the same two parts down. Its two operations, `other` (XOR, disagreement) and `change` (AND, the crossing), are the algebra. Its one judgement outside the language, `recover(record, query)`, is the test (Q18).

## The same algorithm in eight places

| Date | Where | What it says |
|---|---|---|
| Dec 12 | `Obeliskal-Theory` glossary (Q1) | "tests whether a requested answer is constant on each class of cases with the same available record" |
| Dec 13 | Session "Locate the Obelisk algorithm" (Q47 to Q50, Q52, Q53) | First answer: the algorithm decides "whether the record contains enough information to recover that answer". Asked to compile it "from binary × sign in its entirety", the session built Core. |
| Dec 13, 12:31 | Session "Write A Theorem", asked to use the algorithm only (Q2) | "If two cases share a record and require different answers, that record is insufficient." |
| Dec 17 | v7 referee note (Q36, Q38) | The same test. Core "returns the collision, the minimum probe that repairs it, and the smallest observation-preserving quotient" |
| Dec 17 or later | v7 `CANON.md` (Q4 to Q7), and a study README (Q39) | "What is forced?", "What is supplied?", "What is the minimum repair?", "What is the next irreducible reduction?" |
| Dec 18, 19:23 | The closing synthesis of session COMPARISON (Q35) | The six steps above |
| Dec 21, 00:11 to 00:27 | The `.obl` conversation (Q3, Q8, Q33) | "Strip everything supplied." Then "exhibit the recovery", or show "exactly what is missing" |
| No date | A Lean file (Q40) | Names the three parts in the program: `collision`, `protection` (smallest repair) and `closePartition` (smallest state to keep) |

No other list of steps found so far disagrees. The name is sometimes used for something narrower: the signed multiplication inside Core (`S-sessions-042-065`), or one rule for which pair acts next (`S-sessions-048-055`).

## How the versions relate

| Version | Date | What it did |
|---|---|---|
| v4 | Dec 8 to 9 | Set the starting point: expressions exist, they may compete and compose, energy drives them, and time is not the main driver (Q14). The test is not in it by name. |
| v5 and v6 | v5 by Dec 5, v6 Dec 15 | Hold the test as a proved statement (Q15). v6 took it over from v5 with "Proofs unchanged" (Q16). |
| Core | Dec 13 | Runs the test on finite tables (Q17, Q38). It was compiled from binary × sign when a session was asked for the algorithm "in its entirety" (Q49, Q50). The "Frozen" package is the first version, with 9 source files. The later one has 12. |
| v7 | Dec 17 or later | `CANON.md` turns the test into the four-question loop (Q4 to Q7). |
| `.obl` | Dec 18 to 20 | Turns the test into a language. A question is built from `input`, `other` (do the two differ?) and `change` (are both true?). One judgement stands outside it: `recover(record, query)` (Q18). A larger 32-word version runs for finite tables (`reports/A-obl-001.md`). |
| `.obl`, Dec 21 | Dec 21 | Makes each expression one AI session with a private context, and cuts the 32 words to 31 (Q19). It is not built yet (Q20). |

## The notebook page

Under "Model Calls" the page says: "X is. List Y and Z that aren't. X is not. List Y and Z that are." It puts a thing beside what it is not. The first answer about the page (Dec 20, 02:32) makes the same link: "You're trying to obtain the identity of something through its relationships to alternatives." (Q43, Q44). That answer was hidden in the session copy. Its text is in the saved session file. A second answer, 16 minutes later, said the first had overstated how far the drawings were ahead of the mathematics (`S-sessions-048-009`). The page itself has no date. The second answer says the drawing was shown to another tool on Dec 9 (Q21).

## What is not settled

1. **What makes the next thing happen.** The test shows which next steps are possible. It does not make one happen (Q22). The Dec 21 morning text adds that least cost and symmetry do not choose one either. It keeps every compatible next state, because picking one would add a rule (Q34).
2. **"100% deterministic".** Proved for the small language (Q23). Refuted, in the running version, for the claim that the complete present state always forces one direction (Q24). Not established for the axioms alone (Q25).
3. **How much comes from otherness alone.** Many sessions asked, round after round, whether charge or otherness alone forces something. Most rounds needed something added, and the test says exactly what (for example reports `S-sessions-026`, `033`, `035`, `038`, `046`). The final summary of one of them says time, gravity and full quantum mechanics are not established this way (Q26).
4. **Two `.obl` designs, both dated Dec 21.** One is the 31-word session language. The other is a language that finds the smallest state you must keep (Q27). Nothing read so far says which one wins.
5. **Is, isn't, both, neither against forced true, forced false, free, impossible.** Some text treats these as the same four things (`B-recovery-exports-002-007`). The Dec 21 text says that a translation must be chosen first (Q28).
6. **How old the idea is.** The older folders are being read now. One Nov 17 note asks if the algorithm is an "anti-signal walk" that finds its way by exclusion (`J-extra-055-005`). That is a lead, not a finding.

## The leads from the first session

- **Notebook page:** found and read from the photo, `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/WholePicture/Notebook.jpg`. The cone, the orbit, "Model Calls" and "This is top down" are all on it. The first answer about it was hidden in the session copy, and is now recovered (Q43).
- **"STRIP AWAY THE SUPPLIED ...":** found in session `01a29078`. That run ends on ".obl. Ground everything in .obl." (Q29). The line "The language is the logic is the math is the meaning is the memory" is in the other session, `01a29203` (Q30).
- **The 32-word test:** most likely the demand to list the 32 words with their definitions (Q31). It is in 16 of the 150 saved session files. The full list is in `reports/A-obl-000.md`.
- **The Dec 8 message:** found in the original print of that conversation (Q14).
- **`CANON.md` and `obelisk-core`:** both are the algorithm. Core runs the test, and `CANON.md` is the loop around it. Core was built on Dec 13 (Q47 to Q49). Neither is the origin, because the test was already proved in v5.
- **"v6 has no running version":** v6 holds the proof. A word search of its program files for "collision" found only two game scripts (`engine/games/check.py`, `response_game.py`), and neither is a general program for the test. The general program is `obelisk-core`, in another folder. The readers of the v6 documents found no other statement of the algorithm in them.

## The Codex recovery count

The newest `README.md` in the 3.26 GB set (master v10) says that 177 of 891 gaps are open. The gap list beside it gives the same count: 177.

## Sources

The full quotes are in `claims/WRITE-UP.jsonl`.

| Id | Date | File | Line or message |
|---|---|---|---|
| Q1 | 2026-12-12 | `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md` | 5 |
| Q2 | 2026-12-13 12:31 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 4185 (45.2.3059) |
| Q3 | 2026-12-21 00:11 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3086 (main.md message 7776) |
| Q4 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 19 |
| Q5 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 20 |
| Q6 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 21 |
| Q7 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 22 |
| Q8 | 2026-12-21 00:27 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3276 (main.md message 7783) |
| Q9 | 2026-12-12 19:24 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/33` | 630 (33.1.6398) |
| Q10 | 2026-12-12 02:12 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 1118 (45.2.305) |
| Q11 | 2026-12-20 01:07 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/15` | 765 (15.1.979) |
| Q12 | 2026-12-13 12:31 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 4218 (45.2.3059) |
| Q13 | 2026-12-13 12:31 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 4220 (45.2.3059) |
| Q14 | 2026-12-08 | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/downloads/new-project-gemini-v4-session-print.txt` | 184 |
| Q15 | 2026-12-05 or earlier | `6-older/20261222-repo-obelisk-v5/Obelisk/Recovery.lean` | 5 |
| Q16 | 2026-12-15 or earlier | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean` | 2 |
| Q17 | 2026-12-13 | `3-studies/apps-and-tools/earlier/obelisk-core/README.md` | 34 |
| Q18 | 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` | 22 |
| Q19 | 2026-12-21 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md` | 74 |
| Q20 | 2026-12-21 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md` | 73 |
| Q21 | 2026-12-20 02:48 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 2452 (6.1.6061) |
| Q22 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3976 (main.md message 8233) |
| Q23 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3920 (main.md message 8233) |
| Q24 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3929 (main.md message 8233) |
| Q25 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3931 (main.md message 8233) |
| Q26 | 2026-12-18 17:07 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 15097 (45.3.12603) |
| Q27 | 2026-12-21 | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/01_MASTER_DOSSIER_DOCS/OBELISK_SESSION_FULL_DOSSIER.md` | 255 |
| Q28 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3972 (main.md message 8233) |
| Q29 | 2026-12-20 13:34 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 21417 (6.1.14205) |
| Q30 | 2026-12-20 13:33 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 6320 (5.1.17080) |
| Q31 | 2026-12-20 11:58 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 16284 (6.1.12961) |
| Q32 | 2026-12-17 17:10 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/29` | 5716 (29.1.13198) |
| Q33 | 2026-12-21 00:11 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3258 (main.md message 7776) |
| Q34 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S07.md` | 2094 |
| Q35 | 2026-12-18 19:23 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` | 10704 (28.2.815) |
| Q36 | 2026-12-17, 03:45 | `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` | 112 |
| Q37 | 2026-12-17 | `3-studies/whole-picture-and-reviews/grand-synthesis-1218-d/Turns.tsv` | 65 |
| Q38 | 2026-12-17 | `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` | 110 |
| Q39 | 2026-12-17 or later | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-paper-discovery-20261220/works.csv` | 8230 |
| Q40 | date unknown | `3-studies/outside-problems/lane3-dynamic-ports-noisy-synthesis-and-approval/lean/ObeliskAlgorithmForcedSynthesis.lean` | 13 |
| Q41 | 2026-12-18 19:23 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` | 10659 (28.2.815) |
| Q42 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 19 |
| Q43 | 2026-12-20 02:32 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js` | 6.1.5690 |
| Q44 | 2026-12-20 02:32 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js` | 6.1.5690 |
| Q45 | 2026-12-13 | `3-studies/apps-and-tools/earlier/obelisk-core/README.md` | 33 |
| Q46 | 2026-12-13 | `3-studies/apps-and-tools/earlier/obelisk-core/PROVENANCE.md` | 3 |
| Q47 | 2026-12-13 14:08 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.146 |
| Q48 | 2026-12-13 18:05 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.6364 |
| Q49 | 2026-12-13 18:22 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.6583 |
| Q50 | 2026-12-13 18:07 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.6373 |
| Q51 | 2026-12-12 07:55 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/40` | 742 (40.2.1317) |
| Q52 | 2026-12-13 18:40 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.6728 |
| Q53 | 2026-12-13 17:25 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` | 22.1.5189 |

## What has not been read, and what is missing

- **Reading packs:** `COVERAGE.csv` lists every pack and whether it has been read. `PACK-CONTENTS.csv` says which file is in which pack. `NOT-READ.md` gives what each reader skipped or only skimmed.
- **Text found only in PDFs, web pages, tables and data files** is in packs `J-extra` (current) and `K-older-extra` (older).
- **Hidden session messages:** 567 requests and answers that were marked `[withheld]` in the session copies were recovered from the saved session files (packs `L-withheld`). This includes the Dec 13 session that built Core. 327 are still hidden, because their sessions have no saved file here.
- **Left out of the packs:** progress notes inside the 150 saved sessions, exact repeats, raw number files (`DATA-FILES-NOT-READ.csv`), generated or outside data (`EXTRA-TEXT-NOT-READ.csv`), `.obl` programs and tables, program code, logs, and images other than the notebook page.
- **One quote failed the check:** `F-outside-012-028`. It is not used.
- **Cut off:** two outside papers, `2609.37699.pdf` and `2612.02613.pdf`, cannot be opened.
- **Not in this repo:** v8, most of the v7 source, the October raw record of about 8 GB, and the ArkenOS folder where the D1 to F22 list was written.
