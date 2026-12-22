# What the Obelisk algorithm is

Agent-written. Version 2, 2026-12-22. Readers are still working through the collection, so this can change. `COVERAGE.csv` shows what they have read.

A script checked every quote here word for word against its file. "Proved" means that the source says it is proved. No proof and no program was run again.

## In short

The Obelisk algorithm is **one test, run in a loop**. The clearest written version is from Dec 18, 19:23 UTC. It says "The entire algorithm follows." and gives six steps (Q35).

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

**A "no" is a result.** When the test fails, it gives the pair that breaks the claim, and then the exact thing that must be added. That is what it is built to give (Q36).

**Where it starts.** Charge and otherness: one thing is other than another (Q10). There is no clock, no distance and no number at the start (Q11). Shape and motion must come out of it.

**What it cannot do.** It cannot choose the question (Q12, Q13). It cannot say whether nature supplies the missing thing (Q37).

## The same algorithm in seven places

| Date | Where | What it says |
|---|---|---|
| Dec 12 | `Obeliskal-Theory` glossary (Q1) | "tests whether a requested answer is constant on each class of cases with the same available record" |
| Dec 17, 03:45 | v7 referee note (Q36, Q38) | The same test. The Core program "returns the collision, the minimum probe that repairs it, and the smallest observation-preserving quotient" |
| Dec 17 or later | v7 `CANON.md` (Q4 to Q7) | "What is forced?", "What is supplied?", "What is the minimum repair?", "What is the next irreducible reduction?" |
| Dec 17 or later | A study README. Only an excerpt is here (Q39) | "Every theorem follows the **Obelisk Algorithm**", and then the same four questions |
| Dec 18, 19:23 UTC | The closing synthesis of session COMPARISON (Q35) | The six steps above |
| Dec 20 to 21 | The `.obl` conversation (Q3, Q8, Q33) | "Strip everything supplied." Then show the recovery, or show "exactly what is missing" |
| No date | A Lean file (Q40) | Names the three parts in the program: `collision`, `protection` (smallest repair) and `closePartition` (smallest state to keep) |

No other list of steps found so far disagrees. The name is sometimes used for something narrower: the signed multiplication inside Core (`S-sessions-042-065`), or one rule for which pair acts next (`S-sessions-048-055`).

## How the versions relate

| Version | Date | What it did |
|---|---|---|
| v4 | Dec 8 to 9 | Set the starting point: expressions exist, they may compete and compose, energy drives them, and time is not the main driver (Q14). The test is not in it by name. |
| v5 and v6 | v5 by Dec 5, v6 Dec 15 | Hold the test as a proved statement (Q15). v6 took it over from v5 with "Proofs unchanged" (Q16). |
| Core | Dec 13 | Runs the test on finite tables (Q17, Q38). The "Frozen" package is the first version, with 9 source files. The later one has 12. |
| v7 | Dec 17 or later | `CANON.md` turns the test into the four-question loop (Q4 to Q7). |
| `.obl` | Dec 18 to 20 | Turns the test into a language. A question is built from `input`, `other` (do the two differ?) and `change` (are both true?). One judgement stands outside it: `recover(record, query)` (Q18). A larger 32-word version runs for finite tables (`reports/A-obl-001.md`). |
| `.obl`, Dec 21 | Dec 21 | Makes each expression one AI session with a private context, and cuts the 32 words to 31 (Q19). It is not built yet (Q20). |

The notebook page has the same move in its simplest form. Under "Model Calls" it says: "X is. List Y and Z that aren't. X is not. List Y and Z that are." It puts a thing beside what it is not. That link is a reading made here. No file read so far states it. The page has no date. One session says the drawing was shown to another tool on Dec 9 (Q21).

## What is not settled

1. **What makes the next thing happen.** The test shows which next steps are possible. It does not make one happen (Q22). The Dec 21 morning text adds that least cost and symmetry do not choose one either. It keeps every compatible next state, because picking one would add a rule (Q34).
2. **"100% deterministic".** Proved for the small language (Q23). Refuted, in the running version, for the claim that the complete present state always forces one direction (Q24). Not established for the axioms alone (Q25).
3. **How much comes from otherness alone.** Five sessions read so far asked, round after round, whether charge or otherness alone forces something. Most rounds needed something added, and the test says exactly what (reports `S-sessions-026`, `033`, `035`, `038`, `046`). The final summary of one of them says time, gravity and full quantum mechanics are not established this way (Q26).
4. **Two `.obl` designs, both dated Dec 21.** One is the 31-word session language. The other is a language that finds the smallest state you must keep (Q27). Nothing read so far says which one wins.
5. **Is, isn't, both, neither against forced true, forced false, free, impossible.** Some text treats these as the same four things (`B-recovery-exports-002-007`). The Dec 21 text says that a translation must be chosen first (Q28).
6. **How old the idea is.** The older folders are not read yet. One Nov 17 note asks if the algorithm is an "anti-signal walk" that finds its way by exclusion (`J-extra-055-005`). That is a lead, not a finding.

## The leads from the first session

