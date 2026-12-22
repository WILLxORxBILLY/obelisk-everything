# What the Obelisk algorithm is

Agent-written. Version 8, 2026-12-22. Billy asked that everything rest on the latest material, not on one reading. So this version starts from the newest session in the collection. Everything older comes after it, as history. Changes are listed under "Corrections after a second check". All 488 reading packs have been read. `COVERAGE.csv` shows what is in each pack. `NOT-READ.md` lists what each reader skipped.

A script checked every quote here word for word against its file. The words read from the notebook photo are the one exception. Times are UTC, from the saved session files where they exist. "Proved" means that the source says it is proved. No proof and no program was run again.

## The latest: Dec 20, 18:04, to Dec 21, 00:40

The Obelisk algorithm is **one test, run in a loop**. The newest work on it in the collection is one Codex session. It opens with Billy's request: "OK LOOK WE REALLY NEED TO ACTUALLY SOLIDIFY AND LIKE FINALIZE THE BLUEPRINT AND INTRICATE DETAILS OF THE .OBL LANGUAGE" (Q77). Its copy in `Grand150` stops at about 20:30 on Dec 20. The full text, to Dec 21 at 00:40, is `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`. Files dated later are packages, lists and digests of work. Where they differ from this session, it is said below.

**What the algorithm does there.** Billy asked: "Prove that it is 100% deterministic. Prove it forcibly using the obelisk algorithm." (Q78). Then: "Use the Obelisk algorithm. Strip everything supplied. Prove it from the actual foundations. No smuggling." (Q8). The answers ran it in this order:

1. Strip everything supplied. Keep only the actual foundations (Q8).
2. Find two cases that the kept record cannot tell apart but that need different answers. That is a collision.
3. Work out what must be kept to tell them apart: "It should determine exactly what must survive to resolve it." (Q3).
4. If the record is enough, "exhibit the recovery" (Q33). If it is not, show exactly what is missing.
5. Say what is proved, what is refuted and what is not established (below).

Its closing line: "The direction is already there whenever the relevant asymmetry is already there. The Obelisk algorithm can recover it, establish the minimum record required to preserve it, and certify precisely when the expressions genuinely permit more than one direction." (Q86)

**Where it starts.** The session starts from Billy's register of foundations, D1 to D7 and F1 to F22. A copy is in `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`. The register was in place by Dec 18, when Billy had it rolled back to F22. Its item D7 gives the whole starting language: `input`, `other` (XOR), `change` (AND, the one step that costs), and one judgement outside them, `recover(record, query)`. That judgement is the test: is the query determined by the record (Q89)? "Everything else must justify its existence through construction, a specific operational requirement, or an additional model assumption." (Q88). The session puts it this way: "Everything else has to earn its existence." (Q79). There is "no primitive time, clock, scheduler, distance, attention, desire, utility, optimization objective, resource scarcity, randomness, or obligation to continue." (Q80).

**The language: 32 words.** On Dec 21 at 00:11 the session "retrieved the dictionary directly from the reference executable" (Q82). Its 32 words are `model`, `port`, `line`, `case`, `word`, `bit`, `read`, `compare`, `other`, `change`, `branch`, `turn`, `braid`, `produce`, `witness`, `compose`, `compile`, `enact`, `covers`, `force`, `switch`, `perp`, `cancel`, `derive`, `reuse`, `reversible`, `build`, `encode`, `decide`, `perp_inf`, `prove` and `refute`. The D7 grammar sits under them (Q83). The session's blueprint says: "Preserve the 32-word dictionary as a versioned computational interface." (Q84). A Gemini session proposed 31 words (Q19). That was never built (Q20), and the latest session does not mention it.

**What is settled and what is open (Dec 21, 00:40).**

- **Proved:** the small question language is deterministic (Q23). When one side's forced answers strictly contain the other's, the direction of new answers is fixed (Q87).
- **Refuted:** a plain two-way comparison does not choose which side acts (Q85). In the running version, a complete saved state does not always force one direction before the next request (Q24).
- **Not established:** that the starting axioms alone make things run by themselves (Q25).
- **The question left open:** "When several distinctions can be supplied, does the expression's existing construction force which one is enacted next, or is the complete collection of available interactions itself the required result?" (Q22). This is D7's open item: "which permitted interaction is enacted" (Q90).

