# What forces the half at Γ?

[Interactive calculation](instrument.html) · [Lean proof](Probe.lean) · [Kernel log](lean.log) · [Native search](derive.py) · [Receipts](native/) · [Previous factorization study](../factor-01a2913b/Report.md)

**The two fields admit a construction of the half law without Ising. Whether every encounter must realize it depends on a precise symmetry of the outgoing test.** For a genuine boundary element N and an interior element J, the two orders of composition determine a split. If a further, distinct unordered binary test depends only on the two input forms and respects their common relabelings, it has half overlap with that split. Merely producing an interior cross leaves a continuous family of possible overlaps.

The boundary element N below is a square-zero operator. The letter N here carries no fusion label.

## 1. What enters from Obelisk

The locked [Primitives](../../obelisk-v7/core/Obelisk/Primitives.lean) define two fields, Γ and cell admissibility. These predicates do not choose linear operators or a rule for the outgoing test. In fact the two setpoint maps R and V satisfy RVR = R and VRV = V under ordinary function composition, since each fixes the image of the other. Equating these maps with the projectors would fail.

Use the existing [exterior excitation](../../obelisk-v7/core/Obelisk/ExteriorField.lean) and [traceless form](../../obelisk-v7/core/ObeliskV6/Forms/Traceless.lean) reading. This is the declared two-component algebraic input. For a traceless T write T² = σ(T) I. Its form is f_T(w) = [w,Tw], with the alternating bracket of ports. The [join](../../obelisk-v7/core/ObeliskV6/Bridges/ExcitationJoin.lean) identifies the form of an excitation with f_T, its norm with −4σ(T), and the [cross](../../obelisk-v7/core/Obelisk/SharedPorts.lean) with −2 f_[T,U]. Brackets of operators denote commutators. The bracket of two port vectors is their determinant.

A nonzero port p repeated twice gives a boundary form [p,w]². Its operator N is nonzero with N² = 0. Every nonzero square-zero matrix here has image equal to kernel, a single line. An interior J has σ(J) = j < 0 and no fixed port. One may obtain J from any linked exterior pair by the guarded trichotomy. The contact can therefore use one repeated actual port from that pair. The assertion is conditional on a contact occurring. No global clock, evolution law, spatial frame, distance, scalar product, probability or fusion rule enters. The coordinate join to Γ₀ in [Distinctions](../../obelisk-v7/core/Obelisk/Distinctions.lean) still has its declared height and radius hypotheses. A zero matrix cannot stand in for a port.

## 2. The two orders at one contact

Put t = tr(NJ). Traceless multiplication gives NJ + JN = t I. If t were zero, J would carry ker N into itself. That is impossible in the interior. For N from (p,p) the same argument reads t = −[p,Jp] ≠ 0.

Normalize L = J/t. Then

    N² = 0,                 NL + LN = I.
    P = NL,                 R = LN = I − P.

P and R are complementary idempotents, since NLN = N. P selects the original port along its image under J. Both orders matter. These two projectors have zero mutual sandwich. The half arises at the next operation.

**Question.** Which square-zero return M gives exactly the two observed compositions NM = P and MN = R?

**Answer.** M = LNL. Indeed NL² = L²N follows by expanding NL + LN = I on each side with L. Thus M² = LN L² NL = 0. The two product identities follow by NLN = N. Conversely every such return satisfies

    M = M(P + R) = M P = (MN)L = R L = LNL,

since MR = M²N = 0. This proves uniqueness against every allowed expression, independent of word length. The return is a derived operator. Requiring the boundary to use this return is an operational choice.

This proof works in any unital associative algebra with N² = 0 and NL + LN = I. No dimension or sign assumption remains at this stage. Even t need not start out scalar if NJ + JN is a commuting unit. In the two-component reading the exact necessary and sufficient test for normalization by a scalar multiple of J is t ≠ 0. Interiority suffices and is stronger than necessary.

## 3. Where the number 2 comes from

