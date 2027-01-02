# A persistent obstruction on the actual prime-power grids

**Theorem.** For every odd prime p the normalized fast deficiency η₀ of [TRANSFER](TRANSFER.md) is **nondecreasing** along n=p,p²,p³,… . There is an explicit operator on just (n−1)/2 bits whose fixed-space dimension is η₀. At each new level the old operator is a quotient of the new one. Consequently the unit test for the passive staircase fails for every 3^a with a≥3, and for every power of 5, 7 or 11 with a≥2. For example η₀≥4 on the whole 3-power tower starting at 243. This is an impossibility for that proof strategy. The exact [rational line at 25](CARRY.md) is compatible with it.

## 1. Eliminate even the overlap variables

Take m=(n−1)/2 and M=Q_m as in TRANSFER. Write ord(x) for the order of z when x=z+z⁻¹ is a root of M. Define the center operator J_n on polynomials F modulo M. For each active i<m, write d=2i+1, s=s_i, g=g_i and B=B_i. Compute

    P_i = [Q_i² F/M]₊ mod g,
    R_i = X Q_{s−1} P_i mod g,
    E_i = X B/(Q_{i−1} Q_{i+1}) + M/g    mod M,
    J_n F = Σ_{i<m active} E_i R_i       mod M.                            (1)

The quotient M/g here is ordinary polynomial division. Both neighbors have labels prime to p. The correction M/g enforces cancellation on the common nodes.

As in [SQUARE](SQUARE.md), at a fixed point of the transfer the two reflected P inputs agree since their mates are inactive. Hence P_m=0. Conversely for equal inputs the only conditions are the active tests on one side and the formula determining F. The active tests give precisely the first line of (1) by taking polynomial parts after multiplying by g. One can replace Q_i Q_{n−1−i} by Q_i² since their difference is a multiple of Mg. In particular, at a root λ of g,

    P_i(λ) = Σ_{y : g(y)≠0} F(y) Q_i(y)² / ((y+λ) M'(y)),                 (2)

where y runs over roots of M. This follows by partial fractions since Q_i² vanishes twice at λ.

For the F equation take a root x of M outside g. The active pair cancels. Indeed both B factors are one modulo g and agree at x. Each mate's value on a root λ of g is √λ. The two mate remainders are therefore R_i and at x they give

    (R_i(x)/g(x)) (1/Q_{i−1}(x)+1/Q_{i+1}(x)) = E_i(x) R_i(x).

The quotient terms common to the two mates cancel in the sum, by expanding each polynomial part as the original fraction plus its proper remainder.

Now suppose g(x)=0. The two active factors equal one at x and have derivative zero there, since they are path polynomials in Xg². The values and derivatives of the two actual mate polynomials at x also agree. Indeed their indices differ by n−d, divisible by twice ord(x). The Laurent formula for Q and its derivative then agree term by term, and the change from z to X has nonzero derivative. In a term [B h]₊(x)/B(x) where h has simple poles on g, only values on g and the first derivative at x of B are needed. This follows immediately by expanding h in simple fractions. Hence both pairs cancel at x. And E_i(x)=0 since B(x)=1, Q_{i±1}(x)=√x and M/g takes value one. This proves the formula at all nodes, including the common ones. Equations (1) reconstruct the entire transfer kernel bijectively from J_n F=F.

## 2. Restricting to a smaller grid

Let l=p^b divide n with b≥1. Then on **all** input polynomials

    J_n F mod Q_{(l−1)/2} = J_l (F mod Q_{(l−1)/2}).                     (3)

To prove this, evaluate at x of order dividing l. Interpolate R_i in (1) on g and use (2). Only terms with g(x)g(y)≠0 occur. In those terms the factor R_i(x) can be expanded by

    R_i(x) = Σ_{λ : g(λ)=0} g(x) λ³ P_i(λ)/(x+λ),

since g'(λ)=λ^(−3/2) and Q_{s−1}(λ)=√λ. Likewise M'(y)=y^(−3/2), independently of n.

Sum over all nonzero multiples d of p modulo n up to sign. The odd labels 2i+1 below n give exactly these classes for the active i. Terms with d zero modulo l contribute nothing. Otherwise gcd(d,n)=gcd(d,l) since n is a p-power. Thus g is unchanged, and the coefficient at x outside g from E_i depends only on d modulo l up to sign. Indeed Q_i(x)²=(z^d+z^(−d))/x, and Q_{i−1}Q_{i+1}=Q_i²+X. In particular all factors except Q_i(y)² in the summand of (2) are constant over the lifts of each chosen label modulo l, with x,y,λ fixed.

Orient each class so that d reduces to the chosen representative modulo l. The n/l lifts of that oriented representative enumerate the classes above it once each. For y=w+w⁻¹ sum the factors

    Q_i(y)² = (w^d + w^(−d))/y.

The geometric sum vanishes if w^l≠1. Otherwise it gives the original value since n/l is odd. Thus precisely the smaller-grid formula remains. This proves (3) on every node of the smaller polynomial and hence in its quotient ring.

## 3. Consequences and checks

The restriction is surjective. Its kernel is invariant, so I+J_n has a block triangular form with quotient I+J_l. If the diagonal block on the restriction kernel has nullity δ, then

    max(δ, η₀(l)) ≤ η₀(n) ≤ δ+η₀(l).

The lower bound for the quotient follows by codimension of the image. The upper bound follows by mapping fixed vectors to the quotient. Adding the two nullities unconditionally would be wrong.

| p | n | new block δ relative to n/p | η₀(n) |
|---:|---:|---:|---:|
| 3 | 9 | 0 | 0 |
| 3 | 27 | 1 | 1 |
| 3 | 81 | 2 | 2 |
| 3 | 243 | 2 | 4 |
| 5 | 25 | 1 | 1 |
| 5 | 125 | 2 | 2 |
| 7 | 49 | 2 | 2 |
| 7 | 343 | 1 | 2 |
| 11 | 121 | 1 | 1 |
| 13 | 169 | 0 | 0 |

[layers.py](layers.py) checks the paired expression against the unsimplified matched terms on each input monomial, compares (3) on a basis, computes both blocks and cross-checks the separate prime-square construction. At 81 the extension removes one possible independent fixed direction. No induction uses the assumption that the new block stays small. These arguments concern the normalized fast lattice at the fixed passive window. Higher digits and the low rows still matter for the rational rank.
