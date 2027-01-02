# Five in the standard product presentation

**Result.** For $k\ge3$, $D\ge3$, the optimal length of an ordinary binary phantom HGP at distance at least $D$ with the standard product checks of weight at most five is
\[
 \Theta\!\left(D\max\{D,k F_k\}\right),\qquad F_k=\prod_{j=1}^k(2^j-1).
\]
The constants are absolute. This is stronger than the intrinsic-weight bound in [Converse.md](Converse.md) on a more restricted input. The hypothesis concerns the displayed checks, while the physical automorphisms need only preserve the code. The old [path result](../../../open-probs/existence-and-constraints-of-additional-phantom-codes/next/POST.md) proves the cubic graph estimate and the fixed-length full-support interval case. Here the interval restriction, full-support assumption and fixed distance are dispensable.

Use $A,B,I,J,K$ and the intrinsic active grid from §1 of [Converse.md](Converse.md). Exchanging sectors, blocks, or input orientations preserves the two standard check budgets, which read
\[
 \max\operatorname{rowwt}(A)+\max\operatorname{colwt}(B)\le5,\qquad
 \max\operatorname{colwt}(A)+\max\operatorname{rowwt}(B)\le5.
\]
The input $B$ has a column of weight at least three. Here is the [earlier graphic-code argument](../../../open-probs/existence-and-constraints-of-additional-phantom-codes/frontier/weight_four/REPORT.md) in brief. Otherwise its kernel is a graph cycle space, adding a ground vertex to complete singletons and loops for zero columns. Projecting to one coordinate for each nonzero functional of $K$ gives the simplex code on $2^k-1$ edges. This projection is a cycle space after contracting all omitted edges, since any lift can have its odd vertices paired within each contracted component. A graph representing that simplex code can have no loop, bridge or degree-two vertex, by distance, activity and absence of equal coordinates respectively. After deleting isolated vertices its edge count is at most $3(k-1)$ by minimum degree three and the cycle rank formula, impossible.

Every row of $A$ now has weight at most two. Each meets $I$ evenly, so rows meeting it are edges with both endpoints in $I$. These connect $I$, since a proper component would give a second kernel vector. Some row meets $I$ and some $i\in I$ has degree at least two because $|I|\ge D\ge3$. Thus $B$ has column and row weights at most three. Restricting its rows to $J$ gives only empty rows, equalities, or triples of **different** nonzero coordinate functionals summing to zero.

## Recovering the restricted row set without assuming a lift

For each $q\in J$ minimize total X stabilizer weight subject to active-grid support consisting of exactly two positions in column $q$, allowing the two layers to vary. Write $b_q=B e_q$ and $a_q=|b_q|\in[1,3]$. The minimum is $2+a_q$. Indeed a singleton $\Lambda$ on any edge of $I$ and $q$ attains it. For the reverse inequality use $LB^T=A^TR$.

* If $L$ has no other entries in rows $I$, every position of $b_q$ requires its own nonzero column of $R$. Equality requires no further horizontal entry anywhere and exactly one vertical qubit for each such position. Its $A$ row joins the two chosen layers.
* Otherwise there are at least two extra entries on $I$ by evenness down each column. With weight at most $2+a_q\le5$ there can only be two, in a single inactive column $q'$. The projected rows cannot all be kernel words, since any nonzero one has weight at most two while $d_X\ge3$. Hence $R\ne0$. This forces equality, $a_q=3$, and exactly one vertical entry. The two pairs of layers coincide. Otherwise there are more than two nonzero rows on $I$ with nonzero syndrome, while one vertical entry affects at most two layers. Thus $|b_q+b_{q'}|=1$. Since $a_q=3$ and $|b_{q'}|\le3$, $b_{q'}$ consists of precisely two of the three positions of $b_q$. The remaining position is that of the vertical entry.

For each qubit $p$ outside the active grid collect the set $N_p$ of all $q$ for which **some** minimizing stabilizer uses $p$. This definition is intrinsic and commutes with the recovered column permutation.
For a vertical $p$ indexed by an edge on $I$ and a row of $B$, $N_p$ is exactly the support of that row on $J$. The singleton constructions give inclusion in one direction and both cases above give the reverse. Other vertical positions contribute nothing.

For an inactive horizontal position of column $q'$ with nonempty $N_p$, $b_{q'}$ has weight two, and every $q\in N_p$ occurs in both corresponding rows of $B$. Because these rows already contain $q'$ and have weight at most three, $|N_p|\le2$. If it has size two it is exactly the active support of either row. No position outside layers $I$ is used.

Consequently the distinct $N_p$ of size at least two are **exactly** the distinct nonempty restricted row supports of $B$. This conclusion allows arbitrary inactive columns, parallel edges, and redundant or zero rows. One need not recover the multiplicities.

The incidence graph of the recovered sets is subcubic. Its kernel on $J$ is exactly $K|_J$, by zero extension to the inactive coordinates. As before it is connected by activity and one-weightness. It admits a color-preserving group surjecting onto logical GL, so [the cubic bound](Subcubic.md) gives $|J|\ge(k-1)F_k/12$. Combine $n\ge |I||J|$, $|I|\ge D$, $|J|\ge D$, and the replicated construction in [Converse.md](Converse.md) to conclude.

If a standard product check is heavy but can be generated by other, lighter checks, the first two budget inequalities need not follow from intrinsic weight. The arbitrary-basis theorem in [Converse.md](Converse.md) remains the applicable bound there.


## A check that exercises the inactive tie

[active_grid.py](active_grid.py) starts with the binary three-dimensional flag presentation. At every chamber site it attaches three equal active copies and an inactive site, using repeated rows. On a three-layer path, direct enumeration gives 175 active and 42 inactive columns, 260 row indices and 1,171 physical qubits. There are 168 minimizing extensions with inactive positions. The reconstruction recovers exactly the 217 distinct nonempty restricted rows. This test checks the exceptional alternative in the proof. Merely recovering the unperturbed full-support flag graph would never exercise it.
