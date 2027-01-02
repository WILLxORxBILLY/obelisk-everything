# Testing one phase at a time with stationary qubits

**Physical necessity at every finite deadline.** Run a controller on the all-identity device and, along its actual transcript, track the [paired phase simulation](../phase-deadline/README.md#3-a-paired-simulation-with-a-uniform-affine-posterior). Every exact controller must reach **at least four distinct visible rays** in this simulation on almost every such run. This holds with any number of raw contacts, free operations, classical bits and paired blanks. If it never reaches four on identity paths, the worst cat infidelity at cap N is at least

$$\frac1{N^2+1}.$$

For example this gives $1/145$ at 12 and $1/1157$ at 34 for that restricted class. It is a bound on simultaneous uncertainty in a mathematical simulation. The identity device itself keeps a pure state on each refined path. The theorem allows the physical protocol to cross four rays. The unrestricted interval remains [12–34](../causal-reuse/README.md).

![The physical bound under the width hypothesis and the separate abstract price test](tests.png)

[Exact and numerical checks](replay.txt) · [Component proofs](Check.lean) · [Separate result on nonlinear padding](PADDING.md) · [Reproduction](HANDOFF.md) · [Ledger](LEDGER.md)

## A physical family extracts every single insertion

Use the stationary closed qubit, discrete operations and exact comparator interface of [27](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3c73af1df93dd9059a37dc08d7b0c58c6cca9f3b/new/correspondences/27/Theorem.md). Apply a comparator to two Bell preparations and correct by the report to test a known cat. This test also lower bounds half diamond error. Refine discards and keep classical flags. Pad to $N\ge1$ on isolated sharp blanks. Put a cut just after call N and before any remaining free suffix. An early termination can use a stored answer and an isolated output. A declared failure is a miss.

At fixed controller coins consider the orthogonal sum over transcripts of all unnormalized output vectors, projected on the miss space. For a phase string t write $V_t$ for this vector when reports project normally and each first occupation $h_j$ contributes $(-1)^{h_j t_j}$ with no other hidden action. This definition admits insertions even at forced positions. Include all free suffix flags. Norms below sum probabilities and are averaged over coins. Write $e_j$ for a singleton and $\epsilon$ for the largest miss probability on the following finite test set, with memory initially $|0\rangle$.

* Identity device.
* For each Nth root of unity z and each $\theta_l=(2l+1)\pi/(2N)$, $0\le l<2N$, use, in **both** sectors and at every visit,

$$M_{r,h}=\operatorname{diag}(1,z)
\begin{pmatrix}\cos\theta&-(-1)^h\sin\theta\\(-1)^h\sin\theta&\cos\theta\end{pmatrix}.$$

These are ordinary unitaries. The controller need never learn z or the angle. Let $F_z(\theta)$ be the corresponding miss vector including memory. Its trigonometric degree is at most N. Differentiating at zero gives a single transition from memory zero to one. Each remaining diagonal, including the one at that transition, contributes z. Thus

$$F'_z(0)=\sum_{j=1}^N z^{N-j+1} V_{e_j}\otimes |1\rangle.$$

Classical feedback causes no extra derivative since on a fixed record every operation is fixed. Using unnormalized kets avoids differentiation of conditional probabilities.

For completeness the finite trigonometric differentiation formula uses $w_l=(-1)^l/(4N\sin^2(\theta_l/2))$. If $S_k=\sum_l w_l e^{ik\theta_l}$, its second difference vanishes for $-N<k<N$ by the geometric sum after cancelling the sine square. Reflection gives $S_0=0$. Also $S_N=i\sum |w_l|=iN$. To see the last equality, take the logarithmic derivative twice of the sine product for $\sin(2Nx)$ with factors $\sin(x+l\pi/(2N))$ and put $x=\pi/(4N)$. The product holds up to a constant by factoring the difference of powers of exponentials. Therefore $S_k=ik$ throughout. This is the classical Riesz interpolation formula for the trigonometric Bernstein inequality.

Apply the formula to the vector, then the triangle inequality in the norm including coins. Average the squared result over z. The N exponents are distinct modulo N. We obtain

$$\boxed{\|V_0\|^2\le\epsilon,\qquad
\sum_j\|V_{e_j}\|^2\le N^2\epsilon.}$$

The test uses at most $1+2N^2$ stationary tuples. It works without estimating a small numerical derivative. In particular zero error on just this family forces exact delivery for every single simulated insertion, even on a transcript having zero probability at identity.

## Which identity transcripts must pay

On an identity transcript the sampled posterior always contains zero. Recall its update. At a forced raw report append zero. At a fair or splitting raw report condition on the report and append a fair phase. A free split only conditions. Measuring a Pauli on a fixed tableau is either fair on all surviving phases or a deterministic affine sign. Hence the posterior is uniform affine and every surviving fixed-phase ket has the same unnormalized norm as at zero. The common unsigned stabilizer tableau has affine signs. Quotienting by equal signs gives a uniform collection of $2^d$ mutually orthogonal visible rays. The posterior mixture is paired, since on an open report the phase average is exactly fine occupation measurement with the fine answer forgotten. A forced projection changes nothing. The [paired overlap bound](../phase-deadline/README.md) applies after any free suffix.

Identify the zero ray with the origin. Say a cut is covered if $d\le2$ and the sampled singletons present at that cut span its d ray directions. This includes d zero. Let q be the probability of a covered final cut on identity runs, including coins. Then

$$q\le (1+N^2)\epsilon.$$

Indeed fix a refined prefix with identity probability p and count the miss mass in the boxed expression on this prefix.

* At d one, choose the zero and one singleton representatives. By the paired half bound their two misses sum to at least p.
* At d two, choose zero and two independent singleton representatives. All four rays contribute at least $2p$ in sum. The omitted ray costs at most p. Again at least p is charged.
* At d zero the single remaining ray is pure paired. Zero costs at least $p/2$. Whether sampled or not, the insertion at N occurs after the last report projection, preserves its probability, and acts by a signed pair operator on that ray. It leaves another paired ray, so the last singleton costs at least $p/2$ as well. This is why the cut is before the free suffix.

Charges on different prefixes are orthogonal by the record flags. Summing gives the claim. On a zero-error identity path the final cut must therefore have at least eight rays or have lost the singleton spanning property.

## A necessary operation inside the controller

Starting at one ray, while there are at most two rays the singleton spanning property persists along the identity transcript. For a deterministic split the identity child retains the origin and loses the other ray. A fair projection maps each surviving ray to one ray, possibly identifying the two. A raw step may additionally translate the surviving set by its new Pauli. That new direction has the representative $e_j$ since zero survives. If the old direction persists its singleton has a surviving extension by zero. These observations prove the invariant and the claimed four-ray necessity. In particular at least two raw calls that are fair even at fixed phase are needed on each such exact identity path. A deterministic split followed by a fresh bit cannot increase d.

More precisely, if d never exceeds two and the spanning property is first lost, the old d must be two. An outcome must then split the two independent singleton representatives away from the origin together, keeping their sum. A nonsplitting operation just takes an affine image and possibly adds a new represented direction. A split keeping either basis vector still has a represented basis. Thus the controller must either pass through at least eight rays or perform a joint parity test of two independent directions in this sense. This conclusion concerns the induced sign functional on the sampled rays, with no assumption that the controller knows the representatives.

All statements concern finite discrete stabilizer controllers under the specified access law. The simulation can be tracked along a supplied transcript by binary tableau operations on the available modes and N phase variables, polynomial in those sizes and the transcript length. Enumerating all transcripts need not be efficient. A statistical implementation would additionally need repeated runs, preparation and measurement accuracy. The bound is an exact probability inequality.
