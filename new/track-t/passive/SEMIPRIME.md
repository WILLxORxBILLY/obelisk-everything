# The exact final order on every odd semiprime

**Theorem.** For distinct primes p,q≥5 and n=pq, the full fast lattice occurs by order n, i.e. η₁=0. On the actual passive grid the first full rank is **n+2 for every odd semiprime**, including squares and factors of three. The implication from fast to full uses the slow impulse. It still permits several independent directions at the last order.

The key is a square root of the common sequence. It changes the one remaining comparison per active row into evaluation of consecutive monic polynomials on the opposite factor. Throughout we use [REPAIR](REPAIR.md) and [TRANSFER](TRANSFER.md) in a splitting field of characteristic two. The construction refers only to an invisible initial difference on the original host.

## 1. Closure of the reflected test

Assume a fast collision through K+1, K=n−1. Write z_i for (4) of REPAIR on shift zero. We first show every z_i is zero. This step works also for n=p^a q^b, a,b positive, with p,q≥5 distinct.

By reflection and the center and endpoint equations z₀=z_K=z_m=0. If z_i≠0, the labels of the two mates π(i), π(K−i) must both be active. Up to sign modulo n these are d and d+4ε for ε=±1. After naming the primes appropriately, p divides d and q divides d+4ε. Neither neighbor label d±2 is divisible by either prime, since 2 and 6 are units. Thus the row l with label d and its reflection K−l have inactive mates. Comparing (3) of REPAIR on those two rows proves equality of all their amplitudes. Indeed their B values on their s_l common simple nodes are one, and the first s_l shifts give an invertible evaluation matrix.

At the mate of K−l the other comparison uses label d−4ε up to sign, divisible by neither prime since q does not divide eight. Thus z there is zero. If that mate reaches index zero, use z₀=0 directly. The weights of each amplitude in the two comparisons are identical, since both neighbors of an active row have Q value √λ at its node λ. Hence z_i=0 too, a contradiction.

## 2. Take the square root before comparing rows

Return to n=pq. Put M=Q_m, m=K/2. Write the common sequence of TRANSFER (2) as a proper fraction c=C/M². By REPAIR §3, z_i=0 gives the zero shifts of the tests U₁,U₃,…,U_{K−1}. By triangularity c₁,c₃,…,c_{K−1} vanish. Since M² is even in X and deg C<K, all even-degree coefficients of C vanish (c_j is the coefficient of X^(−1−j)). Consequently

    c = X Σ_{μ:M(μ)=0} t_μ²/(X+μ)².

Indeed C/X is a square and M is simple. If μ has order pq, no noncentral row contains μ. Therefore P_m(μ)=0 by TRANSFER (1), and C(μ)=0. Only orders p and q can contribute.

Consider any reflected pair whose odd label is a multiple of p below n. At least one row i of the pair has an inactive mate, since q cannot divide both neighbor labels. Set g=Q_{(p−1)/2} and G_i=Q_i Q_{K−i}. Equation (3) of TRANSFER gives

    P_i = [G_i c]₊ mod g.

Indeed B_i=1 mod g, and taking the first deg g negative coefficients after division by g tests exactly the remainder of the polynomial part. The remaining comparison z_{π(i)}=0 gives

    0 = Σ_{λ:g(λ)=0} λ^(3/2) P_i(λ)/g'(λ).

Here the residue of P_i/g is α_{i,λ}/λ³. The square root of this last equation is Σ √P_i(λ)/g'(λ)=0, since g'(λ)=λ^(−3/2).

At every root μ of M the derivative of X G_i vanishes. In fact G_i=M²+U_{K−2j−1} for j=min(i,K−i), and the latter U has only odd powers. Thus the proper part of G_i c consists only of double poles, of coefficients μ Q_i(μ)² t_μ². Those on g vanish. At λ on g the terms of c from g need care. Although G_i has a double zero there, a term of c can have a double pole. Its product contributes

    λ Q_i'(λ) Q_{K−i}'(λ) t_λ² = t_λ²/λ²

to the polynomial part at λ. Thus the exact square-root comparison is

    0 = A_p + Σ_{μ of order q} √μ t_μ B_i(μ),
    A_p = Σ_{λ of order p} √λ t_λ.                                    (1)

