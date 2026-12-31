# The sharp price of acquired means

[Report 31](README.md) · [Lean scope](lean/Lean.md) · [Recovery](Recovery.md) · [Operational limits](Access.md)

## 1. The question bank

Use the actual [ManyQuestions.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/531d20f7/obl-20261223/checks/ManyQuestions.lean). Its ordered-ring proof supplies the ball, trace, pair sum, forgetting and filling for table mixtures, including the five real axes on eight cases. The [new bridge](lean/Bridge.lean) checks that construction directly. For the following physical interpretation specify a finite complex Hilbert space of dimension $D$ and $k\ge2$ pairwise anticommuting Hermitian involutions $Q_i$. This adds the complex state and channel model. Use bits throughout. Write
$$
 A(x)=\sum_i x_i Q_i,\qquad \omega_x=(I+A(x))/D,\qquad
 F(t)=1-g(\sqrt t),\quad g(r)=h_2((1+r)/2).
$$

Conjugation by another axis negates each axis. Cyclicity gives zero cross traces, so $\operatorname{tr}(Q_iQ_j)=D\delta_{ij}$. The anticommutators give $A(x)^2=\|x\|^2 I$. For $x\ne0$ the two multiplicities are equal by trace. Consequently $\omega_x$ has eigenvalues $(1\pm\|x\|)/D$ each $D/2$ times, coincident at zero. It is a state exactly on the closed unit ball, has means $x$ and entropy $\log_2 D-F(\|x\|^2)$. Conversely the mean vector of any density matrix lies in the ball by testing $A(u)$ on every real unit direction $u$.

The orthogonal projection for the Hilbert–Schmidt inner product is
$$
 \mathcal E(X)=\left[\operatorname{tr}(X)I+
                 \sum_i\operatorname{tr}(XQ_i)Q_i\right]/D.
$$
It is complex linear, unital, trace preserving and idempotent. A positive matrix is zero or a positive scalar times a state. The ball proves positivity of the projection. Complete positivity is a separate [channel test](Recovery.md). For fixed means $\omega_x$ uniquely maximizes entropy since the difference is $D_{\rm rel}(\rho\Vert\omega_x)$ by the two spectral projectors. At radius one the state is supported on the positive eigenspace of $A(x)$ since its expectation is one. This also justifies the boundary formula.

## 2. Sharp conditional theorem for arbitrary matrices

Let $R$ be the old classical record and $J$ the acquired distinction. At positive branches take actual conditional states $\rho_{rj}$ of **one specified system at the same cut**, with $\sigma_r=\sum_j p_{j|r}\rho_{rj}$. Their means are $a_{rj},b_r$. When an earlier state-valued preparation is merely being disintegrated these are conditional expectations. For a physical instrument the parent is the nonselective output unless preservation of the input has been proved.

Put $s_r=\|b_r\|^2$, $v_r=E[\|a-b\|^2\mid r]$ and $v=Ev_r$. Then
$$
 \begin{aligned}
 \chi(B:J\mid R)
 &=\sum_{rj}p_{rj}D_{\rm rel}(\rho_{rj}\Vert\sigma_r)\\
 &\ge E[F(\|a\|^2)-F(s_R)]\\
 &\ge E[F(s_R+v_R)-F(s_R)]\\
 &\ge E[F(v_R)]\ \ge\ F(v).
 \end{aligned}
