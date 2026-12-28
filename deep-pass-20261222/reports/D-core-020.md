# D-core-020

## What this pack is

Eleven files from the v6 repository (`20261222-repo-obelisk-v6`): the blueprint chapters (dynamics, emergence, games, information, sandwich), small LaTeX wrapper files, the list of frozen theorem names, and the rule for changing them. Dates: none given. The latest reference seen is a 2026 journal citation. There are **no v7 documents** in this pack, although the task expected them.

The blueprint is mostly theorem statements. Each names Lean declarations and carries a `\leanok` mark. That mark is the authors' claim. I did not check any Lean code or run anything. Speaker is labelled `ai` throughout, judged from the text; no file names an author.

## What it says the algorithm is

**It does not say.** The word "algorithm" does not appear. There is no loop, procedure, start condition or stopping rule.

What it does give is the mathematical object the project works on:

- One derivation starts from four distinctions (is, is not, both, neither) and reaches a boundary between two fields (003, 005).
- It rests on stated choices: a projective line, how each duality acts, a normalisation, and a positivity convention (004).
- The two swaps anticommute as matrices; that gives a round boundary, while the commuting control gives a square pyramid (006, 007).
- The locked invariants are read as signatures of one remainder under a chart; the original predicates stay the definitions (008, 009, 010).
- The boundary is also where two exterior elements share exactly one port (011).
- Dynamics and games are "readings" that add time, chance or payoff on top (001, 002).

## What it adds or corrects

- **Response and otherness-adjacent results.** Below one bit, the majority response is harmonic conjugation; it fails at exactly one bit (017, 018). One bit gained on both sectors is equivalent to anticommutation (019). The text does not use the word "otherness" for this; the topic label is mine.
- **Memory.** Indivisible processes need more states than readings (024). Memory can sit in the present state with no register (025). Exact reduction is lumpability (026, 030). On the grid the pooled reading does not close (027). Quarter-turn costs have exact thresholds (028).
- **Limits the text states itself.** The Ising fusion rule route is closed (029). The fold-cost statement only restates r = 1 - h (020). The relational coordinate is allowed, not forced (016). Entanglement needs inputs to beat shared randomness (035). The replicator is a commutator flow only in a special case (034). The 2-category is not built (038); the mirror defect is conditional on cited results (040). The Möbius-band shape and an order-parameter formula are unproved (044, 045).
- **Open items.** Orientation is fixed only using a cited energy sign, and scale stays open (013, 014). The 2π temperature needs a vacuum condition (021). A later theorem places 2π at a state no stabiliser state reaches (022). One quarter for the area law needs a chosen unit (023).

No result here is marked as withdrawn or retracted.

## What runs

The pack mentions a name-freeze check (`python3 -m tools.obelisk names --check`) and a CI blueprint build (048, 049). Several results lean on "exact engine certificates" for particular sizes (043). None of this is an algorithm for Obelisk.

## Contradictions and tensions

- No outright contradiction found.
- "The vacuum condition is not yet built" (021) sits beside a later theorem titled "The vacuum the derivation's symmetries select". That theorem picks states, but does not show they give 2π (022). The earlier wording was not updated or is about something narrower; I could not settle which.
- Some theorems say a step is cited, and a later one proves it (the Penrose–Rindler step in emergence).

## Missing pointers

Not in this pack, though present in the repository folder: `content.tex`, `core/names/statements.txt`, `meta.json`. Referred to and not seen: the `engine/sandwich` certificates, records BM-005, BM-006 and BM-011, and the `obelisk-v4` pointer file `context/01-invariants/05-upstream-pointers.md` (047).

## What I did not read

I read all 2645 lines of the pack. The very long lists of Lean names and the frozen-name closure list were read for context, not checked one by one. I did not open files outside the pack, except to confirm quotes and line numbers and to list the two folders.
