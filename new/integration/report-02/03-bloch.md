# 03 · Three dimensions to predict, four to retain the origin

Use the [two-vertex target](../capacity/Bloch.md) unaltered. Both sources accept every letter $(j,a,c)$, $j=0,1$, $a,c=\pm1$. With $b=(I+X/5)/2$, $d=2Z/5$, $B=b\otimes b$, demand readable $j$ and the joint quantum state
$$
 \sigma_{0z}=(b+ad)\otimes b,\qquad
 \sigma_{1z}=b\otimes(b+cd),\qquad z=(a,c).
$$
The decoder has neither $i$ nor the letter. Every later word of positive length at fixed $j$ ignores the old output. Therefore the four distinct one-stop rows at that vertex, on $B\pm d\otimes b,B\pm b\otimes d$, have full future rank three. Tomography separates the two traceless directions. Across readable destinations there are eight rows and rank six. The following dimensions refer to **one destination**.

## Static minimum

A single $Z,Z$ measurement gives four outcomes $y=(y_0,y_1)\in\{\pm1\}^2$ and laws
$$p_{i,s}(y)=(1+\lambda s y_i)/4,\qquad\lambda=4/5.$$
Here $s$ is the selected sign. If three classical latent states sufficed, their response triangle would be in the affine plane of these four points, by rank. In coordinates $(u,v)$ of $(1+uy_0+vy_1)/4$ positivity cuts out the diamond $|u|+|v|\le1$. The four points enclose $\lambda^2=16/25$ of its area. A triangle inside a parallelogram occupies at most half (maximize each vertex successively at corners). Thus classical size is at least four, and four labels suffice.

A qubit cannot do it either. Let $u,v$ now denote the half differences of the two pairs of encoding Bloch vectors, each of norm at most one. Write the single pulled-back POVM as $q_y(I+r_y\cdot\sigma)$ with $\sum q_y=1,\ |r_y|\le1$. Taking row half differences gives $q_y r_y\cdot(u,v)=\lambda(y_0,y_1)/4$ componentwise. Sum the absolute values for the equal and unequal pairs separately to obtain
$$
 \lambda\le q_{\rm equal}|u+v|,\qquad \lambda\le q_{\rm unequal}|u-v|.
$$
Consequently $1\ge\lambda(1/|u+v|+1/|u-v|)\ge\sqrt2\,\lambda$ by the parallelogram identity. This fails.

A qutrit realizes the **full noncommuting states**, not just these probabilities. Set $t=\sqrt{2/3}$, $w_\pm=b\pm d/t$. These are pure by their Bloch lengths. Use the normalized vector on four coordinates
$$\psi_{i,s}(y)=\sqrt{(1+t s y_i)/4}.$$
All lie in the same three-dimensional space spanned by $1,y_0,y_1$. Embed that qutrit into the four coordinates, measure there and prepare $w_{y_0}\otimes w_{y_1}$. The single channel gives all four exact marginals by independence of the unused bit. For any further suffix only the destination matters. The static quantum minimum is three. This encoding need not realize a reversible shift.

## Same-letter minimum and robustness

At the preceding cut different vertices are sharply readable. A common unitary preserves orthogonality. Consequently the local [hidden realization](../capacity/HiddenQuantum.md) requires $\tau_{0z}\perp\tau_{1z}$ for each fixed $z$. Different commands need no such relation. Pull the same output measurement back to effects $E_y$. For each $y$ use the allowed letter $z=y$ inside the proof. Then
$$
 \mathrm{Tr}E_y\ \ge\ \mathrm{Tr} E_y(\tau_{0y}+\tau_{1y})=9/10,\qquad
 D=\sum_y\mathrm{Tr}E_y\ge18/5.
$$
Hence the local quantum minimum jumps to **four**. Four orthogonal labels $(i,s)$ suffice with a shared state-preparation channel. They are internal, never an added output. Classical size remains four. With exact support orthogonality and trace error $\delta$, $D\ge18/5-8\delta$ still forces four for $\delta<3/40$. With approximate predecessor discrimination of equal-prior error $\eta$, replace the left side by $(1+2\sqrt{\eta})D$ in the summed inequality. Indeed the root fidelity is at most $2\sqrt{\eta}$ by applying the discrimination test and bounding the two classical terms. The block Gram of $[\sqrt{\tau_0},\sqrt{\tau_1}]$ has norm at most one plus this fidelity. This proof never makes a sign or command available to the decoder.

More generally, for one output POVM and a family of commands with orthogonal incoming states,
$$D\ge\sum_y\max_a\sum_{i\text{ legal at }a}p_{ia}(y).$$
This is a dimension witness for the common decoder. Without orthogonality the trace domination by identity fails. Without a common measurement the maximizing letters cannot be combined. For both destinations the static minima double by readability. The local orthogonal family for both costs eight. There is no claim that eight persistent states suffice across updates. For example, after any nonempty history a common next update at fixed current vertex forgets the previous sign. The total-action quotient on the eight reached rows is noninvertible. More sharply the sequential information law below forces exponential dimension.

