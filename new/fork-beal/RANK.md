# A rank obstruction on one attained record

**New finite result.** Start with the raw Boolean cube and any bank of affine bits. A panel exposes $w$ bits using $s$ paid products with unrestricted sharing. Take **any** Boolean function $f$ of the exposed bits. It may be the indicator of a specified record, a union of records, or the answer to an arbitrary free decoding. Use binary rank throughout.

$$
H_f(x,y)=f(x+y),\qquad
B_f(x,y)=f(x+y)+f(x)+f(y)+f(0).
$$

[Bound.lean](Bound.lean) and [Polar.lean](Polar.lean) prove

$$
\operatorname{rank} H_f\le 2^{w+s},\qquad
\operatorname{rank} B_f + 2 \le \operatorname{rank} H_f\quad (f\text{ nonconstant}).
$$

In particular any submatrix of $B_f$ of rank $r>0$ costs at least $\lceil\log_2(r+2)\rceil-w$ changes. No bilinearity assumption on the interaction function is needed. Compare [the algorithm's interaction term](https://github.com/WILLxORxBILLY/obelisk-everything/blob/49e0d6c47ba0b443bc09b6a0a95d5cd546166986/algorithm-20261223/checks/lean/Chain.lean#L10815-L10900), which proves bilinearity in a restricted depth case. The gate-count result here allows nesting. [Program bridge](ALGORITHM.md) · [December 21 problem](PROVENANCE.md).

## How joint parities enter

For $f=[Q=r]$ and free targets $Y_i=1+x_i$, let $m_r(S)$ be their joint product sum on $r$. The raw ANF coefficient $c_A$ of $f$ is exactly $m_r([n]\setminus A)$, by summing on the coordinate face $A$. Thus all orders enter a single matrix

$$
C_{A,B}=
\begin{cases}
m_r([n]\setminus(A\cup B)) & A\cap B=\varnothing,\\
0 & \text{otherwise}.
\end{cases}
$$

Expand $f(x+y)$ in the two sets of variables. Each selected raw variable goes to exactly one side, proving $H_f=ZCZ^\top$ with $Z_{x,A}=[A\subseteq\operatorname{supp}x]$ invertible by triangularity. Removing the empty row and column gives the coefficient matrix of $B_f$ after dropping zero rows and columns. These two ranks can therefore be tested on mixed low and high orders, or lower bounded with any known minor. A monomial of maximum degree $d$ already gives rank at least $2^d$ by restricting $C$ to its subsets and ordering columns by complements. The rank bound contains the usual degree bound.

For arbitrary target functions $Y$, consider the matrix whose rows are shifts $a$ and whose columns are target subsets $S$, with entries $\sum_x f(x+a)Y_S(x)$. This is $H_f$ times the target-product table. Its rank is bounded as well. Its row at zero gives the requested joint parities. A single row in a general target dictionary does not give the whole matrix. Domain restrictions can be included in the test columns. Absorbing a costly promise predicate into $f$ without charging for it would invalidate the cost argument.

The order $n-2$ slice alone is $B_f(e_i,e_j)$ off the diagonal, with zero diagonal, for the complemented raw targets. [Balanced example](polar/README.md) exhibits two width-two panels on eight inputs with four equal record sizes and cubic indicators throughout. At 11 they agree at orders seven and eight. One has sixth-order rank six and costs one change. The other has rank eight and costs two. Even given all those matching statistics, each sixth-order entry of the latter can individually be reproduced at cost one. Their simultaneous values cannot.

## Proof of the bound

**A free bank.** With no gates, $f(x+y)$ depends only on the affine panel readings at $x,y$ and their constant offsets. It is a submatrix with repetition of a $2^w$ by $2^w$ table. This already allows a free decoder.

**Take out the first gate.** Let $p=uv$ with affine $u,v$. Introduce one independent bit $z$ in place of this shared value. The remaining program now has $s-1$ gates and still has $w$ outputs. Write $F(x,z)$ for its decoded answer. It agrees with $f(x)$ on $z=p(x)$. [Translate.lean](Translate.lean), `pullProgram`, proves the simulation even for functional wire banks, where a wire can have multiple representations. It makes no assumption on evaluations off this graph.

Write $H=H_F$ and $D(x,y)=F(x+y,0)+F(x+y,1)$. Then $2\operatorname{rank}D\le\operatorname{rank}H$. Indeed, on the column span of $H$, adding the two slices maps onto the image of $D$. The kernel contains a copy of that image with the same value in each slice. [Half.lean](Half.lean) sharpens this to an identity. With $A(x,y)=F(x+y,0)$,

$$
\operatorname{rank}H=\operatorname{rank}D+
\dim(\operatorname{im}D + A(\ker D)).
$$

Thus equality in the inequality holds exactly when $A(\ker D)\subseteq\operatorname{im}D$.

**Pay for the substitution.** Put $a=u+u(0)$ and $b=v+v(0)$. Then

$$
p(x+y)=p(x)+p(y)+p(0)+a(x)b(y)+b(x)a(y).
$$

Let $T$ be the submatrix of $H$ with row $(x,p(x)+p(0))$ and column $(y,p(y))$. Toggling $z$ adds the difference of the two slices, regardless of its current value. Hence

$$
H_f=T+\operatorname{diag}(a)D\operatorname{diag}(b)
     +\operatorname{diag}(b)D\operatorname{diag}(a).
$$

The three ranks sum to at most $\operatorname{rank}H+2\operatorname{rank}D\le 2\operatorname{rank}H$. Induct. `double` and `translationBound` check these steps.

**Remove the margins.** Every nonzero translation-invariant subspace of functions on a binary cube contains the constant one. Start with a nonzero member. For each translation in turn, if it changes the member, add the translate. The sum remains nonzero, becomes invariant under this translation, and stays invariant under the earlier commuting ones. The final member is a nonzero constant. Subtracting the value at zero from each column of $H_f$ therefore loses one rank. The new rows are differences of translates, so their span is again translation invariant, and nonzero for nonconstant $f$. Centering the rows loses another rank. This gives $B_f$. `invariant`, `dropRank` and `twoLess` check the two losses. In fact each centering kills at most one dimension.

## Stronger simultaneous form and sharpness

The following additions are by hand. Stack the columns from **all** decoded functions and their translates. The combined rank is still at most $2^{w+s}$. At zero gates all columns are functions of the same $w$-bit input reading. In the induction concatenate the $H$ matrices horizontally, and likewise the $D$ matrices. Folding still maps onto the combined derivative space. Adding the two columns at each pair of opposite last-bit values still puts its duplicated image in the kernel. The diagonal factors on the left and the row selection in $T$ are common to every decoder. The same rank estimate applies. This proof requires one shared program throughout.

For $t=w+s\ge2$ and $w\ge1$, use columns consisting of the $2^t-2$ nonzero $t$-bit words other than the all-ones word. Group the resulting $t$ linear forms into $w$ nonempty products. At the all-ones record the coordinate interaction matrix exchanges complementary columns. It has rank $2^t-2$. This meets both bounds exactly. It also gives any smaller even matching rank by retaining complementary pairs. The [native checks](polar/README.md) separate the external test for record membership from the panel cost.

The matrix ceiling is automatic once $w+s\ge n$ on $n$ raw bits. It can obstruct survival **past the threshold for a specified joint test** even while the global ceiling is informative. At full raw degree use the exact [gate expansion](GATES.md), [cancellation criterion](PARITY.md) and [sharp negative controls](SHARP.md). This finite rank bound alone cannot imply an asymptotic separation.

## Earlier uses of the same name

[HC5](../../3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/HC5.lean#L16-L37) counts distinct polar rows under an explicit affine-plus-sum-of-affine-products hypothesis. [SinkRankTwo](../../3-studies/computation/multi-cut-complexity/sink-rank-two/SinkRankTwo.lean#L43-L68) obtains a similar count from a congruence for active indices. The new `Passage.polarBound` bounds binary matrix rank for arbitrary decoded shared programs. A count of distinct rows and the dimension of their span can be very different for nonlinear rows. Neither older proof was imported here.
