# Core LXVI — exact nonlinear observation depth of the charged and neutral native orbits

## General theorem
Let q be a nondegenerate quadratic refinement of an alternating form on binary V of even dimension n≥4. For c∈{0,1} define S_c={x≠0:q(x)=c}. Take F_d the Boolean polynomials of degree ≤d with zero constant term. Then the least degree at which arbitrary indexed Boolean answers on S_c can be interpolated is **n−2**, for either charge sector. This holds for both quadratic types. It is a degree result, not a claim about native time or physical complexity.

Proof: a vector w indexed by S_c annihilates all readings from F_d precisely when its extension to all V, assigning at 0 the XOR of its entries and elsewhere zero, annihilates all Boolean polynomials of degree≤d, including 1. This is a one-to-one correspondence. The full degree≤d code has orthogonal complement the degree≤n−d−1 code: the product of any monomials from those two spaces has degree at most n−1 and hence even total parity on V. The dimensions sum to 2^n, proving equality independently of a coding-theory citation.

For d=n−3, q (charged support) and 1+q (neutral support including 0) are nonzero degree-two dual words, so neither evaluation map is surjective. At d=n−2 a dual word is affine. A nonzero affine function has support V or an affine hyperplane. No affine hyperplane lies inside S_c∪{0}: on its direction W of dimension n−1 the restriction of B has rank n−2≥2. If the hyperplane excludes zero, constancy of q on it would force B|W=0 by polarization. If it includes zero and every nonzero point has charge 0, the same argument applies. If it includes zero and every nonzero point has charge 1, the polar form would equal 1 on each independent pair of W. This is impossible on a dimension≥3 space: choose independent a,b,c; B(a,b)=B(a,c)=1 would imply B(a,b+c)=0, contradictory. Thus no nonzero dual word survives and the map is surjective. QED.

## Stronger plus-type result (n≥6)
At degree n−3 exactly one linear relation survives in either orbit of the split/hyperbolic quadratic type. To prove this, write q=Σ e_i f_i in coordinates under a hyperbolic basis.

For charged support, a quadratic dual word g vanishes on all nonzero neutral points. Its constant vanishes too, by restricting to a 3-dimensional totally isotropic subspace (degree-two sums vanish, only 0 could contribute). Evaluate at single basis vectors and all two-basis-vector sums except the matched pairs. This leaves only coefficients of e_i f_i. The neutral points with two full matched pairs force every coefficient equal, so g=0 or q.

For neutral support, g vanishes on every charged point. For coordinates from distinct hyperbolic pairs j,k choose a spare pair i (at least three pairs). Evaluate g at h=e_i+f_i and h plus either or both selected coordinate vectors from j,k; all four are charged. Their XOR forces that cross-pair coefficient zero. Then evaluating h and h plus any coordinate in another pair forces every linear coefficient zero. Finally g(h)=0 forces every matched coefficient equal to the constant. Thus g=0 or 1+q.

## Actual native E/U
The original eight axes with q(e_i)=1 and the published polar matrices give 120 charged and 135 nonzero neutral grades, each split type. Exact degree filtration in both charts:
| Degree d | Charged rank / 120 | Neutral rank / 135 |
|---|---:|---:|
|1|8|8|
|2|36|35|
|3|84|83|
|4|111|126|
|5|119|134|
|6|120|135|
|7|120|135|
|8|120|135|

At degree 5 it is precisely overall parity that is unobserved in each sector, by the unique dual word above. All other independent linear answer vectors are available. Degree 6 removes the last obstruction. The critical binary exponential 2^8−1 still describes the unrestricted nonzero grade space; splitting by the actual native charge gives 120+135=255, with different polynomial interpolation prices. On the unrestricted space the interpolation degree is 8, so actual charge restricts the observation problem substantially. If one restores unknown mixing of sectors, do not treat the separate saturation results as a joint degree-6 guarantee.

## Relation to the other lanes
LXV reconstructs the bilinear polar form from native covariance, LXIII prices static reciprocal nonlinear questions, LXIV distinguishes an equivariant dynamic carrier from a fixed linear gauge. LXVI now fixes where complete per-charge observation becomes possible. This is the exact observation-space statement required before one tries to compile the queries as native changes or derive Markovian expression states. It uses no independent physical probability or imposed real geometry. The actual .obl compiler must still generate/evaluate nonlinear readings with its declared access contract; the script proves algebraic ranks, not action count.

Replay core66-charge-sector-degree.js checks canonical quadratic forms of both types at n=4,6,8,10 and the two actual eight-root charts. Standard Reed–Muller duality and hyperbolic normal form are prior mathematical machinery. The exact native-sector filtration and its relation to reciprocal expansions are candidate applications, not a priority claim. No Lean compilation or hardware execution is claimed.
