# Comparing the two repairs at a reflecting wall

**Theorem.** Let n≥3 be odd, K=n−1, m=K/2, and put

    s_i=(gcd(2i+1,n)−1)/2,
    M=max{min((d−1)/2,(e−1)/2) : d,e divide n and gcd(d,e)=1}.

Use r=0 at primes, r=1 at proper prime powers, and r=M+2 otherwise. On the fast summand the orders 0 through K+r already have **all** the elementary divisors of the complete record. Consequently the original two-sheet rational observation matrix has

    dim ker through n+1+r ≤ 1 + e(n),
    full rank by n+2+r+e(n),

where e(n)=floor((n+1)/8) except e(7)=0. One can replace e(n) by n−1−ρ whenever the [slow quotient](PERIOD.md) at any higher precision has dimension ρ. Here M≤(√n−1)/2. These conclusions use the entire unchanged passive generator.

The proof compares a collision in the original binary test with **every** possible correction at the next significant digit. Matching two local descriptions of the correction forces its values to propagate between rings. This is the original comparison, collision, minimal repair and closure procedure applied to linear tests. The corrections are unknown coordinates of an initial difference, never actions on the host.

## 1. The collision and its first consequential repair

Use the conventions of [SHARP](SHARP.md), which gives the complete fast elementary divisors 1 and 4. Calculations below split the odd roots over an unramified extension. All ranks descend. Let C be the density generator, Y the integral reading and T the ordinary fast generator in residue. At order K the binary kernel is already the complete binary kernel, by [STAIRS](STAIRS.md). At each nonzero root λ of Q_m its parameters are

    α_{i,λ} on S_λ={i:Q_i(λ)=0},    Σ_i α_{i,λ}=0.

Each corresponding row is the full reflecting vector Q_j(λ) times α_{i,λ} split at the zero i. Here Q₀=1, Q₁=X+1 and Q_{j+1}=XQ_j+Q_{j−1} over the residue field.

Suppose a primitive fast state has zero readings modulo eight through L=K+r. By [PRECISION](PRECISION.md) and the three-bit lemma in SHARP, any binary kernel vector has a lift Z with readings zero modulo four forever. More precisely take the exterior primary data at the lift τ of λ, with the depth-zero weighted sum exactly zero. Its coefficients can be lifted with that constraint since a nonzero endpoint coefficient is a unit. The exterior restriction G is τI modulo eight. Complete the rectangle as in PRECISION. The weighted depth sums then vanish modulo eight at every order of the completed trajectory ZG^j. Here and below this notation means evaluation on the chosen parameter.

The true trajectory differs from that completed trajectory by a computable wall term. Write π for the involution pairing (0,1),(2,3),…,(K−2,K−1) and fixing K. For each λ define the vector

    h_{i,λ}=α_{i,λ}/λ³ + α_{π(i),λ}/λ²,           h^j=Σ_λ h_{·,λ} λ^j.       (1)

In fact the radial sums of the completion divided by four reduce to h^j. To see this, use the power calculation of [UNIT](UNIT.md) on the endpoint matrix, with the commuting left and right operations in SHARP. On the paired indices its J in residue is π/λ since G≡τI modulo four, the reflecting radial matching is I+π, and 1+1=0. The singleton endpoint is inactive. Thus U_K divided by four acts there by (J+J²)/λ, using odd n. The weights are odd. The wall discrepancy C Z−Z G divided by four is supported only at depth K, with value λh_{i,λ} in residue. Indeed the reflecting mismatch is the depth sum multiplied by the traverse argument minus two, reducing to λ. At the split corner the discrepancy is doubled and h_{K,λ}=0. In particular that divided discrepancy is fast in residue. The completion is fast modulo eight: its projection to the slow summand intertwines modulo eight with an invertible G, whereas the slow operator is nilpotent modulo eight.

Subtract such a lift from the proposed state and divide by two. The residue again lies in the order-K kernel. Subtract twice a lift of this second residue in the original coordinates. Its contribution vanishes modulo eight throughout. Thus after division of the outputs by four the complete remaining freedom is exactly an ordinary binary fast state x⁰. Writing E_K for injection into depth K off the diagonal (the K-th entry of the injected vector is zero), the necessary and sufficient residue equations are

    x^{j+1}=T x^j + E_K h^{j+1},             Y x^j + h^j = 0,     0≤j≤L.       (2)

The recurrence need only be used for j<L. This is a reduction of a single initial-state problem. The apparent source is fixed by (1).

## 2. What every successful repair must pay

Let m_i^j denote the sum on fast row i. The ordinary fast identity YT=D(Y+m) from STAIRS and Σ_i h_i^j=0 give

    m_i^j + h_i^j = c_j,        0≤j<L,

for one common scalar sequence c, since D kills exactly the constants. Write g_i=Q_{s_i}, H_i=Q_i Q_{K−i}/g_i and B_i=Q_i/g_i. With X denoting forward shift, the following identities hold on the available window:

    (H_i(X)c)_j = Σ_λ B_i(λ) h_{i,λ} λ^j,         0≤j<s_i+r.                 (3)

Here is a direct transfer calculation. The row has two paths of lengths i and l=K−i. The forced path is the length-l one starting at the reflecting endpoint. Its sum transfer from that endpoint is

    1ᵀ(XI−T_l)⁻¹ e₀ = (Q_l+1)/(X Q_l).

