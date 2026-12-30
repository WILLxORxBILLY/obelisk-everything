# 03 · The exact operating region for hidden splitting

Keep the [Bloch experiment](../report-02/03-bloch.md). Write $z=(a,c)$, $S=z_I$ and $L=z_{1-I}$. At either readable destination the eight local inputs $(I,z)$ have four distinct complete future laws, indexed by $(I,S)$. The other sign never affects a later answer. The diagnostic below measures precisely that split. The actual controller still supplies the whole legal letter $(j,z)$, the terminal decoder sees no word or predecessor, and the output is the destination and the required two-qubit state. No extra ports, receipts or tests are added.

### Operational meaning

For the diagnostic draw the successive letters independently uniformly. For $t\ge2$ the old vertex $I_t=J_{t-1}$ and the two new signs are independent fair bits even conditional on $J_t$. Let $M_t$ denote the **entire** physical memory before any terminal channel. Average over all earlier histories, including any persistent seed. Define
$$
 \eta_T=\frac{1}{T-1}\sum_{t=2}^T I(L_t;M_t\mid J_t,I_t,S_t),\qquad
 c_T=\frac{1}{T-1}\sum_{t=2}^T I(I_t,S_t,L_t;M_t\mid J_t).
$$
Information is in bits. The choice of prior matches the symmetric one-step problem. This is the mean at a uniformly chosen time with that time conditioned on in the **analysis**. It is neither a maximum over priors nor leakage conditional on the entire past. Worst trace error still vanishes uniformly over every legal word and every stop. The rate is the limsup of log persistent dimension divided by $T$. No read of $M_t$ is actually conducted.

### Theorem 3 · A two-coordinate coding law

At one destination take any finite eight-state ensemble $\tau_{iz}$ with $\tau_{0z}\perp\tau_{1z}$ for every $z$ and a single channel producing $\sigma_{iz}$ exactly. Write $X=(I,S,L)$, $r=(I,S)$, and
$$
 e=I(L;M\mid I,S),\qquad C=I(X;M)
$$
at the uniform law. Let $\mathcal K$ be the closure in the real plane of all such pairs $(e,C)$, with no dimension cap.

**The set of limits of $(\eta_T,c_T)$ is exactly $\mathcal K$. Every point admits a worst-case sequential realization of rate $C$, and no device achieving that point has smaller rate.** In particular, if $F(e)=\min\{C:(e,C)\in\mathcal K\}$, the exact minimum rate at prescribed mean splitting $e$ is $F(e)$. At an upper budget $u$ it is $\min_{0\le e\le u}F(e)$. The original capacity is $\min_e F(e)$. This is a variational resource law. It does not evaluate the latter minimum in closed form.

**Converse.** For a fixed time, each input-conditioned state is the conjugate by the current letter of the previous memory averaged at its old vertex. Therefore, exactly, with no error term,
$$
 (T-1)c_T=S(M_T\mid J_T)-S(M_1\mid J_1)\le\log_2 D_T.
$$
This is a difference of average von Neumann entropies, not a trajectory of nondemolition measurements. Conditioning on the current destination does not bias the previous ensemble.