$$
Here $\chi$ is the entropy of each mixture minus the average entropy of its components, averaged over the old record. Apply [Müller-Hermes and Reeb, Theorem 1](https://arxiv.org/abs/1512.06117) separately to the positive trace-preserving map $\mathcal E$ on each pair, then sum. The child support lies in the parent support. The projected relative entropies sum to exactly the second line. Merely upper bounding both entropies by their canonical maxima would leave the wrong sign on one term.

The last lines follow from $E[\|a\|^2\mid r]=s_r+v_r$, strict convexity and strict superadditivity away from zero. Indeed the continuous expansion
$$
 F(t)=\frac1{\ln2}\sum_{n\ge1}\frac{t^n}{2n(2n-1)}
$$
follows by integrating $\operatorname{atanh}$. Equality in the first inequality is classified in [Recovery](Recovery.md). Equality in the next requires constant child radius within each parent. The third requires $s_r v_r=0$ at every parent. The last requires common $v_r$. Thus at positive displacement the absolute price is attained precisely with all old vectors zero, common child radius $\sqrt v$, and projection equality. At $v=0$ the absolute price is attained precisely for identical child states inside each parent. Hidden changes with unchanged means can have positive cost.

If every old radius is $b_0$, the sharp price is
$$
       g(b_0)-g(\sqrt{b_0^2+v}).
$$
Equality requires projection equality and one common child radius. At a fair binary split the displacements must then be opposite and perpendicular to $b$, by expanding their squared radii. With more children the condition is a barycenter on a sphere. Neither equiprobability nor individual orthogonality is necessary in general.

**Arbitrary old profile.** Choose $t$ with $E(t-s_R)_+=v$. The sharp minimum allowing arbitrary weights and conditional states with the specified old means is
$$
             E[F(\max(s_R,t))-F(s_R)] .
$$
Continuity supplies the level. A supporting slope at $t$ minimizes $F(x)-F'(t)x$ on $[s_r,1]$ exactly at $\max(s_r,t)$. Average and cancel the common total. At $t=0,1$ feasibility gives the boundary directly. Equality requires precisely those child squared radii and projection equality. Balanced transverse pairs $b_r\pm u_r$, $\|u_r\|^2=(t-s_r)_+$, always realize equality in the canonical family. This is sharp over specified means. A fixed pure parent has no nontrivial decomposition. [Geometry.lean](lean/Geometry.lean) verifies the analytic estimates and their equality tests.

The price is stable. We have $F''\ge1/(6\ln2)$ on the interior. The excess over the profile optimum is at least $E(\|a\|^2-\max(s_R,t))^2/(12\ln2)$ by the same supporting inequality. Also $F(s+v)-F(s)-F(v)\ge sv/(6\ln2)$. Boundary limits follow by continuity.

## 3. The exact return defect

For a fixed prepared classical input with expectation vector $m(\xi)$, use multiplication by each component on the occurrence Hilbert space. For a sign with $m=X=\pm1$, $P=P_R$, $T=M_X$,
$$
 D_R=PT(I-P)TP=L^*L,\quad L=(I-P)TP,\qquad
 D_R|_R=1-b_R^2 .
$$
Refine to $K=(R,J)$. The old-space decrement $P_RT(P_K-P_R)TP_R$ is positive and multiplies by $E[(a-b)^2\mid R]$. More generally the block $(P_R M_i(P_K-P_R)M_j P_R)_{ij}$ is Gram positive, with conditional innovation covariance as multiplier and trace $v_R$. The sign case uses the involution. For nonunit expectation vectors $1-\|b\|^2$ also includes $E(1-\|m\|^2\mid R)$ of internal slack.

There is a direct noncommutative compression too. In the Hilbert–Schmidt space of each conditional state take its square root as the visible unit vector and use **left multiplication** by $Q_i$. In the direct sum over children take the normalized parent vector with entries $\sqrt{p_{j|r}}\sqrt{\rho_{rj}}$. The fine projection spans the individual unit vectors. The lost columns have Gram matrix
$$
 G_{ij}=\operatorname{tr}(\sigma_r Q_iQ_j)-b_i b_j,
 \qquad \operatorname{Re}G=I-b b^{\mathsf T}.
$$
The imaginary part retains the commutators. For real directions the trace is $k-\|b\|^2$, differing from the ball slack by $k-1$. On passing to the fine projection the **exact decrement** is the real innovation covariance above. This follows by inserting the orthogonal difference of projections between the two left actions. No commuting joint measurement of all axes has been assumed.

**Two opposite uses of a squared radius.** On the original packet a refinement removes $\pi v$ of folded area at fixed $d$, since $r^2=d^2+U$ and $U=1-E b^2$. The expected squared radius of the conditional means increases by $v$. Encoding the true sign as $\omega_{X e_1}$ makes $\chi=C_{\rm old}-C_{\rm new}$ exactly, also accessible by one fixed sign measurement. Encoding instead the two transverse points $(6/7,\pm\sqrt{4/147})$ from the counted depth gives the same numerical change in squared radius and canonical price $g(6/7)-g(\sqrt{16/21})$. That is a prepared two-state example, with the opposite direction of radial change.

For fixed $R$ and a specified exact service $J$, every sufficient retained transcript $Z$ satisfies
$$
 v_Z=v_J+E\|E[m\mid R,Z]-E[m\mid R,J]\|^2.
$$
The corresponding Holevo chain splits into $\chi(B:J\mid R)+\chi(B:Z\mid R,J)$. Equality in the first price requires unchanged predictions, in the second unchanged states. For a single sign these coincide under the indicated encoding. At either original constrained peak preservation requires $v_Z=0$ because the squared magnitudes are fixed by the equality theorem. At the deterministic $55/64$ orientation even equality in the continuous conditional **cost** bound has an arithmetic obstruction. For $N=128$ or 256 rows, a common nonzero new magnitude $c$ and $l$ positive predictions counted with multiplicities obey $(2l-N)c=55N/64$. Both child sign counts must be integral. [Exact exhaustion](ceiling.py) leaves only $c=55/64$ or $1$. Interior displacements have strictly greater cost on this packet.
