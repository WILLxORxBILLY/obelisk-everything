# 05 · A ten-vertex separation at the critical tolerance

This example shows why the boundary in 02 cannot be filled in by continuity. It gives a noninteger exponential base with no external receipts, no visible intermediate state and no perfectly distinguishable pair of requested outputs.

## Theorem 6

Take vertices $u,v$ and eight vertices $(b,s,i)$ with bank $b\in\{0,1\}$, side $s\in\{L,R\}$ and position $i\in\{0,1\}$. Start at $u$. Use precisely the following partial commands.

| Command | Legal sources | Successor |
|---|---|---|
| $a_0,a_1$ | $u,v$ | $u,v$ respectively |
| $x$ | $u$ or $v$ | $(0,L,0)$ or $(0,R,0)$ respectively |
| $c_j$ | all eight lower vertices | $(b,s,j)$ |
| $g_{hj}$ | all $(b,L,0)$ and $(b,R,1)$ | $(h,s,j)$ |

There is one terminal question, required only on $(0,L,i)$ with answer $A$ and $(1,R,i)$ with answer $B$. Use the pure qubits $|0\rangle$ and $|+\rangle$ as density matrices, so their squared overlap is $1/2$ and their trace distance is $\gamma=1/\sqrt2$. More generally any two targets with disjoint support **intersection** suffice for the exact bound. Their subspaces need not be orthogonal.

Then
$$
 D_Q(T,0),D_C(T,0)=\Theta((4/3)^T).
$$
At every fixed $0<e<\gamma/2$ both dimensions are unbounded but subexponential, and vanishing error is attainable at rate zero. For $e\ge\gamma/2$ one state suffices. Deterministic starts in the classical model cost $\Theta((4/3)^T)$ for **every** $e<\gamma/2$.

## Necessity by intersections

Let $H_t(q)$ be the span of supports of all histories at $q$ through time $t$. These are subspaces of the same physical memory, increasing with $t$. A letter maps each enabled subspace isometrically inside the appropriate next subspace. For classical mixed states use the diagonal embedding. In a dilation of the terminal channel all vectors in a demanded subspace lie in the required output support tensored with the environment. This follows by zero expectation of the complementary projection on every generating state. Hence any demanded $A$ subspace has zero intersection with any demanded $B$ subspace. The same directness holds for deterministic point registers below $\gamma/2$ by disjoint error balls.

Define
$$
 V_{bi}=H_t(b,L,i)\cap H_t(b,R,i),\quad
 W_b=V_{b0}\cap V_{b1},\quad
 d_b=\min_i\dim V_{bi},\qquad
 s_t=d_0+d_1,\qquad w_t=\dim W_0+\dim W_1.
$$
There need be no physical history labelled by both sides. The subspaces record what a fixed linear update is forced to do on their intersection. For each $c_j$ the image of $V_{b0}+V_{b1}$ lies in the next $V_{bj}$. Also $W_0\cap W_1=0$ by the terminal distinction. Each gate $g_{hj}$ sends **both** $W_b$ into the next $V_{hj}$ because its two legal sides occur at complementary positions. Consequently
$$
 s_{t+1}\ge 2s_t-w_t,\qquad s_{t+1}\ge 2w_t,
 \qquad 3s_{t+1}\ge4s_t .
$$
The last step uses twice the first inequality plus the second. It captures a constraint lost by treating the two exits independently.

To start the recurrence let $r_t=\dim(H_t(u)+H_t(v))$ and $z_t=\dim(H_t(u)\cap H_t(v))$. Then $r_0\ge1$ and $r_{t+1}+z_{t+1}\ge2r_t$ by the two upper resets. The letter $x$ sends the intersection into $V_{00}$ one step later. Either lower reset sends that space into its selected position, so $s_{t+2}\ge z_t$. For $n=T-2$ and $\lambda=4/3$,
$$
 1\le2^{-n}r_n+\sum_{t=1}^n2^{-t}z_t
 \le D_T 2^{-n}+s_T\lambda^{-n}\sum_{t=1}^n(\lambda/2)^t
 \le D_T(2^{-n}+2\lambda^{-n}).
$$
Here $s_T\le D_T$ since $V_{0i},V_{1j}$ have zero intersection for any positions. This also handles horizon-dependent machines that delay the first shared direction.

## Matching exact allocation

