# 37.2 · Extracting an inequality without imposing symmetry

## What is forced

The four cuts below are statements on the full moment tables, so the physical inequalities in §37.1 follow without any model for the hidden Choi factor beyond (1).

| $q,r$ | Positive terms | Blocks | Comparison $a$ | Exact lower test |
|---|---:|---:|---|---:|
| [32,8](data/proof-32-8.json) | 159 | 82 | $1-t$ | $>3968/10000$ |
| [32,9](data/proof-32-9.json) | 197 | 88 | $1-t$ | $>2844/10000$ |
| [32,28](data/proof-32-28.json) | 201 | 95 | $1-t$ | $>11830/100000$ |
| [26,20](data/proof-26-20.json) | 214 | 100 | $2(D_{55}-D_{75})$ | $>729/25000000$ |

## What is supplied

Use the matching register of [§36.2](../report-36/02-register.md). Take four copies and four conjugates of $x$. Each input leg has 105 pairings. Each output leg has 24 unbarred-to-barred permutations. Quotient by copy order, adjoint and simultaneous input exchange. The real averaged table $z$ has 3,794 entries. Mark a message pair and apply (1) there against every remaining matching. If the retained leg is straight too, close each input pair and pay $1/16$ per changed link. Otherwise average over flipping the ends in either input before the same paid closure. The square box also uses the onto and flat equations. [four.py](four.py) constructs $z=Bv$ by rational elimination. The normalized unit address is $b v_p=1$. Each free address is $d_j v_j$ with a positive integer $d_j$.

## Minimum repair and proof

For each orientation with zero, one or two conjugate slots on the left, expand the oriented diagrams into real matrix families. [algebra.py](algebra.py) checks all products and adjoints. Within each family $F_{ij} F_{kl}=G_{jk} F_{il}$ with $G$ positive definite and $F_{ij}^*=F_{ji}$. Products across families are zero. Thus a tensor product of families evaluated on its oriented rank-one moment gives a positive matrix $M_s(z)$, also after averaging. In fact the index matrix units are obtained by congruence with $G^{-1/2}$. This positivity needs no claim that the tests are complete.

Each integer vector in [certificates](certificates) is supported on specified rows of one such block. Sum the resulting nonnegative squares, expand back to the common table and subtract a multiple of the named comparison. The computed identity is
$$
 0\le \sum_i u_i^t M_{s_i}(z)u_i
     = c z = \lambda a + h_0 + \sum_{j\ne p}h_j v_j.
$$
To fix $\lambda$, use the largest absolute nonunit coefficient of $a$ in the $v$ coordinates and match it exactly. Then $h_0$ is the remaining unit coefficient divided by $b$. Every contraction has absolute value at most one by merging tensors along all common edges and using Frobenius submultiplicativity. This envelope even holds for positive functionals by the [degree-eight argument](../report-36/03-exclusion.md). Hence
$$
 \lambda a\ge -h_0-R,\qquad R=\sum_{j\ne p}|h_j|/d_j .
$$
[exclude.py](exclude.py) verifies $\lambda>0$ and compares the exact fractions for $-h_0-R$ against the stated multiples of $\lambda$. All four comparisons are strict. In the data files cost is $h_0$, price is $\lambda$ and tail is $R$. The signed rows are stored in full. The ratio $R/|h_0|$ is below one part in a million in each proof. No residual is discarded.

The expansion uses signed integer reconstruction with the product of primes greater than twice the absolute mass bound. Each modular transform verifies that binary64 intermediate sums stay exact. [adjoint.py](adjoint.py) independently evaluates the forward map at a deterministic modular control in each box. The control detects index mistakes but is not the argument for exactness. Spectral iterations served only to find vectors.

## Next irreducible reduction

The first three cuts remove a particular face, not the entire positive cone. A sign or sector used as a mathematical comparison cannot be supplied to either agent as a control. The last comparison prices the square of a physical difference only when the disjoint copies come from a common tensor. This is the reason for testing multiplication separately.
