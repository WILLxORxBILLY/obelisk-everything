# Exact slow cut factors and a shorter full horizon

On the slow exterior summand use the endpoint coordinates of [PERIOD](PERIOD.md). Denote its n by n integral sensor by S_E. Form the output differences at cuts k=1,…,n−1 and append the last bin itself. The resulting matrix factors as

    diag(1,2,…,n) times a matrix invertible over the 2-adic integers.

In particular the Smith valuations are exactly v₂(1),…,v₂(n), up to ordering, for every n. The maximal valuation grows only as floor(log₂ n). This is an exact identification of the divisibility lost by this observation. It uses no independent access to the two sheets in the experiment.

## Proof

With the endpoint matrices A_l from PERIOD let D_j=Σ_l a_l(j) A_l be depth column j (an n by n matrix acting on initial endpoint values), and use the convention that row i is needed only for i≥j. Recall that A_l is divisible by 2^l and A₁/2 reduces to the matching sum over odd cuts since the slow generator is divisible by four. Denote that matching sum by H. Then I+H is the matching permutation Π, fixing a possible singleton.

For k≥1 the sum of the first k columns, divided by k, has coefficients

    b_l(k−1)/k = binom(k−1,l) binom(k+l,l) / ((2l+1) binom(2l,l)).

The denominator valuation is the population count of l by the factorial formula. Thus after multiplication by A_l the terms l≥2 vanish in residue. The l=1 coefficient is (k²−1)/6, so the normalized sum reduces to I at odd cuts and Π at even cuts. In addition (D_k−D_{k−1})/k is even because its coefficient for l≥1 is b_{l−1}(k−1)/k and A_l carries an extra factor two.

Write F_k=Σ_{j<k}D_j. The k-th difference of readings (bin k minus k−1) is

    r_k F_k(k) − r_{k−1} F_k(k−1) + Σ_{i≥k} r_i (D_k−D_{k−1})(i),

where parentheses select a row. Hence after dividing by k the residue is e_k+e_{k−1} for k odd and Π(e_k+e_{k−1}) for k even. The last bin divided by n is r_K F_n(K)/n, reducing to an endpoint coordinate or its mate. Adding neighboring odd-cut rows to each even-cut row undoes the permutation on its endpoints, also at a singleton. The ordinary differences and any one coordinate form an invertible matrix. This proves the factorization.

## Consequence for fast–slow cancellation

Let F be the order through which the fast row lattice is complete, as proved in [REPAIR](REPAIR.md) or [EVEN](EVEN.md). Write h=floor(log₂ n) div 2 + 1. Select a basis of fast rows from orders h through F+h. These exist because the fast generator is an integral automorphism. Every initial fast reading is an integral combination of those selected rows. Subtract those combinations from the initial n readings. The slow correction is divisible by 2^{2h} because the slow generator is divisible by four. On restricting the resulting equations to the exterior slow columns and dividing their differences as above, the entire correction vanishes in residue. Thus this selection has rank n(n−1)+n=n². This is a rank proof on the *combined* passive readout.

At most n dimensions remain. Each subsequent block supplies at least one dimension until closure by JOINT. Therefore for even n≥4 the saturation order is at most

    2n−1 + r + h,       r as in EVEN.

For odd n use the sharper two-block comparison in REPAIR. For every size the resulting upper bound is at most 2n+O(√n+log n), improving the previous 4n horizon. Exact order n+1 on the full grid is a separate condition. This proof does not equate arithmetic precision with real stability.
