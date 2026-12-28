# F-outside-006: four outside papers

## What this pack is

Text copies of four arXiv preprints, filed under `obelisk-alpha-trajectory-20261220/sources`. Dates: 15 Sep, 17 Sep, 1 Oct and 24 Nov 2026. All are by outside authors. I labelled the speaker "unclear" (none of the allowed labels fits). "Claimed" means the paper says it. I checked no proof.

## What it says about the algorithm

Nothing. None of the four papers mentions Obelisk, its loop, charge, otherness, the cone or the language. The word appears in the pack only in folder names. The pack shows no use of the algorithm on these problems. It adds, changes or corrects nothing in the algorithm.

## The four items

**1. Phantom codes (Mao, Sun, Zhang; 2609.16542v1)**
- Problem: codes where every logical CNOT is a relabelling of physical qubits (001, 002).
- Claimed: recognising them is at least as hard as Graph Isomorphism (003); sparse-check families exist at any fixed distance with k of order log n (004, 006); with bounded check weight and faster-growing k, distance stays bounded (005).
- Status: preprint. Partly machine-checked in Lean, not yet public (008). The general no-go is not listed as checked.
- Corrections inside the authors' own process: an NP-completeness guess became a GI-hardness result (010); a boundedness guess met a counterexample (011).
- Open: Problem 6.2, whether the forced length scale is reachable (007).
- Tools used: ChatGPT and Rethlas/Codex (009).

**2. Quantum graph homomorphism (Ciardo and others; 2609.20678v1)**
- Claimed: undecidability (RE-completeness) for Kneser, q-Kneser and three families of complement graphs (012, 013); settles the odd-graph question (014).
- Method: a spectral criterion (015, 016).
- Limit: the criterion misses odd cycles (017). Open: Question 2.22 (018).
- Tool: ChatGPT (019). No later correction in the pack.

**3. Fermionic non-Gaussianity (Hoshino, Matsuda, Ashida; 2610.02075v1)**
- Claimed: typical states reach the maximal density ln(4/3) (021); upper-bound proof by one rotation at a time (022); some states beat the average (023).
- Weaker parts: the SYK phase transition rests on an assumption (026) tested only numerically (027). Boundary values: 028.
- Limits: no polynomial running time (024). Tightness at finite size is open (025).
- Tool: ChatGPT (029). No later correction in the pack.

**4. Wyner common information and common entropy (Bruno and Vaccaro; 2610.15402v2)**
- Claimed: both are NP-hard to compute and to approximate closely (031), also on strictly positive tables (035).
- Mechanism: splits of the table into all-positive rectangles (032, 033).
- The first construction does not work for common entropy, so a second is used (034).
- Open: 036, 037.
- Version 2; the changes from version 1 are not stated (038).

## Latest statement and contradictions

The latest item is the Wyner v2 (24 Nov). The four topics are independent. I saw no contradiction among them. All four predate 26 Nov.

## Pointers outside the pack (keyword-match lines only; files not read)

Other files in `20261222-repo-obelisk-research-20261220` cite these papers. This is where any use of the algorithm would be.
- Phantom Problem 6.2: `frontier-closure-20261220/B03a.md` claims to answer the reachability part. `obelisk-revised-20261220/Report.md` says the same, and only partly settles the tradeoff.
- Kneser rigidity: cited as prior work in `obelisk-reductions-20261220/checks.md`.
- Fermion bound: `frontier-closure-20261220/Quantum.md` says it must be credited as prior.
- Wyner paper: `frontier-audit-20261220/field/01.md` calls it a "Substantial collision" with a local result.

None of these local claims is verified here. Whether they came from the Obelisk algorithm is not settled by this pack.

## What I did not read, or could not settle

I read every line of the pack. The pack is already de-duplicated, and it is a PDF-to-text copy: formulas are garbled and overlines on graph complements are lost. Figures are not visible. I did not open the PDFs or check any result against outside sources.