In characteristic different from two, the two directed operations give the involution B = N + M. Its square is NM + MN = I. It exchanges P and R, so PBP = RBR = 0. Require a nonconstant idempotent readout of B alone. Every polynomial in B reduces to xI + yB. Equating its square to itself gives

    x² + y² = x,             2xy = y.

Here I and B are independent because B exchanges the two nonzero summands. Hence y ≠ 0 forces x = 1/2 and y = ±1/2. The sign only chooses a member of a complementary pair. Thus

    Q = (I ± B)/2,             PQP = P/2,              QPQ = Q/2.

The last identity follows from BPB = R and PB + BP = B. In particular the coefficient was fixed by idempotence. The formulas require 2 invertible over a field. No inner product makes an idempotent orthogonal by definition.

There is a converse independent of dimension. Write A = 2P − I and B = 2Q − I. The two equalities PQP = P/2 and RQR = R/2 say the diagonal blocks of B vanish. Exactly then ABA = −B, and N = PBR, M = RBP satisfy N² = M² = 0, NM = P, MN = R. This recovers the two directed operations from the two tests. A single upper sandwich suffices for traceless B in dimension two. In larger dimensions the other block must be checked.

**In the port reading** the construction simplifies to

    A = [N,J]/t,             M = JNJ/t² = J/t − jN/t²,
    B = (1 − j/t²)N + J/t.

The identity for M follows by multiplying NJ + JN = tI by J. These formulas define the same P and Q as above. See the Lean declarations transverse, first_spec, contraction, complete_spec, no_root and boundary_contact. The abstract associative proof and word minimality are written arguments. The rational traceless formulas are kernel checked.

## 4. Does the interaction have to choose this response?

There is a weaker sufficient requirement than specifying M or the formula for B. It is also necessary for the half law on a fresh test.

Both input forms have an exact common symmetry. The derived A satisfies A² = I, det A = −1, ANA = −N and AJA = −J. Consequently

    f_N(Aw) = f_N(w),             f_J(Aw) = f_J(w).

The determinant sign cancels the operator sign. This preserves the actual two forms, including their values. With only the forms as inputs, a deterministic rule equivariant under all invertible relabelings must respect this symmetry. In particular any single unordered output pair must be preserved as a set. On a traceless representative B the condition is ABA proportional to B. For an involution B the multiplier can only be ±1.

* If the sign is positive, B commutes with A and is diagonal on A’s two lines. The only traceless binary choices are ±A, which repeat the original split.
* If the output is a distinct split, the sign is negative. Then B interchanges the two lines and the half law follows in both orders.

Conversely, for a distinct traceless binary test, the half law implies this setwise invariance. Lean checks contact_symmetry, natural_iff and contact_forces. The general claim about deterministic equivariance is the elementary fact that an automorphism of the input fixes the output of an equivariant function. It is sufficient to impose this one local symmetry. Requiring equivariance of an entire family is stronger. Equivariance of a distribution of answers need not fix each answer. A chosen orientation, a labeled output, an extra excitation or a restriction to positive-determinant relabelings can change the stabilizer. Obelisk’s [response uniqueness](../../obelisk-v7/core/ObeliskV6/Forms/HarmonicResponse.lean) similarly tracks the role of orientation reversal.

**The exact freedom if the symmetry is dropped.** Even fix N, J, P, R and the forward block PBR = N. In the matrix units P, R, N, M every traceless binary test with that block is

    Bₐ = a A + N + (1 − a²) M,          PQₐP = (1 + a)P/2.

Indeed the diagonal blocks are a and −a, and squaring fixes the reverse coefficient. This one parameter describes the entire family with the fixed forward block. The response preserves the symmetry precisely at a = 0. The return M alone has no diagonal component. Reusing the forward block while permitting a diagonal response does not suffice. Positive and negative a give different ordered coefficients. For |a| < 1 the cross is interior. The order bound does not determine a.

## 5. A direct observable at Γ for an existing pair

Let A² = B² = I be traceless and put K = [A,B], u = tr(AB). Then

    PQP = (2 + u) P / 4,          K² = (u² − 4) I,
    [A,K] = 4B − 2u A.

