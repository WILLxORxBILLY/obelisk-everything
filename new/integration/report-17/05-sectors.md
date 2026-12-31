# 05 · One channel, two kinds of side information

These tests concern a channel at a specified cut, with a terminal environment allowed. They can be used as constraints or obstructions in [Theorem 17.3](03-composition.md). A channel with a discarded environment cannot just be iterated as a closed unitary.

## Theorem 17.7 · How distinguishable must a program be?

Use the six signed axes in [Entropy 31](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc487104/new/entropy-geometric-frontier-20261228/sync/Recovery.md). Set $\tau=(I\pm t\sigma_a)/2$, $a=X,Y,Z$, $0<t\le1$, and $\rho^p=p\tau\oplus(1-p)\tau^\top$. The target is $\rho^q$ for the same signed axis, with a single physical channel. The information equality in that work holds even when the sector weights disagree. The operational mismatch is real. [Observer 39 §5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/abd3a7d3/new/observer-composition/REPORT-39.md) gives the error for arbitrary odd opposite Clifford blocks and unequal radii. Here is an independent short derivation for three equal axes, followed by a program threshold.

**No program.** The least worst-case half trace distance is $t|p-q|/3$. Exchange the two blocks and relabel the signs on $Y$ if needed so $p\ge q$, and write $\delta=p-q$. Pinch the blocks and average the proposed channel under proper signed permutations of the axes, acting by $U\oplus\bar U$ on both ends. This is a proof of a lower bound by symmetry and convexity, not extra hardware. The scalar part of each transition is independent of the axis. Axis sign flips and permutations force the linear map on Bloch coordinates, in the respective charts, to be scalar. A normalized same-sector transition has slope at most one. A crossed transition is transpose followed by isotropic shrinkage with slope at most $1/3$. Indeed its Choi matrix is $s\,\mathrm{Swap}+(1-s)I/2$, positive on the antisymmetric vector only if $s\le1/3$. Equality is completely positive.

Write $h,g$ for actual masses transferred from first to second and back. First output mass is $w=p-h+g$ and its error is $x=w-q$. The second block has signed signal coefficient at most
$$
 1-p-g+h/3\le1-p+(p-w)/3 .
$$
Its deficit relative to $1-q$ is at least $(2\delta+x)/3$. The first block trace and the second block axial test lower-bound half trace distance by
$$
 \tfrac12\bigl(|x|+t(2\delta+x)/3\bigr)\ \ge\ t\delta/3 .
$$
Move just $\delta$ of the first mass via the slope-$1/3$ channel and leave all remaining mass intact. This one instrument attains the bound. In the $3/4$ to $1/2$ example the answer is $t/12$. Exact reconstruction on each pair of axes separately does not remove this joint loss.

**Paid program.** Give one extra input state $\pi_0$ on the $X,Z$ tasks and $\pi_1$ on the $Y$ tasks, independent of sign and sector. No other label is delivered. When $p>q$ exact conversion is possible iff there is an unambiguous measurement on this program with conditional success at least
$$
                          \lambda=(p-q)/p
$$
on **both** classes. Unambiguous means responses 0,1,? with no wrong declaration. This is a semidefinite test even for mixed programs. For $q>p$ replace the denominator by $1-p$. At equal weights ignore the program.

To prove necessity, by linear extrapolation from the signed inputs, a correct channel also converts the corresponding pure axial endpoints ($t=1$). In either output block those endpoints have rank at most one. For each spectral component of the program and each input sector of positive mass, every Kraus contribution to that output block must land on the indicated target ray, or vanish. Look only at first-to-second transfers. On the $X,Z$ program the induced Kraus matrices are scalar multiples of identity, since they preserve both real eigenbases. On the $Y$ program they exchange the two $Y$ eigenlines, hence have zero trace. This is Hilbert–Schmidt orthogonality of the two allowed **transfer spaces**. It does not require measuring the program at the actual service cut.

Turn the proposed device into a test of its program by supplying half of a maximally entangled qubit entirely in the first sector. On a transfer, projection onto its original maximally entangled ray versus its orthogonal complement identifies the class without error by the preceding matrix condition. Otherwise reply ?. The success in each class is the transfer probability on the maximally mixed first block. Averaging the two original signs, at least $\delta$ of the total mass must come from that block, so each success is at least $\lambda$. This auxiliary experiment defines a POVM on the program alone by partial evaluation. It supplies no entanglement to the original experiment.

Conversely thin the two conclusive outcomes separately to probability exactly $\lambda$ in their respective classes. On a first-block input and a conclusive result, send to the second by identity for class zero and conjugation by $Z$ for class one. Both act as the desired transpose on their assigned axes. Otherwise leave the input alone. The program is consumed. No free controller remembers the class.

For pure program states of absolute overlap $c$, feasibility is exactly
$$
                       c\le1-\lambda .