For each time and each destination the averaged states meet the output equations up to worst error $\epsilon_T$. At a common letter they admit predecessor discrimination to that error by undoing the letter **inside the proof** and testing the previous readable vertex. Apply the common embedding and letter-dependent normalized projection of [HiddenQuantum](../capacity/HiddenQuantum.md#necessity-of-precisely-the-same-letter-constraint). Distances change by at most $\sqrt{\epsilon_T}$. A single decoder extends off the common embedding. This gives exact orthogonality. Since all the Bloch outputs have eigenvalue floor $\lambda_*>0$, mix with a disjoint input-labelled flag of probability $p=2\delta/(\lambda_*+2\delta)$, $\delta=\epsilon_T+\sqrt{\epsilon_T}$. On this flag prepare $(\sigma-(1-p)\widetilde\sigma)/p$ for each input, positive by the trace norm bound. Omit it for $\delta=0$. This is an exact family. Both information coordinates change by $o(1)$ uniformly in dimension by continuity of conditional entropy on the bounded **classical label**, and by the vanishing flag weight. Use an independent direct sum over times and destinations to average both coordinates. This proves inclusion and the rate lower bound.

**Achievability, including the physical leakage.** First fix one finite family. Symmetrize by direct sums over sign flips and exchange with an input-independent flag, permuting inputs and compensating the output inside its one decoder. These operations permute the rows and possibly relabel the unused bit in each row. Both uniform coordinates are unchanged. Transitivity and concavity make the uniform distribution maximize the full Holevo information. Use this same family at each destination.

Apply the [closed coding construction](../capacity/HiddenQuantum.md#sufficient-local-witnesses) to the family **itself** as a prospective stop output. Its identity decoder is feasible, so the symmetric information radius is $C$ and for any slack the dimension exponent is at most $C$ plus that slack. The construction has an internal terminal channel returning the family to vanishing worst error, including the destination. Compose it with the required decoder. This composite is the only actual output. The intermediate channel is a mathematical factorization, with no released intermediate state. Both the rank registers and the seed count.

By data processing through that factorization and the same uniform continuity, for every $t\ge2$ the physical unused information is at least $e-o(1)$, and the physical information on $(I,S)$ is at least $C-e-o(1)$. Since the two add to $c_T$ after averaging, the telescoping upper bound forces **both** to converge to their specified values as slack vanishes. In particular a hidden register cannot silently contribute an extra extensive split. Passing to a diagonal sequence of increasingly accurate finite families proves the assertion on the closure. This argument uses the charged, randomized-at-preparation code. A requirement of a pure initial state without private mixtures would need its own achievability proof.

### Shape and endpoints

The set is compact and convex by independent direct sums, and
$$
 \mathcal K=\{(e,C):0\le e\le1,\ F(e)\le C\le2+e\}.
$$
The upper boundary follows by storing the two row bits and, on an independent flag of weight $e$, also the unused bit. In the local problem these are perfectly distinguishable labels and can be decoded to the required states. The coding theorem implements their cost sequentially. Set $\Delta=S(b)-S(b+d)=0.542240522847745\ldots$.

* $F(0)=1+\Delta$. This includes the closure by the [stability proof](../report-02/04-refinement.md). A direct sum of the two selected qubits attains it. More generally, if even a single predictive row is never split in a given family, its support is orthogonal to the compatible occurrence from each opposite-origin row. One must not infer orthogonality to the other occurrences. The zero-splitting endpoint ties *all* rows.
* $F(e)\ge\Delta+e$ by data processing for $S$ conditional on $I$. Also $F(e)\ge1+\Delta+e-4\sqrt e$ by stability. The sequential lower certificate gives $F(e)>1.270450366546$ (the certified constant exceeds the displayed rounding).
* $F(1)=1+\Delta$. Append to the exact requested state the internal sign $(-1)^I ac$. At fixed command it separates origins, and at fixed row it perfectly records the unused sign. Averaged at fixed origin the state is $B$ times a fair flag. Thus $I(I;M)=0$ and the selected-sign cost is $\Delta$. The terminal decoder simply discards the tag. This equally costly endpoint has the opposite internal behavior.
* $F$ is convex. Mixing any point with the $e=1$ endpoint shows the right slope is at most one, using $C\ge\Delta+e$. Thus the lower boundary is determined by slopes at most one, including limits. In particular any scheme approaching the current upper cost has splitting bounded away from **both** zero and one. The upper exclusion is $e\le 1.270541306944-\Delta<0.728301$.

### A sharp support formula with a splitting price

The following dual determines every point on the lower boundary using output prices. Use nats temporarily. Write $x=(i,z)$, $r=r(x)=(i,z_i)$, $Y_x$ Hermitian on the four-dimensional output. For $\ell\ge-1$ put
$$
 J_\ell=\inf_{(e,C)\in\mathcal K}(C+\ell e)\ln2 .
$$
Choose a common finite environment $E$, faithful density $K$ on $Q\otimes E$, and a binary orthogonal resolution $P_{0z}+P_{1z}=1$ with nonempty ranges for each $z$. Let $R_r$ be four faithful densities on the same space. Write
$$
 W_x=P_x(Y_x\otimes1+\log K+\ell\log R_{r(x)})P_x
$$
restricted to its range. Define $g_\ell(W)=(1+\ell)\log\mathrm{Tr}\exp[W/(1+\ell)]$ for $\ell>-1$ and $g_{-1}(W)=\lambda_{\max}(W)$. Then
$$
 L_\ell(Y)=\sup_{E,K,P}
 \begin{cases}
 \sup_R\ \frac18\sum_x g_\ell(W_x),&\ell\ge0,\\
 \inf_R\ \frac18\sum_x g_\ell(W_x),&-1\le\ell<0 ,
 \end{cases}
$$
$$
 J_\ell=\max_Y\left[\tfrac18\sum_x\mathrm{Tr}(Y_x\sigma_x)-L_\ell(Y)\right],
 \qquad F(u)=\sup_{\ell\ge-1}\{J_\ell/\ln2-\ell u\}.
$$
For an upper budget restrict the outer slope search to $\ell\ge0$. **The order of reference optimizations reverses for a negative price.** A single local representation cannot certify a universal price.

**Proof.** Dilate the common decoder. Allow the eight prescribed output states to vary. The infimum of the priced objective is convex by disjoint sums, bounded everywhere on the product of state spaces by the labelled solution and bounded classical entropies. A supporting affine functional exists at the faithful target. Its conjugate maximizes average output reward minus the priced cost over all finite families with the same-letter support constraints. The full information is the minimum of the average $D(\tau_x\Vert K)$ and the split information is the minimum of the average $D(\tau_x\Vert R_{r(x)})$, with faithful references approached by limits. Fixing $K,P$, positive prices allow joint maximization over references and block states. Negative prices require minimization over row references. For $-1\le\ell<0$ the expression is concave in the tuple of block states (entropy coefficient $1+\ell$), compact on their side, and convex in the faithful row references by operator convexity of negative log. Sion minimax exchanges these two optimizations. Gibbs variation over each normalized block gives precisely $g_\ell$, including the linear endpoint. Supporting lines of the closed convex region and the slope bound complete the proof. At zero price this gives the same value as [the sign-twirled dual](../report-01/03-mixture.md); the normalization here is per input, not per paired block.

The characterization has no unproved finite-dimensional cutoff. It closes the operational distinction between local and persistent **mean** splitting. To close the remaining numerical capacity gap still requires an evaluation of the unrestricted zero-price inequality or equivalent matching certificates.
