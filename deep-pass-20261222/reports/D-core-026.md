# D-core-026 report

All claims carry the speaker label "ai". Ids below omit the prefix "D-core-026-".

## What the pack is

- Part of the "obelisk-v7 wave8" dossier zip.
- Nine dossiers (archive date 2026-12-21) about math papers: binary linear systems, HC4/HC5 circuit bounds, a Q8 gauge theory, even Clifford algebras, hyperbolic quadrics, monitored quantum memory, a hexagon quantum walk, stabilizer shells, holonomy.
- Manuscript source for several of them, plus a parity-Wyner paper (mostly 2026-12-18; one file is stamped 2025-12-17, which I cannot explain).

## The algorithm

The pack does not say what the Obelisk algorithm is. It states no loop, start condition, finishing test, charge, force logic, cone, 32 words, memory design or language. These are application papers filed under v7. Nothing here adds to or changes the algorithm itself.

The only procedure visible is editorial. Formal math blocks are hashed and locked, and only approved edits are allowed (039). Disclaimers were removed and abstracts rewritten (019, 027).

## v6 and v7

No v6 document is in the pack. Some v7 results rest on Obelisk v6 Lean code: one gauge-theory result (001) and the holonomy paper (002).

## What the papers claim as proved (not rechecked)

- Linear systems: exponential gap, Lean-checked; no gap with seven or fewer equations (003, 004).
- HC4 between 9 and 15 AND gates; HC5 at least 16 (012). HC5 and cubic width results are hand proofs (015, 042).
- Gauge cocycle invisible on all proper subgroups (017).
- Clifford decay rates (021). Quadric line counts (024). Carrier undercut (026). Hexagon 2d+1 cutoff (028). Stabilizer ceiling (029). Parity-Wyner formula (040, 041).

## What runs

The texts say Python check scripts and Lean builds back the finite parts (011, 016, 020). I ran nothing. The scripts and Lean sources are not in the pack.

## Withdrawn, failed or limited

- A 12-variable theorem was demoted to a conjecture (005).
- A sketched Clifford proposition was demoted to a remark (023).
- A 9-mode attempt failed on 233 of 283 lists, dated 2026-12-20 (022).
- Two 9-gate functions block the HC4 method from going past 9 at that depth (014).
- A later Wave 8 register reports a 14-gate HC4 circuit, better than the manuscript's 15 (013).
- The quadric pattern fails past k = q/4 at m=2 (025).
- The gauge sign flip is only shown in a compactified model (018).
- The stabilizer paper was planned for a split, and the holonomy paper audited. Neither is shown as done (030, 038).

## Contradictions (most important first)

1. Lean coverage, linear systems. The dossier table lists Lean declarations for all of Theorems A, B and C (008). The manuscript says only the exponential gap is in Lean, and the rest is proved by hand (009, 010).
2. Holonomy complexity. The dossier says A5 surface holonomy is NP-complete (034). The manuscript says surface holonomy is in P for every finite group, A5 included. NP-completeness belongs to equation systems (035).
3. Holonomy open problem. The dossier lists the closed-loop Q8 constant as open in [3,8] (036). The manuscript says 3K is tight (037).
4. Swapped names. The dossier summary and table call the 24-variable system F and the 27-variable one H. The theorem text does the reverse (006, 007).
5. Stabilizer Lean coverage. The dossier attributes Theorem C to Lean (031). The manuscript says much of it is written proof only, and the compared values are not even defined in Lean (032, 033).
6. Smaller: Lean declaration names differ between dossier and manuscript for HC4 (for example noEightOne against noEight).

I cannot settle 1 or 5 without the Lean sources.

## Not read, or not settled

I read every line of the pack. The pack itself had repeated paragraphs removed, so parts of the manuscripts appear only in their dossier copy. Not in the pack: Lean code, check scripts, PDFs, figures, seed data and the research registers.
