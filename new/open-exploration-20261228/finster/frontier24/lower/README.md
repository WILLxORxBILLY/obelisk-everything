# 153 · An unrestricted inequality with a finite correction at 23/200

[Directed global midpoint](../interval/README.md) · [Exact input](https://github.com/WILLxORxBILLY/obelisk-everything/blob/f25b2af838cbf6afed3f037d5a496e9ae735558f/finster-20261230/fourteen/kernel_23_200.json) · [Weights](charge.csv) · [Vertex labels](vertices.csv) · [Reader](verify.sh)

Use precisely the law, notation and physical normalization of 149. This is a sufficient test for a whole law at $p=23/200$ and a bound that interpolates continuously with the unconditional result at $k=3/25$. The graph lists obligations of the proof. It makes no claim that the corresponding actual interactions are unfavorable.

## Statement

Give each positive-trace site a label from the 734 [closed trimmed boxes](vertices.csv) containing its spectral coordinates. Divide the listed integer endpoints by 1024. Any measurable tie rule works, for instance the least eligible index. Let $a_i$ be the $\nu$-mass of label i and $b_i$ its $\nu$-mass inside the one-site tube $\max(|w-1/\sqrt2|,\xi)\le1/50$. Each number in the last column of [charge.csv](charge.csv) divided by $2^{32}$ defines a symmetric nonnegative weight $d_{ij}=d_{ji}$, zero at absent entries. Put
$$
 D_\mu=\sum_{i,j}d_{ij}(a_i a_j-b_i b_j).
$$
Off-diagonal entries count twice and loops once. These products use actual marginal masses. Taking the worst coupling of two separately chosen sites would change this formula.

Define $R(c)$ as the right side of the stability inequality in 149 including the integrated minimum. Keep its $c$ as $c^k$. Set
$$
 10^{14}c^p=(526438826,2656185199,33932134977).
$$
Then for every $0\le\theta\le1$ and $q=(1-\theta)k+\theta p$,
$$
 256\big[S+qT-(1+9q)M^2/80\big]\ge
 (1-\theta)R(c^k)+\theta R(c^p)-\theta D_\mu . \tag{1}
$$
As in 149 it suffices to consider finite price. There is no condition on dimension of the traceless span, spectral gaps or dependence of eigenvalues and eigenbases.

Put $A_0=R(c^k)$ and $A_1=R(c^p)$. A strict saving requires
$$
 D_\mu>A_1+\frac{1-\theta}{\theta}A_0\quad(\theta>0).
$$
If $D_\mu\le A_1$ the entire segment is safe for that law. Otherwise it is safe at least up to $\theta=A_0/(D_\mu+A_0-A_1)$. This compares to W since $M\ge1$. For a coarser test, let $h$ be the fraction of total $\nu$-mass in the 220 loop labels. Then
$$
 D_\mu\le(9139763864/2^{32})(2h-h^2)\nu(1)^2 .
$$
Indeed at least one endpoint of every charged pair has such a label.

## Proof

For the uncharged pairs [the partial replay](replay.log) proves the full 149 pointwise minimum directly at p. All three price substitutions in 149 now use $c=173/200$ and [the six Gram blocks](levels.csv) are recalculated using exactly $K_p$. Report [137](../../contact22/local/README.md) covers every pair in the tube, whether charged or uncharged.

On each other edge use the full midpoint theorem **before** integration. The normalized cost minus minorant changes by
$$
 -(K_p-K_k)-s^2/200 .
$$
Write $A,\ldots,G,R$ for the eight **difference** coefficients, those of $(K_p-K_{1/8})/2$. By the triangle inequality applied to the monomial expansions in four product eigenvalues, the first three channels have magnitudes at most $s^3$ each and the next two at most $s^2$ each. In particular $e_1e_2-e_3$ sums the ordered square-linear monomials and twice each distinct triple. Also $|\operatorname{tr}(XX')|\le1$. Thus the loss is at most the positive part of
$$
 (|A|+|B|+|C|)H^3+(|D|+|E|+1/200)H^2+|F|+G+|R|ee'
$$
with $H=\sqrt{(1+w^2)(1+(w')^2)}$ here. [difference.py](difference.py) constructs the literal difference using both tensor expansions. [charge.cpp](charge.cpp) encloses each expression on its full box pair by the directed Taylor range, rounding the final positive part up in units of $2^{-32}$. The reader fails if any amount is absent or different. Integration by the exact Gram argument and interpolation with 149 prove (1).

## Minimum label deletion for this certificate

The first pass yields 5,740 open pairs. Exactly 220 are loops. Removing their vertices is mandatory to delete all edges. Only 69 open pairs then remain. A separate targeted pass established **all 69**, without changing the loop set. [cover.py](cover.py) verifies the set identity, triangular indexing and weights. Consequently the unique maximum subset with no charge has size **514**, comprising every nonloop label. This maximality refers only to the raw charged graph before the local tube override. Its boxes allow arbitrary within-box distributions, mixed spectra and arbitrary dependence on orientation. Every law carried by them satisfies the W inequality through p, with equality requiring W by 149's rigidity argument. The same conclusion holds for any law with $D_\mu=0$. W itself lies inside the tube. Neither 220 nor 514 counts geometric directions.

Discovery used 8,731,849 visits and 88,326,731 slab calls on the full first pass, followed by 287,856 visits and 2,882,943 calls on the 69 pairs. An additional exploratory attempt at direct pointwise certification reached the depth cap on ID 269739 and was discontinued. No leaf from that pilot is used. The [ledger](ledger) retains 5,671 open IDs explicitly. The original assembler deliberately exits nonzero for this partial stronger comparison. The [combined reader](edge.py) identifies exactly those IDs as requiring the midpoint fallback. Only the joint check with all charge entries and 149 proves (1). See also [the obstruction to a restricted exterior price](../correction/README.md).
