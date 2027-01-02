# Beal native morning arc: further exact visible transcriptions
Source S08. These passages are render-reconstructions only. The full original messages, source files and hidden tool results are still missing. All named artifact links are visible labels, not actual downloaded artifacts. Mathematical notation is transcribed from pixels, not original Markdown. UI overlay cases are retained in the separate gap ledger; overlapping clear frames used where noted.

## G00243, G00241/G00240: stochastic collision vs recovery, 9:48 endpoint

Even the entire sequence of return measurements cannot distinguish these processes.

The earlier deterministic theorem remains valid. Its deterministic hypothesis is essential.

### 2. The replacement — compare independent executions

The missing information emerges when we compare two executions of the same operation.

Define two experiments.

| Experiment | Procedure | Measured quantity |
|---|---|---|
| $S$ | Execute twice independently from the same input | Probability of output agreement |
| $C$ | Execute independently from two uniformly selected distinct inputs | Probability of output agreement |

Both probabilities can be measured through the existing masked binary comparison and its signed expectation.

Now let $P_{xy}$ denote the probability of output $y$ given input $x$, and let

$$d(y)=\sum_x P_{xy}.$$

I derived the following exact decomposition.

$$N(N-1)C=\sum_{x,y}P_{xy}(1-P_{xy})+\sum_y(d(y)-1)^2$$

The two terms distinguish:

- **Variation within an input.** The same input can give different outputs.
- **Imbalance across outputs.** Some outputs accumulate more input probability than others.

Both terms are nonnegative.

Both must vanish for exact recovery.

### 3. The exact force theorem

The more foundational statement is

$$C=0\iff\text{the output forces the input}.$$

This is now **Lean-verified using the existing Obelisk recovery theorem.**

It applies to stochastic operations as well as deterministic ones.

[intervening visible text not in this selected excerpt, see G00243 and prior witnesses]

### 5. Progressive information loss produces exponential decay

For the progressive replacement operation, the same-input agreement probability obeys

$$S_j=2^{-\min(j,k)}.$$

This gives three simultaneous measurements of the same process.

[Table header partially clipped; visible information-lost and agreement columns run j=0…7, information lost 0…7, same-input agreement 1, 1/2, 1/4, 1/8, 1/16, 1/32, 1/64, 1/128. Final clipped-heading column values 0,1,3,7,15,31,63,127.]

A linear accumulation of conditional entropy is accompanied by exponential decay of agreement.

No continuous time variable is required. The exponent counts repeated applications of a specific operation.

That is a precise mathematical realization of part of your earlier intuition about decay and entropy.

The physical identification with radioactive decay or thermodynamic equilibration remains unestablished.

### 6. Verification

| Component | Result |
|---|---|
| Stochastic collision decomposition | Lean passed |
| Zero-collision characterization | Lean passed |
| Recovery through Obelisk’s existing force theorem | Lean passed |
| Four-state stochastic channels enumerated | 10,000 |
| Channels satisfying exact recovery | 24 |
| Expected permutations | 24 |
| Native .obl comparison rows | 256 |
| Placeholder axioms | None |

I also tested the effect of sharing randomness between repeated executions.

For the two-bit progressive replacement:

| Experiment | Agreement probability |
|---|---:|
| Same input, independent randomness | 1/2 |
| Distinct inputs, independent randomness | 1/6 |
| Same input, shared randomness | 1 |

The final control demonstrates that independence between executions matters. Sharing randomness can conceal an operation’s entire conditional variation.

Lean formalization · Lean verification · Native .obl model · Enumeration results

The entropy formula has a written proof. Its full Lean formalization and external novelty verification remain outstanding.

## G00239/G00237/G00236: 9:52 quantum recovery result
9:48 AM

Worked for 3m 53s

**The comparison-and-recovery investigation now extends into quantum information theory.** I derived a quantitative relationship between two sets of observable distinctions, their relative geometry, and the recoverability of an arbitrary quantum state.

The particularly interesting result is that orthogonality reappears as an optimal geometric condition for certifying recovery.

