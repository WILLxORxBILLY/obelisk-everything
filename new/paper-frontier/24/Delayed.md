# When the last measurement must wait

## The collision obstruction gives a universal experiment

In the [twelve-call bank](../23/Collision.md), insist on certain grade, with the sign read requested only afterwards. Take $h=256$ and keep the same section for signs. For each $F$ the purified output unit vectors $v_i$ indexed by the $h$ possible signs must sum to zero. Indeed their mean is in the zero coefficient sector as a function of $F$. A nonzero mean at one grade paired with that vector would give a point mass, since different grades have orthogonal outputs. Transitivity would force the full sector. This contradicts the missing 28-dimensional collision representation, whose coefficient block has dimension 784.

Conversely the regular simplex
$$
 u_i=\sqrt{h/(h-1)}\,(e_i-\mathbf 1/h)
$$
is available, tensored with the correct grade. Use the uniform superposition on all nonzero characters in [the preceding construction](../23/Price.md#every-proper-linear-sign-request-with-grade-costs-twelve) and Fourier transform. This needs $h-1$ signal dimensions conditional on the grade and a reference for the sign convention. Global sign of the unknown real device has already been quotiented.

**Universal minimax theorem.** In any experiment enforcing this zero sum and providing the simplex, the simplex is optimal for every permutation-closed family of delayed decisions under worst-case loss over labels and requests. Decisions can have any finite outcome alphabet. The adversary fixes the request without seeing private coins. The result holds separately with a quantum memory and with mandatory immediate classical reporting.

To prove this, form the mathematical vectors $(h!)^{-1/2}\bigoplus_\pi v_{\pi i}$. They have unit diagonal, constant off-diagonal and zero sum, hence the simplex Gram matrix. There is an isometry from the actual simplex onto their span. Measure the permutation flag and use the original strategy with relabelled request and output. This preserves every uniform guarantee. For immediate reporting, measure the flag and the original common measurement immediately. Pulling the effects back gives valid simplex measurements, without requiring a physical permutation of the unknown device. This is a comparison proof, with no factorial implementation needed for the following optima.

## All membership tests

Ask if the sign belongs to a later specified $k$-element set $S$, $0<k<h$. Put $l=h-k$. The optimal quantum worst-case **error** is
$$
 e_Q(k)=\frac{kl}{(h-1)(k^2+l^2)}.
$$
The simplex splits orthogonally into within-set differences, complement differences and the common line along $\sum_{i\in S}u_i$. Use the two difference spaces to answer correctly and give the line to the set with probability $l^2/(k^2+l^2)$. For a member the squared line overlap is $l/[k(h-1)]$, for a nonmember $k/[l(h-1)]$. This equalizes the two errors. Averaging uniformly inside each class cancels its line-to-difference cross terms. Hence any effect with line acceptance $a$ incurs at least $(1-a)l/[k(h-1)]$ on average among members and $ak/[l(h-1)]$ among nonmembers. Their maximum gives the lower bound. This proves the claim even against arbitrary interleaving and later collective measurement.

For $k=1$ the same lower bound already holds for **one fixed singleton**. Apply the square root of the accepting effect to $v_i=-\sum_{j\ne i}v_j$. At error $e$, the triangle inequality gives $\sqrt{1-e}\le(h-1)\sqrt e$. The simplex achieves equality for every later choice. Thus even one exact equality question costs thirteen calls. At twelve, the delayed quantum decision needs only the rank-one test on $u_i$ and classical thinning on acceptance. At $k=h/2$ the error agrees with the linear one-bit price $1/[2(h-1)]$, despite including all balanced nonlinear predicates.

## Immediate classical reporting

For **all delayed singleton tests** the optimal error of any single classical report is exactly
$$
 e_C=\frac1{2(h-1)}.
$$
Fix a grade. Pre-sample all randomized decoders conditional on the report. This produces a random subset of labels that would receive yes. It is a measurement with one outcome per subset. For each outcome, use uniform input purely to bound a worst-case guarantee. Let $p$ be posterior mass inside its subset and $m$ the subset size. Its contributions to the false-negative rate and to $(h-1)$ times the mean false-positive rate, conditional on this outcome, are $1-p$ and $m-p$. For $m=1$ the zero-sum identity after applying the square root of the effect and Cauchy–Schwarz force $p\le(h-1)/h$. Thus
$$
 (h-1)(1-p)+(m-p)\ge1
$$
for a singleton, for the empty set, and trivially for $m\ge2$. Average to get $2(h-1)e\ge1$. This bound allows arbitrary classical memory.

With probability $h/[2(h-1)]$, report one label by measuring the simplex in the original label basis. It is right with probability $(h-1)/h$ and each wrong label has probability $1/[h(h-1)]$. Otherwise report an unordered pair using effects $(e_i-e_j)(e_i-e_j)^*/h$ for $i<j$. These sum to the projector onto the zero-sum space, and the reported pair contains the input and a uniformly random other label. Accept exactly the reported labels. Both error rates equal the bound. There are 256 singleton and 32,640 pair reports, encodable in 16 bits besides grade.

At $h=256$ the sharp errors are **1/65,026 versus 1/510**. The immediate report loses a factor of $65026/510$. The [linear-menu theorem](Menus.md) therefore cannot extend to nonlinear predicates in general. The gap is conditional on stable coherent access, perfect grade, an unknown later question and permission to retain a quantum output. Neither the minimax device nor the proof prior supplies a physical reference or an occurrence law.

## Sharp dimension with unlimited classical side information

The singleton optimum requires **all $h-1$ coherent dimensions**, even if the apparatus may retain an arbitrarily large classical report. Here $h\ge3$. Count every register that can participate coherently in the answer, including any entangled side register. Thus for the original bank eight stored qubits suffice and seven fail, quite separately from query workspace.

Fix a grade. Decompose the memory instrument into branches (classical report and a Kraus index, which may also be revealed). Write $X$ for the matrix of unnormalized columns $x_i$ in one branch, indexed by the true label. Every branch has $\sum_i x_i=0$, as each comes by one linear map from the purified zero-sum family. Sum squared norms over branches to get one for each input. For general instrument outcomes use a scalar dominating measure, for instance the trace measure of the finite-input Choi matrix, and integrate the same argument. Restricting to the span of the $h$ input vectors makes that input finite.

At equality, for every singleton $i$ equality must hold in the Cauchy bound
$$
 1-e\le\sum_{\rm branches}\|A_i x_i\|^2
 \le(h-1)\sum_{\rm branches}\sum_{j\ne i}\|A_i x_j\|^2\le(h-1)^2 e
$$
where $A_i$ is the square root of the branch's yes effect. Thus almost everywhere $A_i x_j=-A_i x_i/(h-1)$ for every $j\ne i$. Put $a_i=\|A_i x_i\|^2$, $C=\sum_i a_i$ within a branch. Discard zero-$C$ branches for the inequality. For the $s$ active indices with $a_i>0$, stack the rows $(A_i x_i)^* A_i$ to form $Y$. Then
$$
 YX=\mathrm{diag}(a_i)\,W,\qquad
 W_i=\frac h{h-1}(e_i-\mathbf1/h)^*,\qquad \|Y\|_F^2\le C.
$$
Every proper subset of these rows is independent. If the available dimension is at most $h-2$, then $s\le h-2$.

The nuclear norm of the product is at most $\sqrt C\|X\|_F$ by trace duality and Cauchy–Schwarz. At fixed $C,s$ it is minimized by equal $a_i$ by convexity and permutation symmetry of the active rows together with their columns. The row Gram matrix of $W$ is $(h/(h-1))^2(I-\mathbf1\mathbf1^*/h)$. Consequently
$$
 \|X\|_F^2\ \ge\ C\left[\frac h{h-1}
 \left(1-\frac1{h(1+\sqrt{1-s/h})}\right)\right]^2.
$$
The bracket decreases with $s$. At $s=h-2$ it equals $1+\sqrt{2/h}/[(h-1)(1+\sqrt{2/h})]$. Its square strictly exceeds $1+1/(h-1)^2$, since $(2h-3)\sqrt{2/h}>1$. Summing gives $h>(1+1/(h-1)^2)h(1-e)=h$, impossible. Conversely the simplex fits in $h-1$ dimensions. This proves a sharp threshold for attaining the optimum. It leaves open the intermediate error curve for bounded memory.
