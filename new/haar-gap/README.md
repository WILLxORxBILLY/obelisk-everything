# From a phase obstruction to a Haar-average error bound

For the closed stationary hidden qubit and discrete free operations of [the deadline proof](../phase-deadline/README.md), start the memory maximally mixed. Draw the four independent Haar U(2) matrices **once**, and keep them fixed. Every controller delivering by the indicated cap has at least the following **average** cat infidelity, including arbitrary independent controller coins.

| Cap | Earlier worst-case floor | New average floor | Decimal |
|---:|---:|---:|---:|
|10|$2^{-62}$|$1/463856467968$|$2.16\cdot10^{-12}$|
|11|$2^{-68}$|$1/7421703487488$|$1.35\cdot10^{-13}$|

The same bounds apply to average half diamond error of coherent comparison using the two paired Bell inputs, public correction and a cat test. They imply worst-case bounds for some fixed tuple, also for some pure initial memory by convexity. A declared failure counts as a miss. This is a lower bound on unavoidable error, with no assumption that actual hardware is Haar distributed.

![Haar denominators and error floors](bounds.png)

[Component proofs](Haar.lean) · [Checks](replay.txt) · [Reproduce](HANDOFF.md) · [Ledger](LEDGER.md)

## 1. A weighted simulation

Use the games proved at [ten](../phase-deadline/README.md) and [eleven](../phase-lift/PROOF.md). Pad to N on isolated blanks. Fix the classical coins. Index each complete refined transcript and forbidden stabilizer bra separately by b. Its history amplitudes are $b_h=c_b u_h$ where $u$ is supported on an affine set and has fourth-root entries there. Ignore identically zero vectors. Call an index active if its **formal memory polynomial** $P_b$ is nonzero, independent of its value on any device. At certified good phases all forbidden contributions must be active, by applying the game's implication only to the indices that are polynomial identities. This argument permits inaccurate protocols.

On a realized simulated path let m count open raw steps. Weight a terminal miss on an active index by $2^m$. At a winning state with a surviving phases and n calls used, conditional expected weighted loss, counting only **future** powers of two, is at least

$$\frac{1}{2a\,2^{N-n}}.$$

At the terminal this is strict majority and the paired overlap bound. At a free split the chosen half has probability one half and half the size. For a nonpartitioning free step keep all outcomes. A forced raw report has probability one and preserves size. An open raw step can cost a factor two in probability and a factor two in size, but also multiplies weight by two. This induction follows selected winning outcomes, using any actual shared functional when required. At the first raw step **both** report labels win by sector symmetry. A forced opening also spends no factor. Hence the unconditional weighted loss is at least $2^{-N}$ for $N\ge1$.

For one b the factor $2^m$ exactly cancels the sampling probability of the m fictitious bits. The unnormalized amplitude at phase t is $L_t(b)=\sum_h(-1)^{h\cdot t}b_h$, with all measurement factors included. The open positions depend on the transcript and the conditional mixture, never on an unreported sample. Chosen t are a subset of the full cube. Thus with $S_b=|\mathrm{supp}\,u|$,

$$2^{-N}\le\sum_{b\ \mathrm{active}}\sum_t |L_t(b)|^2
=2^N\sum_{b\ \mathrm{active}} S_b |c_b|^2.$$

The final equality is unnormalized Walsh Parseval. This removes a full exponential loss from the earlier calculation. No union bound over leaves or over coins is needed.

## 2. Denominator of an integral qubit word

Let P be any nonzero sum of ordered matrix products with Gaussian integer coefficients, length N, in four variables. Split it by multidegree. Distinct pieces are orthogonal in Haar expectation by the independent scalar phases. Take a nonzero piece F, and order the four degrees as $a\le b\le c\le d$. Write $L(j)=\operatorname{lcm}(1,\ldots,j+1)$. Then

$$\mathbb E\,\tfrac12\|F\|_F^2\ \in\ \frac{1}{2L(a)L(b)L(c)}\mathbb Z_{>0}.$$

Here are details of the integration.

