# Reversible capacity with an actual menu of continuations

This is a proposed answer to December 21, Entry 10, Opportunity B. The first formula is exact even at finite horizon. The second exchanges exact rank for the spectra of mixtures and still gives the optimal vanishing-error exponent. Neither needs stationarity, sharp observables, iid commands, or a finite-state hidden process.

## Operational contract

At horizon $T$ take a finite prefix tree $H$ of legal command strings of length at most $T$, including the root. At each node specify any finite menu of terminal requests $b$. Specify the required channels $F_{hb}$ from the same input $I$ of dimension $d$ to $O_b$. States have $d=1$. A measurement is a channel to a classical register, with arbitrary POVM allowed. For a classical output dephase the candidate decoder. A repeated request name binds the decoder across all its occurrences. Require half diamond error at most $e$ separately on every required pair (trace distance for states). One can instead use worst probability error for binary tests. All side information available to a decoder must be specified. A joint request needs a joint target.

A device has a fixed initial density matrix, or a CPTP encoding of the input, a single unitary per letter and one fixed terminal channel per request. Everything between preparation and stopping is closed. No disposal, outside history, external clock or fresh coins. Charge the whole persistent Hilbert dimension, including direct sums, workspace and controls. Allow design for the horizon. Preparation and terminal environments do not persist. The encoder can be restricted to an isometry by requiring one Kraus column, likewise for pure preparation. Controllers choose legal words, possibly deciding when to stop, and get no intermediate outcomes. A coherently retained record can be part of the target. Released intermediate outcomes, adaptive interventions on a quantum port, locality restrictions and one unchanging machine for infinite time require separate contracts.

A missing command imposes no target. If the device must announce legality or refuse, include those tests or transitions. If constraints apply only at some stops, retain all intermediate nodes. Shared future tests alone do not specify the dynamics. For example, on words of length at most two let the first bit be hidden by a constant output until the second bit, then return $\rho_i$ depending on the first bit $i$. For distinct mixed states the two first-step memories must be separated by at least $\Delta(\rho_0,\rho_1)-2e$ via a common suffix. Allow only 00 and 11 and two identical first-step memories now work, with a clock and two different second operations. Even the sharp classical case with incompatible menus need not define an equivalence relation.

## A. Exact positive-kernel optimization

Use inner products linear in the second argument. Write $u=(h,i,r)$ for a history, input basis label and Kraus label. It suffices to take $1\le r\le d^2|H|$. Form a positive semidefinite matrix $K$ on these indices. Minimize its rank subject to the following conditions.

1. $\sum_r K_{(\emptyset,i,r),(\emptyset,j,r)}=\delta_{ij}$.
2. $K_{(ha,i,r),(ka,j,s)}=K_{(h,i,r),(k,j,s)}$ whenever both extensions exist. This includes every pair of source depths and all columns.
3. For each $b$ there exists a PSD matrix $L^b$ on $(u,o)$ for $o$ an output basis label. Require
   $\sum_o L^b_{(u,o),(v,o)}=K_{uv}$
   and impose the error test against $F_{hb}$ wherever required on the linear map
   $$
   |i\rangle\langle j|\ \mapsto\
   \left[\sum_r L^b_{((h,j,r),p),((h,i,r),o)}\right]_{o,p}.
   $$
   For a POVM just split $K$ into positive parts summing to $K$, one per outcome, and take the corresponding diagonal contractions.

**The minimum is $D_T(e)$.** To see finiteness, log the history orthogonally alongside the input. For each command the defined partial injection extends to a permutation. Decode by history. Thus $D\le d|H|$ and a minimizing encoder needs at most $dD$ Kraus operators by Choi rank. In a device take Gram vectors $v_{hir}=U_h A_r|i\rangle$ for encoding Kraus operators $A_r$. Split a Stinespring isometry on these vectors by output coordinate to obtain $L$. This proves necessity.

Conversely realize $K$ in dimension rank $K$. At the root its columns are a TP Kraus family. For each letter map every enabled source vector to its child. Equality of the two Gram matrices preserves the norm of every linear combination, so the map is well defined and isometric, even with exact dependencies. Complete orthonormal bases on the complements to obtain one unitary. The coordinate vectors from $L$ assembled with their output basis give another Gram realization of $K$, hence a decoder isometry on the span. Tracing its environment gives precisely the displayed contraction. This proves sufficiency. No cross-history coherences were imposed on the target.

Thus exact, fixed-tolerance and time-dependent costs are determined by finite data. For algebraic input and tolerance, fixed-rank feasibility can even be decided by real quantifier elimination using minors and the finite-dimensional norm tests. The optimization can be very large and is generally nonconvex.

