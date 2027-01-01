# 28.3 · The qubit boundary and an exact sequential price

Keep the same service. Supply two choices with origin-conditioned Bloch vectors
$$
 (s t,0,b),\qquad(0,s t,b),\qquad 0<b<1,\qquad 0\le t\le\sqrt{1-b^2}.
$$
Here $b$ is the common axial bias. The output is one qubit. A rotation and possibly a sign relabeling put the [order-of-limits example](../capacity/Order.md) at $b=3/5,t=4/5$. This differs from the two-qubit, four-choice Bloch row of [Report 27](../report-27/01-limits.md).

## Theorem 5 · The exact transition

The price is one if and only if $t\le\sqrt{1-b}$. The exact finite cost in this region depends on the first read. Above it
$$
 R\ \ge\ 1+\frac{(t-\sqrt{1-b})^2}{8\ln2}.
$$
In particular $b=3/5,t=7/10$ gives faithful common-mean signals with $R>1.00082$. At all these parameters the width-first parallel price is one by §28.2.

**Construction.** Keep the qubit eigenstates of $X$ or $Y$ with sign $s$ for the two choices. Apply the amplitude damping channel of decay probability $b$ at the stop. Its Kraus matrices are $\operatorname{diag}(1,\sqrt{1-b})$ and $\sqrt b |0\rangle\langle1|$. Contract transverse components further by dephasing to reach any smaller $t$. This gives the one-bit rate by Theorem 2.

**Finite dimension.** In the closed device the current vertex is itself one sharp bit. At the first step the predecessor is known, yet the requested state can depend on the letter. A blank for the very first archived bit is not automatic. In fact the preceding construction uses $2^{T+1}$, and $2^T$ cannot hold when $t>0$. The sharp finite statement for this theorem is
$$
 D_T=2^{T+1}\ (t>0,\ t\le\sqrt{1-b}),\qquad D_T=2^T\ (t=0).
$$
For each vertex at depth one two distinct conditional answers force the span of reached supports to have dimension at least two. The two vertex spans are orthogonal. Each later depth has two orthogonal destination spans, each containing a unitary image of the entire preceding span by one fixed letter to that destination. This proves the lower bound and Theorem 2 matches it. When $t=0$ store the ordered vertices on a rotating $T$-bit tape with one newly written vertex at a fixed position, and issue the constant state. The same first-step distinction and proof apply to any other nonzero $t$ as a lower bound.

**Converse.** Use any local family with exact outputs and the notation of Theorem 1. Pull back $|0\rangle\langle1|$ through its channel to $C$. By the Schwarz inequality $C^*C\le\Phi^*(|1\rangle\langle1|)$ and $\|C\|\le1$. Hence
$$
 t=\operatorname{Tr} M_0 S_0 C-\mathrm i\operatorname{Tr} M_1 S_1 C
 \le |\operatorname{Tr} K(S_0-\mathrm i S_1) C|+\|M_0-M_1\|_1.
$$
Here $K=(M_0+M_1)/2$. Although the symmetries need not commute, $\operatorname{Tr} K[S_0,S_1]=0$ since each $M_a$ commutes with its own sign. Weighted Cauchy therefore bounds the modulus by $\sqrt{2\operatorname{Tr}K C^*C}\le\sqrt{1-b}$. Pinsker on each relative entropy to $K$ proves the estimate. With output errors all measured scalars change by $o(1)$, so this argument applies also to the limiting optimization. The same bound uses just this pair if more axes are allowed. Every transverse axis at the same radius can be implemented at rate one in the stated low region by the same damping decoder, using equatorial inputs for the common radius.

## Theorem 6 · Pure pairs at any relative azimuth

For the pure boundary put $p=(1+b)/2$, $q=1-p$. More generally let the two azimuths be $0,\theta$. Define
$$
 f(u)=h_2\left(\frac{1-|p+q e^{\mathrm i u}|}{2}\right).
$$
Then the single sequential vanishing-error rate is
$$
 \boxed{R=1+\min_{0\le\alpha\le\pi}
 \frac{f(\theta+\alpha)+f(\theta-\alpha)}2.}
$$
A qubit environment for a local witness suffices, with total local dimension four. In particular for perpendicular axes
$$
 R=1+\tfrac12 h_2((1-b)/2).
$$
The original pure $3/5$ case therefore costs **1.36096404744368… bits/update**. The width-first parallel limit is one. This does not evaluate the fixed-width-first regularization or zero-error closed execution of singular states.

