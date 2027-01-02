# Separating the wall and reflection costs after value and slope

**Theorem.** On the actual passive grid n=2^a≥4 put N=n(n+1), f=n(n−1) and d=2n. The following test computes an integer r from slow panels alone. It uses at most 3n−2 columns and O(n log n) rows over a ring of precision 2a+6 bits. Then

    dim ker O_{n+1} ≤ 1+r.

In fact the original stack has at least N−1−r Smith factors of valuation **below 3a+6** on ordinary density columns. This gives a rational remaining matrix with at most r rows and one more column, with full row rank equivalent to the line. The bound can be combined with earlier ones by taking the smaller size. At 64 rings r=5, as checked in [the fixture](predictor.json). The [WINDOW](WINDOW.md) value and slope test there has 127 by 128 entries before reduction.

The comparison uses the slow evolution that would result from continuing the depth polynomial. We keep the exact error on all orders including the wall. The high fast determinant of WINDOW cannot simply be used to cancel the low data integrally. The mechanism that made the fast pivots expensive also makes this error test possible.

## 1. The two-step prediction

Use [MIRROR](MIRROR.md) with its S(0), S(n), P(n), W and full-depth V. Denote the exterior output generator 8L by H and the interior generator 4P(n) by G. Define

    U = 4W⁻¹,      A=W G W⁻¹=W P(n) U.

U is integral by MIRROR (2), and A is even since W and P(n) both reduce to the matching sum whose square is zero. Put

    F_j=Σ_{l=0}^{j−1} H^(j−1−l) A^l,    E_j=H^j−F_j H,     F₀=0.
    PRED_j(v,s)=E_j v + F_j s.

The coefficients at j≥2 are even, divisible by 2^(j−1). A record of the form H^j u + S(n) G^j z is exactly predicted by its value and slope. Indeed subtracting H times its preceding term gives 4n W G^l z at step l+1 by MIRROR, so these first differences evolve by A. This argument uses no commutativity assumption on H,A.

Use a sign change on the interior state. Write the true slow record in field coordinates v,t as

    PRED_j(v,Hv+t) − T_j t,       T_j=V G^j U/(16n).                       (1)

Here z=U t/(16n) and u=v−S(n)z. This follows from S(n)+S_I=V. All coordinates are applied only in the proof to the given state space. Neither the predictor nor a second clock is added to the experiment.

## 2. A small matrix of errors

Let J reverse the bins, R be the projection subtracting the total in the last bin and D the n by n−1 matrix with columns e_{i+1}−e_i. Keep the entire slope, including its redundant component. For each high order j=2,…,n+1 form

    B_j = [ (R E_j−J R E_j J) D , (R F_j−J R F_j J) D ],
    C_j = R (T_j−E_j T₀−F_j T₁),          C₁=T₁−H T₀.

Use the rectangular integral matrix

    Z = 16n · stack( [0,C₁], [B₂,C₂], …, [B_{n+1},C_{n+1}] ).            (2)

Define r as the number of nonzero Smith factors **modulo 64n²**, counting nonunits. This is a rank budget for two separate errors. Each nonzero factor allows one lost pivot regardless of its valuation. Ordinary binary rank would miss both effects.

The B part vanishes from j=a+3 on. For the C part, each 16n T_j is divisible by 4^j, and j≥2a+7 suffices for every scaled block to vanish. All omitted blocks can therefore be removed before computing r. There is a second bound. Let

    q=min{s≥0 : 2s+ceil(s/2) ≥ 2a+6}.

Then r is at most q plus the number of nonzero Smith factors of the vertical stack of the B_j modulo 4n. Indeed by MIRROR (1) every surviving wall term factors through the same q rows r_ringᵀ G^s U for 0≤s<q. Here r_ring is the vector of odd weights. Its product with P(n) is even and P(n)² is even. This gives the claimed cutoff. For the sum bound one may lift each part separately with rank at most its generator count and use subadditivity of rank. We do not have a uniform logarithmic bound on the B part.

## 3. Why the first divided fast minor survives the comparison

Retain the value. Replace slope by slope minus H times value. Replace the high blocks by the high readings minus their predictions from the two original low readings, applying R to the result. The operations preserve rank and are integral. At high orders keep the first n−1 components after R. The omitted components are determined by conservation. Read (1) in these coordinates. The value is a free variable after an invertible shear with the fast data and T₀t. The slope is t plus a fast contribution minus C₁t. The high slow contribution is −C_j t.

