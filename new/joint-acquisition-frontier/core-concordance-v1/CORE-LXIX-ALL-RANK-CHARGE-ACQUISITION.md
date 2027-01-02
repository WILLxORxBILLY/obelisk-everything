# Core LXIX — all-rank charged/neutral acquisition law, including the even-support promise

Core LXVIII solved the unknown charge-sector question for the actual rank-eight charts. Both quadratic types and all even ranks n≥4 admit exact formulas, and the prior even-support promise changes the optimal acquisition. This separates charge shape, chosen admissibility, and the exponential dimension of a full response space.

## The contract
V binary dimension n=2m≥4, nondegenerate quadratic q of Arf invariant δ; write ε=(-1)^δ, N=2^n, b=N/4, t=2^{m-1}. A set Y of at most M nonzero grades lies in one unannounced charge sector. Its parity moments on all zero-constant polynomials of degree≤n−2 are supplied. Supplemental questions are zero-constant Boolean polynomials. Initial observations are fixed; extra queries may be fixed or adaptive. We distinguish the optional promise of even cardinality from the unrestricted model.

The neutral nonzero and charged populations are respectively Z=2b+εt−1 and O=2b−εt. The collision pairs are indexed by nonzero affine words w(x)=c+B(a,x), exactly as in LXVIII. For a≠0 the charged and nonzero neutral intersection sizes are
O_w=b−ε(t/2)(1−(-1)^{q(a)+c}), Z_w=2b−c−O_w.
Proof: the quadratic Gauss sum is ε·2^m (diagonalize into hyperbolic/anisotropic planes and multiply their four-term sums). Translating by a gives the signed linear-character transform, then splitting the affine hyperplane gives the formula. When a=0,c=1 the collision pair is the two full sectors.

## Unrestricted subset size
| Quadratic type | First cap | Intermediate cap(s) | Full-affine cap | Constant cap |
|---|---:|---:|---:|---:|
| split, ε=+1 | b (N−1 pairs) | b+t−1 (Z pairs) | b+t (O pairs) | 2b+t−1 (one pair) |
| nonsplit, ε=−1 | b (N−1 pairs) | none | b+t (N−1 pairs) | 2b+t (one pair) |

At the first cap, c=q(a) and a≠0. A fixed supplemental panel has a kernel in the (n+1)-dimensional ambiguity space. To avoid this first set, its nonzero elements must satisfy q(a)+c=1. A subspace on which a quadratic takes value one on all nonzero elements has dimension ≤2, by the three-independent-vectors polar contradiction. A 2-plane exists using a positive charged pair a,b and c=0 throughout. That plane also avoids the additional split-stage c=1,q(a)=0 words. Once all N−1 nonconstant linear parts with both c are admitted, the largest permitted kernel is the constant line; once the constant joins the collision list it is zero.

Consequently, for either Arf type, the exact extra fixed-bit profile is:
- 0 for M<b;
- n−1 for b≤M<b+t;
- n for b+t≤M<max(Z,O);
- n+1 for M≥max(Z,O).

The exact adaptive overhead is 0 below b and 1 at or above b. Degree n−1 suffices for the adaptive extra until the constant cap, after which degree n is necessary. Fixed extra degree≤n−1 needs n at every ambiguous cap before the constant cap (its kernel contains the constant line, and any other member would admit one of the first graph pair), and is impossible beyond that cap. Arbitrary fixed linear functionals on the ambiguity space are realized as XORs of the n omitted-coordinate monomials of degree n−1 plus the full monomial of degree n. Thus this is an exact query result, not a statement about compilation costs.

## Even-support version (the earlier Core LV promise)
If both possible supports are required to have even cardinality, then c must vanish: O_w is always even for n≥4, Z_w≡c mod2, and the neutral full sector has odd size. Therefore the entire ambiguity space is now V, rather than V⊕F₂. The only new collision caps are
- b: all Z nonzero neutral a (q(a)=0);
- b+t: all O charged a (q(a)=1).
This is independent of Arf type apart from counts.

First stage: safe kernel must contain only charged nonzero vectors, hence maximum dimension two by the same quadratic argument and the same positive charged plane. All-stage: safe kernel zero. Exact fixed extras are 0 below b, n−2 from b through b+t−1, and n at or above b+t. Adaptive extras remain 0 or 1; degree n−1 suffices everywhere because the constant ambiguity is forbidden. No degree-n query is needed. The original positive charged pair exists for n≥4: if a is charged, hot partners fill a hyperplane coset and their q-level cannot be uniformly zero (its quotient polar rank n−2≥2). Choose a charged hot partner.

In actual rank-eight E/U charts this sharpens the unknown-sector overhead:
| M | unrestricted fixed | even-support fixed | adaptive (both) |
|---:|---:|---:|---:|
|0–63|0|0|0|
|64–71|7|6|1|
|72–134|8|8|1|
|≥135|9|8|1|

The earlier degrees already reveal sector-specific answers. The extra cost is entirely due to an unmarked global choice of charge sector. The critical exponential remains: the full affine ambiguity space has 2^(n+1)−1 nonzero differences; when parity-even is promised it has 2^n−1. Fixed panels and adaptive decisions have drastically distinct resource requirements; no claim about total polynomial runtime in n follows, because the supplied degree bank and explicit candidate decoding can be exponentially large.

Replay core69-all-rank-charge.js verifies all affine words in both canonical quadratic types through n=10, the even collision restrictions, and explicit positive charged safe planes. The paper proof establishes arbitrary even n≥4. This is an algebraic model with exact charge, not a physical measurement claim or native .obl execution. Standard Reed–Muller duality and quadratic Gauss sums are prior art. The exact growth law in this native acquisition contract is the candidate contribution. Dependencies: LXVI 442f588e39bcf4bfef211abb0d035e0b93681996; LXVIII ccb18217789664e5a1eb9315fa97a19310c886c1; Core LV aede1eb15ee25a69aedd7435696626f687621ab2.
