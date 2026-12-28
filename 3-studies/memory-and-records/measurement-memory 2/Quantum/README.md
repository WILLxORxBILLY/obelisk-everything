# What the second report tells you

Read the first qubit of a Bell state twice. If the qubits stay in place, the two reports agree. If the qubits swap between reads, **agreement or disagreement reveals one bit of the preparation**. Every individual report is a fair bit for every preparation in both experiments. Exact recovery needs two backup bits in the first experiment and one in the second.

[Exact state and decoder checks](check.py) · [Replay log](checks.log) · [Bell and missing-report examples](example.json)

## Experiment and cost

The preparer knows which member of a finite orthonormal basis was prepared. The backup stores a fixed-length classical label of that member. The decoder knows the measurement policy, receives the label and the retained classical reports, and must identify the preparation with zero error on **every positive-probability branch**. Classical decoding is unrestricted. There is no residual quantum system at the decoder.

The policy is fixed independently of the preparation and label. It can respond to earlier measurement outcomes. No other channel carries information from the preparer. If several sets of reports may be retained, the label is chosen once, before the set is known. The decoder learns which reports it gets. The cost excludes storing the reports themselves.

This is a separate finite-dimensional quantum model. It assumes no physical implementation of the projective exchange dynamics. The label describes a known preparation. There is no operation here that copies an unknown quantum state.

## The Equal Marginals Theorem

For $k\ge1$, take $k+1$ qubits, of dimension $2^{k+1}$. Let $s$ be one bit, $t$ a $k$-bit string and $\bar t$ its bitwise complement. Use all the states

$$
|\psi_{s,t}\rangle =
\frac{|0,t\rangle+(-1)^s|1,\bar t\rangle}{\sqrt{2}}.
$$

Different $t$ give disjoint basis supports. At each $t$ the two choices of sign are orthogonal. This is a complete orthonormal basis.

At every step use the same sharp binary readout $P_a=|a\rangle\langle a|\otimes I$ for $a\in\{0,1\}$. Compare two instruments, meaning two rules that specify both the report and the state update.

* **Repeat.** The outcome operator is $K_a=P_a$.
* **Rotate.** The outcome operator is $K_a=UP_a$, where $U$ cyclically shifts the computational bits one place to the left. For two qubits $U$ is SWAP.

Both satisfy $K_a^\dagger K_a=P_a$. The probability of $a$ is $\|K_a\psi\|^2$, and the next state is $K_a\psi/\|K_a\psi\|$ on that branch. The second instrument includes an actual unitary after the projection. It need not repeat the previous outcome.

For every $m\ge1$ retained consecutive reports starting with the first, the minimum backup costs are

| Instrument | Minimum fixed bits |
|---|---:|
| Repeat | $k+1$ |
| Rotate | $\max(1,k+2-m)$ |

Every report position has the same fair marginal under both instruments, conditional on each preparation. **Rotate attains the smallest cost among all input-independent policies giving $m$ binary reports with the same first sharp effects.**

### The two branches

The first report $a$ is fair. Just after projection, before any shift, the state is the basis word

$$
z_a=(a,a\oplus t_1,\ldots,a\oplus t_k)
$$

times the global sign $(-1)^{as}$. Here $\oplus$ is addition modulo two. The sign cannot change the probability of a later report. With Repeat, all reports equal $a$. With Rotate, they are the first $m$ bits of the periodic string $z_a z_a\cdots$. At any position, changing $a$ flips the report, proving the marginal claim.

For two qubits the complete two-report distributions are particularly small. Both strings in each entry have probability $1/2$.

| Preparation, omitting $1/\sqrt{2}$ | Repeat | Rotate |
|---|---|---|
| $\lvert00\rangle+\lvert11\rangle$ | 00, 11 | 00, 11 |
| $\lvert00\rangle-\lvert11\rangle$ | 00, 11 | 00, 11 |
| $\lvert01\rangle+\lvert10\rangle$ | 00, 11 | 01, 10 |
| $\lvert01\rangle-\lvert10\rangle$ | 00, 11 | 01, 10 |

Each Repeat transcript occurs for every preparation, so all $k+1$ bits must be retained. Under Rotate, comparing each later report with $a$ gives the first $\min(k,m-1)$ bits of $t$. Store $s$ and the remaining bits of $t$. Each transcript permits every assignment of these missing bits, so the label length is exact.

If one label must work at any of several positive stopping times and the entire prefix is kept, use the label for the earliest time. Every longer prefix contains that prefix, and the earliest request already forces its cost.

### Why no other continuation can do better

Consider any input-independent measurement procedure with binary transcript $y$ of length $m$ and the specified first sharp effects. Write its transcript effects as positive operators $E_y$ satisfying

$$
\Pr(y\mid\psi)=\langle\psi|E_y|\psi\rangle,\qquad
\sum_{y:\,y_1=a} E_y=P_a.
$$

For a sequence of outcome operators these effects are obtained by summing $K^\dagger K$ over paths giving $y$, where $K$ is the path's operator product. Summing over all continuations gives the first effect because the continuation probabilities sum to one. The argument below needs only the two displayed conditions.

