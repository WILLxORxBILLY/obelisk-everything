# Exact three-entry row price

Call a price N admissible as in [Nguyen §11 Q5](https://arxiv.org/pdf/2612.40351v1#page=19) if it is symmetric, unchanged by appending zeros, and bounds the permanent of every nonnegative square matrix by the product of its row prices. Fix **one** sorted triple $a\ge b\ge c\ge0$. Put
$$S=a^2+b^2+c^2,\quad L=a^3+b^3+c^3+3abc,\quad M=L+(b-c)^2(a-b-c).$$

**Pointwise answer.** The minimum of $N(a,b,c)$ is
$$P=\max\{\sqrt S,\sqrt[3]L,\sqrt[3]M\}.$$
It is attained even by an unconditional norm chosen for that triple. There is no simultaneously least price. This argument is independent of Nguyen's analytic estimates and of the [two-order correction](Audit.md).

## A sparse permanent inequality

If each row has at most three nonzero entries and no three rows contain the same full triple of columns, then
$$|\mathrm{per}\,A|\le\prod_i\|A_i\|_2.$$
Take absolute values. With no perfect matching the claim is immediate. Otherwise name columns by a perfect matching, so row i uses i. Draw $i\to j$ for each other positive column j of row i. Outdegree is at most two, indegree may be arbitrarily large.

We need two classes of rows each admitting an order in which every row introduces a previously unused column **within its class**. Repeatedly peel a vertex with current indegree or outdegree at most one. In the residue every in- and outdegree is two by counting arcs. In each weak component the [directed Brooks theorem, Aboulker–Aubian v2, Thm 1.2 p.2](https://arxiv.org/pdf/2109.01600v2#page=2) gives two acyclic colors except for a bidirected odd cycle. A directed cycle has degree one, and the larger complete exceptions have degree at least three. A bidirected triangle would be three rows on the same triple. For an odd cycle of length at least five, rematch i to old column $i+1$ cyclically. The arcs now go back one and two. Split into consecutive intervals of lengths two and $n_{\rm cycle}-2$. Neither has a wraparound arc internally, hence both are acyclic. No residual vertex has an arc to peeled vertices since it already spends both outgoing arcs inside. Renaming within the residue therefore preserves each peeled degree at deletion. Reinsert in reverse order, avoiding the lone neighbor's color on a side of degree at most one. A monochromatic directed cycle through the inserted vertex would require both sides. Finally use reverse topological order within each color. The matched column is fresh because all rows pointing to its owner come later.

For either class maintain a vector indexed by subsets of all columns. Its entry is the total weight of injections of the rows seen so far onto that subset. Start with the empty set of weight one. Adding a row of weights $(a,b,c)$ with a on a fresh column, fix the subset outside these three columns. On the old two columns write the four coefficients as $u,v,w,t$ in order empty, left, right, both. All inputs containing the fresh column vanish. The outputs excluding and including it are respectively
$$(0,bu,cu,cv+bw),\qquad (au,av,aw,at).$$
The squared norm increases by a factor at most S. The difference from the upper bound is $(bv-cw)^2+(b^2+c^2)t^2$. Missing entries can be padded by zeros on dummy columns or dropped from the formula. Sum over outside subsets and iterate. The full permanent is the dot product of the two final vectors with complementary subset indices. Cauchy–Schwarz proves the claim. [Fresh.lean](Fresh.lean) verifies the natural-number transfer and joining bound with permutations as reindexing witnesses. The graph construction and its interpretation as matching coefficients are written proofs.

**Sharp graph converse.** On a support admitting a perfect matching, three rows on one triple force that block to use those columns in every matching, regardless of outside incidence. Set that block to ones and the rest to a fixed complementary matching. The ratio is $6/3^{3/2}>1$, stable under small positive perturbations on remaining allowed edges. Equivalently, for every law on supported perfect matchings
$$2H(\sigma)\le\sum_i H(\sigma(i))$$
holds exactly on the supports without such a triple. Apply the sparse bound to square roots of the marginals and use Gibbs' inequality. Conversely take the uniform six permutations inside one forced triple and a deterministic completion. This is a structural criterion for the factor one-half on these supports.

## Local classification and global extension

Expand any forced triple as a permanent factor and delete its rows and columns. Repeat on the residual square. Each remaining row only shrinks. For identical row orbits every full triple encountered is still intact, as deleting a positive entry would have reduced its degree below three. The only local optimization left is a square of size three.

Permute columns to make its first row $(a,b,c)$. Of the 36 possible next two rows, the maximum is $\max(L,M)$. Witnesses are respectively
$$\begin{pmatrix}a&b&c\\c&a&b\\b&c&a\end{pmatrix},\qquad
\begin{pmatrix}a&b&c\\c&b&a\\c&a&b\end{pmatrix}.$$
Here is a finite polynomial proof. Form the six-term permanent in each case and subtract from M in the first region and from L in the last two. For nonnegative x,y,z the three substitutions are
$$(x+y+2z,y+z,z),\quad(3x+y+z,2x+y+z,x+z),\quad
(2x+3y+z,x+2y+z,x+y+z).$$
These split first on $a-b\ge c$, then on $b-c\ge a-b$. Every resulting difference has nonnegative coefficients. [Triple.lean](Triple.lean) gives each polynomial as an explicit slack, reducing the 36 duplications to ten cases, and proves coverage over naturals. Homogeneity and continuity extend the result to real weights. The Euclidean lower witness is
$$\begin{pmatrix}0&a&b&c\\a&0&c&b\\b&c&0&a\\c&b&a&0\end{pmatrix}.$$
Its nine derangements sum to $S^2$. Each row is the given triple after padding. Examples with distinct winners L, M and $\sqrt S$ are $(2,2,1),(4,2,1),(11,2,1)$ respectively, comparing sixth powers.

**Attainment in all sizes.** For the chosen nonzero triple take as atoms all signed permutations and zero paddings of $(a,b,c)/P$, together with all Euclidean unit vectors of support at most two. Price by infimal total absolute coefficient of a finite atomic decomposition, in a common space of finitely supported sequences. This is a norm since each atom has norm at most one in Euclidean space and singletons span. Symmetry and zero invariance are automatic. For any finite square of atom rows, truncate to the matrix columns. Truncating can only remove entries, and a forced full triple of original size three must come from three intact copies of the chosen atom. Its permanent magnitude is at most one by the local calculation. The residual satisfies the sparse inequality. Multilinearity, triangle inequality and taking infima now prove admissibility. The witnesses force equality at the chosen triple. The zero case uses any such norm.

More generally **all** simultaneous prescriptions on support at most three extend to arbitrary sizes precisely when they dominate Euclidean length and pass every three-by-three permanent test. Necessity follows from the witnesses and the definition. For sufficiency give larger supports their one-norm. Expand these rows first and discard collisions. Every surviving minor has the described factorization and costs at most the product of the assigned prices of the original sparse rows. No monotonicity of those prices is needed.

## Minimal conflict and return to the geometry

Take rows $(1,1,2),(2,2,1),(2,2,1)$. Their permanent is 24. The pointwise prices cubed are 16,29,29. But $24^3=13824>13456=16\cdot29^2$. Thus simultaneous attainment fails already at the first possible size, using just two positive weights. This also rules out attaining the first price while keeping the other below $(24/16^{1/3})^{1/2}$. A sharper simultaneous question can use the three-by-three compatibility tests above.

[EndpointKernel and the original crossing](../04/Geometry.md) give a legal rectangle on ordered depth and radius levels. To realize a nonnegative square of order n as active weights take levels $1,\ldots,n$ against $n,\ldots,2n-1$ and normalize by total mass. The V4 witness has equal margins. The second three-row witness need not have equal column sums. Swapping its columns can change endpoint records. These witnesses do not all live on one fixed fibre. The permanent here uses active weights only. The all-ones background and signed Wilson coefficients require separate treatment. [Native trial](Price.obl) tests which readings determine the selected price on a finite table.

## Even a single minimum can require raising another price

This obstruction tests an alternative reading of Q5. Take two identical rows $(3,3,1)$ and complete them by a row b. The pointwise minimum for each repeated row is $\sqrt{19}$ since $L=82$, $M\le L$, and $82^2<19^3$. Their cofactor vector is $(6,6,18)$.

Choose $p=(1/10,1/10,4/5)$ and, for each coordinate x of p with remaining coordinates y,z, take the corresponding $b_j$ with
$$b_j^6=x^4/((x+y)(x+z)).$$
Then $R(b)=1$ **exactly**. Indeed differentiating $H-L_{\rm subset}$ on the positive cone as in [Nguyen (2.2)](https://arxiv.org/pdf/2612.40351v1#page=5) gives derivative $-\log x+(\log x)/3+\log((x+y)(x+z))/6$ at p. Its sum with $\log b_j$ is zero. Concavity gives the maximum, and homogeneity of the extended entropy difference gives value zero. Equivalently use [06/N4, last paragraph](../06/Row.md).

Here $b_1^6=b_2^6=1/1800$, $b_3^6=1024/2025$, so $b_1,b_2>7/25$ and $b_3>22/25$. Thus the permanent exceeds $12(7/25)+18(22/25)=19.2$. Every admissible price dominated by R must charge the repeated row more than $\sqrt{19.2}$. Even choosing the unrestricted pointwise minimum on this **single orbit** precludes keeping all other prices at or below R. This stronger counterexample leaves the simultaneous strict improvement of [Audit](Audit.md) intact.
