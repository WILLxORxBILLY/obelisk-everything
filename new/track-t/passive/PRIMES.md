# The full passive staircase for every odd prime

**Computer-assisted theorem.** On the unmodified Cone3D host, n any odd prime, the cumulative pooled rank through order k is

    min(n+k(n−1), n(n+1)).

In particular the order-(n+1) kernel is exactly one-dimensional and the last direction is detected at n+2. This also holds for n=2 by the original two-ring proof. The proof below is uniform in n. Its finite obligations are the loops in [slowbasis.py](slowbasis.py), with the locality justification below.

**Stronger cancellation theorem.** For every n≥3 not divisible by four, let F be any order through which the fast observation rows generate their entire 2-adic row lattice. Then the **combined passive kernel has dimension at most one through F+2**, and is zero by F+3. In particular for every odd proper prime power the bound is n+3 for saturation. For arbitrary odd n we have n+2+r with r from [REPAIR](REPAIR.md). For twice-odd n use [EVEN](EVEN.md). These are upper bounds. Composite sizes need not take the extra orders. The full all-size equality remains open.

## 1. The comparison that must survive

Use the density coordinates of [JOINT](JOINT.md), and Y equal to the sum of scaled marginals. The 2-adic split in [SHARP](SHARP.md) gives n(n−1) fast parameters and 2n slow ones. The fast restriction is an integral automorphism. Select a basis of its complete observation row lattice from orders 2,…,F+2. Such a subset exists by reducing in lattice coordinates as in REPAIR §4. Shifting by two preserves the complete lattice since inverse powers of an integral automorphism are integral polynomials in it.

The fast parts of orders 0 and 1 can therefore be eliminated with **integral coefficients**. This is the comparison of a putative slow reading with all available fast repairs. To rule out cancellation it suffices to find a basis of slow parameters, possibly over the 2-adic field, with these three properties:

1. The reading S is integral, and its slope is 8T with T integral.
2. All higher readings are divisible by 64.
3. The vertical stack [S above T] has 2n−1 elementary divisors of valuation less than three.

Indeed subtraction of the high rows and division of the slope by eight leaves this stack unchanged modulo eight. The selected high and corrected low rows thus have rank at least n(n−1)+2n−1=N−1. The last dimension, if present, is removed by [JOINT](JOINT.md). At primes F=n−1 by [STAIRS](STAIRS.md), without any use of the newer finite-window estimates. Conservation bounds the rank through n+1 by N−1. Equality forces every earlier increment to be maximal. Extension from the rationals to the 2-adic field preserves rank.

## 2. Dividing the exterior columns before comparing

Write C for the density generator. On E let P project to its slow summand along the fast one. In free endpoint coordinates let X be the graph embedding and G its slow generator. Let D be the diagonal matrix of doubled volumes, namely 2r_i off the diagonal and r_i on it, r_i=2i+1. Then

    P=X M⁻¹ Xᵀ D,      M=Xᵀ D X ≡ I mod 2.

The formula follows from self-adjointness for D and orthogonality of the two summands (move arbitrarily high powers from the invertible fast side to the contracting slow side). This is an algebraic implementation of detailed balance. The weights are not primitive assumptions about geometry.

Keep the ordinary endpoint columns X e_{k−1} for odd k, 1≤k≤n. For **even** k use instead

    P B_k / k,       B_k(i,j)=[i<k] (−1)^{i+j} r_j      on E.

These parameters may be nonintegral. They are a change of basis in the proof, not new controls or new readings. The alternating sum of odd numbers gives

    (Y B_k)_j/k = [j<k] (−1)^{k−1+j} r_j.

The depth and radial terms of the uncut alternating solution give −4 each, including the reflecting left boundary and the two half-volume departures on the E diagonal. The truncated equation is

    (C+8I) B_k = 2k f_k.

For k<n the only entries of f_k are (−1)^{k−1+j} r_j / r_i at i=k−1,k and j<k, doubled on the diagonal. At k=n use only i=n−1 and double this rule once more: the outward departure itself is missing there. These formulas follow by changing just the links through cut k.

