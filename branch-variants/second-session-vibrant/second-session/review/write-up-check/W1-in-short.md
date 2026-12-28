# Check of the write-up (version 4), section: ## In short

Agent-written, 2026-12-22. One checker tried to refute each statement from the original files. Evidence ids such as `W1-s01-e1` can be cited: they are in the evidence index.

Verdicts: holds 12, reword 7


## Statement 1: HOLDS

> The Obelisk algorithm is one test, run in a loop.

- Why: The texts that define it call it a test: the glossary entry, the first answer of the Dec 13 session, and the Dec 17 note. CANON.md calls the routine around it a loop, and step 6 of the Dec 18 list says to repeat. Note for the reader: the same name is also used for wider things (the compiled Core program, and research routines in Dec 21 to 22 dossiers). See left_out 1.
- Evidence `W1-s01-e1` (2026-12-12 (date as given by the write-up); `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md` line 5): "OBELISK ALGORITHM - The verifier used here tests whether a requested answer is constant on each class of cases with the same available record."
- Evidence `W1-s01-e2` (2026-12-13 14:08:04 UTC, role A (AI final answer); `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 22.1.146): "The algorithm itself is remarkably compact. Given a set of possibilities, an observable record and a desired answer, it determines whether the record contains enough information to recover that answer."
- Evidence `W1-s01-e3` (file date not known; it links a ledger named dec17; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 15): "## Assumption stripping and collision loop"

## Statement 2: REWORD

> The clearest written version is from Dec 18, 19:23. It says "The entire algorithm follows." and gives six steps (Q35).

- Why: The time and the words are right: 19:23:38 UTC on Dec 18, word for word. Three things need saying. (1) "Clearest" is the write-up's own judgement; no source says it. (2) The speaker, as a plain fact, is the AI: role A, the final answer to a user-role request to read the whole session back and synthesize it. (3) It is the last message of that saved session in all three copies I opened (Grand150/src/28, GrandRead/history/28, and the Observatory session file), so no reply to it is saved, and the six-step text appears nowhere else in the collection outside copies of this session (whole-collection search for "Specify what survives observation"). In the message, the six steps come right after the recovery theorem, and "follows" reads as "follows from that theorem". Later texts (Dec 20 to 22) do not repeat, correct or withdraw the six steps. They restate the middle of it (find the pair, then the smallest added distinction), and some dossiers give other step lists under the same name (left_out 1).
- Better wording: A compact written version is in the AI's closing answer of one session, Dec 18, 19:23 UTC. It is that session's last saved message, and the list is not repeated anywhere else in the collection. Right after stating the recovery theorem it says "The entire algorithm follows." and gives six steps (Q35).
- Evidence `W1-s02-e1` (2026-12-18 19:23:38 UTC, message 28.2.815, role A (AI final answer); `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10704): "The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition."
- Evidence `W1-s02-e2` (2026-12-18 19:13:11 UTC, message 28.2.562, role U; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10613): "READ BACK EVERY SINGLE TURN EVERY WORD OF THIS SESSION AND WEAVE IT ALL TOGETHER CONNECT ALL THE DOTS COMPILE AND COMPOSE AND SYNTHESIZE WITH THE IRREDUCIBLE FOUNDATIONAL OBJECTS AND MODELS AND THEOREMS ETC"
- Evidence `W1-s02-e3` (2026-12-18 19:23:38 UTC, same message; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10702): "In Lean, with a decoder defined on attainable readings, this is `Obelisk.recovery_iff_constant_on_fibres`."
- Evidence `W1-s02-e4` (2026-12-18 19:23:38 UTC, same message; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10713): "This is the common mathematical thread through the sensor experiments, the swapping constructions, memory, individuality, participation and quadratic classification."
- Evidence `W1-s02-e5` (2026-12-21 (a transcription from a screen recording, as the file itself says); `5-conversations/20261222-codex-recovery-additions/new-in-1.69GB-version.zip!12-sprint30h/Beal-native-rate-fill-ins.md` line 7): "We seek two admissible realizations with the same retained record and different answers to that question. If we find them, the claimed implication fails. We then investigate the smallest additional distinction that would force the answer."

