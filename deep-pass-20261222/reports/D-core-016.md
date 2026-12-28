# D-core-016

## What this pack is

One file only: part 3 of 6 of `2-core-and-proofs/20261222-repo-obelisk-v6/archive/PROVED-archive.md`. No date. No v7 text and no v6 prose is in it, though the task expected v6 and v7 documents.

It is a printout of theorem statements and the Lean axioms each one uses. It runs from source lines of about 17840 to 26810 and covers the end of StokesCone, FoldBridge, and then FoldClosure to MoveKinds (all under `ObeliskArchive/V1/`). It holds 1184 theorems with axiom lists. All use only the standard axioms or fewer. None lists `sorry`.

I also read the first lines of the source file, outside the pack. They say this is the Lean of **obelisk v1 and v3**, outside the live build, and not stated on the core's primitives. Live results are in `WALL.md` (001-003). So the v6 folder name does not make these v6 results.

"Proved" below means the document says Lean accepted the statement. I did not build it. The pack lists definition names but not their bodies, so plain-English meanings lean on names.

## What it says the algorithm is

It never says. There is no prose, loop, start rule or finish rule. What it holds is several separate model rules with theorems about each.

- **Gated slide.** Each cell has an openness value and an uptake. Runs exist and are unique (008, 009). Departure shrinks by the gate rate at each step (010). No uptake means no move (011). Zero openness is not permanent (012), unless nothing ever excites it (013).
- **Slide toward the cone.** It is steepest descent on departure (014). Under bounded rates the cell approaches but never enters (015).
- **Facts.** A cell moves only when current facts do not admit it (018). Stale and current facts can disagree (019). A fact on the opposite surface is never admitted (020).
- **Whole system, two variables.** Every run ends silent, middle or lit (049, 050). A small lit patch can stay lit (046). Attack up to a margin of 1/4 is recovered from (047, 048).
- **Coupled inside and outside.** A weak loop settles to one state (026).
- **Other media.** Lattice flows (039-041) and a mirror walk (051).

Nothing here runs as a program. Existence theorems are not execution.

## What it adds: limits and counterexamples

These are the most useful part.

- "Never meets the cone" depends on the chosen potential (015 against 016). A gradient step can also leave the allowed region (017).
- A positive outer gap need not carve the interior (023). Reading the fixed cone cannot separate axioms (024).
- A memoryless rule cannot show dormancy (025). Pure gradient descent cannot pulse (027).
- Symmetry blinds the gap reading to the sign of a flip (029).
- A fold closes into its own law only under a kernel condition (035).
- Timed arrivals keep everything; summed totals lose much (036-038).
- A shape field and an axis fact pull opposite ways (039, 040).
- The free out-and-back pattern is not the closest product (034).
- Some moves raise the drawn volume (042, 043) or push a cell out of the slab (044).
- With removal, a convex sum can rise (052).

Geometry basics are also restated: cone volume pi/3, room 2pi/3, self-dual only at slope 1 (004-007).

## Latest statement, contradictions

No statement here is dated, so none can be ranked as latest. Nothing is marked withdrawn or retracted. The header's "archive" means out of the live build, not shown false.

I found no direct logical contradiction. The apparent clashes (015/016, and volume-lowering slides against 042/043) differ in rule, potential or move. Several drawing rules (hull, shadow, sector, sweep) are proved about side by side. This pack does not say which one is Obelisk's. That reading is mine.

## Not read or not settled

- All 8973 pack lines were read, though long runs of routine lemmas got only a quick reading and no claim.
- Parts 1, 2 and 4-6 of the file are not in this pack, apart from the header lines noted above.
- Definition bodies, `WALL.md`, and the Lean sources are not here.
- Speaker is `ai` on all claims: generated listing, no typed words. It does not bear on anything.