Here we used Σ 1/(g'(λ)(μ+λ))=1/g(μ) by partial fractions. The common term A_p must be retained.

## 3. The center identifies the two common terms

The same comparison at the mate of the center gives A_p+A_q=0. Indeed P_m(μ)=C(μ)=μ M'(μ)² t_μ². Taking the square root of the zero-shift comparison gives exactly that sum.

For labels p(2j+1)<pq, the B values on the q nodes are Q_j(y_μ) with y_μ=w^p+w^(−p), μ=w+w⁻¹, by the Laurent formula. This remains true for the reflected choice. The y_μ are distinct because powering by p permutes the q roots of unity. Thus (1) for j=0,…,(q−3)/2 is a square evaluation matrix on consecutive monic polynomials. Its right side is the constant A_p. As Q_j(0)=1, the unique solution satisfies

    Σ_{μ of order q} √μ t_μ f(y_μ) = A_p f(0),      deg f < (q−1)/2.        (2)

The analogous formula holds after exchanging p,q.

## 4. A single mixed pair pays twice

Write s=(p−1)/2, t=(q−1)/2, h=Q_t and order p<q. Denote the common value A_p=A_q by A. Interpolating (2) at zero gives

    √μ t_μ = A/(y_μ h'(y_μ)) = A √y_μ,       t_μ = A g(μ).

This uses h(0)=1 and y_μ=μ g(μ)². Likewise t_λ=A h(λ) at the p nodes.

There is exactly one matched pair of active noncentral rows. In a pair the first label d is 1 mod 4, the second d+2. For each orientation of p,q there is exactly one odd d in [1,2n−1] with one prime dividing d and the other dividing d+2, by the Chinese remainder theorem. Neither d=2n−1 nor d=2n−3 qualifies. The two d values are interchanged by d↦2n−2−d, so exactly one is 1 mod 4. Call the p row of the matched pair l. All other reflected pairs of p rows except l,K−l have equal amplitudes by §1. The sum constraint at λ of order p therefore gives

    P_l(λ) + P_{K−l}(λ) = P_m(λ) = t_λ²/λ²,

using equality of the derivatives of M and g at λ. The reflected row K−l has inactive mate. Thus the center cancels precisely the double-zero contribution computed in §2. As Q_l(μ)=√μ on every q node (its mate is a q row), this leaves

    √P_l(λ) = A Σ_{μ of order q} μ g(μ)/(λ+μ).                          (3)

To evaluate this sum let C_j(z+z⁻¹)=z^j+z^(−j), and put d=t−s. On q nodes C_d(μ)=√μ g(μ), since 2d=q−p. Hence the right side of (3) is A times the proper part of X² C_d(X)/h(X) evaluated at λ, by the residue formula h'(μ)=μ^(−3/2). The numerator has degree t−s+2, so the polynomial part is zero except at s=2 where it is one. On p nodes C_d(λ)=√λ h(λ). We obtain

    P_l(λ) = A² (λ⁵ + [p=5]).

But z at the mate of l is zero, so

    0 = Σ λ³ P_l(λ) = A².

Indeed Σ λ⁸=(Σ λ)⁸=1 since g has second coefficient one. For p=5 the two roots of X²+X+1 have cubes one and their sum of cubes vanishes. This proves A=0.

Now c=0 by (2). All rows with inactive mate have zero amplitudes by the first s_i tests. The center sum forces the two remaining rows to vanish too. Thus η₁=0. This argument only needs necessary equations of the transfer, and uses no assumption on disjoint spectra.

## 5. Returning to the actual high stack

Apply [IMPULSE](IMPULSE.md) §4 at r=1. Class 1 is excluded since neither prime is three. Class 3 would require n=65 or 85, of classes 1 and 5. Classes 5 and 7 require n=35 or 55, and 35 is class 3. At 55 the original [transfer certificate](transfer.json) gives η₀=0, which already proves the full staircase. Thus every such product first reaches full rank at n+2. Squares and products involving three follow from IMPULSE directly.

[triple.py](triple.py) checks the unreduced transfer on example pairs and verifies the exceptional 55 computation. [pair.py](pair.py) checks the polynomial operations in the common-term contradiction independently. The all-size conclusion uses the argument above, not extrapolation of those checks.
