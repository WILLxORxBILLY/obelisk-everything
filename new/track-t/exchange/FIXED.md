# One fixed exchange setting works generically, at every size

**Theorem 1.** Fix n≥2 and any 0<r₀<…<rₙ₋₁, with arithmetic mean faces. In the actual half-diagonal two-sheet arena write L(g)=A+gB for free transport and mean-volume partner exchange. Keep the original n-bin pooled read R. Then

1. There are at most D=(n²−n+1)(n²−n+2)/2 exceptional complex g, counted here as distinct settings, at which the time record is noninjective. At every other setting the complete initial state is determined by *one constant-setting trace on any positive interval*. In particular almost every positive g works simultaneously for any countable collection of hosts.
2. For the standard grid, every positive transcendental g works at every n. There is also an explicit computable positive rational choice at each size, even inside any prescribed positive open interval. The same conclusions hold for algebraic rings.
3. No uniform deletion of all exceptional positive settings is possible over arbitrary real increasing rings. See [the persistence proof](PERSISTENCE.md).

This is generic in the **one physical model parameter**, with every volume and link otherwise fixed. It is not an assertion at g=0, g=1 or every rational setting on the grid. It does not bound the rank saturation time by n+2 for the passive record.

## 1. Two different symmetries

Use amounts u, V diagonal with V_E(p,q)=r_p, V_I(q,p)=r_q for p>q, and r_i/2 on both diagonal halves. At this point rings need no common normalization. A uses the conductances r_i in depth and f_i=(r_i+r_{i+1})/2 in radius. B pairs E(p,q) with I(q,p), conductance the mean of their volumes. Both matrices are self-adjoint negative semidefinite in the inverse-volume inner product. R sends half to each endpoint, so RB=0. Let N=n(n+1).

Pair p,q has B eigenlines of equal densities (eigenvalue 0) and opposite amounts (eigenvalue −b_pq), where

    b_pq = (r_p+r_q)²/(2 r_p r_q) = 2 + (r_p−r_q)²/(2 r_p r_q).

This includes diagonal pairs with b=2. Write o_pq for unit amount in E and minus one in I. These opposite-amount vectors all vanish under R. We need to see them *after* transport.

For an amount vector v with Rv=0 let M_i be its radial marginal and d_i its E minus I diagonal amount. Define a cut read K(v)_i as −4 times the prefix sum of RA v through i divided by r_{i+1}−r_i. By [the exact face calculation](../TRANSPORT.md), for j=i+1,

    K(v)_i = (M_i+d_i)/r_i + (M_j−d_j)/r_j.                      (1)

Let U be the unsigned incidence map (Uz)_i=z_i+z_{i+1}. For any off-diagonal combination ∑a_pq o_pq this gives K=U diag(1/r) M with M=∑a_pq(e_p−e_q). This map is injective on zero-sum M. Its only possible kernel is the alternating vector ((−1)^i r_i), whose sum is nonzero by strict ascent. On the diagonal combination ∑a_ii o_ii it instead gives K_i=2(a_ii/r_i−a_jj/r_j).

**Ray lemma.** For any single b>2, RA is injective on ker(B+bI). Indeed b fixes r_p/r_q>1 uniquely. In the corresponding graph a vertex has at most one larger and one smaller neighbor. Strict ascent rules out cycles, so zero divergence M forces every edge coefficient to vanish by leaf stripping. This handles all accidental multiplicities, including geometric rings. For b=2 the only RA-dark line is

    z = ∑ r_i o_ii.

Let P be the orthogonal projection onto the b=2 eigenspace. PAP in the basis o_ii is diagonal, since distinct diagonal cells have no direct link. Its i-th entry is −∑_{l adjacent face to i}(1+f_l/r_i), the mean of the two signed diagonal exit entries. The first is strictly below −2 and the last strictly above −2. Thus z is **not** an eigenvector of this compression.

## 2. No dark fast branch

Suppose along real g→+∞ there are unit dark eigenvectors u with eigenvalues λ for which |λ|→∞. In the weighted norm, distance from λ to g spec B is ≤‖A‖ by the eigen-equation. Pass to a subsequence with λ=−gb+δ, b>0 fixed, δ bounded, and take limits u→v, δ→δ₀. Then

    Bv=−bv,   Rv=0,   RAv=0,   P_b A v=δ₀ v,

