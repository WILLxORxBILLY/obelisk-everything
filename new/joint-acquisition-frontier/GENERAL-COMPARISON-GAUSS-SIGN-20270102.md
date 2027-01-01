# From the Pfaffian comparator to all binary comparison tables
2027-01-02 UTC. Written algebraic reduction, exact arithmetic replay; no new native/Lean or physical claim. Extends the latest [algorithm walkthrough M7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0aba421ca3405ee0acfa2166b32ffde287c597e0/algorithm-20261223/joint-closure/LEDGER.md) from all-anticommuting Majorana parents to arbitrary alternating comparison forms and real equal-weight binary signed contacts.

## General setup
V=F2^d, B alternating (possibly degenerate), q quadratic with polar B. Choose ordered basis e_i and ordered grade lifts g_v in a real twisted group algebra with independent basis indexed by every v∈V. Multiplication g_a g_b=(-1)^c(a,b) g_(a+b), where c is the bilinear triangular multiplication exponent: its diagonal entries q(e_i), entries below diagonal B(e_i,e_j), above diagonal zero. Then c(v,v)=q(v) and c(a,b)+c(b,a)=B(a,b). This follows by commuting ordered parent marks, not by stipulating pairwise anticommution. Associativity follows directly by bilinearity. Such a signed algebra and choice of grade basis is supplied as in the earlier C086 charge-lift theorems. Actual physical coherence and source-bound occurrence are independent.

For k factors F_j=(g_{p_j}+(-1)^{e_j}g_{q_j})/sqrt(2), the two terms can be any signed grade monomials. To compute the coefficient of g_t in their ordered product, write v_j(z)=p_j+z_j(p_j+q_j) with z∈F2^k. Then
```
2^(k/2) [g_t]F_1...F_k
  = sum_{z : A z = t+sum p_j} (-1)^Q(z)
A_j=p_j+q_j
Q(z)=sum e_j z_j + sum_{i<j} c(v_i(z),v_j(z)).
```
This is exact in the formal signed basis. Q is quadratic over F2. It does not require equal parent square signs, invertibility or nondegeneracy for the coefficient identity itself.

## Exact polynomial evaluator
Solve the affine constraint by binary elimination. If infeasible, coefficient zero. Otherwise z=z0+Lx for x∈F2^m, m=k-rank A. Set h(x)=Q(z0+Lx)+Q(z0). Let the polar form of h have rank 2s and radical R. If h(r)=1 for any radical vector, the sum is zero by pairing x with x+r. If h vanishes on R, split into s symplectic pairs a_i,b_i and m−2s radical basis vectors. In one pair the sum is 2(-1)^{h(a_i)h(b_i)}. Multiply the independent factors:
```
[g_t] product = 0
  or (-1)^(Q(z0)+sum_i h(a_i)h(b_i)) 2^(m-s-k/2).
```
Constructive polynomial algorithm using only exact binary elimination and evaluation of the quadratic polynomial. The supplied simple code recomputes polar evaluations and is not the asymptotically optimized implementation; no new O(k^3) complexity claim for that code. A direct matrix congruence implementation uses polynomial-time linear algebra without expanding 2^d grade monomials.

## All coefficients are organized by one affine support
For reachable t, choose z0 affine-linear in t (right inverse on im A). The polar form on ker A is independent of t. For each fixed r of its radical, h_t(r)=Q(z0(t)+Lr)+Q(z0(t)) is affine-linear as a function of t. Nonzero coefficients occur exactly where every such equation vanishes; hence the support is either empty or an affine binary subspace. Every nonzero coefficient has the SAME absolute magnitude given above. This holds even for a nonunitary product (possibly zero).

If every contact is unitary in the canonical algebra involution g_v* = g_v^(-1), in particular B(p_j,q_j)=1 and q(p_j)=q(q_j) (here q() is the quadratic refinement, q_j a parent grade), then the trace at identity gives squared coefficient sum one. Indeed g_p* g_q + g_q* g_p=0, so the normalized two-term factor is unitary. The uniform-support count is exactly
```
|supp|=2^H, H=k-2m+2s.
```
The coefficient-squared formal distribution has Shannon entropy and every positive Rényi entropy H bits, conditional only on that canonical coefficient/trace convention. No actual measurement law has been derived. Appending one such unitary factor can change H by at most one: the support is contained in the union of two translates of the old support, and its inverse has exactly two terms too, giving the reverse bound. Thus an exact algebraic entropy-growth law holds for arbitrary comparison matrices within this signed-contact rule. H is an integer when contacts unitary because support cardinal and norm force the formula. This is **not** the original population entropy, entanglement entropy or physical dissipation.

## Relative word comparison
Given two unitary words U,V of such contacts, compute identity coefficient of U*V by the same algorithm (the inverse is a signed two-term factor, since each parent is a signed unitary monomial). Allow global signs separately. If the coefficient is +1 or -1, then all other coefficients vanish by norm one, so V=±U. Conversely equality up to sign gives that coefficient. This is an exact polynomial decision of relative sign equivalence on arbitrary B in the formal basis. Singular B can leave non-scalar central elements: equal conjugation alone only implies central difference, and does NOT guarantee V=±U. For nondegenerate B the center consists of scalars because every nonzero grade has a probe anticommutes with it. Thus equal conjugation there does imply ± equivalence.

## Provenance and limits
This generalizes the current M7 Pfaffian evaluation beyond the all-anticommuting chart by direct quadratic cancellation, and joins the old C4-Helix signed lift, critical exponential, F09 rank, Wave8 Clifford/fermionic correlation and Pauli memory work through exact affine support. Relative sign Gaussian/Wick evaluation, Clifford state coefficient quadratic forms and polynomial classical simulation are established antecedents, e.g. [Dehaene–De Moor 2003](https://arxiv.org/abs/quant-ph/0304125). The particular arbitrary comparison-table formula is a direct scoped extension, not a claim to have invented Clifford simulation. It does not handle arbitrary continuous unequal amplitudes, external measured branches with general weights, moving-actor coherent quantum controls, arbitrary G-crossed associators, or unrestricted Hilbert realizations. A supplied signed charge algebra need not describe an enacted physical object.

## Independent exact tests
700 pseudorandom words of 1–12 factors on comparison tables of dimensions 2–8 with arbitrary triangular c, including nonunitary and degenerate cases. Independently expand the full formal basis using dictionary multiplication and compare 4,066 coefficient queries to the Gauss evaluator. In all 490 nonzero products check equality of absolute nonzero coefficients and affine-closure of support by exhaustive pairs; the other 210 are zero products. All passed. This is exact integer arithmetic on the unnormalized product, not arbitrary precision floating point and not a fresh native or Lean run. Replay file: [gauss-contact-verify.js](gauss-contact-verify.js). 