Fix a first result $a$. Every preparation permits it. At most $2^{m-1}$ full transcripts start with $a$, so one transcript is compatible with at least $2^{k+1}/2^{m-1}$ preparations. They require different labels. This gives the $k+2-m$ lower bound whenever it is positive.

There is also a one-bit floor. Since $0\le E_y\le P_a$, it vanishes on the kernel of $P_a$. Indeed any zero expectation of a positive operator means its positive square root kills that vector. Consequently $E_y=P_a E_y P_a$. For any $t$, the projected vectors $P_a\psi_{0,t}$ and $P_a\psi_{1,t}$ agree up to sign. Their probabilities for **every** transcript are equal. The phase bit $s$ remains hidden even if the subsequent measurements are chosen adaptively. This proves the floor and the optimality statement.

Both lower bounds concern preparations compatible with a single transcript. They still apply if a label writer sees that transcript before writing, provided the label cannot affect the measurement procedure. Fairness alone would not imply the one-bit floor. The sharp first effects do the work.

### A control with two repeatable first instruments

In dimension four, compare $P_a$ with $(I\otimes H)P_a$, where $H|b\rangle=(|0\rangle+(-1)^b|1\rangle)/\sqrt{2}$. Both post-read states stay in the $P_a$ sector. An immediate reread of qubit one would repeat $a$ with certainty in either case.

Instead, use the **same second measurement of qubit two** in both experiments. With the plain projection its result is $a\oplus t$, so one backup bit suffices and is necessary. With the Hadamard its result is a fresh fair bit for either $a$. Every two-bit transcript is now possible for every preparation, forcing two backup bits. Thus even requiring repeatability of the first instrument leaves the prediction for a different next observable undetermined.

## The Missing Reports Theorem

Run Rotate for $k+1$ reports. Keep the first report $a$ and the reports at positions $i+1$ for a subset $S\subseteq\{1,\ldots,k\}$ of size $r$, with $1\le r\le k$. All measurements are performed. The uncertainty concerns which reports the decoder will receive.

* For **one known subset**, the exact cost is $k+1-r$ bits.
* For **one label serving every such subset**, the cost equals $k$ bits **if and only if** $k>3(r-1)$. At $k=3(r-1)$ it equals $k-1$ bits.

For instance $k=4,r=2$ gives 32 preparations and six possible sets of retained positions. Each separate request needs three bits. All six together need four. Choosing $k=3r-2$ gives a shared cost exceeding the separate cost by $r-1$ bits, an unbounded difference.

**Proof.** From the retained reports the decoder knows precisely $a$ and $t|_S$. At each fixed $S$ store $s$ and the $k-r$ missing bits. Every assignment to those bits is compatible with the same retained transcript, proving necessity.

For simultaneous recovery, two preparations can share a label exactly when their $t$ strings differ on more than $k-r$ coordinates. Otherwise the decoder could be given $r$ coordinates on which the strings agree, with the same $a$ for both. Conversely, if every pair in a group satisfies the distance condition, every permitted subset distinguishes all members. In particular the same $t$ cannot appear twice in one group.

Pair each $t$ with $\bar t$ at fixed $s$. A label for this pair is

$$
(s,t_2\oplus t_1,\ldots,t_k\oplus t_1).
$$

Any one known bit of $t$ resolves the pair. This costs $k$ bits. For the converse, among three binary strings any coordinate contributes at most two to the sum of the three pairwise distances. A group of three would require $3(k-r+1)\le2k$, impossible if $k>3(r-1)$. Each label then covers at most two of the $2^{k+1}$ preparations.

If $k\le3(r-1)$, divide the positions as evenly as possible among three blocks. Form four masks by taking the zero mask and the three masks that flip two whole blocks. There are at least two nonempty blocks. The masks form a group under XOR. Each nonzero mask flips at least $k-\lceil k/3\rceil\ge k-r+1$ bits. For fixed $s$, the translates of this group partition the strings into groups of four, proving a cost of at most $k-1$ bits. At equality $k=3(r-1)$ five strings would require total pairwise distance at least $10\cdot2k/3$, but each coordinate contributes at most $2\cdot3=6$, giving at most $6k$. Thus four is maximal there. No exact optimum is claimed here for $k<3(r-1)$.

Even if the encoder sees the entire classical run before writing, the shared bound still holds when $S$ is unknown. Restrict to the branch $a=0$, which occurs for every preparation. The complete run on that branch is determined by the preparation, so the same grouping argument applies.

## Replay

Run `python3 -B check.py` here with Python 3.9 or later. The checker propagates integer amplitudes with explicit normalization in the Born probabilities. It tests the two policies, the repeatability control, all nonempty retained subsets for $1\le k\le8$, and the compatible groups at the two small boundary cases. It also reproduces [the example data](example.json). The general statements above are written proofs. The measurement policies are specified mathematical experiments, with no priority claim or laboratory data.