* Simultaneously conjugate to diagonalize the degree-d variable. Products transform by conjugation and the norm is invariant. Conditional on that matrix the other three matrices are still independent Haar. For randomly ordered eigenangles the density against two independent uniform angles is $1-\cos(\theta_1-\theta_2)$. Indeed U(2) Haar is a uniform scalar times a uniform unit quaternion. Writing its real coordinate as $\cos t$ gives density $2\sin^2 t/\pi$ on $[0,\pi]$ by the sphere area element. The eigenangles are the scalar phase plus and minus t, giving the claimed difference law. This integration costs at most a denominator two. The averaged squared norms of the two columns agree by simultaneous coordinate swap and eigenvalue exchange. One column therefore suffices, absorbing the half in the formula.
* Each remaining Haar matrix is a uniform scalar times $\left(\begin{smallmatrix}z&w\\-\bar w&\bar z\end{smallmatrix}\right)$ with $(z,w)$ uniform on the complex unit sphere. The phases are independent uniform and $t=|z|^2$ is uniform on $[0,1]$, for instance by normalizing two independent complex Gaussian entries. In a squared degree-j term only balanced exponents survive. The radial integrals are $\int_0^1 t^k(1-t)^{j-k}\,dt$. Expansion in powers of t shows their denominators divide $L(j)$. Multiplication over the three variables and reality give the stated denominator.
* A nonzero holomorphic matrix polynomial cannot vanish on every unitary tuple. Fix the left and right singular vector frames of any tuple and vary the diagonal entries on circles. Polynomial uniqueness in each diagonal entry implies vanishing on arbitrary singular values if the unitary restriction vanishes. Haar has full support, so the expectation is strictly positive.

Consequently $D_N=\max_{a+b+c+d=N,\ a\le b\le c\le d}2L(a)L(b)L(c)$ suffices for a **lower bound** $1/D_N$ on normalized active words. No common divisor assertion for a sum of pieces is needed. The maxima at ten and eleven are 864 and 1728, attained by degree patterns (2,2,3,3) and (2,3,3,3). The integrated floor can be much smaller than the actual expectation.

## 3. Recover physical error

If $S_b<2^N$, affinity gives $S_b\le2^{N-1}$. If the support is full, the all-zero history is the sole word in its multidegree for that report. Its unitary product contributes one to normalized Haar error. Since $D_N\ge2$, either case gives

$$\mathbb E\,\tfrac12\|P_b\|_F^2
\ge \frac{S_b|c_b|^2}{2^{N-1}D_N}.$$

Sum over active b and average over coins. The resulting floor is $2^{1-3N}/D_N$. Only the obstruction game depends on the deadline-specific identity table. The denominator calculation alone never certifies a deadline.

## 4. Extension at exactly half

There is a stronger terminal test compatible with the same bound. Stop immediately after the last raw step, before all final free reads. Allow all possible inserted Pauli phases, including at forced positions. Their surviving set B is affine, the normalized visible pure kets have one unsigned tableau with affine signs, and all nonzero unnormalized norms are equal. These are the enlarged simulation facts of [the lift](../phase-lift/PROOF.md). Any two surviving kets are parallel or orthogonal. For any parallel pair their XOR difference translates every point of B to a parallel ket by affine transport of the generator signs.

Represent the remaining trace-preserving free procedure by an isometry keeping all refined records. Project onto just the **polynomial-identity forbidden** coordinates. Write $p_x$ for squared projected norm on a normalized ket at x and use zero on impossible x. Within each signed phase class the projected vectors agree coordinatewise up to sign, since the history equations apply to each such coordinate. In fact their signs agree up to one common sign when the class uses the row-evaluation convention of the lift. Equality of squared norms alone would be insufficient.

Suppose exactly half of A are already good. If total active forbidden probability summed over A is less than one half, then $\sum_{x\in A} p_x>(|A|-1)/2$ by paired overlap. Each of the uncertified half must have $p_x>1/2$, since all good points have zero. For any such x every member y of its class is alive and parallel to x. Otherwise two orthogonal isometric images have identical projections up to sign of squared norm greater than one half. Bessel's inequality on the common unit projection forbids this.

Close the uncertified half under translations generated by differences of these class mates, adjoining the differences of every class reached. All reached points must still have $p_x>1/2$. Reaching zero or a class meeting a dead point is a contradiction. In this case the total active forbidden probability is at least one half after all, exactly what section 1 needs. This test also handles adaptive suffixes. It never assumes that the final controller chooses a common Clifford circuit across different free outcomes.
