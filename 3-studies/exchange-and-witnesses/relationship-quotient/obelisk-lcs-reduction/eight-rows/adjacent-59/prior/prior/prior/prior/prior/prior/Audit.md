# Character Block Theorem audit

**Claim and verdict — proved as written.** This is a self-review of the conditional Character Block Theorem in [the previous study](prior/Fourier.md), SHA-256 `0ac5a55ea86205402a308c20603b5d2f8a92d9363c3b6a881ddf8735caead875`. It does not certify the present new proof independently.

For finite-dimensional complex Hermitian involutions in the reduced split exterior system, suppose V has scalar exchange signs on active tags, has the same signs on their flips and fixes each G and G′. Then some nonzero invariant core sector supports an exterior replacement signed against all totals, without an increase of dimension. Arbitrary heavy sectors and hole cycles are permitted.

## Dependency graph

The pentagram exchanges give commuting involutive conjugation maps on matrices, even when two implementing involutions anticommute. The two-component expansion makes every conjugated tag either the tag or its common flip. The supplied signs on both give the intertwining equations for every conjugate of V. Conditional projection then retains a nonzero Hermitian intertwiner T. Scalar exchanges imply that T² commutes with the tested generators and the totals. The empty tags are products of totals and G's. A positive eigenspace of T² gives the sector on which normalization is legal. The c product recovers the other exterior factor.

| Obligation | Self-review | Reason |
|---|---|---|
| Conjugation signs | Passed | Central minus signs cancel between the two sides of conjugation. |
| Nonzero projection | Passed | At each step the sum of the two components is the preceding nonzero operator. The projections commute. |
| Fixed signs under conjugation | Passed under the explicit hypotheses | Every possible substituted value has the same sign by the hypothesis, including G′. |
| Simultaneous restriction | Passed | T is Hermitian, so T² has a strictly positive eigenvalue and commutes with the full core. Exterior operators are rebuilt. |
| Necessity in the input representation | Out of scope for the conditional lemma | [stress.py](stress.py) refutes the stronger implication on a specific admissible system. |
| Conversion from signed to Pauli | Separate dependency | The earlier signed-factor proof is used as a written input, without an independent referee verdict here. |

The sensitive point is the order of operations. A chosen Fourier coefficient can be singular. Discarding its kernel first would require an invariance argument. Squaring after projection supplies exactly that argument. Conversely, having only the unflipped equations does not justify substituting the conjugated generators. The new proof of existence is separate, in [Transport](Transport.md), [Start](Start.md), [Holes](Holes.md) and [Triangle](Triangle.md).

## Checks on the new proof

* The mask reduction is existential. It keeps the empty and c-only tags together at a hole. It never fixes an unmarked heavy sign before the exterior action is controlled.
* At a leaf, restricting to an eigenvalue of M before checking each incident G would be unjustified. The construction keeps M, with the same M controlling both private flips. Their product has scalar sign.
* In the triangle branch an arbitrary pairing between the labels for V and X is insufficient. Their pairing must be one. The Last Anticommutation Theorem supplies a free coordinate adjustment or a multiplicity lower bound on every occupied space. The adjustment on heavy entries of σ is made only after verifying both affected star relations.
* The finite list tests in [verify.py](verify.py) certify sufficiency of particular direct assignments. The 42 negative direct tests are not infeasibility results for the system. [independent.py](independent.py) checks the 5,092 assignments and recomputes all 42 failures, plus the phase action on basis vectors of five examples. The programs share the input labels. This is a second implementation, not an independent human or model review.
* The exact missing step for a fully formal result is the lift from the operator hypotheses to the finite case gates and the construction of invariant sectors, spectral corrections and dimension bounds. The Lean ledger covers selected algebra and checks. The first further review should examine the reverse projection at a leaf and the triangle's final pairing constraint.