Read the six-page report — Two Bases and Quantum Recovery

### 1. The classical recovery condition survives

The preceding investigation established that two distinct inputs must never be capable of producing the same output if the output is to force the input.

That criterion extends to quantum channels, but an important additional requirement emerges.

A quantum operation can preserve every distinguishable classical label while destroying the relationships between those labels.

For example, consider a qubit operation that completely removes coherence in the $Z$ basis.

| Input | Output | Information preserved |
|---|---|---|
| $\lvert0\rangle$ | $\lvert0\rangle$ | Entirely |
| $\lvert1\rangle$ | $\lvert1\rangle$ | Entirely |
| $\lvert+\rangle$ | Maximally mixed | Lost |
| $\lvert-\rangle$ | Maximally mixed | Lost |

Testing the first pair alone would certify perfect classical recovery.

Testing the second pair exposes irreversible loss.

This is why the relationship between different families of distinctions becomes essential.

### 2. The quantitative recovery law

Take two orthonormal input bases, $A$ and $B$.

For each basis, measure the probability of incorrectly recovering its input label using the pretty-good measurement associated with the channel.

Call these errors $e$ and $f$.

Construct the matrix

$$M_{ij}=|\langle a_i,b_j\rangle|^2.$$

Let $s$ be its second-largest singular value.

Finally, let $D$ denote the entanglement infidelity of a single shared Petz recovery operation.

I derived the following bound for $s<1$:

$$\max(e,f)\le D\le\frac{e+f+2s\sqrt{ef}}{1-s^2}$$

The important feature is that both sets of observations constrain the same recovery operation.

When both errors vanish,

$$e=f=0,$$

we obtain

$$D=0.$$

Therefore, under the stated geometric condition, perfect recovery of the two families of distinctions forces perfect quantum recovery, including preservation of entanglement with an external reference.

The formula concerns the entanglement fidelity for the maximally mixed input. It is not itself a worst-case fidelity bound over arbitrary input states.

### 3. The quarter turn emerges again

For a qubit, choose two measurement directions separated by an angle $\theta$ on the Bloch sphere, with $0<\theta\le90^\circ$.

Then

$$s=\cos\theta.$$

The recovery bound becomes

$$D\le\frac{e+f+2\cos\theta\sqrt{ef}}{\sin^2\theta}.$$

If the two measured errors are equal, $e=f=\varepsilon$, this simplifies to

$$D\le\frac{2\varepsilon}{1-\cos\theta}.$$

| Separation | Recovery-error multiplier |
|---|---:|
| 5° | 525.6 |
| 15° | 58.7 |
| 30° | 14.93 |
| 45° | 6.83 |
| 60° | 4.00 |
| 75° | 2.70 |
| 90° | 2.00 |

At a quarter turn,

$$D\le e+f.$$

The dependence between the two measurements disappears from the upper bound.

This gives a precise operational interpretation of the quarter turn within this quantum model. It minimizes the worst-case amplification of the two observed errors.

The same condition in higher dimensions is mutual unbiasedness:

$$|\langle a_i,b_j\rangle|^2=\frac1d.$$

Then $s=0$, and the same simplified recovery bound applies.

The quarter turn here is between Bloch vectors. It is distinct from Hilbert-space vector orthogonality and the order-four binary permutation studied earlier. Establishing a forced identification between these structures remains a separate problem.

### 4. The bound is sharp

I constructed an explicit family of channels attaining equality.

Let

$$H=\cos(a)Z+\sin(a)X$$

and apply

$$\mathcal E(\rho)=(1-p)\rho+pH\rho H.$$

Choose $a$ between zero and the separation angle $\theta$.

The resulting quantities are

$$D=2p(1-p),$$
$$e=D\sin^2(a),$$
$$f=D\sin^2(\theta-a).$$

Substitution gives exact equality in the derived upper bound.

This demonstrates that the geometric dependence cannot generally be removed or uniformly tightened.

## G00233/G00231/G00230 — 9:55 rank-two reduction

**The quarter turn can be derived under a substantially weaker set of assumptions than the quantum model required.** We can remove the initially supplied angles, spatial geometry and quantum measurement apparatus.

