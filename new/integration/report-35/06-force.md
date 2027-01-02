# 35.6 · One three-color question repairs the certificate

## What is forced

The 112 positions of the proof cannot be processed using only their two-color restrictions. There are exactly two ambiguous pairs. One binary comparison on the three colors $A,B,E$ repairs both. This is a least repair in the stated comparison menu. The bit is used to index the proof calculation. No sender or receiver gets an additional signal.

## What is supplied

We apply the [historical algorithm §4.1](inputs/Algorithm4.1.md), [dictionary](inputs/Dictionary.md) and [D1–D7, F1–F22 register](inputs/spec). The starting experiment is the ten-case source of [Report 31](../report-31/01-source.md). F8 comparison of charged directions and F18 turns enter in the mandatory [Cartesian test reduction](../report-34/01-reduction.md). F12 now fixes a second finite problem inside the proof. The colored pairings are mathematical indices. They are not a new native primitive.

* **Cases.** Use the canonical 112 addresses of §35.2, with each of the four matchings regarded as a fixed-point-free involution on six ends.
* **Readings.** For an unordered pair of colors use its orbit under independent permutations of the ket and bra triples, adjoint and exchange of the two colors. Keep the $AB$ and $EQ$ readings, and the unordered pair of profiles $(AE,AQ)$ and $(BE,BQ)$. This preserves which two comparisons belong to the same input slot. It forgets how the matching maps align across colors.
* **Target.** The joint list of 21 integer coefficients in the 19 by 14 certificate before weighting. There are 111 distinct lists. Relabel them by first occurrence for exact covers and force tests.
* **Allowed repair.** A binary question follows an ordered sequence of colors, asking whether any initial end returns to itself, including the test with input slots exchanged. Minimize the number of additional binary readings, then the length of a word supplying one. All answers are deterministic. The required substitution is equality of the coefficient list, so usefulness must persist for every later choice of weights.

## Minimum repair and proof

[Generation](force.py) forms all the pair readings and tests them on the actual coefficient list. They give 110 distinct signatures. With zero-based addresses the only collisions are as follows. The third comparison is indexed by 2.

| Addresses | Third coefficient | Number of fixed ends after $A,B,E$ |
|---|---|---|
| 25 and 31 | $249704$ and $0$ | 2 and 0 |
| 27 and 30 | $0$ and $-3745560$ | 2 and 0 |

In the first pair the ordered walk starting at 3 is $3,2,0,3$ versus $3,2,1,4$. Any reading computed solely from the old record still identifies these two addresses. The repair is the bit “there exists a fixed end after $A,B,E$”. The exchange does not change the count here because reversing a product of involutions inverts it and cyclic permutation conjugates it. All words of lengths one and two fail by the same two-color restriction or direct enumeration. The first passing word in increasing length then lexicographic order is $A,B,E$. The new record has 112 distinct values. This is one more Boolean reading and has minimum length three. The computation proves a property about the coefficient register. It does not claim an optimal gate count for the polynomial proofs.

[JointLoops.obl](JointLoops.obl) tests each of the seven binary target bits before and after the repair, and forces every repaired bit separately in all four formerly ambiguous cases. [Corner.obl](Corner.obl) returns to the six volume-compatible ranks at $Q=19$. Let the two readings report failure of the exterior and six-degree tests respectively. Other of the readings is identically one and change is identically zero. Each individual reading varies. This uses the separate positive witness at rank 15, with padding in larger ambient retained spaces, to avoid attributing an unproved rejection to the polynomial test. Here the exact native work includes one other and one change. These finite truth values depend on the preceding mathematics. The language does not certify group theory, spectral transport or semidefinite positivity by itself.

## Next irreducible reduction

The pairwise collision is an adversary against any attempt to form this dual comparison from the pairwise orbits alone. For a fourth-moment extension the address problem has to be tested afresh. The three-color repair is proved sufficient only for the register just described.
