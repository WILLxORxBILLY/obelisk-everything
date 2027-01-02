# The last binary digit of a fast history

Let n=2^a b ≥3 with b odd, B=2^a, s=(b−1)/2 and t=Σ_{d|b,d>1} (n/d) φ(d)/2. Let the **fast summand** mean the invariant lift of the unit spectrum of the density operator C modulo 2. It is the image of an integral polynomial projector as in [PRECISION](PRECISION.md). Use the integral reading Y there. Call an integral vector primitive when it is nonzero in residue.

**Theorem.** On the fast summand the largest Smith valuation of the complete passive history is at most a+2. At least

    max(0, t − s ceil((a+2)/3))

of its elementary divisors attain a+2. In particular the upper bound is sharp whenever b≥3 and a≥1. Complete history means all derivatives from one state, equivalently through order N−1 by Cayley–Hamilton. This theorem does not set the sharp horizon for detecting the last digit.

## A three-bit improvement to the construction

Use the E summand selected in PRECISION. Over an unramified extension split it further by individual residue roots. For a root of order parameter d|b choose the exact d-th root z lifting its parameter and write τ=z+1/z. On the corresponding summand **G≡τI modulo 8**. We prove this matrix congruence, which does not follow from eigenvalue congruences alone.

Use u=D₀ in the depth recurrence there, and use the integral Q_j of [UNIT](UNIT.md). Put S={i:d divides 2i+1}. The rows u_i for i in S form an invertible matrix in residue, since each active reflecting path has its own free endpoint. All other rows are even. Neither endpoint is in S, and the mate p of i in the matching (0,1),(2,3),… lies outside S. Write

    G=τI+2R,     A=2I+H,      T(u)=τu+2u(R+2I)−Au.

For i in S, A has zero diagonal there and A/2 is the matching swap in that row modulo two. Let c=z^{i+1}/(z+1). Then Q_i(τ)=2c, Q_{i−1}(τ)=τc. The E diagonal equation, with g=2(i+1)/r_i, is

    D_i(i)(G+(2+2g)I) = 2D_{i−1}(i)+2g D_i(i+1).                (1)

Since D_i(i+1) is even, reduction modulo 4 gives τ Q'_i(τ) u_i R=0 in residue. Indeed the diagonal value modulo 4 is 2c u_i+2 Q'_i(τ)u_i R. The derivative is a unit, so R is even. Rewrite G=τI−4I+4L and T(u)=τu+4uL−Au.