I also found a generalization connecting minimum binary representational dimension, real linear dimension, reversal and recurrence.

Read the five-page report — When Four Steps Are Forced

### 1. Deriving the quarter turn

Begin with one binary distinction along a finite repeating orbit.

Represent its two possible values by +1 and -1. Let $T$ denote the operation that advances the reading by one composition.

Consider three successive readings:

$$A,\qquad B=TA,\qquad C=T^2A.$$

Supply only the following additional conditions.

- The successive signed readings span exactly two real dimensions.
- The second composition does not simply reproduce the original reading.
- The readings refer to common cases with shift-invariant positive weights.

Then necessarily,

$$T^2 A=-A$$

and

$$T^4 A=A.$$

Furthermore,

$$\langle A,TA\rangle=0.$$

Consequently, in the basis formed by the first two readings, the operation is represented by

$$T=\begin{pmatrix}0&-1\\1&0\end{pmatrix}.$$

**The operation is a quarter turn.**

The angle was never supplied.

It emerges from the binary restrictions, the common-record requirement and the two-dimensional closure condition.

### 2. Why the result is forced

Let

$$t=\langle A,B\rangle=\langle B,C\rangle$$

and

$$u=\langle A,C\rangle.$$

The rank constraint makes the determinant of the Gram matrix vanish.

$$\det\begin{pmatrix}1&t&u\\t&1&t\\u&t&1\end{pmatrix}=0.$$

Expanding,

$$(1-u)(1+u-2t^2)=0.$$

Excluding immediate two-step return leaves

$$u=2t^2-1.$$

Now impose the fact that all three readings are binary distinctions on common admissible cases.

Their pointwise products satisfy the inequalities

$$AB+BC-AC\le1$$

and

$$-AB-BC-AC\le1.$$

Averaging gives

$$u\ge2|t|-1.$$

Combining the two requirements,

$$2t^2-1\ge2|t|-1.$$

Therefore,

$$t^2\ge|t|.$$

Since $|t|\le1$, only three possibilities survive.

$$t\in\{-1,0,1\}.$$

The first two possibilities collapse the successive readings into one dimension.

The remaining possibility is orthogonality.

It forces $u=-1$, establishing reversal after two compositions and return after four.

The central correlation obstruction, reversal and four-step recovery implication passed Lean verification.

### 3. The higher-dimensional generalization

Let a binary word have exact period

$$N=2^a.$$

Consider two ways of measuring how much independent structure is required to represent all its shifted readings.

- $q$ is the binary dimension needed to generate the shifted readings using XOR and constants.
- $r$ is the real linear dimension of the corresponding signed readings.

I derived

$$\frac N2\le q\le r.$$

More importantly, equality in either minimum is equivalent to a single structural condition.

$$q=\frac N2\iff r=\frac N2\iff T^{N/2}A=-A.$$

In other words, **the minimum-dimensional realizations are precisely those that reverse every distinction halfway through the recurrence.**

This holds simultaneously across two different mathematical representations.

[Exact period table 2,4,8,16,32,64,128,256; respective minimum binary and real dimensions 1,2,4,8,16,32,64,128.]

The binary dimension here specifically concerns generation by XOR and constants. An unrestricted nonlinear decoder can use a smaller phase index. This distinction is essential to the theorem.

## G00224/G00223/G00222 — 9:58 reachability reduction and cost

### 2. Why the quarter turn is forced

Force gives a function $g$ such that

$$T(a,b)=(b,g(a,b)).$$

Reachability implies that the transition is onto. On the finite set of pairs, it is therefore injective.

No pair can be fixed, because a fixed pair could never reach the others.

Consequently,

$$g(0,0)=1,\qquad g(1,1)=0.$$

Injectivity requires that the two values with the same second coordinate produce different successors.

Hence

$$g(1,0)=0,\qquad g(0,1)=1.$$

The entire operation has been determined.

| Current pair | Next distinction | Next pair |
|---|---|---|
| 00 | 1 | 01 |
| 01 | 1 | 11 |
| 11 | 0 | 10 |
| 10 | 0 | 00 |

