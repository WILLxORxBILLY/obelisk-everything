# 213 · Let each contact buy part of its own diagonal

[Baseline 207](../../matrix30/blocks/README.md) · [Radial solution 209](../radial/README.md) · [Split tube 210](../tangent/README.md) · [Twenty actual sites 200](../../matrix30/operator/README.md) · [Controls](check.py) · [Lean](Flow.lean)

Membership ties the diagonal and linear term of a local price test to the same weight. If we allocate entries instead, a contact can use a tiny fraction of the diagonal at either endpoint, in unequal amounts, and still collect its entire cost.

## A. A convex price certificate for arbitrary profiles

Use any finite list of laws on trace-four shapes, including point masses, with finite expected prices. Take independent draws on both slots of every cell. Write C for this matrix, $g_i=E_i\sqrt{\det Y}$, $r=\sqrt\gamma g$ for a fixed $0\le\gamma\le.14$, and $F=C-rr^\top$. Then $F\ge0$ entrywise. Suppose its diagonal is positive, as for point masses. For each block B of at most k labels allocate
$$
 \begin{pmatrix}M_B&h_B\\h_B^\top&s_B\end{pmatrix}\succeq0,\qquad
 \sum M_B\le F,\qquad t\,r+\sum h_B\ge\mathbf1 .
$$
Here t is real. Embed by zero and use **entrywise** comparisons outside the PSD constraints. Individual entries may be signed. Minimize $t^2+\sum s_B$ and call the reciprocal $P_k$. Singleton allocations give finite cost. Optima exist since all diagonal allocations and hence all entries are bounded on objective sublevels.

For $x\ge0$ subtract $2\mathbf1^\top x-x^\top Cx$ from the objective. The exact remainder is
$$
 (t-r^\top x)^2+x^\top(F-\sum M_B)x+
 2x^\top(t\,r+\sum h_B-\mathbf1)+
 \sum_B(s_B-2x^\top h_B+x^\top M_B x).
$$
Every term is nonnegative. Optimizing scale shows $P_k\le c=\min_{p\in\Delta}p^\top C p$.

**Exactness.** If a minimizing p has full support, then $P_k=c$ iff F is a sum of PSD blocks of size at most k, i.e. has factor width at most k. Necessity follows by using $x=p/c$ in the entrywise remainder. Conversely choose such a decomposition, $t=r^\top x$, $h_B=M_Bx$, $s_B=x^\top M_B x$. Then $Cx=\mathbf1$ and all losses vanish. More generally if $M=\sum M_B\le F$, the same construction for the simplex minimum of $rr^\top+M$ certifies that minimum whenever positive. At inactive coordinates the gradient condition gives the required inequality. Factor width itself is classical (Boman, Chen, Parekh and Toledo, *On factor width and symmetric H-matrices*, 2005). We give direct proofs of the price results here.

**Adversarial test.** In fact
$$
 P_k=\min\{ (r^\top p)^2+\langle F,X\rangle:
 p\in\Delta,\ X\ge0\text{ entrywise symmetric},\
 X_{BB}\succeq p_B p_B^\top\ \forall |B|\le k\}.\tag{1}
$$
Put nonnegative multipliers X and $2y$ on the respective entry and demand constraints. Infimizing over t contributes $-(r^\top y)^2$. Infimizing over a block is finite exactly when the matrix with blocks $X_{BB},-y_B,1$ is PSD. This leaves $2\mathbf1^\top y-(r^\top y)^2-\langle F,X\rangle$. Strict dual feasibility holds with positive y and X a sufficiently large positive diagonal plus J. Strong conic duality and optimizing scale $y=ap$, $X=a^2 X'$ prove (1). The minimum can be attained using bounded diagonals by positivity of $F_{ii}$, hence bounded pair entries for $k\ge2$, or zero off diagonal for singletons.

