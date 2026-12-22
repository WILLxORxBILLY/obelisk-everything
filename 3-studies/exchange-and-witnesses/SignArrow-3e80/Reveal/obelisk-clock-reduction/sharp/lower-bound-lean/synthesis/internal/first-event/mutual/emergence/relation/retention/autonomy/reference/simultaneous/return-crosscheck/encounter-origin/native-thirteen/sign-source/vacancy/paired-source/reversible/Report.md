# The Price of Watching

[Interactive experiment](Duration.html) · [Operator proof](Packing.lean) · [Terminal proof](end/Probe.lean) · [Finite certificate](evidence/build.log) · [Verification](evidence/audit.log)

**The same signed record costs exactly 10 qubits to answer once and exactly 17 qubits to monitor.** A single observation can be scheduled at any point through 32,512 encounters. If the system must report after each encounter, then on the same ten-qubit budget some allowed word has probability at most 1.05% of a wholly correct transcript.

| Required performance | Minimum complex dimension | Minimum whole qubits |
|---|---:|---:|
| One chosen stop with the stated error | 1,024 | 10 |
| All stops on a run, same error budget on the entire transcript | 96,780 to 97,536 | 17 |
| Exact at any one stop, or exact throughout | 97,536 | 17 |

The dimension interval in the middle row remains open. The whole-qubit cost is sharp. The two imperfect tasks have different quantifiers. A uniform bound on the probability of one wrong answer is much weaker than a bound on the probability of any wrong answer during a run.

## 1. What the record forced

### The Observation Schedule Theorem