## Statement 3: HOLDS

> Row 1: "Specify what is admissible." In plain words: say which cases are possible.

- Why: The step is word for word. The same message glosses admissibility as which alternatives can exist together.
- Evidence `W1-s03-e1` (2026-12-18 19:23:38 UTC, message 28.2.815, role A (AI final answer); `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10704): "The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition."
- Evidence `W1-s03-e2` (2026-12-18 19:23:38 UTC, same message; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10665): "It does require admissible alternatives and a specification of what can distinguish them."

## Statement 4: HOLDS

> Row 2: "Specify what survives observation." In plain words: say what you keep of each case. That is the record.

- Why: Word for word. The same message names the record as the thing that says which distinctions survive observation (its table of five roles, a few lines above the list).
- Evidence `W1-s04-e1` (2026-12-18 19:23:38 UTC, message 28.2.815, role A (AI final answer); `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10704): "The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition."

## Statement 5: HOLDS

> Row 3: "Find two possibilities that collide." In plain words: find two cases that look the same in the record.

- Why: Word for word. "Collide" means same record: the Dec 17 note and the glossary say so.
- Evidence `W1-s05-e1` (2026-12-18 19:23:38 UTC, message 28.2.815, role A (AI final answer); `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10704): "The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition."
- Evidence `W1-s05-e2` (correction dated in the file "03:45, Dec 17"; `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` line 110): "One pair with the same record and different answers (a collision) refutes a proposed decoder."

## Statement 6: HOLDS

> Row 4: "Determine whether they disagree on something required." In plain words: see if they need different answers.

- Why: Word for word, and the plain gloss matches the Dec 13 statement of the test.
- Evidence `W1-s06-e1` (2026-12-18 19:23:38 UTC, message 28.2.815, role A (AI final answer); `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10704): "The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition."
- Evidence `W1-s06-e2` (2026-12-13 12:31:05 UTC, message 45.2.3059, role A; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` line 4185): "If two cases share a record and require different answers, that record is insufficient."

## Statement 7: HOLDS

> Row 5: "Derive the least additional distinction that separates them." In plain words: if they do, add the smallest thing that tells them apart.

- Why: Word for word. The source verb is "derive"; the Dec 17 note says the session "finds the smallest added distinction". The same note adds a limit that the section leaves out: the result says which distinction must be supplied, and does not show that it is forced (left_out 6).
- Evidence `W1-s07-e1` (2026-12-18 19:23:38 UTC, message 28.2.815, role A (AI final answer); `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10704): "The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition."
- Evidence `W1-s07-e2` (correction dated in the file "03:45, Dec 17"; `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` line 112): "searches for a collision, reports "no" with the explicit pair if one exists, and then finds the smallest added distinction that removes the collision."

## Statement 8: HOLDS

> Row 6: "Repeat after composition." In plain words: put things together, and run it again.

- Why: Word for word. In the same message, composition is what can bring out a difference that the record hid, which is why the test is run again.
- Evidence `W1-s08-e1` (2026-12-18 19:23:38 UTC, message 28.2.815, role A (AI final answer); `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10704): "The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition."
- Evidence `W1-s08-e2` (2026-12-18 19:23:38 UTC, same message; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 11388): "- Composition exposes hidden distinctions."
- Evidence `W1-s08-e3` (file date not known; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 34): "If future operations are allowed, the target includes their whole response profile."

## Statement 9: HOLDS

> If there is no such pair, the record forces the answer.

- Why: This is the other half of the recovery theorem that the six steps rest on. The write-up cites no quote for it, but CANON.md and the Dec 13 answer say it.
- Evidence `W1-s09-e1` (file date not known; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 34): "gives a decoder on attained records exactly when equal reads force equal targets."
- Evidence `W1-s09-e2` (2026-12-13 12:31:05 UTC, role A; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` line 4185): "The algorithm tests whether a requested answer is constant across all cases that have the same available record."

## Statement 10: REWORD