At order two, writing $X_{ii}=p_i^2+z_i^2$ eliminates the entire off-diagonal table. One obtains exactly
$$
 P_2=\min_{p\in\Delta,z\ge0}
 \left[p^\top Cp+\sum_i F_{ii}z_i^2
 -2\sum_{i<j}F_{ij}\min(p_i p_j,z_i z_j)\right].\tag{2}
$$
Indeed the least feasible pair entry is $(p_i p_j-z_i z_j)_+$. This is a quantitative obstruction with a single shared vector of debits. It proves exactness whenever $2\operatorname{diag} F-F$ is PSD. For a fully active minimum the converse holds by taking a small multiple of any negative direction in (2), after replacing it by its entrywise absolute value. In particular diagonal dominance works. Buy $F_{ij}(e_i+e_j)(e_i+e_j)^\top$ and leave the rest for singletons.

For the profiles of 210 the **whole** F is diagonally dominant at full floor. Before alignment each shape differs in normalized Hilbert–Schmidt norm from its base by at most $4\cdot10^{-9}$. On the diagonal use 210 §3, on contacts §2. On a distinct noncontact the unperturbed product has quadratic roots $-.5\pm i\sqrt2$, its operator norm is below 7, and the perturbation in operator norm is below $5\cdot10^{-8}$. Applying the base monic quadratic $Z^2+Z+2.25I$ to the perturbed product gives norm below $10^{-6}$. Thus each root is within $.001$ of a base root and each modulus is within $.001$ of 1.5. By the determinant estimate in 210 each noncontact excess is below $.01$. Consequently every averaged off-diagonal excess is below $.01$, whereas the diagonal exceeds 9. Formula (2) and 210 prove the **exact** optimized price at order two, including equality rigidity there. Order one fails for every sufficiently small radial contraction by part B.

The optimization uses at most $\sum_{j=1}^k\binom nj$ blocks of size at most $k+1$, plus $O(n^2)$ linear constraints and the scalar square. This is polynomial-size for fixed k. Near a zero margin approximate semidefinite output is insufficient. Full order with zero floor is exact on any positive definite list. By [19](../../support/rank/README.md) such active lists suffice for strict savings.

## B. Exact solution on both radial families

Write $n=16,10$ respectively. At common squared radius $a\ge1$ use $u,v$ of 209 for D. For W use $u=a(2-a)_+$ on orthogonal directions, $v=0$ on antipodes by the same quadratic. Let $d=10,8$ be the respective contact degrees, $b=.14(a-1)^2$, $R=4a+du+(n-1-d)v$. Optimizing over the entire floor range gives
$$
 \boxed{\quad \max_\gamma P_k=b+\frac1n\min(4ak,R).\quad}
$$
The uniform trial in (1) gives the row bound using $X=pp^\top$. Using $X=kI/n^2$ gives the other bound since on a block of size at most k the all-ones eigenvalue is at most k. Reducing the floor can only decrease this latter upper bound for $k\le n$.

For attainment take full floor. On each graph both vertices and edges are transitive. For D use even sign flips and permutations, and for W use signed permutations. Both contain five-cliques (for D take zero and the four pairs containing bit one). For $2\le j\le5$ the following PSD matrices have unit diagonal and off-diagonal row sum $j-1$.

* Average $\mathbf1_B\mathbf1_B^\top$ over j-cliques, rescaling by $n/j$. Entries on edges are $(j-1)/d$ and on nonedges zero.
* Use the same construction over all j-subsets. Every off-diagonal entry is $(j-1)/(n-1)$.

Mix to make the two off-diagonal entries proportional to $u,v$, possible since $0\le v\le u$. Scale by $4a$. Interpolate with $4aI$ to make the off-diagonal row sum exactly $\min(4a(k-1),R-4a)$ using $j=\min(k,5)$, omitting this step for $k=1$ or $u=0$. This is always possible because
$$
 \frac{R}{4a}=\begin{cases}
 8-16a/5 & D,\ 1\le a\le5/4,\\
 7-12a/5 & D,\ 5/4\le a\le5/2,\\
 5-2a & W,\ 1\le a\le2,\\
 1 & \text{above the respective base}.
 \end{cases}
