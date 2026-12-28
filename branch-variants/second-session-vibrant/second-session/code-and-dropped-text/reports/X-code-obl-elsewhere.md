# .obl files outside the language folder

## What this code is and its dates

2,847 distinct .obl files, 52.8 MB, plus the Python scripts beside some of them. All sit outside 1-obl-language. The Pass62 set is in a folder dated 2026-12-20. Most other folders carry no date. Scripts and study text were written by AI sessions. The observatory material is marked not authoritative by its own folder name.

**Verdict on "generated .obl tables": about half right.** They are all source files in one small language, not stored results. Most bytes do look machine-written. A small part is hand-sized statements.

By bytes: literal columns 48%, formula lines (circuits) 40%, prove/refute lines 5%, case headers 3%, comments under 1%.

| Group (by whether a writing script is here; matched by folder) | Files | MB |
|---|---:|---:|
| Script in the collection | 1,547 | 10.9 |
| Per-study illustrations, no script | 161 | 0.1 |
| No script found | 1,139 | 41.8 |

**Data and circuit groups, with script.** GrandRead/native (554 files; proof.py and siblings) unrolls a five-node edge system into circuits. GrandRead/traces, Grand150/traces, Pass62/traces (trace.py) and Pass62/turns (turns.py) are tables about chat transcripts: rows are message positions, or turns. Columns are text identity codes, roles, and regular-expression keyword hits. Grand150 return, compiled and groups, GrandFinal/native, and Pass62 repairs, decoders and composed are later stages built from earlier files.

**Data and circuit groups, no script.** entropy, gamma-query, gamma-support, gamma-growth, compose-contact, force-return, self-admit, the pnp folders, frame-query banks, c76 record banks. I infer they are machine-written: numbered wire names, long columns, compression of 6 to 14 times. Their study pages link to scripts (native.py, verify.py) that are not here.

**Written statements.** Pass62/studies (62) and Grand150/cases (99) are one small model per session finding. Every one has a different shape. Examples: "The frame-restricted law can veto only when frameParity is zero." "The two missed cases represent separate ways an overpermissive label can occur." Others: Encounter.obl ("Only an accepted request can change the stored bit"), a full adder showing carry needs exactly one change (AND) gate, a losslessness condition on policies (Admission.obl), and small files on reuse and reversibility of quotients under turn. 467 files in all have comment lines. These are claims on finite cases. I did not check them.

## What it takes in and gives out

In: a model with a case list or ports, named columns, formulas, and prove or refute lines. Out: pass or fail per judgment, computed columns and a receipt hash (house-29203/network/sovereign/kernel.py lines 12 to 20).

## General or fixed

General over finite tables: unrelated data is fed through the same forms. The checker itself is not in my scope. In the generated files Python often decides prove or refute first (trace.py line 12, groups.py line 17). The language then confirms it. Those lines are not discoveries by the language.

## The six steps and four questions in the code

| Item | Where in my scope |
|---|---|
| 1 Admissible | The case list, written by the script or author. No function |
| 2 Survives observation | The columns supplied. No function |
| 3 Find a collision | trace.py judge (line 8); inside covers (binary not here) |
| 4 Disagree on something required | covers; trace.py judge |
| 5 Least added distinction | repair.py recover (line 3): group by record, count answers, add bits, refute each bit left out. Also build price lines |
| 6 Repeat after composition | compose.py composes one refuted query per session once. No loop |
| What is forced? | force judgment (outcomes include "free", "infeasible") |
| What is supplied? | Comments and the column lines only |
| Minimum repair? | repair.py; Grand150/return.py appends tests |
| Next irreducible reduction? | Not in this code |

## Other machinery

derive asks for a formula. build prices change gates. compile, reuse and reversible test state quotients. turn, produce and compare act on ports. word and enact handle signed words. cancel, compose, perp, witness and encode also appear. Counts: covers about 44,600, force about 15,100, all others together about 1,100.

## Versions

There is more than one surface style: case-and-column files, and port files using turn and compare. Stages build on each other by appending lines (studies to repairs; stored files to return). One concord-29159 copy of a pnp file uses force where the original uses covers. No version strings seen.

## Could it run

Not from this collection as it stands. kernel.py points to a built obelisk-lang binary with a pinned hash. I found no such binary. Rust source exists under 1-obl-language (not read). Many generators need JSON inputs and sibling paths. Many study scripts are absent. Judged by reading.

## What its own text says the algorithm is

Consolidated report: "q ::= input | other(q,q) | change(q,q)", other is XOR, change is AND, and "R → Q iff every x,y in X with R(x)=R(y) have Q(x)=Q(y)". "Group rows by R. If any group has two answers, exhibit the least disagreeing pair." The fundamental-9d56c052 README instead starts from state as a line with two distinct boundary ends.

## Conflicts

- **recover is not in the running language.** No .obl file here calls it. Foundations.md line 378: "Neither `input` nor `recover` is an extra reserved word in this reader." It is run as covers. The only function named recover that I saw is Python (repair.py).
- **Not one judgment.** The files use force, derive, build, reuse, reversible and more.
- **other and change are bit operations here** (XOR, AND). They build circuits. The question is the judgment line.
- **No loop.** Each .obl file is a one-shot check. Any looping is in Python.

## What I did not read

I sampled, not read, the 2,847 files. Counts and the byte split come from my scripts (bw/scripts/xobl_*.py). I did not open most generators in Grand150, GrandFinal and GrandRead, the Lean files, the study reports, the PDFs, or 3-studies/obl-language text beyond a few passages. I did not check any mathematical claim. Files identical to copies elsewhere were listed once, so some obl-language .obl files fall to other readers.
