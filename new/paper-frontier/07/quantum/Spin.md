# Q1 · The entropy price for physical preparations

Use bits throughout. This extends [06/Z2](../../06/Area.md) from a sign to anticommuting comparisons. **The price is conditional Holevo information.** Every individual measurement can deliver less. The equality and implementation questions have different answers even for the same optimal ensemble.

## Which state the Lean construction builds

Fix finite dimension $D$ and $k\ge2$ pairwise anticommuting Hermitian involutions $Q_i$ on one space. Set $Q(a)=\sum_i a_i Q_i$. The [actual table assumptions](https://github.com/WILLxORxBILLY/obelisk-everything/blob/531d20f7fb660a8cfdeba99df274367bb9621eba/obl-20261223/checks/ManyQuestions.lean#L174-L185) are symmetry, squaring to identity and the negative interchange law. Testing on coordinate vectors gives real symmetric matrices on a duplicate-free finite case list. A mix has Gram operator $G=\sum_s f_s f_s^T$, whole $\operatorname{tr}G$ and leans $\operatorname{tr}(GQ_i)$. The theorem below allows complex density matrices.

Indeed $Q(a)^2=\|a\|^2 I$. Conjugating one axis by another changes its sign, so all axes are traceless. Trace orthogonality follows by cyclicity. For $t>0$, $t^2-\|l\|^2=\sum_j\gamma_j^2$, the [density calculation and ball_full](https://github.com/WILLxORxBILLY/obelisk-everything/blob/531d20f7fb660a8cfdeba99df274367bb9621eba/obl-20261223/checks/ManyQuestions.lean#L461-L538) give
$$G=(tI+Q(l))^2+\sum_j\gamma_j^2 I=2t(tI+Q(l)),\qquad G/\operatorname{tr}G=\tau(l/t),\quad \tau(a)=(I+Q(a))/D.$$
Positive scale requires $t>0$ and a nonempty case space. At $t=0$ there is no normalized state. Over the reals one square supplies the gap. The [five-axis fixture](https://github.com/WILLxORxBILLY/obelisk-everything/blob/531d20f7fb660a8cfdeba99df274367bb9621eba/obl-20261223/checks/ManyQuestions.lean#L306-L345) has $D=8$.

For a density $R$ put $a_i=\operatorname{tr}(RQ_i)$. Testing against $Q(a)$ gives $\|a\|^2\le\|a\|$, so the complex-linear projection
$$E(X)=\big(\operatorname{tr}(X)I+\sum_i\operatorname{tr}(XQ_i)Q_i\big)/D$$
is positive, trace-preserving, unital and idempotent. It replaces a state by $\tau(a)$. With $g(r)=h_2((1-r)/2)$, the two eigenvalues $(1\pm\|a\|)/D$ each count $D/2$ times, coalescing at zero. Hence
$$S(\tau(a))=\log_2(D/2)+g(\|a\|),\qquad S(\tau(a))-S(R)=D_2(R\Vert\tau(a))\ge0.$$
For the second identity use $\log\tau(a)\in\operatorname{span}(I,Q(a))$ in the interior. At $\|a\|=1$, expectation one forces support on the positive eigenspace. The canonical state uniquely maximizes entropy given these leans. A five-axis state with radius one can have any entropy from zero to two bits by varying its spectrum within that four-dimensional eigenspace. The [v6 spectral calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/FormEntropy.lean#L46-L128) uses natural logs. Its [directional theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v6/ObeliskV6/Analysis/Information/BlochBall.lean#L130-L174) compares a binary basis reading with the qubit spectrum. The multiplicity term matters in larger dimension.

## Conditional theorem and sharp profile

Let $X$ be an available classical record, $Y$ its classical refinement, on one finite law. Discard zero-weight events. Write $R=R_{xy}$, $T_x=\mathbb E[R\mid X=x]$, $b=\mathbb E[a\mid X]$, $A=\|a\|^2$, $B=\|b\|^2$, $w=\mathbb E[A\mid X]-B$, $v=\mathbb Ew=\mathbb E\|a-b\|^2$. Axes are common within a record. The states must mix as specified. Neither quantum conditioning nor an intervening disturbance is assumed.
$$
\begin{aligned}
\chi&=\mathbb E[S(T_X)-S(R)]=\mathbb E D_2(R\Vert T_X)\\
&\ge C:=\mathbb E[g(\|b\|)-g(\|a\|)]\\
&\ge \mathbb E[f(B+w)-f(B)]\ge f(v),\\
 f(u)&=1-g(\sqrt u)=\frac1{\ln 2}\sum_{n\ge1}\frac{u^n}{2n(2n-1)} .
\end{aligned}
$$
Apply [Müller-Hermes and Reeb, Theorem 1, (3)](https://arxiv.org/pdf/1512.06117v3#page=2) on each pair $R,T_X$, then average. The barycenter dominates each weighted member, so the relative entropies are finite. Subtracting two unrelated maximum-entropy bounds would not prove this step. Use conditional Jensen, $f(B+w)-f(B)\ge f(w)$ coefficientwise and Jensen again. Integrating the power series of $\operatorname{atanh}$ gives the displayed series, including the endpoint by monotone convergence.

**Rigidity.** The quadratic term of $f$ gives
$$C-f(v)\ge\frac{\mathbb E\operatorname{Var}(A\mid X)+2\mathbb E[Bw]+\operatorname{Var}(w)}{12\ln2}.$$
For $v>0$ equality $C=f(v)$ requires and suffices that $b=0$ and $A=v$ almost surely. At $v=0$, $a=b$ almost surely. In either case physical equality also requires [Q2](Equality.md).

For fixed $\|b\|=b_0$ almost surely, $0\le v\le1-b_0^2$, the sharp answer is
$$\chi\ge g(b_0)-g(\sqrt{b_0^2+v}).$$
More generally prescribe the whole profile $b_x$ and only the global $v\in[0,1-\mathbb EB]$. Choose $\lambda\in[0,1]$ with $\mathbb E(M-B)=v$, $M=\max(B,\lambda)$. Continuity guarantees existence and $M$ is unique almost surely. Then
$$C\ge \mathbb E[f(M)-f(B)]+\frac{\mathbb E(A-M)^2}{12\ln2}.$$
Indeed $f(u)-u^2/(12\ln2)$ is convex. Apply the tangent bound at $M$ and average. The slope term $\mathbb E f'(M)(A-M)$ is nonnegative after subtracting $f'(\lambda)$ from each slope, since where $M>\lambda$ the conditional mean of $A-M$ is $w\ge0$. On $B=1$ one has $A=1$ almost surely, so omit these cells. At $\lambda=1$ all cells have $A=1$. Consequently optimality requires $A=M$ almost surely. It is attainable with at most two canonical states per record, using $a=b\pm\sqrt{M-B}\,u$ equally likely for unit $u\perp b$. Alternatively choose the points $\pm\sqrt M$ along an axis through $b$ with biased weights giving the required mean. The latter construction is commuting and its information accessible. This optimization allows refinement and probabilities to be chosen freely. A prescribed deterministic refinement may forbid them.

## The two area readings

The [original fold](https://github.com/WILLxORxBILLY/obelisk-everything/blob/48594c0e59ddc2ef58cfeb11aa48286d24ec9c2e/new/entropy-geometric-frontier-20261228/Geometry.md#L7-L28) fixes $d=1-h$, $P_h=(d,h)$, $P_v=(r,1-r)$, $s^2=r^2-d^2$. Choose per record $d=\|b\|$, $r=\sqrt{\mathbb E[A\mid X]}$. These satisfy $d\le r\le1$, $d=0$ in the closure only. Then $\pi w=\pi s^2$ is the area of the annulus, and $g(d)-g(r)$ the record's lower bound. For the perpendicular construction these are literal state sections. In general $r$ is an RMS length. Individual refinements can shrink a radius or move axially. Neither a preferred meridian nor a unique higher-dimensional embedding follows. This area **gained** is also the loss of residual area $\pi(1-B)-\pi\mathbb E[1-A\mid X]$.

For the [December 21 compression defect](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L245-L313), signed multiplication $T$ and conditional projection $P$ give $D_{21}=PT(I-P)TP$ with cell scalar $1-m^2$. The [area calibration](https://github.com/WILLxORxBILLY/obelisk-everything/blob/48594c0e59ddc2ef58cfeb11aa48286d24ec9c2e/new/entropy-geometric-frontier-20261228/glue/Gauge.md#L5-L12) weights these by cell probabilities. For commuting axial preparations this gives exactly the same residual law.

For general axes take left multiplication on Hilbert–Schmidt space and project onto the unit vector $\sqrt R$. The escaped vectors $(Q_i-a_i I)\sqrt R$ have Gram matrix $K_{ij}=\operatorname{tr}(RQ_iQ_j)-a_i a_j$. Each unit real direction gives the corresponding scalar involution defect. The real part is $I-aa^T$, so the minimum directional defect is $1-A$. Moreover
$$\operatorname{Re}K(T_X)-\mathbb E[\operatorname{Re}K(R)\mid X]=\operatorname{Cov}(a\mid X),\quad \operatorname{tr}\operatorname{Cov}(a\mid X)=w.$$
The drop in expected minimum defect is $w$ too. Noncommuting axes do not give simultaneous classical parity words. The December count of hidden dimensions for that joint action cannot be inferred from this trace.
