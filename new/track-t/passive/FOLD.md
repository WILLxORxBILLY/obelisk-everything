# A growing nonzero minor at the first broken reflection

**Theorem.** Take the actual passive density generator C, the integral Y and the fast summand over the integers at two as in [JOINT](JOINT.md) and [PRECISION](PRECISION.md). Let n=2^a≥4, m=n/2, K=n−1, f=nK. Consider the square f by f map of orders 2 through n+1 on this summand, using the zero-sum output lattice. Its Smith valuations are

* f−m zeros,
* m−1 copies of **a+1**,
* one value **at least a+2**, possibly infinite.

Equivalently, after all unit pivots, the residual is divisible by 2n, and **after division by 2n a minor of size m−1 is odd**. Before division the minimum valuation of an (f−1)-minor is (a+1)(m−1). The same holds for every consecutive n-block fast window. This proves fast rank at least f−1 with no extra derivative. Previously [DYADIC](DYADIC.md) gave f−m in that window. The first useful precision here grows without bound.

The proof uses the comparison, collision, minimal repair and closure procedure. Compare to an exactly reflected sheet, lift the entire collision there, then allow every first correction on the true geometry. The correction leaves a triangular list of tests. No operation on the evolving host is involved.

**Scope.** This is a minor on the fast restriction. In particular it is *not* a maximal minor of the rational residual for the pooled stack. Section 5 gives the remaining joint test, including the low readings. The odd composite residual of [BOUNDARY](BOUNDARY.md) remains open.

## 1. Why all m directions survive up to 2n

The fast shift is an integral automorphism. Work at times 0,…,K. Use off-diagonal densities as coordinates on each fast graph, possible by the binary split. Reverse both indices on I and negate its state. Its generator and sensing are then the E formulas with

    r_i = 2i+1−h,    face k = 2k−h,    h=2n,

and a reversal J of the output. Indeed dividing both conductance and volume by −1 preserves the generator. Compare to h=0. The entries agree modulo 2n, including the fast graphs. For the latter fact the diagonal rows of C vanish in residue and the off-diagonal restriction with zero diagonals is invertible there. In the equation for an invariant graph diag = B off, B vanishes in residue, and the linearized equation for a correction is right multiplication by the binary path generator. Thus the graph lifts uniquely one digit at a time. Its variation divided by h is zero in residue, since diagonal rates are doubled and the depth rates do not vary.

Write A for the E fast window. At h=0 mirrored inputs (u,u) read (1+J)Au. In the symmetric zero-sum target each order has m−1 coordinates, by using all but one of the first m entries. Hence there are at least m independent mirrored kernel directions. Modulo two the entire kernel has dimension m by DYADIC. Consequently this smaller symmetric map is onto in residue and each binary kernel vector lifts to an exact mirrored kernel vector at h=0 by unit elimination. Using those same off-diagonal coordinates at h=2n proves divisibility on the residual after unit pivots. The first possible obstruction is precisely the variation of the reflected sheet divided by h modulo the whole binary image. Reversing the outputs preserves that image and lets us vary E instead.

## 2. The repair problem in characteristic two

Use the binary polynomials of [BINARY](BINARY.md), with U₋₁=0, Q₋₁=1. Write D for the reflecting difference, X for its action on depth vectors with e₀ as 1 in the ring modulo X^n. Then e_i=Q_i(X), J acts as Q_K, and the ones vector is X^K. Row i has two paths with disjoint nodes and polynomial P_i=Q_i Q_{K−i}. Write Λ(T^j)=c_j for the K common radial sums of the binary kernel at j=0,…,K−1. These prescribe all its rows uniquely.

For arbitrary readings, the identity YT_path=D(Y+radial) prescribes the K radial vectors up to common constants. Each such prescription fixes all initial rows. Matching the initial pooled value is then necessary and sufficient. The discrepancy has zero sum. By DYADIC §2 the freedom from common constants spans exactly the multiples of X^(m+1) modulo X^n (dimension m−1). Hence the complete cokernel test takes the coefficients of X through X^m in the initial discrepancy.

Let v be the E part of the unperturbed binary trajectory, extended by zeros. The derivative of the sensor is its ordinary binary reading, absorbed by a homogeneous correction. The derivative of each existing radial rate is one in residue. Thus the correcting trajectory x on both paths is forced at the next time by D acting radially on v, deleting the diagonal. Its initial value is free. These forced terms describe differentiation only. For zero output the radial sums of x must equal those of v up to common constants through time K−1. Indeed the injected array before deletion has zero depth totals and radial sums D times those of v. Deletion changes no pooled reading in characteristic two, since the two index contributions at the diagonal cancel. Now use the preceding recursion. We may fix the common constants to zero for the cokernel test.

## 3. Evaluate the correction at one path node

Use a splitting field. Consider a unit-sum E mode at row k≥1 with Q_k(λ)=0. Its depth column is

    v(X)=λ Q_k(X)/(λ+X),

