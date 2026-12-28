# A joint four-face bound on the unrestricted norm

For the odd cube with $r\ge5$, let $M=2^{r-1}$ and $N=Mr$. Write $A$ for its site by center incidence and $P_{ij}=-\mathrm iY_i Q_j$ on the edges, where $Q_j=Z^{A_j}$. All logarithms below are natural. The new uniform inequality is
$$
 B=\max_{\sigma_{ij}=\pm1}\left\|\frac1{M\sqrt r}\sum_{i\sim j}\sigma_{ij}P_{ij}\right\|
 <1.60576,\qquad B^2<2.5784651776 .
$$
This is the scaled single-component amplitude of [the earlier normalization](../../../../../Proof.md). The [earlier uniform-edge and dimension reductions](../../../../../../../../../../../../../../../../../../../../../README.md) are separate from this estimate. The proof below bounds every signing and allows arbitrary entanglement. It does not assume positivity of a signed Pauli coefficient.

## 1. Two different matrices and two different costs

For a unit vector $\psi$ take real inner products of $Y_i\psi$ and $-\mathrm iQ_j\psi$. Their cross Gram matrix $C$ vanishes off the edges by commutation. On an edge it equals the real response $\langle P_{ij}\rangle$. Put
$$
 X=\begin{pmatrix}0&C\\C^\mathsf T&0\end{pmatrix},\quad
 S=\frac1{\sqrt r}\begin{pmatrix}0&\operatorname{sgn} C\\(\operatorname{sgn} C)^\mathsf T&0\end{pmatrix}
$$
where the sign is zero off the cube, and either sign is chosen on an edge with zero response. Let $\tau$ denote trace divided by $2M$. Then $\mu=\tau(XS)=\sum|C_{ij}|/(M\sqrt r)$. The supremum of $\mu$ is $B$ by choice of signing and the Hermitian variational principle. $S$ is a real signed adjacency matrix of dimension $2M$, distinct from the physical operator of dimension $2^M$.

For every symmetric contraction $F$, $|\tau(XF)|\le1$. Indeed its site-center block has norm at most one and pairs with the two unit-vector lists, each of total squared length $M$. Also $\tau X^2\le e$ by the [weighted rotation proof](../../../Pruning.md). Here is the argument for clarity. For $L=\sum C_{ij}^2>0$ put $w_{ij}=C_{ij}^2/L$ and let $p_i,s_j$ denote its marginals. Rotate the coordinate slots along each cube direction once in random order, with signed tangents of magnitude $t_{ij}=\sqrt{2w_{ij}/(p_i+s_j)}$ on the support and zero elsewhere. Start from the center list scaled by $\sqrt{s_j}$ and test against the site list scaled by $\sqrt{p_i}$. Both have norm one. A path between neighbors can switch only once, since no direction repeats. Every other path has zero pairing. Choose the sines to align the one-step contributions. Jensen's inequality and $\log(1+x)\le x$ give
$$
 1\ge\sum_{ij} w_{ij}\sqrt{L h_{ij}}\,e^{-c_{ij}/2},\quad
 h_{ij}=\frac{2p_i s_j}{p_i+s_j},\quad
 c_{ij}=\tfrac12\left(\sum_l t_{il}^2+\sum_h t_{hj}^2\right).
$$
The central cosine is included once and every other incident cosine occurs with probability one half. Direct summation gives $\sum w c=1$ and $\sum w/h\le M$. Taking logs and averaging gives $\log L\le1+\log M$, as claimed. The zero case is immediate.

Use the spectral contraction $F=\operatorname{clip}(a S,-1,1)$, $a=1.442287$. The two costs now enter separately,
$$
 a\mu\le1+\sqrt{eV},\qquad V=\tau\big[(a|S|-I)_+^2\big].
$$
The second term follows by Hilbert–Schmidt Cauchy–Schwarz. The earlier proof used a lower estimate on a signed test's average. This proof upper bounds the squared clipping residual directly.

## 2. The finite information the old record missed

For a signed four-dimensional cube, let $R_{2j}$ count rooted closed walks using exactly $j$ directions twice each, weighted by the product of traversed signs. Sum over all roots and all choices of directions. Define deficits
$$
 x=\frac{576-R_4}{192},\qquad y=\frac{5760-R_6}{384},\qquad z=\frac{40320-R_8}{384}.
$$
These normalizations divide the losses by $16\binom4j j!$. They make the unrestricted positive values of the normalized walk counts $3,15,105$. **The joint inequalities are**
$$
 0\le x\le2,\quad 0\le y\le15x,\quad
 \boxed{3z\ge34y-90x}.