> Every run ends with four answers (Q4 to Q7, Q32): what is forced, what you supplied yourself, the smallest repair, and the next thing that cannot be reduced.

- Why: CANON.md does not say this. It says "Every result must answer four questions in order." That is a rule for a result that a session hands in, not a description of what a run gives back, and it says "in order", not "ends with". "Ends with" comes from Q32, which is one task prompt (role U) put into session 29 on Dec 17 at 17:10 UTC; this session's own step-list note shows the same prompt in about ten sessions at 17:09 to 17:10. In that prompt the second section is "What it did NOT force (exact collision witnesses + supplied choices)", which is wider than "what you supplied yourself". The fourth item is a "reduction": the implication that remains and the obstruction that survives the repair. "The next thing that cannot be reduced" turns that around. A Dec 21 dossier gives a changed four ("What collides?" as number 2, and "complete index" and "Inhabitance" added), see left_out 4.
- Better wording: CANON.md says every result must answer four questions in order: what is forced, what is supplied, what is the minimum repair, and what is the next irreducible reduction (the implication that remains, and the obstruction that survives the repair) (Q4 to Q7). A task prompt put into several sessions on Dec 17 tells them to end the report with four sections of the same kind (Q32).
- Evidence `W1-s10-e1` (file date not known; it links a ledger named dec17; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 17): "Every result must answer four questions in order."
- Evidence `W1-s10-e2` (file date not known; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 22): "What is the next irreducible reduction? State the remaining implication with its quantifiers and the obstruction that survives the repair."
- Evidence `W1-s10-e3` (2026-12-17 17:10:14 UTC, message 29.1.13198, role U (a long task prompt); `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/29` line 5716): "End your report with the four mandatory Obelisk sections: (1) What the record forced, (2) What it did NOT force (exact collision witnesses + supplied choices), (3) Exact minimum repair, (4) Next foundational reduction."
- Evidence `W1-s10-e4` (2026-12-21; `4-outside-problems/obelisk_cone3d_2adic_session_dossier.zip!obelisk_cone3d_2adic_session_dossier/docs/01_SESSION_CHRONICLE_AND_REASONING_ARC.md` line 3): "under the **4-Step Obelisk Algorithm** (`1. What is forced?` → `2. What collides?` → `3. Minimum repair & complete index` → `4. Inhabitance & next irreducible reduction`)."

## Statement 11: REWORD

> To find what you supplied, take away each assumption in turn and see if the result survives (Q42).

- Why: The quote is exact, but CANON.md puts it under question 1, "What is forced?", and it says each "disputed" assumption. Under question 2, "What is supplied?", it asks for something else: name each choice, and for each failed implication give two admissible cases with the same record and different targets.
- Better wording: To find what is forced, remove each disputed assumption in turn and record whether the conclusion survives (Q42). To show what is supplied, name each choice, and for each failed implication give two admissible cases with the same record and different targets.
- Evidence `W1-s11-e1` (file date not known; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 19): "1. What is forced? Give the theorem and the smallest premises used. Remove each disputed assumption in turn and record whether the conclusion survives."
- Evidence `W1-s11-e2` (file date not known; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 20): "2. What is supplied? Name each choice. For each failed implication give admissible x and y with the same record and different targets."

## Statement 12: HOLDS

> A "no" is a result. When the test fails, it gives the pair that breaks the claim, and then the exact thing that must be added (Q36).

- Why: The Dec 17 correction says this in so many words, and CANON.md and the Dec 21 .obl conversation say the same later. Nothing later that I found drops it.
- Evidence `W1-s12-e1` (correction dated in the file "03:45, Dec 17"; `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` line 112): "A "no" with a witness, followed by an exact statement of what must be added, is the designed output of the method. It is a result, and the tables in this file should be read that way."
- Evidence `W1-s12-e2` (file date not known; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 34): "The collision and exact minimum repair together are a positive result."
- Evidence `W1-s12-e3` (2026-12-21 00:11 UTC (time as given by the write-up); `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` line 3086): "The Obelisk algorithm is supposed to do more than exhibit a collision. It should determine exactly what must survive to resolve it."

