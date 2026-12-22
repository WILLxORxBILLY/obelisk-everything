# D-core-027

## What this pack is

LaTeX sources from the v7 wave 8 dossier, folder `staged_originals`, archive date 2026-12-18. Speaker label on every claim: ai. Both papers are signed "Anonymous preprint".

1. `holonomy-cut.tex`: AND-gate counting, group programs over Q8 and A5, and group equations on surfaces.
2. `stabilizer-pair-shell-ceiling` (seven files): a quantum readout bound, and a study of commuting or anticommuting Pauli operators.

The task said the pack holds v6 and v7 documents. I found no v6 document in it. "v6" appears only in Lean module names: the v7 holonomy paper cites its theorems from `ObeliskV6.Analysis.Information` modules (018).

## What it says the algorithm is

Nothing. The pack states no Obelisk algorithm, loop, start condition or finishing rule. It does not mention otherness, charge, the cone, the 32 words, memory or the language. These are standalone math papers (001). I have not tried to link them to the algorithm, because the text does not.

## What is claimed as proved

Holonomy-cut:
- Lower bounds on AND gates for quaternion sign circuits: at least 3K, tight only at K=1 without the closed-loop promise (004). At least 8 at K=2 and 12 at K=3, resting partly on a rank computation (005, 006).
- 2^(3K) affine cosets needed (007).
- Q8 one-element programs cannot compute AND of 3 or 5; A5 programs compile every formula (008, 009).
- Sphere defects unsatisfiable but locally satisfiable, absorbed on a torus, and invisible to LP, integer and mod-m relaxations (010 to 012).
- 3-CNF encodes into A5 equations (014).

Stabilizer paper:
- Stabilizer devices reach at most about 16.8% contrast. A three-qubit device reaches about 23.8% (019, 020). No optimality is claimed for the second (021), and the bound is an average, not per report (022).
- Commutation graphs with vector value 1/2 and operator value at most 1/k (023).
- Walsh block pairs force both values down (025).
- A doubled-cube family where the two values separate (026 to 028).

## What is Lean-checked and what is not

These are the papers' own statements. I did not check any of them.
- Holonomy: kernel, written and computed results are kept apart (002, 003). The Q8 polynomial-time method is written only (013). Cut-rank comparison and finite benchmarks are not kernel proofs (015, 017). Several theorems use Classical.choice (016).
- Stabilizer: listed declarations use three standard axioms, no sorry (029, 030). G and W are never defined as real numbers in Lean (031). Written only: the flat-affine extension (032), the doubled-cube operator-norm step (033), and the join of floor and lift (034). The k=9 case is partly a program check (035).

## What runs

The text names `checks.py`, `c_check.py`, `k_check.py`, `k_indep.py` and `p_check.py` (036, 037). A file listing of the zip shows them under each paper's `anc` folder. I did not open or run them, so nothing here is confirmed to run.

## Corrections and withdrawals

No statement in this pack withdraws an earlier result. The limits stated inside the papers are:
- The 3K bound is not tight for K of 2 or more (005).
- The 1/2 versus 1/k separation disappears when the request family is completed to a full shell (024). The doubled cube is the answer offered for full shells.
- The 2524 threshold is an artifact of the bounds shown (027).

## Small inconsistencies (my reading, holonomy-cut)

- The appendix says the nineteen choice-free theorems "fall in four groups", then lists five bullets.
- The front "Axiom scope" paragraph says "untwisted sphere closure", while the appendix list includes theorems named `twisted`. It also does not mention the Boolean identity the appendix lists.
- For the torus theorem, the kernel statement covers only one specific choice of (u,v), narrower than the general formula in the theorem text.

## What I did not read or could not settle

- I read all 3015 lines of the pack.
- The pack drops repeated paragraphs. In holonomy-cut this removes, among other things, the introduction and the symplectic pullback theorem the abstract relies on. I did not read the full source. A failed script printed a fragment of it, which I did not use for any claim.
- Not in this pack: the Lean sources, check programs and their outputs.
- Whether a later document withdraws any of these results cannot be told from this pack.