$$
The last plane contains three noncollinear attained points with raw records $(576,5760,40320)$, $(448,1920,4480)$ and $(320,1152,3456)$. It is a supporting facet. The weaker $z\ge12y-40x$ follows since $y\le15x$. The earlier fourth and sixth moment estimates alone allow losses on the sixth moment with no compensating loss on the eighth. This facet forbids that combination.

**Exhaustion proof.** A vertex switch preserves each closed walk. Fixing a spanning tree leaves $32-15=17$ independent signs. [First enumeration](moment.py) counts paths by the parity mask of their non-tree edges, then performs the integer Walsh transform to evaluate all $2^{17}$ signings. For each subset of directions and initial vertex, decrement one remaining quota at every step. Quotas start at two on the chosen directions. At termination every coordinate has flipped evenly. The recursion assigns one rooted walk to each possible order and checks the total unsigned multinomial. The transform evaluates each mask against every signing exactly. Counts and all intermediate transform magnitudes are at most 40,320.

[Second enumeration](independent.py) uses another tree. On each subset of directions it takes the trace of the appropriate even matrix power by squaring the Frobenius norm of the half power. Inclusion-exclusion over subfaces removes walks missing a direction. At length $2j$ using all $j$ directions in a return forces two uses of each. Matrix powers here have entries at most $4^4$, and the Frobenius sum uses 64-bit integers. The two histograms agree including multiplicities. There are [306 rows](table4.txt), in order $R_2,R_4,R_6,R_8,$ multiplicity. Lean checks the deficit inequalities on all 306 rows by kernel reduction. [The independent check](check.py) also compares every generated Lean row with the transformed data. The bridge from the walk definition to the list is verified computationally and explained here.

## 3. Transfer to the whole signed cube

Now $x,y,z$ denote the corresponding *means* on uniform four-faces of the $r$-cube. The inequalities are linear and survive averaging. Let $d=1/r$ and $m_j=\tau S^j$. Then
$$
\begin{aligned}
 m_2&=1,\\
 m_4&=3-2d-(1-d)x,\\
 m_6&=15-30d+16d^2-(1-d)\big((1-2d)y+6dx\big),\\
 m_8&\le105-420d+588d^2-272d^3-(1-d)(1-2d)(1-3d)z .
\end{aligned}
$$
For the unsigned terms, cube characters give the moments of a sum of $r$ independent signs divided by $\sqrt r$. Equivalently count all even direction multiplicities. Uniformly choosing a four-face, a root and a $j$-subset of its directions samples a uniform global root and $j$-subset. The distinct-pair losses therefore carry multiplier $\binom rj j!/r^j$. The only additional signed loss at order six comes from words on two directions. On a square the positive and frustrated unscaled adjacency fourth moments are $8,4$ and the sixth moments are $32,8$. One-direction contributions never change. Hence the two-direction loss at order six is exactly six times the fourth-order loss before adjusting by $1/r$. All omitted eighth-order losses are nonnegative. No asymptotic truncation is used.

## 4. A continuous certificate

For every $s\ge0$,
$$
 (1.442287s-1)_+^2\le
 P(s)=0.00202-0.054234s^2+0.3689s^4-0.037536s^6+0.001387s^8.
$$
[Lean](Probe.lean) proves this over the continuum by expanding $P$ on two intervals and $P-(1.442287s-1)^2$ on four intervals and a tail. Bounded intervals use sums of $(s-l)^i(h-s)^{8-i}$ with nonnegative rational coefficients. The tail uses powers of $s-4$. [The generator](intervals.py) supplies the exact coefficients. The floating-point search is dispensable.

Set $A=0.3689$, $D=0.037536$, $E=0.001387$. For all positive signs the bound $\tau P(|S|)$ equals
$$
 0.637081-d(0.19426-0.21498d+0.377264d^2)\le0.637081-0.15d.
$$
For arbitrary signs the loss from this reference value is at least
$$
 (1-d)\left[Ax-D\big((1-2d)y+6dx\big)+E(1-2d)(1-3d)z\right].
$$
Insert $z\ge12y-40x$ and then $y\le15x$. The bracket is at least
$$
 x(0.00004-0.070036d+1.16508d^2).
$$
Because $0\le(1-d)x\le2$, the loss is at least $-0.140072d$. The unsigned finite-size slack absorbs it. Consequently $V\le0.637081$. This proves
$$
 \boxed{\mu\le\frac{1+\sqrt{e\cdot0.637081}}{1.442287}
 =1.6057592512\ldots<1.60576.}
$$
The final comparison uses the rigorous bound $e<2.7182818286$. The numeric ceiling improves the previous $1.647639$. It does not establish $e^{-1/2}$.
