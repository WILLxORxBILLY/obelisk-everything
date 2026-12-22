# What if a station buys three levels?

The optimal widths stay the same when a station can buy **any positive integer number of classical and quantum levels** and pay exactly the logarithm of each dimension. A qutrit, for example, costs $\log_2 3$ qubit units. The reason is a constraint on the spectrum of a source that gives almost perfect answers. When the local dimension fails to divide the input alphabet size, reproducing that spectrum carries an extra entropy cost.

## The Exact Levels Theorem

Keep the [entropy tariff experiment](Entropy.md), including its $95\%$ confidence requirement, independent rows, delayed named masks, fixed encoders and widths, and free shared relabeling at the stations. Let $n=2k\ge2$, $D=2^n$, $N=D-1$. On arm $i$ allow $L_i$ classical values and a quantum register of dimension $Q_i$, both arbitrary positive integers. The local algebra has $L_i$ blocks of size $Q_i$. Write
$$
b_i=\log_2 L_i,\qquad q_i=\log_2 Q_i,\qquad
A_i=L_iQ_i,\qquad a_i=\log_2 A_i.
$$
The per-row charge is $\sum_i(w_C b_i+w_Q q_i)+\delta E$ with $w_C,w_Q>0$, $\delta\ge0$ and $E$ the source entanglement of formation in bits. The exact minimum for the full run is
$$
\boxed{R_0\min_{0\le s\le k,\ s\ \mathrm{integer}}
\left[2np-2zs+\delta G_{2^s}(f_0)\right],\qquad
p=\min(w_C,w_Q),\quad z=2p-w_Q.}
$$
Here $R_0$ is the least clean trial count and $f_0=(1+Nb_0)/D$, where $b_0$ is the least common strength attaining the target at $R_0$. The functions $G_m$ are the entropy curves in [The Entropy–Visibility Theorem](Entropy.md).

**Every minimizer uses $R_0$ rows, and all four level counts $L_A,Q_A,L_B,Q_B$ are powers of two.** Consequently the complete [Single-Pair Theorem](Single.md) applies, including its two price crossings when $z>0$ and $k\ge2$. A winning design needs only the cases $s=0,1,k$. The argument below gives the proof after establishing the extra entropy bound.

## The Fractional Tail Theorem

Consider one arm of total dimension $A\le D$. For a pure source component with Schmidt probabilities $p_j$ let $v_j=\sqrt{p_j}$. The coefficient matrix $T$ of that arm in the [entropy converse](Entropy.md) is symmetric, entrywise nonnegative, with row sums at most one and entries at most $A/D$. Write $u=v^{\mathsf T}Tv$. Then
$$
H_{\rm Sh}(p)\ge\log_2(D/A)-c_D(1-u),\qquad
c_D=\frac{D\log_2(D-1)}{D-2}.
$$
If $A$ does not divide $D$, the right side can be increased by
$$
\max\left\{0,\frac1{2D}-2(1-u)\right\}.
$$

**Proof.** Split each probability $p_j$ into $A$ copies of $p_j/A$ and replace each matrix entry by an $A$ by $A$ block of entries $T_{ij}/A$. The quadratic form stays $u$, the row bound persists and the entries are now at most $1/D$. The split probabilities have entropy $H_{\rm Sh}(p)+\log_2 A$. These are auxiliary vectors in the proof, with no change to the physical source.

Apply the [Schmidt Compression Theorem](Entropy.md) at length $D$ to the split vector. It retains entries above a threshold $\tau$ and replaces all remaining mass by equal entries $\tau$, giving a probability vector $r$ of length $D$ with
$$
\frac{(\sum_j\sqrt{r_j})^2}{D}\ge u,\qquad
H_{\rm Sh}(r)\ge G_D(u)\ge n-c_D(1-u).
$$
The second line of reasoning uses the supporting line at one from the Entropy Curve Theorem. Entropy cannot increase in compression. This proves the first bound.

