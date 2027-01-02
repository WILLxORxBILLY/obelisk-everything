# Two neighboring paths settle the order n test on every 3p grid

**Theorem.** At g=0 on the original odd-ring grid, for every prime p≥5 and n=3p the cumulative rational rank is maximal through **order n**. The order-n kernel therefore has dimension n. At every n=3p^a with a≥1 the kernel through n+2 has dimension at most one and the rank is full by **n+3**. These conclusions still allow loss at order n+1.

We use the notation of [PREFIX](PREFIX.md), [TRANSFER](TRANSFER.md) and [REPAIR](REPAIR.md). The proof uses the actual matching of the wall error. The only finite obligations specific to the first assertion are local polynomial calculations modulo (X+1)^8 in [triple.py](triple.py).

## 1. What the two p rows force

Let n=3p, K=n−1, m=K/2, s=(p−1)/2, g=Q_s, h=Q_{s−1},

    H=1+Xg²,       M=Q_m=gH.

All calculations in §§1–3 are in characteristic two. Suppose a primitive relation through n exists. As in PREFIX §1 the first two coefficients vanish in residue, and the shifted relation on the fast columns has degree at most K−1. Its form is

    cᵀ y + Σ f_i(X) m_i,       deg f_i < K−1,       Σ f_i=0.

Here X shifts sequences, m_i is a radial sum, and the test at time zero is understood. It also annihilates the divided lifts of REPAIR on the same window. The two-order shift multiplies each forced single-frequency input by an invertible scalar. All other initial corrections obey the ordinary relation.

The coefficient c is symmetric modulo constants. Write it as a sum of w_x φ(x) over roots x of M, with φ_j(x)=Q_j(x), using STAIRS §3. The explicit ordinary path tests of TRANSFER §3 yield

    f_i = Σ_x w_x x (Q_i(x)+H_i(X)/B_i(x))/(X+x) + H_i b_i,
    deg b_i < s_i−1,     H_i=Q_i Q_{K−i}/g_i,    B_i=Q_i/g_i.

Indeed the displayed particular tests give the right values on both paths and all differences are multiples of H_i. A nonpositive degree bound forces zero. Only rows s,K−s,m may have nonzero b_i, since every other s_i is at most one. The particular tests on reflected rows coincide. Put u=b_s+b_{K−s}, of degree ≤s−2. Then

    f_m=H_s u,        w_x x=f_m(x)/M'(x).

