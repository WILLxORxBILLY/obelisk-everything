## 27.12 · A different obstruction from optimality

Matching a single infinite value and maximizing there are different requirements. Consider an affine predictive state with rational updates $v\mapsto b_l+D_l v$ and rational affine read, with all linear products exponentially decaying. Prepending a letter to the reversed history performs exactly the issued update. The late response is continuous on all infinite reversed strings, every such string can be approached, and initialization washes out uniformly. By [26.5](../26/EXTRACTION.md) and the high suffix of [25.5](../25/ATTAIN.md), an optimum has global maximum $m$ at $L$.

Consider more generally a finite graph with a specified infinite path reading $L$. Along a path $x$, write $n$ for the number of edges before the next edge $e_n$, and $k_n$ for the number of preceding B's. Consider a sum of finitely many terms
$$
 \sum_{n\ge0} u^{n-k_n}v^{k_n}
    (a_{e_n}n+b_{e_n}k_n+c_{e_n}),
       \qquad 0<|u|,|v|<1.
$$
All parameters are rational and may differ by term. Signs of the products can be put into finite vertex flags. Include constants freely. We compare against all infinite paths from the same start. For application to a device the path branches must represent legal continuations with their actual scores. A graph with a single permitted Fibonacci history is not assumed.

**Linear reward theorem.** If the specified path maximizes the total, its value is rational. In fact an ultimately periodic path realizes the same value. This rules out the required ceiling for arbitrary finite sums, even when the denominator test in 27.8 is silent.

After incorporating signs, combine terms with identical positive multiplier pairs. Any two remaining pairs have distinct exponential rates along $L$. Equality would say $a^{1-\gamma} b^\gamma=1$ for positive rational ratios $a,b$. If $b/a\ne1$, Gelfond–Schneider makes $(b/a)^\gamma$ transcendental. Otherwise both ratios are one. The floor count differs from $n\gamma$ by less than one, so the relative size of each slower term decays exponentially compared with a faster one.

<!-- page -->

## 27.13 · Why the tail must follow a finite set of maximizing choices

Work on the graph after discarding dead ends. Consider the group with largest rate. At depth $n$ on $L$, divide all remaining scores by its positive accumulated multiplier. The leading group now contributes
$$
                  n A(\pi)+k_n B(\pi)+C(\pi)
$$
for continuation $\pi$. Here $A,B$ are ordinary discounted sums of $a,b$ with the group's letter discounts. $C$ uses the full reward counted from a fresh origin. All three are uniformly bounded. Other groups together contribute $o(1)$ uniformly by 27.12.

Maximize $A+\gamma B$ at each vertex. The Bellman map takes the maximum of edge reward plus edge discount times successor value. It contracts in the supremum norm. Choose an attaining edge everywhere. Its stationary values are in $\mathbb Q+\gamma\mathbb Q$ by rational linear solution. Mark all attaining edges. Any first edge outside this tight graph has a fixed positive loss in this leading problem. Multiplying by $n$ dominates the bounded rounding remainder, $C$ and all smaller groups. Thus after some point the given path uses only tight edges.

Write the optimal values as $A_s+\gamma B_s$ at vertex $s$. On each tight edge the two rational coordinates separately satisfy the Bellman equality by irrationality. Hence every all-tight continuation has exactly these two sums. The remaining $C$ on the tight graph is an ordinary discounted sum with rational immediate reward
$$
             c_e+d_e(A_{s'}+1_{\{l=B\}}B_{s'}),
$$
where $d_e$ is the positive discount and $s'$ the successor. This follows by shifting the two counts by one step. Optimize again. A fixed loss now dominates the remaining $o(1)$. The path eventually stays in this second tight graph, where all continuations preserve the entire leading score at the current cut.

Repeat inside this graph for every smaller group. At a sufficiently late cut every continuation in the final graph preserves the full value. Choose any ultimately periodic one. Its affine-count sums are rational by geometric summation and its derivative. This proves the theorem.

<!-- page -->

## 27.14 · From degree one to degree two

Let $0<\delta\le1/64$ be rational. Put
$$
 Q(n,j)=n^2-3nj+j^2,\qquad
 H(n,j)=\frac{Q(n,j)}{1-\delta}
  +\frac{(2n-3j)\delta}{(1-\delta)^2}
  +\frac{\delta(1+\delta)}{(1-\delta)^3}.
$$
For $c=0$ or $1/2$ pay $\delta^n(H(n,j)+c)$ at the $j$th B, at one-based position $n$. Pay zero on A. Let $V_c(x)$ denote the resulting infinite sum. Moving that B from $n$ to $n+1$ changes the reward by a loss of
$$
                   \delta^n\big[Q(n,j)+(1-\delta)c\big].
$$
On the allowed half-line $n\ge j$ this bracket is negative below $j/\gamma$ and positive above, since the integer $Q$ never vanishes there for $j\ge1$. The unique maximum is at $\lceil j/\gamma\rceil$. These positions are strictly increasing and give precisely $L$. Each best term is positive by strict decrease to zero beyond its maximum. Omitting B's cannot help. Thus $L$ is the unique global maximizer of each score.

At least one peak is transcendental. Their difference at $\delta=1/64$ is half the base-64 expansion of the bits of $L$. As in [26.18](../26/OBSTRUCTIONS.md), periodic approximation of the tail $z$ with period $F_i$ gives agreement through $N_i+N_{i+1}-2$ digits. Denominators are at most $64^{N_i}$ before the fixed initial letter and scale. The exponent tends to $\phi^2>2$ and irrationality follows from aperiodicity. Roth's theorem applies.