Only now introduce the signed representation.

$$x=(-1)^a,\qquad y=(-1)^b.$$

The forced transition becomes

$$(x,y)\mapsto(y,-x).$$

Its matrix is

$$T=\begin{pmatrix}0&1\\-1&0\end{pmatrix}.$$

The quarter turn has emerged from the discrete operation.

Furthermore, the unique invariant probability distribution on this single finite orbit is uniform. Under that distribution,

$$\mathbb E[x]=\mathbb E[y]=0,$$
$$\mathbb E[xy]=0,$$

and

$$H(a)=H(b)=H(b\mid a)=1.$$

Thus uniformity, orthogonality and maximal binary conditional entropy follow together once the invariant distribution is requested.

### 3. What happens when we remove reachability?

I tested the competing rule

$$T(a,b)=(b,a).$$

It is reversible. All four input pairs can be supplied. The uniform distribution is preserved. The pair determines its successor.

But its orbits are

$$00\to00,$$
$$11\to11,$$
$$01\leftrightarrow10.$$

There is no four-cycle.

This counterexample identifies the load-bearing requirement precisely.

**Maximal entropy, force and reversibility alone do not select the quarter turn. Reachability across the entire pair space does.**

Whether that reachability follows from a more primitive Obelisk requirement remains open.

### 4. The surprising higher-dimensional obstruction

Now extend the construction to $k$ consecutive binary readings.

Require one orbit to visit every possible $k$-bit window before repeating.

This is the classical binary de Bruijn condition.

For a reversible shift, the appended distinction necessarily has the form

$$a\oplus g(u),$$

where $a$ is the oldest distinction and $u$ contains the remaining $k-1$ distinctions.

[The last column heading clips after "Complete cycles exact half revers…"; data: k=2 4 states 1 complete cycle 1 satisfying; k=3 8/2/0; k=4 16/16/0; k=5 32/2048/0.]

The obstruction holds for every $k\ge3$.

[Right-clipped display equation.]

The reason is parity.

A single cycle of even length is an odd permutation. For $k\ge3$, rotating the coordinate positions is an even permutation, so the feedback function $g$ must have odd weight.

But exact half-period reversal would require

$$g(u)=g(\overline u).$$

The arguments occur in complementary pairs, forcing even weight.

Contradiction.

At two bits, the coordinate rotation itself is odd. The obstruction disappears.

### 5. The exact computational cost of full coverage

The same argument yields another sharp result.

With binary AND charged, and XOR, constants and copying free, the minimum number of paid operations needed for one direct update among all complete binary-window cycles is

$$C_{\min}(k)=k-2,\qquad k\ge2.$$

The four-cycle is the largest complete binary-window cycle requiring no paid nonlinear operation in this model.

The mathematical antecedents include established de Bruijn sequence properties and linear feedback constructions. The underlying combinatorics have substantial prior art. I am treating this as a foundational reduction within Obelisk, without claiming a new external priority result.

## G00199/G00198/G00196 — 10:14 fixed-frequency isolation; prior 10:10 stability answer ended

**Holding the frequencies fixed changes the conclusion fundamentally.** We can now establish conditions under which almost-minimum predictive storage forces *exactly* the optimal observable law.

Read the five-page theorem, proof and extremal construction on iPhone

### 1. A discontinuity between approximate and exact recovery

Let

- $\Delta$ denote excess predictive storage above the optimum, in nats.
- $\gamma$ denote the smallest positive transition frequency of the benchmark process.
- $L$ denote its entropy-rate advantage over the actual process.

For stationary ergodic observations with fixed symbol frequencies, directed change frequencies and minimum run lengths, I obtain the following sufficient condition:

$$2\left(\sqrt{\frac\Delta2}+\Delta\right)<\gamma\implies L=0$$

The conclusion is stronger than equality of entropy rates. The entire observable probability law must coincide with the benchmark.

In plain English, **there is a forbidden interval between optimal predictive memory and genuinely different ergodic behavior.**

