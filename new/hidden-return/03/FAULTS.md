# A. Sharp gates and receipts for a faulty dispatch

## A1. The clock, the unknown and the price

This extension of [Report 02](../02/REPORT-02.md) uses the attempted-guest clock of [entropy 17](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1267ab1fb5d67a372cd48b40bf315b8fb4088438/new/entropy-geometric-frontier-20261228/reciprocal/README.md) and its [run study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1267ab1fb5d67a372cd48b40bf315b8fb4088438/new/entropy-geometric-frontier-20261228/reciprocal/Runs.md). Hold a single active name fixed. Each visitor independently misses, matches and agrees, or matches and disagrees with probabilities $1-2q,q,q$ conditional on every live case. Thus $0\le q\le1/2$. A call occurs only on matched disagreement. It applies a fixed deterministic function $S$ of the live actuator state, even when the resulting sign is wrong. Other outcomes hold the whole actuator. Its visible sign is $(-1)^K$. The private phase and the sign together use at most $D$ states. Let $D\ge2$. A failure may advance the phase. Fresh matches at the ideal 294-name offer have $q=1/588$. Nothing in the register mandates this offer.

The separate external memory $A=(U,V)$ rotates every attempt by $R(u,v)=(v,u\oplus v)$. A **setting** is a binary cut $g$ of the four current labels, held fixed across its measurement dates. At tick $t$ fresh runs give the joint law of $(g(R^t A),K_t,J_t)$ for the selected receipt $J_t$. There is no trial join across settings or dates. The target is the **initial** $4\times2$ law of $(A,K)$, with both positive margins given. The price is the least $C$ bounding initial TV by $C$ times the largest snapshot TV. Ratios concern exact laws, with small perturbations allowed. A finite constant means stable recovery. Binary receipt cost counts the additional retained flag, with local inputs to that flag specified.

Three promises will be kept separate.

* In the **calibrated sign channel** the conditional actuator law given $K$ is the same for all $A$ and both compared preparations. The protocol can depend on the hidden sign and phase.
* In the **unknown machine** problem the device may vary between candidate explanations. Each explanation supplies an arbitrary joint starting distribution on $A$ and the device states. Measurements within it use the same initial law and device.
* In the **mixture** problem a preparation can also select a persistent device type, correlated with $A$. Only the number of states per component is bounded by $D$. This strengthens the adversary. Its device selector is a hidden resource, so a sharp norm for the mixture need not be sharp for a single machine.

The upcoming minimum setting counts hold for both unknown classes. The observer never learns the machine or its phase. For a known larger arbitrary finite apparatus with legal snapshots, the signed-polytope method of [Appendix 02 A1](../02/STABILITY.md) applies directly to the lifted state, including its nuisance directions.

<!-- page -->

## A2. How much does a receipt retain?

Fix a lag and write $H_k$ for the calibrated distribution of $(K_t,J_t)$ conditional on $K_0=k$. The **exact multiplier** of the original cut error on $g\circ R^t$ is $\eta_t=\operatorname{TV}(H_0,H_1)$. In each cut bin the two initial cell changes are opposite, so the output change is the one-cell difference times $H_1-H_0$. Sum absolute values over the two bins. This remains true for sign-dependent faults, where simply averaging the sign of a move parity need not give $\eta_t$.

**Theorem 03.1 · Sharp worst-case receipt costs at a fixed lag.** Write $\rho=1-2q$. For the calibrated sign channel the infimum over call maps and initial phases, with at least four states permitted, is as follows. The first row uses arbitrary starting phase probabilities.

| Retained receipt | Worst multiplier | Extra live bits needed for this guarantee |
|---|---:|---:|
| Nothing | $\max(0,2(1-q)^t-1)$ | 0 |
| Any success so far | $\rho^t$ | 1 |
| Any match so far | $\rho^t$ | 1 |
| Parity of **actual** sign changes | 1 | 1 |

The middle guarantees are optimal even relative to the entire success string or entire match string respectively. At $t=0$, $q=0$ or an equality of bounds, no bit is needed to attain a bound already obtained by doing nothing. Costs assume supplied events, known initialization and processing with no false receipts. An attempted-call parity can differ from the actual parity.