Suppose $A$ does not divide $D$. If $\tau=0$ then $\min r_j=0$ since positive entries come in full groups of $A$. For $\tau>0$ there are $h$ full groups of size $A$ above the threshold, with $hA<D$. The original probabilities in the tail satisfy $p_j\le A\tau$ and sum to $(D-hA)\tau$. At fixed sum, their smallest entropy contribution is obtained by filling as many groups to $A\tau$ as possible and leaving one residue $\theta A\tau$, with $\theta=D/A-\lfloor D/A\rfloor$. Indeed for two partially filled groups, moving mass from the smaller to the larger until a boundary is reached cannot increase entropy, by concavity. On splitting the minimizing tail, all full groups have entries $\tau$ and the last has $A$ copies of $\theta\tau$. Comparing with the compressed tail gives
$$
H_{\rm Sh}(p)+\log_2 A-H_{\rm Sh}(r)
\ge A\tau\theta\log_2(1/\theta)\ge\tau.
$$
The last step uses concavity of $x\log_2(1/x)$ on $[1/A,1-1/A]$. Its endpoint values are at least $1/A$ since $A\ge2$ and $(1+1/(A-1))^{A-1}\ge2$ by the binomial expansion. At $\tau=0$ the entropy gap is nonnegative already.

In either case $\min r_j=\tau$. The squared distance of $\sqrt r$ from the flat unit vector is at most $2(1-\sqrt u)\le2(1-u)$. Applying $(x+y)^2\le2x^2+2y^2$ to $1/\sqrt D=\sqrt\tau+(1/\sqrt D-\sqrt\tau)$ gives
$$
\tau\ge\frac1{2D}-2(1-u).
$$
Combining the inequalities proves the claim. ∎

### Proof of the Exact Levels Theorem

First take equal holding prices $w_C=w_Q=w$. Any classical block register of total dimension $A_i$ can be embedded in an unrestricted quantum register of dimension $A_i$ at the same price. Upper bounds use the existing whole-register constructions. We need to show that intermediate dimensions cannot match them. We may assume $A_i\ge2$, since an arm with no delayed information gives zero strength. We may also assume odd $R$, since a fair even jury has the reliability of its odd predecessor and storage is positively priced.

Write $H=\sum_{t\ne0}1/\beta_t$ and $f=(1+N^2/H)/D$. For each pure decomposition and independent draw of station coins the preceding local calculation applies. Denote the component averages on the two arms by $f_A,f_B$. The entropy converse gives $f\le(f_A+f_B)/2$. Since $f_i\le1$, for an arm with $A_i>D$ the weaker bound $E_{\rm av}\ge n-a_i-c_D(1-f_i)$ holds trivially, where $E_{\rm av}$ is that decomposition's average entropy.

At the particular source price $\delta=2w$ let $P$ denote the per-row bill. Average the two local entropy bounds and take the infimum over pure decompositions. This gives
$$
P/(2w)\ge n-c_D(1-f).
$$
Whenever at least one $A_i<D$ fails to divide $D$, apply the fractional tail improvement to one such arm. Since $1-f_i\le2(1-f)$, we also have
$$
P/(2w)\ge n+\frac1{4D}-(c_D+2)(1-f).
$$
These inequalities survive infimization because the right sides depend only on the calibrated response. We now show that such a device costs strictly more than $2nwR_0$, the price of storing both inputs. We use the [Angular Majority Theorem](Frontier.md) in the form
$$
R\ge R_0,\qquad f\ge N/H>\sqrt{(R_0-2)/R}.
$$

**At least four generators.** Here $D\ge16$ and $R_0\ge607$ by monotonicity in $N$ and the clean count at $N=15$. If $R\ge nR_0$, storage alone suffices for strict exclusion, since the two local dimensions are at least two and one is strictly larger.

On $R_0+4\le R\le nR_0$ the first bound gives, with $\kappa=D/(D-2)\ge c_D/n$,
$$
RP/(2nw)\ge R-\kappa\left(R-\sqrt{(R_0-2)R}\right).
$$
The expression on the right is concave in $R$. At $R=R_0+4$ the parenthesis is $6/(1+\sqrt{1-6/R})<3.1$, and $\kappa\le8/7$. At $R=nR_0$ the right side divided by $R_0$ is at least $\sqrt{n(1-2/R_0)}-2n/(D-2)>1$, since $2n/(D-2)\le4/7$. Both endpoints strictly exceed the required comparison.

