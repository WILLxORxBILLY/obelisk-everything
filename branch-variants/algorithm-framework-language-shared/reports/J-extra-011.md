# Report: J-extra-011

## What this pack is
Lean comments and Guardrails statement locks from the obelisk-v6 copy: `ObeliskV6/Analysis/` (Bethe, Games, Information, Junction, Memory, Substrate, ladder, Krylov) and `Guardrails/`. Every passage is AI-written. The archive date is not given. Dates inside are 8 and 10 December 2026. So some of it is after Thanksgiving, but most passages are undated.

## What it says the algorithm is
It does not state the Obelisk algorithm. I saw no loop, no start condition, no finish test and no list of 32 words. It is a layer of mathematics built beside the core.

What touches the core:
- The primitives are points (r, theta, h), an apex, a boundary, an interior, and two-setpoint exterior cells (001). No law links different meridians (002, 004).
- "Other" and "change" are read as XOR and AND in circuits (015). Lower bounds on change gates and group-word compilers are claimed (016, 017, 018).
- A derivation "Will shared" on 10 December starts from is, is not, both, neither and two dualities (005, 006). It adds a projective line and matrices that the primitives lack (007). Parts stay unproved (008).

## What it adds, changes or corrects
- **Cone and law.** Swap equals multiplication by the meridian direction, under a chosen chart (003). The square law needs a transitive symmetry on the boundary, which is assumed (009). A quadratic law is claimed to be rebuilt from probability data (012). The assumptions restrict models to balls, and an extra abelian assumption picks the real disk, not the qubit ball (011). Formal reality does not follow from the other two hypotheses (010).
- **Choices are labelled.** Several modules say their chart or law is declared, not derived (013, 014).
- **Memory.** Exact state counts are given: three versus four states for two damped reflections (022, 023), and n states for a deterministic contract (019). An approval workflow "of the language note" is the one language link (020). Memory is also read as holonomy between two ports (021).
- **Otherness-like.** What one side can read of another is mutual information. A shared port gives it, no shared port gives none (043, 044, 045).
- **Physics limits.** Area, G and the 2 pi temperature are not forced (038, 039, 040, 046).

## Later statements that replace earlier ones inside the pack
- Ladder bound: cited hypotheses (033) were later discharged (034).
- Memory bisector: the open one-edge step is proved for a up to cos psi (030).
- Design gap: the exterior bank is now kernel-checked. The central envelope and peak value are still computer-assisted (024, 025).
- Other headers are also stale, on my reading (no separate claim): "n = 6, 10 still to write" in PairingOrder is done in PairingInfinite. The von Neumann one-bit form, "still open" in FaithfulOneBit, is in VonNeumannOneBit. The exterior matching model that OptimalWitness calls unbuilt is in OptimalConstruction. Positivity left open in PairingGramJoin is proved in PairingIsingRealJoin at d = sqrt 2. Area-law steps checked at two or three cells are claimed for all n in PauliAreaLawN.

## Contradictions and tensions
- Necessity of the k-state rule above three is called open (027, 031). ContractedKGon states a k>3 necessity bound (028). Its hypotheses look narrower (vertices on the unit circle). I did not check this.
- The blind-over-time theorem stays conditional for general n (035).

## Negative or unfinished results
Q8 x Z/2 does not embed in the junction group (041). The Bethe cone is not yet joined to the Obelisk boundary (037). Theorem A "only if" and Theorem B rest on a cited lemma (036). The unrestricted design optimum is false (026). Some geometry is prose only (029).

## Pointers
Named: OPEN.md (present in the v6 folder), DRAFT.md and HiddenInformation (copies exist elsewhere in the collection, not checked to be the same), `branch-gaps.md` (not found by name), `metric-free-core.md` (not found by name, and not read by the module's author, 048), an obelisk-v5 branch `archive/v6-private-notes-20261207` with `emergent-cone/` (005), and BM-001 to BM-012 packages (not searched).

## What I did not read or could not settle
I read all 7591 lines. I skimmed the very long Lean structure signatures in the first Guardrails files. Nothing was run or re-proved, so every "proved" is the source's own claim. Pack passages are comments and statements, without proofs.
