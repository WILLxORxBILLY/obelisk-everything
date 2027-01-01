# 28.1 · Exactly one bit per update

## The physical contract

Fix two vertices denoted by signs. Start at a known vertex. From either vertex every command $(j,a)$ is legal, with $j$ a new vertex and $1\le a\le k$. At any **nonempty** stop return the actual current vertex and one $d$-dimensional state $\sigma_{s,a}$ where $s$ is the actual predecessor. The same table applies at both destinations. There are $2k$ commands in total. The receiver gets no label, past output, history, time or predecessor. The state is a full joint output. Agreement on a few expectation values would be a different service.

At horizon $T$ use one preparation, one fixed unitary per command and one common terminal CPTP map. Everything in between is closed. Count dimension of **all** persistent degrees of freedom, including classical flags, blanks, controls, purifications if used and any clock. Denote the least exact dimension by $D_T$. Use $R$ for optimal log dimension per update with vanishing worst-prefix trace distance. All information is in bits. Quantum states, unitary control, terminal channels and the stated requests are supplied mathematical premises.

The [positive history kernel](../capacity/Principle.md) gives an exact finite rank test for $D_T$. Equality of Gram entries under any common letter at all depths implements exactly the required shared unitary. At rational inputs this is an effective finite problem by real closed fields, with the literal word log as a finite upper bound. Alternatively quantify the state, unitary and Choi matrices directly.

For this graph [HiddenQuantum](../capacity/HiddenQuantum.md) gives $R$ as the limit as $\epsilon\downarrow0$ of the infimum over finite families $\tau_{s,a}$ and one decoder $\Phi$ of
$$
 \max_p\chi(p,\tau),\qquad \tau_{+,a}\tau_{-,a}=0,\qquad
 \tfrac12\|\Phi(\tau_{s,a})-\sigma_{s,a}\|_1\le\epsilon .
$$
Indeed the eigenvector of the two identical rows is constant. Orthogonality is **only for equal letters**. For faithful targets [Report 05](../report-05/01-reset.md) identifies the exact asymptotic price with the same $R$. Our algorithmic separation below also has a direct finite-horizon proof independent of that achievability theorem.

## Theorem 1 · A complete criterion at the floor

Define a finite tracial realization by a density $K$, self-adjoint unitaries $S_a$ commuting with $K$ and satisfying $\operatorname{Tr}K S_a=0$, and a single channel $\Phi$. Let $\mathcal B_{k,d}$ be the **closure** of the following tables:
$$
 \Phi((I+sS_a)K).
$$
Different $S_a$ need not commute. In particular, all letters have the same origin-averaged output. This latter condition alone is insufficient.

1. $R\ge1$, and $R=1$ if and only if the table lies in $\mathcal B_{k,d}$.
2. For any family of orthogonal pairs put $M_a=(\tau_{+,a}+\tau_{-,a})/2$, $K=k^{-1}\sum_a M_a$, and $g=k^{-1}\sum_a D_2(M_a\Vert K)$. Its uniform Holevo information is $1+g$. The actual decoded table is within
$$
 \omega_k(g)=4u+\sqrt u,\qquad u=2\sqrt{k g},
$$
in maximum trace **norm** of a finite tracial realization. The estimate is independent of $d$ and of the auxiliary dimension.
3. A finite tracial realization has maximum information exactly one before decoding. All direct sums and all tracial registers are physical parts of this witness. No averaging of hardware choices outside the dimension bill is needed.

### Proof of the dimension-free estimate

Choose any self-adjoint unitary $S_a$ with eigenvalue $s$ on the corresponding support. Then $\tau_{s,a}=(I+sS_a)M_a$, $[M_a,S_a]=0$ and $\operatorname{Tr}S_a M_a=0$. The fair-information identity follows by the chain rule. The relative entropy bound
$$
 \|\sqrt M-\sqrt K\|_2^2\le D_{\mathrm{nat}}(M\Vert K)
$$
follows by Jensen on the two spectral bases, using $D_{\mathrm{nat}}\ge-2\ln\operatorname{Tr}\sqrt M\sqrt K$. Indeed weight the log of the square root eigenvalue ratio by the eigenvalue of $M$ times squared basis overlap. Consequently
$$
 \|M_a-K\|_1\le u,\qquad \|[S_a,\sqrt K]\|_2\le u
$$
by factoring the difference of squares in the two orders and using the Hilbert–Schmidt triangle inequality.

Slice $K$ by its spectral projections $E_t=1_{[t,\infty)}(K)$ for $t>0$. In the eigenbasis with eigenvalues $\lambda_i$, write $S=S_a$. Then
$$
 \int_0^\infty\|(I-E_t)S E_t\|_2^2\,dt
 =\tfrac12\sum_{ij}|\lambda_i-\lambda_j|\,|S_{ij}|^2
 \le\|[S,\sqrt K]\|_2 .
$$
The last estimate is Cauchy after factoring the eigenvalue difference, since the squared sum for the plus factor is at most four. By Schatten Cauchy and $\int\operatorname{rank}E_t\,dt=1$,
$$
 \left\|SK-\int E_t S E_t\,dt\right\|_1\le\sqrt u .
$$
All these integrals are finite sums with weights the lengths of spectral intervals. Use a separate copy of each slice with density equal to its interval length times the identity, decoding via the inclusion of that slice followed by $\Phi$. On each slice the compression $H_a=E_t S_a E_t$ is a self-adjoint contraction. Its global mean $b_a=\operatorname{Tr}K S_a$ has absolute value at most $u$. Use $(H_a-b_a I)/(1+u)$ to center it, moving the weighted signed matrix in trace norm by at most $2u$.