The previous stability result allowed the observed frequencies themselves to change. Fixing them reveals this additional rigidity.

### 2. What happens without ergodicity?

A second result characterizes how the rigidity can fail.

A process can contain a rare component that follows a completely different permanent pattern. As the storage budget $\delta$ approaches zero, the greatest possible entropy-rate shortfall satisfies

$$\sup_{\Delta\le\delta}L\sim C\frac\delta{\log(1/\delta)}$$

for a strongly connected benchmark with genuine randomness.

The constant $C$ has an explicit structural meaning:

$$C=\max_{\text{directed cycles }P}\frac1{|P|}\sum_{e\in P}-\log Q(e),$$

where $Q(e)$ is the conditional probability assigned to transition $e$.

**The extremal exception is a periodic orbit maximizing average surprise under the ordinary predictive law.**

This connects predictive storage, entropy, recurrence and the arithmetic of directed cycles in one optimization.

### 3. The quarter turn reappears independently

Consider binary observations with minimum repetition length two and equal conditional change probability $p$ whenever a change is permitted.

Two exceptional patterns compete.

| Pattern | Average surprise |
|---|---|
| Permanent observation 0000… | $-\log(1-p)$ |
| Quarter-turn orbit 00110011… | $-\frac12\log p$ |

Their crossover occurs exactly when

$$p=(1-p)^2.$$

Consequently,

$$p_* = \frac{3-\sqrt5}{2}=\frac1{\varphi^2}.$$

where $\varphi$ is the golden ratio.

- Below $p_*$, the quarter-turn orbit is the extremal exception.
- Above $p_*$, the constant orbit is the extremal exception.
- At $p_*$, both have identical average surprise.

This is particularly interesting because the earlier maximum-entropy calculation for minimum repetition length two also selects $1/\varphi^2$.

The same value therefore appears through two optimization problems. One maximizes entropy rate. The other balances the exceptional periodic behaviors.

## G00194/G00193/G00191 — 10:17 additional occupancy selection

**The golden-ratio coincidence generalizes. And the generalization has revealed a second selection principle that distinguishes otherwise equally surprising periodic behaviors.**

Read the five-page mathematical report and proof on iPhone

### 1. The golden ratio belongs to a much larger construction

For any finite, strongly connected directed graph of admissible continuations, let $A$ be its adjacency matrix and let

$$Ar=\lambda r,\qquad r>0.$$

The maximum-entropy transition probabilities are

$$P_{ij}=\frac{A_{ij}r_j}{\lambda r_i}.$$

Along every permitted closed path of length $n$, the intermediate ratios cancel:

$$\prod_{k=0}^{n-1}P_{i_ki_{k+1}}=\lambda^{-n}.$$

Consequently, **every periodic orbit has precisely the same average surprise.**

$$\frac{-\log P(orbit)}n=\log\lambda$$

This explains the earlier coincidence. Maximum entropy and equalized periodic surprise are intimately related.

This part is established mathematics, originating in Parry’s intrinsic Markov chains and subsequently developed in maximum-entropy random walk theory.

For binary observations with compulsory repetition length $m$, the construction specializes to

$$\lambda^m=\lambda^{m-1}+1.$$

| Minimum repetition $m$ | Growth factor $\lambda$ | Entropy-maximizing change probability |
|---:|---:|---:|
| 1 | 2.000000 | 0.500000 |
| 2 | 1.618034 | 0.381966 |
| 3 | 1.465571 | 0.317672 |
| 4 | 1.380278 | 0.275508 |
| 5 | 1.324718 | 0.245122 |

The golden ratio emerges at $m=2$. The plastic constant emerges at $m=5$.

These constants follow from the permitted continuations. Their appearance alone does not establish a physical law.

### 2. The additional Obelisk result

The prior calculation left an important question unanswered.

When all periodic orbits have the same average surprise, which one produces the greatest entropy-rate disturbance for a given small amount of additional predictive memory?

I obtain a stronger reduction than the previous asymptotic result.

**For sufficiently small positive storage budgets, the entire optimization reduces to comparing individual simple cycles.**