The second identity follows by evaluating the middle particular test, x M(X)/(X+x), at its own node. Since H_s=Q_{K−s}=g Q_2(Xg²), the weights w_x x vanish on g and equal u(x)/H'(x)=x u(x) on H. At every inactive row i the degree cap on f_i kills its leading coefficient, giving

    Σ_{H(x)=0} u(x)/(H'(x) Q_i(x)) = 0.                              (1)

## 2. A three-coefficient restriction

For a root λ of g, use equal inputs h_s=h_{K−s}=1 at frequency λ, plus value λ on the two mates a=π(s), b=π(K−s), zero elsewhere. These are the h in REPAIR after rescaling. In the particular tests the correction E_i(λ) of TRANSFER §3 contributes its nonconstant part

    x (1+B_i(λ)/B_i(x))/(x+λ).

The constants cancel by the zero sum of inputs. Only x on H matters, disjoint from λ. The two active corrections cancel since their B values agree at all nodes of M. Their H_i b_i terms contribute exactly u(λ), since B_s(λ)=B_{K−s}(λ)=1. The mates have b_i=0 and Q_a(λ)=Q_b(λ)=√λ. Thus

    u(λ)/λ^(3/2) =
        Σ_{H(x)=0} u(x)/(H'(x)(x+λ)) ·
          (1/(g_a(λ) B_a(x)) + 1/(g_b(λ) B_b(x))).                   (2)

Precisely one mate has g_i=X+1 and the other has g_i=1. Indeed their odd labels up to sign are p±2. The contribution from x=1 has poles of order at most two at λ=1. At x≠1 we may replace each 1/(g_i(λ) B_i(x)) by 1/Q_i(x) at a cost, after division by x+λ, of at most a simple pole there. This uses (x+1)/(λ+1)=1+(x+λ)/(λ+1). The two reciprocals sum to

    Xg/(g²+X) = X²g/(X+1)²      on H away from 1.

Here Q_a,Q_b on the nodes equal Q_{s−1},Q_{s+1} in some order. The equality follows from the path recurrence and Xg²=1.

For fixed λ use the polynomial Y(X)=X² u(X) g(X)/(X+λ) of degree at most p−2. The remaining sum is the sum of residues of Y/((X+1)²H) at roots of H other than 1. There is no residue at infinity. At 1, H has a simple zero with derivative one. The residue there is a linear combination of the first three Taylor coefficients of Y with coefficient one on the quadratic term. When expanding g(X)/(X+λ) at X=1 the only third-order pole in λ has coefficient g(1)=1 in that quadratic term. Thus (2) forces

    u(λ)=λ^(3/2) R(λ)/(λ+1)³,      deg R≤2,     R(1)=u(1).              (3)

No claim on the lower pole coefficients is needed. Since λ^(3/2)=λ h(λ) and g is simple, this gives an ordinary polynomial identity

    (X+1)³u = X h R + g V,     deg V≤2,       [X²]V=[X²]R.              (4)

The last constraint is exactly cancellation of degree s+2. For each R the polynomial V is uniquely determined modulo (X+1)³, as g(1)=1.

## 3. Two tests that eliminate all seven nonzero R

If p≡2 modulo 3 use j=1,−2. Otherwise use j=−1,2. Both rows s+j are inactive. The path identity

    X Q_{s+j} Q_{s−j}=Xg²+C_j(X)²,     C_j(z+z⁻¹)=z^j+z^(−j),

follows by multiplying the Laurent formulas. Since |j| is 1 or 2, on H this gives (X+1)^(2|j|). Write t=X+1, a=2|j|. Isolate x=1 in (1), where Q_{s+j}(1)=1. On the other nodes substitute the product identity. Taking the residue at 1 of X u Q_{s−j}/(t^a H) as in §2 gives the necessary bit

    0 = u(1) + [t^a] (X u Q_{s−j} / (H/t)).                            (5)

The rational function before taking the residue decays as O(X⁻²) at infinity by the bound on deg u, also for negative j.

Only jets through t⁴ of u occur. By (4) all tests use Q polynomials modulo t⁸. The path recurrence has period dividing 24 there, since its two by two transition has cube the identity modulo t, and raising to the eighth power kills the remaining t term. The finite calculation therefore uses p=5,7,…,51 excluding multiples of three, covering every allowed class modulo 48. Representatives need not be prime for this purely local check. The following rows group identical results modulo 24. Each entry lists the integer encoding of R (constant bit first by significance) and the two values of (5), after the degree and R(1) tests.

| p mod 24 | R and test bits |
|---|---|
| 1 | 4 → 01 |
| 5 | 1 → 10 |
| 7 | 7 → 01 |
| 11 | 2 → 10, 4 → 01, 6 → 11 |
| 13 | 4 → 11 |
| 17 | 1 → 01 |
| 19 | 7 → 11 |
| 23 | 2 → 01, 4 → 11, 6 → 10 |

No nonzero R survives. Thus u=0 by (4) and its degree bound. All reflected multiples in PREFIX §2 vanish, contradicting primitivity. This proves the first assertion. The verifier also checks (5) by the full polynomial remainder, and (3) directly from the unsimplified paired terms of (2) on basis polynomials at selected primes.

## 4. A single extra fast block at every 3p^a

Now n=3p^a. Use REPAIR (3)–(4) with r=1. If the common value z_i=z_{K−i} is nonzero, the two mate labels, coprime at n, must be divisible by 3 and p respectively. Neither boundary case can contribute. Let the row of the 3 label be l. Its only node is 1. Its odd label d and the other mate label differ up to sign by four, so p divides one of d±4. Neither of d±2 is divisible by 3 or p, since p≥5. The mates of l and K−l are therefore inactive. Comparing (3) there shows the amplitudes of l and K−l are equal. But the other label d∓4 is divisible by neither 3 nor p, since p does not divide eight. Thus the z test at the mate of the reflected row is zero. This forces that reflected amplitude to vanish, a contradiction. This argument uses only label congruences at n. If an index reaches the fixed endpoint, the corresponding comparison with the boundary already gives zero.

All z vanish. Hence every row whose gcd is exactly 3 has zero amplitude by (4) on its mate. A row of gcd divisible by p can have only an inactive or a gcd-three mate. Thus on every active row the mate amplitude vanishes. Comparing reflected rows in (3) over their first s_i shifts now forces equal amplitudes by simple-node interpolation, as in REPAIR §3. Their sum constraint kills the center amplitude. Hence M annihilates the common sequence on the whole available window. Writing the sequence as a combination of its simple nodes, z=0 kills all coefficients by invertibility of the squared evaluation matrix (Q_i(x)²) for i<m. Equation (3) kills the remaining amplitudes. Thus η₁=0. The low-block theorem of PRIMES and JOINT give the stated n+2 and n+3 bounds.