Any finite tuple of self-adjoint contractions on a slice is a convex combination of tuples of symmetries. For each coordinate threshold its spectrum at a uniform point of $[-1,1]$ and take signs. A common refinement of finitely many thresholds suffices for all coordinates. Store each term in its own block, weighting the density accordingly. The average signed operator in the old space is preserved after inclusion and centering. The norm loss per output is bounded by $u$ for the unsigned part, $u+\sqrt u$ for the signed part and $2u$ for centering. The final channel contracts trace norm on Hermitian differences. This proves 2. In auxiliary dimension $b$ there are at most $b$ slices of rank at most $b$, each needing at most $kb+1$ subblocks, so $b^2(kb+1)$ suffices.

For a tracial witness $D_2((I+sS_a)K\Vert K)=1$ for every input by commutation and balance. The divergence decomposition at this center bounds every prior by one. A fair pair gives equality. Thus 3 and the variational law prove sufficiency in 1. Necessity follows by 2 as tolerance and excess vanish. The uniform prior is a diagnostic here. It has not replaced the maximization away from the floor.

### Direct bound for actual sequential devices

Draw independent fair destinations and independent uniform letters. At time $t\ge2$, condition on the new destination $j$. The two old vertices have equal prior. For each fixed letter, undoing the update in the proof and testing the old vertex distinguishes the two reached mixtures exactly for an exact device. Their supports are orthogonal. Call their local diagnostic excess $g_{tj}$. For every word the new vertex is exactly readable. Thus the entropy increase of the unconditioned mean at step $t$ equals
$$
 1+\tfrac12\sum_j g_{tj}.
$$
Indeed conditional on the new full command the mean is just a unitary conjugate of the old mean. The information about the command decomposes as the readable destination bit and the information of the origin-averaged states about the letter. The first step gives at least one bit. If every local exact witness has $g>\gamma$, then
$$
 \log_2 D_T\ge S(\rho_{\mathrm{initial}})+T+(T-1)\gamma .
$$
In particular the one-bit floor itself is unavoidable. At vanishing error, a common embedding and separate projections for the undo-and-read tests perturb the mixtures by at most the square root of the error in trace distance. Continuity of conditional entropy with fixed classical input alphabet gives $o(1)$ per step independently of memory size. The old tests are proof operations only. Nothing runs backwards at the receiver.

## Theorem 2 · A reusable one-bit writer

Suppose a finite tracial realization splits into branches with weights $p_b$ and spaces $\mathbb C^2\otimes\mathbb C^{h_b}$, and on each,
$$
 K_b=I/(2h_b),\qquad S_{a,b}=\begin{pmatrix}0&W_{a,b}\\ W_{a,b}^*&0\end{pmatrix}
$$
for arbitrary unitaries. Call this a common grading. Each branch may have its own terminal channel. Then
$$
 2^T\le D_T\le 2^{T+1}\sum_b h_b .
$$
In particular the ratio to the inevitable dimension is bounded uniformly in the horizon.

**Construction.** Use the direct sum of these branches, initialized with the indicated weights. Each stores the actual current vertex in a qubit, a work register initially $I/h_b$, and a queue of $T$ blank qubits. On letter $(j,a)$ send the old vertex $s$ and work vector $v$ to
$$
 2^{-1/2}(|0\rangle W_{a,b}v+s|1\rangle v).
$$
The two isometries have orthogonal ranges filling the joint space. Rotate the resulting qubit into the back of the queue and make the front blank the new vertex by its prescribed bit flip. This is one fixed unitary per command. The last queue position is always the newest archived bit, and a blank is available for every required update. The reduced state of that bit and the work register is $(I+s S_{a,b})/(2h_b)$ and the work marginal is again $I/h_b$. Correlations with older bits persist without affecting this induction, since the new vertex is certain on each history. The terminal channel reads the current vertex, newest bit and work via the specified branch decoder. No intermediate tracing is executed. The branch register, queue and work are counted. For pure preparation one can purify this fixed seed at a constant multiplicative cost. Inverses exist on the device without being added to the legal language.

## Theorem 3 · The two-choice side is decidable

For $k\le2$, the floor test is an exact finite real-algebraic feasibility problem on rational data. If $R=1$ then
$$
 D_T\le 2^{T+1}(4d^2+1).
$$
This conclusion also holds for singular outputs, with exact answers.

**Proof.** First take $k=2$, resolving $K$ into eigenspaces on which it is scalar. Two projections $(I+S_a)/2$ have an orthogonal decomposition into lines and planes, by compressing the second to the first and pairing each interior eigenvector with its complementary component. On every irreducible plane both signs are traceless. In the Bloch representation an axis perpendicular to both vectors provides a common grading. The remaining lines carry two scalar signs. Their total weights are balanced on each coordinate since the planes contribute zero. Solving the two balance equations gives equal weights on opposite patterns. Pair those lines by mass, splitting identical types when necessary, and use a qubit for each complementary pair. Its decoder can measure the two lines and prepare their original outputs. A Hadamard basis makes both signs off-diagonal.

The table is therefore a convex combination of qubit tables with two traceless symmetries and one channel per qubit. This generating set is compact. Carathéodory in four Hermitian output matrices requires at most $4d^2+1$ terms. Consequently closure adds nothing. Use polynomial constraints on these weights, symmetries and Choi matrices, then apply Theorem 2. A missing second letter can be duplicated. No claim about computing the full positive excess at two choices is needed.

**Commuting output control.** For any number of choices, if every target commutes with every other then equality of origin means suffices. Given the common classical sample distribution, conditionally sample one binary sign for each letter according to its posterior. Each sign is balanced globally. Encode by the law of that record conditional on the selected sign and read out the sample. This is a finite tracial realization. Necessity follows from Theorem 1. This preserves the classical balanced-flow law and its penalty $I(I;A\mid J,Y)$.
