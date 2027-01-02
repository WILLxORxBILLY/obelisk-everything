# Exact fast increments at every power of two

**Theorem.** Let n=2^a≥4, n=2m, K=n−1. On the fast paths over the binary field the independent rows added at each order are

| order | gain |
|---|---:|
| 0 through K−1 | K each |
| K | m−1 |
| K+1 | m−1 |
| K+2 | 1 |

The full rational staircase on the passive grid is therefore **maximal through n−1**. At order n the rank is at least n²+1−q and through n+1 the kernel has dimension at most m+q, where q is the logarithmic allowance of [MIRROR](MIRROR.md). The binary schedule is exact for the fast system. The last two rational bounds can be strict.

## 1. A reciprocal identity with no missing leading power

In the binary formal series ring define

    b_l = Σ_{i=0}^l binom(2l+1,l−i)/Q_i(X).

Then b_l has initial term **X^l** for every l≥0. To see this let X=z+z⁻¹, so X has order two in t=z+1. The nonzero binomial coefficients correspond to signed sums of the set bits of 2l+1, identifying opposite sums. This follows by expanding the product of the signed monomials at each set bit in characteristic two. Fix the sign of the unit bit positive. Each exponent now has the form 1+2Σ_{b} ε_b b, where b runs over the binary powers in l. As Q_i=Q_{−1−i} by the Laurent formula, b_l is the sum over these sign choices of

    (1+z) Y / (1+z Y²),      Y=∏_b z^(ε_b b).

Write u_b=z^(ε_b b)+1, so Y=∏(1+u_b). Expand the expression as

    Y Σ_{j≥0} (z/t)^j (Y²+1)^j.

The j=0 sum is ∏(z^b+z^(−b))=X^l. For j>0 every monomial in (Y²+1)^j has exponents 2d_b with Σ d_b≥j. Multiplication by Y adds zero or one to each exponent. A zero resulting exponent cancels under sign summation. A positive exponent e produces

    (1+z^b)^e+(1+z^(−b))^e

of order b(e+2^v₂(e)). This is at least 2b for e=1 and at least 2b+2b d_b if d_b≥1, both for e=2d_b and e=2d_b+1. After the cost t^(−j) the order is at least 2l+j. This proves the identity, including convergence of the sign-summed series.

## 2. A triangular test for the missing reading

Use the fast paths of STAIRS. At order K the vanishing of the K+1 readings is equivalent to prescribing common radial sums c₀,…,c_{K−1} and having initial depth totals c₀ times the all-ones vector. Each pair of paths on row i has disjoint nodes, so its K sums prescribe the extended vector v_i, zero at i, uniquely. Write P_i=Q_i Q_{K−i}, and let Λ be the functional on polynomials of degree <K with Λ(T^j)=c_j.

Identify full depth columns with polynomials modulo X^n using D_depth as X and e₀ as 1, as in [EVEN §4](EVEN.md). At a node ξ of P_i the row eigenvector of unit sum is ξ/(ξ+X) times Q_i(X), since extending by zero introduces exactly ξ at the deleted site. Interpolate over those nodes using

    1/(ξ+X) = (P_i(ξ)+P_i(X))/((ξ+X) P_i(X)).

Thus after subtracting c₀ times the ones vector, the depth discrepancy is X times Λ applied in T to

    Σ_i (P_i(T)+P_i(X))/((T+X) Q_{K−i}(X))       mod X^K.

Here the quotient in T is polynomial. Pair i<m with K−i. We have Q_{K−i} ≡ Q_K Q_i modulo X^n and Q_K²≡1 there by reversal. Also 1+Q_K has order m. Remove that common factor and work modulo X^(m−1). Now P_i(T)=U_K(T)+U_{K−2i−1}(T). The common U_K terms disappear because Σ_{i<m}1/Q_i vanishes modulo X^(m−1) by EVEN §4 at size m (directly for m=2).

The remaining numerator before division by T+X consists of even powers. Its coefficient of T^(2d) for 1≤d<m is

    Σ_{i=0}^{m−1−d} binom(m−1−i+d,2d)/Q_i = b_{m−1−d}.

Indeed for l=m−1−d the coefficient is binom(2m−2−i−l,l−i), congruent to binom(2l+1,l−i) by the negative binomial identity and (1+x)^(2m)=1+x^(2m). After division the coefficient of T^(2d−1) is

    Z_d = Σ_{j=d}^{m−1} X^(2j−2d) b_{m−1−j}.

Its initial term is X^(m−1−d), since all later terms have strictly larger order. These m−1 coefficients form a basis. Therefore the discrepancy imposes exactly m−1 independent conditions on the K common sums. The nullity at order K is m.

At K+1 the extra common time requires P_i to kill the common sequence at shift zero. Subtracting the equations gives c₂,c₄,…,c_{K−1}=0 by the monic even U polynomials with equal constant term. The coefficient of T⁰ in the divided expression is X Z₁, zero modulo X^(m−1). Thus the Z_d force all odd c through K−2 to vanish. Finally the row recurrence determines c_K=c₀. This gives exactly one dimension, detected at K+2 by EVEN §4.

## 3. The early rows and the actual host

For any fast relation through K−1, the deleted-site formula in [BINARY](BINARY.md) for the cyclic coordinates C of c gives

    C + p_i X^(n−1) = Q_i P'_i mod X^n,        deg P'_i < n−2.

Consequently [X^(n−2)] C/Q_i=0 for every i. The reciprocals 1/Q_i span modulo X^(n−1) by §1, using b₀,…,b_{n−2}. This forces C a multiple of X^(n−1), hence constant as a vector. No f_i can then survive the disjoint path condition. The counts now give the announced gains.

For any putative primitive rational relation through n−1, the normalized exterior columns of PRIMES force the initial coefficient to be even, at all parities. Reduction of the other coefficients and a time shift give a binary fast relation through K−1, just excluded. This proves the improved maximal prefix. For orders n and n+1 take a subset of high rows independent on the fast columns modulo two. Their counts are K² and nK−m respectively. Choose matching unit pivot columns. Cancel these from both low blocks integrally and apply §2 of MIRROR unchanged, retaining 2n−q independent slow columns. Adding the counts gives the stated bounds.