by the deleted-site identity. Its entries before k are √λ Q_j(λ), since Q_{k−1}(λ)=√λ and the final entry is λ. To supply unit radial sum at this rate on row k use the mode itself. Its initial pooled discrepancy is X Q_k(X)/(λ+X).

For each existing neighbor i=k±1 let w solve (λ+T_i)w=v on the E path of length i, restricting v to the path. Here T_i denotes this single path. Consecutive Q polynomials have no common node. The sum s of w on either neighbor is

    s=(1+λ)/λ².

In detail, differentiate the entries √λ Q_j(Z) at Z=λ with the prefactor held fixed and add √λ Q_j(λ) Q'_i(λ)/Q_i(λ) to impose the zero end. Summing gives √λ times Q_i times the derivative of U_{i−1}/Q_i. Use Z U_{i−1}=Q_i+Q_{i−1}, Q_{k±1}(λ)=√λ and Q'_k(λ)=λ^(−3/2). For i=k+1 the ratio Q_{i−1}/Q_i has value zero and derivative λ^(−2). For i=k−1 these are λ and 1+λ^(−2), respectively, by recurrence. This gives the same s, also zero at the empty neighbor k=1,i=0.

The depth equation gives (λ+X)w=v+Q_i(X)(1+λs), by total sum at the deleted site. Cancel s times the first K radial moments by a homogeneous row on its two paths. Interpolation as in DYADIC gives the unit-sum correction

    R_i(λ)=Q_i(X) (λ+X P_i(λ)/P_i(X))/(λ+X).

Thus each neighbor contributes w+s R_i. For k<K the two copies of v cancel and Q_{k−1}+Q_{k+1}=X Q_k cancels the supplied radial mode. The discrepancy divided by X is therefore

    Σ_{i=k±1} s P_i(λ) / ((λ+X) Q_{K−i}(X)).                         (1)

For k=K only i=K−1 exists. The reflecting self term drives the mode with time coefficients j λ^(j−1), zero initially. To cancel these sums add R'_K(λ). The leftover from the single neighbor and supplied mode before division by X is X Q_K(X)/(λ+X)², using Q_{K−1}+XQ_K=Q_K modulo X^n. It cancels the matching term of R'_K. Thus (1) at K uses the existing neighbor and one additional term Q'_K(λ)/(λ+X).

## 4. Close the comparison by a weighted triangular identity

