# What composes from the public record to the signed cube

[Session-by-session reconciliation](Lineage.md) · [New proof](Cover.md) · [Lean](Compose.lean) · [Verification](verification.txt) · [Vector figure](figure.svg)

The public-record study and the signed-cube problem share a question about preserving many future tests in one instrument. They diverge at the readback requirement. Keeping that distinction gives two consistent chains of results. Joining the shell estimates yields a stronger finite separation and a tighter quantitative comparison with uniform weights.

![Operator and vector certificates](figure.png)

## 1. What the record forced

### The public-record chain

With exact private readback on even binary inputs, a physical register with $2^s$ levels holds at most $2^s$ distinguishable inputs on any refined branch. For a stabilizer branch, the affine direction space partitions the pair requests into cliques. Averaging the resulting coset weight histograms under the specified public law yields the [finite LP](../../../../../../../../../../../../../../../../../../../../../../../../../../../../../../README.md). Its score is an unconditional instrument score. A conditional branch can have much higher contrast.

At eight positions and 20% BSC crossover the [six-size replay](rational.txt) reproduces the exact unlimited stabilizer optimum $13148/78125=0.1682944$. The original 90% neighbor rule gives about 23.799974%. The [91% rule with rational amplitudes](../../../../../../../../../../../../../../../../../../../../../../../../../../../../../../lean-ceiling/README.md) gives about 23.807681% and proves a strict lower bound of 23.80078% in Lean. These are different encoders. Neither lower bound is an optimum claim. The [dimension argument](../../../../../../../../../../../../../../../../../../../../../../../../../../../../../../obelisk-ceiling-reduction/README.md) limits at most two qubits to $3/28$ at eight charges, while a different two-charge problem already admits a one-qubit advantage. Register size counts retained qubits, not magic-state consumption.

For fixed $0<\epsilon<1/2$ and enough storage the stabilizer and unrestricted limits are $4\epsilon^2$ and $4\epsilon(1-\epsilon)$. The iterated contrast ratio is $(1-\epsilon)/\epsilon$. For joint limits the finite-size qualifications in [the LP study](../../../../../../../../../../../../../../../../../../../../../../../../../../../../../../README.md) matter. This does not answer Zamora's question in the different random-access experiment. At fixed memory the separate ratio $(2^s-1)/\binom{s+1}{2}$ uses $n=2^s$ without the noisy publication constraint.

For a binary-input symmetric memoryless channel let $T$ be the posterior error under uniform input, $S=H_2(T)$ and $F(u)=2\sqrt{H_2^{-1}(u)(1-H_2^{-1}(u))}$. The unrestricted exact-readback limit at weight $d$ is $(\mathbb E F(\min(S,c)))^d$ with $\mathbb E\min(S,c)=\min(R,\mathbb E S)$. The level is inside the expectation. Publication is free through $R=\mathrm{ess\,inf}\,S$ and compounds strictly between that point and $\mathbb E S$. The stabilizer version is $\min(R,2\mathbb E T)^d$. The full-channel result is a written theorem. It does not apply to arbitrary correlated public outputs.

### The transition to the cocycle problem

Zero retained qubits and exact readback give zero interference. The [cocycle comparison](../../../../../../../../../../../../../../../../../../../../../../../../../../../../../../obelisk-ceiling-reduction/README.md) instead allows fixed basis failure $0<\delta\le1$, arbitrary storage measurements, private classical flags, Hermitian complex lifts and a fixed BSC. For a fixed even shell weight $d$,
$$
 \delta[2\sqrt{\epsilon(1-\epsilon)}]^d G \le V_0\le G .
$$
This transfers vanishing and the decay exponent at fixed positive prefactor. It gives no equality of leading constants. For pair requests with real sign lifts already Hermitian the nontrivial complex example is unavailable. For complex lifts all individual signs are allowed, but one state must serve the weighted sum. The [paired-word result](../../../../../../../../../../../../../../../../../../../../../../../../../../../../../../obelisk-ceiling-reduction/cocycle/README.md) justifies changing Pauli realization after maximizing the signing. This step alone says nothing about the norm of an individual signing in two arbitrary representations.

The [marked example](../../../../../../../../../../../../../../../../../../../../../../../../../../README.md) and [failure of its completion](../../../../../../../../../../../../../../../../../../../../../../../../../../shell/README.md) concern a different comparison graph from the [doubled cube](../../../../../../../../../../../../../../../../../../../../../../../../../../complex-pair-shell/README.md). In the doubled cube $n=2^{r+1}$ labels. Here $r$ is cube dimension, unrelated to the earlier memory parameter $s$. The weight law is minimized before maximizing the state. $W_2$ is a vector relaxation of the commutation pattern. It is neither public visibility nor the separate cross-Gram relaxation in the last two studies.

### What the new comparison buys

The [new three-color construction](Cover.md) yields, for $r\ge3$,
$$
 W_2\ge 1/\sqrt{21},\qquad
 E_r/(1+12E_r)\le G_2\le E_r.
$$
Here $E_r$ is the uniform incident value. Splitting physical qubits before any binary inversion extends the [four-face ceiling](../../Proof.md) to every $r\ge5$. Thus
$$
 0\le E_r-G_2<30.9415821312/r,\quad
 \boxed{G_2<W_2\text{ for every }r\ge53}.
$$
The borderline estimate additionally uses a fixed-size Fourier sample and keeps the finite polynomial correction at 53. The dimension is sufficient, with minimality open.