## Earlier: the same test, numbered (Dec 17 and 18)

The clearest numbered version is older than the latest session. It is from Dec 18, 19:23. It says "The entire algorithm follows." and gives six steps (Q35).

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

**Where it starts, in earlier text.** One axiom: "The singular axiom from which it has all propagated." (Q53). Charge and otherness: one thing is other than another (Q10). The algebra is "binary x sign" (Q51). There is no global clock and no metric at the start (Q11), and no "words, metrics, ratios, angles, numbers, predicates, ordering, coordinates" either (Q75). Shape and motion must come out of it.

**What it cannot do.** It cannot choose the question (Q12, Q13). It cannot say whether nature supplies the missing thing (Q37).

## How the parts fit

On Dec 13 a session was asked to "compile the actual Obelisk algorithm from binary × sign in its entirety" (Q50). It built Core (Q49). Its answers describe one machine with two parts.

1. **The algebra.** "binary x sign" (Q51): an exchange, and a sign. "The crossing bit implements AND. Disagreement implements XOR. With constants, those operations can express any finite Boolean function." (Q52, Q45)
2. **The test.** The same session's first answer: "it determines whether the record contains enough information to recover that answer. If it doesn't, it produces a counterexample exposing the missing distinction." (Q47, Q1, Q38)

The small `.obl` grammar writes the same two parts down. Its two operations, `other` (XOR, disagreement) and `change` (AND, the crossing), are the algebra. Its one judgement outside the language, `recover(record, query)`, is the test (Q18). That grammar has no parser. Its formal form is a 24-line Lean file that defines `input`, `other` and `change` and ties them to the recovery theorem (Q76). The built 32-word language keeps `other` and `change`, and does the test with the words `covers` and `force` (Q68).

## The same algorithm in nine places

Newest first.

| Date | Where | What it says |
|---|---|---|
| Dec 21, 00:11 to 00:27 | The last turns of the latest session (Q3, Q8, Q33) | "Strip everything supplied." Then "exhibit the recovery", or show "exactly what is missing" |
| Dec 20, 02:21 | An AI overview in session RECOVERY AND SYSTEMATIZE (Q66, Q67) | "Find the distinctions it preserves. Find the distinctions it collapses. Determine whether the collapse changes a required consequence. Establish what additional information would repair it." Billy answered: "Pretty solid. Good work." |
| Dec 18, 19:23 | The closing synthesis of session COMPARISON (Q35) | The six steps above |
| Dec 17 or later | v7 `CANON.md` (Q4 to Q7), and a study README (Q39) | "What is forced?", "What is supplied?", "What is the minimum repair?", "What is the next irreducible reduction?" |
| Dec 17 | v7 referee note (Q36, Q38) | The same test. Core "returns the collision, the minimum probe that repairs it, and the smallest observation-preserving quotient" |
| Dec 13, 12:31 | Session "Write A Theorem", asked to use the algorithm only (Q2) | "If two cases share a record and require different answers, that record is insufficient." |
| Dec 13 | Session "Locate the Obelisk algorithm" (Q47 to Q50, Q52, Q53) | First answer: the algorithm decides "whether the record contains enough information to recover that answer". Asked to compile it "from binary × sign in its entirety", the session built Core. |
| Dec 12 | `Obeliskal-Theory` glossary (Q1) | "tests whether a requested answer is constant on each class of cases with the same available record" |
| No date | A Lean file (Q40) | Names the three parts in the program: `collision`, `protection` (smallest repair) and `closePartition` (smallest state to keep) |

Other lists carry the same name and differ. Most are in dossiers packaged on Dec 21 and 22: four steps in two different orders (`F-outside-047-001`, `006`, `007`), a five-stage loop (`F-outside-048-002` to `006`), the steps Split, Map, Force, Check, Repair (`F-outside-049-001`), a different set of four "Canon questions" (`F-outside-049-003` to `007`), and conjecture, probe, collide, extract, certify (`F-outside-045-001`). One session proposed a five-stage verifier (`S-sessions-051-012`). They keep the middle, a collision and the smallest repair, and change the start and the end. The name is sometimes used for something narrower: the signed multiplication inside Core (`S-sessions-042-065`), or one rule for which pair acts next (`S-sessions-048-055`).

