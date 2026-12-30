# Hidden-predecessor capacity for quantum menus

## A single-update variational law

Take a finite strongly connected deterministic partial automaton with at least one edge, known start, and a terminal read of the current vertex to vanishing error. Each legal pair $e=(i,a)$ has destination $j=f_a(i)$. Each pair comes with finitely many promised terminal questions and finite-dimensional target states $\sigma_{e,b}$ including arbitrary outcome laws. One fixed decoder per question. There may be a joint vertex and answer request. No external input other than commands, no released intermediate answers. The device of [Principle](Principle.md) must work at every nonempty legal stop. In [the original tuple graph](Sectors.md), $a$ is the entire destination and tuple, including unused coordinates. Thus two pairs can require identical answers while their hidden states differ.

Let $E_j$ be the legal pairs entering $j$. For tolerance $\delta$ choose a family of states $\tau_e$ in an arbitrary common finite space for each $j$, with channels answering the promised questions to trace distance $\delta$. Impose exactly this additional constraint within $E_j$:
$$
 \tau_{i,a}\perp\tau_{i',a}\qquad(i\ne i').
$$
Here orthogonality means disjoint orthogonal supports. There is **no** condition for distinct letters. The decoder knows $j$, by design of the sector registers. Define the map on real vertex potentials
$$
 F^\delta_j(h)=\inf_{\text{such families}}\max_{\pi\in\Delta(E_j)}
 \left[\chi(\pi,\tau)+\sum_{e=(i,a)}\pi_e h_i\right].
$$
The infima are independent by destination. They need no dimension cutoff. The identity of the whole pair always gives a feasible classical family. Let $F^0_*$ denote the pointwise limit as $\delta\downarrow0$ (not necessarily the exact-constraint optimization). For each of these maps there is an additive eigenvalue $\lambda(F)$ with $F(h)=h+\lambda(F)\mathbf1$ for some $h$. The optimal vanishing-error rate is
$$
 \boxed{R=\lim_{\delta\downarrow0}\lambda(F^\delta)=\lambda(F^0_*).}
$$

This removes the time horizon from the variational problem for this class. Arbitrary trees without a readable finite control state still have the [kernel formula](Principle.md). For a single classical sample, [Transport](Transport.md) evaluates the rate by finite concave maximization. For genuinely noncommuting tests this theorem leaves a one-step quantum optimization.

## Existence and comparison

Each map is monotone, commutes with addition of a constant and is 1-Lipschitz in the sup norm. For $L=\log_2\max_j|E_j|$,
$$
 \max_{(i,a)\in E_j}h_i\le F_j(h)\le\max_{(i,a)\in E_j}h_i+L .
$$
For $0<\beta<1$, iterate the contraction $h\mapsto F(\beta h)$ to its unique fixed point $u$. Then $0\le u_i\le L/(1-\beta)$ and $u_j\ge\beta u_i$ on every edge. Along paths of length at most the directed diameter $d$, the oscillation is at most $dL$. Subtract $\min u$ and pass to a convergent subsequence as $\beta\uparrow1$, also taking a limit of $(1-\beta)\min u$. This gives the eigenpair with bounded oscillation. Iteration and nonexpansiveness make the scalar unique and monotone under pointwise comparison of maps. The same oscillation bound and 1-Lipschitz continuity allow passage to the pointwise limit along normalized eigenvectors as $\delta\downarrow0$.

## Necessity of precisely the same-letter constraint

Let the machine's worst error be $\epsilon$. At each $i$ let $s_{t,i}$ be the maximum entropy of a mixture of reached memory states over nonempty prefixes of length at most $t$ ending there. After a fixed burn-in every such set is nonempty by strong connectivity, including a return to the starting vertex. Independently choose a maximizing average $\omega_i$ for each vertex. At $j$ the states $\rho_{i,a}=U_a\omega_i U_a^*$ satisfy the answer promises. For every prior $\pi$ on $E_j$,
$$
 s_{t+1,j}\ge \chi(\pi,\rho)+\sum\pi_{i,a}s_{t,i}.
$$
Indeed their average is reachable as a mixture and each individual entropy is preserved by a unitary. Different lengths in the mixture are legitimate because neither operations nor readouts receive the time from outside.

For a **fixed** letter one can undo it then read the previous vertex. The corresponding POVM distinguishes the origins to error $\epsilon$. To make exact orthogonality in one common space, embed every state by the same isometry $W:v\mapsto v\otimes|0\rangle$. For each $a$ separately dilate its undo-and-read POVM to projections $P_i^a$ with this same embedding. This follows by extending the coherent square-root measurement isometry from the embedded domain to a unitary on a sufficiently enlarged common space, then pulling back the flag projections. Replace $W\rho_{i,a}W^*$ by its normalized projection onto $P_i^a$. This changes trace distance by at most $\sqrt\epsilon$ by purifying and projecting. The enlarged decoder first undoes the common embedding on its image, using any TP extension off it. The new family is feasible at $\delta=\epsilon+\sqrt\epsilon$ and exactly orthogonal within each letter. No common measurement identifying the origin across different letters is inferred.

