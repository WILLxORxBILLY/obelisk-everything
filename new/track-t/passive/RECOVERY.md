# The first missing row returns over the rationals

**Theorem.** For every odd composite n, write p for the least prime divisor, d=n/p, s=(d−1)/2. On the actual passive grid the derivative rows have maximal rank through

    n−s+1.

This passes the exact binary threshold of [BINARY](BINARY.md). For n≥15 the entire first binary relation space has dimension (p−1)/2. Its possible first-derivative coefficients are exactly the reflected pairs of point masses at indices i with d dividing 2i+1, excluding the center. None lifts to a primitive relation modulo 32. Here and below constant tests at positive orders are discarded. At n=9 the [exact line certificate](README.md#native-nine-ring-replay) already suffices by the rank cap.

## The short polynomial that forces sparsity

Let n=2m+1, K=2m, q=(p−1)/2. Suppose n≥15, so s≥2. Reduce the full relation modulo 2. By STAIRS §1, p₀=0. Drop order zero and shift down by one using fast invertibility. The fast degree is l=n−s=K−t where t=s−1. Use c,f from BINARY for the shifted relation, so that c=p₁+f⁰. By STAIRS §3 c is symmetric and

    f_i+f_{K−i} = h_i H_i     (i<m),

where h_i can only be a scalar at i=s+jd, 0≤j<q, zero elsewhere. Indeed the maximal noncentral gcd is d. Since Σ f_i=0, f_m is the sum of these multiples.

Use X=z+1/z, Z=z^d+z^{−d}=X Q_s², Q_m=Q_s Q_q(Z). On the full reflecting path the center test gives

    c = p₁,m 1 + f_m(D)e_m.

To see this, extend the two equal path tests at m by zero. After the first D step of e_m the center value is zero and remains zero by symmetry in characteristic two. Thus the ordinary D powers give the deleted-path powers as needed. In the cyclic representation of BINARY this says C=p₁,m Q_m²+Q_m f_m modulo X Q_m².

For any regular i (gcd(2i+1,n)=1), (1) in BINARY now gives Q_m dividing P_i. After division,

    f_m+(p₁,i+p₁,m)Q_m ≡ Q_i (P_i/Q_m)   mod X Q_m,    deg(P_i/Q_m)<m−t.

Multiply by Xʲ/Q_i for 1≤j≤t and take the coefficient at degree m. This yields

    [X^{m−1}] (X^a f_m / Q_i mod Q_m) = 0,     0≤a<t.                  (1)

For i=s+jd the Laurent formula gives Q_i=Q_s Q_j(Z) and Q_{K−i}≡Q_i modulo Q_m. Therefore

    f_m ≡ Q_s A(Z)² mod Q_m,      A = Σ_{j<q} h_{s+jd} Q_j.

Write B=A² mod Q_q, of degree <q. Dividing out Q_s in (1) gives the top t tests on B(Z)/Q_i modulo Q_q(Z), of degree dq. Thus its reduced representative has degree <dq−t. Whenever i≤t is regular, multiplication back by Q_i cannot wrap around this modulus. Consequently Q_i divides B(Z). The substitution z↦z^d permutes the nontrivial (2i+1)-st roots modulo inversion, so Q_i divides B itself.

* For p≥7 take i=q−1,q−2. Both are regular and their Q polynomials are coprime, of total degree 2q−3≥q.
* For p=5 and d≥11 take i=4. For p=3 and d≥7 use either i=s−1 or s−2 with 2i+1 prime to 3. Both candidates are prime to d.
* For n=15,25,35 the following small tests suffice. Each entry lists the coefficients on B in the basis 1,Z,… from (1) after cancelling Q_s, namely the coefficient at X^{dq−1} of X^a Z^j/Q_i modulo Q_q(Z) for each j.

| n | (i,a) | coefficients |
|---|---|---|
| 15 | (3,0) | 1 |
| 25 | (1,0), (3,0) | 11, 10 |
| 35 | (1,0), (5,0) | 11, 01 |

Hence B=0. Since Q_q is square-free and deg A<q, all h_i vanish. In particular f_m=0, c is constant and each remaining f_i must be a multiple of H_i. Exactly the reflected scalar multiples on the specified sparse set are allowed by degree, and each such choice works. Since H_i(0)=1 the same sparse pattern gives p₁ modulo constants.

## Two tests on the original slow graph

Use the invariant graph in [LIFT](LIFT.md) over the 2-adic integers. Reparametrize each row by its volume-weighted mean w_i on its own sheet. This is an integral change of coordinates invertible modulo two since the half-row weights after doubling have odd sum. Denote the read and induced generator in these coordinates by S,G. Write S₀ for the reading on constant rows. Its E column i equals r_i on j<i and (i+1)r_i at i. Its I column equals r_i on j>i and (n−i)r_i at i. The exact graph is constant along rows modulo 2, with diagonal density equal to w_i modulo 4 by the doubled weights.

We detail the precision of the first derivative. At cut k, the current into row k−1 in doubled mass units is

    4k Σ_j (x(k,j)−x(k−1,j)),

summed over j<k for E, j≥k for I. Divide the current divergence at i by r_i² for E, r_i(2n−2i−1) for I. Thus G is divisible by 4 and G/4 reduces to the odd-cut pair sum on E and zero on I since k(n−k) is even. Write h_i for the sum of the two w values in the odd-cut pair containing i, zero on the singleton, on each sheet independently. In residue,

    (x(i,j)−w_i)/2 = h_i (T_i−T_j) on E,   h_i (T_{K−i}−T_{K−j}) on I,
    T_i=i(i+1)/2.

Indeed the graph time derivative is zero modulo 4. At off-diagonal sites the radial term divided by two is h_i in residue. The reflecting second difference of the triangular number is one, and the correction vanishes at the diagonal. This also shows (S−S₀)G=0 modulo 16 since the image of G/4 is paired.

In G modulo 16 one may use constant rows for computing SG modulo 16. The omitted corrections are 8 times a sum of transfers at odd cuts. On I the two triangular profiles differ by a constant on an even number n−k of sites, so that correction vanishes. On E the two S₀ columns at each odd cut coincide modulo two, killing the correction. Consequently SG is divisible by 8. Explicitly, for Δ_k=w_k−w_{k−1}, the residue of SG/8 is the sum of the following contributions, using zero-based bin indices.

* E, odd k contributes Δ_k on all bins j<k−1, and also at k−1,k if k≡1 modulo 4.
* I, odd k≡n−2 modulo 4 contributes Δ_k on k−1,k.
* All other contributions vanish.

For E divide the difference of normalized S₀ columns at an odd cut by two. The coefficients on the pair are (k/r_{k−1}−1/r_k)/2 and −(k+1)/(2r_k), both congruent to (k+1)/2. For I the factor is k(n−k)/2 times the column difference in residue, zero at even cuts. In particular all higher SGʲ, j≥2, vanish modulo 32.

Any rational relation can be scaled to an integral primitive one at 2. Its restriction to the graph implies p₀ divisible by 8 since S has full row rank in residue. We may test p₁ against SG on any input in ker S. Every residue vector in ker S₀ lifts there by the same full rank.

First use I inputs supported on pairs (1,2),(3,4),…,(K−1,K), constant on each pair. They belong to ker S₀ in residue. Their differences at odd cuts are arbitrary by successive substitution starting with w₀=0. Hence p₁ must be equal across every odd cut k≡n−2 modulo 4. No two sparse indices are adjacent. Using reflection as well, the only possible surviving indices are

    i≡0 mod 4 for n≡1 mod 4,       i≡3 mod 4 for n≡3 mod 4.

Next take a vector a on E constant on each pair (0,1),(2,3),…,(K−2,K−1), zero on the singleton and on I. Write a_{2j}=a_{2j+1}=b_j. Lift to a+2u in ker S. The triangular profiles vanish for a, so Sa=S₀a modulo 4. At every odd cut k, the adjacent reading difference on a is 2k a_{k−1} modulo 4. On u its residue is the E difference alone. Hence Δ_k u_E=a_{k−1} modulo 2.

For a itself, G a is divisible by 16. Odd-cut transfers after division by 16 are killed by S₀ in residue. Even-cut transfers survive only for k≡2 modulo 4 and affect only bins k−1,k, which miss every surviving index. Indeed the error in each density on a is divisible by 4 and the even cut has another factor of two. Therefore SG(a+2u)/16 on the remaining indices reduces just to SG u/8. The I term misses them, and the E formula gives

    Σ_{j≥i/2} b_j     for i≡0, n≡1,
    Σ_{j≥(i+1)/2} b_j for i≡3, n≡3.

These nonempty tails have distinct starting indices because the sparse set excludes both endpoints and in the second case i≤K−3. They are independent. Thus p₁ must vanish modulo constants, contradicting the binary classification of every nonzero relation. This proves the theorem.

The argument leaves the next collision unresolved. Once f_i can contain X H_i, a zero first-derivative coefficient need no longer kill the entire binary relation. No changed generator or additional sensor entered either test.
