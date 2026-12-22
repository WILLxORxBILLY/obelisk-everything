# What the Obelisk algorithm is: a latest-first account

Agent-written, 2026-12-22, by the second deep-pass session (https://claude.ai/code/session_01K7geJk5Vu2tctVyA13hgsb). It is built from the checked results of both deep-pass sessions.

**How to read it**

- The newest material comes first. For this effort the latest counts most. Text from before about 2026-11-26 is early material and is marked as such.
- Who wrote a text is a plain label here: "user-typed", "AI", "handwritten". It carries no weight.
- An id in square brackets follows each statement. The table at the end gives the exact words, the file, the line and the date for each id. A script checked every quote word for word against its file.
- Nobody ran any program or proof again. "Proved" and "runs" mean that a source says so, or that a reader read the code.
- This account does not decide what the algorithm "really" is. It shows what the record holds, and where the record does not settle a point.
- Times are UTC.

## In short

1. **In the newest texts the name is on a test, with steps around it.** The test asks: do two allowed cases leave the same record and need different answers? If no such pair exists, the record gives the answer. If one exists, the next step is the smallest addition that separates the pair. The earliest text found that states the test under the name is an AI glossary with the file date 2026-12-12. It says the algorithm "tests whether a requested answer is constant on each class of cases with the same available record" [W3-s01-e1].
2. **The lists of steps differ from text to text.** `CANON.md` has four questions [W1-s10-e1]. One AI answer of 2026-12-18 has six steps [W1-s02-e1]. Dossiers of 2026-12-21 and 22 have their own lists under the same name [F-outside-047-001, F-outside-049-001].
3. **The name is also on the starting algebra.** A user-typed message of 2026-12-13 says the algorithm means "the core logic. The singular axiom" [W1-s13-e1]. A later request that day says "compile the actual Obelisk algorithm from binary × sign in its entirety" [W3-L02-e1]. The result is the program Core [W2-s02-e1].
4. **One user-typed message ties the name to a single procedure.** It is from 2026-12-13, just after Core was built. At 19:04, user-typed: "The force logic forces the solution, always" [03-observatory-00579]. At 19:07 the AI says the two results "start from the same binary × sign rule" [L-withheld-002-028], and that the open question is about "one procedure that reads both outcomes" [W2-L04-e2]. The two outcomes are: an answer is forced, or it is not. At 19:10, user-typed: "THE FUCKING ALGORITHM IS THAT PROCEDURE." [W2-L04-e1]
5. **On the user side the algorithm is an order.** The readers of the user side of the saved sessions found no message that lists the steps of the test (15 reports, folder `steering-record/`). The order that repeats is "DERIVE NEW MATHS OR INVARIANTS ETC, ELSE REDUCE OR FALSIFY OR GENERALIZE OR UNIFY" [c11-032].
6. **Three programs run the test on tables that the caller supplies.** They are Core, obelisk-local and the `.obl` tool. None of them works through the six steps by itself [X-code-core-022, X-code-obl-029].
7. **Before December the name went with the cone.** A user-typed message of 2026-11-17 says "i want to create a quantum encoded representation. that's the whole fucking point of the algorithm" [c02-032]. The handwritten notebook page shows the cone and a two-line procedure for model calls [17-images-00001].
8. **Not settled in the newest texts: what makes the next thing happen.** A text of 2026-12-22 says the results "do **not** establish that the system chooses its own next operation" [W5-s09-e5].

## One thing or several?

The record does not settle this. It shows the name on five things.

| The name is on | When | Evidence |
|---|---|---|
| A test, and steps around it | from 2026-12-12 | AI glossary [W3-s01-e1]. Four questions [W1-s10-e1]. Six steps [W1-s02-e1]. |
| The starting algebra, "binary x sign" | 2026-12-12 and 13 | User-typed: "the axiom is the algebra. y = binary x sign" [c08-054]. User-typed: "the core logic. The singular axiom" [W1-s13-e1]. AI, 2026-12-20: "Following the actual Core algorithm, begin with the two actions on binary position and sign." [W3-s10-e1] |
| One procedure that reads whether an answer is forced ("force logic") | 2026-12-13, 19:04 to 19:10; again 12-18 and 12-20 | User-typed: "THE FUCKING ALGORITHM IS THAT PROCEDURE." [W2-L04-e1], said of "one procedure that reads both outcomes" [W2-L04-e2]. User-typed, 12-18: "did we not determine force logic and the standard definitions of complexity?" [S-sessions-000-029]. User-typed, 12-20: "32 words and THE ACTUAL CORE LOGIC OF IT ALL FORCE LOGIC" [c14-081]. |
| All the machinery | 2026-12-13, 14:08 | User-typed: "include the quantum, memory, composition and dynamics machinery" [c10-064]. At 18:05, user-typed: "when python became part of the algorithm" [03-observatory-00569]. |
| The cone procedures (early material) | September to November | User-typed, 2026-11-17: "a quantum encoded representation" [c02-032]. The notebook page [17-images-00001]. |

**What speaks for one thing that grew**

- One program holds both the algebra and the test. The base of Core is two moves on a pair of bits [X-code-core-026]. Its test, `finite`, is one of 14 operations [X-code-core-006].
- One exchange of 2026-12-13 joins the algebra and the procedure. The AI says both results "start from the same binary × sign rule" [L-withheld-002-028]. The user-typed reply calls the procedure that reads them the algorithm [W2-L04-e1].
- The AI answer with the six steps puts one theorem under all of it: "Everything keeps returning to the original Obelisk theorem." [W3-s06-e1]
- One exchange of 2026-12-20 joins the notebook page to the December work:
  - 02:21, AI: a synthesis that gives the method as four moves. It starts "Find the distinctions it preserves." [S-sessions-006-010]
  - 02:30, user-typed, with the photo of the page: "Pretty solid. Good work." [c14-037]
  - 02:32, AI: it matches the page to the December algebra, part by part. It says that in places the doodles are "still ahead of the formal work" [W5-L06-e2].
  - 02:48, AI: it takes part of that back. "I was wrong about how far ahead of the mathematics your doodles were." [W5-s06-e1]

**What speaks for several things with one name**

- The step lists of 2026-12-21 and 22 differ from each other and from the six steps [F-outside-047-001, F-outside-049-001].
- The session that built Core set a limit: "The signed calculus is derived from the core." [W2-L01-e1] The test in Core came from "original v6 Obelisk recovery, refinement, composition and dynamics modules" [W2-L01-e4].
- One AI session wrote that the algorithm "is still not a procedure I have access to" [W3-L06-e1].
- No user message found says which of the five an order means.

**What could settle it**

- Billy can say which of the five the name means, or that it means all of them.
- Two sources that texts name are not in the collection: `SIDE_STUDY_PROTOCOL.md`, named beside `CANON.md` as the source of the algorithm [W3-L05-e1], and the conversation of 2026-12-09 in which the drawing was shown to another tool [W5-s08-e1].

## Now: what the newest texts say (2026-12-19 to 22)

The six-step list of 2026-12-18 is not repeated in these days. No text withdraws, corrects, replaces or changes it [W1-s02-e1]. Different lists appear. All are AI-written. Unmarked rows are named Obelisk Algorithm. Dossier dates are zip file dates (no evidence id).

|Date |Where |Steps|
|---|---|---|
|12-22 |24-cell dossier |Conjecture; probe with exact arithmetic; collide failures against invariants; extract a theorem; certify in Lean (checks proofs) [F-outside-045-001, F-outside-045-002]|
|12-21 |Quadratic dossier |"Split -> Map -> Force -> Check -> Repair" [F-outside-049-001]|
|12-21 |Fermionic dossier, a "4-Question" loop [W3-s09-e11] |Strip a premise; build a collision pair; find the minimum repair; promote to a theorem; verify in Lean, with Python and a Core receipt (a hash record) [F-outside-046-023, F-outside-046-024, F-outside-046-025, F-outside-046-026]|
|12-21 |Pauli dossier |Strip to the invariant core; locate the collision; add the separating observable; certify in Lean [W3-s09-e13, F-outside-048-009, F-outside-048-010, W3-s09-e14]|
|12-21 |Cone3D dossier |"What is forced?"; "What collides?"; "Minimum repair & complete index"; "Inhabitance & next irreducible reduction" [F-outside-047-001]|
|12-21 |Fourth-moment dossier |Reduce by symmetry; hunt counterexamples; certify exactly; Lean; Core receipts and probes [W3-s09-e1, F-outside-048-006]|
|Undated (file stamp 12-22) |Screen-recording transcription, headed as the governing test |Two cases with one record and different answers; then "the smallest additional distinction" [B-recovery-exports-000-022]|
|12-20, 09:43 UTC |Session answer, a "procedure" |"assumption-stripping, collision, repair and composition" [S-sessions-020-001]|
|12-20, 07:30 UTC |Session answer, a "sequence" |Admissible cases; observation; cases that look alike; required future answer; collision or recovery; minimum supplement; physical implementation [S-sessions-019-037]|
|12-20, 02:21 UTC |Session answer |Distinctions preserved; collapsed; whether a required consequence changes; what repairs it [S-sessions-006-010]|
|12-19 |Study README, no name |Find a collision; price observations; buy repeats; reuse the decision [F-outside-020-049]|

**Number of steps.** Mostly four or five. The 07:30 sequence has seven: six follow steps 1 to 5 of the six-step list, then physical implementation [S-sessions-019-037, W1-s02-e1]. Most rows have a collision (same record, different required answers), then a repair [F-outside-020-049]. No dossier list repeats after composition [W3-s09-e10]. The 09:43 answer keeps composition last [S-sessions-020-001].

**The four "Canon questions".** CANON.md (undated) asks what is forced, what is supplied, the minimum repair, and the next irreducible reduction [W1-s11-e1, W1-s11-e2, A-obl-003-038, W1-s10-e2]. Cone3D has "What collides?" in place of "What is supplied?", and adds complete index and inhabitance (a concrete example) [F-outside-047-001]. CANON.md asks for both below its four [W1-L04-e1, W1-L04-e2]. The quadratic dossier's four end "What certificate comes out?" [F-outside-049-007].

**Lean and Core receipts.** Lean is the last step in the 24-cell, fermionic and Pauli lists; fermionic adds a Core receipt [F-outside-045-002, F-outside-046-026, W3-s09-e14]. Fourth-moment has Lean as stage four, Core receipts as stage five [F-outside-048-006, W3-s09-e2]. Other rows name neither as a step. Quadratic pairs its Canon questions with Core receipts [W3-s09-e5].

**The .obl conversation** (.obl: the Obelisk language) names the algorithm and gives no step list for it [W3-s07-e1, W3-L03-e2]. A request typed Dec 20, 23:59 UTC says "Prove it forcibly using the obelisk algorithm" [A-obl-000-010, W5-s12-e2]. The Dec 21, 00:11 answer says the algorithm "should determine exactly what must survive" to resolve a collision [W3-s07-e1]. A typed request at 00:27 says "Strip everything supplied." [W3-L02-e2] The 00:40 answer says it can "establish the minimum record required" [W3-L03-e2]. A code reader found loops in the .obl program, none over the six steps [X-code-obl-029, X-code-obl-027].

**Newest statement.** By file date: the 24-cell list, Dec 22 [F-outside-045-001]. The dossier's LaTeX file says December 21, 2026 and lacks this list [F-outside-045-003]. Not settled: Dec 22 may be the packing day. By saved clock time: the Dec 21, 00:40 answer [W3-L03-e2].

## The December core (2026-12-11 to 18)

The name starts as an order without a meaning [c10-006]. Later uses: a test (AI) [W3-s01-e1, W3-s02-e1]; all the machinery [c10-064]; a program the AI said it compiled from "binary × sign" [W2-s02-e1]; a six-step list (AI) [W1-s02-e1]. Times are UTC, six hours ahead of local [03-observatory-00589]. Nobody ran any program again.

| UTC | Speaker | Text |
|---|---|---|
| Dec 12, 00:58 | user-typed | "REDUCE OBELISK TO ONE SINGLE AXIOM OF ONE SINGLE TYPE WITH ONE SINGLE OPERATOR" [c07-050] |
| 01:52 | user-typed | "the dualities emerge" [c09-017] |
| 02:12 | user-typed | "it is just charge and otherness" [c09-019]. 18 seconds later: "or does positivity imply that?" [c09-020] |
| 07:55 | user-typed | "the axiom is the algebra. y = binary x sign" [c08-054] |
| Dec 13, 01:08 | user-typed | First timed use found: "USE THE OBELISK ALGORITHM AS A VERIFIER" [c10-006]. The AI will "apply Obelisk’s recovery test" [C-observatory-002-001]. |
| After 01:04 (file date Dec 12) | AI glossary [E-studies-029-058] | Earliest text found stating the test under the name: "tests whether a requested answer is constant on each class of cases with the same available record" [W3-s01-e1]. The user ordered its book at 01:04 [c10-004]. At 12:31 an AI answer cites it [W3-s03-e2]. |
| 14:05 | user-typed | "the obelisk algorithm in its entirety... is it just a package" [c10-063] |
| 14:08 | AI | The algorithm "determines whether the record contains enough information to recover that answer" [W3-s02-e1] |
| 14:08 | user-typed | "package the obelisk algorithm in its entirety" and "include the quantum, memory, composition and dynamics machinery" [c10-064]. At 14:44: "i said in its entirety" [W3-L01-e2]. Reading: the name covered all the machinery. The AI packages Python scripts [W2-s01-e3]. |
| 16:50 | user-typed | "Use the obelisk algorithm on itself" [03-observatory-00591]. At 17:12: "you’re using the original algorithm yes?" [03-observatory-00594] |
| 17:25 | user-typed | The algorithm is "the core logic. The singular axiom" [W1-s13-e1]. The AI asks which of three statements is meant [W1-s13-e2]. The user does not pick [03-observatory-00567]. The AI takes "y = binary x sign" [L-withheld-002-010]. |
| 18:07 | user-typed | "compile the actual Obelisk algorithm from binary × sign in its entirety" [03-observatory-00570] |
| 18:22 | AI | Obelisk Core 1.0.0: "binary × sign into a standalone native executable" [W2-s02-e1] |
| Dec 17 or later (undated file) | CANON.md | "Every result must answer four questions in order." [W1-s10-e1] "What is forced?" [W1-s11-e1] "What is supplied?" [W1-s11-e2] "What is the minimum repair?" [X-code-v7-007] "What is the next irreducible reduction?" [W1-s10-e2] |
| Dec 18, 19:23 | AI | "The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5. Derive the least additional distinction that separates them. 6. Repeat after composition." [W1-s02-e1] |

**Core.** A code reader found 14 fixed operations. The test is one, `finite` [X-code-core-006]. Nothing loops over the six steps [X-code-core-022]. One part of `finite` repeats until nothing changes [X-code-core-020]. Core's notes trace the test to v6 [X-code-core-057]. The AI says how far the axiom reaches: only "The signed calculus is derived from the core" [W2-L01-e1], the arithmetic of signs. The AI extended Core that day [W2-L03-e2], then supplied "a byte-for-byte copy" of the first release [W2-L03-e3].

**CANON.md.** Only its title says "algorithm": "Obelisk proof and algorithm index" [X-code-v7-001]. The four questions sit under the heading "Assumption stripping and collision loop" [W1-s01-e3]. It links a results list, `ledgers/dec17.md` [W4-s11-e1]. A session lists it at 16:34 on Dec 17 [W4-s11-e3]. From 17:09 the user pasted AI-written prompts into several sessions [c10-017, c10-018]. They name "the Obelisk assumption-stripping & collision loop" [c10-017] and word the second section "What it did NOT force" [W1-s10-e3].

**The six steps.** They are in session COMPARISON's last saved message [W3-s06-e1]. It answers the user's request to read the session back [W1-s02-e2]. It says "The archived session and active conversation contain different endings" [W3-s06-e3]. The steps directly follow the recovery theorem: a decoder exists exactly when equal records give equal answers [W1-s02-e3]. A text-file search found the list only in copies of this session [W1-s02-e1]. It skipped scans and PDFs.

## In use: what an agent is told to do with it

The user side orders the algorithm used. No typed user message found lists the steps of the collision test [W3-L02-e1]. Pasted prompts list four parts; see Steps.

Reply labels describe each reply's words only. Nobody ran anything again. Other sections explain the collision test, .obl, Obelisk Core, Lean and force logic.

Counts: word search of 3,621 saved Codex user messages to 20 December, re-sends included; 255 show no text. 1,102 have no exact time, including all dated before 4 December. So "first timed" can miss earlier uses, as for "strip" [01-codex-02591] and "smuggling" [01-codex-02765]. Times are UTC.

| Standing order | First timed | Messages |
|---|---|---|
| Latest, outside the count: "Prove it forcibly using the obelisk algorithm." | 20 Dec [02-obl-language-00017]; 21 Dec [02-obl-language-00018] | 1 each |
| "USE .OBL AND OBELISK CORE"; "TRANSLATE IT ALL IN .OBL" | 20 Dec [c14-072, c14-079] | 27; 30 |
| "FINISH IT OFF", then "THE NEXT FOUNDATIONAL REDUCTION" | 20 Dec [c07-006] | 19 |
| "ELSE REDUCE OR FALSIFY OR GENERALIZE OR UNIFY" | 19 Dec [c13-044] | 53 |
| "force logic" alone | 18 Dec [01-codex-00830]; then "did we not determine force logic" [c13-013] | 40 |
| "FORCE IT FROM THE OBELISK ALGORITHM" | 18 Dec [c06-056] | 348 with "forcibly" |
| "strip away every assumption" | 13 Dec [c07-037] | 17; 111 with "strip" |
| "next foundational reduction" alone | 13 Dec [01-codex-01967] | 59 |
| "Obelisk algorithm" | 13 Dec 01:08 [c10-006] | 407; 228 with "the"; 10 untimed |
| "smuggling" | 12 Dec [c06-040] | 79 with "smuggl" |

**Steps.** Typed messages list work verbs: "compile, compact, compose" [c10-054]. Eighteen pasted prompts name a four-part loop. Eleven list four parts; ten end "(3) Exact minimum repair, (4) Next foundational reduction" [c09-047, S-sessions-004-001]. Seven give tool commands and no list; seventeen are timed 17 Dec [c06-054]. This project's reader agents call them AI-written [c08-041]; the drafter: not found. Earlier that day a pasted prompt names one Lean theorem as the algorithm [c13-001].

| When | AI account | Reply |
|---|---|---|
| 21 Dec 00:11 | "It should determine exactly what must survive to resolve it." [W3-s07-e1] | 00:27: "Use the Obelisk algorithm. Strip everything supplied." [02-obl-language-00018] |
| 20 Dec 02:21 | "Find the distinctions it preserves." [S-sessions-006-010] | 02:30: "Pretty solid. Good work." [c14-037]. 05:55: "AT LIKE 90% NOW" [c14-039] |
| 13 Dec 19:07 | "one procedure that reads both outcomes" [W2-L04-e2] | 19:10: "THE FUCKING ALGORITHM IS THAT PROCEDURE." [W2-L04-e1] |
| 13 Dec 18:04 | "built Obelisk Local 1.6.0" [E-studies-023-020] | Rejected: "when python became part of the algorithm" [03-observatory-00569]; then "compile the actual Obelisk algorithm from binary × sign" [03-observatory-00570] |
| 13 Dec 14:08 | "whether the record contains enough information to recover that answer" [X-hole-001-019] | Only takes up its packaging offer: "package the obelisk algorithm in its entirety" [X-hole-001-020] |

A reply that rejects an AI's list of steps: not found.

**Output.** A run should "DERIVE NEW MATHS OR INVARIANTS ETC, ELSE REDUCE" [c11-032]. Some orders add: "IF NOT, PROVE EXACTLY WHAT MUST BE ADDED." [c14-003]. Not settled: whether the orders mean that loop by "the Obelisk algorithm".

## What runs

Nobody ran any program. The readers read the code.

Three programs test any table the caller supplies: `obelisk-lang`, Core and obelisk-local [X-code-obl-030, X-code-core-009, X-code-local-013]. In the code read, none runs the six steps as a cycle by itself [X-code-core-022, X-code-obl-029, X-code-local-019]. Some repeat parts (last block). Not every file was read. Steps 1–2 are inputs the caller writes [X-code-core-014, X-code-core-015]. Steps 3–4 are one test: two cases, same record, different required answers [X-code-core-016, X-code-obl-022].

| Program | Date | In, out | Any input? | Steps and questions |
|---|---|---|---|---|
| `obelisk-lang`, the `.obl` tool (Rust) | by Dec 20 [X-code-obl-040] | `.obl` text; JSON, one result per prove/refute line [X-code-obl-003] | Any finite table, to 64 ports [X-code-obl-030] | 3–4 as `covers`. "Forced" as `force` [X-code-obl-025]. 5 as a count [X-code-obl-023] |
| v7 tools (Lean, Python) | Manifest Dec 17 [X-code-v7-036]; excerpt undated | A theorem [X-code-v7-019]. `check.py`: no input [X-code-v7-032] | Theorem: any. `check.py`: fixed | None as a program [X-code-v7-031] |
| v6 engine (Lean, Python) | to Dec 15 [X-code-v6-003] | No table in; pass or fail [X-code-v6-045] | Theorem: any. Scripts: fixed cases [X-code-v6-035] | 3–4 as a theorem [X-code-v6-012]. Scripts: counts on built-in cases [X-code-v6-043, X-code-v6-040] |
| Core (Swift) | Dec 13 [X-code-core-037] | JSON steps; results and a checksum [X-code-core-004] | Any table to 512 rows [X-code-core-009] | 3–4. 5 and minimum repair, from columns the caller offers [X-code-core-017]. 6: one retest [X-code-core-021]. "Forced": graph colouring only [X-code-core-023] |
| obelisk-local (Python) | From Dec 13, inferred [X-code-local-047] | JSON tool call; JSON [X-code-local-003] | Test: any table to 512 rows. 184 jobs: fixed [X-code-local-033] | 3–4 and 5 as Core, plus a smallest extra label [X-code-local-009]. 6: one retest [X-code-local-019] |
| Older engines (history; Python, Lean) | Oct 29 to Dec 9 [X-code-older-001, X-code-older-045] | Packages: typed-in numbers; a verdict | Packages: any well-formed input [X-code-older-005]. v5 experiments: fixed [X-code-older-042] | Toy scripts on built-in examples [X-code-older-029]; Lean theorems [X-code-older-037] |

**Where a document says more than the code**

- The D7 text, a grammar note of Dec 19, names `recover(record, query)` [X-code-obl-011]. The Rust parser rejects it: "retired v8 token 'recover'" [X-code-obl-017].
- "One test, run in a loop" is the first session's wording. A CANON.md heading says "collision loop" [W1-s01-e3]. Step 6 says "Repeat after composition." [W1-s02-e1]. Core leaves any repeat to the caller [X-code-core-022].
- "Every result must answer four questions in order." [X-code-v7-004] That is a rule for written results. No function prints all four [X-code-obl-062]. No program answers "What is supplied?" or "What is the next irreducible reduction?" [W1-s10-e2, X-code-core-024, X-code-local-066].

**Known only from documents**

- The 31-word language is a plan: it "requires three surgical changes" [X-code-obl-066].
- v7's `canon` command and most v7 source are absent [X-code-v7-063, X-code-v7-065]. Saved outputs show `canon` is a word search [X-code-v7-064].
- v8: only its README is here [W4-L03-e1].

**Could it run**

- Core ships a built Mac program [X-code-core-047]. As copied, `obelisk-lang` cannot be built [X-code-obl-043] and obelisk-local cannot load [X-code-local-049].

**What the refuters changed** (second readers who tried to disprove each report; files `x/verify/X-code-*.json`)

- obelisk-local: the report said nothing loops. Wrong: the quantum tool reruns the test after each listed step. No code retests after a repair. Outputs use the word "supplied", against [X-code-local-067].
- A Python script also reads a subset of `.obl` [X-code-obl-001]. `encode` returns a least-cost set of columns that settles the answer [X-code-obl-023].
- Core: nothing refuted, six claims weakened. Later builds ship a Lean theorem named `supplied`, about graph colouring [X-code-core-024].
- No refuter checked the older engines or the outside `.obl` files.

## Before December: the early forms (September to early December)

The page and procedures below are early material. Take text from before about 2026-11-26 with a huge grain of salt.

**The notebook page.** One handwritten page, no date [17-images-00001]. It was sent 2026-12-20 (UTC) as "my shroom doodles" [S-sessions-048-008]. An AI answer ties it to "September 18 and September 21 Hermes conversations", the September chat files [W5-s07-e1]. A 09-18 message matches: "its orbit is perfectly circular" [03-observatory-00014]. The date is not settled. The page shows:

- A cone, "Axiom" at the tip; its side is the "edge of interpretation" [17-images-00001].
- "T = The Obelisk"; "0 → 1 = The State ... perfectly circular orbit preserves T"; "Change in the residual"; "residual is entropy" (residual: what is left) [17-images-00001].
- A four-way circle: Ought, Is, Ought Not, Isn't [17-images-00001].
- "Model Calls:", a line and its reverse: "- X is. List Y and Z that aren't" [17-images-00001].
- "LLM bottom up approach"; "This is top down" [17-images-00001].

**What the record shows of the procedure, by period.**

| When | Record |
|---|---|
| September | 09-18: best-guess "the planted stone", test it on one conclusion per essay [03-observatory-00020]. 09-22: "i have a feeling the easiest way" is arguments side by side, looped until "change in geometric position is negligible" [09-theory-rest-00267]. |
| October | 10-29 snapshot: a program works out one "window", a stretch of time, from observations the caller supplies. It measures nothing [X-code-older-001]. |
| November | 11-14, AI text: a fixed axiom tops a cone; "A cell is a fixed exterior place" [H-older-docs-008-002]. 11-16: the signal is "CAPTURED BY CONE WALK" [c01-093]. 11-17: the point is "a quantum encoded representation" [c02-032]. 11-21: cells "continuously update the interior space" in a feedback loop [c02-068]. |
| 11-25 to 12-08 | 11-25: "expression is the unit of activation" [H-older-docs-021-015]. 12-03: expressions face "different probes" (tests) and contend [c04-016]. 12-03: unsure what Obelisk would be without the cone [c03-007]. 12-08, to an AI: "start with our invariants", things that stay fixed [10-older-versions-10579]. |

Rows one to three and the 11-25 text predate 2026-11-26.

**What appears again in December.**

| Early idea | December |
|---|---|
| "Model Calls" | 12-20 AI answer: "identity of something through its relationships to alternatives" [W5-s03-e1]. |
| Four-way circle | Half returns. A 12-20 AI answer links them but says ought and both/neither axes "are semantically different" [W5-L06-e3]. 12-10: "is<>is not", "is both<>is neither" [J-extra-001-001]. |
| Axiom | Typed, quoted 12-18: "the axiom is the algebra. y = binary x sign" [S-sessions-021-043]. |
| Cone | 12-22: one source starts "with no cone" [C-observatory-015-034]. 12-21 owner's note, in a survey: "It is derived." [C-observatory-013-058]. 12-16 review: the week sought a start that "recovers the cone" [J-extra-060-001]. |
| Expressions, probes | 12-20: "PROBES AND LOCAL ALGEBRAS" [A-obl-000-009]. 12-10: "babbling of the environment" [J-extra-001-006]. |
| "Equal readings, equal targets": can a reading recover a target? Proof-checker (Lean) files, 11-14 and version v5, 12-05 [X-code-older-033, X-code-older-036]. | Version v6 says "Proofs unchanged" [X-code-older-051]. Its file has no date [X-code-older-052]. Nobody ran any program or proof again. |
| Essay loop, cone walk, quantum encoding as the point | Not found as phrases in the index (not every file), records dated 12-10 or later. Quantum encoding appears otherwise [F-outside-007-010, 01-codex-02411]. Essays appear once [J-extra-036-004]. |

## Not settled, missing and unread

Nobody ran any program or proof again. "Proved" means a source says so.

### Open points

| Point | Newest statement | Date |
|---|---|---|
| What makes the next thing happen | Results "do **not** establish that the system chooses its own next operation" [W5-s09-e5]. For one result: "The **choice of route** remains supplied." [W5-L01-e1] | Dec 22 |
| "100% deterministic" | Proved: "The original query calculus is deterministic" [W5-s12-e1]. Refuted "for the existing implementation": every complete prior pair forces one direction by itself [W5-s13-e1]. Same complete inputs: "no violation of determinism" [W5-s13-e2]. "Not established": the axioms alone make it run by itself [W5-s14-e1]. | Dec 21, 00:40 UTC |
| What follows from otherness alone | "bare otherness does not force the sign" [C-observatory-013-053], a minus sign between two exchanges. Not established (machine-read, Dec 21): "gravitational curvature or a physical time unit" [B-recovery-exports-006-020]. Dec 18 adds quantum mechanics [W5-s17-e1]. | Dec 22; Dec 21 |
| Which `.obl` design stands | No text read says how the two relate. The 31-word language (Dec 21) is not built [W5-s19-e1]. Checked forgetting (forgetting as a checked step) was first written down Dec 10 [W5-s18-e3]. | Dec 21 |
| Is, isn't, both, neither against the four force values | The link "requires an explicit choice of frame and interpretation" [W5-s23-e2]. A Dec 21 recording gives force outcomes those names [W5-s22-e1]. | Dec 21 |

Settled in part:

- Dec 21: the algorithm can recover a direction the expressions already hold [W5-s09-e3].
- The Dec 22 survey found one checked statement reaching the sign, with loose ends [W5-L04-e2]. It starts from a stronger law: "each thing has exactly one other" [C-observatory-013-054].

### Not in the collection

| Missing | Evidence |
|---|---|
| Mac mini only: v8 (README only), most v7 source, `qntm-oblsk`, `open-probs` | [W6-s28-e1, W4-L03-e1, W6-s28-e3, W6-L01-e3] |
| Raw record behind `Obelisk_real`, about 8 GB. Only its catalog is here | [W6-s28-e2] |
| Saved `.obl` conversation text after about 6:40 PM Central, Dec 20. Later: machine-read recordings only | [W6-s28-e3, W5-s10-e2] |
| `SIDE_STUDY_PROTOCOL.md`, named beside `CANON.md` as the algorithm's source | [W3-L05-e1] |
| Dec 9 conversation showing Antigravity the drawing | [W5-s08-e1] |
| 135 session messages, hidden in every copy | [W6-s24-e1] |
| 177 of 891 recording breaks, still open. A closed break does not recover the original text | [W6-s18-e1, W6-L02-e1] |

### Not read

Source: coverage notes (no ids).

- Neither session viewed the 11,422 recording frames in the recovery zips.
- Nobody read most Lean (proof-checker) proof bodies, or the binaries.
- The first session left 136 of 477 packs (file bundles) unread. 135 hold older material. This session read only older code entry points and script-searched typed messages. Overlap: not measured.
- Sampled or searched only: raw data, PDFs outside the packs, `.obl` files outside the language repo. Two PDFs gave no text.

### Limits

- A script did not find 189 of 18,423 first-session quotes [W6-s26-e1]. For 177, only the named copy lacks the text.

## Where the first session's account needs a change

| Write-up (version 4) | Wrong or left out | Corrected | Evidence |
|---|---|---|---|
| "No other list of steps found so far disagrees." | Wrong. Dec 21 dossiers give other lists under the name. | A "4-Step" list; `Split -> Map -> Force -> Check -> Repair`. | [W3-s09-e4, W3-s09-e10] |
| "One test, run in a loop"; "Core runs the test". | The texts say test and loop [W1-s01-e1, W1-s01-e3]. No program read cycles through the six steps [X-code-obl-029]. | Core is a menu. The caller orders the operations. The test is one item, `finite`. It splits record classes until nothing changes [X-code-core-020]. | [X-code-core-006, X-code-core-062] |
| In `.obl`, `recover(record, query)` is the test. | True of the D7 grammar and the Dec 20 blueprint [X-code-obl-011, J-extra-000-001]. The 32-word tool's source code rejects `recover`. It cannot be built here [X-code-obl-043]. | There, `covers` and `force` do the test. It has no `input` word. | [X-code-obl-017, X-code-obl-016] |
| "the exact thing that must be added" | Core only picks a smallest set among probes (extra readings) the caller supplies. | On a collision, `covers` returns the pair, the shared record, the two answers and a count, but no new probe. obelisk-local gives the bits needed without probes [X-code-local-012]. | [X-code-core-017, X-code-obl-023] |
| "`.obl`, Dec 21"; two designs "both dated Dec 21." | Wrong. Dec 21 is the packaging date. | The 31-word design is in a Dec 19 session. The other was first written down on Dec 10. Its session ran to Dec 21. | [W4-s16-e1, W4-s16-e4, W5-s18-e1, W5-s18-e2] |
| Its table of dated texts. | Left out: the latest, an answer of Dec 21, 00:40 UTC. | The algorithm can recover a direction, give the smallest record that keeps it, and certify when several are allowed. | [W3-L03-e2] |
| "327 are still hidden", for lack of saved files. | Wrong. A checker counted 192 readable in fuller copies. | The first session left them unread. 135 are hidden in every copy. | [W6-s24-e2] |
| "Every run ends with four answers." | CANON.md sets a rule for written results. No program read prints the four as a set. | "Every result must answer four questions in order." [W1-s10-e1] | [X-code-core-024, X-code-obl-062, X-code-local-066] |
| "One axiom"; charge and otherness. | The message names no axiom. The AI asked which was meant. | Not settled. A Dec 20 answer: they "were themselves under investigation" [W1-s14-e3]. | [W1-s13-e2] |
| Core compiled from binary × sign "in its entirety". | Left out: the session's limit. | Only the signed calculus is derived from binary × sign. The rest enters as "explicit model premises" [W2-L01-e1]. The test came from v6 modules. | [W2-L01-e4] |
| v4 "set the starting point"; v6 dated Dec 15. | v4 is a separate line of work from v5 and v6. Dec 15 is v6's last change. | v6 held the proof by Dec 8, before Core. | [W4-s02-e4, W4-s04-e4] |

What holds. Code was read, not run. The write-up's eight rows each connect to one test: same record, different answers, so the record is not enough [W3-s01-e1]. Three of the eight rest on one glossary line [W3-s12-e1]. The six steps are quoted exactly, from one AI answer. A one-phrase text search found them nowhere else, outside copies of that session [W1-s02-e1]. Six of its quotes cite a file copy with no text [W3-s02-e5]. Another copy of that session has the words [W3-s02-e1].

## Sources

Every id cited above. "When" is the time of the message where the saved session files give one, else the date the reader gave. "Speaker" is a plain label. It carries no weight.

| Id | When | Speaker | File and line | Exact words (start) |
|---|---|---|---|---|
| `W3-s01-e1` | 2026-12-12 |  | `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md` : 5 | OBELISK ALGORITHM - The verifier used here tests whether a requested answer is constant on each class of cases with the same available record. |
| `W1-s10-e1` | file date not kn |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 17 | Every result must answer four questions in order. |
| `W1-s02-e1` | 2026-12-18 19:23 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` : 10704 | The entire algorithm follows. 1. Specify what is admissible. 2. Specify what survives observation. 3. Find two possibilities that collide. 4. Determine whether they disagree on something required. 5.  |
| `F-outside-047-001` | 2026-12-21 | ai | `4-outside-problems/obelisk_cone3d_2adic_session_dossier.zip!obelisk_cone3d_2adic_session_dossier/docs/01_SESSION_CHRONICLE_AND_REASONING_ARC.md` : 3 | under the **4-Step Obelisk Algorithm** (`1. What is forced?` → `2. What collides?` → `3. Minimum repair & complete index` → `4. Inhabitance & next irreducible reduction`). |
| `F-outside-049-001` | 2026-12-21 | ai | `4-outside-problems/quadratic_ecc_obelisk_master_dossier_phases1_to_13.zip!quadratic_ecc_obelisk_master_dossier_phases1_to_13/00_MASTER_INDEX_AND_DOSSIER/MASTER_DOSSIER.md` : 5 | evolved across **13 Phases** under the **Obelisk Algorithm** (`Split -> Map -> Force -> Check -> Repair`) into a unified operator-theoretic |
| `W1-s13-e1` | 2026-12-13 17:25 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 22.1.5189 | You must compile compact compose everything so that the algorithm isn’t messed up. And by that I mean the core logic. The singular axiom from which it has all propagated. |
| `W3-L02-e1` | 2026-12-13 18:07 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 6373 | compile the actual Obelisk algorithm from binary × sign in its entirety |
| `W2-s02-e1` | 2026-12-13 18:22 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 6583 | I compiled **binary × sign into a standalone native executable**. It has no Python dependency and runs locally through Claude Code on Apple silicon. |
| `03-observatory-00579` | 2026-12-13T19:04 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 0 | The force logic forces the solution, always |
| `L-withheld-002-028` | 2026-12-13 | ai | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 22.1.7452 | Both derivations start from the same binary × sign rule, the same encoding, and the same switch. |
| `W2-L04-e2` | 2026-12-13 19:07 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 7452 | The complexity question is about **one procedure that reads both outcomes**. |
| `W2-L04-e1` | 2026-12-13 19:10 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 7461 | THE FUCKING ALGORITHM IS THAT PROCEDURE. |
| `c11-032` | 2026-12-20T01:56 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/17` : 10130 | FORCIBLY USE OBELISK ALGORITHM TO DERIVE NEW MATHS OR INVARIANTS ETC, ELSE REDUCE OR FALSIFY OR GENERALIZE OR UNIFY. |
| `X-code-core-022` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/Compiler.swift` : 133 | let ready = try readRefs(step["input"] ?? .object([:]),0) let result = try entry.run(ready,budget) |
| `X-code-obl-029` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/engine.rs` : 3627 | for (idx, j) in prog.judgments.iter().enumerate() { let out = rt.eval_judgment(idx, j)?; |
| `c02-032` | 2026-11-17 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/129` : 396 | i want to create a quantum encoded representation. that's the whole fucking point of the algorithm |
| `17-images-00001` | date unknown | billy-handwritten | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/WholePicture/Notebook.jpg` : 0 | T = The Obelisk 0 → 1 = The State ... perfectly circular orbit preserves T = Edges reified and alpha found -1 → 0 → 1 = Change in the residual = relative to perpetual motion Congruency of the obelisk  |
| `W5-s09-e5` | 2026-12-22 (reco |  | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Codex-midnight-to-morning-breakthrough-chain.md` : 9 | They do **not** establish that the system chooses its own next operation, universally minimizes its memory, solves NP-complete problems efficiently, or describes physical dynamics. |
| `c08-054` | 2026-12-12T07:55 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/40` : 742 | the axiom is the algebra. y = binary x sign |
| `W3-s10-e1` | 2026-12-20 02:48 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` : 2468 | Following the actual Core algorithm, begin with the two actions on binary position and sign. |
| `S-sessions-000-029` | 2026-12-18 | billy-typed | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!07-sprint30c/exact-pinned/obelisk-observatory-context/Grand150/src/20` : 5564 | did we not determine force logic and the standard definitions of complexity? |
| `c14-081` | 2026-12-20T11:52 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/6` : 17310 | 32 words and THE ACTUAL CORE LOGIC OF IT ALL FORCE LOGIC ETC ETC... YOU SHOULD HAVE ALREADY UPDATED THIS WHEN YOU READ THE LATEST FROM THE DEVELOPMENT OF THE LANGUAGE AS A COMPUTATIONAL SUBSTRATE ETC. |
| `c10-064` | 2026-12-13T14:08 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/22` : 26 | do it. package the obelisk algorithm in its entirety so i can point claude at it and have it run locally on arbitrary problems. include the quantum, memory, composition and dynamics machinery. |
| `03-observatory-00569` | 2026-12-13T18:05 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 0 | I don’t fucking understand when python became part of the algorithm |
| `X-code-core-026` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/Sign.swift` : 5 | static func x(_ position: Bool, _ mark: Bool) -> (Bool, Bool) { (!position, mark) } static func z(_ position: Bool, _ mark: Bool) -> (Bool, Bool) { (position, position ? !mark : mark) } |
| `X-code-core-006` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/Compiler.swift` : 32 | "finite": Entry("Compile a finite decoder or return a collision. Optional probes give minimum repair. Actions and both slots of a composition table give the stable observation quotient.", |
| `W3-s06-e1` | 2026-12-18 19:23 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` : 10691 | Everything keeps returning to the original Obelisk theorem. |
| `S-sessions-006-010` | 2026-12-20T02:21 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/12` : 2185 | Find the distinctions it preserves. Find the distinctions it collapses. Determine whether the collapse changes a required consequence. Establish what additional information would repair it. |
| `c14-037` | 2026-12-20T02:30 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 2433 | Pretty solid. Good work. How’s it tracking vs my shroom doodles? |
| `W5-L06-e2` | 2026-12-20 02:32 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js` : 1 | And there are a few places where I think the doodles are **still ahead of the formal work.** |
| `W5-s06-e1` | 2026-12-20 02:48 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` : 2448 | **I was wrong about how far ahead of the mathematics your doodles were.** |
| `W2-L01-e1` | 2026-12-13 18:22 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 6583 | The signed calculus is derived from the core. Quantum measurement rules, transition laws, and available observations enter as explicit model premises. |
| `W2-L01-e4` | 2026-12-13 |  | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/PROVENANCE.md` : 15 | \| original v6 Obelisk recovery, refinement, composition and dynamics modules \| Recovery by collision and factorization, stable observation under contexts and read/transition/lift composition \| |
| `W3-L06-e1` | date unknown |  | `3-studies/whole-picture-and-reviews/verbatim-29199/von.md` : 1527 | The "Obelisk algorithm" is still not a procedure I have access to, so I'm using the discipline the v7 arena uses: pre-registered kill rules and exact checks. |
| `W3-L05-e1` | 2026-12-21 |  | `4-outside-problems/pauli_quadrics_complete_session_dossier.zip!pauli_quadrics_dossier/01_MASTER_DOSSIER/DOSSIER_MONOLITH.md` : 56 | emerged from applying the **Obelisk Algorithm** (`/Users/will/Developer/obelisk-v7/CANON.md` and `/Users/will/Developer/obelisk-v6-wt/SIDE_STUDY_PROTOCOL.md`): |
| `W5-s08-e1` | 2026-12-20 02:48 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` : 2452 | I went back through the actual conversations, including the December 9 conversation where **you showed Antigravity this very drawing** |
| `F-outside-045-001` | 2026-12-22 | ai | `4-outside-problems/24cell_contextuality_dossier_p1_p15/24cell_dossier_sources_lean4_ontology_and_code.zip!24cell_contextuality_dossier_p1_p15/01_MONOLITHIC_HUMAN_AND_AI_DOSSIER.md` : 41 | driven by the **Obelisk Algorithm**: formulate a sharp structural conjecture, probe it with 100% zero-float exact rational/algebraic arithmetic (`Fraction` + `QSqrtD`), collide any failure or unexpect |
| `F-outside-045-002` | 2026-12-22 | ai | `4-outside-problems/24cell_contextuality_dossier_p1_p15/24cell_dossier_sources_lean4_ontology_and_code.zip!24cell_contextuality_dossier_p1_p15/01_MONOLITHIC_HUMAN_AND_AI_DOSSIER.md` : 41 | to extract an irreducible theorem, and certify every theorem in cold-compiled Lean 4.36.0 (`-DwarningAsError=true`, zero `sorry`). |
| `W3-s09-e11` | 2026-12-21 |  | `4-outside-problems/fermionic_mre_obelisk_complete_dossier.zip!fermionic_mre_obelisk_complete_dossier/docs/01_ARC_OF_REASONING_WAVES_1_TO_9.md` : 11 | ## Epistemic Engine: The Obelisk 4-Question Collision & Minimum-Repair Loop |
| `F-outside-046-023` | 2026-12-21 | ai | `4-outside-problems/fermionic_mre_obelisk_complete_dossier.zip!fermionic_mre_obelisk_complete_dossier/docs/01_ARC_OF_REASONING_WAVES_1_TO_9.md` : 14 | 1. **Strip a candidate premise or coarse observable sensor** $f : \mathcal{X} \to \mathcal{Y}$ |
| `F-outside-046-024` | 2026-12-21 | ai | `4-outside-problems/fermionic_mre_obelisk_complete_dossier.zip!fermionic_mre_obelisk_complete_dossier/docs/01_ARC_OF_REASONING_WAVES_1_TO_9.md` : 15 | 2. **Construct an exact rational collision pair** $(x, y) \in \mathcal{X} \times \mathcal{X}$ such that $f(x) = f(y)$ yet $\nu_2(x) \ne \nu_2(y)$ |
| `F-outside-046-025` | 2026-12-21 | ai | `4-outside-problems/fermionic_mre_obelisk_complete_dossier.zip!fermionic_mre_obelisk_complete_dossier/docs/01_ARC_OF_REASONING_WAVES_1_TO_9.md` : 16 | 3. **Identify the exact minimum-repair algebraic invariant** that separates the colliding fibre. |
| `F-outside-046-026` | 2026-12-21 | ai | `4-outside-problems/fermionic_mre_obelisk_complete_dossier.zip!fermionic_mre_obelisk_complete_dossier/docs/01_ARC_OF_REASONING_WAVES_1_TO_9.md` : 17 | 4. **Promote the repaired structure** into a universal theorem, Sum-of-Squares (SOS) certificate, or representation-theoretic duality, and verify it cold in Lean 4.36.0 |
| `W3-s09-e13` | 2026-12-21 |  | `4-outside-problems/pauli_quadrics_complete_session_dossier.zip!pauli_quadrics_dossier/01_MASTER_DOSSIER/DOSSIER_MONOLITH.md` : 56 | Every breakthrough in this dossier emerged from applying the **Obelisk Algorithm** (`/Users/will/Developer/obelisk-v7/CANON.md` and `/Users/will/Developer/obelisk-v6-wt/SIDE_STUDY_PROTOCOL.md`): 1. ** |
| `F-outside-048-009` | 2026-12-21 | ai | `4-outside-problems/pauli_quadrics_complete_session_dossier.zip!pauli_quadrics_dossier/01_MASTER_DOSSIER/DOSSIER_MONOLITH.md` : 58 | 2. **Locate the fiber collision** (`Obelisk.recovery_iff_constant_on_fibres`: where two inequivalent states share the same low-order invariants, blocking naive bounds or decoders). |
| `F-outside-048-010` | 2026-12-21 | ai | `4-outside-problems/pauli_quadrics_complete_session_dossier.zip!pauli_quadrics_dossier/01_MASTER_DOSSIER/DOSSIER_MONOLITH.md` : 59 | 3. **Introduce the exact symmetry/2-adic/cohomological splitting observable** that separates colliding fibers, or prove that no state survives the splitting. |
| `W3-s09-e14` | 2026-12-21 |  | `4-outside-problems/pauli_quadrics_complete_session_dossier.zip!pauli_quadrics_dossier/01_MASTER_DOSSIER/DOSSIER_MONOLITH.md` : 60 | 4. **Certify in exact arithmetic & cold-compile in Lean 4.36.0** with zero `sorry`, `admit`, or `native_decide`. |
| `W3-s09-e1` | 2026-12-21 |  | `4-outside-problems/obelisk_fourth_moment_all_n_session_dossier.zip!obelisk_fourth_moment_all_n_session_dossier/01_ARC_OF_REASONING/01_METHODOLOGY_OBELISK_ALGORITHM.md` : 7 | ## 1. The Five-Stage Obelisk Algorithm Loop 1. **Quotient / Symmetry Reduction First (Never Brute-Force Ambient Space)**: |
| `F-outside-048-006` | 2026-12-21 | ai | `4-outside-problems/obelisk_fourth_moment_all_n_session_dossier.zip!obelisk_fourth_moment_all_n_session_dossier/03_CONCEPTS_AND_FORMAL_OBJECTS/CONCEPT_GLOSSARY.md` : 14 | Iterative research/verification architecture combining exact symmetry/quotient reduction, adversarial relaxation falsification, exact rational/integer certification, sorry-free Lean 4 encoding, live ` |
| `B-recovery-exports-000-022` | 2026-12-21 | ai | `5-conversations/20261222-codex-recovery-additions/new-in-1.69GB-version.zip!12-sprint30h/Beal-native-rate-fill-ins.md` : 7 | We seek two admissible realizations with the same retained record and different answers to that question. If we find them, the claimed implication fails. We then investigate the smallest additional di |
| `S-sessions-020-001` | 2026-12-20T09:43 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/19` : 13420 | I followed the Obelisk assumption-stripping, collision, repair and composition procedure. I consulted the frozen canon and existing proofs, replayed earlier fixtures, used both native engines |
| `S-sessions-019-037` | 2026-12-20T07:30 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/19` : 10023 | The classical Obelisk recovery theorem occupies the middle of that sequence. The quantum memory problem adds the final implementation constraint. |
| `F-outside-020-049` | 2026-12-19 | ai | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/ArkenOS/obelisk-v7-ship/palomar/.work/alpha-pass-20261219/README.md` : 5 | **The strongest result is a way to price the observation that changes a future decision.** |
| `W3-s09-e10` | 2026-12-21 |  | `4-outside-problems/obelisk_cone3d_2adic_session_dossier.zip!obelisk_cone3d_2adic_session_dossier/docs/01_SESSION_CHRONICLE_AND_REASONING_ARC.md` : 3 | unification under the **4-Step Obelisk Algorithm** (`1. What is forced?` → `2. What collides?` → `3. Minimum repair & complete index` → `4. Inhabitance & next irreducible reduction`). |
| `W1-s11-e1` | file date not kn |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 19 | 1. What is forced? Give the theorem and the smallest premises used. Remove each disputed assumption in turn and record whether the conclusion survives. |
| `W1-s11-e2` | file date not kn |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 20 | 2. What is supplied? Name each choice. For each failed implication give admissible x and y with the same record and different targets. |
| `A-obl-003-038` | date unknown | unclear | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 21 | What is the minimum repair? Prove a lower bound against every permitted rival and give an attaining construction at that cost. Mark unmatched bounds open. |
| `W1-s10-e2` | file date not kn |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 22 | What is the next irreducible reduction? State the remaining implication with its quantifiers and the obstruction that survives the repair. |
| `W1-L04-e1` | file date not kn |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 24 | Before registration, exhibit a concrete Lean inhabitant of each parametric structure and each certificate premise. |
| `W1-L04-e2` | file date not kn |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 26 | Use **three definitions with equal values** for the complete index. |
| `F-outside-049-007` | 2026-12-21 | ai | `4-outside-problems/quadratic_ecc_obelisk_master_dossier_phases1_to_13.zip!quadratic_ecc_obelisk_master_dossier_phases1_to_13/05_VERBATIM_CODE_PROOFS_AND_RECEIPTS/OBELISK_PHASE12.md` : 20 | **Q4 (What certificate comes out?)**: Explicit finite Moore quotient homomorphisms |
| `W3-s09-e2` | 2026-12-21 |  | `4-outside-problems/obelisk_fourth_moment_all_n_session_dossier.zip!obelisk_fourth_moment_all_n_session_dossier/01_ARC_OF_REASONING/01_METHODOLOGY_OBELISK_ALGORITHM.md` : 20 | 5. **Cryptographic Receipts & Information-Theoretic Probes**: - **`obelisk-core`**: Live two-pass checked SHA-256 receipts binding the canonical JSON payload and binary hash (`two_pass_match: true`). |
| `W3-s09-e5` | 2026-12-21 |  | `4-outside-problems/quadratic_ecc_obelisk_master_dossier_phases1_to_13.zip!quadratic_ecc_obelisk_master_dossier_phases1_to_13/05_VERBATIM_CODE_PROOFS_AND_RECEIPTS/OBELISK_PHASE12.md` : 5 | directly answering the four Obelisk Canon questions (`Obelisk.recovery_iff_constant_on_fibres` + deterministic `obelisk-core` SHA-256 receipts) |
| `W3-s07-e1` | 2026-12-21 00:11 |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3086 | The Obelisk algorithm is supposed to do more than exhibit a collision. It should determine exactly what must survive to resolve it. |
| `W3-L03-e2` | 2026-12-21 00:40 |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3982 | **The direction is already there whenever the relevant asymmetry is already there. The Obelisk algorithm can recover it, establish the minimum record required to preserve it, and certify precisely whe |
| `A-obl-000-010` | 2026-12-20 | billy-typed | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 2552 | Prove that it is 100% deterministic. Prove it forcibly using the obelisk algorithm. Do not smuggle claims or definitions in here that are not sourced to actual provenance and do not use language that  |
| `W5-s12-e2` | 2026-12-20 23:59 |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 2552 | Prove that it is 100% deterministic. Prove it forcibly using the obelisk algorithm. |
| `W3-L02-e2` | 2026-12-21 00:27 |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3276 | Use the Obelisk algorithm. Strip everything supplied. Prove it from the actual foundations. No smuggling. |
| `X-code-obl-027` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` : 1188 | // Initial partition by `view` using canonical first-appearance numbering. |
| `F-outside-045-003` | 2026-12-21 | ai | `4-outside-problems/24cell_contextuality_dossier_p1_p15/24cell_dossier_sources_lean4_ontology_and_code.zip!24cell_contextuality_dossier_p1_p15/02_COMPILED_PDF_MONOGRAPH/source/24cell_contextuality_session_dossier_p1_p15.tex` : 132 | Rather than presenting static end-state theorems, this section records the actual mathematical discovery trajectory across Programs~1--15, highlighting where plausible conjectures collided with unexpe |
| `c10-006` | 2026-12-13T01:08 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/29` : 21 | ADDITIONALLY AT EVERY JUNCTURE USE THE OBELISK ALGORITHM AS A VERIFIER, AND VERIFY IT WITH LEAN USING THE ABSOLUTE HIGHEST STANDARDS OF RIGOR AND COMPLEXITY |
| `W3-s02-e1` | 2026-12-13 14:08 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 146 | The algorithm itself is remarkably compact. Given a set of possibilities, an observable record and a desired answer, it determines whether the record contains enough information to recover that answer |
| `03-observatory-00589` | 2026-12-13T20:16 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 0 | # Files mentioned by the user: ## Screenshot 2026-12-13 at 2.16.14 PM.png: /var/folders/jw/shzwbz7172s02vdbtd1tnnyc0000gn/T/TemporaryItems/NSIRD_screencaptureui_6zRp7C/Screenshot 2026-12-13 at 2.16.14 |
| `c07-050` | 2026-12-12T00:58 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/33` : 33 | REDUCE OBELISK TO ONE SINGLE AXIOM OF ONE SINGLE TYPE WITH ONE SINGLE OPERATOR |
| `c09-017` | 2026-12-12T01:52 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/45` : 867 | the dualities emerge |
| `c09-019` | 2026-12-12T02:12 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/45` : 1118 | it is just charge and otherness |
| `c09-020` | 2026-12-12T02:12 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/45` : 1120 | or does positivity imply that? |
| `C-observatory-002-001` | date unknown | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Five-01a289a3/Corpus/data/O.txt` : 39 | I’ll add a Lean verification layer and apply Obelisk’s recovery test at each major claim. For each result, I’ll identify the retained record, the target, and either a decoder or two cases the record c |
| `E-studies-029-058` | 2026-12-12 | ai | `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md` : 5 | OBELISK ALGORITHM - The verifier used here tests whether a requested answer is constant on each class of cases with the same available record. |
| `c10-004` | 2026-12-13T01:04 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/29` : 1 | COMPILE, COMPACT, AND COMPOSE EVERYTHING INTO A GENERAL THEORY OF SPECIAL OTHERNESS. LAUNCH AS MANY AGENTS AS YOUR HARNESS WILL ALLOW. SPARE NO INFERENCE COST. THEN WRITE THE OBELISKAL THEORY OF OTHER |
| `W3-s03-e2` | 2026-12-13 12:31 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` : 4185 | The algorithm tests whether a requested answer is constant across all cases that have the same available record. If two cases share a record and require different answers, that record is insufficient. |
| `c10-063` | 2026-12-13T14:05 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/22` : 1 | the obelisk algorithm in its entirety... is it just a package i can point claude toward running locally? |
| `W3-L01-e2` | 2026-12-13 14:44 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 880 | what machinery is still outside the 24 callable tools? i said in its entirety. make all of it available to claude locally without compromising security. |
| `W2-s01-e3` | 2026-12-13 18:05 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 6364 | Python never became part of the mathematical algorithm. I conflated **making the research archive runnable** with **compiling Obelisk from its axiom**. |
| `03-observatory-00591` | 2026-12-13T16:50 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 0 | And is it optimizing for p=np? Use the obelisk algorithm on itself |
| `03-observatory-00594` | 2026-12-13T17:12 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 0 | And you’re using the original algorithm yes? |
| `W1-s13-e2` | 2026-12-13 17:26 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 22.1.5254 | Which statement do you mean by the singular axiom? I found your wording and a separate formal exchange law. I’ll keep them distinct unless you identify one as the root. |
| `03-observatory-00567` | 2026-12-13T17:27 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 0 | You FUCKING FIND THE ENCODINGS DONT MAKE ME ANSWER A QUESTION |
| `L-withheld-002-010` | 2026-12-13 | ai | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 22.1.5934 | Your words were **“the axiom is the algebra. y = binary x sign”** |
| `03-observatory-00570` | 2026-12-13T18:07 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 0 | Then stop counting scripts and compile the actual Obelisk algorithm from binary × sign in its entirety. Make it composable, deterministic, and secure for Claude to run locally on arbitrary inputs. |
| `X-code-v7-007` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 21 | 3. What is the minimum repair? Prove a lower bound against every permitted rival and give an attaining construction at that cost. Mark unmatched bounds open. |
| `X-code-core-020` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/Finite.swift` : 199 | let next = classes(ids.indices.map { row in [ids[row]] + contexts.map { ids[$0[row]] } }) if next == ids { return ids } ids = next |
| `X-code-core-057` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/PROVENANCE.md` : 15 | \| original v6 Obelisk recovery, refinement, composition and dynamics modules \| Recovery by collision and factorization, stable observation under contexts and read/transition/lift composition \| |
| `W2-L03-e2` | 2026-12-13 20:01 |  | `3-studies/computation/pnp-resume-01a29159/orthogonality/01a26fb9.md` : 379 | I blurred the distinction between the original algorithm and my extensions. I added native ports of the force procedures and an optional curvature operation that uses Hall–Paige. |
| `W2-L03-e3` | 2026-12-13 20:10 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Observatory-01a289a3/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 8451 | This is a byte-for-byte copy of the pre-extension archive, including the exact original executable and sandbox launcher. |
| `X-code-v7-001` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 1 | # Obelisk proof and algorithm index |
| `W1-s01-e3` | file date not kn |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 15 | ## Assumption stripping and collision loop |
| `W4-s11-e1` | 2026-12-17 or la |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 13 | The [ledger](ledgers/dec17.md) separates frozen studies, written proofs and live results. |
| `W4-s11-e3` | 2026-12-17 16:34 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/17` : 1050 | Permanent [CANON.md](/Users/will/Developer/obelisk-v7/CANON.md), CLI and startup instructions |
| `c10-017` | 2026-12-17T17:10 | billy-pasted | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/29` : 5791 | Run the Obelisk assumption-stripping & collision loop on \`SymplecticPopulation.lean\` |
| `c10-018` | 2026-12-17T17:10 | billy-pasted | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/29` : 5791 | End your report with the four mandatory Obelisk sections: (1) What the record forced, (2) What it did NOT force (exact collision witnesses + supplied choices), (3) Exact minimum repair, (4) Next found |
| `W1-s10-e3` | 2026-12-17 17:10 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/29` : 5716 | End your report with the four mandatory Obelisk sections: (1) What the record forced, (2) What it did NOT force (exact collision witnesses + supplied choices), (3) Exact minimum repair, (4) Next found |
| `W1-s02-e2` | 2026-12-18 19:13 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` : 10613 | READ BACK EVERY SINGLE TURN EVERY WORD OF THIS SESSION AND WEAVE IT ALL TOGETHER CONNECT ALL THE DOTS COMPILE AND COMPOSE AND SYNTHESIZE WITH THE IRREDUCIBLE FOUNDATIONAL OBJECTS AND MODELS AND THEORE |
| `W3-s06-e3` | 2026-12-18 19:23 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` : 10637 | The archived session and active conversation contain different endings for the last prompt. |
| `W1-s02-e3` | 2026-12-18 19:23 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28` : 10702 | In Lean, with a decoder defined on attainable readings, this is `Obelisk.recovery_iff_constant_on_fibres`. |
| `01-codex-02591` | 2026-12-05 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/65` : 410 | okay so strip out what claude added. start with the two fields, the setpoints and the mirror, and show me how far we actually get on one square before we have to choose a law |
| `01-codex-02765` | 2026-12-03 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/76` : 323 | Inspect commit \`480c6e1\` in \`/Users/will/Developer/obelisk-v5\` (\`git show 480c6e1\`) and audit Gemini's changes adversarially on mathematical and foundational merits. Check two things: (1) whethe |
| `02-obl-language-00017` | 2026-12-20T23:59 | billy-typed | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 2552 | Prove that it is 100% deterministic. Prove it forcibly using the obelisk algorithm. Do not smuggle claims or definitions in here that are not sourced to actual provenance and do not use language that  |
| `02-obl-language-00018` | 2026-12-21T00:27 | billy-typed | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3276 | THEN ATTACK THAT. Does the complete operative expression ALREADY contain the distinction that forces the direction of interaction? Use the Obelisk algorithm. Strip everything supplied. Prove it from t |
| `c14-072` | 2026-12-20T08:34 | unclear | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/6` : 8909 | I SUSPECT WE'VE ALREADY BUILT THE BRIDGE TO HOW THE WITNESS ITSELF EMERGES AND COMPILES THE DERIVATION INTO ITS OWN NEXT INTERACTION. USE .OBL AND OBELISK CORE. |
| `c14-079` | 2026-12-20T11:25 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/6` : 16150 | FULL PASS BACK ACROSS THIS ENTIRE SESSION THIS TIME TRANSLATE IT ALL IN .OBL AND GROUND EVERY LAST GOD DAMN CONSTRUCT OR FORMULATION IN THE .OBL LANGUAGE EAND ONTOLOGY |
| `c07-006` | 2026-12-20T06:45 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/19` : 8893 | FAN OUT 10 SOL 6.2 AGENTS THEN FINISH IT OFF FORCIBLY WITH THE OBELISK ALGORITHM. AND THEN WE WILL GET TO THE NEXT FOUNDATIONAL REDUCTION ONCE EVERYTHING IS MAPPED |
| `c13-044` | 2026-12-19T23:37 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/13` : 10873 | FORCIBLY USE OBELISK ALGORITHM TO DERIVE NEW MATHS AND CONSTRUCTIONS AND CONCEPTUALIZATIONS, ELSE REDUCE OR FALSIFY OR GENERALIZE OR UNIFY. DO NOT STOP UNTIL BREAKTHROUGH. |
| `01-codex-00830` | 2026-12-18T12:26 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/20` : 2645 | # Files mentioned by the user: ## Screenshot 2026-12-18 at 6.26.08 AM.png: /var/folders/jw/shzwbz7172s02vdbtd1tnnyc0000gn/T/TemporaryItems/NSIRD_screencaptureui_02hOop/Screenshot 2026-12-18 at 6.26.08 |
| `c13-013` | 2026-12-18T13:40 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/20` : 5564 | did we not determine force logic and the standard definitions of complexity? fucker. subagents full pass entire repo past 8 days find it all |
| `c06-056` | 2026-12-18T09:42 | billy-typed (part) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/9` : 15777 | FORCE IT FROM THE OBELISK ALGORITHMVISUALIZE MASTERFULLY. |
| `c07-037` | 2026-12-13T05:22 | unclear | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/28` : 1051 | derive memory from composition itself. strip away every assumption you can. what is the absolute minimum structure under which memory becomes inevitable? |
| `01-codex-01967` | 2026-12-13T03:42 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/43` : 250 | find the next foundational reduction or deduction |
| `c06-040` | 2026-12-12T00:33 | unclear | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/9` : 792 | starting with ONLY perfect combinations, how much of geometry can we actually derive without smuggling in space, distance, time or even the lines themselves? |
| `c10-054` | 2026-12-12 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/66` : 597 | go deeper on all ten. use the obelisk algorithm to find the invariant across them. derive it from otherness and charge alone. compile, compact, compose. verify everything you can with lean. |
| `c09-047` | 2026-12-17T17:09 | billy-pasted | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/54` : 1380 | End your report with the four mandatory Obelisk sections: (1) What the record forced, (2) What it did NOT force (exact collision witnesses + supplied choices), (3) Exact minimum repair, (4) Next found |
| `S-sessions-004-001` | 2026-12-17T17:46 | billy-pasted | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/11` : 421 | End your report with the 4-part Obelisk reduction summary (what was forced, what was not forced + explicit collision/obstruction witnesses, minimum additional structure needed, and the next irreducibl |
| `c06-054` | 2026-12-17T19:14 | billy-pasted | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/9` : 13844 | Read \`/Users/will/Developer/obelisk-v7/CANON.md\` first and run the 4-part Obelisk reduction loop (\`python3 -m tools.obelisk canon\` / \`closed\` + \`obelisk-core\` / \`obelisk-local\`): |
| `c08-041` | 2026-12-17T17:10 | billy-pasted | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/37` : 5521 | End your report with the four mandatory Obelisk sections: (1) What the record forced, (2) What it did NOT force (exact collision witnesses + supplied choices), (3) Exact minimum repair, (4) Next found |
| `c13-001` | 2026-12-17T09:50 | billy-pasted | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/14` : 1 | Goal: Run the Obelisk algorithm (\`Obelisk.recovery_iff_constant_on_fibres\` from \`/Users/will/Developer/obelisk-v7/core/Obelisk/Recovery.lean\`) on tonight's harvested minimum-repair conditions to f |
| `c14-039` | 2026-12-20T05:55 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/5` : 3994 | OKAY THIS IS ALL GREAT. I THINK YOU'RE AT LIKE 90% NOW. HOW DO WE GET YOU TO 100% CONTEXTUAL UNDERSTANDING? |
| `E-studies-023-020` | 2026-12-13 | ai | `3-studies/obl-language/rust-lean-review-01a288cc/dec13-18/Sessions.md` : 959 | I audited all 1,910 previously source-only files and built Obelisk Local 1.6.0 with 84 callable tools. |
| `X-hole-001-019` | 2026-12-13T14:08 | ai | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/22` : 7 | Given a set of possibilities, an observable record and a desired answer, it determines whether the record contains enough information to recover that answer. If it doesn't, it produces a counterexampl |
| `X-hole-001-020` | 2026-12-13T14:08 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/22` : 26 | do it. package the obelisk algorithm in its entirety so i can point claude at it and have it run locally on arbitrary problems. |
| `c14-003` | 2026-12-18T09:09 | unclear | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/52` : 388 | USE THE OBELISK ALGORITHM TO DETERMINE WHETHER THE ORIGINAL AXIOM ITSELF FORCES PERSISTENCE, SHARED IDENTITY AND THE COMPOSITION LAW THAT RULES OUT THE COMMUTING COUNTERMODEL. IF NOT, PROVE EXACTLY WH |
| `X-code-obl-030` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/checker.rs` : 336 | message: "comparison D supports at most 64 ports".into(), |
| `X-code-core-009` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/README.md` : 46 | The computational form accepts new inputs in each declared domain. Finite programs allow limits of 64 steps, 512 named cases, 12 candidate probes, 4,096 signed cells in a word and dense quantum matric |
| `X-code-local-013` | date unknown | ai | `3-studies/apps-and-tools/earlier/obelisk-local/src/obelisk_local/recovery.py` : 105 | VECTOR = {"type": "array", "maxItems": 512, "items": {}} |
| `X-code-local-019` | date unknown | ai | `3-studies/apps-and-tools/earlier/obelisk-local/src/obelisk_local/analysis.py` : 70 | "Smallest deterministic record preserving all future observations under the listed contexts." |
| `X-code-core-014` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/CLAUDE.md` : 5 | For a new problem, identify the admissible cases or mathematical domain, the observable record, the demanded distinction, and the operations actually available. Encode these as data. |
| `X-code-core-015` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/Finite.swift` : 210 | let record = classes(records.map(\.json)) let answer = classes(targets.map(\.json)) |
| `X-code-core-016` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/Finite.swift` : 23 | if let prior = first[id] { if targets[row] != targets[prior] { return [prior, row] } } else { first[id] = row } |
| `X-code-obl-022` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` : 1052 | if records[i] == records[j] && target[i] != target[j] { |
| `X-code-obl-040` | 2026-12-21 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/SNAPSHOT.tsv` : 2 | main 8233 2026-12-21T00:40:38.628Z 15 14 131 |
| `X-code-obl-003` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/lib.rs` : 55 | "values": report.values, "judgments": judgments, "all_satisfied": report.all_satisfied, |
| `X-code-obl-025` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` : 966 | pub enum ForceVal { Infeasible, ForcedFalse { least_false: usize, }, ForcedTrue { least_true: usize, }, Free { least_false: usize, least_true: usize, }, } |
| `X-code-obl-023` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs` : 1065 | return CoversVal::Collision { i, j, shared_record: records[i].clone(), ans_i: target[i].clone(), ans_j: target[j].clone(), supplement_labels: max_distinct, }; |
| `X-code-v7-036` | 2026-12-17 | ai | `2-core-and-proofs/20261222-repo-obelisk-v7-ship/RELEASE_MANIFEST.md` : 7 | **Guarded Spine:** `923` modules, `16,068` guarded declarations (`0` `sorry`, `0` custom axioms, `0` impossible Bridge SAT hypotheses) |
| `X-code-v7-019` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/core/Obelisk/Recovery.lean` : 8 | (∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x) ↔ (∀ x x', read x = read x' → target x = target x') := by |
| `X-code-v7-032` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/engine/emergence/check.py` : 993 | def main(): try: cert_swaps() cert_form() cert_rival() cert_shared_port() cert_three() |
| `X-code-v7-031` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/engine/emergence/check.py` : 2 | Gate for engine/emergence: exact certificates for the geometry read off one binary form (Fraction and int only). |
| `X-code-v6-003` | 2026-12-15 | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/THEORY.md` : 3 | As of 15 December 2026 (`origin/main` `ceac581`: `12,016` theorems, `6,481` definitions across `727` live modules) |
| `X-code-v6-045` | date unknown | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/tools/obelisk/__main__.py` : 5 | gate full everything for the two live packages; ends `check: ALL PASSED` |
| `X-code-v6-035` | date unknown | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/engine/arena/evaluate.py` : 25 | PREP_I = [(0, 2), (1, 3)] # (depth bin, radius bin), half the amount on each block PREP_II = [(0, 3), (1, 2)] |
| `X-code-v6-012` | date unknown | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean` : 15 | refine ⟨fun y => target (Classical.choose y.property), ?_⟩ |
| `X-code-v6-043` | date unknown | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/engine/arena/interval_read.py` : 37 | # A band touching either end is already determined by one endpoint profile. # Check exactly how many additional linear measurements identify the address table. |
| `X-code-v6-040` | date unknown | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/engine/dynamics/consolidation.py` : 34 | if len(ids) == len(set(cls.values())): return len(ids) |
| `X-code-core-037` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-Curvature-arm64.zip!obelisk-core/Sources/Compiler.swift` : 4 | let release = "obelisk.binary-sign/1.0.0" |
| `X-code-core-004` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/README.md` : 15 | A request is one JSON object with steps and optional outputs. The output includes the selected results and a receipt. Pass a prior receipt in expected to check a later run. |
| `X-code-core-017` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/Finite.swift` : 183 | for mask in 0...full where failures[mask] == nil { if mask.nonzeroBitCount < best.nonzeroBitCount { best = mask; count = 0 } if mask.nonzeroBitCount == best.nonzeroBitCount { count += 1 } } |
| `X-code-core-021` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/Finite.swift` : 235 | "states": .integer(domain), "ids": .ints(ids), "representatives": .ints(reps), "observe": observe.value, "target": try decode(ids) |
| `X-code-core-023` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-Curvature-arm64.zip!obelisk-core/Sources/ForceGraph.swift` : 78 | result["forced"] = .bool(separating == nil) result["separating_witness"] = separating.map(Value.ints) ?? .null |
| `X-code-local-047` | date unknown | ai | `3-studies/apps-and-tools/earlier/obelisk-local/docs/verification.md` : 124 | The locked runtime audit reported no known vulnerabilities among eight third-party packages when run on 13 December 2026. |
| `X-code-local-003` | date unknown | ai | `3-studies/apps-and-tools/earlier/obelisk-local/src/obelisk_local/__main__.py` : 16 | sub.add_parser("run", help='Read {"tool":..., "input":...} from stdin').add_argument( |
| `X-code-local-033` | date unknown | ai | `3-studies/apps-and-tools/earlier/obelisk-local/src/obelisk_local/native.py` : 1 | """Pinned programs. The broker accepts only registered jobs and optional bounded data.""" |
| `X-code-local-009` | date unknown | ai | `3-studies/apps-and-tools/earlier/obelisk-local/src/obelisk_local/recovery.py` : 127 | Test if retained records determine targets. Returns a decoder by row index or a conflicting pair, |
| `X-code-older-001` | 2026-10-29 | ai | `6-older/20261222-repo-obelisk-public/package/pyproject.toml` : 9 | Obelisk calculates one window from explicitly supplied observations. The command reads JSON input and writes a JSON result. |
| `X-code-older-045` | 2026-12-09 | ai | `6-older/20261222-repo-obelisk-v4/README.md` : 8 | Product and engine source code will live in a **separate future pure-code repository** (not yet created; unversioned name open). |
| `X-code-older-005` | 2026-10-29 | ai | `6-older/20261222-repo-obelisk-public/package/src/obelisk/window.py` : 90 | Validate one explicit window and return an inspectable result. |
| `X-code-older-042` | 2026-12-05 | ai | `6-older/20261222-repo-obelisk-v5/arena/evaluate.py` : 25 | PREP_I = [(0, 2), (1, 3)] |
| `X-code-older-029` | date unknown | ai | `6-older/20261222-repo-obelisk-v3/engine/checks_2031/check_organization_observation_bridge.py` : 30 | identifiable = all(len(v) == 1 for v in fibers.values()) |
| `X-code-older-037` | 2026-12-05 | ai | `6-older/20261222-repo-obelisk-v5/Obelisk/Recovery.lean` : 13 | refine ⟨fun y => target (Classical.choose y.property), ?_⟩ |
| `X-code-obl-011` | 2026-12-19 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md` : 22 | It is _external_: it judges programs and is not itself a query, so it cannot appear inside `q`. |
| `X-code-obl-017` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs` : 214 | "recover" => "retired v8 token 'recover': unified under 'covers(W, q)' and 'force(W, w, q)' in the 32-word dictionary", |
| `X-code-v7-004` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 17 | Every result must answer four questions in order. |
| `X-code-obl-062` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/sources/obelisk-v7/CANON.md` : 17 | Every result must answer four questions in order. |
| `X-code-core-024` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/Finite.swift` : 217 | var result: [String: Value] = ["record_ids": .ints(record), "target_ids": .ints(answer), "current": try decode(record)] |
| `X-code-local-066` | date unknown | ai | `3-studies/apps-and-tools/earlier/obelisk-local/CLAUDE.md` : 18 | Report the actual tool, inputs, outcome and a checkable witness. |
| `X-code-obl-066` | 2026-12-21 | ai | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md` : 72 | Executing the Phase-2 31-word live session harness requires three surgical changes: |
| `X-code-v7-063` | date unknown | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/tools/obelisk/__main__.py` : 14 | closed [<words>] [--json] the closed routes in OPEN.md; with words, those that hold them all |
| `X-code-v7-065` | 2026-12-22 | ai | `2-core-and-proofs/README.md` : 8 | **Missing:** v8, most of the v7 source and `obelisk-core-frozen` are on the Mac mini. |
| `X-code-v7-064` | date unknown | unclear | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-forced-29580/canon/canon-recovery_iff_constant_on_fibres.txt` : 9 | closed: 0 of 80 closed routes hold all of: recovery_iff_constant_on_fibres |
| `W4-L03-e1` | 2026-12-18 or la |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v8/README.md` : 5 | This repository implements four finite engines with five CLI commands. The language specification also defines higher-level proof obligations and analytic contracts. There is no general parser, quantu |
| `X-code-core-047` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/README.md` : 3 | The executable runs on Apple silicon with macOS 15 or later. Runtime use requires the executable and the supplied sandbox launcher. Building from source requires the Swift 6.3 toolchain used for this  |
| `X-code-obl-043` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/Cargo.toml` : 11 | obelisk-core = { path = "../../../obelisk-v8/rust/crates/obelisk-core" } |
| `X-code-local-049` | date unknown | ai | `3-studies/apps-and-tools/earlier/obelisk-local/src/obelisk_local/geometry.py` : 6 | from ._native.two_port_ess import ess_set, port_sharing, swap |
| `X-code-local-067` | date unknown | ai | `3-studies/apps-and-tools/earlier/obelisk-local/README.md` : 19 | Check both composition slots with core_apply. State which operations were supplied. |
| `X-code-obl-001` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/main.rs` : 14 | usage: obelisk-lang <dict \| force <req.json\|-> \| check\|run\|certify <file.obl> [out.cert.lean] \| emit <quantum\|lattice> <file.obl> [out_prefix]> |
| `S-sessions-048-008` | 2026-12-20T02:30 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/6` : 2437 | Pretty solid. Good work. How’s it tracking vs my shroom doodles? |
| `W5-s07-e1` | 2026-12-20 02:32 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js` : 1 | I went back into your original September 18 and September 21 Hermes conversations after looking at this. |
| `03-observatory-00014` | 2026-09-18T18:15 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/references/hermes/20260918_122813_40e191bd.md` : 184 | well so let's materialize the layer 2 as it spatially interacts with the obelisk. imagine it is an orbit of reification about the obelisk's surface(s). as the state approaches a value of 1 from 0, its |
| `03-observatory-00020` | 2026-09-18T19:27 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/references/hermes/20260918_122813_40e191bd.md` : 637 | the planted stone is in theory, yes, in a discrete space. does that mean it can't be refined? of course not. we start with our best guess. then we test it semantically against the corpus. we start wit |
| `09-theory-rest-00267` | 2026-09-22T23:34 | billy-typed | `6-older/20261222-repo-obelisk-theory/theory/sources/l3-closure/ORIGINAL-DIALOGUE.md` : 2007 | 1. i have a feeling the easiest way to do this is just to put the different arguments in question next to each other and assess them relatively, algorithmically loop through that process until the inc |
| `H-older-docs-008-002` | 2026-11-14 | ai | `6-older/20261222-repo-obelisk-theory/research/handoffs/gpt-inventor-20261115/CODEX_SHARES/discover/record/files/research/independent-discovery-2026-11-14/DISCOVERY.md` : 25 | The operative axiom A remains fixed, at the apex of the unit-height, unit-radius, 45-degree reference cone. A cell is a fixed exterior place. No cell travels. No weight is asserted to be material cont |
| `c01-093` | 2026-11-16 | billy-typed (part) | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/135` : 4464 | THE SIGNAL IS THEN CAPTURED BY CONE WALK ACROSS BOUNDARIES OF SHANNON AT PRACTICALLY NO COMPUTATIONAL COST |
| `c02-068` | 2026-11-21 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/116` : 141 | so the feedback loop is the machine learning part: where the cells themselves within the boundaries of their setpoints to the cone continuously update the interior space. are you factoring this in? |
| `H-older-docs-021-015` | 2026-11-25 | billy-typed | `6-older/20261222-repo-obelisk-v3/research_notes/expression-architecture/end-to-end/ledger/unit.md` : 164 | let's consider each "idea" actually an expression. expression is the unit of activation in the system. same with obelisk proper. |
| `c04-016` | 2026-12-03 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/85` : 258 | i just am not convinced you're picking up on the real value and novelty of a system like that, where the expressions are germed and developed and then systematically exposed to different probes and fo |
| `c03-007` | 2026-12-03 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/76` : 245 | tbh i'm just not sure what obelisk even would be if not for the conical boundary, the interior and exterior fields, and the outer boundary imposed by the setpoint angles. and the fixed A reference poi |
| `10-older-versions-10579` | 2026-12-08 | billy-typed | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/downloads/new-project-gemini-v4-session-print.txt` : 183 | this is too much at once. you must start with our invariants as always. let's start just with theoretical notions. expressions exist. they may compete and compose. generative growth and decay and evol |
| `W5-s03-e1` | 2026-12-20 02:32 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js` : 1 | You're trying to obtain the identity of something through its relationships to alternatives. |
| `W5-L06-e3` | 2026-12-20 02:32 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a29078-4de7-7ac1-9ff7-fd22dec5a9f6.js` : 1 | But there's an important qualification. The original *ought* axis and the later *both/neither* axis are semantically different. |
| `J-extra-001-001` | 2026-12-10 | billy-typed | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_uploaded_corpus_part2.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/07_PRIMARY_UPLOADED_CORPUS/Google_Gemini_4.pdf` : p.11 | the ontology of my substrate will be is<>is not is both<>is neither |
| `S-sessions-021-043` | 2026-12-18T18:12 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/26` : 1247 | > the axiom is the algebra. y = binary x sign |
| `C-observatory-015-034` | 2026-12-22 | ai | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/07_cone_as_given_files.md` : 39 | \| sources/spec (author register) \| obelisk-obl-foundations \| Starts from items and one comparison, with no cone \| |
| `C-observatory-013-058` | 2026-12-21 | ai | `7-background/earlier/obelisk-survey-v6-to-current-20261222-v2.zip!obelisk-survey-v6-to-current-20261222-v2/03_third_pass_whole_picture.md` : 31 | Owner's note: the cone is not a primitive of any kind. It is derived. |
| `J-extra-060-001` | 2026-12-16 | ai | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk-week-of-2026-12-09-to-16.pdf` : p.3 | You spent the week trying to turn Obelisk into something that follows from one small starting point (otherness, charge, "binary × sign") and that recovers the cone, quantum structure, gravity and P vs |
| `A-obl-000-009` | 2026-12-20 | billy-typed | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 1904 | UNDER EXACTLY WHAT CIRCUMSTANCES WOULD TWO EXPRESSIONS “INTERACT”? BE FUCKING PRECISE AND EXPLAIN IT IN MARKOVIAN TERMS, EXPLAIN PORTS AND BOUNDARIES AND FUSION AND WIRING AND PROBES AND LOCAL ALGEBRA |
| `J-extra-001-006` | 2026-12-10 | billy-typed | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_uploaded_corpus_part2.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/07_PRIMARY_UPLOADED_CORPUS/Google_Gemini_4.pdf` : p.209 | by this do you mean each agent's isolated functionality?. there may be action across the boundary. this is kind of the whole point, that agents may "wire" across the boundary and do this sort of babbl |
| `X-code-older-033` | 2026-11-14 | ai | `6-older/20261222-repo-obelisk-theory/theory/proofs/lean/Obelisk/FoldBridge.lean` : 115 | **A reading uses only the fold exactly when its table is the same along every fibre.** |
| `X-code-older-036` | 2026-12-05 | ai | `6-older/20261222-repo-obelisk-v5/Obelisk/Recovery.lean` : 5 | theorem recovery_iff_constant_on_fibres (read : X → Y) (target : X → Z) : |
| `X-code-older-051` | date unknown | ai | `2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Recovery.lean` : 2 | **Carried into v6** from obelisk-v5 `Obelisk/Recovery.lean` (main `cfbdb4f`). Proofs unchanged; |
| `X-code-older-052` | 2026-12-22 | ai | `6-older/README.md` : 7 | v3, v4 and v5 changed in December but contain November work. v6 and v7 came after them. |
| `F-outside-007-010` | 2026-12-20 | ai | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-final-20261220/Memory.md` : 60 | Apply [Nayak 1999, Theorem 2.3 and proof](https://arxiv.org/pdf/quant-ph/9904093#page=2) for serial quantum encoding |
| `01-codex-02411` | 2026-12-11T22:42 | billy-typed | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/56` : 153 | # Files pasted by the user: ## "Determine whether a collective quantum encoder can preserve more high-order Maj…": /Users/will/.codex/attachments/0ea54986-50ce-49e2-b236-23de8933b82b/Pasted text.txt P |
| `J-extra-036-004` | 2026-12-20 | ai | `4-outside-problems/20261222-repo-obelisk-research-20261220/obelisk-integrated-20261220/pdf/Register.pdf` : p.291 Draft-C04 | The primitive pairs are material/constitutive, local/global, and input/output. Means/ends is an essay-domain reading. |
| `W5-L01-e1` | 2026-12-22 (reco |  | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/Codex-midnight-to-morning-breakthrough-chain.md` : 77 | The **choice of route** remains supplied. |
| `W5-s12-e1` | 2026-12-21 00:40 |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3920 | \| The original query calculus is deterministic \| **Proved** \| |
| `W5-s13-e1` | 2026-12-21 00:40 |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3929 | \| Every complete prior pair necessarily forces one autonomous direction \| **Refuted for the existing implementation before the next request** \| |
| `W5-s13-e2` | 2026-12-21 00:40 |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3912 | The two requests are different inputs. I have found no violation of determinism under identical complete inputs. |
| `W5-s14-e1` | 2026-12-21 00:40 |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3931 | \| The original comparison axioms alone compel autonomous execution \| **Not established** \| |
| `C-observatory-013-053` | 2026-12-22 | ai | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/03c_coverage_and_is_this_everything.md` : 85 | bare otherness does not force the sign; each route that reaches the sign starts from something stronger. |
| `B-recovery-exports-006-020` | 2026-12-21 | ai | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S08.md` : 5919 | The current results do not establish a relativistic causal \| cone, gravitational curvature or a physical time unit. They give us a mathematical mechanism for testing proposed definitions of influence  |
| `W5-s17-e1` | 2026-12-18 17:07 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` : 15097 | The necessity of a particular transformation, physical time, gravity and full quantum mechanics from otherness alone remains unestablished. |
| `W5-s19-e1` | 2026-12-21 (pack |  | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/chapters/05_SOVEREIGN_31_WORD_AGENT_HARNESS_SPECIFICATION.md` : 73 | is currently clean and passing `bash check.sh` (`exit 0`) at the Phase-1 32-word baseline. Executing the Phase-2 31-word live session harness requires three surgical changes: |
| `W5-s18-e3` | 2026-12-18 (file |  | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/provenance_sources/upstream_transcripts/feasibility_transcript.md` : 69 | \| Dec 10 \| You explored building an entirely new programming language around Obelisk. The checked-forgetting compiler and `.obl` language proposal followed. \| |
| `W5-s23-e2` | 2026-12-21 00:40 |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3972 | Those four circumstances are distinguishable through the existing Force Logic. Their relationship to the F5 charge names requires an explicit choice of frame and interpretation. I have not silently id |
| `W5-s22-e1` | recording file n |  | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S07.md` : 554 | Where Force enters For any question about the resulting structure: Force Exact interpretation Is Every compatible realization satisfies the question Isn't Compatible realizations exist and none satisf |
| `W5-s09-e3` | 2026-12-21 00:40 |  | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md` : 3982 | **The direction is already there whenever the relevant asymmetry is already there. The Obelisk algorithm can recover it, establish the minimum record required to preserve it, and certify precisely whe |
| `W5-L04-e2` | 2026-12-22 |  | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/08_open_items_and_not_read.md` : 6 | no statement joins it to the .obl start (turns on three slots). |
| `C-observatory-013-054` | 2026-12-22 | ai | `7-background/obelisk-survey-v6-to-current-20261222-v3.zip!obelisk-survey-v6-to-current-20261222-v3/03b_update_after_reading_the_rest.md` : 9 | One law: each thing has exactly one other. Theorem law_iff_loop: the law holds exactly when a loop of four moves brings the position back and reverses a mark. |
| `W6-s28-e1` | 2026-12-22 |  | `2-core-and-proofs/README.md` : 8 | **Missing:** v8, most of the v7 source and `obelisk-core-frozen` are on the Mac mini. `obelisk-v2` is on the MacBook and GitHub. |
| `W6-s28-e3` | 2026-12-22 |  | `1-obl-language/README.md` : 7 | **Missing:** the conversation stops at about 6:40 PM Central on Dec 20. `qntm-oblsk` is on the Mac mini. |
| `W6-L01-e3` | 2026-12-22 |  | `4-outside-problems/README.md` : 8 | **Missing:** 226 sources the portfolio lists but did not copy. `open-probs` is on the Mac mini. |
| `W6-s28-e2` | 2026-12-22 |  | `6-older/README.md` : 10 | **Missing:** `20261222-repo-Obelisk_real` is only the catalog. The raw record, about 8 GB in 18 files, is attached to that GitHub repo. |
| `W5-s10-e2` | recording file n |  | `5-conversations/20261222-codex-recovery-master-drive-latest/Codex-Obelisk-recovery-MASTER-20261222.zip!01-previous/earlier-recovery/codex-reconstruction-md-and-latex.zip!sources/S07.md` : 3 | Frame-order OCR witness. Not verified verbatim; recording time, not conversation time. |
| `W6-s24-e1` | date unknown |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/67` : 137 | 137 67.1.1131 A [withheld] 138 67.1.1140 U [withheld] |
| `W6-s18-e1` | 2026-12-22 |  | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!README.md` : 3 | **177 of 891 baseline capture gaps remain open**, 33 additional verified joins and 19 partial reviews since v9. Capture continuity is not a claim of byte-exact original native tokens. |
| `W6-L02-e1` | 2026-12-22 |  | `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip!README.md` : 102 | **Meaning of a verified bridge:** screen continuity was visually adjudicated or archived overlap verified. It does not recover the original raw model tokens, hidden context, unrecorded tool outputs or |
| `W6-s26-e1` | 2026-12-13 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 1 | "2026-12-13T14:05:57.445Z", "[metadata only]"], [1, "C", 0, 16, "2026-12-13T14:05:59.848Z", "[metadata only]"] |
| `W3-s09-e4` | 2026-12-21 |  | `4-outside-problems/quadratic_ecc_obelisk_master_dossier_phases1_to_13.zip!quadratic_ecc_obelisk_master_dossier_phases1_to_13/00_MASTER_INDEX_AND_DOSSIER/MASTER_DOSSIER.md` : 5 | evolved across **13 Phases** under the **Obelisk Algorithm** (`Split -> Map -> Force -> Check -> Repair`) |
| `W1-s01-e1` | 2026-12-12 (date |  | `3-studies/otherness/earlier/Obeliskal-Theory/notes/Glossary.md` : 5 | OBELISK ALGORITHM - The verifier used here tests whether a requested answer is constant on each class of cases with the same available record. |
| `X-code-core-062` | 2026-12-13 | ai | `3-studies/apps-and-tools/earlier/Obelisk-Core-1.0.0-arm64.zip!obelisk-core/Sources/main.swift` : 69 | Use obelisk_schema for the closed set of operations. Supply concrete mathematical input and compose steps by references. Keep assumptions explicit and use the receipt to replay. |
| `J-extra-000-001` | 2026-12-20 | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/obl-complete-edition/output/pdf/Obelisk-Complete.pdf` : p.15 | 9. The complete recursive grammar query := input \| other(query, query) \| change(query, query) With one external semantic judgment. recover(record, query) |
| `X-code-obl-016` | date unknown | ai | `1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/ast.rs` : 20 | // II. Internal Question & Force-Logic Formula Constructors (06-11) Bit, Read, Compare, Other, Change, Branch, |
| `X-code-local-012` | date unknown | ai | `3-studies/apps-and-tools/earlier/obelisk-local/src/obelisk_local/recovery.py` : 85 | "minimum_auxiliary_bits": (width - 1).bit_length() if width else 0, |
| `W4-s16-e1` | 2026-12-21 |  | `1-obl-language/obelisk_expression_session_agent_full_dossier.zip!obelisk_expression_session_agent_full_dossier/00_README_AND_MASTER_INDEX.md` : 3 | (Chronicle Span: Upstream Epoch 0 + Turns 1–38, packaged 2026-12-21) |
| `W4-s16-e4` | 2026-12-19 23:04 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/13` : 9721 | ## 5. The 31-word language and the current implementation |
| `W5-s18-e1` | 2026-12-10 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Downloads/Obelisk Master Synthesis, Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization.md` : 1 | # **Obelisk Master Synthesis, Sharp Memory Theorems, Checked-Forgetting Language & Lean 4 Formalization** Compiled: December 10, 2026 |
| `W5-s18-e2` | 2026-12-21 (pack |  | `1-obl-language/obelisk_session_c_0b90a1b2e4db364e_full_dossier.zip!obelisk_session_c_0b90a1b2e4db364e_full_dossier/01_MASTER_DOSSIER_DOCS/OBELISK_SESSION_FULL_DOSSIER.md` : 5 | - **Session**: `c_0b90a1b2e4db364e` (Turns 1–10, December 10–21, 2026) |
| `W6-s24-e2` | date unknown |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/GrandRead/history/67` : 807 | okay now which of those additional assumptions can we force combinatorially from otherness alone? |
| `W1-s14-e3` | 2026-12-20 10:17 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/12` : 14893 | That last question matters enormously. Charge and otherness were themselves under investigation. I cannot silently promote them into additional original axioms. |
| `W4-s02-e4` | 2026-12-09 |  | `6-older/20261222-repo-obelisk-v4/README.md` : 9 | `obelisk-v4` is **not a theory of everything**; `obelisk-v5` and `obelisk-v6` remain separate lanes. |
| `W4-s04-e4` | 2026-12-09 |  | `6-older/20261222-repo-obelisk-v4/context/03-research/sources/claude-2026-12-09-checks/v4-triage-appendix-cluster-ledgers.md` : 633 | \| 30 \| v6 Recovery, EndpointGains, DualNorms, BandInversion, Pairs \| v6 README.md \| Dec 8 \| IGNORE \| Not cited by the floor \| |
| `W3-s12-e1` | 2026-12-13 12:31 |  | `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/45` : 4185 | This is the definition in the repo’s [glossary](/Users/will/Developer/obelisk-v6-wt/Obeliskal-Theory/notes/Glossary.md:5). |
| `W3-s02-e5` | 2026-12-13 |  | `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/01a26fb9-0fad-7540-814b-591a829b5ce7.js` : 1 | [1, "A", 0, 146, "2026-12-13T14:08:04.225Z", "[metadata only]"], [2, "U", 0, 155, "2026-12-13T14:08:54.552Z", "[metadata only]"] |
