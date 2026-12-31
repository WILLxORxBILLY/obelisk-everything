# 02 · Exact fifth steps at eleven and twelve cases

## Theorem 2

For $n=11,12$ use the indicated constant $p_n$. The rational enclosures have consecutive endpoints in units of $10^{-32}$.
$$
\begin{aligned}
0.63426452908544087149165977681137 &<p_{11}<0.63426452908544087149165977681138,\\
0.65584663704578987693804965208517 &<p_{12}<0.65584663704578987693804965208518.
\end{aligned}
$$
The exact constants are squares of the first coordinates of the unique zeros specified below. The minimum dimension is
$$
 D_Q(n,\beta)=
 \begin{cases}
 12 &0<p\le1/2,\\
 2n-5&1/2<p\le p_n,\\
 2n-4&p_n<p\le 2/3,\\
 2n-3&2/3<p\le3/4,\\
 2n-2&3/4<p\le5/6,\\
 2n-1&5/6<p\le1-1/n,\\
 2n&1-1/n<p\le1 .
 \end{cases}
$$
All steps other than the fifth follow from [one band per saving](../report-11/04-bands.md) and the low-bias construction. Five savings require $r=3$, and six are impossible above $1/2$ by counting.

### The two contacts

Take the path $0,1,2,3,4$. Total degrees are $(3,3,3,3,3)$ for eleven and $(3,3,4,3,3)$ for twelve. Add private leaves to complete these degrees. The formulas in [Chapter 01](01-cones.md) are instantiated by [five.py](five.py), in the order of the path edges and then private edges by parent. Color A starts at vertex zero. At each hub order incidences by edge index. Use the local slot basis of Chapter 01. Order slots by vertex and then by local index. The polynomial coordinates are bias, weights after the first, upper off-block entries of $P$, upper within-block entries of $B$ after the first, and $W$ in row order. Each upper list is lexicographic. Equations are $PW-M$, upper within-block equalities for $Q$, upper off-block zero constraints for $A$ and the edge equalities after the first. Real symmetric unknowns are used. The matrix sizes are $8+9$ and $9+10$. The first endpoint costs seventeen dimensions and the second nineteen.

For each diagram take the closed maximum-norm ball of radius $10^{-55}$ around the corresponding vector of integers divided by $10^{76}$ in [eleven](certificates/eleven-contact.json) or [twelve](certificates/twelve-contact.json). In each ball there exists exactly one zero. This is an algebraic specification with rational data and no rounding convention at equality.

Here is the existence proof checked by [contact.py](contact.py). For the polynomial system $F$ of degree at most four and center $x$, take a dyadic matrix $Y$ from the midpoint of an interval inverse of $DF(x)$. With outward-rounded ball arithmetic the verifier establishes
$$
 \|YF(x)\|_\infty<10^{-68},\qquad
 \sup_{z\text{ in ball}}\|I-YDF(z)\|_\infty<10^{-46}.
$$
For each real input box and coordinate $j$, the derivative is exactly
$(8\Im F(z+i e_j)-\Im F(z+2i e_j))/6$ by polynomial expansion. This is an interval identity independent of a finite-difference approximation. The second bound implies $Y$ is invertible. The map $z\mapsto z-YF(z)$ maps the closed ball strictly into itself and is a contraction. At its fixed point the equations hold exactly. The verifier checks all leading minors of $P,B,A$ above $10^{-6}$, every price above $0.15$, and the unnormalized endpoint squared norms above $0.7$. Thus (1) and (2) match. See [eleven bounds](certificates/eleven-bounds.json) and [twelve bounds](certificates/twelve-bounds.json). Numerical searches suggested the centers. Only the checked boxes enter the proof.

### Why every other diagram loses

A diagram saving $k$ in this band uses $2k+c+\sum\lambda_i$ cases before padding, with $c$ components of hubs and $d_i=2s_i+1+\lambda_i$. The row bound is $s_i v\le1+\lambda_i$ for $v=1/q-2$. One can restrict any branch off a connected hub subtree to its incident witness line, giving the full degree tests on that subtree. This is a necessary test.

**Eleven.** At the certified crossing $v>2/3$, every hub saves one, there is only one tree, and all degrees equal three. A branching hub would have three hub neighbors, forbidden by [10 §05](../report-10/05-stars.md). Hence the path is forced. Its primal at equality works at every smaller bias.

