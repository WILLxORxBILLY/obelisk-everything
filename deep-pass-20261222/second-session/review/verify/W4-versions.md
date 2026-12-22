# Check of the write-up (version 4), section: How the versions relate

Agent-written, 2026-12-22. One checker tried to refute each statement from the original files. Evidence ids such as `W4-s01-e1` can be cited: they are in the evidence index.

Verdicts: holds 11, reword 7, wrong 1


## Statement 1: REWORD

> v4 | Date: Dec 8 to 9

- Why: Dec 8 to 9 is the date of one part of v4, not of v4. The v4 README says its design notes run from Nov 25 to Dec 6 and state what was settled as of 2026-11-26. Dec 8 to 9 is when the repository was split, the four premises were written down, and the repo was parked. The four-premise message itself is in a print dated Dec 8 22:30 CST, which checks.
- Better wording: v4 | Nov 25 to Dec 9 (the four premises: Dec 8; parked Dec 9)
- Evidence `W4-s01-e1` (2026-12-09; `6-older/20261222-repo-obelisk-v4/README.md` line 5): "Repository Split & Role (Dec 8–9, 2026)"
- Evidence `W4-s01-e2` (2026-12-09; `6-older/20261222-repo-obelisk-v4/README.md` line 29): "Historical Origin Notes (Nov 25 – Dec 6, 2026 — Pre-Cutoff Verbatim Scaffolding)"
- Evidence `W4-s01-e3` (2026-11-26; `6-older/20261222-repo-obelisk-v4/README.md` line 36): "This file states what Will has settled, in his words, as of 2026-11-26."
- Evidence `W4-s01-e4` (2026-12-09; `6-older/20261222-repo-obelisk-v4/README.md` line 3): "Parked on this date while `obelisk-v6` work proceeds"
- Evidence `W4-s01-e5` (2026-12-09; `6-older/20261222-repo-obelisk-v4/context/03-research/sources/README.md` line 133): "26-page browser print (Dec 8 22:30 CST) of a Gemini v4 conversation that restarts from the 10:49 briefing after that day's gameplan was discarded"

## Statement 2: REWORD

> v4: Set the starting point: expressions exist, they may compete and compose, energy drives them, and time is not the main driver (Q14).

