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
- "Every result must answer four questions in order." [X-code-v7-004] That is a rule for written results. No function prints all four [X-code-obl-062]. No program names the choices that a result rests on, and none gives the next reduction [W1-s10-e2, X-code-core-024, X-code-local-066]. The test does give the pair that question 2 asks for: "For each failed implication give admissible x and y with the same record and different targets." [K-093, X-code-core-016]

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

**What the second check added** (three more checkers; files `review/are-you-sure/`)

- Three code paths do a part of the cycle on a given table. The `.obl` tool tries new columns at a rising cost until the test passes [K-083]. The test in Core splits record classes until nothing changes [X-code-core-020]. One obelisk-local tool runs the test, the repair and the closure in one call: "Integrated Obelisk. One target per state." [K-085]
- Some code makes the cases itself. One obelisk-local tool builds every case from the variables that the caller declares: "Enumerate a bounded, declarative finite model and apply exact recovery." [K-086] The force procedure of the later Core build looks for the opposing case itself [K-087, X-code-core-023].
- No program decides what is allowed, what is seen, or what to test next. The guides give that job to the AI that calls the tool: "Encode these as data." [K-088] "If the original question is open-ended, propose a finite test and explain what it covers." [K-089]
- Core has three builds. The first has 14 operations. The later ones have 17 and 18 [X-code-core-038, X-code-core-046]. `CANON.md` says to use the later build first [K-021]. It calls the first "The older nine-source" baseline [K-022].
- The small grammar is not text only. A Lean file of 24 lines defines `input`, `other` and `change` [K-090] and ties them to the recovery theorem [K-091]. The first session found it. Nobody compiled it here.
- In the `.obl` tool, `covers` and `force` are two functions that make the same check at two scopes [K-080, K-081]. A third word, `switch`, takes a formula in clauses [K-082]. The code does not compute one from the other (a checker's reading).