- **Notebook page:** found and read from the photo, `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/WholePicture/Notebook.jpg`. The cone, the orbit, "Model Calls" and "This is top down" are all on it.
- **"STRIP AWAY THE SUPPLIED ...":** found in session `01a29078`. That run ends on ".obl. Ground everything in .obl." (Q29). The line "The language is the logic is the math is the meaning is the memory" is in the other session, `01a29203` (Q30).
- **The 32-word test:** most likely the demand to list the 32 words with their definitions (Q31). It is in 16 of the 150 saved session files. The full list is in `reports/A-obl-000.md`.
- **The Dec 8 message:** found in the original print of that conversation (Q14).
- **`CANON.md` and `obelisk-core`:** both are the algorithm. Core runs the test, and `CANON.md` is the loop around it. They are not its origin, because the test was already proved in v5.
- **"v6 has no running version":** v6 holds the proof. A word search of its program files for "collision" found only two game scripts (`engine/games/check.py`, `response_game.py`), and neither is a general program for the test. The general program is `obelisk-core`, in another folder. The v6 documents are being read now.

## The Codex recovery count

The newest `README.md` in the 3.26 GB set (master v10) says that 177 of 891 gaps are open. The gap list beside it gives the same count: 177.

## Sources

The full quotes are in `claims/WRITE-UP.jsonl`.

| Id | Date | File | Line |
|---|---|---|---|
| Q1 | 2026-12-12 | `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md` | 5 |
| Q2 | date unknown (session began 2026-12-11) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 4185 |
| Q3 | 2026-12-21 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3086 |
| Q4 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 19 |
| Q5 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 20 |
| Q6 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 21 |
| Q7 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 22 |
| Q8 | 2026-12-21 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3276 |
| Q9 | date unknown (session began 2026-12-11) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/33` | 630 |
| Q10 | date unknown (session began 2026-12-11) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 1118 |
| Q11 | date unknown (session began 2026-12-19) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/15` | 765 |
| Q12 | date unknown (session began 2026-12-11) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 4218 |
| Q13 | date unknown (session began 2026-12-11) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 4220 |
| Q14 | 2026-12-08 | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/downloads/new-project-gemini-v4-session-print.txt` | 184 |
| Q15 | 2026-12-05 or earlier | `6-older/20261222-repo-obelisk-v5/Obelisk/Recovery.lean` | 5 |
| Q16 | 2026-12-15 or earlier | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean` | 2 |
| Q17 | 2026-12-13 | `3-studies/apps-and-tools/earlier/obelisk-core/README.md` | 34 |
| Q18 | 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` | 22 |
| Q19 | 2026-12-21 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md` | 74 |
| Q20 | 2026-12-21 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md` | 73 |
| Q21 | 2026-12-19 or 20 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 2452 |
| Q22 | 2026-12-21 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3976 |
| Q23 | 2026-12-21 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3920 |
| Q24 | 2026-12-21 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3929 |
| Q25 | 2026-12-21 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3931 |
| Q26 | 2026-12-18 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` | 15097 |
| Q27 | 2026-12-21 | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/01_MASTER_DOSSIER_DOCS/OBELISK_SESSION_FULL_DOSSIER.md` | 255 |
| Q28 | 2026-12-21 | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3972 |
| Q29 | 2026-12-20 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 21417 |
| Q30 | 2026-12-20 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 6320 |
| Q31 | 2026-12-20 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 16284 |
| Q32 | date unknown (session began 2026-12-12) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/29` | 5716 |
| Q33 | 2026-12-20, 9:11 PM on the screen | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S11.md` | 119 |
| Q34 | 2026-12-21 | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S07.md` | 2094 |
| Q35 | 2026-12-18, 19:23 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` | 10704 |
| Q36 | 2026-12-17, 03:45 | `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` | 112 |
| Q37 | 2026-12-17 | `3-studies/whole-picture-and-reviews/grand-synthesis-1218-d/Turns.tsv` | 65 |
| Q38 | 2026-12-17 | `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` | 110 |
| Q39 | 2026-12-17 or later | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-paper-discovery-20261220/works.csv` | 8230 |
| Q40 | date unknown | `3-studies/outside-problems/lane3-dynamic-ports-noisy-synthesis-and-approval/lean/ObeliskAlgorithmForcedSynthesis.lean` | 13 |
| Q41 | 2026-12-18, 19:23 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` | 10659 |
| Q42 | 2026-12-17 or later | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` | 19 |

## What has not been read, and what is missing

- **Reading packs:** `COVERAGE.csv` lists every pack and whether it has been read. `PACK-CONTENTS.csv` says which file is in which pack.
- **Text found only in PDFs, web pages, tables and data files** is in packs `J-extra` (current) and `K-older-extra` (older).
- **Left out of the packs:** progress notes inside the 150 saved sessions, exact repeats, raw number files (`DATA-FILES-NOT-READ.csv`), generated or outside data (`EXTRA-TEXT-NOT-READ.csv`), generated `.obl` tables, program code, logs, and images other than the notebook page.
- **Cut off:** two outside papers, `2609.37699.pdf` and `2612.02613.pdf`, cannot be opened.
- **Not in this repo:** v8, most of the v7 source, the October raw record of about 8 GB, and the ArkenOS folder where the D1 to F22 list was written.