Thus the original second test equals the one returned by crossing back, with [A,K] = 4B, exactly at half. For a linked pair the direction alone suffices in that last comparison because A and B are independent. For any port vector w,

    2 [ABw, BAw] = −u [w,Kw].

To see this, substitute 2AB = uI + K and 2BA = uI − K. Since K is interior, the factor [w,Kw] cannot vanish for nonzero w. Therefore **one agreement of the response directions in opposite orders forces agreement on all ports and forces half**. At half the vectors have opposite signs. Comparing vectors for equality would give the wrong detector. Linkage is essential for this all-port statement. In the shared-port regime a common fixed port can give a false positive.

For fixed ports p,q of A and r,s of B, the same test says that A sends r to s. In the basis p,q, write r = (x,y), s = (z,w). The swap criterion is xw + yz = 0, equivalently [p,r][q,s] + [p,s][q,r] = 0. This is exactly [Distinctions.Harmonic](../../obelisk-v7/core/Obelisk/Distinctions.lean). The dual exchange follows. A directly supplied abstract ternary exchange is a different input from the realization by linear forms.

## 6. The exact collision

For positive rational z take the actual excitation representatives

    E = ((1,0),(0,2)),          F_z = ((1,z),(−1,1/z)).
    A = elt E = diag(1,−1),    T_z = elt F_z = [[x,1],[1,−x]],
    x = (1/z − z)/2,            B_z = 2 T_z / (z + 1/z).

All are linked. Every raw [A,T_z] is the identical matrix [[0,2],[−2,0]], so the full unnormalized cross form agrees on every direction. The response is λ = 1/(1+z²). At z = 1, 1/2, 2 it equals 1/2, 4/5, 1/5. The collision holds even with E and its boundary port fixed. For arbitrary positive real z it ranges through (0,1). This varies the supplied second excitation. If all four ports are retained their brackets already compute λ.

**Scope of the minimum repair.** With just E and the raw cross available, no decoder can answer “is it half?” on all admissible encounters. The collision proves the lower bound. One Boolean observation of the two response orders at any nonzero port attains it. If instead the normalized commutator K is available with scale, its square alone decides half by K² = −4I. The sign of u still matters for the ordered coefficient. The Boolean detector cannot recover every λ. Lean checks collision, same_cross, impossible, minimal and wire_test. The native compiler independently recovers the minimum.

## 7. When must the generated pair reproduce the very same interior?

For the unique return of section 2 the exact additional equation is

    [A,B] proportional to J    iff    t² = −j.

Indeed tr(JB) = t + j/t. Both A and B are traceless with square one and anticommute. Their common trace-orthogonal line is spanned by [A,B]. With the displayed condition the actual cross is −2J/t. See match_scale and returns in Lean.

Scaling N by c leaves P unchanged, takes M to M/c and changes B to cN + M/c. This is why a bare port direction cannot be silently promoted to a specific amplitude. If only the interior direction and first test are kept and the same interior must return, the only possible second line is [A,J]. Its square is −4j I. It admits a normalized binary test over the ground field precisely when −j is a square there. Over the reals it always does. Over the rationals take J = [[0,−2],[1,0]], N = [[0,1],[0,0]]. The construction gives half exactly, while recovering the original interior line would require a rational square root of two. This condition concerns reuse of that line alone.

## 8. Consequence for the previous fusion calculation

The two half identities now have an independent derivation. The algebra generated by P, R, N and M is the full two-by-two matrix algebra on this contact. Over a field containing √2 the rescaled e = √2P and f = √2Q satisfy e² = √2e, f² = √2f, efe = e and fef = f. This recovers the local Temperley–Lieb relations used in the [previous study](../factor-01a2913b/Report.md). It does not construct a full fusion category, select a braiding or identify these operators with particular physical fusion channels. The remaining physical question is whether a contact emits a single distinct unordered test that retains the common symmetry, and whether the interior line must be recovered by that test. The two requirements now have independent observables.

[Verification and scope](Evidence.md)