Let ψ be the unique fast vector with (C+8I)ψ=(I−P)f_k. The inverse on the fast side is integral, since C is invertible there modulo two. The new exterior reading and divided slope are exactly

    S_k = Y B_k/k − 2 Yψ,        T_k = −S_k + Y X M⁻¹ (Xᵀ D f_k /4).            (1)

The vector Xᵀ D f_k is divisible by four: after extracting two, each affected row contributes the sum of k equal entries in residue, and k is even. Thus S_k and T_k are integral. The odd columns are integral with slope divisible by eight by the same paired-current computation given below. In residue the exterior reading matrix consists precisely of the n successive prefixes of ones. For an odd column the constant-row reading at index k−1 gives that prefix. For an even column use (1). Thus the new exterior columns form a basis, and the generator in it is divisible by **eight** because the reading is unimodular and the slope divisible by eight. This proves both divisibility claims on E, including all higher orders.

On I keep the original integral endpoint coordinates. At odd n the assertions are in [RECOVERY](RECOVERY.md) and [PERIOD](PERIOD.md). Here is a direct check also covering the ordinary exterior columns and even sizes. In mean-density coordinates G is divisible by four. In G/4 only odd cuts can contribute in residue, with multipliers k² on E and k(n−k) on I. The action there is the odd matching sum on E and on even-size I, zero on odd-size I. In each matching the two constant-row sensor columns agree in residue, so the slope is divisible by eight. On inputs constant on the matching pairs, the densities differ from their row means by multiples of four by the triangular profile calculation in RECOVERY (only odd cuts contribute). In the matched cases G on such inputs is divisible by 16: odd cuts have row difference zero to leading order, even cuts have both factors even. Thus SG/8 kills the residue image of G/4 and SG² is divisible by 64. These facts transfer between the original integral slow coordinates.

## 3. Exact arithmetic for (1)

The endpoint panels for both sheets are computed as in [PERIOD](PERIOD.md) through modulus 16. On E, depth j has matrix X_j=Σ_{l=0}^3 binom(j+l,2l) A_l modulo 16, restricted to rows i≥j. A_l carries at least l powers of two. The code forms M modulo eight by summing the corresponding weighted products and inverts by two Newton steps from I. For k<n, Xᵀ D f_k/4 is evaluated as

    (1/2) Σ_{j<k} (−1)^{k−1+j} r_j (X_j(k−1)+X_j(k)),

with row transposes understood. Use the stated wall change at n.

Only ψ modulo four is needed. In that modulus P f_k=0 and 8ψ=0. In residue ψ has zero diagonal and the two source rows solve the reflecting path equation with constant source one and zero diagonal boundary. For a path of length i the inverse maps u to the negative reversed cumulative sum of its cumulative sums (reverse back after summing). Equivalently its entries are −min(i−j,i−l) for 0≤j,l<i. To obtain the next digit use XᵀDψ=0: the diagonal is −2 times the sum of the off-diagonal residues in its row modulo four. The off-diagonal source is −r_i on affected rows since (−1)^j r_j≡1 modulo four and r_i is its own inverse there. Subtract twice the difference of the mate and current path values in residue to account for the radial generator, with missing values zero. Apply the same path inverse and add the diagonal constant. For k=n double the solution for the single source. These are the direct computations in [slowbasis.py](slowbasis.py).

## 4. Why the finite loop proves every size

Use the subgroup sweep of [PERIOD](PERIOD.md) on [S above T] modulo 8 and 4. Write c₈,c₄ for the base-two log sizes of the column images. We need c₈−c₄=2n−1. We justify exactly the same window of 16 moving output pairs and seven preserved pairs for the changed basis.

