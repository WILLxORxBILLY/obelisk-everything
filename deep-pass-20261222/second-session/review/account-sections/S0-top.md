# What the Obelisk algorithm is: a latest-first account

Agent-written, 2026-12-22, by the second deep-pass session (https://claude.ai/code/session_01K7geJk5Vu2tctVyA13hgsb). It is built from the checked results of both deep-pass sessions.

**Version 2, 2026-12-22, late evening UTC.** Billy asked "You sure?" and asked if the work was checked against the Google Drive. Three more checkers then tried to disprove version 1, and the live Drive folder was read for the first time. This version has their corrections. The list is in "What the second check changed".

**How to read it**

- The newest material comes first. For this effort the latest counts most. Text from before about 2026-11-26 is early material and is marked as such.
- Who wrote a text is a plain label here: "user-typed", "user side", "AI", "handwritten", "code". It carries no weight. "User side" means that the message is on the user's side of a session. It can be typed or pasted.
- An id in square brackets follows each statement. The table at the end gives the exact words, the file, the line and the date for each id. A script compared each quote with its file, word for word. One id is an exception: readers transcribed the notebook photo by eye.
- Nobody ran any program or proof again. "Proved" and "runs" mean that a source says so, or that a reader read the code.
- This account does not decide what the algorithm "really" is. It shows what the record holds, and where the record does not settle a point.
- Times are UTC. "Screen clock" marks a time that was read from a phone recording. Those times are not established UTC [Y-live-04].

## In short

**Newest first.** The newest material is the set of overnight sessions of 2026-12-21, rebuilt from phone recordings. No report of those sessions defines the algorithm or lists its steps [O-10-004, O-13-001]. The user side orders its use: "forcibly using obelisk algorithm and rooted in .obl target" [Y-live-10]. The AI side uses the name for a run of tools: "the actual .obl evaluator and pinned Obelisk Core algorithm" [O-09-002]. The section "The overnight sessions" has the details.

1. **The record uses the name for more than one thing.** The table below has ten uses. Another grouping gives another count. No text found says in one sentence that all of them are one thing. Several texts join some of them (see "What joins them").
2. **The first dated use of the name is a test.** The earliest timed use found is an order of 2026-12-13, 01:08: "USE THE OBELISK ALGORITHM AS A VERIFIER" [c10-006]. An AI glossary with the file date 2026-12-12 says the algorithm "tests whether a requested answer is constant on each class of cases with the same available record" [W3-s01-e1]. In plain words: do two allowed cases leave the same record and need different answers? If no such pair exists, the record gives the answer. If one exists, the next step is the smallest addition that separates the pair.
3. **Lists of steps come later, and they differ.** `CANON.md` has four questions [W1-s10-e1]. They stand under the heading "Assumption stripping and collision loop" [K-023]. Only the title of the file has the word: "Obelisk proof and algorithm index" [K-020]. One AI answer of 2026-12-18 has six steps [W1-s02-e1]. Dossiers of 2026-12-21 and 22 have their own lists [F-outside-047-001, F-outside-049-001]. The newest text by file date is an AI dossier of 2026-12-22. It gives a research loop and does not state the test: "driven by the **Obelisk Algorithm**: formulate a sharp structural conjecture" [K-070].
4. **"Binary x sign" is the stated start.** A user-typed message of 2026-12-12 says "the axiom is the algebra. y = binary x sign" [c08-054]. On 2026-12-13 a user-typed message says the algorithm means "the core logic. The singular axiom" [W1-s13-e1]. The AI asked which statement was meant [K-010]. The reply did not choose [03-observatory-00567]. The AI took binary x sign [K-018]. A later request that day says "compile the actual Obelisk algorithm from binary × sign in its entirety" [W3-L02-e1]. The result is the program Core [W2-s02-e1]. So one message puts the name on the axiom. The others make the algebra the place where the algorithm starts.
5. **"Force logic" and the name stand in the same place.**
   - 2026-12-13, 18:46 to 19:10. The exchange is an argument about whether P versus NP is solved [K-001]. The AI says that the force theorem does not settle it [K-002]. It says the open question is about "one procedure that reads both outcomes" [W2-L04-e2]. That is a fast procedure that reads, for every encoded formula, whether a switch is forced false [K-013, K-014]. The user-typed reply at 19:10 is "THE FUCKING ALGORITHM IS THAT PROCEDURE." [W2-L04-e1] The same message calls it "THE ALGORITHM THAT SOLVES P VS NP" [K-003].
   - 19:23 to 20:10. The AI put two force procedures into Core: "Both decide individual instances exactly within their work limits." [K-004] It says that neither settles P versus NP [K-004]. At 20:00, user-typed: "did you fuck up my algorithm?" [K-005] At 20:10 the AI gave back the first build, "a byte-for-byte copy of the pre-extension archive" [K-006]. That build has no force procedure.
   - 2026-12-17 and 18, same session. 45 orders on the user side say "Use the full native Obelisk force logic" [K-008]. From 2026-12-18, 02:25, 26 orders say "Use the full native Obelisk algorithm" in the same place [K-009]. A script counted them.
   - 2026-12-20, user-typed: "32 words and THE ACTUAL CORE LOGIC OF IT ALL FORCE LOGIC" [c14-081].
6. **The newest code puts the test and "force" under one heading.** The `.obl` tool rejects the old word `recover`. It says the word is "unified under 'covers(W, q)' and 'force(W, w, q)'" [X-code-obl-017]. `covers` makes the check for every record value [K-080]. `force` makes the same check for one record value [K-081]. A third word, `switch`, takes a formula in clauses and gives a force value [K-082]. A checker reads it as the force switch of 2026-12-13. All three stand under "IV. Force-Logic Judgments" [K-084]. A text pasted on the user side on 2026-12-18 says the same in words: "This single criterion supports the following constructions." [K-032] Two of the constructions are "Force Restrict to one occupied record value." [K-034] and "Recovery Check preservation across all cases." [K-035] That text does not use the word "algorithm".
7. **On the user side the algorithm is an order.** The readers of the user side found no message that lists the steps of the test (15 reports, folder `steering-record/`). The short standing order does not say which use it means: "FORCIBLY USE OBELISK ALGORITHM TO DERIVE NEW MATHS OR INVARIANTS ETC, ELSE REDUCE OR FALSIFY OR GENERALIZE OR UNIFY." [c11-032] Other orders do say what to use: as a verifier [c10-006], "Use the binary × sign force logic." [K-007], and the two wordings in point 5.
8. **What runs.** Three programs run the test on a table that the caller gives: Core, obelisk-local and the `.obl` tool [X-code-core-009, X-code-local-013, X-code-obl-030]. No program does all six steps [X-code-core-022, X-code-obl-029]. Three do a part of the cycle on a given table. The `.obl` tool has a loop that tries new columns at a rising cost until the test passes [K-083]. The test in Core splits record classes until nothing changes [X-code-core-020]. One obelisk-local tool is described as "Integrated Obelisk. One target per state." [K-085] No program decides what is allowed, what is seen, or what to test next. The guides of Core and obelisk-local give that job to the AI that calls them [K-088, K-089]. `CANON.md` says which Core to use: "Use the full native engine first. The 12 Swift files include ForceGraph, GroupCurvature and PhaseFold." [K-021] That later build has 18 operations, not 14. The four added ones include the force procedures [X-code-core-038, X-code-core-046].
9. **Before December.** No use of the name "Obelisk algorithm" with a date before 2026-12-12 was found. The search covered 506 dated messages that have the phrase, the evidence index and the text files of `6-older`. It did not cover the zips and PDFs in `6-older`. Earlier messages speak of an algorithm that is still wanted. 2026-11-22, user side: "why isn't there an algorithm for how the cells are configured?" [K-074] 2026-11-17, user side: "it's really actually on me to come up with a good algorithm for the geometry" [K-075]. A user-typed message of 2026-11-17 speaks of "a quantum encoded representation" [c02-032]. That exchange is about a model as the answerer: "can i throw an llm into be the answerer?" [K-077] The notebook page has no date, and the word algorithm is not on it [17-images-00001].
10. **Not settled in the newest texts: what makes the next thing happen.** A recovery text of 2026-12-22 says the overnight results "do **not** establish that the system chooses its own next operation" [W5-s09-e5]. The overnight sessions say it themselves. Open: "what determines their next available transformation" [O-13-043]. Settled, by the AI's account: a bare comparison "cannot select one participant" [O-10-030].
11. **The live Drive folder has seven files that the repo does not have.** They arrived on 2026-12-22 at 22:53. They are version 11 of the Codex recovery. They do not define the algorithm anew. See "New in the live Drive".

## One thing or several?

The record does not settle this in one sentence. It joins some uses and keeps others apart.

| The name is on | When | Evidence |
|---|---|---|
| A test: same record, different answers | from 2026-12-12 | AI glossary [W3-s01-e1]. Order: "USE THE OBELISK ALGORITHM AS A VERIFIER" [c10-006]. |
| One Lean theorem | 2026-12-17 | Pasted on the user side: "Run the Obelisk algorithm" [S-sessions-014-016], with the name of the theorem. |
| Lists of steps that differ | 2026-12-17 to 22 | Four questions [W1-s10-e1]. Six steps [W1-s02-e1]. Dossier lists [F-outside-047-001, F-outside-049-001]. |
| The start, "binary x sign" | 2026-12-12 to 20 | User-typed: "the axiom is the algebra. y = binary x sign" [c08-054]. User-typed: "the core logic. The singular axiom" [W1-s13-e1]. AI, 2026-12-20: "Following the actual Core algorithm, begin with the two actions on binary position and sign." [W3-s10-e1] |
| "Force logic": procedures that read whether an answer is forced | 2026-12-13 to 20 | User-typed: "THE FUCKING ALGORITHM IS THAT PROCEDURE." [W2-L04-e1] Orders of 12-17 and 18 [K-008, K-009]. User-typed, 12-18: "did we not determine force logic and the standard definitions of complexity?" [S-sessions-000-029] User-typed, 12-20 [c14-081]. |
| All the machinery | 2026-12-13 | User-typed, 14:08: "include the quantum, memory, composition and dynamics machinery" [c10-064]. The words come from the AI answer just before [K-012]. At 18:05 a user-typed message does not accept Python as a part: "when python became part of the algorithm" [03-observatory-00569]. The next request keeps "in its entirety" [W3-L02-e1]. |
| The Core program | 2026-12-18 to 21 | AI: "The native Obelisk algorithm itself preserves earlier expressions." [K-072] AI, overnight sessions: "I verified both pairings through the actual Obelisk Core algorithm." [K-060] |
| A research loop | 2026-12-21 and 22 | AI dossier [K-070]. The standing order asks for that kind of work [c11-032]. |
| A contact rule on a graph | 2026-12-20 | AI: "# II. Preserve the original Obelisk algorithm" [K-073]. The rule [S-sessions-048-056]. |
| A cost study of circuits | no date | A study folder with the name `obelisk-algorithm` [K-092]. |
| Early material: an algorithm that is still wanted | 2026-11 | User side [K-074, K-075]. |

**What joins them**

- One file lists most of them. `CANON.md` has the four questions [W1-s10-e1], the "Binary × sign compiler" [K-025], the later Core build with its force files [K-021] and the 84 tools of obelisk-local [K-024].
- One rule is put under force and recovery on 2026-12-18 (point 6) [K-032]. The `.obl` spec keeps it as "One preservation rule (author's item 3)" [K-030]. It says the constructions are "derived uses of the rule, not language primitives" [K-031].
- The newest code puts the test and force under one heading (point 6) [K-084, X-code-obl-017].
- Orders of 2026-12-17 and 18 put "force logic" and "algorithm" in the same place (point 5) [K-008, K-009]. At 01:59 on 12-18 an order says "USE THE FUCKING OBELISK ALGORITHM WHEN ALL ELSE FAILS" [K-016]. The AI answers with force and the test together: "Obelisk’s native force graph, phase fold and recovery operations" [K-017].
- 2026-12-20, 13:33, user-typed: "The language is the logic is the math is the meaning is the memory" [K-040]. AI reply: "I was separating things you meant as identical." [K-041]
- The AI answer with the six steps puts one theorem under all of it: "Everything keeps returning to the original Obelisk theorem." [W3-s06-e1]
- 2026-12-21, 00:11, AI: "I ran the actual Obelisk algorithm." [K-050] It names what it used: "the existing `.obl` evaluator, the original Obelisk Core binary, the local Obelisk compiler and Lean 4.36" [K-052].
- One exchange of 2026-12-20 joins the notebook page to the December work:
  - 02:21, AI: a synthesis that gives the method as four moves. It starts "Find the distinctions it preserves." [S-sessions-006-010]
  - 02:30, user-typed, with the photo of the page: "Pretty solid. Good work." [c14-037]
  - 02:32, AI: it matches the page to the December algebra, part by part. It says that in places the doodles are "still ahead of the formal work" [W5-L06-e2]. It calls the two "Model Calls" lines "the little prompt-engineering exercise at the bottom of this page" [K-042]. This is the only reading of those two lines in the record. No text says what they are for.
  - 02:48, AI: it takes part of that back. "I was wrong about how far ahead of the mathematics your doodles were." [W5-s06-e1]

**What keeps them apart**

- The session that built Core set a limit: "The signed calculus is derived from the core." [W2-L01-e1] The other inputs "enter as explicit model premises" [W2-L01-e1].
- The notes of Core give the test and the force switch two origins. The test: "original v6 Obelisk recovery, refinement, composition and dynamics modules" [W2-L01-e4]. The force switch: "Original force-switch encoding and singleton graph propagation." [K-053]
- On 2026-12-13 the force procedure was a search that decides one encoded formula [K-013]. The test works on a table of cases [X-code-core-009]. A checker read these as two different operations. The AI called the force procedures its own additions: "I blurred the distinction between the original algorithm and my extensions." [W2-L03-e2]
- The step lists of 2026-12-21 and 22 differ from each other and from the six steps [F-outside-047-001, F-outside-049-001].
- 2026-12-21, AI: "The Obelisk algorithm is supposed to do more than exhibit a collision." [K-051] So the test alone is not all of it.
- One AI session wrote that the algorithm "is still not a procedure I have access to" [W3-L06-e1].
- An order in the overnight sessions sets the early material apart: "everything dating back only to December, nothing pre December." [K-062]

**What could settle it**

- Billy can say which of these the name means, or that it means all of them.
- Two sources that texts name are not in the collection: `SIDE_STUDY_PROTOCOL.md`, named beside `CANON.md` as the source of the algorithm [W3-L05-e1], and the conversation of 2026-12-09 in which the drawing was shown to another tool [W5-s08-e1].

## New in the live Drive (2026-12-22, 22:53)

Until 22:50 this session checked only against the copy of the Drive folder in the repo. That copy is complete for its date: 5,806 of its 5,807 files are in this session's scan by checksum, and the last one is an older version of the recovery zip. The live folder `My Drive/obelisk` was first read at 22:50. Of the 90 items made in it since 11:00 that day, 71 are in the repo with the same name and size.

- **Seven files are in the live folder and not in the repo.** `Codex-Obelisk-v11-portable-master-verification-kit.zip`, `V11-MASTER-RECEIPT.json`, `Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip`, `V10-FULL-MEMBER-REBUILD-RESULT.json`, `V10-FULL-MEMBER-REBUILD-RECEIPTS.csv`, `Codex-v10-exact-original-tail-71-paths.zip` and `BREAKTHROUGH-READING-MAP.md`. This session did not copy them into the repo. Their Drive ids and checksums are in `drive-live-20261222/FILES.tsv`. The first session lists the same seven.
- **What they are.** Version 11 of the Codex recovery. They hold receipts for a rebuilt master of 11.28 GB that is not in the folder: "The full archive is not included here." [Y-live-15] They also hold 71 exact files of version 10, and a register of the passages that were recovered from the overnight sessions, with a reading map [Y-live-02].
- **How much is new.** The three zips hold 274 files, with repeats. The repo has 192 of them by checksum. Of the text in the other files, about 1.2 MB is in repo text line for line, and 583 KB is not. Four readers read the 583 KB: 140 claims, each quote exact (folder `drive-live-20261222/`).
- **What it says about the algorithm.** It has no list of steps, no test, no notebook page and no 32 words. It has one plain statement of force: "Force is unique attained answer on a **nonempty** fibre, not mere lack of counterexample." [Y-live-01] In plain words: a record value settles an answer only if some allowed case has that value and all such cases agree.
- **A later order.** A screen transcription has a user message under the heading "9:57 AM final user handoff". It says to work "forcibly using obelisk algorithm and rooted in .obl target" [Y-live-10]. It gives no steps. "No response to the 9:57 AM handoff is visible." [Y-live-11]
- **The count of open gaps is now 121, not 177.** "All 121 overnight native dialogue gaps remain explicitly separate." [Y-live-09] By session: "Beal 70, Fork 29, Atlas 13, Blueprint 9, Portfolio 0" [Y-live-03]. Version 10 counted "177 of 891 baseline capture gaps" [W6-s18-e1]. No new file says "121 of 891". That the two numbers count the same list is an inference.
- **Limits that the new files state.** The reading map "is not a new mathematical proof" [Y-live-06]. The overnight work left the "production compiler explicitly unchanged" [Y-live-07]. "Original session recovery remains pending native evidence." [Y-live-13]
- **Five more Drive items look different and are not.** They are Google Docs in the folder `equality-resolvability-rate-and-quantum-capacity-dossier`. They have the names of five repo files and other sizes. A comparison piece by piece found the same text in the repo files.
- **Not read as text in the new files.** The lists of checksums and paths and the passage registers in CSV, JSON and JSONL form (about 40 MB). A script found that the passage text in them is a copy of text in the 99 source reports of the passages zip. Readers read those 99 reports in full (see "The overnight sessions").

## What the second check changed

Three checkers tried to disprove version 1 and the summary that went with it. Each one opened the files. They found no wrong quote and no wrong date. They found these faults, and this version corrects them.

1. **"The name is on five things."** Five was this session's own grouping. The table now has ten uses.
2. **"The record does not say that they are one."** Too flat. Several texts join some of the uses. "What joins them" lists them.
3. **The line of 2026-12-13.** Version 1 left out four facts: the exchange is about P versus NP; the same message says "THE ALGORITHM THAT SOLVES P VS NP" [K-003]; the AI then put two force procedures into Core; one hour later it gave back the first build without them [K-006].
4. **"Before December the name went with the cone."** Not shown. The name was not found before 2026-12-12 (point 9).
5. **"A script checked every quote."** Not fully true for version 1. Two of 251 cited quotes were not in the file that their record named. Another copy of the same session has the words. Both now cite that copy [K-015, K-018].
6. **What runs.** Version 1 said that no program works through the steps. Three programs do a part of the cycle on a given table. The Core build that `CANON.md` says to use has the force procedures (point 8).
7. **The four statements of the first session that version 1 called wrong.** Three are plain errors. The fourth gives a true date that hides an older design.
8. **The small `.obl` grammar.** Version 1 treated it as text only. The first session found a Lean file of 24 lines that defines `input`, `other` and `change` [K-090] and ties them to the recovery theorem [K-091].
9. **The live Drive.** Version 1 was not checked against it. This version is.

10. **The overnight sessions.** Version 1 used the newest material only through the first session's readers. This session has now read the 99 source reports in full. The section "The overnight sessions" is new.

Three readings in this session's chat summary were its own. They are not in this account. The first: that the test and the force procedure are one procedure. The checkers found this true only for `covers` and `force` in the `.obl` tool (point 6). The second: that sessions differ because each takes one list for the whole. The third: that the "Model Calls" lines give the cases for the test. No text says either.