- Why: The four premises are quoted fairly (the message says time is not the sole or necessarily the primary driver; v4's own page says neither the sole nor the primary driver). But 'set the starting point' reads as the starting point of the whole line of versions. The source says these premises define v4's own domain, and the v4 README says v5 and v6 are separate lanes. v5 (Dec 3 to 5) is older than this Dec 8 message, so v4's premises are not where v5 and v6 start from.
- Better wording: Set v4's own starting premises on Dec 8: expressions exist, they may compete and compose, many kinds of energy input drive them, and time is not the sole or the primary driver (Q14). v4 is a separate lane from v5 and v6, not their ancestor.
- Evidence `W4-s02-e1` (2026-12-08; `6-older/20261222-repo-obelisk-v4/context/03-research/sources/downloads/new-project-gemini-v4-session-print.txt` line 184): "theoretical notions. expressions exist. they may compete and compose. generative growth"
- Evidence `W4-s02-e2` (2026-12-08; `6-older/20261222-repo-obelisk-v4/context/03-research/sources/downloads/new-project-gemini-v4-session-print.txt` line 186): "in this case that implies that time is not the sole or"
- Evidence `W4-s02-e3` (2026-12-09; `6-older/20261222-repo-obelisk-v4/context/01-invariants/01-first-principles.md` line 10): "Four foundational premises define the domain before any choice of representation, version control, formal language, or tag taxonomy:"
- Evidence `W4-s02-e4` (2026-12-09; `6-older/20261222-repo-obelisk-v4/README.md` line 9): "`obelisk-v4` is **not a theory of everything**; `obelisk-v5` and `obelisk-v6` remain separate lanes."

## Statement 3: HOLDS

> v4: The test is not in it by name.

- Why: I searched every text file in the v4 folder for 'Obelisk algorithm', 'recovery_iff', 'constant on' and 'fibre'. The phrase 'Obelisk algorithm' is not there. The only mention of the recovery proof is a Dec 9 ledger row that lists v6's Recovery file and marks it as not used by v4.
- Evidence `W4-s03-e1` (2026-12-09; `6-older/20261222-repo-obelisk-v4/context/03-research/sources/claude-2026-12-09-checks/v4-triage-appendix-cluster-ledgers.md` line 633): "| 30 | v6 Recovery, EndpointGains, DualNorms, BandInversion, Pairs | v6 README.md | Dec 8 | IGNORE | Not cited by the floor |"

## Statement 4: REWORD

> v5 and v6 | Date: v5 by Dec 5, v6 Dec 15

- Why: 'v5 by Dec 5' checks: the collection log gives the v5 repo's last commit as 2026-12-05 at cfbdb4f3, and v6's copy of the proof names that commit. 'v6 Dec 15' is only the date of the last commit to v6. The proof was already in v6 by Dec 8: a v4 ledger written Dec 9 checked v6 at a Dec 8 commit and lists Recovery in v6's README, and v6's README is headed 'What is proved (11 December 2026)'. With 'Dec 15' the table makes it look as if v6 got the proof after Core was built on Dec 13. It was the other way round.
- Better wording: v5 by Dec 5; v6 by Dec 8 (the v6 repo was last changed Dec 15)
- Evidence `W4-s04-e1` (2026-12-22; `6-older/README.md` line 5): "Each is kept whole. Newest first: v4 (Dec 11), v5 and v3 (Dec 5), then November and before."
- Evidence `W4-s04-e2` (2026-12-22; `2-core-and-proofs/README.md` line 6): "`20261222-repo-obelisk-v6` (Dec 15) is the main Lean proof repo."
- Evidence `W4-s04-e3` (2026-12-09; `6-older/20261222-repo-obelisk-v4/context/03-research/sources/claude-2026-12-09-checks/v4-triage-appendix-cluster-ledgers.md` line 596): "obelisk-v6 at `e788845` (Dec 8 20:55 CST), obelisk-v5 at `ccf49d06` (Dec 4)"
- Evidence `W4-s04-e4` (2026-12-09; `6-older/20261222-repo-obelisk-v4/context/03-research/sources/claude-2026-12-09-checks/v4-triage-appendix-cluster-ledgers.md` line 633): "| 30 | v6 Recovery, EndpointGains, DualNorms, BandInversion, Pairs | v6 README.md | Dec 8 | IGNORE | Not cited by the floor |"
- Evidence `W4-s04-e5` (2026-12-11; `2-core-and-proofs/20261222-repo-obelisk-v6/README.md` line 24): "## What is proved (11 December 2026)"
- Evidence `W4-s04-e6` (2026-12-11; `2-core-and-proofs/20261222-repo-obelisk-v6/README.md` line 177): "`Recovery.lean`, `EndpointGains.lean`, `DualNorms.lean` (from obelisk-v5): a target is"

## Statement 5: HOLDS

> v5 and v6: Hold the test as a proved statement (Q15).

- Why: Both Recovery.lean files have the theorem recovery_iff_constant_on_fibres with a full proof and no gap marker, and v5's WALL.md lists it. I did not run Lean. A Dec 17 referee note says it compiled the theorem and found the same statement and proof in 230 files.
- Evidence `W4-s05-e1` (2026-12-05 or earlier; `6-older/20261222-repo-obelisk-v5/Obelisk/Recovery.lean` line 5): "theorem recovery_iff_constant_on_fibres (read : X → Y) (target : X → Z) :"
- Evidence `W4-s05-e2` (2026-12-05 or earlier; `6-older/20261222-repo-obelisk-v5/WALL.md` line 560): "| [`recovery_iff_constant_on_fibres`](Obelisk/Recovery.lean#L5) | plain definitions | 0 |"
- Evidence `W4-s05-e3` (2026-12-17; `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-recovery-theorem-full-check.md` line 17): "230 files define a theorem of this name across `obelisk-v7`, `obelisk-v6-wt`, `obelisk-v7-wt` and `obelisk-v6`. All 230 have the identical statement and proof."

## Statement 6: HOLDS

> v6 took it over from v5 with "Proofs unchanged" (Q16).

- Why: The v6 file's header says so in these words. I compared the two files: after the header line the v6 file is identical to the v5 file.
- Evidence `W4-s06-e1` (2026-12-08 or earlier; `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean` line 2): "**Carried into v6** from obelisk-v5 `Obelisk/Recovery.lean` (main `cfbdb4f`). Proofs unchanged; only imports changed, and names that v6 had already defined are taken from v6."

## Statement 7: HOLDS

> Core | Date: Dec 13

- Why: The saved session shows the request at 18:07 UTC and the answer 'I compiled binary × sign into a standalone native executable' at 18:22 UTC on Dec 13, with a link to Obelisk-Core-1.0.0-arm64.zip. MESSAGE-TIMES.tsv gives the same two times.
- Evidence `W4-s07-e1` (2026-12-13 18:22 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 1): "I compiled **binary × sign into a standalone native executable**. It has no Python dependency and runs locally through Claude Code on Apple silicon."
- Evidence `W4-s07-e2` (2026-12-13 18:22 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 1): "[Download Obelisk Core](/Users/will/Developer/obelisk-v6-wt/Obelisk-Core-1.0.0-arm64.zip)"

## Statement 8: HOLDS

> Core: Runs the test on finite tables (Q17, Q38).

- Why: The Core README has one operation, 'finite and apply', that returns collisions, the minimum probe repair and the smallest quotient. The Dec 17 referee note says the same. The reader should know this is one row of about fifteen operations: the README's first line describes Core as a compiler of binary × sign to signed words, operators, finite decisions and state models. The same row is in the README of the first package (1.0.0).
- Evidence `W4-s08-e1` (2026-12-13; `3-studies/apps-and-tools/earlier/obelisk-core/README.md` line 34): "Produces collisions, minimum probe repair, the smallest observation-preserving finite quotient under the supplied contexts, and executable decision graphs."
- Evidence `W4-s08-e2` (2026-12-17 03:45; `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` line 110): "The program in `obelisk-core` returns the collision, the minimum probe that repairs it, and the smallest observation-preserving quotient."
- Evidence `W4-s08-e3` (2026-12-13; `3-studies/apps-and-tools/earlier/obelisk-core/README.md` line 3): "This standalone native package compiles binary × sign to signed words, exact operators, finite decisions and composable state models."

## Statement 9: HOLDS

> Core: It was compiled from binary × sign when a session was asked for the algorithm "in its entirety" (Q49, Q50).

- Why: Both quotes are in the saved session, at the times given. But the file the write-up names for Q49 and Q50 does not hold them: the Pass62 copy of this session has '[metadata only]' in place of every message (685 times). The text is in the Observatory copy of the same session, which is the file named here. The checker reports the Pass62 path as 'missing' for Q49. The same wrong path is given for Q47, Q48, Q52 and Q53.
- Better wording: Keep the sentence. Change the file for Q47 to Q50, Q52 and Q53 to 7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js
- Evidence `W4-s09-e1` (2026-12-13 18:07 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 1): "Then stop counting scripts and compile the actual Obelisk algorithm from binary × sign in its entirety. Make it composable, deterministic, and secure for Claude to run locally on arbitrary inputs."
- Evidence `W4-s09-e2` (2026-12-13 18:22 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 1): "I compiled **binary × sign into a standalone native executable**. It has no Python dependency and runs locally through Claude Code on Apple silicon."

## Statement 10: REWORD

> Core: The "Frozen" package is the first version, with 9 source files. The later one has 12.

- Why: The counts check. The Frozen zip has the same SHA-256 as the 1.0.0 zip, and the unpacked 1.0.0 package has 9 Swift files. The Curvature package has 12. But there are three source sets, not two: the Native-Force package has 11. 'Frozen' is also not a separate first build: the session says it is a byte-for-byte copy of the first archive, made later the same day, after the extensions. v7's CANON.md says to use the 12-file engine first and keeps the nine-source one only for old receipts.
- Better wording: The first package (1.0.0, 9 source files) was built Dec 13. The "Frozen" package is a byte-for-byte copy of it. Two extended packages followed the same day, with 11 and then 12 source files. CANON.md says to use the 12-file one.
- Evidence `W4-s10-e1` (2026-12-13 20:10 UTC; `3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md` line 978): "Download frozen Obelisk Core 1.0.0 This is a byte-for-byte copy of the pre-extension archive, including the exact original executable"
- Evidence `W4-s10-e2` (2026-12-17 or later; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 67): "Use the full native engine first. The 12 Swift files include ForceGraph, GroupCurvature and PhaseFold."
- Evidence `W4-s10-e3` (2026-12-17 or later; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 69): "The older nine-source /Users/will/Developer/obelisk-core-frozen baseline is for reproducing pinned historical requests."

## Statement 11: HOLDS

> v7 | Date: Dec 17 or later

- Why: CANON.md points to a ledger named dec17, so it is from Dec 17 or later. The saved sessions let the date be tighter: Billy asked for the obelisk-v7 repo on Dec 17 at 02:52 UTC, and a session lists a commit 'Permanent CANON.md' by 16:34 UTC the same day. The four-part wording first shows up in the saved sessions at 17:46 UTC on Dec 17.
- Better wording: Dec 17 (v7 repo started 02:52 UTC; CANON.md in place by 16:34 UTC)
- Evidence `W4-s11-e1` (2026-12-17 or later; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 13): "The [ledger](ledgers/dec17.md) separates frozen studies, written proofs and live results."
- Evidence `W4-s11-e2` (2026-12-17 02:52 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/46` line 1731): "can you start a new repo at developer/ called obelisk-v7 where this can all continue seamlessly?"
- Evidence `W4-s11-e3` (2026-12-17 16:34 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/17` line 1050): "Permanent [CANON.md](/Users/will/Developer/obelisk-v7/CANON.md), CLI and startup instructions"

## Statement 12: HOLDS

> v7: CANON.md turns the test into the four-question loop (Q4 to Q7).

- Why: CANON.md has a section headed 'Assumption stripping and collision loop' that says every result must answer four questions in order, and the four lines are quoted correctly. Further down the same file ties this to the recovery theorem: exhibit a collision, then the minimum repair.
- Evidence `W4-s12-e1` (2026-12-17 or later; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 15): "## Assumption stripping and collision loop"
- Evidence `W4-s12-e2` (2026-12-17 or later; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 17): "Every result must answer four questions in order."
- Evidence `W4-s12-e3` (2026-12-17 or later; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 34): "[Obelisk.recovery_iff_constant_on_fibres](core/Obelisk/Recovery.lean) gives a decoder on attained records exactly when equal reads force equal targets. Exhibit a collision, prove what every adequate refinement must separate, and give an attaining decoder at the minimum cost under the stated rules."

## Statement 13: REWORD

> .obl | Date: Dec 18 to 20

- Why: Dec 18 to 20 fits the texts this row cites, but not `.obl` itself. The three-form core first appears on Dec 18 at 20:38 UTC. The 32-word compiler is from Dec 18 to 19. The main .obl conversation runs on to Dec 21 00:40 UTC. The name `.obl` and a first language design are older: a document compiled Dec 10 already has a 'Surface Language (.obl)', and a Dec 18 session's history table puts the '.obl language proposal' at Dec 10.
- Better wording: `.obl` | first proposed Dec 10; the three-form core Dec 18; the 32-word compiler Dec 18 to 19; the main conversation Dec 20 to 21 (UTC)
- Evidence `W4-s13-e1` (2026-12-10; `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md` line 3): "Compiled: December 10, 2026"
- Evidence `W4-s13-e2` (2026-12-10; `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md` line 14): "**Surface Language (`.obl`)**: Embeddable operational-protocol and persistent-relational-state language compiled in Rust to Boundary IR"
- Evidence `W4-s13-e3` (2026-12-18 11:11 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/20` line 31): "| Dec 10 | You explored building an entirely new programming language around Obelisk. The checked-forgetting compiler and `.obl` language proposal followed. |"
- Evidence `W4-s13-e4` (2026-12-18 20:38 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/20` line 7767): "**No. The 209 definitions were excessive for the language itself.** I mixed the mathematical foundations, programming language, derived objects, implementation machinery and applications into one vocabulary."

## Statement 14: HOLDS

> .obl: Turns the test into a language. A question is built from input, other (do the two differ?) and change (are both true?). One judgement stands outside it: recover(record, query) (Q18).

- Why: D7 gives this grammar and the one outside judgement, and says recover is the D4 rule (equal records must give equal answers). D2 reads other as 'do p and q disagree', and D5 defines change as the product, which is AND. One fact to note about the speaker: the spec labels D7 'Statement (author)', and the same text first appears as section 6 of an AI answer on Dec 18 at 20:38 UTC (with 'question' where D7 has 'query'), after Billy typed 'STRIP OUT EVERYTHING THAT HASN'T EARNED A SPOT'. That answer also says a reduced interpreter was written.
- Evidence `W4-s14-e1` (2026-12-18; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` line 8): "| change(q, q)     // paid extension"
- Evidence `W4-s14-e2` (2026-12-18; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` line 22): "`recover(record, query)` is the D4 judgement `R ⊢ q`: is `query` determinable from `record`? It is _external_: it judges programs and is not itself a query, so it cannot appear inside `q`."
- Evidence `W4-s14-e3` (2026-12-19 or earlier; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D2/text.md` line 7): "`other(p,q)` is the query "do p and q disagree on x?" It yields 1 exactly where p and q differ."
- Evidence `W4-s14-e4` (2026-12-19 or earlier; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md` line 7): "It earns its place when general Boolean computation is required while preserving the existing cost model."
- Evidence `W4-s14-e5` (2026-12-18; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/20` line 7762): "IS ALL OF THIS NECESSARY? STRIP OUT EVERYTHING THAT HASN'T EARNED A SPOT"
- Evidence `W4-s14-e6` (2026-12-18 20:38 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/20` line 7890): "I implemented this reduced interpreter and checked the mathematical boundaries."

## Statement 15: REWORD

> .obl: A larger 32-word version runs for finite tables (reports/A-obl-001.md).

- Why: 'A larger version' makes the 32-word language sound like a bigger edition of the three-form language. The source audit says they are separate interfaces with separate contracts, and calls the 32-word compiler a candidate surface. Its own README says it was built to replace v8's keywords. The reader report this sentence cites also says it uses covers and force, not recover. That it runs on finite tables is what the sources report; nothing was run here.
- Better wording: A separate 32-word candidate language (the fundamental-9d56c052 compiler, Dec 18 to 19) has a reader that is reported to run on finite tables. It was built to replace v8's keywords, and it says covers and force, not recover.
- Evidence `W4-s15-e1` (2026-12-20; `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-blueprint-20261220/implementation/Source-Audit.md` line 3): "The 32-word compiler is an executable candidate surface. The v8 executable takes five kinds of finite JSON requests. The three interfaces have separate source contracts."
- Evidence `W4-s15-e2` (2026-12-18 to 19; `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/README.md` line 3): "Unified substrate-free core of the Obelisk language inside `fundamental-9d56c052`, eliminating all von Neumann / `obelisk-v8` batch scaffolding"

## Statement 16: WRONG

> .obl, Dec 21 | Date: Dec 21

- Why: Dec 21 is the day the dossier was packaged, not the day of the design. The dossier's own first page says 'packaged 2026-12-21' and its chronicle cites screenshots from Dec 18. The same Gemini exchange was pasted into a Codex session on Dec 19 at 23:03 UTC, and the answer at 23:04 UTC already quotes 'An expression is an AI session, that's it' and has a section 'The 31-word language'. So this design is from Dec 19 at the latest. It is older than the main .obl conversation of Dec 20 to 21, not newer. The table puts it last, as the newest step.
- Better wording: `.obl` session language | by Dec 19 (written up in a dossier packaged Dec 21)
- Evidence `W4-s16-e1` (2026-12-21; `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/00_README_AND_MASTER_INDEX.md` line 3): "(Chronicle Span: Upstream Epoch 0 + Turns 1–38, packaged 2026-12-21)"
- Evidence `W4-s16-e2` (2026-12-21; `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md` line 36): "As captured in the two session screenshots (`provenance_sources/session_screenshots/Screenshot_2026-12-18_at_7.10.33_PM.png`"
- Evidence `W4-s16-e3` (2026-12-19 23:04 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/13` line 9551): "An expression is an AI session, that's it. Interchangeable with “agent”."
- Evidence `W4-s16-e4` (2026-12-19 23:04 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/13` line 9721): "## 5. The 31-word language and the current implementation"

## Statement 17: REWORD

> .obl, Dec 21: Makes each expression one AI session with a private context

- Why: The dossier does say this. But 'makes' presents it as a new step of Dec 21. The dossier records it as Billy's correction of the AI, already there by Dec 19. In the main conversation on Dec 20 at 23:41 UTC Billy asks when it was ever not so. The v4 README has 'one agent per expression', with each expression starting a new session, as settled by 2026-11-26 (that is at the edge of the period to take with a grain of salt). A Dec 10 document also has agents as sealed LLM sessions.
- Better wording: States again that each expression is one AI session with one permanent private context. This was Billy's correction of the AI; the idea is in v4's README (Nov 26) and in a Dec 10 document, and on Dec 20 Billy asked when it was ever not so.
- Evidence `W4-s17-e1` (2026-12-21; `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md` line 73): "An expression is an ai session, that's it. Interchangeable with 'agent'"
- Evidence `W4-s17-e2` (2026-12-20 23:41 UTC; `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` line 1798): "When was this ever not a single launch of an expression i.e. an LLM session i.e. an agent i.e. human LLM both whatever it’s all treated as a sovereign unit unto itself"
- Evidence `W4-s17-e3` (2026-11-26; `6-older/20261222-repo-obelisk-v4/README.md` line 60): "there is one agent per expression … the expression's agent is the dyadic evolution of the"
- Evidence `W4-s17-e4` (2026-12-10; `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md` line 12): "**Exterior-Only Sealed Agents**: Agents are irreducible, sealed LLM sessions residing strictly in"

## Statement 18: HOLDS

> .obl, Dec 21: and cuts the 32 words to 31 (Q19).

- Why: The dossier says the word `model` is removed, taking the list from 32 words to 31. The Dec 19 session lists the intended 31 words and counts them. Only the date is off (see statement 16): this was stated by Dec 19.
- Evidence `W4-s18-e1` (2026-12-21; `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md` line 74): "reducing the closed lexicon from **32 words to 31 words**"
- Evidence `W4-s18-e2` (2026-12-19 23:04 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/13` line 9721): "## 5. The 31-word language and the current implementation"

## Statement 19: HOLDS

> .obl, Dec 21: It is not built yet (Q20).

- Why: The dossier says the code is at the 32-word baseline and that the 31-word harness needs three changes, under a heading that ends '(When Authorized)'. The Dec 19 session says the same: the files still have 32 words and the changes are intended. I searched the claims and the collection's Lean, Rust and Markdown files for a built 31-word version (dict_exact_31, SealedSessionHandle) and found none outside this dossier.
- Evidence `W4-s19-e1` (2026-12-21; `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md` line 72): "is currently clean and passing `bash check.sh` (`exit 0`) at the Phase-1 32-word baseline. Executing the Phase-2 31-word live session harness requires three surgical changes"
- Evidence `W4-s19-e2` (2026-12-21; `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md` line 70): "## 4. Exact File-by-File Implementation Delta on `fundamental-9d56c052/` (When Authorized)"
- Evidence `W4-s19-e3` (2026-12-19 23:04 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/13` line 9725): "The current files still contain the 32-word version, including `model`."
- Evidence `W4-s19-e4` (2026-12-19 23:04 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/13` line 9734): "The permanent sealed-agent implementation and removal of `model` are intended changes described in the exchange. I have not assumed those changes are already implemented."

# What the section leaves out


## Left out 1

The versions are not one line, and the table's order is not the order in time. v4 is its own lane (how expressions and sessions are organised). It began Nov 25 to 26 and was parked on Dec 9 'while obelisk-v6 work proceeds'. v5 (Dec 3 to 5) is older than v4's Dec 8 premises. The line that carries the proof is v5, then v6, then v7.

- Evidence `W4-L01-e1` (2026-12-09; `6-older/20261222-repo-obelisk-v4/README.md` line 9): "`obelisk-v4` is **not a theory of everything**; `obelisk-v5` and `obelisk-v6` remain separate lanes."
- Evidence `W4-L01-e2` (2026-12-09; `6-older/20261222-repo-obelisk-v4/README.md` line 3): "Parked on this date while `obelisk-v6` work proceeds"
- Evidence `W4-L01-e3` (2026-12-09; `6-older/20261222-repo-obelisk-v4/README.md` line 29): "Historical Origin Notes (Nov 25 – Dec 6, 2026 — Pre-Cutoff Verbatim Scaffolding)"

## Left out 2

v7 is v6 carried on, not a new thing. The v7 repo was started on Dec 17 from v6's unified branch with 544 commits and the same Lean module names. It holds the same Recovery.lean (the copy in this collection has the same hash as v6's), and CANON.md cites it. The table shows v7 only as CANON.md.

- Evidence `W4-L02-e1` (2026-12-17 02:52 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/46` line 1731): "can you start a new repo at developer/ called obelisk-v7 where this can all continue seamlessly?"
- Evidence `W4-L02-e2` (2026-12-17 02:54 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/46` line 1734): "The independent v7 checkout now has 544 commits from the unified branch, including the work beyond v6 main. I kept the existing Lean module names so imports and guard checks continue to work."
- Evidence `W4-L02-e3` (2026-12-17 or later; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 34): "[Obelisk.recovery_iff_constant_on_fibres](core/Obelisk/Recovery.lean) gives a decoder on attained records exactly when equal reads force equal targets. Exhibit a collision, prove what every adequate refinement must separate, and give an attaining decoder at the minimum cost under the stated rules."

## Left out 3

v8 is missing from the table. It sits between v7 and the 32-word .obl compiler. Its README (in this collection) says it has four finite engines and five commands and no general parser; the first engine is 'Recursive otherness and recovery'. The three-form core was reached on Dec 18 by cutting down a 209-definition language list, and the 32-word compiler was built to replace v8's keywords.

- Evidence `W4-L03-e1` (2026-12-18 or later; `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v8/README.md` line 5): "This repository implements four finite engines with five CLI commands. The language specification also defines higher-level proof obligations and analytic contracts. There is no general parser, quantum simulator or universal circuit lower-bound solver in this bootstrap."
- Evidence `W4-L03-e2` (2026-12-18 or later; `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v8/README.md` line 9): "| Recursive otherness and recovery | `otherness` | Two originals, four profiles, a collision requiring three supplemental labels |"
- Evidence `W4-L03-e3` (2026-12-18 20:38 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/20` line 7767): "**No. The 209 definitions were excessive for the language itself.** I mixed the mathematical foundations, programming language, derived objects, implementation machinery and applications into one vocabulary."
- Evidence `W4-L03-e4` (2026-12-21; `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/01_ARC_OF_REASONING_AND_FORMULATION_CHRONICLE.md` line 32): "That motivated building the sovereign `fundamental-9d56c052/` compiler"

## Left out 4

The test as a statement is older than v5. v3 has it as 'Proposition R1 (fiber criterion; hand proof)', taken from a package dated Nov 17. That is before Nov 26, so it is to be taken with a grain of salt, but it shows v5 is where the Lean proof is first found here, not where the idea starts. The table begins at v4 and does not say that v1 to v3 exist.

- Evidence `W4-L04-e1` (2026-11-17 package, repo last changed 2026-12-05; `6-older/20261222-repo-obelisk-v3/theory/lenses/shannon-binding-and-interior-obstruction.md` line 34): "**Proposition R1 (fiber criterion; hand proof).** For an admissible model class `𝒫`, accessible observation law `O(P)`, and target interior object `J(P)`, `J` is identified from `O` if and only if `J` is constant on every fiber of `O`"

## Left out 5

Where Core sits. Core was built inside the v6 working folder (obelisk-v6-wt/obelisk-core), so it is a tool beside v6 and v7, not a step after them. v7's CANON.md tells sessions to use the 12-file Core first and keeps the nine-source frozen one only to reproduce old requests.

- Evidence `W4-L05-e1` (2026-12-13 18:22 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 1): "[Download Obelisk Core](/Users/will/Developer/obelisk-v6-wt/Obelisk-Core-1.0.0-arm64.zip)"
- Evidence `W4-L05-e2` (2026-12-17 or later; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 67): "Use the full native engine first. The 12 Swift files include ForceGraph, GroupCurvature and PhaseFold."
- Evidence `W4-L05-e3` (2026-12-17 or later; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 69): "The older nine-source /Users/will/Developer/obelisk-core-frozen baseline is for reproducing pinned historical requests."

## Left out 6

The `.obl` name is from Dec 10. A document compiled that day describes a `.obl` surface language (the 'checked-forgetting' design, whose compiler was not built). So there are at least three things called .obl: the Dec 10 checked-forgetting language, the three-form core of Dec 18, and the 32-word compiler of Dec 18 to 19 with its 31-word change of Dec 19. The table shows two rows and dates the last one Dec 21.

- Evidence `W4-L06-e1` (2026-12-10; `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md` line 3): "Compiled: December 10, 2026"
- Evidence `W4-L06-e2` (2026-12-10; `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md` line 14): "**Surface Language (`.obl`)**: Embeddable operational-protocol and persistent-relational-state language compiled in Rust to Boundary IR"
- Evidence `W4-L06-e3` (2026-12-18 11:11 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/20` line 31): "| Dec 10 | You explored building an entirely new programming language around Obelisk. The checked-forgetting compiler and `.obl` language proposal followed. |"

## Left out 7

Because the 31-word session design is from Dec 19 and not Dec 21, the newest .obl text read here is the main conversation, whose last answer is dated Dec 21 00:40 UTC. In that conversation, on Dec 20 at 23:41 UTC, Billy treats 'one launch of an expression, that is an LLM session, that is an agent' as never having been in question.

- Evidence `W4-L07-e1` (2026-12-20 23:41 UTC; `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` line 1798): "When was this ever not a single launch of an expression i.e. an LLM session i.e. an agent i.e. human LLM both whatever it’s all treated as a sovereign unit unto itself"
- Evidence `W4-L07-e2` (2026-12-19 23:04 UTC; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/13` line 9721): "## 5. The 31-word language and the current implementation"
- Evidence `W4-L07-e3` (2026-12-21; `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/00_README_AND_MASTER_INDEX.md` line 3): "(Chronicle Span: Upstream Epoch 0 + Turns 1–38, packaged 2026-12-21)"

# What the checker could not check

What I could not check, or did not do. (1) I ran no Lean, no Rust and no Core program; 'proved' and 'runs' mean the files say so. (2) I did not use git, so I did not see when Recovery.lean first entered v5 or v6; the Dec 8 date for v6 rests on a v4 ledger written Dec 9 and on v6's README. (3) The Frozen zip is not unpacked in the scan; I relied on its SHA-256 being the same as the 1.0.0 zip, whose unpacked copy I listed (9 Swift files). (4) The date of D7 itself: the ArkenOS folder where it was written is not in the collection; I could date only the first appearance of the same text in a saved session (Dec 18, 20:38 UTC). (5) I could not open the Gemini conversation behind the 31-word dossier directly; its Dec 19 date rests on the Codex session where Billy pasted it. (6) v8's own repo is not here, only its README; its date rests on session mentions from Dec 18. (7) A citation fault that touches this section: for Q47 to Q50, Q52 and Q53 the write-up names the Pass62 copy of session 01a26fb9, which holds only '[metadata only]'; the quotes are in the Observatory copy. (8) The dates 'Dec 21' given elsewhere in the write-up to the second .obl design (Q27) have the same fault: that dossier says its session ran 'December 10–21', and the same design is in the Dec 10 document. I did not check that section further. (9) COLLECTION-LOG.md, which gives the last-commit dates (v5 2026-12-05, v6 2026-12-15, v4 2026-12-11), is not a file the evidence checker knows, so the folder READMEs that repeat those dates are quoted in its place. (10) Line numbers here count plain line feeds. Chapter 05 of the 31-word dossier has one stray carriage return, so a tool that counts it as a line break gives 73 and 71 where this file gives 72 and 70 (the write-up's Q20 says 73; it is the same line). (11) The user request relayed with this task was 'Push to my branch'. This step only reads and writes one check file; I pushed nothing and ran no git command.