**Proof.** With probability $a=(1-q)^t$ there are no calls. Opposite input bits then remain opposite. The unmatched part of their mass is at least $2a-1$. Start armed with probability $z$ independently of the sign. The first call while armed flips and disarms permanently. The sign contrast is $1-2z(1-a)$. Choosing $z=\min(1,1/[2(1-a)])$ for $a<1$ attains the first bound. The minimizing preparation can vary with the lag.

On a string with no successes the sign never changed, since every actual flip on disagreement is a success. The all-miss event lies inside it and has probability $\rho^t$ for each sign. The two rows on that receipt bin have disjoint sign support, giving at least $\rho^t$. The all-miss receipt gives the same guarantee. A perfect pivot makes success equal match and destroys all sign information on the first match, even given the whole match string. Finally $K_0=K_t\oplus\bigoplus_{i<t}(K_i\oplus K_{i+1})$ regardless of the phase. At positive $q,t$ the perfect device has overlapping final signs from both starts. Zero extra bits cannot restore them pathwise. In the ideal subfamily, for a receipt depending only on miss, agreement and actual call categories, each category string permits both final signs. Hence a universal binary pathwise decoder on those strings must separate move parities, up to a global exchange of labels. This uniqueness need not extend to encoders with direct access to the old sign.

<!-- page -->

## A3. Unknown phase and short horizons

The no-match flag is stronger operationally than a guarantee proved only for a calibrated lift. In **any** preparation, the bin with no match is exactly the initial cut law scaled by $\rho^t$, because visitors are independent and the memory rotation is known. Actual move parity restores the initial sign on every path. These statements survive correlation of the hidden phase with $A$. A no-success bin can instead select a biased population. The calibrated proof alone cannot authorize its use as an unbiased copy.

For example, at $q=1/4$ one step without a receipt has a calibrated multiplier at least $1/2$. With an unknown initial phase, take the same four-state armed/spent map in both explanations. In one, start the sign fair independently of each past and always spent. In the other, give the sign favoured by any balanced past cut probability $2/3$ and arm only that sign. The favoured output probability is $(2/3)(3/4)=1/2$. Both margins agree and **every** unlogged one-step gate agrees. The hidden input differs. The passive example here uses the delayed snapshot alone.

**Theorem 03.2 · Sharp gate frontier with receipts.** Give each installed setting every lag $0,\ldots,H$. For the unknown or mixture problem the exact worst-case constants with the any-match flag are those below with $r=1/\rho$. With actual parity set $r=1$, including at $\rho=0$. Terms needing $r^j$ are unavailable for $H<j$ or zero flag transmission. An empty choice is infinite.

| Installed settings | Optimal constant |
|---:|---|
| 1 | $\max(r^2,(1+r+r^2)/2)$ |
| 2 | $\max(r,1+r/2)$ |
| 3 or 4 | $\min(3/2,r^2)$ |
| 5 or 6 | $\min(3/2,r)$ |
| 7 | $1$ |

**Proof.** The all-miss submeasure or recovered sign gives the respective weighted cuts, hence the upper bounds by [the moving-cut proof](../02/STABILITY.md). For the opposite inequalities restrict to a perfect pivot. The match flags carry no additional contrast on matched branches. With parity, after decoding the initial bit, the remaining parity is independent of that bit and of $A$. Thus the full reported laws have exactly the corresponding cut errors for this subfamily. This proves sharpness including all singleton menus. At $H\ge2$ actual parity lowers the unit-precision minimum to three. With a positive call probability the erased perfect device forces seven for unit precision. This is an information guarantee on installed instruments. It charges neither sample size nor a unit cost per distinct lag.

<!-- page -->

## A4. Unknown faults without receipts

Can unlimited delay replace the bit? Let $Z=U\oplus V$ in this appendix. Pulling back a single $U$ gate visits $U,V,Z$ in that order. A **resonance** is an integer $2\le l\le D$ and an $l$th root of unity $\omega$ with
$$\arg(1-q+q\omega)=\pi/3.$$