Under the stationary, fixed-frequency assumptions of the preceding study, the optimizing process can be constructed from two components:

1. One exceptional periodic orbit.
2. An adjusted maximum-entropy process preserving the required aggregate frequencies.

There is no advantage from an arbitrary mixture of more complicated exceptional behaviors in this regime.

The proof uses the previous isolation result, decomposition of stationary flows into cycles, entropy concavity and a quantitative comparison controlling mixtures of nearly tied candidates.

### 3. A second invariant breaks the tie

Let $v$ be the stationary distribution of the ordinary predictive record, and $u_P$ the distribution of record positions along a simple periodic orbit $P$.

Define

$$I_P=D_{\mathrm{KL}}(u_P\|v)$$

This measures how differently that orbit occupies the available records.

When two cycles have the same positive average surprise $C$, the cycle with larger $I_P$ eventually produces the larger entropy-rate shortfall for a fixed sufficiently small storage budget.

More precisely, writing $t=\log(1/\delta)$,

$$L_P(\delta)=\frac{C\delta}{t+\log t+1-I_P+o(1)}$$

The first selection criterion is surprise per continuation.

The second is the distribution of retained distinctions across the orbit.

### 4. The quarter turn versus permanence

This produces an unexpected answer to our earlier question.

At the golden-ratio transition, compare

- The permanent observation 000000…
- The quarter-turn orbit 00110011…

Their average surprise is identical. Their storage behavior differs.

For general minimum repetition length $m$, at the maximum-entropy transition,

$$I_{\mathrm{permanent}}-I_{\mathrm{periodic}}=\log(2m)+\frac{m-1}m\log p>0.$$

Thus:

| Regime | Extremal exceptional behavior |
|---|---|
| Change probability below the golden-ratio threshold, $m=2$ | Quarter turn |
| Exactly at the golden-ratio threshold | Permanence, by the second criterion |
| Above the threshold | Permanence |

The quarter turn remains structurally significant. Its extremality depends on which quantity is being optimized.

## G00188/G00186/G00183/G00181 — 10:20 arithmetic bridge

**There is now a direct arithmetic bridge into the entropy and predictive-memory results.** It involves equal sums of powers, binary digit parity, periodic orbits and the exact recovery of distributions from finite observations.

Read the four-page theorem, construction and proof on iPhone

### 1. A finite comparison theorem

The previous result reduced the small-storage optimization to choosing between periodic orbits. Two quantities initially determined the winner:

1. Average surprise per continuation.
2. The divergence between the orbit’s occupancy and ordinary record occupancy.

I have extended that comparison to resolve arbitrarily deep ties.

For a cycle of length $n$, let $F(e)$ denote its underlying stationary edge frequency and $v(z)$ its stationary vertex frequency. Select a position uniformly around the cycle and define

$$X=\frac1{nF(e)},\qquad Y=\frac1{nv(z)}.$$

The complete comparison proceeds in the following order.

| Priority | Quantity |
|---:|---|
| 1 | $\mathbb E\log(X/Y)$ |
| 2 | $\mathbb E\log Y$ |
| 3 | $\mathbb E(X-Y)$ |
| 4 | $\mathbb E Y$ |
| 5 | $\mathbb E(X^2-Y^2)$ |
| 6 | $\mathbb E Y^2$ |
| 7 | $\mathbb E(X^3-Y^3)$ |
| 8 | $\mathbb E Y^3$ |
| … | Successive paired powers |

The first unequal entry determines the eventual winner at sufficiently small equal storage budgets.

More importantly, **the procedure terminates.**

For two cycles of lengths $n$ and $m$, it suffices to check through power

$$k=n+m-1.$$

If all those comparisons tie, their storage and entropy-loss curves coincide exactly on the common small-budget branch.

This is a finite recovery theorem for the optimization itself.

### 2. Binary parity enters the construction

The next question was whether only the first few comparisons ever matter in practice.

The answer is no.

For every positive integer $k$, I constructed a stationary system containing two globally competing periodic orbits that agree through all preceding power comparisons and first separate at power $k$.

