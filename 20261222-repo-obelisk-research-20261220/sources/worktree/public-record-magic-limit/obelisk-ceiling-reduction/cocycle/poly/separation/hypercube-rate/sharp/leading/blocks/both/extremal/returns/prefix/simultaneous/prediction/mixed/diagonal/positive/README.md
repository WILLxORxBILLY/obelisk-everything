# The positive Bell operator on maximizing signed powers

**The unrestricted $1/e$ bound remains open.** There is a new necessary spectral condition at $k=Mr$, a proof that shorter powers of the same maximizing Hamiltonian can fail the Bell test despite near-optimal energy, and a pure-state version of this failure. At three directions the reference optimization is solved for all powers and penalties. At five directions a certified full-space interval is available for the flat signing.

[Asymptotic proof](Proof.md) · [Finite certificates](Certificates.md) · [Interactive explorer](explore.html) · [Lean](Probe.lean) · [Axiom audit](audit.txt) · [Obelisk receipts](repairs.txt)

![Optimized Bell probability and normalized second moment](overview.png)

## Actual long prefix

Let $r$ be odd, $M=2^{r-1}$, $H=T/\|T\|$ and $Z_k=\operatorname{Tr}H^{2k}$. Let $\rho_k=H^{2k}/Z_k$. For each pair of endpoint masks $F$, the Bell label is $W_F$ and $d(F)$ counts edges joining two marked vertices. The quantity under study is
$$
 \lambda_k=\left\|2^{-M}\sum_F e^{-d(F)/r} W_F^*\rho_k W_F\right\|.
$$
All results here use the full conflict graph. Write $S=M(\ln r)^\gamma/r$ for fixed $0<\gamma<1/10$. The [previous implication](../Proof.md) shows that $\lambda_{Mr}\ge e^{-O(S)}$ for one norm-maximizing signing in each sufficiently large odd dimension would settle the unrestricted bound. We have not established that inequality.