**Theorem 03.3 · Sharp unlogged installation count.** For arbitrary sufficiently long but finite calibration, the minimum for some finite uniform constant is

* one when $q<1/2$ and there is no resonance,
* two when $q<1/2$ and there is a resonance,
* three when $q=1/2$.

The count holds even against persistent mixtures. At zero call probability the rotation alone suffices. The first possible resonant rate as the state bound varies is $q_*=2\sqrt3-3$, attained with twelve states. In particular the ideal-offer rate is far below it.

**Proof of sufficiency.** Let $N_t$ count calls. It is binomial $(t,q)$ independent of the starting state. For any signed initial combination, the raw response after $n$ calls is a linear combination of sequences $b_n=(-1)^{K(S^n x)}$. Each becomes periodic after at most $D-1$ calls with period at most $D$. For shift $E$ the common annihilator is
$$p_D(E)=E^{D-1}\prod_{j=1}^{D}\Phi_j(E),\qquad d=\deg p_D,$$
where $\Phi_j$ is the cyclotomic polynomial. On this finite sequence space a dispatch advances by $B=(1-q)I+qE$. For $q<1/2$ this is invertible. The possible eigenvalues are $1-q$ and $1-q+q\omega$. For $q>0$ two distinct values with the same cube must have equal modulus, hence be conjugate on the circle (the centre has no partner). The open right half-plane forces their arguments to be $\pm\pi/3$.

If cubing is injective on these values, $B$ is a polynomial in $B^3$. For each nonzero eigenvalue the cube has nonzero derivative. Invert its Taylor expansion to the finite Jordan order and combine the local polynomials by the coprime remainder theorem. Thus $B^{-j}$ is also a polynomial in $B^3$ for $j=1,2$, of degree below $d$. The initial response follows by a fixed linear combination of the first $d$ samples in residue $j$ modulo three. For each pair cut use its own residue. Lag $3d-1$ suffices.

At resonance use two settings $U,V$. The missing pair $Z$ is then sampled at residues 1 and 2. Within each cube class there are at most two distinct roots. On a double class the rows $(\lambda,\bar\lambda)$ and $(\lambda^2,\bar\lambda^2)$ have determinant $|\lambda|^2(\bar\lambda-\lambda)\ne0$. These roots are simple. On the remaining classes one residue suffices as before. Combine the interpolation polynomials separately for each residue. All coefficients are finite and depend only on $D,q$. No recovery of the unknown machine is used.

<!-- page -->

## A5. A cancellation for all time

**Necessity.** At a resonance take the cyclic call map $i\mapsto i+1\bmod l$, with sign positive only at phase zero. Its sign function has a nonzero component at every nonconstant Fourier mode. Choose a real signed phase vector in the two conjugate modes so its response is proportional to
$$|\lambda|^t\sin((1-t)\pi/3).$$
This vanishes precisely at $t=1\bmod3$, yet is nonzero initially. The phase vector sums to zero. Tensor it with a zero-sum signed row on the four pasts orthogonal to the pullbacks at residues 0 and 2 but visible to the one at residue 1. This row exists for a moving pair or a moving singleton because the three pulled cuts are independent modulo constants. A fixed cut already fails on rank. By adding and subtracting small multiples of this product about the uniform joint law, both margins remain fixed. The whole observed gate law agrees at every lag, since its marginals and correlation agree. Thus no single setting suffices, even with the **same** actuator in the two explanations.

The circle of centre $1-q$ and radius $q$ first meets the ray at angle $\pi/3$ when $q/(1-q)=\sqrt3/2$. Its tangent point comes from $\omega=\exp(5\pi i/6)$, of order twelve. At $q=1/2$ the perfect two-state pivot loses all initial contrast in one tick. At least three instantaneous settings are then necessary by dimension, and three pairs suffice.