### Proof without an auxiliary cutoff

Dilate the common channel. Exact signals have the form $\psi_{sa}\otimes\eta_{sa}$ where $\psi_{sa}$ projects onto $\sqrt p|0\rangle+s e^{\mathrm i\theta_a}\sqrt q|1\rangle$. The two tags at each letter have orthogonal supports since $b>0$ is the nonzero pure overlap. This argument is stable at fixed positive $b$. Project the dilated approximate signals onto the pure factors and normalize. The products are uniformly $o(1)$ away in trace norm by gentle projection. Their pair root fidelities tend to zero by the original orthogonal distinguishing test. Dividing by $b$ gives vanishing tag fidelities. A Helstrom test then has vanishing error for both tags. Project the tags onto the corresponding complementary subspaces separately at each letter, normalize and leave the pure outputs intact. The Holevo change is $o(1)$ uniformly in dimension by finite-label continuity. Thus it suffices to lower bound exact products.

On the tag space choose symmetries $S_a$ separating the two signs, extending arbitrarily on unused space. For the fair sign mixture $M_a$ put $L_a=(\eta_{+,a}+\eta_{-,a})/2$, so $[L_a,S_a]=0$ and
$$
 M_a=V_a L_a V_a^*,\qquad
 V_a v=\sqrt p |0\rangle v+e^{\mathrm i\theta_a}\sqrt q |1\rangle S_a v .
$$
These are isometries and $V_0^*V_1=pI+q e^{\mathrm i\theta} W$ where $W=S_0 S_1$. In an eigenbasis $w_j$ of $W$ with eigenvalues $e^{\mathrm i\alpha_j}$, the spaces spanned by $V_0 w_j,V_1 w_j$ are orthogonal for distinct $j$. Pinch to these spaces. This can only reduce the binary letter information. Each occupied space now presents two pure alternatives of overlap $|p+q e^{\mathrm i(\theta+\alpha_j)}|$, with possibly unequal conditional priors.

For fixed overlap the conditional entropy of the binary label given the quantum state is concave in the prior and symmetric under exchange, hence maximal at the fair prior. The local conditional entropy is at most $1-f(\theta+\alpha_j)$. The global prior was fair, so the original binary information is at least the weighted mean of $f(\theta+\alpha_j)$ with weights $\langle w_j|(L_0+L_1)/2|w_j\rangle$. Each $S_a$ maps the eigenspace at $\alpha$ unitarily to the one at $-\alpha$. Its own $L_a$ commutes with it. The total weights of the conjugate eigenspaces are consequently equal **even when the two tag spectra differ**. Pair the contributions to prove the lower formula, adding the one bit conditional on the letter.

For any $\alpha$ take the tag signs along $X$ and $\cos\alpha X+\sin\alpha Y$, using the pure eigenstates as tags. The two $L_a$ equal $I/2$. Pinching changes nothing and each space has fair priors. This attains the formula on the uniform prior. The four pure product signals are transitive under simultaneous sign flip and exchange. Exchange is implemented on the list by conjugating in the computational basis and rotating the two azimuths by $\theta$ and $\alpha$, respectively. Complex conjugation here proves spectral equality of mixtures, not an installed quantum operation. Concavity makes the uniform prior maximizing.

For $\theta=\pi/2$, the two squared overlaps sum to $2(p^2+q^2)$ and range between $b^2$ and one. The function $x\mapsto h_2((1-\sqrt x)/2)$ is concave, as seen by the series $1-\sum_{j\ge1}x^j/((2j)(2j-1)\ln2)$. The minimum at fixed sum occurs at the endpoints, realized by $\alpha=\pi/2$. The same construction works for any extra azimuths with one qubit of tags. After averaging over letters with uniform signs per letter the mixture is block diagonal. Before the letter average each conditional mixture splits into two equal pure blocks, one fixed and the other with amplitudes $\sqrt p,e^{2\mathrm i\theta_a}\sqrt q$. Its entropy is at most $1+h_2(q)/2$ by deleting off-diagonal terms in the second block. Simultaneously flipping all signs preserves each letter and makes the signs conditionally fair without decreasing information. Thus any enlarged equatorial menu containing the perpendicular pair has the same pure price. At $b=0$ the division by overlap fails and the original output itself has orthogonal signs with common mean, giving rate one.
