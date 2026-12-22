# Report J-extra-003

## What this pack is

It holds extra text from the `3-studies/computation` folder. I read all of it, in order, with two exceptions listed at the end.

- Two long papers, printed as PDFs under `multi-cut-complexity/sources`. One shows ETH (a standard hardness assumption for 3-SAT) is false. The other shows VP is not equal to VNP. Both say they were found by an internal Claude model and formalized in Lean. Claim ids 001-035.
- Short excerpts from Lean files that copy those papers (`vp-vnp/Paper/*.lean`, `Statement.lean`). Ids 036-037.
- Short docstrings from the `odd-routing` study. Ids 038-040.
- Docstrings from `pnp-cycle3` to `pnp-cycle18`. These are the only parts that touch Obelisk. Ids 041-052.

The ETH paper is dated 2026-10-26. The VP paper has no date. It cites an arXiv number from November 2026 (an inference). Everything else is undated. All speakers are `ai`. There is no Billy-typed text in this pack.

## What it says the Obelisk algorithm is

Nothing here states the Obelisk algorithm, the cone, otherness, charge, the 32 words, memory or the language. The two papers are not Obelisk material. They sit under `sources/`, so they look like inputs to the multi-cut study.

The ETH paper does describe a real procedure (claims 008, 009, 011, 012, 013). A recursion cuts a graph of clauses into groups. It rewrites pairs of crossing equality edges using the eight-square identity. It then recurses on whichever of the row or column versions has fewer shared bits. Each level saves a factor of 11/12 in the exponent. The paper says the bound only beats brute force for astronomically large inputs (003, 004, 015).

The only Obelisk text is in the `pnp-cycle` files:
- `ObeliskV6` is a Lean library with modules such as `SignCircuitCut`, `ForceDictionary`, `Calculus`, `PanelCost` and `V8` (041, 042).
- Force logic appears as a small, concrete idea. In an exact-one chain, every auxiliary wire is forced by the primary wires. If two primary reads are dropped, a "twin collision" is returned (043, 044).
- "Cycles" are numbered work sessions. Each cycle claims Lean results with zero `sorry`.

## What it adds, changes or corrects

- Cycles 15 to 18 close the `HC_4 Dag 12 9` case with `d = 0` step by step: 9 of 14 profiles, then 10, then 12, then 14 of 14 (049-052). The latest is cycle 18. It covers only `d = 0`. Cases with `d > 0` are not in this pack.
- Cycle 4 says it eliminates rival detector families and joins a `ClassP != ClassNP` bridge (045). This is an AI claim. Nothing here rechecks it. Billy said to treat the study folders that way.
- Cycle 5 records a "Dead-Route C3". One change gate crosses many cuts, so naive summing per cut cannot bound anything (046). Cycle 6 shows the same example has shared-lift rank 1 (047). This is the only explicit failed route in the pack.

## Caveats the sources give about themselves

- The Lean proofs were written and reviewed by AI. No person is known to have checked them (019, 030, 032).
- Whether the Lean definitions say what is meant is left to the reader (018).
- The ETH Lean proof differs from the printed one. One step uses thresholds that were not checked against the cited dissertation (020, 021).
- The VP paper's contracting case rests on Lean at four steps. The printed proof only describes the programs there (031).
- The VP paper does not know which of its two cases holds, and its constants are not effective (027, 028, 033).
- One VP statement (Remark N.6) is not formalized (034).
- Appendix C of the ETH paper is only a sketch (016).

## Contradictions

I found none inside the pack. The profile counts (9, 10, 12, 14 of 14) are a normal sequence. The papers say Lean 4.33.1. The cycle files say Lean 4.36.0. These are probably different toolchains, not a conflict.

## Study files that matter for the algorithm but are not here

- The full Lean proofs: `Solution.lean` and `Challenge.lean` for VP, and the proofs for ETH (035). Only excerpts are in this pack.
- Cycles 1, 2, 7, 8, 9, 12, 13 and 19 and later. Cycle 14 and 11 appear only in part.
- The Lean modules named in cycles 3 to 6 (`SignCircuitCut`, `ForceDictionary`, `Calculus`, `UnifiedComplexityDuality`, `ObeliskFrontier`, `SinkTwo`). They would show what "force logic" means in code.
- The `obelisk-cli quotient` tool and `shared_lift.rs`, both named in cycle 5.
- The `odd-routing` theorems. Only docstrings are here (038-040). I cannot say what the study is about. Claim 039 looks like a contextuality-style classical bound, but that is a guess.

## What I did not read, or could not settle

- I read the long reference lists and the proof appendices of both papers quickly: ETH pack lines 1908-2247 and VP lines 4824-5210. Pages 31-32 and 41-42 of the ETH paper are missing from the pack.
- I did not verify any mathematics.
- I could not tell how the papers connect to the Obelisk work beyond the folder name.
