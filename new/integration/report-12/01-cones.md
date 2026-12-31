# 01 · Linearizing the missing dimension

We use the [all-word game of Report 09](../report-09/05-toggle.md) and [forest equivalence of Report 10](../report-10/01-normal.md). Load one case and initial bit. One fixed unitary per command, independent rows over the binary field, every finite word legal, one common terminal binary read, worst-case signed expectation at least $\beta>0$. Every summand counts. There is no receipt, reset, separate selector, intervening output or decoder history. The converse includes mixed states and noncommuting controls. Let $p=\beta^2$, $q=1-p$, and in the open high band let $r=\lceil1/q\rceil$ and $v=1/q-(r-1)$.

For $1/2<p<1$, it is enough and necessary to use a forest. Each edge is a case. Each vertex has a space of dimension $d_i-s_i$ for degree $d_i$ and saving $s_i$. Leaves save zero. Each hub saves at least one with $s_i\le qd_i$. The read is one rectangular contraction between the two colors with operator norm at least $\beta$ on every edge block. There is no specified value on any other block. Equivalently use a Gram space with orthogonal vertex spaces **within** each color, and select a vector at each end of every edge, with normalized real inner product at least $\beta$. This auxiliary space specifies entries of the cross matrix only.

## Theorem 1 · One relation at each hub

For a tree whose hubs each save one, impose just one vanishing sum of incidence vectors at each hub. Initially assume a witnessing family with a relation having no zero coefficient at each hub. This assumption is automatic when $d_i=r$ since the other $r-1$ incidences are independent. Indeed any subset of $t$ incidences spans at least $pt$ dimensions by projecting the opposite orthonormal endpoints onto its span. For $t\le r-1$ this exceeds $t-1$.

One may make all coefficients one, simultaneously, by multiplying **both ends of each edge by the same nonzero complex number**. Choose a root relation and propagate along the tree. Multiply the next relation by a single scalar to agree on the entering edge. All private edges are free to take the resulting scale. Relative signs, normalized correlations and within-color orthogonality are unchanged. There is no multiplication around a cycle. A vertex with no full-support relation has an incidence absent from every relation, since a finite union of proper linear subspaces cannot cover the relation space. Split off that incidence as a separate leaf, restrict the remaining vertex to the other span, and retest. This keeps the saving and the edge count. A leaf carried away from a private edge makes a perfect one-edge component.

Use one independent coordinate per leaf, and for a degree-$d$ hub use $d-1$ slots with the last incidence the negative of their sum. Let $R,T$ be the corresponding edge-by-slot matrices for the two colors. The entire test is a real semidefinite feasibility problem
$$
 G=\begin{pmatrix} A&C\\ C^t&B\end{pmatrix}\succeq0,\quad
 A,B\text{ block diagonal by vertex},\qquad
 2(RCT^t)_{ee}\ge\beta(RAR^t+TBT^t)_{ee}.
 \tag{1}
$$
Require every incidence squared norm at least one, possible by global scaling. The real part of a Hermitian Gram matrix works here because the relations are real after the change of scale. The equations retain no rank bound. Each vertex has only the indicated number of slots.

Necessity follows by starting with unit witnesses, choosing the phase for real positive overlap and making the simultaneous change of scale. Conversely by the arithmetic-geometric mean inequality the normalized inner product suffices. The witness vectors can be normalized separately for loading. Realizing their local Gram spans costs at most the original number of slots, padded if necessary. In particular a convex combination of solutions to (1) still uses only those slots. No copy of the mixing index is carried.

## A certificate on the other side

For positive edge weights $w$, put $M=R^t\operatorname{diag}(w)T$. Seek
$$
 H=\begin{pmatrix}P&-M\\-M^t&Q\end{pmatrix}\succeq0,
 \quad
 P_{ii}=\beta(R^t\operatorname{diag}(w)R)_{ii},\qquad
 Q_{jj}=\beta(T^t\operatorname{diag}(w)T)_{jj},
 \tag{2}
$$
where indices $i,j$ denote **whole vertex blocks**. Off these blocks $P,Q$ are free. Pairing with $G$ gives exactly the weighted sum of the negatives of the edge excesses in (1). A higher bias would give a negative trace product, impossible. A positive definite $H$ excludes even equality. We use concrete certificates, so this argument needs no constraint qualification.

## Simultaneous contact equations

Order the slots so $A$ has the smaller size. Use the following sufficient equations for a matched certificate, with $P,B$ positive definite and weights positive. Fix $w_0=1$ and $B_{00}=1$. Choose the off-block entries of $P$, the vertex blocks of $B$, scalar $\beta$, remaining weights and a real rectangular $W$. Put
$$
 PW=M,\quad Q=M^tW,\quad C=WB,\quad A=WBW^t .
$$
Require the prescribed diagonal blocks of $Q$, zero off-block entries of $A$ and equality in (1) on every edge except edge zero. Use the prescribed diagonal blocks of $P$ throughout. Then
$$
 G=\binom WI B\binom WI^{t},\qquad
 H=\binom I{-W^t}P\binom I{-W^t}^{t}.
$$
In particular $Q$ is symmetric and $HG=0$, so the remaining edge equality follows by the trace pairing and $w_0>0$. Positive definite $A$ and $B$ ensure no missing incidence. These equations need not describe every optimum. They furnish exact contacts on the two winning diagrams.

**Actual execution.** In local square-root coordinates take $K=A^{-1/2}CB^{-1/2}$, so $KK^t=I$. The two endpoint lines are the normalized columns $A^{1/2}R^te_i,B^{1/2}T^te_i$. Load their direct sum divided by $\sqrt2$ with initial relative sign. Root the tree and assign one bit per edge to the downstream side. A command acts by the resulting diagonal signs, taking the parity against its supplied column. The Hermitian observable with cross blocks $K,K^t$ gives the signed bit after every word. All matrix columns and both color spaces count. No case identity is supplied to the observable.