For $R=R_0$ or $R_0+2$ the angular estimate gives
$$
R(1-f)<\frac{R-R_0+2}{1+\sqrt{(R_0-2)/R}}\le0.501(R-R_0+2).
$$
The improved bound therefore suffices as soon as
$$
n(R-R_0)+\frac{R}{4D}>0.501(R-R_0+2)(c_D+2).
$$
For both counts this follows from $c_D+2\le2n$ and $R_0/(4D)>1.01(c_D+2)$. Indeed at $n=4$ use $R_0=607$ and $c_D\le8n/7$. At $n\ge6$ the [Sign Reliability Theorem](Frontier.md) gives $R_0>1.5D(D-2)$, and $3(D-2)/8>2.02n$ at $n=6$ and thereafter by doubling $D$ at each increment of $n$.

**Two generators.** Now $D=4$, $R_0=23$, and the only deficient dimension that fails to divide four is three. In units of $w$ the comparison is $92$. We use $\log_2 3>1.584$ by $3^{125}>2^{198}$, $c_4=2\log_2 3<3.2$ by $3^5<2^8$, and $c_2=2/\ln2<2.886$ by $\ln2>2\sum_{j=0}^3 3^{-2j-1}/(2j+1)=53056/76545$.

If the partner has dimension two, its entropy bound from the [Entropy Curve Theorem](Entropy.md) gives $E\ge1-2c_2(1-f)$ since $1-f_i\le2(1-f)$. Here $f=(1+3N/H)/4$. Hence for $23\le R\le35$,
$$
RP/w\ge4.584R-8.658(R-\sqrt{21R})>92.
$$
Indeed the right side is concave and the endpoint values exceed $96.57$ and $92.12$ respectively, using $\sqrt{483}>21.977$ and $\sqrt{735}>27.110$. At $R\ge37$ storage alone costs at least $2.584R$.

If the partner has dimension at least three then $R\ge31$ is excluded by storage alone. To check the remaining four odd counts, direct integer comparisons give
$$
20\sum_{j=(R+1)/2}^{R}\binom Rj a^j(b-a)^{R-j}<19b^R
\quad\text{for }(R,a,b)=(23,997,1500),(25,59,90).
$$
These are majority failures at individual success $a/b$, forcing $N/H>0.988$ at $23$ and $N/H>14/15$ at $25$. Thus $1-f<0.009$ at $23$. The improved bound gives $RP/w>46(2+1/16-5.2\cdot0.009)>92$. At counts $25,27,29$ we have $1-f<0.05,0.089,0.113$ respectively, using $1-f<\tfrac34(1-\sqrt{21/R})$ for the last two. The ordinary bound gives $RP/w>R[4-6.4u]$ for the corresponding listed upper bound $u$. The three right sides are $92$, $92.6208$ and $95.0272$. The strict inequality matters at $25$.

**All nonnegative source prices.** At zero source price every design pays at least $nwR_0$ since the [Storage–Confidence Theorem](Frontier.md) with unrestricted source rank gives $R\sum_i(b_i+2q_i)\ge2nR_0$ and $b_i+2q_i\le2a_i$. Equality would force $b_i=0$ and $2q_i=n$ on both sides. Thus a nondividing arm below $D$ is strictly excluded at both zero and $2w$. For each fixed design the price is affine in $\delta$. Interpolating between these comparisons excludes it against the perfect Bell endpoint on $[0,2w]$. Monotonicity excludes it against full classical storage above $2w$.

Every remaining arm either has power-of-two dimension or exceeds $D$. Apply the [Entropy Tariff Theorem](Entropy.md) proof with integer savings $s_i=\max(0,n-a_i)$. An arm above $D$ uses $s_i=0$, for which the entropy lower bound is just nonnegativity. All smaller-arm exclusions in that proof use only the smaller dimension and the per-mask contraction on its partner. The storage bound $a_i\ge n-s_i$ is strict on every oversized arm, ruling it out in the final comparison at equal savings. The other exclusions are strict already. Hence the whole-register minimum and its width conclusion hold in the enlarged model. An integer product $L_iQ_i$ that is a power of two forces both factors to be powers of two.