## How the versions relate

Newest first.

| Version | Date | What it did |
|---|---|---|
| The latest session | Dec 20, 18:04, to Dec 21, 00:40 | Works from Billy's register (D1 to D7, F1 to F22). Keeps the 32-word dictionary (Q84), with the D7 grammar under it (Q83). Proves the small language deterministic, and shows that comparison alone does not choose who acts (Q23, Q85). See "The latest". |
| `.obl`, 31 words | Dec 18 to 21 | A Gemini session makes each expression one AI session with a private context, and cuts the 32 words to 31 (Q19). Its first turns are from Dec 18 (Q72). The same session (its address starts `58eb4b5a`) was pasted into a Codex session on Dec 19 at 23:03 (Q73), and packaged on Dec 21 (Q71). The turn with the 31 words has no date. It was never built (Q20). The latest session does not mention it. |
| `.obl` | Dec 18 to 20 | Turns the test into a language. The small grammar builds a question from `input`, `other` (do the two differ?) and `change` (are both true?), with one judgement outside it: `recover(record, query)` (Q18). That grammar has no parser. A 24-line Lean file defines it and ties it to the recovery theorem (Q76). The built language is the 32-word Rust `obelisk-lang`, which runs for finite tables (`reports/A-obl-001.md`). It has no word `input`, and it retires `recover`: the test is done by `covers` and `force` (Q68). `force` gives one of four answers: infeasible, forced false, forced true, free (Q74). |
| v7 | Dec 17 or later | `CANON.md` turns the test into the four-question loop (Q4 to Q7). |
| v5 and v6 | v5 by Dec 5, v6 Dec 15 | Hold the test as a proved statement (Q15). v6 took it over from v5 with "Proofs unchanged" (Q16). |
| Core | Dec 13 | Runs the test on finite tables as one of its operations, `finite`: "Compile a finite decoder or return a collision. Optional probes give minimum repair." (Q69, Q17, Q38). The caller chooses the operations and their order. Core does not run the loop by itself. It was compiled from binary × sign when a session was asked for the algorithm "in its entirety" (Q49, Q50). The "Frozen" package is the first version, with 9 source files. The later one has 12. |
| v4 | Dec 8 to 9 | Set the starting point: expressions exist, they may compete and compose, energy drives them, and time is not the main driver (Q14). The test is not in it by name. |

## Where the parts came from

Most of this is from before Dec 11. Billy said to take everything from before about Thanksgiving (Nov 26) with a huge grain of salt. The table shows only when a part first shows up in the files read so far. It does not show that the older form is right.

| Part | First found | What the text says | Source |
|---|---|---|---|
| Compare, then loop | Sept 22 | Billy: "put the different arguments in question next to each other and assess them relatively, algorithmically loop through that process" | Q54 |
| Charge | Oct 19 | Billy: "if there's a charge in the latent space maybe that's a catalyst." | Q55 |
| Is, isn't, both, neither | Nov 12, 22:12 | Billy: "here it is. Nagarjuna Is Isn’t Is both Is neither" | Q56 |
| Is what you keep enough? | Oct 27 | An approved line: "A state at a moment is what the next moment depends on: given the state, the earlier history adds nothing." | Q65 |
| Same now, different later | Nov 14 | A maths study: two cases "that become indistinguishable under the proposed reduced description but have demonstrably different future fluctuation laws" | Q59 |
| Things that are not A | Nov 16 or 17 | Billy: "the only real approach at the outset is to deterministically define a discrete set of "things" that are not A" | Q57 |
| Finding the way by exclusion | Nov 17 | A note to an agent: "Founder asks whether algorithm is better characterized as an anti-signal walk" | Q58 |
| Same now, different later, in Obelisk | Dec 4 | "same configuration can hide different futures" | Q60 |
| Compete and compose | Dec 8 | Two expressions with the same two ends "compete". Two that chain through a middle one "compose". | Q61 |
| The four answers as two pairs | Dec 9 | "Four states in two opposed pairs: is and is not; is both and is neither." | Q62 |
| Charge and otherness | Dec 12, 02:12 | "it is just charge and otherness" | Q10 |
| binary × sign | Dec 12, 07:55 | "the axiom is the algebra. y = binary x sign" | Q51 |
| The test, compiled | Dec 13 | Core is built | Q47 to Q49 |

