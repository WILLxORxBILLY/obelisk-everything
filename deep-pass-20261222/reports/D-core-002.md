# D-core-002: v6 WALL.md, part 2 of 13

## What this pack is

One file only: `2-core-and-proofs/20261222-repo-obelisk-v6/WALL.md`, part 2 of 13. No date is given. It was collected on 2026-12-22.

It is a list of Lean modules. For each it gives locked definition names, theorem statements and the axioms used. It runs from the end of the cone proofs through Pairing, Games, the base layer (ExteriorField, Distinctions, SharedPorts) and Dynamics. It ends in the middle of the Switching module (001).

The task said this pack holds v6 and v7 documents. It does not. There is no v7 text in it.

Context from outside the pack (the first lines of the same source file, not claims): the file says a script generates it from "guard files", that the statements and axiom lists are Lean's own output, and that `lake build` fails if either changes. I did not run any build.

## What it says the algorithm is

Nothing. The pack states no algorithm, loop, steps, start condition or finishing rule. It says nothing on charge, force logic, otherness, the 32 words or the language.

It also records no run and no withdrawal. It is a record of what is listed as proved in v6. Speaker label on every claim: `ai` (the pack itself names no author).

## What is listed as proved

Every theorem in the pack lists only `propext`, `Classical.choice`, `Quot.sound`, a subset of these, or no axioms. I found no `sorry` axiom.

**Cone.**
- On each cone sheet, for every n from 2 up, an eigenvector that the pooled readout cannot see is zero (002, 003).
- For both sheets together this is only conditional: eigenvalue zero, or the two sheets do not share that eigenvalue (004).
- The cone's pooled reading cannot predict its own next value (032). The flat model's can (033). The cone also lacks a preparation that the flat model has (034).
- Locality cones hold for any local H (005), with exact reach in one example (006) and an unreachable apex (007). The abstract version can be empty of content (008).

**Pairing, mostly small finite models.**
- A chain model: which exchanges are legal (009), a 13-state instance (010), response orders (011 for L up to 7 only, 012 for all L).
- Limits and no-gos: no local-algebra instance on the full fermion operators (016); no Hermitian legality-gated swap under the stated overlap (019); no isometry between the Majorana and singlet triples (020), only a non-isometric linear map (021).
- The gated swap of a zero-amplitude vector is nonzero, so it depends on pairing labels and not only the spin state (025, 026).
- Some Hamiltonians cannot separate two states that others can (017, 018, 022).

**Games and base layer.** Gradient tables are those with zero triangles (029, 030). Games split into shared and opposed parts (031). Ports have a bracket, wiring and sharing tests, and four named distinctions is, isNot, both, neither (042 to 046). One hawk-dove selection step has no order-preserving square root (047).

**Memory and dynamics.**
- An indivisible two-state record (035) can come from a divisible hidden four-state cycle (036).
- Memory size bounds (037, 040). When a coarse readout closes (038, 039). A policy reading hidden state breaks closure (041).

## What it adds, changes or corrects

It adds theorem statements. It does not say what any of them means for the Obelisk algorithm. My plain readings in the claims come from the statements and their names. Many definitions they rest on are named but not shown.

No statement here is marked as a correction or a replacement, so I cannot say which is latest.

## Contradictions and cautions

I saw no contradictions. Cautions:
- Theorem counts overstate distinct results. The same locality lemma is proved again in many modules (`outside_cone_commutes` appears in several).
- Several results cover only fixed sizes (for example L up to 7, or a 6-position instance).
- Some module headings appear more than once, with and without slashes.

## What I did not read or could not settle

I read all 9231 lines of the pack. Outside the pack, I looked only at the first 30 lines of the source file. I did not read parts 1 and 3 to 13 otherwise. I did not check the definitions in the Lean files or whether the build passes. Whether these definitions match what Billy means by Obelisk cannot be settled from this pack.
