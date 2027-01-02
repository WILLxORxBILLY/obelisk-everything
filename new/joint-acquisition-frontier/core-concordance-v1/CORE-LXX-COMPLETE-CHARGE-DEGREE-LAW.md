# Core LXX — complete degree law for the unannounced charge sector

Core LXIX determined fixed/adaptive overhead after degree n−2. Here the initial bank is no longer fixed. We derive the least polynomial degree required at every support cap, both quadratic types, including the earlier even-cardinality hypothesis. This is complementary to the fixed/adaptive pricing, not an unconditional circuit lower bound.

Let n≥4 be even, V binary with nondegenerate polar B and quadratic refinement q. The nonzero grade sets S0,S1 have sizes Z=2^(n−1)+ε 2^(n/2−1)−1 and O=2^(n−1)−ε 2^(n/2−1), ε=±1. Unknown support Y⊂S0 or Y⊂S1, sector not announced, |Y|≤M. All parity moments L_Y(f)=Σ_{x∈Y}f(x) for available degree≤d zero-constant Boolean functions may be used, even adaptively. We seek exact injectivity. Since all such readings are supplied, no adaptive strategy limited to this degree can distinguish an equal full bank.

## Theorem
For unrestricted supports, M=0 is trivial at degree 0. For M≥1 the exact least degree is
- floor(log₂ M)+1 if M<2^(n−2);
- n−1 if 2^(n−2)≤M<max(Z,O);
- n if M≥max(Z,O).

For even supports, M≤1 is trivial. For 2≤M<2^(n−2), the least degree is floor(log₂ M)+1. For M≥2^(n−2), the least degree is n−1, with no degree-n requirement. In both models the reported cap can be larger than the actual largest support without changing this formula.

## Proof for d≤n−2
If two supports collide, their difference vector on nonzero grades annihilates all nonconstant monomials of degree≤d. Extend it to 0 by its parity so the constant also annihilates it. By Boolean dual-code orthogonality (LXVI), this is a nonzero Boolean polynomial of degree≤n−d−1. Any nonzero degree≤k Boolean polynomial on n variables has at least 2^(n−k) nonzero values. Elementary induction: f=g+x_n h; when h is zero, its weight is twice the weight of the lower-dimensional g; otherwise every point on which h=1 contributes at least one of the two values, and deg h≤k−1. This proves the weight bound. Thus the extended difference has at least 2^(d+1) points, while any two cap-M supports have extended difference size ≤2M+1. If M<2^d, these inequalities are inconsistent.

Attainment in the unknown-sector model, not merely on arbitrary unconstrained supports: choose a nonzero neutral a, q(a)=0, and v with B(a,v)=1. Such a exists for either nondegenerate form in n≥4. Choose any (d+1)-dimensional U⊂a⊥ containing a, which exists for d≤n−2. The affine flat A=v+U misses zero and is partitioned into pairs x,x+a. Every pair switches charge since
q(x+a)+q(x)=q(a)+B(a,x)=1.
Thus Y0=A∩S0 and Y1=A∩S1 each have exactly 2^d points. Their union has vanishing moments on every polynomial of degree≤d: restriction to the (d+1) affine coordinates has degree≤d, hence the parity sum is zero. Both supports obey the size cap as soon as M≥2^d; both obey even cardinality as soon as d≥1. Therefore the threshold is exact. For even supports at d=0, there are no nontrivial readings; M≥2 admits unequal supports, whereas M≤1 admits only empty.

## At the final two levels
For d=n−1 the only nonzero annihilating extended word is the constant one. Its nonzero support is the entire grade space; it forces the sole collision pair (S0,S1) in the unrestricted unannounced-sector model. This pair is admissible exactly at M≥max(Z,O). In the even model it is never admissible because Z is odd. At d=n all nonzero point indicators are available, so every support is determined. Combining yields the theorem.

## Native rank-eight consequence
In E and U, max(Z,O)=135. For cap M=1,2,4,8,16,32,64 the minimum degree is respectively 1,2,3,4,5,6,7; for M≥135 it is 8. Under even cardinality the degree stays at 7 forever after M=64. A balanced affine-flat obstruction realizes every earlier threshold with exactly the cap number of grades in each charge sector, no independently supplied stochastic law. Thus the nonlinear visibility boundary is controlled by the native quadratic charge and the critical binary exponential 2^d, with the final distinction controlled by the all-grade constant word. These are precise bridges between the geometric charge split, finite entropy/identifiability, and question resources.

Replay core70-degree-law.js constructs a nested sequence of neutral-axis affine flats at all d=0,…,n−2 for both canonical quadratic types through n=10, checking the balanced supports and the parity of every queried monomial. The proof is valid for all even n≥4. The underlying Reed–Muller distance/duality is classical; the balanced charge-compatible witness and exact saturation law for the stated Obelisk model are the contribution being tested. No native .obl, Lean compilation, total computational-time advantage, quantum realization, or priority claim is made. Core LVII 799017a15f53058b8f2121bcc458d583efa07402 gives the earlier unrestricted support law; LXVI 442f588e39bcf4bfef211abb0d035e0b93681996; LXIX e816c382c2d9bf4c5a95a946be466623815ce54b.
