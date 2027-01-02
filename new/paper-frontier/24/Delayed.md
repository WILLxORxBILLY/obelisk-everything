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