$$
Only inconclusive components can overlap in an isometric measurement dilation, giving the bound by Cauchy–Schwarz. Conversely use orthogonal conclusive flags of squared length $\lambda$ and a separate inconclusive pair with norms $\sqrt{1-\lambda}$ and original inner product. Equality of Gram matrices implements the instrument. At $\lambda=1$ the inconclusive pair vanishes. Thus the $3/4$ to $1/2$ example permits overlap **$2/3$**. Two dimensions are necessary and sufficient for a freely prepared pure program, even though no perfect program readout is required. Two faithful mixed programs on the same support never suffice for $\delta>0$. A distinction between the two classes must actually reach the device. This conclusion does not release a class receipt or return the program.

## Theorem 17.8 · An exterior sector and a paid coherent register

[Papers, Exterior](https://github.com/WILLxORxBILLY/obelisk-everything/blob/05672c925a/new/correspondences/01/Exterior.md) analyzes a channel of the form
$$
 \mathcal T(X)=\sum_{s=1}^k\operatorname{tr}(P_sX)\rho_s
$$
with distinguishable orthogonal sectors and fixed conditional states. The reduction to a classical wire must hold on the specified matrix units if there is a reference. Agreement just on a list of preparations does not prove it. Under that channel hypothesis even with a parallel register one may measure the sector and discard its fixed conditional state, or prepare that state again. There is no additional accessible coherence in the sector output. Four sectors alone permit at most $1/4$ success on sixteen uniform names, attained for controllable balanced groups. This does not assert that sixteen independent source names exist in a particular physical installation.

**Exact direct-sum service.** A sender handles an unknown state in any block $H_i$ of dimension $r_i$, possibly entangled with a reference, and must return the label and state. There are no inter-block coherences in this demand. In addition to the sector channel allow one noiseless quantum register of dimension $d$ and no prior shared entanglement or other communication. Suppose the sender can choose any one allowed sector in a nonempty list $S_i$ independently per block, with arbitrary encoding of the register. Then
$$
             d_{\min}=\min_{s_i\in S_i}\max_s\sum_{i:s_i=s}r_i .
$$
A missing list is infeasible. For each possible sector the received supports from different blocks must be orthogonal by sharp label recovery. For any active $i,s$, let $A$ range over encoding Kraus matrices to that sector and $B$ over the decoder Kraus matrices including the label. The sum over sectors and products implements an isometric identity into output block $i$. Its Choi matrix has rank one. Every $BA$ must be proportional to that isometry. At least one product is nonzero in an active sector by trace preservation of the decoder, hence its $A$ has rank $r_i$. Thus every sector actually used by a block must carry its full size. Assign each block to just one used sector to obtain the lower bound. The upper bound packs orthogonal isometric images according to a minimizing assignment and decodes on those subspaces.

If the sector probabilities are prescribed independently of the payload and the register can be placed conditionally, sum over **all** active blocks in each sector. If the probabilities vary with the unknown state inside one quantum block, exact restoration is impossible, since the same Kraus argument forces every sector probability there to be constant. When the actual access is more restricted than conditional placement the load remains a necessary test. For classical distinguishable values routable separately, use unit items per value. For a compulsory common sector for a whole classical group use its entire group size. These are distinct access promises.

Consequently four freely writable sectors plus a four-dimensional register suffice and are necessary for sixteen sharp names. Four equal rank-four blocks with known sector allocation also fit, preserving correlations inside each block. A single coherent sixteen-dimensional input requires $d=16$. Coherences between sector labels cannot be substituted by knowing their probabilities.

**Quantitative obstruction.** For a single full block of size $D$ the entanglement fidelity on the maximally mixed input satisfies
$$
 F_e\le \min\{1,d/D,kd^2/D^2\}.
$$
Indeed $D^2 F_e=\sum_{s,A,B}|\operatorname{tr}BA|^2$. Each product has rank at most $d$, so the sum is at most $d\sum\|BA\|_2^2=dD$ with Hilbert–Schmidt norm. For a fixed sector the sum is the trace product of the unnormalized Choi matrices of the adjoint encoder and the decoder (vectorize $A^*$ and $B$). The former has partial trace over its $d$ input coordinates bounded by $I_D$. Each unit eigenvector has a reduced eigenvalue at least $1/d$ by Schmidt rank, so every eigenvalue of the former matrix is at most $d$. The decoder matrix has trace $d$. Summation proves the second bound.

For $d\mid D$ with freely writable sectors the smaller bound is attained. Send $\min(k,D/d)$ distinct $d$-blocks by isometries with distinct sectors, decode into the same blocks and send any remaining part to a fixed already used block. The remaining Kraus products have zero trace. For $m=D/d\le k$ even the optimal **half diamond distance** to identity is exactly $1-1/m$. The maximally entangled test gives the lower bound. Block dephasing equals a uniform mixture of the $m$ powers of a diagonal block phase, including identity, giving the reverse bound. At $D=16,k=d=4$ this loss is **$3/4$**, even though the name service is perfect. This sharp example uses controllable sectors. Absence of a lawful preparation or independent access to the extra register can only tighten the converse.

The two cuts require different access. The first demands a sufficient *probability of conclusive control* for the part that changes chirality. The second demands a full reversible image in *each* active sector. Both are consequences of evaluating one common channel on the required joint inputs. Neither licenses using hidden sector labels as additional free memory in the clock or the walk.