This is an existence proof using two explicit controls. It does not identify which individual peak is transcendental. Neither is asserted to equal $m$. In contrast to these controls, all the degree-one programs in 27.12 have rational maxima whenever they maximize at $L$.

<!-- page -->

## 27.15 · Four coordinates suffice

Use the polynomial row $R(n,k)=(1,n,k,Q(n,k))$ and rational matrices
$$
 M_l=\begin{pmatrix}
 1&1&l&1-3l+l^2\\
 0&1&0&2-3l\\
 0&0&1&2l-3\\
 0&0&0&1
 \end{pmatrix},\qquad l=0,1 .
$$
Then $R(n,k)M_l=R(n+1,k+l)$. The two matrices commute by direct multiplication. Let $v_c$ be the coefficient column of $H(n+1,k+1)+c$ in this basis. With $D_l=\delta M_l$, the update
$$
           x\longmapsto D_l x+\delta l v_c
$$
has first-coordinate infinite response $V_c$. The product of $n$ linear parts decays exponentially since its entries are $\delta^n$ times polynomials of degree at most two. These four coordinates have no external clock. Earlier counts appear in the algebra of a product computed by the controller.

**Positive implementations.** For the small-device claim below choose $\delta=1/1024$. The base-64 argument in 27.14 works unchanged in base 1024. On $\mathbb R^4$ use the simplex with vertices $e_1,\ldots,e_4$ and $-\mathbf 1$. For $x$ in it, $|x_i|\le1$, each row sum in absolute values of $M_l$ is at most four, and $|(v_c)_i|<3$ directly. Hence each image has maximum norm at most $7/1024$. The barycentric coordinates are $p_0=(1-\sum x_i)/5$ and $p_i=x_i+p_0$ for $i>0$. They are strictly positive there. Updating vertices therefore gives two rational stochastic matrices on five alternatives. Prepare $x=0$ and read with probability $1/2+x_1/8$.

<!-- page -->

## 27.16 · Three quantum levels and the lower bound

Take four orthogonal traceless Hermitian matrices $E_j$ of squared Hilbert–Schmidt norm two and operator norm one on three levels. Use the symmetric and imaginary skew pairs on levels 1,2 and 1,3. Read coordinates $x_j=\operatorname{tr} E_j\rho$. Choose $j$ uniformly, measure $E_j$, and on eigenvalue $s$ prepare
$$
 \rho'=\tfrac13 I+\tfrac12\sum_i y_i E_i,\qquad
 y=\delta l v_c+4s D_l e_j.
$$
Every $|y_i|\le15/1024$, so the operator norm of the perturbation is at most $30/1024$. Each prepared density is strictly positive. The spectral projectors are rational in their real and imaginary entries since the eigenvalues are $0,\pm1$. This measure-and-prepare channel realizes the affine map in expectation. Initialize at $I/3$ and use effect $I/2+E_1/8$. On traceless space the linear parts act by $D_l$ on these four coordinates and zero on their common complement.

**Sharp scope.** Require stationary rational affine dynamics with exponentially decaying linear products on the normalized difference space, commuting linear parts and rational spectra. In this class a transcendental late maximum at $L$ needs exactly four difference coordinates at minimum, thus at least five classical states or Hilbert dimension three. The constructions show sharpness for this peak property.

For the lower bound split into common generalized eigenspaces over the rationals by decomposing first for A and then for B. The restrictions commute. Any block with a zero eigenvalue on either letter vanishes after a fixed prefix of $L$ and on every continuation sharing that prefix. All other joint eigenvalues are nonzero of magnitude below one. Factor them out. The remaining two commuting unipotents have strictly upper triangular nilpotent parts in a common rational basis, by taking successive common eigenvectors on quotients. In dimension two their products give only affine counts, covered by 27.12. Dimension three requires one additional argument.

<!-- page -->

## 27.17 · Why a single quadratic direction fails

If every pairwise product of the nilpotent parts vanishes, only affine counts remain. Otherwise a rational linear combination $N$ has nonzero square by commutation and polarization. It is one length-three Jordan block. Every commuting nilpotent is $aN+bN^2$ since its action on a cyclic vector determines it. Thus the degree-two term of the normalized product is
$$
         \tfrac12\big(a_A(n-k)+a_B k\big)^2 N^2 .
$$
One three-dimensional block uses the entire available dimension. Its quadratic factor grows like a nonzero constant times $n^2$ along $L$ by irrationality. There is no cancellation between independent quadratic forms.

Track signs as in 27.12. For the continuation from a late prefix, maximize the ordinary discounted coefficient of this square on the finite graph. An off-optimal first edge costs order $n^2$, whereas all other terms including changes in the square along the future cost $O(n+1)$ after summation. Thus the path is eventually tight. Its leading value $W_s$ at each vertex is rational by the discounted equation.

For precision, write the square as $P(n,k)$ and the edge coefficient as $c_e$. On the tight graph $c_e=W_s-d_eW_{s'}$. Subtract the telescoping potential $P(n,k)W_s$ from the future value. The residual reward contribution is
$$
       d_e\,[P(n+1,k+l)-P(n,k)]W_{s'} ,
$$
of degree at most one. Section 27.13 now applies to the remaining maximizing tail. The fixed prefix and the subtracted potential have rational values. This rules out a transcendental peak. If eigenvalues zero were discarded, the argument is on continuations of the fixed prefix where those terms have already disappeared.

The sharp threshold concerns actual affine difference dimensions. It does not follow just from counting monomials. A quadratic square from three coordinates cannot place a switch at the required irrational slope, whereas the four-coordinate form $Q$ can.
