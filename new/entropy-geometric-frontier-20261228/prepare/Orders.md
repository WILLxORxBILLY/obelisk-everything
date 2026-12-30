# Exact decision at every order in the sliding assignment

[Report 24](README.md) · [Projection tests](orders.py) · [Decision algorithm](decide.py) · [Small orders](decide.log) · [Report 23 constructor](../cycle/Orders.md)

## 1. One bit of arithmetic beyond the dimension bound

Use precisely the phase matching from section 3 of Report 23, with the chronological window as the public input. Put $N=2^k$, $M=N/2$. Keep linear combinations and reuse free. The minimum number $G_k$ of shared products needed to prepare the shift span is
$$
 \begin{cases}
 0 & k=1,2,\\
 M-1 & 3\le k\le5,\\
 M+1 & k=6,7,\\
 M+1+\mathbf1_{\{\text{no successful start}\}} & k\ge8 .
 \end{cases}
$$
Section 4 defines the test entirely by raw columns, linear systems and partition refinement. Its runtime is polynomial in $N$, which is exponential in $k$. At eight and nine there is no successful start, so the exact answers are 130 and 258. The indicator can change at most once, from one to zero. I have not settled whether it ever changes. This last question concerns simplifying a computable exact formula. The [free assignment formula](Design.md) has no such test.

Write $\Delta$ for the difference across matched pairs of opposite windows and $I=\ker\Delta$. Put $R$ equal to the initial affine bank. By [Appendix E](support/Bounds.md) the target is $R+I$, and $R\cap I$ consists just of constants for $k\ge3$. A fresh product either increases difference rank by one or increases the invariant dimension by one. Exactly $M-1$ of the second kind are necessary. Call the first kind auxiliary. All dependent products can be discarded.

## 2. One more sign never increases the auxiliary cost from eight on

For $k\ge8$ let $C_k,X_k,L_k$ be the affine successor, transversal and orbit length of Report 23. The class of phase $j$ consists of $C_k^j X_k$ for $0\le j<L_k$. Each class spans affinely. At eight and at every doubling the transversal has cube edges in all coordinate directions. At intermediate orders it is a full linear inverse image of such a set. The successor is invertible affine. Every matched edge in class $j$ has the same direction $\delta_j$, the linear part of $C_k^j$ applied to the last flip. Together these directions span, since the opposite trace has rank $k$.

For $k>8$ put $y=Dx$, the adjacent differences of the raw window. This sends the transversal onto its predecessor, including at doublings by the projection argument of Report 23. It intertwines successors and sends the last flip to the last flip. Thus it sends each phase class onto the corresponding earlier class, reducing the index modulo $L_{k-1}$, and sends matched pairs to matched pairs. The two lifts of a matched edge are exchanged by complementing the entire input. Indeed the map of endpoints is two-to-one and matching is a bijection between the endpoint fibres.

Assume we have all invariants of $y$. In the coordinates $(b,y)$, $b=x_0$, the edge change of $b$ is a function $\eta$ of the lower pair since the two lifts are complements. The linear reading $\tau(y)=(D^{k-2}y)_0$ flips along every lower edge. This follows from the last nonzero difference of its rank-$(k-1)$ half-difference trace. Hence
$$z=b+\tau(y)\eta$$
is invariant and separates the two lifts. One product gives $z$. A further $M/2-1$ products with a basis of old invariants excluding one give every invariant at this order. Thus $G_k\le G_{k-1}+M/2$.

At eight use the fourth-gate split of Appendix E with first six masks $17,34,68,136,160,240$ and correction mask 153. The [test](orders.log) checks the even-phase indicator on all 256 words and splits every remaining cell in 126 products. This gives 130. Any improvement would improve nine by the lift, contradicting Appendices D and E. The inductive upper bound is therefore $M+2$ for all $k\ge8$.

## 3. Two auxiliary products are unavoidable

Call a function regular here if its edge change is constant within each phase class. Affine corrections preserve this property. A regular quadratic must be affine. Its derivative in direction $\delta_j$ is affine, hence constant everywhere since it is constant on the spanning class. Its polar matrix therefore kills all $\delta_j$ and vanishes.

Suppose a first invariant gain occurs within two products. After affine correction it is a nonconstant invariant. By the quadratic result and Boolean squaring, its nonlinear part has to be
$$
 f=abd+cd
$$
up to affine terms, with $a,b,d$ independent linear readings and $c$ linear. Indeed a first gate may be written $ab$, and the next one $(ab+c)d$ after adding one factor to the other if both use the first gate. A further multiple of $ab$ is absorbed by changing the constant in $d$.