Take the [previous perfect-pairing device](../Report.md). A multiplies the signed charge on the right by $i$ and B by $j$, starting at $+1$. Its persistent mark is vacant exactly at $\epsilon,B,BA$. Its two indispensable logical sources are A and BAB under the common-square equations. The requested output is the pair of signed charge and mark, with eleven possible values. The full native device implements this record on every finite input history. [Physical connection](../PairedSource.lean#L579) · [Eleven-label identification](Packing.lean#L24)

**Contract.** The device starts in one fixed state. Each contact uses a fixed unitary, one per letter. Any word in A and B up to length $H$ is allowed. Every persistent physical degree of freedom counts. There is no free clock, discarded update register, state reset or access to an outside transcript. The signed charge must be correct and vacant histories must report vacancy with certainty. Set

$$
N=16257,\qquad H=2(N-1)=32512,\qquad
\epsilon_*=127/16384,\qquad p=1-\epsilon_*=0.99224853515625 .
$$

* **One stop.** The same final measurement must work for any chosen prefix, with success at least $p$ on each word. There are no prior measurements on that trial.
* **Monitoring.** Read at the empty word and every subsequent prefix using a fixed quantum instrument. The entire transcript must be correct with probability at least $p$ on every word. The measurement may disturb the state. Its outcome-forgotten channel must be unital, meaning it preserves the identity. This allows ordinary projective readout. The emitted answers do not control later commands or supply storage.

The lower bounds allow mixed initial preparations. The monitoring lower bound even permits errors on the charge and at the blank start if the joint guarantee holds. Both upper constructions meet the stronger exact-charge and calibrated-vacancy conditions.

### The Eight-Sector Clock Theorem

**One-stop upper bound.** Let $S$ be the [128 listed residues](evidence/difference.json) modulo $N$. The exact calculation in [build.py](build.py) verifies that the $128\cdot127$ ordered differences of distinct elements exhaust the nonzero residues without repetition. It obtains them by iterating $(a,b,c)\mapsto(3c,a+c,b)$ modulo 127 from $(1,0,0)$ and retaining the indices with $c=0$. The exhaustive difference check is independent of how the list was generated.

Use the phase vectors

$$
|\psi_t\rangle=128^{-1/2}\sum_{s\in S} \exp(2\pi i st/N)|s\rangle .
$$

For unequal indices modulo $N$, the squared overlap is exactly

$$
|\langle\psi_t|\psi_u\rangle|^2
=\frac{128+\sum_{r=1}^{N-1}\exp(2\pi i r(u-t)/N)}{128^2}
=\frac{127}{16384}.
$$

At equal indices it is one. This is an application of the difference-set construction of equiangular harmonic frames. [Frame background](https://arxiv.org/pdf/1509.05087#page=3)

The first register stores the signed charge $q$. The second begins at $\psi_0$. Immediately before multiplying by the next letter, advance the phase by one if the current charge is in $\{\pm i,\pm j\}$. This is a fixed controlled unitary. The charge class alternates every encounter. The phase index after $w$ is therefore $\lfloor |w|/2\rfloor$, with no external step counter.

| Signed charge | Vacancy test on phase register | Only word giving certain vacancy |
|---|---|---|
| $+1$ | Project onto $\psi_0$ | Empty word |
| $+j$ | Project onto $\psi_0$ | B |
| $-k$ | Project onto $\psi_1$ | BA |
| Other five charges | Always report marked | None |

For the first three sectors, report vacancy only when the projection succeeds. All three vacant words align exactly. There is no clock wrap within the horizon. The other words either have zero error or the displayed squared overlap. The eight sectors cost $8\cdot128=1024$. [Alignment, parity and range in Lean](end/Probe.lean#L14)

**Matching lower bound.** For every charge $q$ choose one suffix $s_q$ of length at most three that reaches it. Within its output sector take 8,128 states prepared on words

$$
A^{4r}s_q,\qquad r=0,\ldots,8127.
$$

All these words fit in the horizon. Exact charge readout puts different sectors into orthogonal subspaces. This follows for a general POVM because deterministic different answers put the supports in the one and zero eigenspaces of the same effect.

For two different indices, cancel the common final unitary and the smaller power of the four-contact unitary in the Hilbert–Schmidt inner product. It reduces to $\operatorname{tr}(\rho_0\rho_{4k})$ for $k>0$ on the all-A path. If $E$ is the vacancy effect, calibration gives $0\le\rho_0\le E$. Indeed $E$ is the identity on the support of $\rho_0$ and the density operator is bounded above by its support projection. Every positive all-A word is marked. Thus

$$
\operatorname{tr}(\rho_0\rho_{4k})\le\operatorname{tr}(E\rho_{4k})\le\epsilon_* .
$$

This argument assumes no purity. For $n$ density matrices in dimension $d_q$ put $M=\sum_r\rho_r$. The diagonal Cauchy–Schwarz inequality gives

$$
n^2=(\operatorname{tr}M)^2
\le d_q\operatorname{tr}(M^2)
\le d_q n[1+(n-1)\epsilon_*].
$$

At $n=8128$, the lower bound on $d_q$ is $133169152/1048513>127$. Round each sector separately. All eight require at least 128 dimensions. The constructive upper bound is optimal. [Matrix inequalities](Frame.lean) · [Word samples and overlap reduction](end/Probe.lean#L59)

### The Transcript Packing Theorem

The following operator argument makes the distinction between the two observation schedules quantitative. It works with nonorthogonal post-measurement states. It does not assume the measurement leaves a classical label physically present.

Let $J$ be the visible labels, $i_0$ the start, and $\delta_b$ the correct transition for input $b$. Let $\mathcal I_j$ be the operation for report $j$. Write $C_j=\mathcal I_j(I)$. Unitality says $\sum_j C_j=I$. Let $X_w$ be the subnormalized state on the branch where every answer through $w$ was correct. Its trace is the probability of that entire transcript. The update is

$$
X_{wb}=\mathcal I_{\delta_b(j)}(U_b X_w U_b^\dagger)
\quad\text{when }w\text{ has label }j .
$$

Start with one copy of the empty history. For every destination choose one input letter. At the next layer collect all previously selected histories at predecessors for that letter and append it. At the initial label one may instead take the empty history anew in the proof. This ranges over allowed experiments of different lengths and does not perform a reset in any experiment.

The sum of the correct-branch states in each selected group is bounded by its $C_j$. Initially this follows from $\rho\le I$. For the induction, the sum of selected predecessor groups is bounded by $\sum_i C_i=I$. A common unitary preserves that bound. Applying the positive report operation yields at most $C_j$. Distinct output groups can choose different letters. For group sizes $v_j$ and a common worst-case success guarantee $p$, taking traces proves

$$
\boxed{\quad D\ \ge\ p\sum_j v_j .\quad}
$$

This is a bound on the entire transcript, including disturbance and correlations. It does not multiply per-step success probabilities. The proof in [Packing.lean](Packing.lean#L71) uses arbitrary positive linear tests on the groups to perform the induction.

**Why exactly three per contact?** Index the eight marked states in the order $1,i,j,k,-1,-i,-j,-k$ by $0,\ldots,7$. The three vacant histories have indices $8,9,10$ in the order $\epsilon,B,BA$. A fixed predecessor selection gives

$$
v'=(v_6,\ v_0+v_8,\ v_3,\ v_1,\ v_2+v_9,\ v_4,\ v_7+v_{10},\ v_5,\ 1,\ v_8,\ v_9).
$$

The marked predecessors form one cycle. The vacancy chain supplies three extra paths once it is populated. Every component is a legal full predecessor group for one letter, except the empty history at index 8. Starting at $v_8=1$ with other components zero, the total is exactly $3H$ for every $H\ge1$. [Kernel-checked count](Packing.lean#L37)

Consequently

$$
\boxed{D\ge\lceil 3Hp\rceil .}
$$

At the selected horizon the result is 96,780 dimensions. Equivalently, a ten-qubit monitor has a word on which its joint success probability is at most $1024/97536=4/381$.

**Exact upper bound.** For each destination, allocate the maximum demand from a single letter, retaining earlier slots. The displayed selection attains those maxima at every depth. A finite induction certificate checks the first layers and the identity $v_{t+8}=v_t+(3,3,3,3,3,3,3,3,0,0,0)$ from $t=2$ onward. Each letter has exactly one marked predecessor per marked target. At the three vacant labels the demand stays fixed after depth two. Thus adding the displayed vector commutes with the maximum update once the vacancy chain is populated. The verifier also computes the maxima directly through $H$.

For each letter independently, assign new source slots in first-reached order to unused target slots. Keep earlier assignments. The maximum demand ensures space for each letter. Complete each partial injection to a permutation. Basis permutations and a projective label readout are exact under repeated observation. [Exhaustive transition verification](evidence/build.log) checks the 97,536 reachable basis states and all 195,066 directed transitions required before the horizon.

For exact terminal readout, the deterministic projection can also be inserted at every earlier time without disturbing the state. Use the support subspaces of the exact answers, which are mutually orthogonal. The same exact lower bound follows. This specializes the workspace's [earlier exact reversible capacity construction](/Users/will/Developer/obelisk-v6-wt/Five-01a289a3/Reversible.md). The positive-operator argument above is what permits errors and measurements during a run.

### The Invisible Memory Theorem

The original question about two logical sources has a particularly sharp answer. A and BAB are both marked and reach $+i$. Consequently **no finite common continuation can ever distinguish their signed charge and mark**. This holds on and beyond the finite test horizon for the mathematical record. The 97,536-state permutation construction even sends these two histories to the very same microscopic state, number 1. [Lean continuation result](end/Hidden.lean) · [Permutation check](evidence/build.log)

Nevertheless, in every exact closed unitary implementation with a terminal test available at any prefix, the marked $+i$ sector alone contains at least **12,192 mutually orthogonal reached states** through the selected horizon. They all have the same mathematical future. The exact minimum numbers for the eight marked sectors, in the order above, are

$$
(12192,12192,12191,12192,12192,12191,12192,12191).
$$

To see this, follow the selected predecessor recurrence, retaining the actual witness histories. Within a group, pure preparations of two selected histories are orthogonal by induction. Two predecessor groups have different exact reports, so their supports are orthogonal before the last step. The group appends the same letter, which preserves orthogonality. For mixed starts take a single common pure component, since every component must pass every deterministic test. This proves the list by the same cycle calculation. The permutation certificate attains every entry simultaneously. In the monitored, disturbing model the bound is on trace capacity per outcome, with no claim of orthogonality of post-measurement states.

The distinction is between two reasons for preserving information. A future measurement can require it. Alternatively, reversing a common last operation can require it even after all common future answers agree. Distinct final letters, as at A and BAB, allow a merger. A shared final letter cannot do so on distinguishable predecessors.

## 2. What it did NOT force

### The Four-Contact Test Theorem

Now allow any binary observation $f$ satisfying $AA=BB=ABAB$ in every context. The previous quotient has 17 classes. Put $E=AAAA$. Right multiplication by $E$ maps those classes idempotently onto the eight signed charges. Every word of length at least five is already in this image.

There are exactly $2^8=256$ observations determined by charge alone. For **every** other observation there is a word $u$ of length at most four such that

$$
f(u)\ne f(uE)=f(uE^2)=f(uE^3)=\cdots .
$$

If this failed, every row would have the same value as its image under $E$, and hence $f$ would be constant on the charge fibres. This is precisely Obelisk.recovery_iff_constant_on_fibres. Conversely a single such pulse obstructs recovery from charge. [Lean proof](Profile.lean#L39)

This gives a complete asymptotic classification for each fixed $0<\epsilon<1/2$. The horizon is $H$ and constants may depend on the error. These are carrier dimensions, with classical alternatives counted as individual states.

| Access to a binary observation | 256 charge-only readings | Other 130,816 |
|---|---:|---:|
| One terminal test, unitaries | Bounded | $\Theta(\log H)$ |
| One terminal test, fixed permutations and random initial state | Bounded | $\Theta((\log H)^2/\log\log H)$ |
| Jointly reliable monitoring with a fixed unital instrument | Bounded | $\Theta(H)$ |
| Exact terminal test or exact monitoring | Bounded | $\Theta(H)$ |

The table addresses fixed actions, one start, no free history or clock and no uncounted fluctuating parameters. Its bounded column uses the eight-state group register. Its growing column follows from the proofs below. The table also holds if exact signed charge is reported alongside the binary answer.

**Quantum terminal lower bound.** After $u$ apply the same four-contact unitary $V$ repeatedly. In dimension $D$, partition each eigenphase circle into $M$ equal arcs with $4\pi/M<1-2\epsilon$. Among $M^D+1$ consecutive powers, two lie in the same box. A positive power $k\le M^D$ then satisfies $\|V^k-I\|\le 2\pi/M$. Even with mixed initial states the change in any effect probability is at most $4\pi/M$. This contradicts the pulse whenever that power fits. Therefore $D=\Omega(\log H)$.

**Quantum terminal upper bound.** Store the signed charge and a 31-state reversible register for the complete binary prefix tree of depth four. For each letter complete the distinct child assignments to a permutation. Its later values can be ignored when the detector recognizes a late age. Use an independent length register mod five and a phase register advanced once per five steps. For $K=\lfloor H/5\rfloor$, choose $L$ frequencies uniformly and independently modulo $K+1$. At each positive lag through $K$ the mean phase is zero. The real and imaginary parts are averages of independent variables in $[-1,1]$. The exponential bound on either tail follows by convexity from $\mathbb E e^{tX}\le\cosh t\le e^{t^2/2}$ for mean-zero $X$ in this interval. The probability that any squared overlap with the initial phase exceeds $\epsilon$ is at most $4K e^{-L\epsilon/4}$. Thus $L=O_\epsilon(\log H)$ fixed frequencies suffice. The initial-phase test accepts every early word exactly. At a late word use the signed charge row unless the test falsely accepts. This phase method has precedent in [Ambainis and Nahimovs](https://arxiv.org/abs/0805.1686).

**Classical terminal bounds.** A permutation on $D$ states has order $L$ equal to the least common multiple of its cycle lengths. The pulse implies $L>\lfloor(H-|u|)/4\rfloor$. The largest prime powers contributing to $L$ have sum at most $D$, by assigning each to a cycle that contains it and bounding a sum of distinct coprime factors by their product. Prime powers at most $x$ contribute at most $\psi(x)=\sum_{p^a\le x}\log p=O(x)$ to $\log L$. Larger powers contribute at most $D\log D/x$. Taking $x=\sqrt{D\log D}$ gives the lower bound.

For completeness, $\psi(2n)-\psi(n)\le\log {2n\choose n}\le 2n\log 2$ by prime factorization, so summing at dyadic scales gives the upper estimate. Every prime exponent of the central binomial is bounded by the number of powers of that prime through $2n$. Thus $\psi(2n)\ge \log{2n\choose n}\ge2n\log 2-\log(2n+1)$. Higher powers contribute $O(\sqrt{x}\log x)$ by the upper estimate applied at $x^{1/a}$. Hence the sum of prime logarithms through $x$ is $\Theta(x)$, and splitting at $\sqrt x$ bounds the prime count by $O(x/\log x)$.

For attainment, initialize a random prime cycle of length $p\le x$, weighted by $\log p$, with $x=C_\epsilon\log H$. Advance this register once per five steps. The probability of a spurious return at positive tick $k\le H$ is at most $\log k/\sum_{p\le x}\log p\le\epsilon$ for large enough $C_\epsilon$. The total length of the cycles is $O(x^2/\log x)$. Use the same reversible prefix tree, mod-five register and signed charge as above. All randomness is in the counted initial state.

**Monitoring lower bound.** Read at the pulse positions $uE^j$. If all intermediate positions must be read, sum out their reports. This preserves unitality and only increases the probability that the selected answers are correct. Let $\sigma$ be the post-state on the initial correct answer. Let $L$ be the positive operation advancing one block and retaining its other correct answer. The state entering the initial instrument is bounded by $I$. The two report branches of the same instrument give $\sigma+L(I)\le I$. Iteration yields

$$
\sum_{j=0}^{m-1} L^j(\sigma)\le I .
$$

Every trace in the sum is at least the full transcript success probability. Hence $D\ge m(1-\epsilon)$ for $m=1+\lfloor(H-|u|)/4\rfloor$. This is related to [quantum return-time bounds](https://arxiv.org/abs/1510.09031). The proof uses neither a projective return test nor a pure start. A length counter of period $H+1$, the prefix tree and the charge register attain linear dimension exactly and allow repeated projective reports. For exact terminal tests the nondisturbing insertion argument applies again.

## 3. Exact minimum repair

### The Reset Budget Theorem

For the paired device the sharp terminal dimension is 1,024 and the monitored whole-qubit minimum is 17 at the stated horizon and reliability. The exact monitored dimension at zero error is $3H$ for $H\ge1$. With the stated nonzero error budget the two schedules have different minima. The initial two sources were already merged by the mark, and no extra demand to reconstruct their identities enters these bounds.

Relax unitality in the block inequality to $\sigma+L(I)\le I+B$, with $B\ge0$ and $L$ trace nonincreasing on positive inputs. Iterating the same order inequality and taking traces gives

$$
mp\le D+m\operatorname{tr}B .
$$

Thus sublinear dimension at fixed positive joint reliability requires nonvanishing excess in that inequality. This is an operator budget. It is not a thermodynamic energy cost. [Proof](Monitor.lean#L36)

Without the restriction, a channel can read a classical visible label and prepare its next label, implementing the eleven-state record exactly forever. On the marked branch an even smaller counterexample to any unconditional growth claim is the constant reading. For charge-only observations, the eight-state group register needs no reset. A requirement of high marginal accuracy at each time does not imply high probability of getting a whole transcript right.

The native [recovery jobs](evidence/native.log) test a separate question. Reading signed charge alone loses the mark in each threshold record. One extra binary label is necessary and sufficient in each case. The paired output determines its own next response for both inputs, yet it loses a three-way distinction among all 17 universal rows. A minimum of three auxiliary labels recovers those rows. These finite recovery counts do not certify any Hilbert-space dimension.

## 4. Next foundational reduction

The same two-origin dynamics admits a compact answer at every possible single stop, but its repeatedly verified history requires a growing space of mutually compatible records. This separates a possible observation from an implemented succession of observations quantitatively. The given equations do not force a first inspection or a physical time direction. They identify the records for which requiring a reliable sequence of inspections has an unavoidable cost.

**Proof status.** [Profile](Profile.lean), [Monitor](Monitor.lean), [Frame](Frame.lean), [Packing](Packing.lean), [Terminal](end/Probe.lean) and [Hidden](end/Hidden.lean) contain 36 new kernel-checked results under Lean 4.36.0. The proofs cover the charge-fibre criterion, matrix inequalities, the eleven-label recurrence and the lower bounds from their specified operator or overlap hypotheses. The physical reductions to those hypotheses, the general asymptotic arguments and the Fourier evaluation above are written proofs. The [integer verifier](build.py) checks the difference set, classification, exact recurrence and two complete permutations. The [interactive logic tests](evidence/diagram.log) used Node without a browser. No hardware experiment or independent peer review is asserted.

The prior workspace result on exact capacity is [Reversible.md](/Users/will/Developer/obelisk-v6-wt/Five-01a289a3/Reversible.md). This study uses its exact counting idea and extends the lower bound to joint transcript error with a disturbing unital instrument. The three reference papers above concern related methods. No literature priority claim is intended.

Run `bash check.sh` for single-file Lean rechecks and receipt replay, or `bash check.sh --receipts-only` for the saved proof audit and computation replay. All output stays in this directory.
