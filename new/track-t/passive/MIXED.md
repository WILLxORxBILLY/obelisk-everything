# Exact first full order on mixed towers

**Theorem.** Let q≥5 and p be odd primes, a,b≥1, Q=q^b, p>3Q and p≡1 modulo Q. On the unchanged passive grid n=p^a Q the complete normalized fast lattice has η₁=0. The first full rational order is **n+2**. The exponent a is unrestricted. For each fixed q,b the congruence supplies infinitely many primes by Dirichlet's theorem, though that existence result is unnecessary for the proof.

The previous mixed-grid endpoint results covered semiprimes and 3 times a prime power. Here two different prime powers may both be repeated. The calculation allows collisions between the sheets. It does not determine how many independent directions arrive at n+2.

## 1. Compare the two members of each reflected pair

Work in a splitting field in characteristic two, in the notation of [TRANSFER](TRANSFER.md). Assume a collision through K+1 on the normalized fast part, K=n−1. Use [SEMIPRIME §1](SEMIPRIME.md), which applies to both prime powers. All z tests vanish. Consequently, as in §2 there,

    c = X Σ_{M(λ)=0} t_λ²/(X+λ)²,             P_m(λ) = t_λ²/λ².              (1)

Here P_i is the numerator of the amplitude on row i, g_i=Q_{s_i} its denominator, M=Q_m, m=K/2. Write D_i=gcd(2i+1,n). A node has order d if it is z+1/z with z of order d. The roots of g_i have all nontrivial orders dividing D_i. Call a row active when D_i>1. At every active row the zero z test on its mate gives

    Σ_{g_i(λ)=0} λ³ P_i(λ)=0.                                               (2)

Indeed the mate's path value is √λ and the weight in REPAIR (4) is λ^(−2), while α_{i,λ}=λ³ P_i(λ)/g_i'(λ). The derivative is λ^(−3/2). This also applies at the center.

The two reflected rows have the same path product G_i=Q_i Q_{K−i}. If a row has inactive mate, its numerator is the unique remainder

    P_i^0 = [G_i c]₊ mod g_i.

Every noncentral active reflected pair has at least one such row. If both primes divide its label, both mates are inactive. Otherwise only the other prime can divide a neighbor label and cannot divide both neighbors. Here the two possible mates have labels congruent up to sign to 2i+1±2. This includes the endpoint cases with inactive label one.

For a matched pair of active rows i,j, their divisors are coprime powers of opposite primes. On roots λ of g_i,

    P_i(λ)=P_i^0(λ)+(D_{i←j}P_j)(λ),
    (D_{i←j}P_j)(λ)=Σ_{g_j(μ)=0} μ³ P_j(μ)/(λ+μ).                          (3)

To check the formula take the first s_i tests in TRANSFER (3). The self term has proper part P_i/g_i as B_i=1 on g_i. The mate term at μ has residue μ B_i(μ)P_j(μ)/g_j'(μ)=μ³ P_j(μ)/g_i(μ), using Q_i(μ)=√μ by adjacency. Multiply the proper part by g_i and take the polynomial part at λ. The divided difference cancels g_i(μ). This proves (3), including the normalization of both powers of μ.

By center balance, P_m(λ) is the sum of all noncentral P_i(λ) with g_i(λ)=0. Indeed M/g_i takes value one on shared roots. Reflected baseline terms cancel. Thus only the D terms in (3) contribute, and t_λ is zero whenever the order of λ has both prime factors.

## 2. Use the complete small-factor family of row tests

Put s_λ=√λ t_λ in this section (distinct from a row degree). For a row with an inactive mate and divisor D>1, taking the square root of (2) gives

    0 = Σ_{ord λ | D} s_λ + Σ_{ord μ ∤ D} s_μ Q_i(μ)/g_i(μ).               (4)

Here and below only nontrivial orders occur. For completeness, at the nodes of M the derivative of XG_i vanishes since G_i=M² plus an odd polynomial. In [G_i c]₊ evaluated on g_i, the double zero against the matching double pole contributes t_λ²/λ². The other nodes give the terms μ Q_i(μ)² t_μ²/(λ+μ)². Taking square roots and summing with 1/g_i'(λ)=λ^(3/2) gives (4) by partial fractions. Replacing i by its reflection does not change (4).

Let h=Q_{(Q−1)/2}. At labels Qe<n for odd e prime to p, (4) gives a Fourier equation on the p^a-th roots of unity. Define

    W(1)=Σ_{ord λ | Q} s_λ,
    W(z)=s_λ/(z^Q+z^(−Q)),    λ=(z+z⁻¹)², z≠1.

Then Σ_z W(z) z^(Qe)=0. In fact the reciprocal pairs supply the quotient Q_i(λ)/h(λ) by the Laurent formula. The labels cover every unit frequency up to sign. The finite Fourier transform is invertible since the group order is odd. Thus W is constant on each fiber of z↦z^p.