At the mate p the diagonal is zero modulo 4 by its equation, since its whole depth row is even and radial departures on the diagonal carry a factor four. At p=0 the missing depth term is zero as well. Expanding Q_p(T) there gives

    u_p/2 ≡ (Q'_p/Q_p)(τ) u_i    mod 2.

At i the first correction 4uL−Au is divisible by four and the second correction modulo 8 is 4u_i, since the swap returns to i. Write Q_i^{[2]} for the coefficient of h² in Q_i(τ+h). Expanding (1) modulo 8 and dividing the remainder by four now yields in residue

    τ Q'_i u_i L = c u_i + τ (Q'_i Q'_p/Q_p + Q_i^{[2]}) u_i.

The scalar identities at τ in residue are

    Q'_i=c/τ,     Q_i^{[2]}/Q'_i = (τ+1)/τ² = Q'_p/Q_p.

For the first two, replace z by z(1+v) in the Laurent formula. Then h=τv+z⁻¹v² through degree two, and Q_i=c(v+z v²/(z+1)) to that order, using binom(2i+1,2)≡i. For the mate the logarithmic derivative times τ is p+z^{2p+1}/(1+z^{2p+1})+z/(z+1) in residue. Substituting p=i+1 for even i and p=i−1 for odd i gives 1+1/τ either way. Thus L≡I and the three-bit claim follows.

Choose the monic q with all these τ as roots. Its coefficients are integral over the base and fixed by the unramified Frobenius, hence in the 2-adic integers. Its reduction is Q_s. Consequently q(G) is divisible by eight. In PRECISION §3 replace the annihilator q^r by q^{ceil(r/3)} and rs by s ceil(r/3). The completed embedding there intertwines modulo 2^r. It lands in the fast summand modulo that precision because G is invertible and the slow restriction of C is nilpotent modulo 2^r (apply a sufficiently large power to the intertwining congruence). Projection therefore gives the stated lower bound on the fast summand itself.

## One more bit detects every primitive fast state

Suppose the readings of a primitive fast state vanish modulo 2^{a+3} for every order. Split into individual residue-root summands as above, this time on both sheets. Polynomial projection preserves the hypothesis on every reading by taking integral combinations of shifts. Keep a primitive component at one unit root. Use its exact trajectory indexed by all integer times (powers of C), since the restriction is invertible over the integers at two and inverse powers are integral polynomials there. Write σ for forward shift. The trajectory satisfies a monic recurrence reducing to a power of X−τ, since the restricted matrix G reduces to τI. This remains true after any common exact division of a scalar trajectory by a power of two. Thus any polynomial in σ nonzero at the residue root acts invertibly on these reduced sequences, by Bézout.

Use notation A_i for radial amounts, δ_i for the density jumps as in [JOINT](JOINT.md). The diagonal densities are even throughout. The integral reading Y is the sum of both marginals in the 2n volume scaling. Thus the depth marginal equals −A modulo 2^{a+3}. The face current identity then gives, modulo 2^{a+3},

    t_k=(A_{k−1}+r_{k−1}δ_{k−1}/2)/r_{k−1}
       ≡(r_k δ_k/2−A_k)/r_k,
    σ A_i ≡ 4i t_i−4(i+1)t_{i+1},
    (r_i σ+8(i+1))t_{i+1} ≡ (r_i σ+8i)t_i  (1≤i<K).

For the last equation subtract adjacent cuts and multiply by two before substitution.

If the least valuation of the t trajectories is h<a+3, they all agree after division by 2^h in residue since σ is invertible. The A are then zero to one extra bit, and all δ_i/2 have the same leading sequence as t₁. When all t vanish modulo 2^{a+3}, so do A and δ_i/2.

As in UNIT there is a row in neither possible support class. Its diagonal equations imply δ_i/2 vanishes in residue. Thus δ/2 vanishes everywhere in residue. Dividing both diagonal equations by two gives equal last path entries on both sides in residue, since the shifted diagonal difference vanishes there. Each active path must therefore have a partner, forcing d|n. Its support is contained in S, with at least one active row.

Apply the exact welded recurrence (3) of UNIT with shift in place of λ. On its left side use the full matrix of free endpoint columns u for this primary summand, taking the averaged value at the origin. Evaluate the matrix result on the chosen trajectory. The operator there is T(u)=2u+uG−Hu. The power calculation of UNIT applies verbatim to the commuting right and left multiplication operators. Specifically with J reducing to (T−τI)/(2τ), the left side divided by 4n reduces to (J+J²)u. All rows of u outside S vanish in residue, including the averaged origin. For clarity, at i=0 the E path is empty, the I path length n−1 is nonresonant, and both diagonal densities are divisible by four. This support statement holds on the entire primary summand. Right multiplication cannot enlarge support. The only term reaching outside S is the matching term from −H/(2τ), since the matching squares to zero. Thus the reduced result vanishes outside S and its mates and is nonzero at a mate of the primitive trajectory.

On the right side, if h≤a+2 divide by 2^h. Exactly as in UNIT the forcing in each row reduces to the depth second difference applied to the sequence t₁/2^h at that row's diagonal. The coefficient in the traverse is now a polynomial in σ whose value at τ is τ Q_i(τ) in residue. Choose an index outside S and its mates, possible since 2n/d<n. There the left side after division is zero in residue while the right side is nonzero by the shift invertibility criterion. If h≥a+3 or all cuts vanish, the right side is zero modulo 2^{a+3}, contradicting the nonzero mate on the left. This completes the upper bound.

A fast mode can be badly conditioned at two while being exactly identifiable over the rationals. No conversion to an instrument noise threshold is implicit in this theorem.


## Exact odd-size elementary divisors and a finite horizon

**For every odd n≥3 the entire fast observation matrix has only elementary divisors 1 and 4 up to 2-adic units. There are exactly D=t−s copies of 4.** Indeed [STAIRS §3](STAIRS.md) gives binary deficiency D already at fast order n−1. The construction here keeps D directions invisible through precision two at all orders. The upper proof excludes valuation three. Together these fix every valuation, including multiplicities.

More generally the full-history fast deficiency modulo two is t−s at **every** n≥3. Test one residue eigenvalue at a time by polynomial interpolation. For y=0, the identity yT=D_depth(y+m) in STAIRS forces constant row sums m. At least one row is outside both supports, so m=0. A single active path at a row has nonzero sum. Consequently d must divide n and each active row must consist of two matched paths. Their sum-zero condition makes them a scalar times the full reflecting vector with zero at that row. The remaining depth read vanishes precisely when the scalars sum to zero. This gives n/d−1 dimensions per root. Summing gives t−s.

Call the fast sector with d|n on either sheet the overlapping sector. Its **entire** largest-valuation bound a+2 is witnessed by orders 0 through

    s ceil((a+3)/3) − 1    if n is even,
    2s − 1                 if n is odd.

For even n the three-bit congruence above applies to I too after reversing both indices. At interior rows the two radial departures still sum to two, the odd-cut matching reverses to the same matching, and the split diagonal outward conductance factor is still even. These are the only radial properties used. For odd n reversal changes the matching but the calculation through (1) modulo four still applies because every active row is interior and each matched neighbor is inactive. Hence q(G) is divisible by four on both sheets at odd n. The displayed number of blocks is the degree of an annihilator modulo 2^{a+3}, so the finite rows generate the entire history at that precision. An empty sector requires no rows.

For odd n this gives an all-fast finite horizon through order 2n−2, with the exact valuations above. Apply q(C)² to any proposed invisible fast state modulo eight. The overlapping sector dies modulo eight. The complementary sector is invertibly transformed, since its residue roots are disjoint from q. Its first n blocks are injective in residue by the dimension equality at order n−1 and the full-history residue description. The same blocks are therefore injective modulo eight. Thus the complementary state vanishes modulo eight and the displayed overlapping-sector test finishes. The total degree needed is 2s+n−1=2n−2. This argument concerns an invariant subspace. The unknown slow component can cancel fast readings on a finite window, and the full n+1 timing problem remains open.

## All-size reduction for the remaining fast valuations

For each 1≤r≤a+2 there is a smaller **exact kernel isomorphism** over the integers modulo 2^r. On the t-dimensional overlapping E summand use the rows

    wᵀ D₀ G^j,       0≤j<s ceil(r/3).                                  (2)

Their kernel maps bijectively by the completion Z of PRECISION to the full-history fast kernel at that precision. In particular if these small rows have Smith valuations v_i (pad with infinity to t entries), the log₂ size of that fast kernel is Σ_i min(r,v_i), with the rows for the stated r. Differences of consecutive log sizes count the number of fast elementary divisors of valuation at least r. The bound a+2 terminates the calculation.

For sufficiency, polynomial division as in PRECISION needs only congruences in (2). For necessity, projection to the complementary sector vanishes modulo 2^r by the residue injectivity there. Work on each overlapping primary part. In the upper-bound proof replace a+3 by r in the reading hypothesis and the cut congruences. The full left side of the traverse is divisible by 2^{a+2} for any endpoint sequence on that part, by the companion calculation. A leading cut valuation below r is therefore impossible by testing at an index outside S. Thus δ/2, the radial marginal and the depth marginal vanish modulo 2^r. The entire welded array is determined by the free depth recurrence modulo 2^r because all split corrections vanish. Its initial column agrees with E even at the origin since δ/2 vanishes. Both original half-diagonals likewise agree with the welded diagonal. This forces exactly the completion Z. The depth readings at depth zero give (2) and restriction to E gives the inverse. The argument descends from the unramified splitting field since all the maps for the combined sector are defined over the base. The three-bit E congruence and this isomorphism apply to arbitrary odd part b, including composite b.

For n=24 the small test modulo 32 uses two rows with valuations 0 and 3. The fast sector has seven nonunit factors. Six have valuation 5 and one has valuation 3. The [six explicit columns](precision.json) are lifts at precision five. [precision.py](precision.py) verifies them directly using the host links. [check_sharp.py](check_sharp.py) independently checks the predicted bounds on smaller hosts by shifting the original off-diagonal columns far enough to kill the slow part modulo the test precision.