### Normalization across the return arguments

Use $M=2^{r-1}$ sites, $N=Mr$ incidence letters and physical dimension $2^M$ per component. The whole incidence law has $2N$ equally weighted edges. Let $H_\sigma=N^{-1}\sum_e\sigma_e P_e$, $T_\sigma=\sqrt r H_\sigma$, and $B=\max_\sigma\|T_\sigma\|=\sqrt r E_r$. Use $\tau=2^{-M}\operatorname{Tr}$ on physical operators. The signed adjacency of a cube in the four-face argument instead acts on $2M$ vertices. Its short walk moments are not physical Pauli trace moments.

| Record | Correct comparison | Scope |
|---|---|---|
| [Product and block states](../../../../../../../../../../../../../../../../../../../../../../README.md) | Product optimum $p_r=(1-1/r)^{(r-1)/2}$ on the scaled incident law | Lower bound on $B$. Small blocks have the same asymptotic ceiling. The unrestricted upper bound does not follow. |
| [Actual prefix](../../../../../../../../../../../../../../../../../../README.md) | $k=N$, state proportional to $T_\sigma^{2k}$ | The leading negative part vanishes for maximizing signings. The positive part remains. |
| [Return](../../../../../README.md) | $2^{-1/(2r)}\|T_\sigma\|\le\sqrt r(\tau H_\sigma^{2N})^{1/(2N)}\le\|T_\sigma\|$ | A single signing, positive even trace. The factor is the physical dimension penalty. |
| [Single histogram](../../../../Proof.md) | $(\sqrt r/N)\max_{\sum m_e=pN} A_G(2m)_+^{1/(2pN)}=B+o(1)$ | Odd $r$ and $p\to\infty$. Uniform sign averaging and coefficient extraction require paying for multiplicities. A fixed multiplier fails for this maximum. |
| [Middle layer](../../../Proof.md) | $4r Z_{pN}^{1/(pN)}/N^2=B^2+o(1)$ | The inclusion trace is unnormalized. Equality of rates is weaker than a bijection of histograms. |
| [Flat rigidity](../Proof.md) and [entropy](../Frustration.md) | Physical gaps at the flat and fully frustrated Gram endpoints | The two-basis and star-coordinate proofs use oddness. The general entropy estimate depends on the signed adjacency norm. |

The prefix, pressure, conditional transfer and character calculations examine the same norm using different records. Their error factors cannot be multiplied as independent savings. In particular the two [cancellation scales](../../../../../../README.md) distinguish an additive estimate for a conditional mean from the exponential rate of that mean. Small mean alone does not settle the latter.

## 2. What it did NOT force

A single shared bucket fails even at three directions. The pairs $(L_0,L_1)$ and $(L_0,R_1)$ have the same all-zero hit record over 24 shared seeds and opposite incidence. Their component relations differ. The first should be covered and the second should be excluded. Independent component buckets give the first a hit probability $1/9$ and leave the second at zero.

The earlier [phase collision](../README.md) is logically separate. Identical probability laws in both bases can still give opposite currents. Thus the physical obstruction needs a common state and phase information. The stabilizer LP, vector witnesses and histogram cancellations cannot be substituted for one another.

## 3. Exact minimum repair

For the three-direction incidence classification just described, append one bit reporting whether the endpoints lie in different components. Incidence is equivalent to a zero hit record and equal components. Both directions follow from the return probabilities in [the cover proof](Cover.md). The colliding pair proves necessity. [Color.obl](Color.obl), Local recovery and [Core's checked receipt](native/color-replay.out.json) agree on all 120 requests. This is a one-bit classification cost. It does not say that the randomized cover uses one random bit or is optimal.

## 4. Next foundational reduction

Combining the product lower bound with the new finite comparison gives
$$
 e^{-1/2}\le\liminf\sqrt r G_2\le\limsup\sqrt r G_2\le1.60576.
$$
A physical sequence improving the product value by a fixed amount must evade the block restrictions. An improved vector floor does not construct one. The exact open statement is whether for every $a>e^{-1/2}$, all sufficiently large odd $r$ and every signing satisfy $\|T_\sigma\|\le a$. The [slice result](../../../../../../../../../../../../../../../../../../../../../README.md) transfers an odd-dimensional upper limit to all dimensions. The [middle-layer trace](../../../Proof.md) is an equivalent single-count target. For $h=N\lceil\log r\rceil$ it is
$$
 Z_h\le (N^2/(4er))^h\exp(o(h)).
$$
The main remaining difficulty is the positive contribution of the overlapping returns at this rate. Neither the large signed norm regime of the entropy formula nor the arbitrary-sign analogue of the flat cancellation identity closes it.

### Provenance and verification

The [register](coverage.tsv) is a snapshot, with [scope and historical corrections](Lineage.md). The original public-channel checker and frozen import match byte for byte. The original and previous summaries are historical evidence, not independent replications. [The new Lean file](Compose.lean) proves the counting recurrence bounds, numerical and scalar implications, including the price at 53 using the imported polynomial result. It does not formalize the entire operator or random-cover construction. [The exact checker](verify.py) enumerates every nonincident seed and checks conflict disjointness through dimension four, checks incident Fourier correlations through ten and verifies the final comparisons with rationals. [The proof](Cover.md) supplies the general constructions. Reproduce mathematical checks with `bash check.sh` in this directory. The session snapshot is intentionally separate. Neither script edits the earlier studies.
