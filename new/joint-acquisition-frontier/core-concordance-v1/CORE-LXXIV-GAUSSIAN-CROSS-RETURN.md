# Core LXXIV — genuine multi-party entropy is a cross-return defect

This joins the original December 21 F09 return law to the latest Claude Gaussian multi-entropy manuscript and the port/fusion program. The correspondence is exact at the operator level, not an analogy between two uses of "entropy."

## 1. A probability-free factorization theorem
Let a finite real or complex inner-product carrier H decompose into orthogonal declared party spaces H_i, with projections P_i. Let T=T* and T²=I be a reversible comparison action. Write T_ij=P_iTP_j. No probability is used here.

For each removed party k, let P=I−P_k. The F09 defect of projecting before reuse is
D^(k)=PT²P−(PTP)²=PTP_kTP=(P_kTP)* (P_kTP)≥0.
Its (i,j) block, i≠j, i,j≠k, is exactly T_ik T_kj: the cross-return from j through the omitted k to i. Thus it is the off-diagonal part of the return defect, not the total trace or rank of that defect, that detects genuine multi-party coupling.

**Exact theorem for any finite number of parties.** All cross-return blocks T_ik T_kj for distinct i,j,k vanish if and only if every H_i admits an orthogonal decomposition into one local block and blocks indexed by the other parties, with T a direct sum of single-party and two-party operators on those blocks.

Proof: define H_i^j=im T_ij, j≠i. Distinct H_i^j are orthogonal because T_ij* T_iℓ=T_ji T_iℓ=0. Let H_i^0 be their orthogonal complement. From T²=I, the off-diagonal (i,j) block is 0=T_ii T_ij+T_ij T_jj, because every third-party term vanishes. Hence T_ii preserves H_i^j and, by self-adjointness, H_i^0. T_ij vanishes on H_j^ℓ for ℓ≠i,j and on H_j^0; its image lies in H_i^j. Thus each H_i^j⊕H_j^i is invariant, as are the local H_i^0. Together these exhaust H orthogonally. Conversely a decomposition into such invariant pair/local pieces makes every cross-return zero. QED.

Note the distinction: a two-party block can have very large individual F09 defect, entanglement, or entropy, while every off-diagonal cross-return defect vanishes. Individual cut ranks cannot certify genuine multi-party coherence.

## 2. Exact connection to the latest Gaussian proof
The new Claude visual-atlas report at 2dab8d6e0cba34e5a345bbfcb07e30819332f842, deep-pass-20261222/visual-atlas/GAUSSIAN.md, defines for a pure three-party fermionic Gaussian covariance Γ:
Σ=||Γ_AB Γ_BC||_F²+||Γ_BC Γ_CA||_F²+||Γ_CA Γ_AB||_F².
It reports the bounds Σ/16≤GM₂≤0.2701Σ and vanishing exactly for states built from pairs, with the lower bound sharpened to Σ/8 when one party is maximally mixed. These are the manuscript's mathematical claims under its pure Gaussian assumptions; they are not assumed for arbitrary quantum states.

A real skew orthogonal pure covariance satisfies Γ²=−I, so T=iΓ is a self-adjoint involution. Direct substitution now gives
Σ = (1/2) Σ_{k=A,B,C} ||D^(k)−blockdiag(D^(k))||_F².
Consequently the manuscript's entropy bound translates precisely to
GM₂≥(1/32) Σ_k ||offdiag D^(k)||_F²
(and 1/16 when one party is maximally mixed), with its reported upper bound 0.13505 times the sum. The zero set is explained entirely by the operator factorization above. Identification of those covariance decompositions with physical paired Gaussian states still uses the manuscript's Gaussian hypotheses and its parity/mode conventions.

This unifies the original F09 geometric return loss with genuine tripartite entropy and pair-source structure. It also identifies exactly where the same argument stops: outside the Gaussian assumptions there is no asserted scalar entropy formula; the operator theorem continues to hold for any self-adjoint involution. For four or more parties the individual-omission block products continue to be the exact pair-decomposition criterion, even though the manuscript distinguishes signed multi-entropy from the ordinary version.

## 3. A native obstruction and an explicit nontrivial witness
A signed permutation involution on a coordinate-partitioned carrier has zero cross-return: every basis vector goes to one other vector and returns to itself; no intermediate basis grade belongs to two destinations. Consequently using only such turn matrices and coordinate party blocks cannot reproduce positive Gaussian genuine multi-entropy by the above formula. One needs non-coordinate coherent subspaces or genuinely mixing operations; these are distinct from the original finite permutation record.

Exact six-dimensional pure covariance example: take U=I−(2/3)11ᵀ on three real coordinates and Γ_0=[[0,U],[-Uᵀ,0]], reorder so each party has one coordinate from each half. Γ is real skew orthogonal. Here every cross-product squared Frobenius norm is 32/81, Σ=32/27 and the total off-diagonal F09 sum is 64/27. The sourced Gaussian lower bound would yield GM₂≥2/27 in this fixture (natural-log units as in that manuscript). A pure paired-only counterpart uses a permutation U exchanging the first two coordinates and fixing the third; all cross-defects vanish. The attached exact rational replay verifies these operator values and the signed-permutation control, not the full Gaussian entropy determinant.

## 4. Research implication
This supplies a concrete alternative to treating memory, entropy, SymTFT-style boundary composition and quantum operation as separate workstreams. The common quantity is a projected return operator; its inter-party blocks decide whether individual pair carriers can suffice. The recent non-Abelian fusion result, global gluing obstruction and Integration 35's higher-moment requirements still concern different contracts. They cannot simply be substituted into this theorem, but they can now test whether their actual declared operators have this cross-return structure. L2/L3's full geometry and motion variables still need their own dynamical measurement construction; no scalar L2/L3 identity is claimed.

General block-decomposition and F09 algebra are written mathematical proofs; core74-cross-return.py checks exact finite examples. The Gaussian inequality is attributed to the user's manuscript; no independent verification of its full determinant proof or topological Chern-number theorem is claimed. The comparison-only result does not establish hardware or a new prior-art priority. Source historical F09 compression defect: D=PT(I−P)TP; recent Core LXXI/LXXII give charge-compatible finite return. Contemporary Gaussian source 2dab8d6e0cba34e5a345bbfcb07e30819332f842.