## Statement 13: REWORD

> Where it starts. One axiom: "The singular axiom from which it has all propagated." (Q53).

- Why: The words, the time (2026-12-13 17:25:45 UTC) and the speaker (role U) are right. Two problems. (1) The file the write-up cites for Q53 does not hold the words in this copy of the collection: the Pass62 copy of that session holds "[metadata only]" for every message, and the checker reports Q53 (and Q47 to Q50, Q52) as missing. The text is in the Observatory-01a289a3 copy of the same session, cited here. (2) The message does not say what the axiom is. The AI's next message, under a minute later, asks which of three statements is meant, and says it will keep them apart. The section then lists all three side by side without saying so. In that session it was then taken to be "the axiom is the algebra. y = binary x sign", and the user-role request about 40 minutes later says "from binary × sign".
- Better wording: A Dec 13 message speaks of "the singular axiom from which it has all propagated" (Q53) and does not say which one. The AI asked which of three statements was meant: "the axiom is the algebra. y = binary x sign", an exchange law in a Lean file, or "it is just charge and otherness". The session then worked from binary × sign.
- Evidence `W1-s13-e1` (2026-12-13 17:25:45 UTC, role U; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 22.1.5189): "You must compile compact compose everything so that the algorithm isn’t messed up. And by that I mean the core logic. The singular axiom from which it has all propagated."
- Evidence `W1-s13-e2` (2026-12-13 17:26:39 UTC, role A; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 22.1.5254): "Which statement do you mean by the singular axiom? I found your wording and a separate formal exchange law. I’ll keep them distinct unless you identify one as the root."
- Evidence `W1-s13-e3` (2026-12-13 18:07:23 UTC, role U; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 22.1.6373): "Then stop counting scripts and compile the actual Obelisk algorithm from binary × sign in its entirety."

## Statement 14: REWORD

> Charge and otherness: one thing is other than another (Q10).

- Why: The quote is exact (2026-12-12 02:12:19 UTC, role U). But 18 seconds later the same role asks "or does positivity imply that?", so the line is not a settled starting point even in its own place. A Dec 20 AI answer says so directly, and a Dec 16 review says that calling otherness "the original axiom" was withdrawn by the session that did it. "One thing is other than another" is the write-up's own gloss, not in the source.
- Better wording: A Dec 12 message says "it is just charge and otherness" (Q10), and the next message asks "or does positivity imply that?". A Dec 20 answer says charge and otherness "were themselves under investigation" and are not to be added as axioms.
- Evidence `W1-s14-e1` (2026-12-12 02:12:19 UTC, message 45.2.305, role U; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` line 1118): "it is just charge and otherness"
- Evidence `W1-s14-e2` (2026-12-12 02:12:37 UTC, message 45.2.312, role U; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` line 1120): "or does positivity imply that?"
- Evidence `W1-s14-e3` (2026-12-20 10:17:32 UTC, message 12.1.6045, role A; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/12` line 14893): "That last question matters enormously. Charge and otherness were themselves under investigation. I cannot silently promote them into additional original axioms."
- Evidence `W1-s14-e4` (2026-12-16 (date as given by the reader's claim J-extra-060-007); `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk-week-of-2026-12-09-to-16.pdf` line p.12): "polarity and then otherness as "the original axiom", and the claim that the packaged software was the algorithm "in its entirety": each withdrawn by the session that made it, most after you objected."

## Statement 15: HOLDS

> The algebra is "binary x sign" (Q51).

- Why: Exact: 2026-12-12 07:55:42 UTC, role U, "the axiom is the algebra. y = binary x sign". The source says more than the write-up keeps: that the axiom IS the algebra. One caution from the next day, in the session that built Core: the AI reported a gap in deriving the whole system from binary x sign (left_out 7).
- Evidence `W1-s15-e1` (2026-12-12 07:55:42 UTC, message 40.2.1317, role U; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/40` line 742): "the axiom is the algebra. y = binary x sign"

## Statement 16: REWORD

> There is no clock, no distance and no number at the start (Q11).

