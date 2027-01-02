# A saturation order asymptotic to n on every grid

**Computer-assisted theorem.** Fix the actual odd rings, averaged faces and passive pooled observations. At n≥3 put F=n−1+r from [REPAIR](REPAIR.md) and [EVEN](EVEN.md), a=v₂(n). Define q=1 for 4∤n. Otherwise set

    q = min {s≥0 : 2s+ceil(s/2) ≥ a+5}.

Then the kernel through order **F+2** has dimension at most **q**. Thus the first saturation order H satisfies

    n+2 ≤ H ≤ n+1+r+q = n+O(√n).

In particular H/n tends to one. The lower bound follows from conservation. The upper bound follows from the kernel estimate by [JOINT](JOINT.md), since every incomplete stack gains at least one rank. The case 4∤n, including the full prime staircase, is [PRIMES](PRIMES.md). We now handle 4|n. This improves the leading constant in [CUTS](CUTS.md). It does not determine H exactly on general composite grids.

## 1. Continue the interior depth polynomial

Use the endpoint formulas of [PERIOD](PERIOD.md), with the ordinary radial indices on both triangles. In the exterior calculation replace every depth factor

    c_l(j)=binom(j+l,2l),   b_l(j)=binom(j+l+1,2l+1)

by its value at j−t. Keep the physical radial matrix H_rad unchanged. Write S(t), P(t) for the resulting reading and quarter generator, so the recurrence uses

    A₀=I,    A_{l+1}=4 A_l P(t) − H_rad A_l.

This is a polynomial identity calculation. We evaluate only at t=0 and n. At zero these are the ordinary exterior panels. At n, c_l(j−n)=c_l(n−1−j) and b_l(j−n)=−b_l(n−2−j), with b_l(−1)=0. Thus both the row mass and current matrices are negatives of those for I in original radial order, and P(n)=P_I. For the readings we get

    S(n) + S_I = V,     V = Σ_{l≥0} c_l(·−n) rᵀ (4P_I)^l,      r_i=2i+1.      (1)

Indeed the two triangles together give the entire depth column at every output, including the diagonal by b_l(j)−b_l(j−1)=c_l(j). Summing radial rows gives rᵀA_l=rᵀ(4P_I)^l because rᵀH_rad=0. The unused tail in (1) vanishes at l≥n. This identifies exactly what a formal continuation would miss at the wall.

For any panel Z write δZ=(Z(n)−Z(0))/n. The matrices δP, δS and δ(SP) are integral at two. A precise locality and divisibility check follows in §3. Define L by the actual slow exterior evolution on its reading, dY/dt_clock=8LY. Thus L=T'_E(S'_E)⁻¹ in the basis of PRIMES and is integral. Our key identities concern

    W=δ(SP)−2L δS.

Group adjacent pairs (0,1),(2,3),… and let Δ subtract the first member from the second, with one row per pair. With Π the permutation interchanging successive pairs of pair indices (0 with 1, 2 with 3, …), we have

    W mod 2 = diag(blocks of 2 by 2 ones),
    W Δᵀ = 0 mod 4,         Δ W Δᵀ = 4 Π mod 8.                         (2)

Thus W has n/2 unit factors and n/2 factors of valuation two. Indeed use the first column and the column difference in each pair, and the same row operations. The upper left block is a unit matrix in residue, the lower left is even and the upper right divisible by four. Elimination leaves 4Π modulo eight. In particular no primitive vector has zero image modulo eight.

## 2. Allow every fast repair and pay only for the boundary

Choose the same integral fast elimination from orders 2,…,F+2 as in PRIMES. Keep the n normalized exterior columns there. For the other parameters take z in the common kernel of the q rows

    rᵀ P_I^l,      0≤l<q.

This kernel has an integral basis independent in residue, of size at least n−q, by Smith reduction. Use the slow input consisting of **minus** the ordinary I and E endpoint columns applied to z, divided by n. Along with the normalized exterior inputs these are independent over the 2-adic field. They are proof coordinates only.

At order j the latter input gives δ(S(4P)^j)z minus V(4P_I)^j z/n. Every term in this last boundary expression is divisible by 32. In fact in (1) put s=l+j. If s<q the term vanishes. Otherwise P_I reduces to the pair sum, so P_I² and rᵀP_I are even. The valuation before division is at least 2s+ceil(s/2). This explains the definition of q.

The order-zero reading is therefore δS z modulo eight and the slope divided by four is δ(SP)z modulo eight. All higher readings vanish modulo 32. For j≥3 use the factor 4^j and integrality of the divided difference. For j=2 use

    δ(SP²)=δ(SP) P(n) + S(0) P(0) δP.