Indeed sum the resolvent equation and use the opposite endpoint entry 1/Q_l by the tridiagonal cofactor. The empty path has transfer zero. Multiplication by H_i kills both homogeneous parts. For an input of form λh λ^j, the resulting response polynomial is H_i(Q_l+1)/Q_l evaluated at λ, times h λ^j. This follows also by subtracting consecutive powers in H_i(X) and using H_i(T_l)=0, so evaluation at a pole requires no division. Adding H_i h gives (3).

Multiply (3) by g_i. For 0≤j<r this yields the simpler common comparison

    z_i^j := ((Q_i Q_{K−i})(X)c)_j
           = Σ_λ Q_i(λ) α_{π(i),λ} λ^{j−2}.                              (4)

In particular z_i=z_{K−i}. Its possible rates are supported on the active sets of the **two** indices π(i) and π(K−i). More precisely the same finite sequence has two representations, one using each set. At i=0,K it is zero by the singleton. At i=1 it is zero because π(1)=0. At internal i the two odd labels, up to sign modulo n, differ by four. Their gcds with n are coprime. Hence the shorter representation has at most M rates.

The sum of all z_i^j is zero. For each λ the neighbor values Q_{p−1}(λ) and Q_{p+1}(λ) at any active p are equal to the same nonzero scalar, independent of p. This follows from the Laurent formula and periodicity modulo the odd root order. Now use Σ_p α_{p,λ}=0. Reflection therefore forces z_m^j=0, or U_K(X)c=0 on the r available shifts, since Q_m²=U_K in residue.

## 3. Closure by neighboring comparisons

For 0≤i<m the product in (4) is U_K+U_{K−2i−1}, by the path recurrence. Consequently

    z_{i+1}^j = z_i^{j+2}+z_{i−1}^j,     1≤i<m,     0≤j<r−2.               (5)

This uses U_{t+2}+U_{t−2}=X²U_t, with U₋₁=0 at the middle. If r=M+2, the vanishing of the two preceding sequences gives at least M initial zeros at the next one. Its shorter representation and the Vandermonde identity force it zero on the entire r-window. Starting at 0 and 1 proves z=0 everywhere. For a prime power M=0, the same conclusion holds directly without (5).

If r≥2 the first two shifts of U_1,U_3,…,U_{K−1} now kill c. Each is monic of odd degree with only odd terms. Triangular substitution kills c₁,…,c_K, and U_K kills c₀ and the remaining entries successively. With c=0, consider a matched pair i,p. At least one, say i, has s_i≤M since the corresponding odd labels differ by two. Equation (4) on row p isolates α_i at its s_i frequencies, with nonzero neighbor weights. Thus α_i=0. Equation (3) on row p then kills α_p, since B_p is nonzero on the simple roots of g_p. The singleton is inactive. This contradicts primitivity.

For a proper prime power take **just r=1**. Active indices all lie in the single class 2i+1≡0 modulo the underlying prime, so their mates are inactive. At each active row (3) and its reflection have exactly the same left side. On their common active roots B_i and B_{K−i} agree and are nonzero: in fact Q_i=Q_{s_i} Q_j(z^d+z^{−d}) with d=2s_i+1 and 2i+1=d(2j+1), and Q_j(0)=1. Hence equality on the first s_i shifts gives α_i=α_{K−i} by Vandermonde. The sum constraint now forces α_m=0. Its mate is inactive. Thus (3) at m gives Q_m(X)c=0 on the entire available window. Write c_j=Σ_λ a_λ λ^j by simplicity. From (4) at j=0 and z=0,

    Σ_λ Q_i(λ)² a_λ = 0,     0≤i<m,

since the depth vectors are symmetric. This matrix is the entrywise square of an invertible polynomial evaluation matrix. So c=0 and (3) kills every α as before. At primes the original binary kernel is already zero.

## 4. Removing fast–slow cancellations

The absence of a primitive fast state invisible modulo eight through K+r proves that all fast Smith valuations there are at most two. They are exactly the complete-history valuations, since the binary deficiency is fixed and all those directions persist modulo four. Thus every later fast row is an **integral** combination of the rows through K+r. Indeed the nested full-rank row lattices have equal index. The same holds for the block starting at order two, since the fast generator is an integral automorphism and its determinant is a unit. This integrality is why there is no precision loss in the remaining comparison.

Consider a rational row relation on the retained full stack through n+1+r. Work over the 2-adic integers and take a primitive relation. Its coefficients p₀ and p₁ are subject to the slow constraints in [PERIOD](PERIOD.md). If they vanish in residue, the remaining coefficients may still form a relation among the high fast rows when r>0. To count correctly, **select** nK rows from orders 2 through n+1+r forming a basis of their fast row lattice. Such a subset exists by reduction in a basis of that lattice. Keep only these rows and orders 0 and 1 (drop the conserved bin at positive orders). Any relation on this selection with p₀,p₁ even has all coefficients even by the integral combination property. Therefore reduction of its saturated relation lattice injects into the possible p₁ residues, since p₀ is even on the slow graph. Their dimension is at most e(n), or n−1−ρ by the quotient test. There are N−1 selected rows. This proves the claimed kernel bound, and every incomplete stack gains at least one rank per subsequent order by JOINT.