Let B(T,X) be the polynomial of degree <K in T whose evaluation by Λ gives the discrepancy divided by X modulo X^m. The amplitude at row k and node λ is Λ applied to P_k(T)/((T+λ)P'_k(λ)). Set l=K−k and

    H_k(Z)=(Z^(K−1)+U_k(Z) U_{l−1}(Z))/P_k(Z).

The following formula retains the reflecting wall:

    (T+X) B(T,X) =
      T^K + Σ_{k=0}^K P_k(T) ((1+T) H_k(T)+(1+X) H_k(X))/Q_{l−1}(X)
                                                               mod X^m.   (2)

To verify it, temporarily include i=K+1 in (1) with Q₋₁=1. At k=K this fictitious term has numerator s√λ=(1+λ)Q'_K(λ), leaving λ Q'_K(λ) to add. After interpolation and multiplication by T+X the latter gives T Q'_K(T) plus Q_K(T) X Q'_K(X)/Q_K(X), exactly T^K modulo X^m.

For the neighbor i=k+1 the numerator s P_i(λ)/P'_k(λ) is (1+λ) times Q_{l−1}(λ)/Q_l(λ). For i=k−1 replace l−1 by l+1. The two ratios are R(λ) and R(λ)+λ where R=U_{n−2}/Z^K. Indeed Q_{k+j}(λ)=√λ U_{j−1}(λ), with indices periodic of period 2k+1 at λ by the Laurent formula. Also U_K=Z^K. Pair the first contribution at k with the second at l. The rational function having these residues before the factor 1+λ is

    R P'_k/P_k + 1/Z + Z Q'_l/Q_l + (l mod 2) = H_k.

Here P'_k=Z^(K−1), so 1/Z removes the pole at zero. The constant removes the polynomial part at infinity. For the equality use
U_{n−2}+U_{K−2k−1}=Z U_{k−1} U_{l−1} for k≤l (interchange otherwise),
P_k=Z^K+U_{|k−l|−1}, and Z Q'_l+(l mod 2)Q_l=U_{l−1}. The two denominators in X agree since Q_{k+1}≡Q_{l−1} modulo X^m by reflection, including the end. Partial fractions with (T+X)/((T+λ)(X+λ)) give (2).

Give T weight one and X weight two. Through weight K, the right side of (2) reduces to

    T^K + U_{n−2}(T) ((1+T) A + (1+X) E),

    A = Σ_{i<m} Q_i(T)² / Q_i(X),
    E = Σ_{i<m} Q_i(T)² / (Q_i(X)(Q_i(X)²+X)).                         (3)

Here are the details. We have U_{l−1}=U_{n−2}U_k+T^K U_{k−1} and Q_l=U_{n−2}Q_k+T^K Q_{k−1}. The Z^(K−1) part of H_k contributes zero at these weights by even n. The T^K corrections just displayed have coefficient zero after summation, since U_k(0)U_{k−1}(0)=0 and in the second correction Σ U_k(0)²=m=0. Also H_k(X)=U_k(X)²/Q_k(X)² modulo X^m. For A shift i=k+1, then fold the terms with indices i and K−i. The endpoint U_K² has too high a degree and U_{K−i−1}²≡U_i² modulo T^n, since U_{n−2}=1 mod T^m. For E fold k against l directly. Use

    U_k² Q_{k−1}+U_{k−1}² Q_{k+1}=Q_k,
    Q_{k−1}Q_{k+1}=Q_k²+X

in the X denominators and numerators. Both follow from the path recurrence.

For d=0,…,m−1 the coefficient of T^(2d) in **both** A and E starts with X^(m−1−d). For A this is the reciprocal identity in DYADIC §1–2, since the weights are binom(i+d,2d) before reversing the index. More explicitly with p=m−1−d write i=m−1−u. The weight becomes binom(2p+1,p−u) in residue as in DYADIC §2, zero for u>p. By reversal at size m, Q_{m−1−u}(X)≡Q_{m−1}(X)Q_u(X) modulo X^m. The common reciprocal factor is a unit of constant term one for each fixed reciprocal power. For E expand its reciprocal as Σ_{j≥0} X^j/Q_i^(3+2j). The same leading-term lemma holds for every positive odd reciprocal power h. In the signed sum proof of DYADIC §1, replace Y by Y^h and raise the geometric denominator to power h. The term without a denominator correction is now the product of z^(hb)+z^(−hb) over set bits b of p, still of order 2p in z+1 and monic there. For correction degree j>0 a monomial exponent is 2d_b+e_b with Σ d_b≥j and 0≤e_b≤h. The bound in that proof still holds, since for d_b≥1 the exponent plus its lowest set bit is at least 2d_b+2, and positive exponents for d_b=0 cost at least two. A zero exponent cancels. Thus every correction has strictly higher order.

Consequently weight n−2 cancels, and the entire weight K in (2) is

    T^K + Σ_{d=0}^{m−1} T^(2d+1) X^(m−1−d).

Since T+X starts with T, the leading part of B has weight n−2 and equals

    Σ_{d=0}^{m−2} T^(2d) X^(m−1−d).                                     (4)

There is no X⁰ coefficient at all by the degree bound. The other m−1 rows at X^j start at c_{n−2−2j}. By DYADIC §2 the even c's are free and an odd c_{2d−1} depends only on even c_{2i} with i≥d. Indeed Z_d starts in degree m−1−d and each even coefficient X Z_{i+1} in degree m−1−i (the highest even moment has zero coefficient). Hence the odd terms cannot cancel any displayed pivot. Restrict to c_{K−1}=0 and order the other even moments from highest to lowest. The result is triangular with unit diagonal. This proves the theorem.

## 5. What remains on the combined passive grid

Take the full order-(n+1) stack with n retained values, K slopes and f high readings. Use any integral bases of fast and slow states. The theorem selects f−1 fast columns and as many high rows giving an invertible block U over the field, with inverse denominators at most 2n by Smith reduction (choose the minimum valuation minor). Write the permuted matrix as

    U  B
    D  E

where E has 2n rows and 2n+1 columns. The exact joint test is full row rank of E−D U⁻¹ B. Thus just one unselected fast coordinate remains, alongside the 2n slow coordinates. All orders are original ones. No extra row is supplied by the reflection argument. In particular the high slow readings start at valuation at least six on ordinary slow columns, but eliminating U can cost a+1 digits. Treating their contribution as uniformly zero after division would be unjustified. The proof supplies neither an all-n rational line nor a rational counterexample.

## Reproduction

Run `python fold.py` from this directory in the repository or bundle, then `lean Fold.lean` with Lean 4.36.0. The [fixture](fold_data.json) fixes n=16, modulus 64, orders 2,…,17. Its columns are initial densities in the listed site order. The checker computes (2), then separately evolves the original links from ordinary inputs shifted into the fast graph modulo 64. The shift specifies columns of the test matrix. The record still uses exactly the stated orders. It performs all lower binary repairs before comparing each entry of the divided discrepancy. Dropping the wall term falsely makes the first row detect the highest even moment. This adversarial check concerns an error in the proof formula, not a modified arena.

The [native program](fold.obl) uses the four even moments c₆,c₈,c₁₀,c₁₂ as bits on 16 cases with the others fixed to zero. Each of the first four nontrivial quotient tests strictly refines the partition and together they distinguish all cases. The historical interpreter checks these comparisons, with the trajectory calculation external. Replay with the parent native.sh. The [Lean components](Fold.lean) cover triangular uniqueness, exponents and pivot weights only. No real stability estimate follows from binary valuations.