We show that even regularity of such a cubic is impossible. For $k>8$ write $\bar x$ for bitwise complement. At intermediate orders complement fixes every class, by the full inverse image construction. At powers $k=2n$ it shifts the class by $k$ and preserves the edge direction. In either case $f(x)+f(\bar x)$ is a regular quadratic or lower, hence affine. Contraction of the leading exterior triple shows that $a,b,d$ all vanish on the all-ones vector. The linear part of this complement difference is consequently $c(\mathbf1)d$.

In fact the edge change of $f$ agrees on complementary classes. Only the power case needs proof. At phase zero fix a representative $v\in X_n$. Vary $y$ in the affine parametrization $(y,v+y)$, and apply $C_k^j$ for any phase. The edge derivative in the fixed direction $\delta_j$ is a polynomial of degree at most two in $y$. It has one constant value on
$$Y=\{0u:u\ne0\}\cup\{1^n\}$$
and the complementary class value on $\bar Y$. If those values differ, restricting to $y_0=0$ gives a single exceptional value at zero, requiring degree $n-1>2$ by the all-variables coefficient. This is impossible.

Thus the affine complement difference has zero derivative on each $\delta_j$, forcing $c(\mathbf1)=0$. All four linear forms factor through $D$. After removing affine terms the cubic descends to order $k-1$, retaining its independent leading triple and regularity by surjectivity on each class. Repetition reaches eight.

At eight form the 128-row matrix of edge differences of all monomials of degrees two and three, adjoining the sixteen class indicators. The nonzero combinations in its kernel, projected onto monomials, are exactly the 511 possible nonlinear regular parts. Contract their leading triples as in [Appendix D](Cubics.md). Only twelve have support rank three. In eight cases the minimum number of linear arguments modulo affine is five, in four it is six. This number is eight minus the dimension of directions with constant derivative. The [finite check](orders.py) tests every direction and excludes even four arguments. The first two products must therefore both be auxiliary.

## 4. Testing a start without searching long circuits

For each possible first pair of auxiliary products $p,q$, let $B$ be the list of raw coordinate columns followed by $p,q$, requiring independent differences. Enumerate products by two-dimensional planes in the current coefficient space. A basis change modifies the product only by available linear terms, since the determinant is one. Constants need no enumeration. There are $O(N^4)$ starts.

Begin with one cell of all opposite pairs. Maintain all functions constant on each cell, together with the span of $B$. Once any new invariant is available we may refine the cells by its values and generate all resulting indicators by multiplication, skipping dependent results. Each fresh product here buys exactly one dimension of invariants because all differences stay in $\Delta\langle B\rangle$. Refinement only increases later options. A successful start is one for which the following iteration reaches singleton pairs.

1. In a cell $S$, solve for combinations of $B$ with zero edge change on $S$. If one varies within $S$, multiply it by the cell indicator and refine. This covers products whose two factors modulo cell functions are dependent, since on each cell the product plus a linear correction is then affine in $B$.
2. Otherwise enumerate independent $u,v\in\langle B\rangle$. Solve the binary linear system
$$
 \Delta(uv+\alpha v+\beta u+w)=0
$$
for cell functions $\alpha,\beta$ and $w\in\langle B\rangle$. The omitted $\alpha\beta$ is already available. If a solution varies inside any cell, refine using it. Testing one particular solution and a basis of the homogeneous space suffices. A varying homogeneous row is the sum of two feasible rows, so both can be produced within the same difference span. If one has already been produced the redundant gate is skipped.
3. If neither step can refine, the current space is closed under every product that stays in the allowed difference span. No further gain can be made. A nonsingleton cell then witnesses failure, since the differences of $B$ are independent and all currently available invariants are cell functions.

The implementation optionally filters the second step by eliminating all differences of $B$ and of its products with cell indicators from the pair-product columns. Only rank-two exterior masks in the remaining kernel can come from independent factors. Their row spaces give the factor planes. Large kernels revert to direct enumeration. Each stage has $O(N^2)$ possible factor pairs and polynomial size linear systems. There are fewer than $M$ proper refinements.

By section 3, two auxiliaries must come first for $k\ge8$. By section 2 three always suffice. This proves the formula. At three through five the same procedure succeeds directly from the raw bank. At six and seven the linear and quadratic differences are independent so an auxiliary must come first. Every single auxiliary plane fails. Two suffice with mask pairs $(1,2),(4,32)$ at six and $(1,30),(14,16)$ at seven. [The log](decide.log) records those runs. The optional command `python3 -I decide.py K` runs the general decision for a specified integer $K\ge8$. It can be much slower than the specialized nine-sign exclusion. The order checks through 17 exercise the lift and bounds only.