where P_b projects onto ker(B+bI). The third equality holds before taking the limit since RB=0, and the last follows by projecting the eigen-equation. The ray lemma rules out b>2, and the diagonal compression rules out b=2. Hence **every dark eigenvalue is uniformly bounded for real g sufficiently large**. This says nothing yet about slow modes.

## 3. Why a bounded obstruction must be constant

Work with the maximal N-row minors of the vertical stack [λI−A−gB; R]. Each is a polynomial in g and λ. One is the monic characteristic polynomial in λ. A common zero at fixed g is exactly a dark eigenvalue. If infinitely many g are exceptional, the minors have a nonconstant common monic divisor H in ℂ(g)[λ]. Otherwise a Bézout identity for gcd 1, after clearing denominators, would confine all exceptional g to finitely many zeros of a nonzero univariate polynomial. Since H divides a monic polynomial over ℂ[g], Gauss's lemma (or integral closedness) puts H in ℂ[g][λ], and monic division preserves its divisibility of all minors there.

For real g large every root of H is a dark eigenvalue, hence bounded by §2. All coefficients of H are therefore polynomials in g bounded along a real half-line. They are constant. In particular some fixed λ₀ is dark for **every** real g.

One does not need simplicity, analytic eigenvector choices or eigenvalue ordering. Take distinct real g_j→0 and dark unit eigenvectors u_j at λ₀, and extract a subsequence u_j→u. Then Au=λ₀u and Ru=0. Taking the inner product with u in the j-th equation gives g_j ⟨u,Bu_j⟩=0. Thus ⟨u,Bu⟩=0 and Bu=0 by negative semidefiniteness. This uses compactness of the unit sphere, not orthogonality of the u_j.

## 4. A common slow eigenvector cannot hide

Bu=0 means one density X_pq shared by E(p,q) and I(q,p). For λ₀=0, connectivity on each sheet forces constants and pairing identifies them. R detects this common constant. Otherwise at the origin the E and I equations read

    λ₀ X₀₀ = 2(f₀/r₀)(X₁₀−X₀₀) = 2(X₁₀−X₀₀).

Thus X₁₀=X₀₀=0. Induct on p+q. At a known zero off-diagonal pair (p,q) with all preceding layers zero, the two equations on the next layer are

    (f_p/r_p) X_{p+1,q} + X_{p,q+1} = 0,
                X_{p+1,q} + (f_q/r_q) X_{p,q+1} = 0.

The determinant is positive. When p=n−1 the absent variable is omitted and the first equation suffices. At a diagonal pair the only forward entry is X_{p+1,p}, forced to zero by either equation. Every next-layer cell has a predecessor. This proves u=0, a contradiction. The argument even gives the unobservable common-eigenvector exclusion without using R at nonzero λ. Together §§1–4 prove generic observability.

## 5. Finite budget and usable setting selectors

A time trace on a positive interval is equivalent by analyticity and Cayley–Hamilton to the stack R L(g)^j through N−1. Failure is equivalent to the invariant kernel containing a complex eigenvector. The initial ranks are n and 2n−1 by (1) on the diagonal differences. A stall is permanent. At a good setting extend an independent row list by entire successive blocks, taking only new pivots until N. After the first two blocks at most m=N−(2n−1)=n²−n+1 further blocks are needed. A row in order j≥1 has degree ≤j−1 because RB=0. The largest possible sum of degrees occurs for one pivot per further block, giving D=m(m+1)/2. The fixed list has a nonzero polynomial determinant of degree ≤D. Every exceptional g is a root. In fact the sum of terminal blind dimensions over all exceptional g is at most D, since a rank loss of h forces determinant vanishing to order at least h by constant row reduction at that point.

For algebraic rings the polynomial has algebraic coefficients, proving the transcendental assertion. To pick a rational setting in an interval, take D+1 distinct positive rationals in it and return the first exact full-rank test. Each test can stop on saturation or a stall. For the rational grid a direct, deliberately large choice avoiding all rank searches is also possible. Take an integer H clearing the denominators of A and B, M=max(1,‖HA‖₁+‖HB‖₁), and

    C = N! · 2^N · M^(N(N−1)),       g = 1/(C+1).

Using rows of 2R(HL)^j, the absolute coefficient sum of any N-row determinant using j≤N−1 is at most C by the column norm and the determinant expansion. At least one such determinant is nonzero as a polynomial. The rational root theorem excludes this reduced denominator. Bit cost of the denominator is O(N log N+N² log M). This is an existence certificate, not a stable operating recommendation. A smaller rational can be tested directly. No positive lower bound on sensitivity follows from these selectors.