## B. A spectral rate formula

For feasible data and a unit input $\psi$ let
$\omega_{h,\psi}=\sum_r |v_{h,\psi,r}\rangle\langle v_{h,\psi,r}|$
where the vector is linear in $\psi$. Only $K$ is needed to compute any mixture spectrum, by the weighted Gram identity. For $0<\delta<1$ define $m_T(e,\delta)$ as follows.

* For every prior on pairs $(h,\psi)$ form the average of these states, including nodes with no terminal test.
* Take the smallest integer $m$ for which the sum of the largest $m$ eigenvalues is at least $1-\delta$ **for every prior**. Equivalently take the worst smooth support size. Finite mixtures suffice by convexity of the hull and finite dimension.
* Minimize that integer over A's feasible data, with no rank objective.

For mixed preparation or CPTP encoding we have
$$
 m_T(e,\delta)\le D_T(e),\qquad
 D_T(e+2\sqrt{2(T+1)\delta})\le 2(T+1)(T+2)m_T(e,\delta).
$$

**Proof.** The first inequality follows from A. For the second, the Ky Fan variational principle maximizes $\mathrm{Tr}(P\omega)$ over $0\le P\le 1,\ \mathrm{Tr}P\le m$. Compact convex minimax with the mixture hull gives a single such $P$ with expectation at least $1-\delta$ on every state. Its spectral projection $Q$ at and above $1/2$ has rank $w\le2m$ and tail at most $2\delta$ universally. This holds for entangled inputs by taking their reduced density matrices.

Use the witness from A only to design the following smaller closed machine. At level $t$ reserve a live copy of $W=\mathrm{ran}(Q)$ and $t+1$ failure copies. At preparation retain the projected component and send the rejected probability to a fixed state in failure copy zero by a TP channel. For a letter with witness unitary $U$, send a live vector $v$ into the next live copy and a new failure copy as
$$
 (Av,\sqrt{1-A^*A}\,v),\qquad A=QU|_W .
$$
Carry each old failure unchanged to its namesake at the next time. The sum over source levels below $T$ is isometric into the full direct sum and extends to one unitary for that letter. Total dimension is $w(T+1)(T+4)/2\le w(T+1)(T+2)$. At stopping pinch live versus failure, embed the live part into the witness and decode. On failure give any fixed output.

For rigor purify the input and encoding. The unnormalized live vector at time $t$ has the ideal sequence with $Q$ inserted initially and after each step. Telescoping contractions against the ideal prefixes bounds the vector difference by $(t+1)\sqrt{2\delta}$. Complete the live vector to a unit vector with a flagged purification of the failures. Its real overlap with the ideal vector is at least $1-(t+1)\sqrt{2\delta}$, which alone gives a weaker square-root estimate. For the stated estimate use the following sharper argument. In the ideal initial frame the live path is a product of orthogonal projections $Q_j$ on a unit vector $v$. Write $v_{-1}=v$, $v_j=Q_j v_{j-1}$ and $l=1-\|v_t\|^2$. Then
$$
 |1-\langle v,v_t\rangle|
 \le\sum_j\|(1-Q_j)v\|\cdot\|v_{j-1}-v_j\|
 \le\sqrt{2(t+1)\delta\,l}.
$$
Since $l\le2(1-\mathrm{Re}\langle v,v_t\rangle)$, pure-state trace distance is at most $2\sqrt{2(t+1)\delta}$ after flag completion. The terminal channels act identically on the two comparison states and cannot increase the distance. This includes a reference system and proves the bound.

With $\delta_T=(T+2)^{-3}$ the answer in bits per update is therefore
$$
 R_0=\inf_{e_T\to0^+}\limsup_{T\to\infty}
 \frac{\log_2 m_T(e_T,\delta_T)}T .
$$
Indeed the overhead is subexponential and the added error vanishes. No interchange of limits is needed. The same argument works whenever $T\delta_T\to0$. This is a regularized variational principle. It does not give a single-letter formula or an efficient general algorithm. The exact rank formula still applies when zero error is mandatory.

A useful lower certificate independent of spectra is to draw a distribution over legal histories at one depth, use a fixed input and call the resulting final memory $M$. In the chain rule for $I(H:M)$ read letters backwards. Given the true later string one can undo it unitarily, then append any experiment common to the remaining candidate prefixes. By data processing each conditional information term dominates the information about that letter in the resulting output. Different suffixes can choose different tests. No device has been given side information for free in the upper bound. This explains both the sharp path proof and the [delayed noisy example](Sectors.md).
