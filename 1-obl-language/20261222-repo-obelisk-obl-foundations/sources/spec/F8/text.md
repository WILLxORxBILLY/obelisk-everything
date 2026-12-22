## F8. Comparison between generated queries

Extend D bilinearly through both arguments:

$B\Big(\sum_i r(a_i), \sum_j r(b_j)\Big) = \bigoplus_{i,j} D(a_i, b_j)$

On the elementary four-charge plane (coordinates in the basis A, B of F5): `B(u,v) = u1·v2 ⊕ u2·v1`.

| ​       | is | isn't | both | neither |
| ------- | -- | ----- | ---- | ------- |
| is      | 0  | 1     | 1    | 0       |
| isn't   | 1  | 0     | 1    | 0       |
| both    | 1  | 1     | 0    | 0       |
| neither | 0  | 0     | 0    | 0       |

Neutrality, fusion, the charge plane and its comparison algebra emerge without independent constructors. Discharges the D6 row "Pairing".

**Verified (session cell 17, 1323 random D with a positive pair, |U| ≤ 6)**

- _Well defined:_ B depends only on the profiles, not on which anchor sums produced them. Short proof: with anchor vectors s, t, `B = sᵀDt`, and `sᵀD` is the profile of the first argument.
- _Alternating:_ `B(u,u) = 0` (self-silence lifts to all of V).
- _Non-degenerate on V:_ every nonzero profile pairs to 1 with some profile. Proof: `B(u, r(x)) = u(x)`, so pairing with a generator _is_ evaluation at probe x.
- The table above is reproduced exactly from the formula.

**Consequence.** (V, B) is a symplectic space over GF(2) of even dimension r (F7). The four-charge plane is its r = 2 building block.

**Quantum reading (background knowledge, not yet source-checked; strengthens OF.3).** The table is exactly the commutation table of single-qubit Paulis with is ↦ X, isn't ↦ Z, both ↦ Y, neither ↦ I (1 = anticommute). Fusion = Pauli multiplication up to phase.

***

