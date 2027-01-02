# 31.2 · A spectral law for reversible histories

## What is forced

**Theorem 2.** Suppose $N$ diagnostic letters are legal after every diagnostic prefix. The same physical unitary $U_x$ for a given letter acts on **all** admissible predecessors, with no release. At every nonempty prefix there are effects $F_x$ of a terminal test, certain after $x$. On the mean $\rho_t$ of the length-$t$ histories with independent uniform letters suppose
$$
 \frac1N\sum_x \operatorname{Tr}\,\rho_t F_x \le \beta_t.
$$
Effects may refer to different late questions. The uniform distribution is only a converse strategy. For a pure start, at each $t$,
$$
 \boxed{\displaystyle \operatorname{Tr}\,\rho_t^{1+1/t}
 \ \le\ \left(\prod_{j=1}^t\beta_j\right)^{1/t}.}
$$
More precisely for **any** pure decomposition of a mixed start the same inequality holds on averaging the left side over the component means $\rho_t^l$. This statement does not grant a readable component. No dimension cutoff, covariance, sharpness off the diagonal or commutation is needed. Even a different unitary menu at each fixed depth obeys the bound.

**Proof.** First select a pure component $l$ privately in the proof. In eigenbases at consecutive times follow a random index path, starting at the occupied eigenvector. Its stochastic transition from $i$ to $k$ is
$$
 A_{ik}=N^{-1}\sum_x|\langle k,t|U_x|i,t-1\rangle|^2 .
$$
The marginals are the eigenvalues $\lambda_{t,k}$ by linearity. These bases, eigenvalues and matrices may all depend on $l$. On paths of positive mass form $Z_t=\lambda_{t,k}/\lambda_{t-1,i}$. Writing $P$ for the preceding component support, cancellation gives
$$
 E[Z_t\mid l]=N^{-1}\sum_x \operatorname{Tr}\,\rho_t^l U_x P U_x^*
 \le N^{-1}\sum_x\operatorname{Tr}\,\rho_t^l F_x.
$$
Indeed certainty on the mixture forces certainty on each support since $I-F_x$ is positive. Average over $l$ **before** taking the nonlinear bound. The product of the ratios is the final occupied eigenvalue. Hölder gives $E[(\prod_{j\le t}Z_j)^{1/t}]\le\prod_{j\le t}(E Z_j)^{1/t}$, with the exponent inside the expectation on the left. This proves the claim. The corresponding moment for the unsplit mean follows by convexity of the Schatten power. This is a written proof.

For constant $\beta=1/b$, dimension $D\ge b^T$ follows from the power mean. At equality every component mean at $T$ is $I/D$. In fact for the full mean at **every** prefix the nonzero spectrum is flat of rank $b^t$. The start must be pure, because the initial density has entropy zero by the telescoping relative entropy bound of [Report 29](../report-29/02-prices.md). Alternatively, two orthogonal starting components with a flat final mean would each exhaust the bound, and the entropy proof excludes their mixture. For the pure seed, equality of the geometric and arithmetic means forces $Z_1=\cdots=Z_T$ almost surely. The product is $b^{-T}$, so each ratio is $1/b$. Moreover $F_x$ agrees with the transported support projection on the current span by positivity and saturation. In particular these projections sum to $(N/b)I$ there. Equality imposes a tight family at **each** write, without an ansatz on the encoder.

## What is supplied

Use the generated actors $A=q^{-1}(1)$ of §31.1. [Native generation](native.py) reads the matrix derived from the ten cases, checks it against the historical chart and admits only actual returned productions. A write presents an ordered pair $u,v$ of actors, possibly equal. Its grade is $x=u+v$. An optional guard uses $L=2$ vertices with known initial 0. The full command then also supplies $j\in\{0,1\}$ and $a\in\{1,2,3\}$ and loads $T_a^i x$ for old vertex $i$, setting destination $j$. With no guard $L=1$ and the grade is $x$. At any time after the first write common F18 turns from the eight are allowed on the latest pair. At the one stop, a late pair supplies $z$. Return the current vertex and one of three exclusive outcomes with probabilities
$$
 K(d)^2,\quad (1+K(d))/2-K(d)^2,\quad (1-K(d))/2,
 \qquad K(d)=\frac1{120}\sum_{a\in A}(-1)^{B(a,d)}
$$
where $d$ is the current grade plus $z$. There is no earlier output, terminal history access, readable old vertex, independent resampling of endpoints or free clock. These probabilities and the complex unitary model are supplied. This normalized **actor** average differs from the counted **case** average in §31.1.

The nonzero Fourier sum of the charged indicator equals $-8(-1)^{q(d)}$ by completing the square. Hence $K(0)=1$ and $|K(d)|=1/15$ otherwise. Its autocorrelation gives 56 ordered producers of each nonzero difference. Choose one fixed pair per grade. At least one of the three guard actors is silent for that grade, since their sum is zero. Pick it without seeing $i$. The $N=256L$ letters $(x,j)$ coalesce at the level of **answers** from either predecessor, and the same full command acts on their combined physical support. $F_{x,j}$ asks for destination $j$ and return at $z=x$. Therefore
$$
 \beta=\frac{1+255/225}{256L}=\frac1{120L},\qquad b=120L .
$$
None of the written causal lower bounds would follow from identifying the independently optimized per-edge experiments. There is no proof here for the different noncommuting Bloch decoder lacking certain self-tests.

## Minimum repair and price

The sharp service dimension is $b^T$. For completeness, allocate a cyclic tape of $T$ slots with grade vector $u_x(a)=(-1)^{B(a,x)}/\sqrt{120}$ and destination basis state. Write the character signs onto the uniform blank at the back, controlled by the old front vertex if necessary. XOR in the destination, rotate back to front. For a single slot the old vertex is initially known. Permute the front coordinates on common turns. These are fixed unitaries per command. The late decoder reads the destination. Put $Z_z$ equal to the sign diagonal and $C_{ac}=B(a,c)$ on actors. Then
$$
 P_z=u_z u_z^*,\quad M_z=(I+Z_z C Z_z/56)/2
$$
give the POVM $P_z,M_z-P_z,I-M_z$. The adjacency has row sum 56 and each charged difference occurs on 56 directed edges, so the norm bound and the eigenvector $u_z$ prove positivity and the edge sum gives the required mean. This recovers the [earlier writer](../report-29/02-prices.md). Its rational matrices do not require a rational state vector.

**Joint consequence for the counted source.** Suppose the initial chart may be any of the 483,840 oriented weighted measures in Theorem 1, all legal with every word. The optional turns permute it, writes leave it unchanged. The receiver may instead ask for any exact current weight. Grade labels and service law remain in fixed external coordinates. Then the **same service** needs exactly
$$
                       483840\,(120L)^T
$$
dimensions. Fix one initial chart and the diagnostic histories without optional turns. The component support has rank at least $b^T$. For two charts there is a single exact weight question with distinct answers, hence their diagnostic spans are orthogonal. The product tape realizes all continuations. This argument needs that independent initial variation or an equivalent reachable alphabet before writes. With one fixed chart and no pre-write chart motion the multiplication is unjustified. Asking only for the invariant crossing coordinates also removes the argument. A record of the three probes as separately movable names would be another demand.

## Next irreducible reduction

If the physical writer is coherently controlled, how large a message from it is needed to restore the controls at the final boundary? The spectrum just proved answers this even when the writer uses a larger dimension to change the shape of its optimal record. A spectral inequality on its own supplies neither the coherent input nor an honest implementation of a classical control as a coherent one.