For the fast part at each j write the corrected output as

    y_j − R PRED_j(y₀,y₁).

Use this expression on E. On the reflected I sheet only, replace R E_j,R F_j by their conjugates under J. The difference on fast states factors through the two zero-sum low readings of that sheet, hence through B_j using an integral right inverse of D on the zero-sum lattice. The low readings are zero-sum separately on each fast sheet by conservation and invertibility of the fast shift. In the comparison also omit the C terms. The column for t is now the identity in the slope block and vanishes on the high blocks.

The resulting square high fast map still has at least f−1 Smith factors of valuation ≤a+1. Here the justification for reusing [FOLD](FOLD.md) matters. Work on fast inputs shifted by C² so the high window starts at binary time zero. This is an integral change of basis. The negative shifts needed in the predictor exist on the fast summand. At formal reflection parameter zero the two corrected fast maps are exact reversals of each other. The correction is even, so the binary kernel is unchanged, and the symmetric image still has at most n(m−1) coordinates for m=n/2. As in FOLD §1 the whole m-dimensional kernel therefore lifts exactly at formal reflection. When the second sheet parameter changes to 2n, its negative shifts and fast graph agree modulo 2n with their parameter-zero values by integral inversion. Thus the even prediction coefficients contribute zero after differencing, dividing by 2n and reducing. The remaining first variation is exactly FOLD (4) in the same binary quotient. It has rank m−1. This proves the claim even though the modified record need not itself be a sequence of consecutive powers of a single sensor.

## 4. Return to the actual stack

Use this elementary observation over the integers at two. For a matrix M count the nonzero Smith factors modulo 2^b. This equals the minimum rank over the field among integral lifts of its residue matrix, by Smith reduction and the vanishing of all later factors. More explicitly, diagonal truncation gives such a lift, and any lift of smaller rank would itself have fewer nonzero Smith factors in residue. This count can never drop by more than k under a perturbation congruent to an integral matrix of field rank k.

Scale the entire transformed comparison by 16n. Its value and slope pivots and the f−1 fast pivots all survive modulo 64n², since 16n times 2n is strictly below that modulus. The true transformed matrix differs by a product of (2) and an integral coordinate map, up to signs and unused value rows. The observation gives at least N−1−r surviving factors at this precision. The shear making the value free may use denominators. Its size in the original coordinates must still be charged.

Specifically take the actual value as independent variable, so the continued value v in (1) equals the desired value minus the fast value plus T₀t. Interior endpoints cost at most 16n and exterior reading coordinates cost at most 16n as well. Converting the latter to ordinary exterior states costs at most another n by [CUTS](CUTS.md). Thus multiplying the input change by 16n² makes it integral. Multiply the transformed matrix of the preceding paragraph by the additional n and increase the modulus by n. All the surviving factors still survive. The result is an integral left and right product of the ordinary stack, so the latter has at least as many surviving factors modulo 64n³. This proves the theorem, including its precision assertion.

For a rational reduction choose N−1−r actual independent rows and matching pivot columns via the finite Smith elimination, reverting any row and column operations or using pivot indices in ordinary elimination by a least-valuation entry. Form the rational Schur complement in the stack with the redundant slope removed. A larger independent selection can be used, including all the high rows by WINDOW and rational basis extension. This leaves at most r by r+1. The dimension count gives no automatic nonvanishing in that last matrix.

## 5. Replay and falsification

[The panel check](predictor.py) deliberately builds no full grid. It computes the two errors in (2) independently of the fast paths. At n=64 the B stack has valuations 5 and 7 below threshold 8. The wall part scaled by 16n has valuations 8,10,14 below threshold 18. Concatenation gives 8,10,14,15,17. This rules out exact commutation at the required precision and also rules out silently dropping the wall. It does not assert that all five defects cause actual losses.

The check computes the exterior generator by cut division using additional digits for n. The inverse section satisfies WU=4I modulo 2^(2a+9), so U is correct through at least 2a+7 digits by MIRROR. The physical wall is independently computed as S(n)+S_I. The continuation uses the polynomial recurrence of MIRROR and the physical I panel uses PERIOD. All operations prior to exact divisions can be reduced modulo the indicated powers of two. At the fixed fixture the largest internal modulus is 2^30 and the reduced products use the low bits of 64-bit integers. The proof itself has no word-size assumption.