The first term is even by (2) and the pair sum. The second is even since the ordinary exterior slope is divisible by eight. The normalized exterior inputs themselves have higher readings divisible by 64. Hence all the integral fast eliminations leave these two low readings, with the slope divided by four, unchanged modulo eight.

The normalized exterior block of the first reading is invertible. Subtract 2L times the first reading from the divided slope. The exterior columns vanish modulo eight and the remaining block is W on the chosen z. By (2) this gives full column rank over the field. Together with the fast rows this proves rank at least n(n−1)+2n−q. The q moment conditions are an analytical restriction of the tested column space. No moment sensor, control or new initial-state hypothesis enters the observation model.

## 3. Finite verification of the local identities

[mirror.py](mirror.py) checks (2) and a stencil for L modulo four. Here are the size reduction details. They are needed because a fixed count of numerical examples alone would give no proof.

1. Expand the contracting substitution of PERIOD into products. Charge one unit to H_rad and two to an explicit 4. Group the diagonal residual I−diag(r(2b₀−c₀)) as one additional unit in each substitution. Its divided difference is still even. After extracting its factor two the entries are polynomials with integral coefficients in the site index and t. Every occurrence of c_l or b_l is accompanied by at least l units in its associated A_l. Integer matrix products and sums preserve the valuation bound by cost. In a divided difference telescope the product, differentiating by finite difference exactly one binomial. For a binomial of degree d≤2l+1 use

       [binom(x−t,d)−binom(x,d)]/t
         = Σ_{h=1}^d (−1)^h binom(t+h−1,h−1) binom(x,d−h)/h.

   This costs at most floor(log₂(2l+1)) bits, at most l. This proves integrality and convergence, since for total cost u≥6 the remaining valuation u−floor(log₂(2u+1)) is at least three. The same argument controls the substitution limit by expanding from zero. A dependence on the preceding iterate always gains at least one unit of cost. Thus through modulus eight only terms of cost at most five are needed.
2. As in PERIOD, walks for S have radius at most their cost and walks for P or SP radius at most cost plus one, including neighboring edge lookups. Apart from the output depth tail, all lookups therefore stay within six sites of the input. A tail is a binomial in the output index on the relevant side of a local site. All original binomials have degree at most eleven. Shifting a radial or depth index by 64 preserves the required residues by Vandermonde, since the shift coefficients at degrees 1 through 11 are divisible by eight and the divided term has already paid for its denominator. For the parameter t, reducing modulo 16 suffices. In the displayed differentiated coefficient the binomial of degree h−1 shifts with valuation at least 4−floor(log₂(h−1)) when h≥2. Adding l−v₂(h) gives at least three for 1≤l≤5 and 2≤h≤2l+1. The term h=1 is constant in t there. For an undifferentiated binomial of degree 2l+1 the shift costs at most floor(log₂(2l+1)) digits, absorbed by its own l units of cost, separate from the differentiated factor. This proves the use of t=n mod 16, represented by 16 for zero.
3. The stencil in the code is block diagonal on consecutive runs of eight sites, with a specified truncation for the last four if needed. Its radius is two. The verifier checks L S'_E = T'_E modulo four, sufficient by PRIMES. The exterior locality proof in PRIMES applies unchanged for multiples of four, since only its final subgroup count excluded them. For each entry of (2) or the stencil identity we may track an input index and an output index, including the adjacent differences, with a margin of 12 sites on either side. The relative order of all indices in these neighborhoods and distances to the walls matter only within these margins. The two indices and the walls define three nonnegative gaps summing to n−1. If any gap is at least 89, subtract 64 there, leaving at least 25. No required neighborhood is cut, the order of all comparisons is preserved and every shifted index moves by a multiple of 64. The stencil blocks and the right hand sides of (2) also agree. Iterate until each gap is at most 88, hence n≤265, or at most 264 since 4|n.
4. The verifier checks all multiples of four up to 264. The largest modulus in the local comparison is 128. It computes at full precision before division for the representative t. Products in the continued recurrence fit signed 64-bit integers (fewer than 10 terms per sum over l, matrices of order ≤264, reduced factors ≤127 and ring weights ≤527). The auxiliary comparison of (1) against the reversed host panels through 32 uses modulus at most 1024 internally. The independent checkerboard comparison is in slowbasis.py.

**Remaining distinction.** The continuation is exact only with (1). Dropping that term would falsely prove full rank on all 2n slow columns at two orders despite conservation. The fast lattice window can also exceed n−1. Neither obstruction implies a rational delay on the original grid.