**Unequal prices.** If $z\le0$, storage costs at least $p\sum_i(b_i+2q_i)$ per row. Storage–Confidence gives the full-input bill as a lower bound and forces $R=R_0$, $b_i+2q_i=n$ at equality. Thus $L_iQ_i^2=D$, so both factors are powers of two.

For $z>0$ use the inequality
$$
w_C b_i+w_Q q_i\ge(p-z)(b_i+2q_i)+z(b_i+q_i).
$$
The right side is $p b_i+w_Q q_i$ and $p-z\ge0$. The first term summed across the run contributes at least $2n(p-z)R_0$ by Storage–Confidence. The remaining storage and the entire entropy charge obey the equal-price theorem just proved with $w=z$. Adding gives the claimed minimum as a lower bound. Equality requires equality in the positive equal-price comparison, including its width and row restrictions. All candidate upper bounds follow by using the cheaper medium for the ordinary bits and reserving the $s$ quantum units for the Pauli part, exactly as in the whole-register construction. This proves the Exact Levels Theorem. ∎

The proof so far assumes a fixed number of classical levels and the same quantum dimension in every classical block. The next result allows variable block sizes at a reserved peak price.

## The Peak Block Theorem

Suppose the quantum dimension may vary across the $L$ classical values of an arm, with dimensions $Q_1,\ldots,Q_L\ge1$. Charge for $L$ values and the **largest** quantum dimension $Q=\max_j Q_j$. The Exact Levels Theorem is unchanged. In every optimum all the block dimensions on each arm equal its peak.

**Proof.** Let $A=\sum_j Q_j$ be the total Hilbert dimension and $M=\sum_j Q_j^2$ the dimension of the observable algebra. Padding the blocks to $Q$ gives the same price and can simulate every such experiment. The minimum therefore cannot decrease, and the uniform designs remain available. To exclude a tie with smaller blocks we need the sharper local coefficient bound $M-1$.

Use the trace state $\tau(X)=\sum_j Q_j\operatorname{Tr}(X_j)/M$ and its inner product $\tau(U^\dagger V)$. Take clock and shift products on each block separately, zero elsewhere, scaled by $\sqrt M/Q_j$. They form an orthonormal basis with $\sum_\ell V_\ell^\dagger V_\ell=M I$. A unitary change of basis in this operator space preserves the sum and allows $V_0=I$. The coefficients of every readout contraction have squared sum at most one. For a channel adjoint $\Phi_x^*$ the isometric compression formula gives
$$
\sum_{\ell\ne0}\Phi_x^*(V_\ell)^\dagger\Phi_x^*(V_\ell)
\le \Phi_x^*\left(\sum_{\ell\ne0} V_\ell^\dagger V_\ell\right)=(M-1)I .
$$
Indeed the projection onto the isometry's range is bounded above by identity. Take expectation in the input state, apply Parseval in $x$ and use Cauchy–Schwarz on the observable coefficients as in the Schmidt Capacity Theorem. The identity Fourier coefficient drops out for every nonzero question, yielding the asserted local bound. Thus Storage–Confidence applies to $g_i=\log_2 M_i$ here, with $M_i$ the algebra dimension on arm $i$. The integrality step still holds because $M_i$ is an integer.

For $z\le0$ the arm price is at least $p\log_2(LQ^2)\ge p\log_2 M$. Any undersized block makes the latter comparison strict. For $z>0$ the price is at least
$$
(p-z)\log_2(LQ^2)+z\log_2(LQ)
\ \ge\ (p-z)\log_2 M+z\log_2 A.
$$
The last comparison is strict for an undersized block. The first term on the right sums across the run to at least $2n(p-z)R_0$ by Storage–Confidence. For the second term, embed each direct sum in a full quantum register of dimension $A$ and use the equal-price bound at price $z$, including the source charge. Together these give the same minimum as before. Hence no strict slack is possible in an optimum. ∎

These results price reserved capacity. A usage-dependent bill for the realized block on each trial, a variable choice of encoder across rows, or a charge for retaining the shared relabeling would change the optimization problem.

