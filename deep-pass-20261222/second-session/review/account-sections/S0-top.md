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