For every 1≤r≤a, on all nodes of order p^r the balance (3) gives

    P_m(λ) = B_r(λ)/h(λ),     deg B_r < deg h.

Indeed the mixed pairs that contribute depend only on r, and their simple poles all belong to h. The square of W is therefore λ² B_r(λ)/h(λ)³. For r≥2 fix any fiber at this order. It gives p distinct values λ since the inverse fiber is disjoint. For r=1 use the identity fiber without 1, giving (p−1)/2 distinct values. In either case the number exceeds 3 deg h by the assumed size inequality. If the common square is c₀, the polynomial

    X² B_r + c₀ h³

vanishes identically by degree. Its constant coefficient forces c₀=0. Thus all p-power amplitudes t_λ vanish. This step uses no conjecture on the span of reciprocal functions.

## 3. A rank-one return and the exceptional fifth roots

Take a mixed pair with i on the p side and j on the q side. Put g_i=Q_s, 2s+1=p^r. For indeterminate Z define

    F(Z) = Σ_{g_i(λ)=0} λ³/(Z+λ)
         = 1+Z+Z² U_{s−1}(Z)/Q_s(Z).                                     (5)

The second equality follows from polynomial division, Σλ=Σλ²=1 and ZQ_s'+sQ_s=U_{s−1}. By the congruence, Q divides s. At every nontrivial Q-node μ, Q_s(μ)=1 and U_{s−1} has at least a double zero. More precisely the coefficient of (Z+μ)² in F is (s mod 2)/μ. Indeed with Z=z+1/z one has U_{s−1}=(z^s+z^(−s))/Z. Write z^s+z^(−s)=(z^s+1)²/z^s and use (dz/dZ)/z=1/Z.

The kernel of D_{j←i} D_{i←j} before the weight ν³ on its input is

    Σ_λ λ³/((λ+μ)(λ+ν)).

It equals **one** on every pair μ,ν of q-side nodes, by the divided difference of (5), using the derivative for equal nodes. Hence the return has rank one on arbitrary inputs and vanishes on every admissible P_j by (2). Dropping the linear term in (5) would give the wrong unrestricted operator.

Now P_m(μ) on any q-power node is the sum over its contributing mixed pairs of D_{j←i}P_i. By (3) the return just eliminated allows us to replace P_i by P_i^0. From §2 only q-power t_ν remain. Thus

    P_i^0(λ) = Σ_ν ν Q_i(ν)² t_ν²/(λ+ν)².

For each ν, the coefficient in its image involves the derivative in ν of the preceding divided difference. This vanishes for ν≠μ, since F agrees to first order with 1+Z at both points. At ν=μ it is the quadratic coefficient in (5). This evaluation uses the series coefficient, not division by two. Since Q_i(μ)=√μ whenever the mate j is active at μ, summing gives

    t_μ²/μ² = P_m(μ) = ε_μ μ t_μ²,                 ε_μ ∈ {0,1}.

A nonzero t_μ requires μ³=1. In the path parametrization these nodes have order three or five: μ=1 has order three and the other two roots solve Q₂=0. Only order five is possible here. If q=5, use (4) for labels p^a and 3p^a. Both occur below n, with divisor p^a, and their two quotient functions are 1 and 1+C_{p^a}(μ), where C_d(z+1/z)=z^d+z^(−d). Powering by p^a permutes the two fifth-root nodes, so the two equations force both s_μ to vanish. This closes the exceptional case for every b.

We have c=0. Each inactive-mate row vanishes. On every mixed pair (3) and the rank-one return force P_j=0 and then P_i=0. The center vanishes by balance. This contradicts a nonzero transfer collision, proving η₁=0.

## 4. The full stack

Apply [IMPULSE §4](IMPULSE.md). For classes 1, 3, and 5 or 7 modulo eight the necessary support conditions respectively require 3 and 5, 5 and one of 13 or 17, or one of 3 and 5 together with one of 7 and 11. None is possible: the only candidate with q=5 in the second case would need p>15 and p≡1 modulo 5, excluding 17. Thus the last slow impulse cannot be produced by the fast columns. Full rank holds by n+2 and conservation excludes any earlier order. This does not settle the kernel at n+1.

**Independent check.** Run `python mixed.py`. On the 151·25 grid the actual matched rows 1736 and 1737 have divisors 151 and 25. Computing their round trip from the TRANSFER polynomial parts, before any simplification, gives the constant return equal to the XOR of input coefficients 1 and 5 (degrees starting at zero). The kernel has dimension eleven and is exactly the constraint (2). The repeated-pole identity is checked modulo the square and cube of Q₁₂. The altered divisor 149 violates the required vanishing of U at the 25-nodes. These are checks of the proof mechanism only.
