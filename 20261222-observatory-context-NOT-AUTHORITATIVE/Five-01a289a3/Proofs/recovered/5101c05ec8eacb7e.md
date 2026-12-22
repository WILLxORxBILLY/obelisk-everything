# Seven perfect answers can force sixteen dimensions of entanglement

## The Perfect Span Theorem

Let $w\le j\le n\le2w$. Require perfect parity answers on **any** set of masks of binary rank $j$ and strength at least $b$ on all other nonzero masks. The minimum Schmidt number and the minimum entanglement of formation are exactly the two prices in the [Perfect Subspace Theorem](Block.md) for the entire span.
$$
\boxed{\begin{aligned}
a&=2^{j-w},\qquad m=2^{n-j},\\
K_{\min}&=a\big(1+\lceil(m-1)b\rceil\big),\\
E_{\min}&=\log_2 a+G_m\left(\frac{1+(m-1)b}{m}\right).
\end{aligned}}
$$

**Why a span appears.** Fix the read coins for all masks in a single table. For each input pair the joint state is supported on the sign eigenspace of every selected perfect product contraction. Indeed the positive difference between the identity and the signed contraction has zero expectation. For any subset of a perfect basis the ordered product therefore acts by the product of the signs on this support. The resulting sign is precisely the character of the sum. The ordered product factors into one local product on each side. There is no requirement that operators at one station commute.

Use these products **only as tests inside the lower bound** on the span. A local product may fail to be Hermitian. This reasoning does not assert the original device measures that product as a binary observable. Keep the calibrated readouts on the complement. Every Fourier pullback is still a contraction and each entry bound in [Block](Block.md) holds by the same Hilbert–Schmidt estimate. Before using the matrix $T$ there, replace it by $(T+T^{\mathsf T})/2$. Its quadratic form is unchanged, both row and column sums were at most one by contraction, and the entry bound is preserved. The weighted Cauchy–Schwarz estimate uses absolute squares and holds for complex entries. The Schmidt Multiplicity Theorem already applies to the chosen basis. Hence the entire converse survives. The construction in that chapter answers the full span perfectly and gives the matching upper bound. ∎

### What happens at eight generators?

Each station holds four qubits. The first column counts independent perfect demands. The second counts all the nonzero masks in their span. Each row is a sharp statement about a **single** write and an arbitrary subsequent question. A zero floor in the table allows complete disappearance of outside signals.

| Independent demands | Span size excluding zero | Exact Schmidt number | At zero | At $b=1/3$ | At $b=1/2$ |
|---:|---:|---|---:|---:|---:|
| 4 | 15 | $1+\lceil15b\rceil$ | 1 | 6 | 9 |
| 5 | 31 | $2(1+\lceil7b\rceil)$ | 2 | 8 | 10 |
| 6 | 63 | $4(1+\lceil3b\rceil)$ | 4 | 8 | 12 |
| 7 | 127 | $8(1+\lceil b\rceil)$ | 8 | 16 | 16 |
| 8 | 255 | $16$ | 16 | 16 | 16 |

The multipliers $1,2,4,8$ are enforced by a symmetry of the memory algebra. The factors $15,7,3,1$ count the remaining nonzero cosets. In particular, seven independent perfect demands and **any** positive floor force Schmidt number at least 16. The same number of questions arranged as seven nonzero members of a three-dimensional space does not meet this rank-seven hypothesis.

For seven independent demands the minimum entropy is
$$
3+h_2\left(\frac{1+\sqrt{1-b^2}}2\right),
$$
where $h_2$ is binary entropy. It tends to three bits as $b$ tends to zero, although the minimum Schmidt number on the positive side stays at 16. The source need not supply four fully entangled Bell pairs. For example at $b=1/3$ the optimal pure source has two groups of eight equal probabilities, with total weights $(1\pm\sqrt{8/9})/2$ respectively.

## The Imperfect Basis Theorem

For the same eight-generator setup, keep the Schmidt number at most eight. Require $0<b\le1/3$ for all 255 masks. For seven designated independent masks let $\epsilon$ be the largest deficit $1-\beta_t$ among them. Then the best possible deficit obeys
$$
\boxed{\frac b7\ \le\ \epsilon_{\min}\ \le\ \frac{2b}7.}
$$
The upper bound is exact for the subclass with commuting joint product observables for those seven questions, even if the two individual stations use noncommuting operators.

