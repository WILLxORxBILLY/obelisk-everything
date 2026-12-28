## What runs

Nobody ran any program. The readers read the code.

Three programs test a table that the caller supplies. No program repeats the six steps by itself [X-code-core-022, X-code-obl-029]. Steps 3–4 are one test: two cases, same record, different required answers.

| Program | Date | Language | In, out | Any input? | Steps and questions |
|---|---|---|---|---|---|
| `obelisk-lang`, the `.obl` tool | by Dec 20 [X-code-obl-040] | Rust | `.obl` text; pass or fail per line [X-code-obl-003] | Any finite table [X-code-obl-030] | 3–4 as `covers` [X-code-obl-022]. "Forced" as `force` [X-code-obl-025]. 5 as a count [X-code-obl-023] |
| v7 tools | Dec 17 [X-code-v7-036] | Lean, Python | A theorem; scripts take no input [X-code-v7-019, X-code-v7-032] | Theorem: any. Scripts: fixed | None as a program [X-code-v7-031] |
| v6 engine | to Dec 15 [X-code-v6-003] | Lean, Python | No table in; pass or fail [X-code-v6-045] | Fixed cases [X-code-v6-035] | Proofs only [X-code-v6-012] |
| Core | Dec 13 [X-code-core-037] | Swift | JSON steps; results, receipt [X-code-core-004] | Any table to 512 rows [X-code-core-009] | 3–4 [X-code-core-016]. 5 and minimum repair, chosen from supplied probes [X-code-core-017]. 6 once [X-code-core-021] |
| obelisk-local | Dec 13, inferred [X-code-local-047] | Python | JSON tool call; JSON [X-code-local-003] | Test: any table [X-code-local-013]. 184 jobs: fixed [X-code-local-033] | As Core [X-code-local-009, X-code-local-019] |
| Older engines (history) | Oct 29 to Dec 9 [X-code-older-045] | Python, Lean | Packages: typed-in numbers; a verdict [X-code-older-001] | v5 experiments: fixed [X-code-older-042] | Toy scripts and a v5 proof only [X-code-older-029, X-code-older-037] |

**Where a document says more than the code**

- The D7 text names `recover(record, query)` [X-code-obl-011]. The built parser rejects it: "retired v8 token 'recover'" [X-code-obl-017]. It has no `input` word [X-code-obl-016].
- "One test, run in a loop": a referee note states one test [X-code-v7-049]. Core runs listed steps once [X-code-core-022]. The caller repeats.
- "Every result must answer four questions in order." [X-code-v7-004] That is a rule for written results. No function prints all four [X-code-obl-062]. "Supplied" and "next irreducible reduction" are in no program [X-code-core-024, X-code-local-066].

**Known only from documents**

- The 31-word language is a plan: it "requires three surgical changes" [X-code-obl-066].
- v7's `canon` command and most v7 source are absent [X-code-v7-063, X-code-v7-065]. Saved outputs show `canon` is a word search [X-code-v7-064].
- v8: only its README is here [W4-L03-e1].
- As copied, `obelisk-lang` cannot be built [X-code-obl-043] and obelisk-local cannot load [X-code-local-049].

**What the refuters changed** (files `x/verify/X-code-*.json`)

- obelisk-local: "nothing loops" was wrong [X-code-local-019]. Its quantum tool reruns the test after each channel step. No code retests after a repair. It also builds a smallest extra label [X-code-local-011].
- A Python script also reads a subset of `.obl` [X-code-obl-001]. The word `encode` returns a least-cost covering set of columns [X-code-obl-023].
- v6 computes collisions for built-in linear cases [X-code-v6-035]. Part of v6 is the Lean side of the language note [D-core-000-028].
- A second v7 folder holds the v7 registry [F-outside-026-001]. One Lean file there defines `other` and `change`.
- Core: nothing refuted. Later builds prove a theorem named `supplied` [X-code-core-024].
- No refuter checked the older-engine report.