* Track the column index i=k−1. As in PERIOD, a term of cost l (powers of two) in the endpoint embedding can walk at most l radial steps. The Gram matrix and its inverse inherit this rule by multiplication through a common row. M−I is even and its inverse expansion truncates. In XᵀD f_k/4 start at i or i+1. After taking out the factor two in the sum above, a term of cost l can cost as little as l−1. Thus in the product in (1) through cost two the total walk is at most three steps from those two rows. This includes coefficient lookups. The ordinary columns satisfy the old four-step bound. The computation of ψ reaches only the two sources and their mates.
* Outside [i−4,i+4] the new output is polynomial of degree at most six in the output index on each side, modulo eight. The checkerboard prefix itself has this property by expanding (−1)^j=(1−2)^j. The ψ inverse sums a constant twice and then, for its correction, a quadratic twice. A truncated mate differs from the polynomial extension at most at the final site of the longer row, which gives a constant contribution before that site under the inverse. The ordinary endpoint depth tails are those of PERIOD. Hence backward seventh differences vanish outside [i−4,i+11]. The first seven output pairs are kept separately.
* Shifting by 32 preserves every interior coefficient to the required precision. For clarity, each summation of a polynomial in a varying integer endpoint can be performed in the binomial basis, raising degree by one with integral coefficients. Modulo 8 any such polynomial of degree below eight has period 32 by Vandermonde's identity. The Gram sum uses degree at most four before summing, since the two endpoint costs total at most two. In the divided sum above we need modulus 16. For l=0 the signed odd-number sum is ±k. For l≥1 remove at least one factor of two from A_l. Expanding the alternating sign through degree 3−l leaves degree at most 2l+1+3−l before summation. At l=3 only parity after division by 2³ matters, so the possible degree eight after summation has period 32 as well. At l=1,2 the resulting degree is at most seven. The ψ terms need only modulus four and at most five successive degrees after summation. Truncating or extending the last site in a neighboring row preserves the same periodicity. The wall rule is used exactly when the distance to the right end is zero. In the fixed seven outputs the same coefficient argument applies, preserving the unshifted output index.

It follows that insertion of 32 sites after 25 column pairs has the identical prefix, loop and suffix property proved in PERIOD for n≥81. In particular all sites of the loop stay clear of both ends. The verifier checks every required starting size through 111, including the smaller cases. For each starting size from 81 through 111 not divisible by four, the carried subgroups agree exactly after 25 and 57 pairs. The gains in the two counters are

| sizes | gain modulo 8 | gain modulo 4 | difference |
|---|---:|---:|---:|
| odd | 176 | 112 | 64 |
| 2 modulo 4 | 160 | 96 | 64 |

The difference equals the increase in 2n−1. The base checks and this loop establish property 3 and finish the theorem. At the finite sizes all arrays use signed 64-bit arithmetic. The largest weighted Gram sums before reduction are bounded by 111²·444·16² and the depth and endpoint products obey the bounds in PERIOD. The verifier also compares the new slope against separately lifted host matrices through size 25 by clearing the exterior cut denominators from [CUTS](CUTS.md). No computation at larger n is needed for the induction.

**Limit.** For n divisible by four this same three-bit test can fail. At n=4 its image-size difference is 6, below 7. The rational host has the expected staircase there. Failure of the comparison modulo eight cannot serve as a rational counterexample. On composite grids a second issue is that the fast lattice at order n−1 can have nonunit index inside its eventual lattice, for example at n=25. The proof for all primes uses both the fast and slow results.

[Prime.lean](Prime.lean) verifies the arithmetic induction, rank count and backward implication for every earlier increment. The model, locality and finite subgroup calculations remain outside Lean. To reproduce, run `python3 passive/slowbasis.py` and `lean passive/Prime.lean` from the track directory.

## Earlier windows on composites

In fact for any odd n the order-(n+1) kernel has dimension at most **1+D**, with D as in STAIRS. More precisely, on the fast coordinates express all observation rows in a basis of their eventual integral row lattice. Let η be the binary codimension of the span of orders 2,…,n+1 in these coordinates. Then the bound is **1+η**. Clearly η≤D since mapping back to ordinary coordinates cannot increase the residue rank. Choose n(n−1)−η rows independent in the lattice coordinates modulo two. Any primitive integral relation on these rows and the first two blocks (drop the last slope bin) has p₀ divisible by eight, by the normalized exterior columns. Divide the relation by eight on the slow space. Modulo eight only (p₀/8)ᵀS+p₁ᵀT survives. By property 3 the only possible nonzero residue for the coefficients is the constant slope relation, already removed. Hence p₀ and p₁ are even. In the fast lattice coordinates all selected coefficients must now also be even, a contradiction. This estimate isolates the obstruction actually relevant to the low rows. A positive η need not cause a rational defect.