Three readings made here, from the table:

- **The test.** Its question, is what you keep enough, is there by Oct 27, for one answer only: what the next moment depends on (Q65). Two cases that look the same now but differ later show up in a maths study on Nov 14 (Q59), and in the Obelisk record by Dec 4 (Q60). The glossary states it as the test, for any answer, on Dec 12 (Q1).
- **Otherness.** It has an older line: the four answers (Q56), the things that are not A (Q57), and the question of finding the way by exclusion (Q58). The notebook page below is in the same line.
- **Language.** It turned around. In September: "language is a convention to communicate meaning, it isn't the meaning itself." (Q63). On Dec 20: "The language is the logic is the math is the meaning is the memory" (Q30).

## The notebook page

Billy sent the page on Dec 20 at 02:30, right after the answer that stated the test as four moves (Q66). His words: "Pretty solid. Good work. How’s it tracking vs my shroom doodles?" (Q67). Under "Model Calls" the page says: "X is. List Y and Z that aren't. X is not. List Y and Z that are." It puts a thing beside what it is not. The first answer about the page (Dec 20, 02:32) makes the same link: "You're trying to obtain the identity of something through its relationships to alternatives." (Q43, Q44). That answer was hidden in the session copy. Its text is in the saved session file. A second answer, 16 minutes later, said the first had overstated how far the drawings were ahead of the mathematics (`S-sessions-048-009`). The page itself has no date. The second answer says the drawing was shown to another tool on Dec 9 (Q21).

## What is not settled

Newest first. Items 1, 2, 3 and 5 rest on the last answer of the latest session (Dec 21, 00:40).

1. **What makes the next thing happen.** The test shows which next steps are possible. It does not make one happen (Q22). The Dec 21 morning text adds that least cost and symmetry do not choose one either. It keeps every compatible next state, because picking one would add a rule (Q34). In D7 this is the open item: "which permitted interaction is enacted" (Q90).
2. **"100% deterministic".** Proved for the small language (Q23). Refuted, in the running version, for the claim that the complete present state always forces one direction (Q24). Not established for the axioms alone (Q25).
3. **How much comes from otherness alone.** Latest: a plain two-way comparison does not choose which side acts (Q85), and the axioms alone are not shown to make things run (Q25). Earlier sessions found the same, round after round. Most rounds needed something added, and the test says exactly what (for example reports `S-sessions-026`, `033`, `035`, `038`, `046`, and Q26 of Dec 18).
4. **Which `.obl`.** The latest session keeps the 32 words, with the D7 grammar under them (Q82 to Q84). Two side designs exist: the 31-word session language (Dec 18 to 21, never built), and a language that finds the smallest state you must keep (Q27), described by Dec 10 (Q70). The latest session mentions neither.
5. **Is, isn't, both, neither against forced true, forced false, free, impossible.** Some text treats these as the same four things (`B-recovery-exports-002-007`). The Dec 21 text says that a translation must be chosen first (Q28).
6. **How old the idea is.** None of the 172 readers of the older folders found this algorithm, the test in a loop, written down before December. Before then there are other procedures, such as motion laws for the cone model and designs for how expressions meet. Most of them are AI drafts that were never adopted. The parts that last are in "Where the parts came from".

## The leads from the first session

- **Notebook page:** found and read from the photo, `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/WholePicture/Notebook.jpg`. The cone, the orbit, "Model Calls" and "This is top down" are all on it. The first answer about it was hidden in the session copy, and is now recovered (Q43).
- **"STRIP AWAY THE SUPPLIED ...":** found in session `01a29078`. That run ends on ".obl. Ground everything in .obl." (Q29). The line "The language is the logic is the math is the meaning is the memory" is in the other session, `01a29203` (Q30). It came after the AI had tied every record to an `.obl` file. The AI then noted: "I treated `.obl` as a label on the record." It read the line as saying that "the expression itself has to carry the operation, its meaning and what survives for the next operation" (Q64).
- **The 32-word test:** most likely the demand to list the 32 words with their definitions (Q31). It is in 16 of the 150 saved session files. The full list is in `reports/A-obl-000.md`.
- **The Dec 8 message:** found in the original print of that conversation (Q14).
- **`CANON.md` and `obelisk-core`:** Core runs the test as one operation (Q69). It was built on Dec 13 (Q47 to Q49). `CANON.md` states the loop around the test in words. Neither is the origin, because the test was already proved in v5. The study protocol that study notes link to, `SIDE_STUDY_PROTOCOL.md`, is not in the collection.
- **"v6 has no running version":** v6 holds the proof. A word search of its program files for "collision" found only two game scripts (`engine/games/check.py`, `response_game.py`), and neither is a general program for the test. The general program is `obelisk-core`, in another folder. The readers of the v6 documents found no other statement of the algorithm in them.

