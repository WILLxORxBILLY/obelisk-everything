## F7. Fusion

Fusion is pointwise disagreement: `p + q = [p,q]`. Immediately\
`p + 0 = p`, `p + p = 0`, `p + q = q + p`, `(p + q) + r = p + (q + r)`.\
The generated profiles form a binary vector space

$V = \operatorname{span}_{\mathbb F_2}\{D(a,-) : a \in U\},\qquad |V| = 2^r \text{ at finite rank } r.$

**Status.** Fusion is a name for `other` (D2), not a new operation; the laws are D2's. Discharges the D6 row "Fusion". `0 ∈ V` is supplied by F6, and V is exactly the set of meanings of F4 queries.

**Verified (session cell 11, 3000 random D, |U| ≤ 7):** `|V| = 2^rank(D)` in every case.

**Refinement.** By F2, D is alternating, so r is always **even** and ≥ 2: `|V| ∈ {4, 16, 64, …}`. F5 is the r = 2 case seen on one frame.

**Assumption to state.** "Finite rank" is not implied by F1–F2; it follows from finite U (OF.2) or must be assumed.