Use separate counted time levels, $k_0=1$, $k_{t+1}=\lceil 4k_t/3\rceil$. One slot carries both upper vertices. In each bank allocate $2k_t$ slots carrying all four obligations of that bank and $k_t$ slots per position carrying both sides of that position. Use two more pools, one per side, carrying every vertex of that side in both banks, of width $l_0=1$, $l_{t+1}=l_t+2k_t$. Each profile has a single consistent terminal answer.

* Upper resets stay in the upper slot. The exit $x$ maps that slot to one carrying both sides of position zero in bank zero.
* A lower reset sends the $4k_t$ bank slots injectively into the $3k_{t+1}$ slots of that bank covering the chosen position. Side pools stay within their own pools.
* For each gate the $4k_t$ all-position slots over both banks map into the $3k_{t+1}$ slots covering the target bank and position. Single-position slots have only one enabled side for that gate. Each side pool therefore needs $l_t+2k_t$ slots, including the continuing pool.

For a given letter use disjoint target slots as indicated, completing the unused parts to a permutation across levels. This is a single deterministic register. Both widths and the sum over all levels are $O((4/3)^T)$ by geometric growth and the bounded rounding increment. Seed entropy is zero.

## Why the rate disappears above zero

Write $P_{bi}=\{(b,L,i),(b,R,i)\}$ and $B_b=P_{b0}\cup P_{b1}$. In the saturation algorithm the upper fold adds the two-element upper profile, $x$ produces $P_{00}$, and lower resets fold positions of each synchronized bank to $B_b$. From $B_b$ a gate can take the synchronized pair to either bank. But **from a synchronized single-position pair** a gate drops one side. Ordinary images from a pair therefore cannot regain an all-position bank. A singleton on a side, or any subset confined to one side, stays on that side. The only other possible multimember profiles needed by the closure are subsets confined to one bank or one side. More explicitly, a single-bank full profile has no internal return from a proper image, a positional pair has internal moves only by resets at fixed bank, and a component confined to one side can only add obligations on that side. None of these folds mixes the conflicting requests. Thus $e_{\rm rec}=0$.

The bounded threshold is exactly $\gamma/2$ by the deterministic lower bound and the equivalence of bounded transport to a deterministic finite register in Report 04. Apply 02 for the remaining assertions. In particular the two limits
$$
 \lim_{e\downarrow0}\limsup_T T^{-1}\log_2 D_Q(T,e)=0,\qquad
 \lim_T T^{-1}\log_2 D_Q(T,0)=\log_2(4/3)
$$
are different. The same holds for mixed classical memory. Chapter 07 identifies the sharp intermediate order at fixed interior tolerance.

## A family of exact bases without sharp answers

Use $k\ge2$ banks, still two sides and two positions. Include gates to every bank and position. For each bank $b$ introduce a terminal name $r_b$. On the left at bank $b$ require $A$ for $r_b$. On the right at **every other** bank require $B$ for that same name. All unmentioned tests are promises. These are alternative single terminal questions. Each whole bank and each whole side is compatible, and the saturation argument is unchanged. Even the same two nonorthogonal pure states suffice.

For each $b$, the dilation for $r_b$ puts $V_{bi}$ in the $A$ support and the entire sum of the other banks' $V_{cj}$ in the $B$ support. Thus the selected subspaces from distinct banks form a direct sum, not just pairwise trivial intersections. Sum $s_t,w_t$ over all banks. Then
$$
 s_{t+1}\ge 2s_t-w_t,\qquad s_{t+1}\ge k w_t,
 \qquad s_{t+1}\ge \lambda_k s_t,\qquad \lambda_k=\frac{2k}{k+1}.
$$
The upper-vertex argument still applies because $\lambda_k<2$. For the matching allocation put $n_0=1$, $n_{t+1}=\lceil\lambda_k n_t\rceil$. Use $2n_t$ full slots and $(k-1)n_t$ per position per bank. Both a reset in one bank and a gate merging all full slots require $2kn_t$ target slots, covered by $(k+1)n_{t+1}$. Each side pool increases by $k(k-1)n_t$. This proves the exact order $\Theta(\lambda_k^T)$ in both models, with zero-error replies, zero classical seed entropy and zero vanishing-error rate. For two banks just one of the two tests already suffices, as proved above.

To slow any example, replace each transition by a fixed length-$m$ path whose first $m-1$ commands are forced common ticks and whose last command is the original command. Require the original responses only at completed phases. Restricting a device to the macro commands gives the lower bound. A phase cycle and the old permutations at the last phase attain the upper order, with fixed overhead. Hence all bases $(2k/(k+1))^{1/m}$ occur.