$$
This smaller PSD matrix M has constant rows, so the uniform probability minimizes its price and part A applies. The full price $b+R/n$ clears target by concavity on each contraction interval and monotonicity afterwards, with equality only at the base. At either base uniform weights are necessary by the diagonal residual.

Thus the exact order is $\lceil R/(4a)\rceil$ and the sign order is $\max(1,\lceil n(.94-b)/(4a)\rceil)$. Their maxima are 5 and 4 for D and 3 and 3 for W. Two sites are exact already at $a\ge25/12$ for D and $a\ge3/2$ for W. Compare the old minimum sign orders 7–12 in 209 for contractions of D.

## C. A sharp three-level separation with actual split matrices

On [200 §2](../../matrix30/operator/README.md#2-a-family-which-fools-the-old-tests) use $0<e=\epsilon\le.01$, $l=e^2$, $b=.14(1-6l+l^2)$ for the common floor. With full floor the diagonal of F is $d=8+12l$, twin interaction 8, between different signed labels on one axis $4l$ or $8l$, between different axes $f_{ij}\in[1.8e,.734]$ constant across twins. All prices have constant rows.

**Order two is sharp for the sign.** The diagonal trial of B gives $P_k\le b+kd/20$ at every floor. This fails at order one. At two use an all-ones two-site block of weight 8 for each twin pair, plus weight $12l/16$ for each different-axis pair, respecting the available entries. The diagonal is d and the row sum is $2d$. Thus
$$
 P_2=b+d/10=.94+.36l+.14l^2
$$
at full floor. This buys no linear bound. The earlier cover in 207 needs four sites even for sign.

**Order three buys a linear surplus.** Use all 160 triples consisting of a twin pair and one site on any other axis with all-ones coefficient $h=.9e$. Each diagonal occurs 24 times, each twin pair 16 times and each different-axis pair twice. Complete each twin block with all-ones coefficient $d-24h>0$. The resulting twin entry $d-8h\le8$, cross entry $2h$ and diagonal d are feasible. The row sum $2d+24h$ proves $P_3\ge P_2+1.08e$ at full floor.

**No order-three allocation gets the exact price**, even with signed entries and free floor. Otherwise full activity forces a factor-width-three decomposition of the residual at that floor. Write this as a sum of $zz^\top$ with at most three nonzero coordinates. In each z mark a complete twin pair if present. Call its coordinates the paired part and all others singles. With $n=20$ the sum of squared norms of paired parts is at most the entire trace $8.15n$. That of singles is at most $12ln$, because in every vector it is bounded by the sum of squared twin differences and these sum over the decomposition to $12ln$ independently of floor.

Sum all ordered entries between different axes. The contribution of paired parts against themselves is zero. For each vector with a complete pair there is at most one single, so the two cross terms total at most $2\sqrt2$ times the product of the two norms. Single against single contributes at most twice its squared norm even for three singles. By Cauchy the sum divided by n is at most
$$
 2\sqrt{2\cdot8.15\cdot12}\,e+24l <28.8e.
$$
But every row has sixteen such entries of at least $1.8e$.

**Order four is exact.** At full floor allocate one four-site all-ones block of coefficient $f_{ij}$ on the two twin pairs for each pair of labels on different axes. For each unsigned axis there remains a four-by-four block. In twin-even coordinates the diagonal is at least $16+12l-16(.734)$ and the off diagonal $12l$. In twin-odd coordinates the diagonal is $12l$ and off diagonal $-4l$. Both are PSD. This proves exactness by A.

Thus the minimum orders for sign, linear surplus and exact price are respectively **2, 3, 4** on these twenty actual sites. Block size counts how many sites must share a local quadratic certificate. Neither total contact acquisition nor the number of physical comparisons is equal to this order. A failure of (1) supplies a relaxation witness. A genuinely cheaper population needs the iid table $X=pp^\top$ or a separate proof of the actual price.