**Twelve.** It suffices to exclude competitors at $\beta_0=4049/5000$ since $\beta_0^2<p_{12}$ and $v(\beta_0)>9/10$. Ordinary hubs with $\lambda=0$ each save one. No connected group of three ordinary hubs is possible by the [three-center theorem](../report-10/03-breaks.md). Two components consisting only of ordinary hubs save at most four, as does any diagram with no exceptional hub. Thus one tree has precisely one exceptional hub with $\lambda=1$ saving one or two. After deleting it every arm has length one or two.

If the exceptional hub saves one it has degree four. The four ordinary hubs form arms of lengths $1+1+1+1$, $2+1+1$ or $2+2$. If any hub admits a split in Chapter 01, it must be the exceptional one. The resulting ordinary components would save at most four. Thus the linear gauge applies. The first two shapes have strict rational dual certificates at $\beta_0$. [reject.py](reject.py) uses the saved [star](certificates/star-dual.json) and [fork](certificates/fork-dual.json) entries for the free blocks, inserts the prescribed ones, and checks all leading minors of the integer matrices after clearing denominators. The third shape is exactly the nineteen-dimensional contact above.

**Excluding a double saving.** The remaining exceptional hub has degree six and dimension four. Write $H$ for its space. All neighbors that are hubs have degree three. Use a top singular pair on every selected link, with projection length $\rho\ge\sqrt p$. The endpoint on the neighbor side projects with squared norm at least $t=vq=1-2q$ onto that neighbor's two other neighbor spaces together. Indeed the other two edge tests require total squared projection at least $2p$ and the one remaining direction in the two-dimensional hub accounts for at most one. These outside spaces are disjoint for different neighbors and orthogonal to $H$.

* For three single arms let $G$ be the Gram matrix of the three projections onto $H$. The three private leaves at the center require $3p$ of the top three eigenvalues of the residual in dimension four. Hence the two smallest eigenvalues of $G$ sum to at most $3q$. The two largest eigenvalues of $I-G$ sum to at least $2-3q=q(1+2v)$, while its trace is at most $3q$. As in [10 §05](../report-10/05-stars.md), the orthogonal outside projections require $3\sqrt{vq}\le\operatorname{tr}\sqrt{I-G}$. Concavity gives $3\sqrt v\le\sqrt{2(1+2v)}+\sqrt{2(1-v)}$. At $8/9$ this is equality. Above it the right side decreases and the left side increases.
* For arms $2+1$, let $x,y$ be the two unit endpoint directions in $H$, $x$ on the long arm. Put $g=|\langle x,y\rangle|$. The opposite endpoints are orthogonal. Their residuals off $H$ have norms at most $\sqrt q$, each with at least $vq$ squared projection onto its own disjoint outside spaces. Thus $pg\le2q\sqrt{v(1-v)}$. To see this, normalize the residuals and split against the first outside projection. The two projected lengths are respectively at least $\sqrt v$ and at most $\sqrt{1-v}$. Cauchy–Schwarz on the two parts gives the stated bound.

Let $M$ be the compression to $H$ of projection onto the four central private leaves. Then $\operatorname{tr}M\ge4p$ and $M\le I-p(xx^*+yy^*)$. Taking the trace on $x^\perp$ yields
$$
 \langle x,Mx\rangle\ge 4p-3+p(1-g^2)
 =q(2v-1)-pg^2>3q/5 .
$$
Here $q/p\le10/19$ and $4v(1-v)\le 36/100$.

Now project $x$ and the far endpoint of the long arm off the intervening hub. The two projected-onto-hub vectors have inner product of magnitude at least $t$ by the two-column proof of [10 §03](../report-10/03-breaks.md). In detail the two projections each have squared norm at least $p$, and the remaining leaf forces the least eigenvalue of their Gram at most $q$. Thus their off-hub residuals have overlap at least $t$ too. Each has norm at most $\sqrt q$. The far residual has at least $vq$ squared projection on its two private leaves, orthogonal to the four central leaves. After normalization its central projection has length at most $\sqrt{1-v}$. The normalized residuals have absolute overlap at least $v$. Decomposing one along the other gives a central projection length for the normalized $x$ residual at most
$$
 v\sqrt{1-v}+\sqrt{1-v^2}\sqrt v <71/100
$$
by the angular triangle inequality (or Cauchy–Schwarz on the central subspace and complement). The expression decreases above $9/10$. This gives $\langle x,Mx\rangle<(71/100)^2 q$, a contradiction. These two double-saving exclusions allow arbitrary complex phases.

This proves the full staircase and uniqueness of each winning **reduced tree shape** at its threshold. It makes no uniqueness claim about physical encodings.
