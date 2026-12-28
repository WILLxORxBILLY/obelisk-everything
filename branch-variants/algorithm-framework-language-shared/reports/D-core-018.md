# D-core-018

## What this pack is

- One file only: `2-core-and-proofs/20261222-repo-obelisk-v6/archive/PROVED-archive.md`, part 5 of 6 (source lines from about 35700 to 44360).
- It is a list of Lean theorem statements from the archived **v1** Lean, modules SignalNoise through WholeSystemExistence. There is no prose inside the pack, no dates, and no words from Billy.
- The pack was said to hold v6 and v7 documents. It holds no v7 text.
- From the top of the same source file (outside my pack): the list is script-generated, covers v1 and v3, sits outside the live build, and points to WALL.md for live results (D-core-018-001 to 003). So these are old results kept in the v6 repo, not v6 claims about its own core.

## What it says about the algorithm

It never states "the Obelisk algorithm" as a procedure. No steps, start condition or finish rule are given in words. What it holds are candidate laws and what follows from each. The definitions themselves are not in this pack, so my plain readings rest on names and statements.

- **Loop and switching on.** An undriven loop has a nonzero rest only if gain times coupling strength exceeds 1 (019). A driven loop has one positive rest, and iteration reaches it (020, 021).
- **Whole system and memory.** Memory means the least and greatest rests differ (043, 044). One small example has exactly three rests (045). The continuous flow exists, is unique, and from zero rises to the least rest (046, 047).
- **Trunk** (the density system at p = 1/2, 023). Silence is the least rest and stays silent (024, 026). Low gain dies out (027). High enough gain also has a lit rest (025). A lit rest is never the same everywhere (028).
- **Cells moving.** Under the slide law a cell nears the surface but never reaches it, and the union gap never grows (007, 008).
- **Versions.** Several rival movement rules are tried side by side: blind slide, strength, aim, floor, confidence (033 to 039). Nothing here picks one.

## What it corrects or rules out

These are proofs that a natural reading fails. They are not recorded retractions.

- Moving and opening do not show information arrived; pure noise does both (005, 006).
- Being persuaded does not guarantee updating (009). The definitions even allow moving to an older version (010).
- Splitting arrivals into returned and kept bounds nothing alone (018).
- Totalling whole cells per level does not give the neighbour law (022).
- A "shared information only falls" arrow fails (029).
- A store has no fixed capacity (015).
- Fast excitation can grow while lasting state never changes (030, 031).
- Version-aimed movement can raise union volume (035).
- Two agents on one cell leaves the outcome open (038).

No statement in this pack is marked withdrawn. Why this Lean was archived is not said here.

## What runs

Nothing was run by me. The file header says Lean's own output is recorded and `lake build` in `archive/` checks it (002). I did not build it. Axiom lists seen are the standard three, fewer, or none.

## Contradictions

I found none. The floor reading lets either the current or the stale cell stall, depending on the floor chosen (037); that is a feature of the parameters, not a conflict.

## Not read or not settled

- I read every line of the pack. Long Lean statements were read for their shape, not checked symbol by symbol.
- Parts 1 to 4 and 6 of the file, the v3 section, WALL.md and the definitions are not in this pack.
- "Archive-date" is n/a, so all claims are marked date unknown and speaker `ai`.
