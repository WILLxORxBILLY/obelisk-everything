# When future participation determines geometry

[Exact echo plot](View.html) · [Core receipts](check.log) · [language program](Exchange.obl) · [generated certificate](Exchange.lean) · [algebra](Metric.lean)

## What is being recovered?

[Recovery.lean](../../obelisk-v7/core/Obelisk/Recovery.lean#L7) and [Word.exact](../word-memory-01a288cc/Word.lean#L9) characterize exact decoding by constancy on record fibres. [UnifiedDots](../fundamental-9d56c052/lean/UnifiedDots.lean#L288) concerns composition of records. [OneCharge](../charge-recovery/OneCharge.md#L38) constructs a metric once the state body has affine symmetries. [The previous sign proof](../sign-29078/Read.md) starts with geometry on coherent signals. The following gives a condition for crossing the first gap and a separate test for the second.

Use a common menu of finite future words w and bounded scalar readings t, with the empty word allowed. Assume the actions can always be repeated. Encode h by the actual answers r(h)[w,t] after w. Equality means indistinguishability under all future participation. The analysis is relative to the specified numerical readings and their resolution. Take X to be these profiles, V the real span of X−X, and assume finite dimension. Complex readings can be split into real and imaginary parts.

Prefixing a word by a induces A r[w,t] = r[aw,t]. This is linear on functions even if the history update is nonlinear. Define

    δ(x,y) = sup over w,t of |x[w,t] − y[w,t]|.

Prefixing restricts the available readings, so δ never increases. No angles enter. Assume X closed in this distance, or include its limiting profiles in the participation requirement. Boundedness and finite rank make X compact.

## Exact criterion

The following are equivalent for this one menu and all its elementary actions.

1. For every a and every distinct x,y in X, δ(Aⁿx,Aⁿy) does not tend to zero.
2. Each action maps X onto X.
3. Every action preserves δ on X.
4. There is one positive inner product on V preserved by every action.

**1 implies 2.** Fix A and x. Choose a converging subsequence A^(n_j)x with gaps kⱼ = nⱼ₊₁ − nⱼ ≥ 1. Pass to a further subsequence of the pairs so that A^(k_j)x tends to y in AX, which is compact. By nonexpansion,

    δ(A^(n_j)x,A^(n_j)y) ≤ δ(A^(n_j)x,A^(n_{j+1})x) + δ(A^(k_j)x,y) → 0.

The distance is nonincreasing, so x=y by 1. Thus x belongs to AX. This argument needs no finite rank beyond compactness and uses only pairs of preparations. There is no assumed decoder, rate, reverse action, mixture operation or common lower bound.

**2 implies 3 and 4.** On V the map is onto by spanning. The unit ball B of the supremum norm obeys AB ⊆ B. The compact convex hull K of X−X has positive volume in V and AK=K. Hence |det A|=1. Equal volume gives AB=B, proving 3. Write Σ for the normalized integral of vvᵀ over K in any coordinates. It is positive definite and change of variables gives AΣAᵀ=Σ for every generator. G=Σ⁻¹ works simultaneously. Dimension zero is vacuous. This use of volume is a proof construction. No physical distribution over preparations is required.

**3 implies 1** immediately. **4 implies 1** by equivalence of norms on V. For complex-linear actions replace the real form g by g(x,y)+g(ix,iy) and use its compatible Hermitian form. Complex structure itself is extra.

**Consequence.** One repeated action at a time suffices to establish preservation for arbitrary switching sequences. The proof also gives arbitrarily accurate simultaneous undo by forward repetitions of a generator. Take a converging subsequence of its powers in the compact G-orthogonal group. Differences of exponents yield powers approaching identity, then reduce each exponent by one to approximate the inverse. A decoder allowed to use these continuations recovers all profile readings uniformly. If the original system already implements an exact undo in its own menu, 2 follows directly.

## Sharp failures

* x ↦ x/2 on [−1,1], with the present value readable, preserves exact distinctions after every finite word. Multiplication by 2ⁿ recovers the input on the attained range. Its entire profile is x times (1,1/2,1/4,…). No positive quadratic form on that line is invariant. The decoder's gain is unbounded in n.
* With a finite reading alphabet and finite rank, finitely many coordinate evaluations separate the profiles (select a basis of the restricted evaluation functionals on V). X is then finite. Exact injectivity on profiles suffices. A finite example cannot settle the continuous case.
* Dropping closedness matters. Take only the forward orbit of (1,0,1) under an irrational turn in the first two coordinates and halving in the third. Read all three. Every pair keeps a positive planar separation visible in at least one coordinate, yet the span of differences contains the contracting vertical direction. The closure includes the whole unit circle at height zero, so its differences span the plane, and the original point supplies the third direction. Completing the orbit exposes the fading pair.
* An invariant G need not be unique or equal to the original response distance. On a square with coordinate exchanges and sign flips the response distance can be the maximum coordinate difference, which fails the parallelogram identity. No claim of intrinsically Euclidean probabilities follows.

## From shared geometry to the previous two histories

A real example with no fading is M = [[1,1],[−2,−1]]. It has M² = −I. Take the four-point orbit of (1,0), read both coordinates, and allow all powers. The ordinary squared length alternates 1 and 5. The invariant form [[2,1],[1,1]] has a nonzero cross term. The old hub ratio ad/(bc) is +1/2. Thus even perfect cyclic participation leaves a gap.

One sufficient operational bridge is to run two lanes in parallel and permit a reversible exchange of their data at one port. On the lane difference (x,y) this is D(x,y)=(x,−y) by subtraction. Exchanging the other port multiplies D by a global minus, which cancels in the experiment below. Require a bounded joint realization spanning the difference signals, with the actual operations descending to these coordinates and separating readings. No independent unlimited preparation budget for the two lanes is presumed. A joint budget given by the sum of the two weighted squared lengths ≤ 1 realizes the weighted example below.

If the criterion holds on these signals for the enlarged menu, D preserves the same G. A fixed vector and a reversed vector have zero pairing because it equals its own negative. Exchanges separating every pair of positions therefore give exactly the position orthogonality used in the [3 × 5 argument](../sign-29078/Read.md). Two parents with a unique common child now have orthogonal arriving ranges by preservation. At two dimensions per position these are lines. At a fully mixing hub with positive output weights u,v, orthogonal inputs imply

    u a conj(b) + v c conj(d) = 0
    u ad conj(bc) = −v |cd|².

For incoming U, the two orders U³V⁵V and V⁵U³V contribute z acd and z cbc with the same nonzero remaining factor z. Their ratio is negative. Ending both orders in U instead yields equal products. Exact cancellation in V additionally needs equal magnitudes. A metric on response probabilities alone does not identify amplitudes with this linear signal space. The bridge requires that identification or an independent linear realization of the participating ports.

## An exact local test that bypasses geometry

For any invertible real or complex 2 × 2 M with all entries nonzero, apply M, exchange, undo M, exchange. The comparison on differences is

    E = D M⁻¹ D M = [[ad+bc, 2bd],[2ac, ad+bc]] / (ad−bc).
    det E = 1,    t = trace E = 2(ad+bc)/(ad−bc).

Then Eⁿ stays bounded on a spanning family of inputs under separating linear readings **if and only if** ad/(bc) is strictly negative real. Indeed such readings detect boundedness of the matrix in finite dimension. Bounded powers force both eigenvalues to have modulus one by their product. They are reciprocal, so t is real in [−2,2]. Nonzero entries exclude both endpoints. Conversely real t strictly between the endpoints gives distinct unit roots, hence bounded powers. Solve ad/(bc)=(t+2)/(t−2). The test uses no inner product. For a physically repeatable bounded exchange and undo this forces the sign. Under the shared metric criterion approximate undo by forward powers also suffices, since every finite echo power is a limit of allowed words bounded on the same spanning preparations.

The positive example has t=−6. The weighted example [[3,8],[2,−3]]/5 preserves diag(1,4) and has t=−14/25. The latter also shows why the sign alone does not give cancellation. The local test determines the ratio's sign even if the full menu has no common metric. Multiplying M by 2 leaves E unchanged.

## Verification

Run bash replay.sh here. Core multiplies rational operators, checks inverses and replays each result against its digest. Python tests the trace interval from the proof. The .obl model checks the finite truth table, including each omitted sign. The minimum of four is for individual sign probes, the minimum of one allows the boundedness bit itself. Neither is a general measurement lower bound. Metric.lean verifies the displayed algebraic steps. The compactness and spectral arguments above are mathematical proofs in prose.

[Futures.obl](Futures.obl) checks both bits of the four-state orbit after rotation. Its separate halving example uses four scalar inputs after six steps. An external exact sign decoder works while a fixed positive threshold of 1/32 loses the distinction. The sign decoder is outside the continuous scalar menu. Adding it to the menu changes the profile space.
