# 36.3 · Turning failed searches into strict contradictions

## What is forced

The common equations [in §36.2](02-register.md) are impossible at $(q,r)=(23,16)$ even in ambient spaces with unused levels. In particular $Q\ge24$ for the original problem. This section establishes the first exclusion independently of later tests.

## What is supplied

Use the exterior comparison of [§35.1](../report-35/01-bound.md). On the actual support, $256$ must divide $\binom qa 2^{q-a}$ for $0\le a<r$. This is the only topological input, from the complexified tautological line on real projective 15-space. Embed a smaller message in a larger space at unchanged actual retained support before applying it. At 23 the first failure is $a=16$. Embed the retained support in 16 levels after applying the comparison.

## Minimum repair and proof

**Lemma (unit envelope).** Every real averaged address satisfies $|z_i|\le1$ even on positive functionals through degree eight.

Split the graph into two sets of four vertices. Inside each set contract along all internal edges, leaving two tensors on the same cut. The squared norm of either tensor is bounded by $\|x\|^8$. Merge vertices one at a time, contracting all edges between merged pieces, including parallel edges. At each merge the squared Frobenius norm of the matrix product is bounded by the product of squared Frobenius norms. The difference is a sum of squares by applying the complex Lagrange identity to every row and column, conjugating one side for a bilinear contraction. Disjoint tensor products give equality. Induction multiplies only by squared norms of remaining factors. Finally, twice either sign of the real contraction is bounded by the sum of the two squared norms by completing a square after conjugating the second tensor. All certificates have degree at most eight. Average over input exchange and normalize. This works even on edges joining two unbarred ends.

For any integer vectors $u_\ell$ on oriented blocks $M_\ell(z)$, define the row $c$ by
$$
 0\le\sum_\ell u_\ell^t M_\ell(z)u_\ell = c z,\qquad h=c B.
$$
Use the free coordinates of §36.2. The right side is at most
$$
 \frac{h_p}{b}+\sum_{j\ne p}\frac{|h_j|}{d_j}.                         \tag{2}
$$
This is exact for the independent free-coordinate box. A ray bank may have nonzero residual on **every** free coordinate, with an exact price for that residual.

[exclude.py](exclude.py) reconstructs $c$ by scattering the integer outer products to the full matching tensor, transposing the four local transforms, and summing by address. [The 23 by 16 file](certificates/cut-23-16.json) uses 504 vectors across 204 blocks. Before the positive tail the answer is
$$
 -8422212259325371772828058042815389099602281/8388608.
$$
The tail is $1409284215823693860688840486642897/32768$, below one part in twenty million of the magnitude of the negative term. The [20 by 16 control](certificates/cut-20-16.json) independently gives a negative bound using 700 terms. Neither proof sets an output spectrum, imposes a Pauli label, identifies a preferred decoder basis, or uses a register outside (1).

Even without topology a positive degree-eight functional at 23 needs ambient retained dimension at least 17. The degree-six tables of Report 35 pass at 20 with 13. Embedding gives a strict separation between proof degrees on the same equations and dimensions.
