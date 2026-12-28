# Binary × sign

Take binary exchange X and the conditional sign Z on two positions. The sign is positive at one position and negative at the other. The [one-exchange construction](../../one-law/README.md) supplies these actions. A constant sign would commute with exchange and would fail the construction.

    X² = Z² = I,     XZ = −ZX.
    J = XZ,          J² = −I.
    Y = iJ,          Y² = I.

The real product J is a quarter turn. In the [complex chart](../../../obelisk-v6/core/ObeliskV6/Forms/ComplexChange.lean), J and Y have the same eigenlines. The scalar i turns eigenvalues ±i into real signs. No third independent matrix generator is needed. The complex scalar convention is explicit.

## Where entropy enters

Form A(v) = v₁X + v₂Y + v₃Z for real coefficients. Multiplying and collecting the two orders gives

    A(v) A(w) + A(w) A(v) = 2(v · w) I.

This recovers the dot product in the scalar part of the algebra. The [pooled comparison](README.md) has one bit exactly when the left side vanishes. Thus anticommutation detects the balance without evaluating a logarithm.

For a unit preparation put A = A(v), so A² = I. Conjugation by A fixes A. For B = A(w) it takes B to −B precisely at anticommutation. Any binary response unchanged by this conjugation and complemented by reversal must tie there.

The [earlier crossed pair](../tie/README.md) is a concrete instance. Conjugation by A acts on test directions as w ↦ 2(v · w)v − w. At v = (2,1,−2)/3 it sends the first axis to (−1,4,−8)/9. This lies outside the old signed permutations of axes. Those finite symmetries allowed a 7/12 response. The new covariance excludes that response. The existence of the conjugation is algebraic. Invariance of the actual detector under it is an operational premise.

For unit directions even the response (1+(v · w)³)/2 respects this conjugation and complementation, and is certain on its own direction. At overlap 1/2 it predicts 9/16 versus 3/4 for the linear bias law. Thus the stated symmetry does not encode the entire Born rule. This example concerns the symmetry premises alone, without imposing the previous full axis calibration.

[Lean proof](Algebra.lean) · [Verification](algebra.log). Run bash check.sh Algebra after building the local dependencies and Inverse.lean.
