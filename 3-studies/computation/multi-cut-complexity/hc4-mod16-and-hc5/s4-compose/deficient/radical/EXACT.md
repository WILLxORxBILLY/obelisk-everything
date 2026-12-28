# Simultaneous isotropic complements

For any alternating forms on J, split J = K ⊕ Q. In these coordinates write each form as blocks A, B, transpose B, C. A complement is the graph of L from Q to K. Its exact test is simultaneous vanishing of

    Lᵀ A L + Lᵀ B + Bᵀ L + C.

Every combination with A zero gives linear equations on the **same** L. If all A vanish these are sufficient. All 566 saved rank-six prefixes fall here and all fail (allsolve.py). The dimension of K can first be reduced by quotienting out its intersection with the joint radical. Every reduced lift lifts back because adding radical vectors changes no equation.

## Handling nonzero A

Choose one nonzero A, split K = W ⊕ K₀ with K₀ its radical and W nonsingular of dimension 2t. Write k = dim K. On Q′ = ker B₀, where B₀ is the K₀ block of B, completing the square gives

    Tᵀ A_W T = S = C + B_Wᵀ A_W⁻¹ B_W,    T = L_W + A_W⁻¹ B_W

with domains restricted to Q′. Enumerate isotropic subspaces Z of W as prospective radicals of im T. Necessarily T sends rad S into Z and induces an isometric embedding of Q′/rad S into Z⊥/Z. Enumerate these embeddings, fixing T modulo Z on Q′. On the at most k−2t remaining columns of Q enumerate L_W modulo Z freely. Each branch fixes L modulo K₀ ⊕ Z. Substitute this lift plus an unknown map into K₀ ⊕ Z in **all** forms by congruence, then recurse. Every solution occurs on a branch by taking its actual image radical. Conversely each returned lift satisfies the original equations by substitution. The free dimension drops by at least t. The subspace and embedding choices cost 2^O(t²) and extra columns cost 2^O(tk), hence total 2^O(k²) times polynomial in input size. solve.py tested 675 controls, 452 positive.

## The lost bit

Stricter.lean checks two triples of alternating forms on five bits with K the first two coordinates. All seven full and local ranks agree and the stack ranks are (5,3,2) on both. The 64 graph lifts yield opposite existence answers. The bad linear system has coefficient and augmented ranks 6 and 7, the good one 6 and 6 (stricter.py). A single row test recovers feasibility on that two-element domain and zero bits fail. This strictness example is abstract. It establishes no circuit realization. The general derivation is written mathematics, the fixture replay is computational and only the finite comparison in Stricter.lean is kernel checked.

For symmetric forms in characteristic two that may be nonalternating, take the common kernel D of their linear diagonal functions x ↦ Rᵢ(x,x). Require D + K = J and solve in D with local subspace D ∩ K. Indeed every feasible lift lies in D and D/(D ∩ K) identifies with J/K under this condition. The restricted forms are alternating by construction.