**Lower bound.** Fix an input pair, purify its stored state to a unit vector $v$ and condition on a table of read coins. For the seven designated questions let $U_i$ be the sign-corrected Hermitian product contraction and $T_i=(I+U_i)/2$. Write $y_0=v$, $y_i=T_i y_{i-1}$, $D_0=1-\operatorname{Re}\langle v,y_7\rangle$. Telescoping, Cauchy–Schwarz and $0\le T_i\le I$ give
$$
D_0^2\le
\left(\sum_i\langle v,(I-T_i)v\rangle\right)
\left(\sum_i\langle y_{i-1},(I-T_i)y_{i-1}\rangle\right)
\le \left(\sum_i\langle v,(I-T_i)v\rangle\right)2D_0.
$$
Here $I-T_i\le I-T_i^2$ and $1-\|y_7\|^2\le 2D_0$. Including the case $D_0=0$ and averaging over coins gives $\mathbb E D_0\le7\epsilon$. Expand $T_7\cdots T_1$. Its 128 terms are exactly the signed products over the span including the identity. Average uniformly over the input pair. As in the Perfect Span Theorem these terms yield real parts of Fourier test coefficients. Add the other 128 original coefficients, each at least $b$. The source cap bounds the total including the constant by $16\cdot8=128$, hence
$$
128(1-7\epsilon)+128b\le128 .
$$
If all the joint products commute for a fixed read table almost surely, the scalar inequality $1-\prod_i t_i\le\sum_i(1-t_i)$ on $[0,1]$ applies in a common eigenbasis. This improves the deficit bound to $7\epsilon/2$.

**Construction.** Complete the seven masks to coordinates $t=(v,c)$ with $v\in\mathbf F_2^7$, $c\in\mathbf F_2$. For each nonzero binary functional $\ell$ on the mask space there is a Pauli $P$ with commutation functional $\ell$. Use a rank-eight maximally entangled vector between the $+1$ eigenspace of $P$ and its conjugate. The Pauli displacement readers of [Block](Block.md) give strength one if $\ell(t)=0$ and zero otherwise, since a commuting Pauli preserves that eigenspace while an anticommuting one takes it to the opposite eigenspace. These joint Pauli products commute since both local commutation signs cancel.

Mix those sources, discarding the choice. With probability $1-2b$ take $\ell(v,c)=c$. With probability $2b$ choose $i$ uniformly in $\{1,\ldots,7\}$ and a fair bit $z$, and take $\ell(v,c)=v_i+zc$. For $c=1$ the strength is exactly $b$. For $c=0$ it is $1-2b\,\mathrm{wt}(v)/7\ge 1-2b\ge b$. All seven designated masks attain $1-2b/7$. ∎

At $b=1/3$ the best worst parity success on the seven at cap eight is between $20/21$ and $41/42$. The commuting construction attains the first number. The interval left by general measurements is explicit.

## The Fixed Floor Gap Theorem

For any fixed positive $b$ and a Schmidt cap below the exact Perfect Span price, one cannot approach perfection arbitrarily closely at the designated masks while preserving the floor. This is qualitative for caps 9 through 15 in the seven-question example.

**Proof.** Fix finite register widths and a cap $K$. For a pure source one can compress its local support to dimension $K$ and absorb the two isometries into the writing channels. The set of all resulting joint stored-state tables on the finite input set is compact. It is the continuous image of a unit sphere and finitely many compact sets of channel matrices, since positivity and fixed partial trace bound the Choi matrices. Mixed sources of Schmidt number at most $K$ give precisely the convex hull of these tables. Conversely a finite convex combination can be implemented using correlated classical flags erased at writing, with each flagged component still of rank at most $K$. This convex hull is compact by the finite-dimensional convex hull theorem, or by eliminating affine dependencies until a mixture has at most one more term than the ambient dimension. The same argument applies to the independently randomized product readouts. Calibration and the floor are closed constraints on their continuous pairings. A sequence with vanishing deficits would converge along a subsequence to an admissible exact device, contrary to the Perfect Span Theorem. ∎

The perfect demands are additional design constraints. A high probability of asking a question does not force it to have strength one. The [public schedule](Schedule.md) allows imperfect answers even on the most likely masks.
