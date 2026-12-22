## What runs

Nobody ran any program. The readers read the code.

Three programs are built to test any table the caller supplies: `obelisk-lang`, Core and obelisk-local [X-code-obl-030, X-code-core-009, X-code-local-013]. In the code read, no program runs the six steps as a cycle by itself [X-code-core-022, X-code-obl-029, X-code-local-019]. Some repeat parts (last block). The readers did not read every file. Steps 1–2 are inputs the caller writes [X-code-core-014, X-code-core-015]. Steps 3–4 are one test: two cases, same record, different required answers [X-code-core-016, X-code-obl-022].

| Program | Date | Language | In, out | Any input? | Steps and questions |
|---|---|---|---|---|---|
| `obelisk-lang`, the `.obl` tool | by Dec 20 [X-code-obl-040] | Rust | `.obl` text; JSON, one result per prove/refute line [X-code-obl-003] | Any finite table, to 64 ports [X-code-obl-030] | 3–4 as `covers` [X-code-obl-022]. "Forced" as `force` [X-code-obl-025]. 5 as a count [X-code-obl-023] |
| v7 tools | Manifest Dec 17 [X-code-v7-036]; excerpt undated | Lean, Python | A theorem [X-code-v7-019]. `check.py` takes no input [X-code-v7-032]. The vacuity tool scans a Lean folder for empty theorems [X-code-v7-042] | Theorem: any. `check.py`: fixed. Vacuity tool: any Lean folder | None as a program [X-code-v7-031] |
| v6 engine | to Dec 15 [X-code-v6-003] | Lean, Python | No table in; pass or fail [X-code-v6-045] | Theorem: any. Scripts: fixed cases [X-code-v6-012, X-code-v6-035] | 3–4 as a theorem [X-code-v6-012]. On built-in cases only: a fixed colliding pair [X-code-v6-035], extra measurements counted [X-code-v6-043], classes counted [X-code-v6-040] |
| Core | Dec 13 [X-code-core-037] | Swift | JSON steps; results and a checksum [X-code-core-004] | Any table to 512 rows [X-code-core-009] | 3–4 [X-code-core-016]. 5 and minimum repair, chosen from extra columns the caller offers [X-code-core-017]. 6: one retest [X-code-core-021]. "Forced": later builds, graph colouring only [X-code-core-023] |
| obelisk-local | On or soon after Dec 13, inferred [X-code-local-047] | Python | JSON tool call; JSON [X-code-local-003] | Test: any table to 512 rows [X-code-local-013]. 184 jobs: fixed [X-code-local-033]; later versions take new data [X-code-local-035] | 3–4 and 5 as Core, plus a smallest extra label (refuter) [X-code-local-009]. 1 from constraints in `finite_model` [X-code-local-016]. 6: one retest [X-code-local-019]; the quantum tool retests after each step (refuter) |
| Older engines (history) | Oct 29 to Dec 9 [X-code-older-001, X-code-older-045] | Python, Lean | Packages: typed-in numbers; a verdict [X-code-older-001] | Packages: any well-formed input [X-code-older-005]. v5 experiments: fixed [X-code-older-042] | Toy scripts on built-in examples [X-code-older-029, X-code-older-032] and Lean theorems [X-code-older-033, X-code-older-037]. No refuter checked this |

**Where a document says more than the code**

- The D7 text, a grammar note of Dec 19, names `recover(record, query)` [X-code-obl-011]. The parser in the Rust code rejects it: "retired v8 token 'recover'" [X-code-obl-017]. It has no `input` word [X-code-obl-016].
- "One test, run in a loop" is the first session's wording. A CANON.md heading says "collision loop" [W1-s01-e3]. Step 6 says "Repeat after composition." [W1-s02-e1]. A reviewer's note of Dec 17 states one test [X-code-v7-049]. Core runs the listed steps once [X-code-core-022]. Any repeat is left to the caller.
- "Every result must answer four questions in order." [X-code-v7-004] That is a rule for written results. No function prints all four [X-code-obl-062]. No program computes an answer to "What is supplied?" or "What is the next irreducible reduction?" [W1-s10-e2, X-code-core-024, X-code-local-066].
- A document says `decide` works "across all lengths" [X-code-obl-033]. The code runs only the listed tests [X-code-obl-032].
- Three different Core builds carry one version string [X-code-core-037].

**Known only from documents**

- The 31-word language is a plan: it "requires three surgical changes" [X-code-obl-066].
- v7's `canon` command and most v7 source are absent [X-code-v7-063, X-code-v7-065]. Saved outputs show `canon` is a word search [X-code-v7-064].
- v8: only its README is here. It says v8 has "four finite engines" and "no general parser" [W4-L03-e1].

**Could it run**

- Core ships a built program for Apple-silicon Macs, macOS 15 or later [X-code-core-047].
- As copied, `obelisk-lang` cannot be built: it needs an absent v8 part [X-code-obl-043]. obelisk-local cannot load [X-code-local-049].

**What the refuters changed** (refuters: second readers who tried to disprove each report; files `x/verify/X-code-*.json`)

- obelisk-local: the report said nothing loops. The refuter found that wrong. The quantum tool reruns the test after each listed step, up to 12. No code retests after a repair. Outputs do use the word "supplied", against [X-code-local-067].
- A Python script also reads a subset of `.obl` [X-code-obl-001]. The word `encode` returns a least cost and a set of columns that settles the answer [X-code-obl-023]. `compile` refines groups until stable [X-code-obl-027]. Rust tests number twelve, not seven [X-code-obl-047]. A Lean file also proves what `covers` does, for its own definitions [X-code-obl-018].
- v6 has several general routines, against [X-code-v6-038]. Its OPEN.md files one proved Lean module under "the Obelisk language note", a PDF outside v6 [D-core-000-028].
- A second v7 folder holds WALL.md, the list of v7 theorems [F-outside-026-001]. Its Record/Calculus.lean defines `other` and `change` and states the collision form as a theorem (refuter). A copy of the Continuations file is in a study folder, against [X-code-v7-018].
- Core: nothing refuted, six claims weakened. Later builds ship a Lean theorem named `supplied`, about graph colouring. It is not a program output [X-code-core-024].
- No refuter checked the older engines or the outside `.obl` files. There, Python often decides prove or refute first [X-code-obl-elsewhere-015].
