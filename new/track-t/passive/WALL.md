# Wall case · c in the maximal ideal

Continue [SMALL](SMALL.md), equations (4)–(11). Now w̄=1 and v(c)>0, allowing c=0. The first K entries z_i cannot all vanish by (5) and (8). Normalize their maximum absolute value to one. At odd k<K,

    z_k−z_{k−1}=O(2c),

by (5). For a scale L specified below we use congruences up to o(2L). Choose L equal to any listed term with least valuation. In particular expressions like c or K z_{K−1} that are O(L) need not be units.

## Odd n

Here K is even. Set z_K=0, ε=K z_{K−1} and take L of least valuation among c and ε. It is nonzero since at c=0 all z_i below K are equal. Then t=ε−c z_{K−1}, D=O(2L). Equation (7) gives F=O(2L), using

    k(z_k−z_{k−1})=−c(z_k+z_{k−1})     (k<K).                 (12)

By (8), a=M+O(2L), paired in residue after division by L, since the final row is unpaired. Hence P a=o(2L) and nY_j=a+nV_j+o(2L).

The zero total E mass forces t=o(L). Indeed, the contribution of B to the total in (4) is Σ_{i<K} r_i z_i=K(K−c)z_{K−1}/(1−c)=o(L) by (10). The scaled residual contributes Σ a_i modulo o(L), since each r_i² is odd. The paired terms cancel, leaving −t. The actual E diagonal has the extra D=O(2L) at K, which does not affect this test. Thus t=o(L). We need **ε=O(c)**, which follows immediately from t=o(L) and ε=t+c z_{K−1}. Hence c≠0 and we may take L=c.

At odd k<K put p=z_{k−1}. Apply (4) to n times the E array. The checkerboard defect is o(2c) by (10) and the calculation after it. The right side from the residual is 2c p modulo o(2c), since a_i≡−c z_i modulo O(2c) for i<K, and earlier pairs cancel after division by 2c. We show the left residual is o(2c).

Indeed S=I+O(4), and M_k−M_{k−1}=o(2c). Thus the left residual, divided by 2c and reduced, is the difference between rows k and k−1 of

    (Σ_{j<k} V_j − Σ_{j<n} V_j)/(2c).

In (11) the tail weight at forcing index j≤k is Σ_{l=k}^{n−1}(l−j), independent of j in residue since n−k is even. For row i=k−1 the forcing F_j/(2c) has one residue for j<i, an even count, and zero residue on the diagonal by (12). For i=k its residue is constant for j≤i, again an even count. To see the latter equality of the diagonal and earlier values, the inward term k(z_{k−1}−z_k) is o(c), the outward term is identical in both, and w+1=O(c). This also works next to the wall since the outward term there is −ε. Later columns have no forcing in either row. The difference therefore vanishes. We conclude p̄=0 on every pair, contrary to normalization.

## Even n

Now K is odd. Set z_K=z_{K−1}=Z and s=v(n)≥1. Take L of least valuation among c and n² Z/2. Again this is nonzero. By (6),

    M_i=−c z_i (i<K),       M_K=cZ.

The exceptional final diagonal difference is

    D/Z = [2c² n+2c n²−5c n+2c−n²]/[(1−c)r_K],

where this notation means a multiplication identity even at Z=0. In particular

    D = −n² Z/r_K + 2c(1+n/2)Z + o(2L).                       (13)

All forces are O(2L) except for the explicit term −4n Z (−1)^{K+j} r_j/r_K in row K. Denote this term by W_j. Its contribution V^W to individual V columns is O(4nZ), hence nV^W=o(2L). We also need the stronger estimate Σ V^W=o(2L) without multiplying by n.

**Alternating sum estimate.** The coefficient of P^l in the sum of the response columns to the scalar sequence (−1)^{K+j}(2j+1) is

    b_l(n)=Σ_{j=0}^{n−2} (−1)^{n−1+j}(2j+1) binom(n−j+l,2l+2).

Indeed the impulse coefficients are U_m(2+P), summed up to the terminal column. For even n,

    v(b_l(n)) ≥ s−1−l.

To prove this, the generating function in x with coefficient b_l(n) at x^{n−1} is

    (−x)^{l+1} / ((1−x)²(1+x)^{2l+2}).

By partial fractions b_l(2m) agrees for m≥1 with a polynomial in m of degree ≤2l+1. Its value at m=0 is zero. In the partial fractions of orders ≥2 the binomial at index −1 vanishes. For the simple fractions the extended value vanishes by cancellation of the 1/x coefficient at infinity. Hence this integer-valued polynomial is an integral combination of binom(m,j), 1≤j≤2l+1, by finite differences. Each has valuation at least v(m)−v(j), and ⌊log₂(2l+1)⌋≤l. This proves the bound. Since P=O(2), the entire W contribution after summation is O(2n²Z)=o(2L).

Return to (8). Write Δ_k q=q_k−q_{k−1}. We have Sa=M+O(2L), with M/L paired in residue. Thus a=M+o(L) by the residue inverse in §2. In particular G a=o(L), P a=o(2L) and we can use (9).

For each odd k≤K put i=k−1, p=z_i. The E equation (4) on the scaled array now requires

    Δ_k a = 2c p + o(2L).                                     (14)

Indeed the scaled baseline contributes o(2L) by §3. All nV terms in this prefix are o(2L), since the regular forcing is O(2L) and n is even. The extra diagonal D is outside this prefix. Therefore the left residual is k² Δ_k a up to o(2L), and the right is 2w Σ_{j<k} r_j² a_j up to o(2L). Use a=M+o(L) and cancel earlier pairs. This proves (14), including at k=K.

Here is the cancellation in (9)–(11) that determines the same difference independently. Define

    B_k = (i/2)(z_i−z_{i−1}) + ((k+1)/2)(z_{k+1}−z_k),

omitting terms outside the grid. Then, all modulo o(2L),

    Δ_k(Ga) = 2c B_k,
    Δ_k Σ V_j = 2c B_k − [k=K] D,
    Δ_k M = [k=K] 2c Z.                                      (15)

For the first identity the shared odd edge has coefficient −k(1/r_i+1/r_k), divisible by 4. Neighboring edges have even coefficients, so substitute a=M+o(L) and use residue arithmetic after removing a factor 2. For the second identity remove W and the final impulse −D. For j<i, the regular row i of F_j equals 2c(z_i−z_{i−1}) up to o(2L) by (12), with zero diagonal contribution to this precision. In row k the regular contribution is 2c(z_{k+1}−z_k) for j≤k, including the diagonal, with zero if k=K. Signs are immaterial at this precision. In (11) each consecutive pair T_{2l},T_{2l+1} sums to 1 in residue because n is even. This gives the coefficients i/2 and (k+1)/2. The last equality of (15) follows from the odd-cut differences. Thus (8), (9) and (15) give

    Δ_k a = [k=K](2c Z + D) + o(2L).

Comparing with (14) and using (13) yields

    c z_i=o(L) for i even below K−1,         n² Z/r_K = 2c(1+n/2)Z + o(2L).   (16)

If c=o(L) the last identity is impossible by the definition of L. Hence L may be taken equal to c, and by normalization Z must be a unit. If s=1 then 1+n/2 is even, so (16) forces v(c)<1. But (5) at k=K−1=n−2, where z_{K−2} is small and Z is a unit, requires v(c)=v(n−2)≥2. Indeed if these valuations differ then k+c and k−c have identical valuation. If s≥2 then (16) forces v(c)=2s−1≥3 whereas v(n−2)=1, the same contradiction. This closes the last case.