* **Universal floor.** Averaging over references gives $\lambda_k\ge\exp[-(0.200265245\ldots+o(1))M]$. The rate is sharp for arbitrary inputs, attained by the maximally mixed control. It falls short of the required scale.
* **Necessary spectral condition.** The desired inequality requires $\ln Z_{Mr}=O(S\ln r)$. The proof bounds the number of Bell labels with few conflicts, then uses the upper bound $2^{-M}/Z_{Mr}$ on each probability. $Z_k$ is the reciprocal of the largest eigenvalue of $\rho_k$.
* **Shorter maximizing powers.** If $k/M\to\infty$ and $k\le c M\ln r$ for fixed $c<0.09792173348\ldots$, then $\operatorname{Tr}(\rho_k H^2)\to1$ but $-\ln\lambda_k/S\to\infty$. This includes the actual maximizing signing. The coefficient is a sufficient range for failure. The earlier candidate $1/8$ is unproved because triangular elimination changes the order of conditioning. The replacement proof uses one physical basis with high entropy and requires no paired conditioning order.
* **Purity.** [Section 7](Proof.md#7-a-pure-near-maximizer-can-fail-the-same-test) gives pure real unit states with signed energy approaching the optimum and Bell norms below every $e^{-DS}$ for fixed $D>0$. It uses a Gaussian superposition and a direct matrix moment estimate. These states are not asserted to be individual top eigenvectors or the long prefix.

The result rules out a shortcut from near-optimal energy to Bell concentration. The proof of failure for shorter prefixes stops well before the requested $Mr$ regime. Failure of a sufficient test alone is not a witness of a persistent energy excess.

## Finite results

For $q\in[0,1]$ replace the penalty by $q^{d(F)}$. The soft test above uses $q=e^{-1/r}$. At $r=3$ the entire maximizing class is known. For its flat representative the unique maximizing reference for every $k\ge1$ and $0\le q<1$ is, up to phase,
$$
 \frac{-3|0000\rangle+\sum_{|x|=2}|x\rangle-3|1111\rangle}{\sqrt{24}}.
$$
For every one of those penalties the optimal probability increases strictly up to $k=2$ and decreases strictly thereafter. Thus the Bell norm cannot be extrapolated by assuming monotonicity in the length of the prefix. [Exact polynomial coefficients](bernstein.json) and [successive differences](decay.txt) cover all integer powers. The plotted values use direct floating eigensolver checks.

| Directions | Signing | $k=Mr$ | Soft Bell norm |
|---|---|---:|---:|
| 3 | Maximizing | 12 | Between 0.53065575473 and 0.53065575475 |
| 5 | Flat | 80 | Between 0.17245950 and 0.17245978 |

The five-direction calculation uses all 65,536 dimensions. [Integer XOR convolution](enclose.py), the orbit Rayleigh witness and a positive weighted row bound give the [enclosure](enclose.txt). Only the lower trial vector is restricted by symmetry. The upper bound applies to every complex reference. The gain over the best computational or dual basis string exceeds 0.001474 in probability. The global optimality of that signing and a persistent advantage in **energy** remain unproved.

## Verification

Run `bash finish.sh` here for the new calculations or `bash finish.sh replay` for the earlier studies as well. The scripts use Python with NumPy, SciPy and SymPy, Node, macOS sips, read-only Lean caches, and the installed Obelisk engines. All work is confined to this directory. [Canonical queries](canon.txt), [guarded signatures](signatures.txt) and [previous replay](replay.log) were checked. The inherited floating orthogonality test reproduced its receipt with runtime warnings. Its integer control passed. No unsigned path domination or single-mode pinching inequality is used.

[Lean 4.36.0](lean.txt) ran single-file with one worker and warnings as errors. [23 new declarations and two imported checks](probe.txt) use only standard axioms. The kernel checks the entropy and variance implications given their scalar inputs, Gibbs-to-power comparison, volume and probability implications, positive moment and weighted row bounds, coefficient ordering, recovery and enclosure arithmetic. Gaussian moment iteration and vector selection arithmetic are included. The entropy and graph estimates, operator identifications, Gaussian integration and limiting arguments are written proofs. Enumeration and matrix inputs are certified separately in Python. There is no complete Lean proof of the unrestricted statement. No Lake builds were run.

[Visualization checks](visual.txt) include the three-direction spectrum across 8,080 settings, an independent power comparison, the rotatable three-dimensional reference vector and the five-direction integer witness weight profile. The controls were tested in a mock DOM.

## 1. What the record forced

The trace of the normalized long power must obey the stated upper bound if the Bell lower test is to work. A dephasing that changes the signed energy by only $2p$ creates enough spectral multiplicity to violate that requirement at shorter powers. At three directions the exact optimizing reference is independent of the positive prefix index and the strictly penalizing conflict weight, for a fixed signing.

## 2. What it did NOT force

The optimum value and even the entire spectral history do not identify the reference. At $r=3$ take the flat maximizing prefix and conjugate it by $Z_0$. They have identical spectra, optimized norms and Z diagonals. Their probabilities against the original optimal reference at $k=12$ are about 0.530656 and 0.497718. The [native comparison](positive-native/states.out.json) reads fifteen diagonal effects and the original reference effect, with the sixteenth diagonal entry fixed by normalization. The difference in the optimizers also follows exactly from Pauli conjugation of the unique maximizing ray.

## 3. Exact minimum repair

The target is the unique optimal reference ray for a member of the 128 maximizing signings at $r=3$, with $k\ge1$ and $q<1$ known. Allow arbitrary extra binary labels of the input. Conjugation by $X^a Z^b$ induces a signing. Write $[a]=\min(a,15-a)$ on four-bit masks and likewise for $b$. The 64 pairs $([a],[b])$ distinguish exactly the 64 rays. This follows by direct action on the displayed vector. Translating its two largest entries fixes $a$ up to complementation, and agreement of phases on the translated even subspace fixes $b$ up to complementation. [Enumeration](repairs.py) also checks that the codes are well defined on all 128 signings.

* Given only the invariant spectra or values, six bits are necessary by counting and attained by the two three-bit labels.
* Given the complete Z diagonal at $k=12$, only three bits are necessary. The eight different diagonals determine $[a]$ and each still leaves all eight $[b]$ choices.

These are distribution-level labels. The [local six-bit](positive-native/b6local.out.json) and [three-bit](positive-native/b3local.out.json) searches and [core six-bit](positive-native/b6-replay.out.json) and [three-bit](positive-native/b3-replay.out.json) SHA-256 replays verify both optima. The native rational quantum control is separate from the full-state local calculation.

## 4. Next foundational reduction

First determine whether $\log Z_{Mr}=O(S\log r)$ on any sequence of maximizing signings. A violation on every such sequence would refute the present full-graph Bell test. An upper bound would leave the eigenvector question. For a single scalar version of that remaining question take $C_k=Z_k U_k(e^{-1/r})$ and $m=\lceil M/S\rceil$. The [norm sandwich](Proof.md#6-exact-boundary-at-the-requested-power) makes the required Bell lower bound equivalent to
$$
 \frac{\|C_{Mr}^{m}\|_F^2}{2^M Z_{Mr}^{2m}}\ge e^{-O(M)}.
$$
The unknown is a lower bound on this positive quantity for one maximizing signing in every large odd dimension. The finite results do not determine it.
