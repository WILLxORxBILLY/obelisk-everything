# F-outside-046: outside open problems

Ids below drop the prefix "F-outside-046-". All text is AI-written. Archive dates are Dec 21 and 22, 2026. Nothing was re-run.

## What this pack is

Four research dossiers on outside problems, and the README of a 38-track valuation portfolio (prior art cut off Dec 20, 2026; 045).

## Items

**1. Ind x DHR for G-dualities** (Jones, Schatz, Williamson, arXiv:2410.08884; 001)
- Claimed: finite-group realization counts and thresholds, then Theorems 12-19 on cyclotomic units, norms and a square-root-of-p law (003, 005).
- Status: claimed Lean-clean. Sources are not in the zip (009).
- Corrections: a unit-rank guess was replaced (004). Theorem 19 is stated for all such p, but is also listed as an open conjecture. Only 20 pairs were checked (005, 006).
- Algorithm: repeated "prove, reduce, falsify, generalize, or unify" pushes (002). One obelisk-core run on an example file (007), called directly after the wrapper failed (008). The pack does not show that this receipt checks any theorem.

**2. Resolvability rate vs quantum capacity** (arXiv:2306.12416; 010)
- Claimed: Conjecture 33 is refuted (010). A sharper identification bound (015). 24 theorems in all.
- Status: local only (020). The refutation also relies on an upper bound R <= Q from the paper and outside strong-converse papers (011). One residual question is open (019).
- Corrections: the dephasing idea failed (014).
- Weak spots: the Lean anchors listed for Theorems 2 and 5 are only supporting lemmas (016, 017). The Deligne derivation keeps an unresolved "?" line (018).
- Algorithm: waves and 24 stages of collision and repair (013); "bridges" into six fields from an attached PDF (012); obelisk-core receipts (021).

**3. Fermionic magic entropy bound** (arXiv:2610.02075; 022)
- Claimed: the published bound is tight only at N=2 (029), exact small-N optima, fixed-particle floors, 24 "bridges".
- Status: local only (034). The full-space constant is still open between 256/81 and 8 (032).
- Corrections: the 3/4 monotonicity fails at four removals (030). "Steiner purity goes to 0" was replaced by 1/256 (031).
- Weak spot: a written proof keeps a "?" line (033).
- Algorithm: the clearest use in the pack (022-028).

**4. Informationally degradable channels** (arXiv:1709.01111; 035)
- Claimed: equality with degradable or conjugate-degradable is false; minimal dimensions (2,3); 22 theorems.
- Status: asymptotic questions and a full-simplex proof for all dimensions from 3 up stay open (043). Later Lean sections cover integer identities, not the logarithm inequalities (044).
- Corrections: a spurious optimizer result (037). "d=2 is unique" was refuted (038).
- Algorithm: only a 7-stage native study run with receipts (036). The pack does not say how it shaped the mathematics.

**5. Portfolio** (045)
- Scores the four above among 38 tracks, with venues and deadlines. These are valuations, not checks.
- Demotes or excises claims that collide with prior work (046). Says to keep obelisk-core receipts out of public repos (047).

## What it says the algorithm is

The fermionic dossier calls it a "4-Question Collision & Minimum-Repair Loop". It lists four steps:
1. Strip a premise or coarse sensor (023).
2. Build a pair with the same reading but a different value (024).
3. Find the smallest repair that separates them (025).
4. Promote it to a theorem and verify it (026).

The formal tool is "recovery iff constant on fibres" (027). No "questions" are written out as questions.

## Contradictions and errors

- **Degradability, sign of a state.** Wave 10 says the isotropic f=0.42 state is entangled, unlike the Bell-diagonal F=0.42 state (039). The public write-up still calls the isotropic one separable (040). This looks like a mislabel that was not fixed.
- **Degradability, threshold.** A "Wave 9 audit catch" says the true symmetric 3-Pauli concavity threshold is 3/4 (041). The write-up says concavity breaks above about 0.7404 (042). My own reading: the dossier's figures show positive curvature in two directions at 3/4, so concavity already fails there. The "catch" looks wrong. It should be checked.
- **Collisions.** Some of the 23 do not fit the stated definition. C7 pairs a state with an asymptotic bound (028).
- The two signs for the same violation in the degradability files come from primal versus complement conventions. I did not count that as a conflict.

## What the pack adds to the algorithm

It adds a worked four-step form of the loop, and long examples of its use. I found no stated change to the algorithm and no correction of it. I saw no start condition or finish rule.

## Not read or not settled

- I read every line of the pack. Long tables of Lean declarations and suite rows were read quickly.
- Missing here: the Lean files, most scripts, receipts, figures, OBELISK_STUDY.md, the side-study protocol and the portfolio's other documents.
- I did not check the outside papers cited, or any proof.