## The Codex recovery count

The newest `README.md` in the 3.26 GB set (master v10) says that 177 of 891 gaps are open. The gap list beside it gives the same count: 177.

## Corrections after a second check

**Version 8: latest first.** Billy asked that everything rest on the latest material, not on one reading. This version starts from the newest session (Dec 20, 18:04, to Dec 21, 00:40). Version 7 showed the 31-word design as if it were the newest step. It is one Gemini proposal that was never built, and the newest session uses 32 words (Q82, Q84). Version 7 also said that Billy's register (D1 to D7, F1 to F22) is not in this collection. A copy is, in `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`.

Version 7 came from a check by another session:

Another session that Billy opened checked version 4 of this write-up against the files. Its results are on its own branch, `claude/vibrant-mccarthy-nh87j8`, under `deep-pass-20261222/second-session/`. I checked each point below in the files before changing anything here.

- **Other step lists.** Version 4 said that no other list of steps disagrees. That was wrong. Other lists carry the same name and differ (see "The same algorithm in nine places"). The second session lists 242 step lists in all. I have not rechecked that list.
- **31 words.** Version 4 dated this design Dec 21. That is only when it was packaged. Its session ran from Dec 18 (Q71 to Q73). It was never built, and the newest session uses 32 words.
- **The other `.obl` design.** It was described by Dec 10, not first on Dec 21 (Q70).
- **Hidden messages.** Version 4 said that 327 were still hidden. Counted again, one per message: 266 have no text in the saved session files, and all 266 have it in the longer session copies. That text is now in the packs.
- **No number.** Version 4 cited Q11 for "no number at the start". Q11 does not say that. Another message of Dec 12 does, so the line now cites that one (Q75).
- **`.obl` and Core.** The small grammar (`input`, `other`, `change`, `recover`) has no parser. The second session said it exists only as text. That is not quite right: a 24-line Lean file defines it (Q76). The built language and Core do the test as one part among others (Q68, Q69, Q74).
- **Added.** The four moves of Dec 20 and Billy's reply (Q66, Q67).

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
| Q18 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` | 22 |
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
| Q54 | 2026-09-22 | `6-older/20261222-repo-obelisk-theory/theory/sources/l3-closure/ORIGINAL-DIALOGUE.md` | 2011 |
| Q55 | 2026-10-19 | `6-older/20261222-repo-obelisk-theory/research/handoffs/obelisk-lead-handoff-20261109/OBELISK-WHAT-IT-IS.md` | 128 |
| Q56 | 2026-11-12 22:12 UTC | `6-older/20261222-repo-obelisk-theory/research/handoffs/gemini-polarity-20261112/TRANSCRIPT.md` | 21 |
| Q57 | 2026-11-16 or 17 | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/133` | 1663 (133.1.1533) |
| Q58 | 2026-11-17 | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-results-20261220/studies.csv` | 6991 |
| Q59 | 2026-11-14 | `6-older/20261222-repo-obelisk-theory/research/handoffs/investigator-archive-20261114/INVESTIGATOR_ARCHIVE/record/transcript_verbatim.md` | 6724 |
| Q60 | 2026-12-04 | `6-older/20261222-repo-obelisk-v5/reviews/2026-12-04/carryover/8-v2-v4.md` | 23 |
| Q61 | 2026-12-08 | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/retired-2026-12-08-gameplan/obelisk_v4_master_gameplan.md` | 34 |
| Q62 | 2026-12-09 | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/claude-theory-chat-2026-12-09/03-number-free-reduction-and-break-tests.md` | 56 |
| Q63 | 2026-09-18 | `6-older/20261222-repo-obelisk-theory/research/handoffs/obelisk-lead-handoff-20261109/S2-meaning.md` | 31 |
| Q64 | 2026-12-20 13:33 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/5` | 6321 (5.1.17083) |
| Q65 | 2026-10-27 | `6-older/20261222-repo-obelisk-theory/archive/records/runs/20261027-contract-refresh-2/outputs/13-check-statements.txt` | 46 |
| Q66 | 2026-12-20 02:21 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 2185 (6.1.5632) |
| Q67 | 2026-12-20 02:30 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` | 2437 (6.1.5648) |
| Q68 | date unknown | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs` | 214 |
| Q69 | 2026-12-13 | `3-studies/apps-and-tools/earlier/obelisk-core/Sources/Compiler.swift` | 32 |
| Q70 | 2026-12-10 | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md` | 99 |
| Q71 | 2026-12-21 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/00_README_AND_MASTER_INDEX.md` | 3 |
| Q72 | 2026-12-21 | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/00_README_AND_MASTER_INDEX.md` | 55 |
| Q73 | 2026-12-19 23:03 UTC | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/13` | 9539 (13.1.10570) |
| Q74 | date unknown | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` | 966 |
| Q75 | 2026-12-12 01:50 UTC | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a267b6-5db1-7e20-b07c-ece0ee34678b.js` | 33.1.1497 |
| Q76 | date unknown | `3-studies/exchange-and-witnesses/compose-audit-3e80/Strict.lean` | 4 |
| Q77 | 2026-12-20 18:04 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 29 (main.md message 13) |
| Q78 | 2026-12-20 23:59 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 2552 (main.md message 7420) |
| Q79 | 2026-12-20 20:50 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 643 (main.md message 4512) |
| Q80 | 2026-12-20 20:50 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 645 (main.md message 4512) |
| Q81 | 2026-12-20 20:50 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 641 (main.md message 4512) |
| Q82 | 2026-12-21 00:11 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 2570 (main.md message 7776) |
| Q83 | 2026-12-21 00:11 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 2585 (main.md message 7776) |
| Q84 | 2026-12-20 18:44 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 72 (main.md message 1356) |
| Q85 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3922 (main.md message 8233) |
| Q86 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3982 (main.md message 8233) |
| Q87 | 2026-12-21 00:40 UTC | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` | 3928 (main.md message 8233) |
| Q88 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` | 17 |
| Q89 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` | 22 |
| Q90 | by 2026-12-18 | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` | 28 |

