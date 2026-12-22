# One fixed slice for the signed shuffle problem

## 1. Statement and convention

Use the [previous normalization](../Proof.md). The incidence cube in odd dimension $r$ has $M=2^{r-1}$ sites on each side, $N=Mr$ edges, $q=2N$. Regard these edges as letters. Their conflict graph $G$ has
$$
 (i,j)\sim(h,l) \quad\Longleftrightarrow\quad A_{il}\ne A_{hj},
$$
where $A$ is the site-center incidence matrix. The letter order is arbitrary and fixed. The scale is $a=\sqrt r/N$. Put $B=\max_\sigma\|a\sum_i\sigma_i P_i\|$, indexing physical Pauli letters by one index. The conjectured squared constant is $1/e$. The earlier [product and rotation bounds](../../Pruning.md) give $e^{-1/2}\le B<1.647639$.

Define $k=N/2$. Let $D_j$ have columns indexed by $j$-subsets $S$ and rows by $(j+1)$-subsets $Y$ of the letters. There is one nonzero per inclusion,
$$
 (D_j)_{S+i,S}=(-1)^{|\{h\in S:h>i,\ h\sim i\}|}=:d_i(S),\qquad i\notin S.
$$
Write $s=a^2\|D_k\|^2$. **One-layer theorem.** For every integer $L\ge2$,
$$
 (1+2/N)B^2\le 4s\le B^2+4L\epsilon+60/L^2,
 \qquad \epsilon=a^2 N(1+\Delta),\quad \Delta=2(r-1)(r-2).
$$
Consequently $4s-B^2=O((r^2/M)^{2/3})$ by choosing $L=\max(2,\lceil\epsilon^{-1/3}\rceil)$. This is exponentially small in $r$. All estimates use the inclusion between the same two layers. There is no optimization of the layer location, graph, signing or histogram.

**A single integer.** For any $p=p(r)\to\infty$, put $h=pN$ and
$$
 Z_h=\operatorname{Tr}[(D_k^* D_k)^h].
$$
This trace is **unnormalized**. It is the signed count of closed walks of $2h$ moves alternating addition and deletion on the two layers, with a marked starting $k$-set. Each move has the inclusion sign above in either direction. On a closed walk that product is the inversion sign of the toggle word. Equivalently, it is the sum over all pairs of endpoints of squared signed counts of length-$h$ walks starting in the lower layer. Indeed the bipartite adjacency squared restricts to $D_k^*D_k$ there. Every letter occurs evenly. Its odd-numbered and even-numbered uses alternate addition and removal. This condition restricts the previous all-even shuffles substantially.

The bounds
$$
 4s\le 4a^2 Z_h^{1/h}\le 4s\binom Nk^{1/h}\le4s\,2^{1/p}
$$
prove the following equivalence, also with $p=\lceil\ln r\rceil$.
$$
 \boxed{\limsup B^2\le1/e \iff
 Z_h\le\left(\frac{N^2}{4er}\right)^h\exp(o(h)).}
$$
The ordinary maximum over all histograms in [the prior theorem](../Proof.md) and this one prescribed count determine the same limiting scaled root. This is a comparison of rates. It does not pair off the discarded orders inside each individual histogram. The slice still has exponentially many vertices.

## 2. Why the full operator is the right comparison

The argument works for any conflict graph on even $N$ letters realized by Hermitian involutions $P_iP_j=(-1)^{[i\sim j]}P_jP_i$. All graphs admit such a realization using $X_i$ with $Z$ on higher conflict neighbors. Let $R$ be the raising map with blocks $aD_j$ on the full subset space. For each subset let $U_S$ be the product of the $P_i$ in decreasing order. Then
$$
 P_i U_S=d_i(S) U_{S\triangle\{i\}}.
$$
The block diagonal unitary with blocks $U_S$ conjugates $a\sum P_i\otimes X_i$ to the identity tensored with $R+R^*$. Diagonalizing the independent auxiliary bit flips gives all supplied signings. Therefore $B=\|R+R^*\|$ exactly. On a closed walk the product of toggles returns to the initial $U_S$ times the accumulated sign. Sorting the evenly repeated letters gives the inversion interpretation, independent of initial subset.

For a maximizing signing choose a unit physical eigenvector with expectation of absolute value $B$. On each of two successive auxiliary layers take the unit vector with coefficients $\prod_{i\in S}\sigma_i/\sqrt{\binom Nj}$ on layer $j$. Its transition matrix element with the other layer in the tensor realization has absolute value
$$
 B\,\frac{\binom{N-1}j}{\sqrt{\binom Nj\binom N{j+1}}}
 =B\frac{\sqrt{(j+1)(N-j)}}{N}.
$$
The diagonal conjugation preserves layers. At $j=k$ squaring yields the lower bound in §1.

## 3. Why one layer suffices

The commutator $R^*R-RR^*$ preserves each layer. On layer $j$ its diagonal is $a^2(N-2j)$. The off-diagonal entry exchanging an occupied letter with a vacant one is the difference of two two-step signs times $a^2$. It vanishes on commuting pairs. Each row contains at most $N\Delta/2$ conflicting exchanges and each costs at most $2a^2$. The maximum absolute row sum bounds the spectral norm by $\epsilon$. The cube degree follows by choosing one crossed incidence in two orientations. For each choose one of $r-1$ other neighbors, then exclude the two common neighbors that would complete the reverse incidence, leaving $r-2$ choices.