The Holevo variation is $o(1)$ uniformly in $\pi$ and memory dimension by continuity of conditional entropy with the finite **classical label** as the bounded subsystem, for instance [Winter](https://arxiv.org/abs/1507.07775). Thus $s_{t+1}\ge F^\delta(s_t)-o(1)\mathbf1$. Compare against the normalized eigenvector by monotonicity and translation, starting at $s_{t_0}\ge0$. Since $\log D_T\ge\max_i s_{T,i}$, the eigenvalue lower bound follows after dividing by $T$. A zero-error machine may use any positive $\delta$ tending to zero in this argument.

## Sufficient local witnesses

Fix $\delta>0$, eigenvector $h$ and slack $\eta>0$. Choose a finite witness near each infimum. For each destination there is a center state $Q_j$ faithful on the joint support with
$$
 D(\tau_{i,a}\|Q_j)+h_i-h_j\le\lambda(F^\delta)+\eta .
$$
To see this maximize the tilted Holevo expression in the definition for the chosen family. Its average is faithful on the joint support, since adding a direction outside its support has infinite positive entropy derivative and the tilt is bounded. Differentiating towards any point mass gives the displayed inequalities. This is the usual information-radius argument with a linear term.

Here is a reversible implementation, allowing arbitrary noncommutation within and across the menus. Write $\lambda_{e,u}>0$ and $v_{e,u}$ for the positive eigenpairs of $\tau_e$, and $q_{j,y}>0$ for the eigenvalues of $Q_j$ in a fixed basis $|y\rangle$. Use the positive integer split and merge bijections of [Transport](Transport.md).

On a basis input with vertex $i$ and rank $k$ first apply a planned diagonal sign and then a planned cyclic shift inside its length-$M=T^2$ block. Write the shifted rank as $\tilde k$. Set $(u,l)=\mathrm{split}_{\lambda_e}(\tilde k)$. Apart from the initial sign, send the vector to
$$
 |j\rangle\sum_y\langle y|v_{e,u}\rangle
 |\mathrm{merge}_{q_j}(y,l)\rangle .
$$
For a fixed letter this is isometric on the enabled columns. Different destinations are orthogonal, distinct $l$ use disjoint ranks, and at fixed $j,l$ the eigenvectors from distinct origins are orthogonal by the local constraint. Within a single origin distinct columns with equal $l$ have distinct eigenindices. This verifies all cross terms. At stop split by $q_j$ **coherently** and discard $l$ in the terminal channel. This returns the full eigenvector on a basis trajectory. The center coordinates are never measured during the write.

### Averaging and truncation

For the analysis only, draw independent uniform signs per input rank and vertex and independent uniform shifts at every time. Averaging the signs **before the next write** dephases the preceding rank, while a stop before that next write sees the intact coherent output. Thus, for any fixed word, the averaged state just before a shift is a classical mixture of basis states. After the shift the eigenindex $u$ conditional on the incoming rank has distribution $\lambda_{e,u}+O(1/M)$ by interval discrepancy. At stopping the mixture of full eigenvectors is within $O(1/M)$ of the witness. For propagation to a later stop one can sample $y$ with probabilities $|\langle y|v_{e,u}\rangle|^2$ because the next independent sign average removes the off-diagonal terms. These are two calculations of different marginals of the closed design. No measurement or disposal is performed while running it.

The resulting auxiliary rank process satisfies
$$
 k_t\le B_t k_{t-1}+cM,\qquad B_t=\lambda_{e,u}/q_{j,y}.
$$
Under the ideal eigenindex law the expected $\log B_t$ is exactly $D(\tau_e\|Q_j)$, by expansion in the two bases. The conditional mean with the actual shift differs by $O(1/M)$. For fixed witnesses all log increments are bounded. The interval martingale bound of [Transport](Transport.md) with the same potentials gives, with probability $1-o(1)$ uniformly for each word, every propagated rank at most
$N_0=\lceil 2^{T(\lambda(F^\delta)+\eta)+2T^{2/3}}\rceil$.
This estimate uses the transition law only between successive writes, so it does not dephase a requested terminal state.

Reserve $N=\lceil (1+\max B)N_0+cM+M\rceil$ slots per time and vertex, increasing $c$ if necessary. For **all** input columns $k\le N_0$ their entire coherent images fit, even for rare $y$. Prescribe just these enabled columns and complete to a unitary across the clock layers per letter and plan. Choose the completion before applying the input signs, composing with the diagonal sign unitary on the right. For an explicit construction extend the columns without signs for each transition into its next layer by orthonormal bases, send the last layer to the first, and use independent signs on the first $T$ layers. Thus choices of future signs cannot affect earlier states. Terminal splitting embeds every finite output slot into the infinite-rank description, whose reachable labels here in fact form a finite set.

After averaging each input sign layer, the finite and unbounded propagated rank chains couple up to the first rank above $N_0$. Good input columns have exactly the same terminal coherent images in both machines. Hence the trace distance of their averaged stopping outputs is at most the probability of a preceding threshold crossing, which is $o(1)$. This comparison does not truncate an amplitude inside a good column.

Finally sample $T^4$ complete plans and use entrywise Hoeffding concentration on each **requested output**, as in [Commands](Commands.md), over all legal words, stops and questions. A single good list exists since output dimensions and menus are fixed and the number of words is at most exponential. Initialize its uniform index once, control the fixed unitaries by it and charge the factor $T^4$. All clock, vertex and rank spaces have total dimension at most $T^4(T+1)|V|N$. Terminal error is $\delta+o(1)$ and the exponent is at most $\lambda(F^\delta)+\eta$. Diagonalizing in $\delta,\eta$ proves the theorem.

## Checks on the formula

For one vertex the distinct-origin condition disappears, giving the original menu optimization. With only vertex requests, for a fixed letter the incoming states are orthogonal, giving a lower bound $\log\sum_{i:f_a(i)=j}2^{h_i}$ on the tilted expression. It need not be attained by naively reusing a fixed label assignment across letters when incoming weights differ. One can instead use the classical sample theorem with a constant sample, or divide a large uniform register for each letter among the incoming origins in proportions $2^{h_i}$ normalized over that letter. The corresponding relative entropies approach the maximum over letters of that bound. This recovers the unweighted independent-row rule. The two-bit example demonstrates why imposing orthogonality for **every** pair of origins regardless of letter would solve the more expensive edge-readable task.