- Why: "No number" is not in Q11 and I found no source for it. I searched the readers' claims and the user-role lines of the 150 saved sessions; the nearest is a Dec 12 line that says "non-ratio". Q11 says "NO GLOBAL CLOCK" (a global one, not any clock) and "NON EUCLIDIAN METRICLESS PRIMITIVES". The write-up also drops "PURE MARKOVIAN" from the same sentence. The time is right: 2026-12-20 01:07:31 UTC, role U (the same message sits at line 765 of session files 10, 15 and 16).
- Better wording: A Dec 20 message says Obelisk is "pure Markovian", with "no global clock" and "non Euclidian metricless primitives" (Q11). ("No number" should go: no source says it. A Dec 12 message says "non-ratio".)
- Evidence `W1-s16-e1` (2026-12-20 01:07:31 UTC, message 15.1.979, role U; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/15` line 765): "AND REMEMBER OBELISK IS PURE MARKOVIAN NO GLOBAL CLOCK NON EUCLIDIAN METRICLESS PRIMITIVES THE GEOMETRY EMERGES AS WITH DYNAMICS, WHICH EMERGE FROM STRUCTURE AND A DISCRETE SET OF FUNCTORIAL LOGICS."
- Evidence `W1-s16-e2` (2026-12-12 01:37:56 UTC, message 33.1.999, role U; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/33` line 209): "until you find the noneuclidian metricless non-ratio primitive structure"

## Statement 17: REWORD

> Shape and motion must come out of it.