## What has not been read, and what is missing

- **Reading packs:** all 488 were read. By their readers' own account, 413 were read in full. `NOT-READ.md` gives what the other 75 skipped or only skimmed. `COVERAGE.csv` lists every pack. `PACK-CONTENTS.csv` says which file is in which pack. 
- **Text found only in PDFs, web pages, tables and data files** is in packs `J-extra` (current) and `K-older-extra` (older).
- **Hidden session messages:** 699 different requests and answers are marked `[withheld]` in the short session copies (`Grand150/src`). 433 have their text in the saved session files (packs `L-withheld`). This includes the Dec 13 session that built Core. The other 266 have their text in the longer copies (`GrandRead/history`). All of that text is now in the packs.
- **Session text found later:** 105 requests and answers that are only in the longer session copies (`GrandRead/history`) were packed and read (pack `M-gap-000`). So were 14,363 progress notes that the AI wrote while it worked and that hold text found nowhere else (packs `N-notes`). Another session found the first of these two gaps.
- **Left out of the packs:** exact repeats, progress notes with no new text, raw number files (`DATA-FILES-NOT-READ.csv`), generated or outside data (`EXTRA-TEXT-NOT-READ.csv`), `.obl` programs and tables, program code, logs, and images other than the notebook page.
- **Quote check:** 25,429 quotes in the reader claims were checked against their files. All but one match. That one, `F-outside-012-028`, is not used. 12 quotes from one saved log match only after the line numbers that a file-reading tool printed between the words are taken out (`tools/README.md`).
- **Cut off:** two outside papers, `2609.37699.pdf` and `2612.02613.pdf`, cannot be opened.
- **Not in this repo:** `SIDE_STUDY_PROTOCOL.md`, v8, most of the v7 source, the October raw record of about 8 GB, and the ArkenOS folder itself. A copy of its register, D1 to D7 and F1 to F22, is in `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`.
