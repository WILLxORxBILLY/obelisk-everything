# 06 · Sharp two-selector ambiguity and a stronger price for every row

## Theorem 4

In the unrestricted Bloch problem at a fixed readable destination use the uniform diagnostic and the exact same-command origin orthogonality of [Report 06 §06](../report-06/06-pair.md). For a given predecessor and its used sign, let $e_X$ be the Holevo information of the unused fair sign in its two memory states. At uniform cost $C\le1.270541306944$ bits,
$$
 \boxed{\min_X e_X>0.0487\ \text{bit}.}
$$
This strengthens [Report 03 §06](../report-03/06-every-row.md), which obtained $0.00778944$. The proof gives an exact tradeoff for a relaxed problem involving only two decisions. It does not assume projections for other commands commute, bound the environment dimension, or show that the two-decision extremizers can reproduce the Bloch outputs.

### The exact relaxation

Let $F,t$ be independent fair bits and $M$ a quantum register in states $X_t$ for $F=0$ and $Y_t$ for $F=1$, with $X_t\perp Y_t$ in support. Put $e_X=I(t;M\mid F=0)$, and write $H(F\mid M)$ for the remaining uncertainty in bits. Let $h$ be binary entropy and $g(u,v)=(u+v)h(u/(u+v))$ with its continuous conventions. The supremum of $H(F\mid M)$ at $e_X\le e$ equals the supremum over finite lists $x_j,y_j\ge0$, $\sum x_j=\sum y_j=1$, $p_j\in[0,1/2]$, $\sum x_j h(p_j)\le e$ of
$$
 \sum_j f(p_j,x_j,y_j),\qquad
 f(p,x,y)=\tfrac12[g(x(1-p),yp)+g(xp,y(1-p))].
$$

Choose projections $P_t$ separating $X_t$ from $Y_t$. Decompose the two projections into common blocks of dimension one or two by diagonalizing $P_0P_1P_0$ on the first range. Each eigenvalue strictly between zero and one supplies a plane with its normalized complementary component under $P_1$; orthogonality follows from $P_1^2=P_1$. The commuting remainder splits into lines. Each plane has one rank-one projection for each $t$. One-dimensional blocks can be padded to planes by complementary ranks on an unused line.

Pinch onto these planes, then average the ensemble with its image under simultaneously relabelling $t$ and conjugating by a block unitary exchanging $P_0,P_1$. On each plane this unitary can be the reflection interchanging the lines, after fixing phases. The first step is a channel. The second does not increase either $I(F;M)$ or $e_X$, by convexity of Holevo information in the states at fixed prior and invariance under the relabelling. Both steps preserve the same-command separation. Now within each plane the two $X$ lines occur with identical block weight $x_j$, and the two complementary $Y$ lines with weight $y_j$. The modulus of the overlap of the $X$ lines is $1-2p_j$. Their fair average has spectrum $(1-p_j,p_j)$ and the opposite label has the reversed spectrum in the same basis. Evaluation gives the two displayed sums. Conversely direct sums of precisely these planes realize every finite list. The pinching is a proof operation. It need not preserve the terminal channel.

### A dimension-free supporting inequality

For all $p,x,y$ in the stated ranges,
$$
 f(p,x,y)\le 2.1\,x h(p)+0.043\,y.
$$
For $0<p\le2^{-16}$ use $g(u,v)\le2\sqrt{uv}$ from the binary entropy-affinity inequality, so $f\le2\sqrt{p(1-p)xy}$. Here $h(p)\ge16p$ and $2.1(0.043)>1/16$. Endpoints with zero mass follow directly.

For the rest divide by $x$ and set $s=y/x$. The function $f(p,1,s)$ increases weakly in $p$ because adding binary symmetric noise increases conditional entropy. It is concave in $s$ by the entropy perspective. On a cell $[a,b]$, choose a positive rational $t$ and use its tangent at $(b,1,t)$. With
$$
 k=\tfrac12\big[p\log_2(1+(1-p)/(tp))+(1-p)\log_2(1+p/(t(1-p)))\big]_{p=b},
$$
the required two checks are $k\le0.043$ and $f(b,1,t)-tk\le2.1h(a)$. They imply the bound for **all** $s\ge0$. [The certificate](certificates/jordan.json) tiles the remaining interval by 2,675 exact dyadic cells. [The verifier](jordan.py) checks adjacency and both inequalities in Arb balls at 180 bits. Floating point selects witnesses only when regenerating the file. Verification reads fixed integers. Summing gives $H(F\mid M)\le2.1 e_X+0.043$.

### Application at zero price

Take the two commands differing only in the sign unused by the selected row, and label that row $F=0$. Put $B_0=I(Z;Y)$ for the terminal information about the uniform command and $E$ for that information restricted to this adjacent pair. Write $\Delta=S(b)-S(u_+)$ for the one-site information in the other row. Condition the information loss under the terminal channel on the uniform partition into this pair and its complement. As in Report 06, nonnegativity on the partition and the complementary pair gives
$$
 2(C-1-B_0)\ge I(t;M\mid\text{pair})-E .
$$
Within this pair, invert the chain rule using $I(F;M\mid t)=1$. Then $I(t;M)=(e_X+e_Y)/2-H(F\mid M)$ and $e_Y\ge\Delta$ by the actual output. Thus
$$
 2(C-1-B_0)\ge \Delta/2-E-0.043-1.6 e_X .
$$
At the stated cost, $\Delta/2-E-2(C-1-B_0)>0.120920709$ by the [earlier enclosed edge calculation](../report-06/certificates/pairs.json). This proves the claim. The inequality is affine, so the entropy telescope gives the same strict floor on the limiting lower **average of the minimum** over rows, times and destinations in a competitive sequential implementation (minimize over rows inside the average). For vanishing error use the corrected exact ensembles of Report 03. It is not a per-step claim about arbitrary noisy projectors.

The unrestricted interval remains $1.270450366546<R<1.270541306944$. The result constrains the possible joint geometry of optimizers. Replacing the four-command common decoder by a separate decoder on every pair would not prove achievability.