## A dual for general incoming ensembles

Here is an extension of the [universal exponential test](../report-01/03-mixture.md) to arbitrary incoming sets at a vertex, without transitivity or faithfulness. It computes the **limiting** one-state information problem. Work in nats until the last conversion. Fix $p_a>0$, $\pi_{i|a}>0$ on legal pairs (drop zero-weight pairs and extend them later on disjoint flags). Let $T_{ia}=\pi_{i|a}\sigma_{ia}$. For arbitrary Hermitian prices $Y_{ia}$ on the output $Q$ set
$$
 L(Y)=\sup_{E,K,P}\ \sum_a p_a\log\left(\sum_i
 \mathrm{Tr}_{P_{ia}}\exp\left[P_{ia}(\log K+Y_{ia}\otimes I_E)P_{ia}\right]\right).
$$
Here $E$ ranges over all finite environments, $K$ over faithful densities on $Q\otimes E$, and $P_{ia}$ over orthogonal resolutions of identity for each command, allowing zero blocks. Exponentials act on their indicated ranges. **The reference $K$ is shared.** With $c_j$ as in [Flow](../capacity/Flow.md),
$$
 (c_j-H(I|A))\ln2
 =\sup_Y\left\{\sum_{ia}p_a\mathrm{Tr}(Y_{ia}T_{ia})-L(Y)\right\}.
$$
For faithful targets the price supremum is attained. No primal dimension bound follows.

**Proof.** Temporarily let the block masses vary. Take arbitrary subnormalized positive $G_{ia}$ on $Q\otimes E$ with orthogonal supports within each command and $\mathrm{Tr} M_a=1$ for $M_a=\sum_i G_{ia}$. Map these to the tuple of partial traces. This loses no common decoder by Stinespring. At a prescribed tuple let $v$ be the infimum of $\chi_{\rm nat}(p_a,M_a)$. It is bounded on the entire product of unit-total positive tuples by the disjoint label construction. It is convex by direct-sum mixing with command-independent weights. Extend by infinity outside. At the desired tuple the missing within-command Holevo term is exactly $H(I|A)\ln2$ by orthogonality.

The lower semicontinuous envelope of $v$ at $T$ gives precisely the vanishing-tolerance command cost. One direction follows by taking tuples of feasible approximate channels. Conversely along approximating tuples block traces converge to the prescribed positive masses. Rescale each block to the exact mass, leaving supports unchanged. The normalized output errors tend uniformly to zero. The command ensembles change by vanishing average trace distance even for growing $E$. Continuity of conditional entropy with **finite classical command** bounds the resulting Holevo difference independently of $E$. Missing zero-prior inputs can use separate spaces and a blockwise decoder. This proves the envelope assertion, even on a singular face.

By finite-dimensional convex separation the envelope is the biconjugate. For the conjugate, write $\chi_{\rm nat}=\inf_K\sum_a p_a D(M_a\Vert K)$ by the relative entropy chain rule, approximating the mean by faithful states. For fixed $K$ and supports the linear reward minus divergence is maximized over a trace-one block diagonal state for each $a$. Gibbs variation gives exactly the log partition sum above. Unused space may be assigned to a block because all supported states remain feasible. This proves the formula. Relative interior gives a subgradient at faithful tuples. A finite optimum at such a price would have to realize the Gibbs blocks on the support of its mean, with that same mean as reference (restrict to its support for the logarithm). This is a necessary equality condition, not evidence for a dimension cutoff.

**Bloch test.** Symmetry gives the uniform conditional prior, $H(I|A)=1$. The sign-twirled two-block dual of [Report 01 §03](../report-01/03-mixture.md) has the same value by the proved orbit reduction. The trace witness above tests the same resolutions but only counts dimension. The four-label construction costs two bits for that prior. The 48-dimensional local family has certified cost below 1.270541306944. Without the orthogonality condition the information minimum for the uniform ensemble is exactly $S(B)-S(\sigma_{0,++})$ by data processing and the identity realization. Neither static dimension nor this unconstrained cost predicts the rate.

[Sequential bounds](../report-01/04-coupling.md) remain $1.270450366546<R<1.270541306944$ bits per update. The 90.940398 microbit gap and finite attainment are open. The [classical balanced-flow penalty](../capacity/Transport.md) stays $I(I;A\mid J,Y)$ for a classical output, not a substitution for the quantum defect. [Parallel cost](../report-01/05-parallel.md) at $2^{48}$ simultaneous ports and $2^{-32}$ joint tolerance is below 1.270434 per port. Those ports cannot be inserted as one sequential letter. The [dimension obstruction](../capacity/Words.md) and [limit-order example](../capacity/Order.md) retain their own hypotheses. The fixed 12-dimensional nonfaithful output has no finite optimal auxiliary cap. For the faithful family the exclusion is of a uniform cap across instances. Neither result decides attainment here.