The construction begins by partitioning integers according to the parity of the number of ones in their binary representation.

This is the classical Prouhet–Thue–Morse construction, which produces equal sums of powers.

Its generating polynomial is

$$P_k(z)=z\prod_{i=0}^{k-1}(1-z^{2^i}).$$

The zero at $z=1$ has multiplicity exactly $k$.

That multiplicity determines how many successive arithmetic distinctions remain invisible.

**The additional construction**

Given the two Prouhet sets $A,B$, form two lists, preserving multiplicities:

$$U=A\sqcup 2B,\qquad W=B\sqcup 2A.$$

They have identical products. Their power-sum differences satisfy

$$\sum_{u\in U}u^j-\sum_{w\in W}w^j=(1-2^j)\left(\sum_{a\in A}a^j-\sum_{b\in B}b^j\right).$$

This preserves the earlier power-sum coincidences while additionally forcing equality of logarithmic averages.

That additional equality is exactly what the entropy comparison requires.

### 3. A concrete example

Take

$$U=(1,4,4,6),\qquad W=(2,3,2,8).$$

| Arithmetic observation | U | W |
|---|---:|---:|
| Cardinality | 4 | 4 |
| Product | 96 | 96 |
| Sum | 15 | 15 |
| Sum of squares | 69 | 81 |
| Sum of cubes | 345 | 555 |

The first distinguishing information appears at the second power.

I embedded these lists into the transition probabilities of two competing cycles within a single stationary system. The underlying stationary vertex masses agree. Both cycles maximize average surprise.

Their entropy-rate losses separate only at order

$$\left(\frac\delta{\log(1/\delta)}\right)^3$$

as the excess storage budget $\delta$ approaches zero.

For arbitrary $k$, the construction produces separation at order

$$\left(\frac\delta{\log(1/\delta)}\right)^{k+1}.$$

Thus the order at which a distinction becomes observable can be prescribed arithmetically.

### 4. The connection to Obelisk

| Foundational operation | Mathematical realization |
|---|---|
| Distinct admissible possibilities | Two periodic continuations |
| Shared reading | Equal products and lower-order moments |
| Failure of recovery | Both possibilities occupy the same reading fibre |
| Additional distinguishing observation | First unequal power sum |
| Minimum repair within this ordered family | The first separating moment |
| Complete recovery | Finite determination of the underlying distributions |
| Observable consequence | Separation of entropy-rate loss at the corresponding order |

The distinction between these cycles can remain invisible to an arbitrarily long initial sequence of observations, even though an exact finite recovery guarantee exists for each fixed system.

That gives us both sides of the result:

- **Every fixed finite system admits a finite sufficient comparison.**
- **No universal fixed number of these moment comparisons suffices across all finite systems.**

### 5. Verification

| Verification | Result |
|---|---|
| Exact arithmetic constructions | k=1 through 12 passed |
| Largest constructed competing lists | 4,096 entries each |
| Explicit stationary-flow checks | k=1 through 6 passed |
| All competing simple cycles in those constructed systems | Passed |
| Native .obl distinguishing-moment checks | k=1 through 5 passed |
| Lean finite moment recovery | Passed |
| Lean equal-product identity | Passed |
| Lean power-sum transformation | Passed |
| Full analytic theorem in Lean | Outstanding |
| External novelty determination of the combined result | Outstanding |

The Prouhet construction and finite-support moment recovery have classical antecedents. The specific embedding into stationary predictive-memory optimization, together with the finite comparison rule and arbitrarily delayed entropy separation, is the contribution requiring independent novelty investigation.

[Closing chain visible in G00181: Binary digit parity → polynomial zero multiplicity → equal sums of powers → indistinguishable records → periodic continuation → entropy and predictive storage → order of observable separation.]

It does not yet establish a connection to Beal, the Riemann zeros, gravity or physical decay. It establishes something more immediately testable within the current framework: **arithmetic structure can determine exactly how deeply a distinction is concealed in an information-theoretic system, and at which order that distinction becomes recoverable.**

10:20 AM