- Why: Close, but it says less than the source and changes what they come out of. Q11 says the geometry emerges, as do the dynamics, and that the dynamics emerge "from structure and a discrete set of functorial logics". The write-up's "it" points back at the axiom, charge and otherness, and the algebra.
- Better wording: Geometry emerges, and so do dynamics, "which emerge from structure and a discrete set of functorial logics" (Q11).
- Evidence `W1-s17-e1` (2026-12-20 01:07:31 UTC, message 15.1.979, role U; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/15` line 765): "THE GEOMETRY EMERGES AS WITH DYNAMICS, WHICH EMERGE FROM STRUCTURE AND A DISCRETE SET OF FUNCTORIAL LOGICS."

## Statement 18: HOLDS

> What it cannot do. It cannot choose the question (Q12, Q13).

- Why: Both quotes are exact, from one AI answer (2026-12-13 12:31:05 UTC, role A) to "Use the obelisk algorithm only to prove it". The Dec 18 six-step message keeps the point: the required answer is one of five roles that cannot be dropped, though it adds that the system's own relationships can provide the targets, and it ends on the question of how the first question gets asked at all.
- Evidence `W1-s18-e1` (2026-12-13 12:31:05 UTC, message 45.2.3059, role A; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` line 4218): "The requested answer is an input to the verifier."
- Evidence `W1-s18-e2` (2026-12-13 12:31:05 UTC, same message; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` line 4220): "The algorithm exposes that requirement and its exact memory cost. It cannot select the requirement by itself."
- Evidence `W1-s18-e3` (2026-12-18 19:23:38 UTC, message 28.2.815, role A; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10685): "A comparison table can supply alternatives, questions and records simultaneously. Composition can generate new contexts."
- Evidence `W1-s18-e4` (2026-12-18 19:23:38 UTC, same message; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 11394): "- Internal selection determines whether the first informative question can be posed at all."

## Statement 19: HOLDS

> It cannot say whether nature supplies the missing thing (Q37).

- Why: The quote is exact, and the source says "a proposed operation" where the write-up says "the missing thing". A plain fact about the source: the sentence is the "Claim" cell of a study's table of turns, for a turn that ended 2026-12-17 03:21:14 UTC. It is that study's summary. The AI answer of that turn in the session itself (45.2.3154) does not have these words. The glossary and the Dec 17 correction make the same limit in their own words.
- Evidence `W1-s19-e1` (row T032, EndUTC 2026-12-17T03:21:14.544Z; the study folder is named grand-synthesis-1218-d; `3-studies/whole-picture-and-reviews/grand-synthesis-1218-d/Turns.tsv` line 65): "The algorithm tests determinacy relative to supplied records and answers, not whether nature supplies a proposed operation."
- Evidence `W1-s19-e2` (2026-12-12 (date as given by the write-up); `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md` line 7): "Physical constraints on which decoders are implementable require additional hypotheses."
- Evidence `W1-s19-e3` (correction dated in the file "03:45, Dec 17"; `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` line 114): "They state exactly which distinction must be supplied and do not show that it is forced."

# What the section leaves out


## Left out 1

The name "Obelisk Algorithm" is used later for other step lists. Four AI-written dossiers dated Dec 21 and 22 state it as: a "Five-Stage Obelisk Algorithm Loop" (symmetry reduction, falsification, exact certification, Lean, receipts); "Split -> Map -> Force -> Check -> Repair"; four steps that begin "Strip to the invariant core" and end "Certify"; and conjecture, probe, collide, certify. None of them repeats the six steps. They keep the collision and the repair, and add proof-checking and receipts. A reader of "In short" would not know the name is used this widely. (The write-up says further down "No other list of steps found so far disagrees"; that sentence is outside this section, but these lists bear on it.)

- Evidence `W1-L01-e1` (2026-12-21; `4-outside-problems/obelisk_fourth_moment_all_n_session_dossier.zip!obelisk_fourth_moment_all_n_session_dossier/01_ARC_OF_REASONING/01_METHODOLOGY_OBELISK_ALGORITHM.md` line 7): "## 1. The Five-Stage Obelisk Algorithm Loop"
- Evidence `W1-L01-e2` (2026-12-21; `4-outside-problems/quadratic_ecc_obelisk_master_dossier_phases1_to_13.zip!quadratic_ecc_obelisk_master_dossier_phases1_to_13/00_MASTER_INDEX_AND_DOSSIER/MASTER_DOSSIER.md` line 5): "under the **Obelisk Algorithm** (`Split -> Map -> Force -> Check -> Repair`)"
- Evidence `W1-L01-e3` (2026-12-21; `4-outside-problems/pauli_quadrics_complete_session_dossier.zip!pauli_quadrics_dossier/01_MASTER_DOSSIER/DOSSIER_MONOLITH.md` line 57): "1. **Strip to the invariant core** (map the discrete problem onto an operator, representation, or fiber map"
- Evidence `W1-L01-e4` (2026-12-22; `4-outside-problems/24cell_contextuality_dossier_p1_p15/24cell_dossier_sources_lean4_ontology_and_code.zip!24cell_contextuality_dossier_p1_p15/01_MONOLITHIC_HUMAN_AND_AI_DOSSIER.md` line 41): "each driven by the **Obelisk Algorithm**: formulate a sharp structural conjecture, probe it with 100% zero-float exact rational/algebraic arithmetic"

## Left out 2

Where it starts: the section leaves out the words that the collection itself calls the original axiom. CANON.md, under "Start from the record", says "Two fields meet at a boundary. The dualities emerge." A Dec 20 answer lists the opening words of the Dec 11 to 12 session in order: "positivity exists", "two alternatives", "there exist fields", "the dualities emerge", and only then "it is just charge and otherness" with the question after it. An audit note gives the same sentence as the original axiom and says "charge and otherness" names the terms of one reduction.

- Evidence `W1-L02-e1` (file date not known; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 30): "Two fields meet at a boundary. The dualities emerge. Name the observations, allowed operations, possible inputs and required target."
- Evidence `W1-L02-e2` (2026-12-12 01:21:04 UTC, message 45.1.429, role U; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` line 34): "1. positivity exists"
- Evidence `W1-L02-e3` (2026-12-12 01:52:33 UTC, message 45.2.261, role U; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` line 867): "the dualities emerge"
- Evidence `W1-L02-e4` (2026-12-20 05:24:16 UTC, message 12.1.967, role A; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/12` line 4880): "# I. The original axiom"
- Evidence `W1-L02-e5` (date not known; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Five-01a289a3/Pass3/audits/J.md` line 3): "J008's “yes, charge and otherness” names the terms of its particular reduction."

## Left out 3

The six steps need more inputs than steps 1 and 2 name. The same Dec 18 message lists five roles (admissibility, distinction, record, context, requirement) and says they cannot be dropped by giving them one name. "Context" (what can be swapped in, so composition can show a hidden difference) and "requirement" (the question) are not in the plain-word table.

- Evidence `W1-L03-e1` (2026-12-18 19:23:38 UTC, message 28.2.815, role A; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 10683): "These are roles. They need not be five independently supplied physical entities."

## Left out 4

CANON.md does not stop at the four questions. Straight after them it adds two more duties: show a concrete Lean example for every abstract structure before a result is registered, and give three definitions with equal values for the complete index. The Dec 21 "4-Step" list folds both in.

- Evidence `W1-L04-e1` (file date not known; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 24): "Before registration, exhibit a concrete Lean inhabitant of each parametric structure and each certificate premise."
- Evidence `W1-L04-e2` (file date not known; `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` line 26): "Use **three definitions with equal values** for the complete index."

## Left out 5

The program gives back a third thing besides the pair and the repair: the smallest state that still keeps every observable difference. "In short" names only the pair and the repair. (The write-up has this further down, in its table.)

- Evidence `W1-L05-e1` (correction dated in the file "03:45, Dec 17"; `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` line 110): "The program in `obelisk-core` returns the collision, the minimum probe that repairs it, and the smallest observation-preserving quotient."

## Left out 6

Two limits stated beside the sources the section uses, and not passed on. The repair says what must be supplied; it does not show that it is forced. And a "yes" over a finite set of cases needs every case checked.

- Evidence `W1-L06-e1` (correction dated in the file "03:45, Dec 17"; `2-core-and-proofs/20261222-repo-obelisk-v7-ship/verification/dec17-0053-all-sessions.md` line 114): "What still holds: these outputs are characterisations. They state exactly which distinction must be supplied and do not show that it is forced."
- Evidence `W1-L06-e2` (2026-12-12 (date as given by the write-up); `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md` line 7): "Certification over a finite domain requires exhaustive coverage, and infinite domains may require a proof by structure."

## Left out 7

On "binary x sign" as the start: in the Dec 13 session that built Core, the AI reported a gap in deriving the whole system from it, and took the measurement rule as an added premise.

- Evidence `W1-L07-e1` (2026-12-13 18:04:42 UTC, role A; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` line 22.1.6350): "There is also a mathematical gap in deriving the whole system from binary × sign."