**Explicit witness.** Put $s=\sqrt3$, $q=2s-3$, $r=2-s$, $\theta=5\pi/6$, and $v_i=\cos(i\theta)+\sin(i\theta)/s$. On the twelve phases use the two laws
$$P_\pm(a,i)=1/48\ \pm\ (-1)^{V(a)}v_i/96.$$
They are positive, have uniform past and $P(K=0)=1/12$. Write $f_t$ for the propagated coordinate at phase zero when starting with $v$. Convolution gives $f_t=r^t\sin((1-t)\pi/3)/\sin(\pi/3)$. The initial table TV is $1/12$. A $U$ instrument always sees TV zero. A $V$ instrument at zero sees the full $1/12$. The [exact data](data/resonance.csv) use integer pairs for $3f_t$ and [Lean](proof/Retention.lean) proves the all-time zero progression assuming the derived second-order recurrence. This example admits no conclusion from a small nonzero singular value rounded to zero.

**Approaching the obstruction.** Keep these same initial laws and phase map. On any fixed finite horizon each formerly zero measurement is $O(|q-q_*|)$ by polynomial dependence. Thus the one-$U$ inverse norm diverges at least reciprocally as the rate approaches resonance through identifiable parameters. A first-order upper bound at a fixed sufficiently long horizon also holds. In the residue interpolation above the colliding simple nodes have separation proportional to $|q-q_*|$ because the argument derivative is $\sin\theta/|\lambda|^2$. All other distinct confluent nodes stay separated at the first resonance. Ordinary interpolation at the two nodes after removing the fixed multiplicities therefore costs at most a constant times the reciprocal separation. Thus the divergence has sharp reciprocal order.

<!-- page -->

## A6. Exact constants for the unknown mixture

At one moving pair gate, define $L_j$ as the least sum of absolute coefficients expressing the initial evaluation as a combination of available rows
$$ (1-q+qX)^t\bmod p_D(X),\qquad t\equiv j\bmod3.$$
Take infinity for an impossible expression. Use the row of the constant polynomial 1 as the target. Then the **exact** mixture constant for that gate is
$$\max\left\{L_0,L_1,L_2,\tfrac12(L_0+L_1+L_2)\right\}.$$

**Proof.** All real sequences satisfying the common annihilator lie in the span of available sign traces. An arbitrary periodic word of length at most $D$ is a linear combination of sign words on a cycle. An isolated impulse at index $i\le D-2$ is a difference of two sign traces on a chain of $i+2$ states ending at a fixed point. These span the periodic root spaces and the entire transient space. Reversing all sign labels gives the negative sequence, so linear combinations can be realized by signed mixtures of total mass zero. In particular the polynomial remainder rows give the full evaluation problem. The least coefficient norm is the largest initial value with all sampled absolute values at most one by finite linear programming duality, including the null-direction case.

For a pair cut $g$ measure the half-difference of the expected product of its sign and the current sign. Its magnitude is at most snapshot TV. With fixed margins, the three such initial components $x,y,z$ have table TV
$$\max(|x|,|y|,|z|,(|x|+|y|+|z|)/2)$$
by the four-entry inversion in Report 02. Thus the expression is an upper bound. To attain it choose a separate optimizing signed phase mixture for each character, tensor with that past character, and add. Orthogonality removes every cross term and leaves zero marginal changes at all times. Each snapshot TV equals the corresponding absolute measurement. Rescale about a common positive mixture to obtain probabilities, using a small portion of the available mass and filling any prescribed positive sign and past margins. This also proves optimality if the coefficients are not known to the decoder beforehand. A single-machine restriction can only reduce this upper bound.

At $D=2,q=1/4$, using the first three samples in each residue, the sharp constant is $16623/703$. [Exact interpolants](data/dictionary.csv) give the three coefficients per residue in this case and the corresponding lists through $D=5$. With the no-match receipt the same $U$ gate achieves 4 by lag two, and with actual parity it achieves $3/2$. For any other finite menu one may enumerate the finite actuator maps and binary sign labellings, stack their initial states into a single latent mixture table, and apply [the finite signed solver](../02/design.py). The linear constraints must include the known initial margins. The deterministic single-machine promise is a union of such component polytopes. For a fixed pair of components, intersect their product with the sign and largest-error cones. Test their vertices for the response inequality, including zero denominator. Maximizing over the finite pairs gives the exact finite-menu constant for that promise as well.