Choose a unit right singular vector $v_0$ for the middle block. Set $s_i=\|Rv_i\|^2$ and $v_{i+1}=Rv_i/\sqrt{s_i}$ while $s_i>0$, filling later $s_i$ with zero after termination. The successive unit vectors occupy orthogonal layers. Cauchy–Schwarz gives $\|R^*v_{i+1}\|^2\ge s_i$, hence $s_{i+1}\ge s_i-\epsilon$. Thus $s_i\ge s-i\epsilon$. If $s>L\epsilon$, the first $L$ links exist. In their span test $R+R^*$ on the positive sine vector with entries $\sin((i+1)\pi/(L+2))$, $0\le i\le L$. The sum of the two adjacent entries equals $2c$ times the entry, where $c=\cos(\pi/(L+2))$ and missing entries are zero. It follows that
$$
 B^2\ge4c^2(s-L\epsilon).
$$
For $s\le L\epsilon$ this already holds. Since $c^2\ge1/2$, $1-c^2\le10/L^2$ and $B^2\le3$, the upper bound follows. The same comparison for arbitrary graphs with $a=1/N$ uses $B\le1$. It holds with error tending to zero whenever $\Delta=o(N)$ at this scale.

## 4. Exactly which signs the restricted count sees

Write $g_{ij}=(-1)^{[i\sim j]}$ with $g_{ii}=1$. The loop adding $i$, deleting $j$, adding $l$, deleting $i$, adding $j$, deleting $l$ reads
$$
 g_{ij} g_{jl} g_{li}.
$$
Start with $j$ present and $i,l$ absent. Every distinct triple can be read for $N\ge4$. Any nonbacktracking cycle in this inclusion graph has length at least six, since two distinct lower neighbors have at most one common upper neighbor.

Fix an anchor 0. Equal anchored triangle signs for $g,g'$ are equivalent to $g'_{ij}=u_i g_{ij}u_j$, with $u_i=g_{0i}g'_{0i}$. This is Seidel switching. Conversely every such switch is invisible to every closed alternating walk. For a sorted set $S=(i_1<\cdots<i_j)$ on either layer put
$$
 b(S)=\prod_{t=1}^j u_{i_t}^{k+1-t}.
$$
Inserting a letter $i$ with $q'$ larger letters changes the factor by $u_i^{q'}\prod_{h\in S,h>i}u_h$, precisely the change of $d_i(S)$. This is diagonal sign conjugation on the two layers.

The record for *all labeled closed alternating walks* is therefore exactly the switching class, also called a two-graph. Over arbitrary labeled graphs it needs $\binom{N-1}{2}$ bits. Switching can make the anchor isolated and the other edges are then free. Their independent signs are attained as the anchored triangle readings. This argument concerns all walk queries, not just one trace.

Two graphs both of maximum degree strictly below $N/4$ cannot differ by a nontrivial switch. A vertex on the smaller side would have its cross-cut degrees in the two graphs sum to at least $N/2$. Hence for large cube dimensions the labeled data also determine the sparse representative uniquely. Without the sparsity restriction the empty graph and the balanced complete bipartite graph have identical alternating data. Their unscaled full norms divided by $N$ are respectively $1$ and $1/\sqrt2$. This checks the need for a small commutator in the comparison.

## 5. The remaining inequality in probability normalization

Use uniform probability on each layer, with $k=N/2$. For a real function $f$ on the lower layer write
$$
 (Uf)(Y)=\frac1{k+1}\sum_{i\in Y} d_i(Y\setminus\{i\})f(Y\setminus\{i\}).
$$
Both diagonal weights in the uniform norms are constants. Thus
$$
 \|U\|_{2\to2}^2=\frac{\|D_k\|^2}{(k+1)(N-k)},\qquad
 r\|U\|_{2\to2}^2=\frac{4s}{1+2/N}.
$$
It follows that $B^2\le r\|U\|_{2\to2}^2\le B^2+O((r^2/M)^{2/3})$. The product lower bound gives $r\|U\|^2\ge(1-1/r)^{r-1}$. Hence the missing sharp inequality is exactly
$$
 \boxed{\mathbb E_Y (Uf)(Y)^2 \le \frac{1/e+o(1)}r \mathbb E_S f(S)^2
 \qquad\text{uniformly in real } f.}
$$
The case $f=0$ is harmless. Complex functions give the same supremum by separating the real and imaginary parts.

There is a useful equivalent local expression. Given $Y$, choose distinct $i,j$ uniformly without replacement. Write $z_i=d_i(Y\setminus\{i\})f(Y\setminus\{i\})$. Then
$$
 \mathbb E(Uf)^2=\frac{\mathbb E f^2}{k+1}+\frac{k}{k+1}\mathbb E z_i z_j.
$$
The diagonal is $o(1/r)$ for unit norm. Terms with $i\sim j$ have total absolute contribution at most $\Delta/k$ for unit norm. Indeed the symmetric ordered sampling gives $2|z_i z_j|\le z_i^2+z_j^2$. Conditional on $S=Y\setminus\{i\}$, $i$ is uniform outside $S$ and $j$ uniform inside $S$, hence the probability of conflict is at most $\Delta/k$. The latter bound alone suffices for $o(1/r)$, even when $f^2$ concentrates on high-cut subsets. In these formulas conflict probability on a uniform pair is $\Delta/(N-1)$, but the weighted conditional estimate uses $\Delta/k$.