## Left out 8

The Dec 18 message that gives the six steps also names what it leaves open: how the first question gets chosen from inside. That bears on "What it cannot do".

- Evidence `W1-L08-e1` (2026-12-18 19:23:38 UTC, message 28.2.815, role A; `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` line 11406): "The existence of two distinguishable possibilities does not tell us how either possibility acquires access to the distinction between them."

# What the checker could not check

Not checked: (1) I ran no proof and no program, so "the record forces the answer" is checked only as what the texts say. (2) The date of CANON.md: the file has no date inside; it links a ledger named dec17, and the same file (same hash) is in the Codex recovery zip. (3) The 03:45 time of the Dec 17 correction is written in the file with no time zone. (4) The Dec 13 glossary date and the Dec 21 00:11 time of the .obl conversation are taken from the write-up, not re-derived. (5) "Not repeated anywhere else" rests on a whole-collection text search for one phrase of the six steps, over the repository and the unpacked zips; scanned images and PDFs were not searched. (6) "No number": I searched the readers' claims and the user-role lines of the 150 saved sessions, not every file. (7) SIDE_STUDY_PROTOCOL.md, which one Dec 21 dossier names beside CANON.md as the definition of the algorithm, is not in the collection as far as the label index shows, so I could not read it. (8) I did not read the later dossiers in full, only the lines that state their step lists. Also found, outside this section: the write-up's opening line says a script checked every quote word for word; on this copy the checker reports 6 of 53 as missing (Q47 to Q50, Q52, Q53), because the Pass62 copy of that session file holds no message text. The words are all in the Observatory-01a289a3 copy.
