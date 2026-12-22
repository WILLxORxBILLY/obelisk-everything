# Diagonal concentration and two-copy Pauli disagreement

**The unrestricted $1/e$ problem remains open.** There is a new necessary condition for any persistent excess, an exact reference-state optimum at three directions, and a reversal between peak probability and cumulative concentration at five directions.

[Proof](Proof.md) · [Interactive experiment](explore.html) · [Lean](Probe.lean) · [Audit](audit.txt) · [Obelisk](native_bell.txt) · [Rank comparison](rankcheck.txt)

## A broader sufficient test

Let $M=2^{r-1}$, $k=Mr$, $S=M(\log r)^\gamma/r$ for $0<\gamma<1/10$, and $\rho=T^{2k}/\operatorname{Tr} T^{2k}$. The real signed operator $T$ is the sum of the incidence Paulis divided by $M\sqrt r$. The [earlier power reduction](../../../../Prefix.md) identifies the unrestricted scaled absolute far-pair optimum with $\max_\sigma\|T\|^2+o(1)$. The product lower limit is $1/e$.

An independent reference allows us to compare primal and dual Pauli signs simultaneously. Measure $Z_i\otimes Z_i^t$ at each site and $R_j\otimes R_j^t$ at each center on $\rho\otimes\tau^t$. The transposes implement the conjugate basis. Call an edge a conflict if both endpoints are negative, and let $d$ count conflicts. The observer can discard a predetermined $o(Mr)$ set of edges. For a signing with $\|T\|\ge e^{-1/2}+\delta$ along a subsequence, the [written theorem](Proof.md) gives, for **every fixed** $C,D>0$, eventually along that subsequence,
$$
 \max_\tau \Pr\{d\le CrS\}\le e^{-DS}.
$$
The reference can be any density matrix. It is fixed before the measurement. The theorem also applies to an equivalent test using the expected weight $e^{-d/r}$.

A nearly complete compatible list with a fixed forecast is included by choosing the matching reference and ignoring uncovered edges. The new test also accepts outcomes with many disagreements on opposite sides if few of them meet. It can be optimized by one positive operator on the reference register. For an all-Z string $x$ and zero permitted conflicts on the full graph, its probability is
$$
 \sum_a 2^{-|N(a)|}\rho_{x\oplus a,x\oplus a},
$$
where $N(a)$ is the union of the stars through the sites in $a$. This includes the diagonal atom at $x$. The earlier [scattered set criterion](../Proof.md#4-scattered-outcomes-and-a-logarithm-more-probes) remains available separately. We do not infer a single large atom from a large cumulative mass.

The proof uses the $2^{-M}$ upper bound on each Bell atom, sparse sampling of the disagreement labels, a regular graph cut count, and the previously proved sparse star estimate. It only needs to control the propagated vectors reached from the selected event. This bypasses a uniform compression bound on the entire low-conflict subspace, which can include highly concentrated Bell vectors.

## Optimizing compatible lists at five directions

![Eight-bit diagonal concentrations by rank](rank.png)

[All orbit representatives and rational masses](lists.json) · [Exhaustion](lists.py) · [Half-mass sizes](lists.txt)

Here $r=5$, $M=16$, and the signing is flat. Its global norm optimality is unknown. We examined all **254,475** compatible subsets including the empty one, in 288 symmetry classes. A list is an independent selection among the specified $Z_i,R_j$ generators, with no added Clifford basis choices. A full list has to be all Z or all R. Indeed an independent set of size $M$ in a connected regular bipartite graph meets every edge exactly once, forcing a color class. Shorter lists are partial joint measurements. There are 1,670 inclusion-maximal lists, only 176 of which were used in the [preceding ten-bit experiment](../README.md).

For every size where both types occur, a single-side list wins at rank one. This does not imply that it wins at higher ranks. Among 44,240 lists of eight bits, the optimum over sets of strings depends on their allowed number.

| Number kept | Best single side | Best mixed | Better type |
|---:|---:|---:|---|
| 1 | 12.67304% | 6.95698% | Single side |
| 64 | 63.76222% | 73.11814% | Mixed |

The mixed rank-64 example uses sites $2,3,4,5$ and centers $8,9,14,15$ in deleted-coordinate labels. All 64 strings are selected by probability. This is an optimized mass, with no decoder or prediction claim. The two gaps exceed 5.715 and 9.355 percentage points respectively, even allowing the numerical error. The minimum number of strings needed for half mass, optimizing the list at each size, is 21 at eight bits, 65 at ten, 167 at twelve and 1,087 at sixteen.

**Enumeration and precision.** For each site subset $I$, let $J$ be the complement of its neighborhood. Exactly $2^{|J|}$ center subsets are allowed. We enumerate inclusion-maximal pairs by the double-complement criterion, quotient by even translations, coordinate permutations and the [transpose symmetry](../../Proof.md#1-two-lists-of-bits-and-a-transpose-symmetry), and visit all deletions recursively. Occupied orbits are disjoint and their total is independently checked against the displayed counting rule. The integer fixed-point propagator [mixed5.py](mixed5.py) computes 151 column representatives at power 160. For each maximal orbit we extract all products of R signs conditional on the Z rows and invert the Walsh transform. Odd products vanish by parity. Smaller laws follow by summing paired entries. The [rounding proof](../README.md#numerical-controls) gives TV radius $5/67108864$ per list. Marginalization cannot increase it. Taking a maximum of a single event probability over lists and events costs one radius. We use two for a difference. Integer comparisons enclose the half-mass thresholds, with exact one-bit symmetry at size one. Uncalibrated equality within a radius is not used to rank close policies.

## Optimal independent reference

![Bell event probabilities for the maximizing small cube](overview.png)

For $r=3$ the [previous exact certificate](../../../../../../README.md#exact-finite-checks) identifies the unique maximizing class modulo row and column sign changes. Our [integer test](bell.py) covers all 32 classes. Pauli conjugations implementing these sign changes preserve the optimized event by conjugating the reference as well. The all-positive representative at $k=12$ has exact best zero-conflict probability
$$
 \boxed{\frac{4855624469161}{18397059969480}=0.263934806823\ldots}.
$$
In the computational basis the unique maximizing reference up to phase has amplitudes $-3/\sqrt{24}$ at weights zero and four, $1/\sqrt{24}$ at weight two, and zero otherwise. The [factorization](refine.txt) of the integer reference operator has a simple largest root and the [direct vector check](refine.py) verifies attainment. Every other signing class has optimum below 0.2552 by rational trace bounds $\operatorname{Tr}U^{65}/\operatorname{Tr}U^{64}\le\lambda_{\max}\le(\operatorname{Tr}U^{128})^{1/128}$ for the positive reference operator. That unique ordering of the winner is a finite result. The identical-copy test has a different winner.

For $r=5$, [Walsh convolution](five_diag.py) tests all 65,536 computational references using the diagonal table from the independent power-80 purification. The maximum occurs at the all-zero and all-one strings by an interval-separated gap and complement symmetry. It is $0.0579947220$ within $10^{-9}$. The R optimum is equal by transpose symmetry of the flat signing and edge transposition. [A coherent reference](coherence.py) beats this by more than $7\cdot 10^{-8}$ in probability. This small gain concerns the auxiliary Bell event alone.

To check the last claim, let $U$ be the zero-conflict operator from [§2](Proof.md#2-three-equal-descriptions), $v=\sum_{|x|=2}|x\rangle$ and $s=\Re\langle 0|U|v\rangle$. Across the 120 pairs there are two orbits distinguished by physical distances two and four. For $d=x\oplus y$ the entry $U_{xy}$ is a sum over $a$ with $\operatorname{supp}(A^t d)\subseteq N(a)$ of
$2^{-|N(a)|}(-1)^{a\cdot d}\rho_{x\oplus a,y\oplus a}$.
This follows by summing allowed Z phases. Symmetrize rounded entries. Each off-diagonal real entry is half the difference of event probabilities on the two normalized plus and minus superpositions. The same trace error bound as for the joint tables therefore gives uncertainty at most $5/67108864$ per entry, including normalization. [The calculation](coherence.txt) gives $s\ge0.0007128$. With $p=U_{00}<0.058$, $t=10^{-4}$, the normalized vector proportional to $|0\rangle+t v$ has gain $(2ts+t^2\langle v|U|v\rangle-120t^2p)/(1+120t^2)>7\cdot10^{-8}$ by positivity. The exact optimum for this dimension is open.

## Verification and scope

Run `bash finish.sh` here using the saved replays or `bash finish.sh replay` to rerun them. Dependencies are Python with NumPy, SciPy and SymPy, Node, macOS sips, the existing Lean cache and the installed Obelisk programs. The source scripts execute within this study. [Canon queries](canon.txt), [signature extracts](sig.txt), [inherited tests](replay.log), [mixed tests](prior.log) and the [pinching counterexample](pinch.txt) were checked. The older floating orthogonality check reproduced its saved output with runtime warnings. Its separate integer test passed. We do not assume entropy loss is paid by one-mode pinching, ordered prefix domination, or a bound on the worst direction from an average gain.

[Lean 4.36.0](lean.txt) ran one file with one worker and warnings as errors. [Probe.lean](Probe.lean) contains 22 checked declarations plus two imported axiom checks. It covers the graph accounting, polarization, spectral propagation and event bound under the local step hypothesis, eigenbasis optimization, recovery and scalar certificate implications. [Axiom receipt](probe.txt). The entropy, Pauli realization, uniform asymptotics and application of the inherited sparse result are written deductions. The finite matrix and enumeration calculations are Python checks. This is not a complete Lean proof of the unrestricted bound. [Visual checks](visual.txt) use a mock DOM. No Lake builds or writes to earlier studies.

## 1. What the record forced

If a persistent energy excess exists, even the best independent reference must give probability below every $e^{-DS}$ for $O(rS)$ conflicts. In the small cube the optimized reference succeeds strictly more often than any full compatible string. In the flat five-cube, maximizing a diagonal atom and maximizing a collection of atoms can favor different types of lists.

## 2. What it did NOT force

Take the three-direction maximizing prefix and conjugate it by $Z_0$. This changes the signing by a row flip and leaves the entire Z diagonal fixed. Against the original prefix as fixed reference, zero-conflict probabilities are $0.1815511462$ and $0.1688858431$. [Exact fractions and native receipt](native_bell.txt). The fixed reference is essential. Reoptimizing it gives the same optimum in this pair. Neither this collision nor the rank reversal supplies a large-dimension energy witness.

## 3. Exact minimum repair

On the two supplied maximizing prefixes, if the target is which side of 0.17 the fixed-reference probability lies on, zero additional bits fail and one bit reporting that comparison suffices. This is an exact distribution-level repair. It grants no error-free one-shot identification. [Local quantum check](bell-native/comparison.out.json) uses the first fifteen diagonal effects, with the last fixed by normalization, and the Bell event effect. [Local recovery](bell-native/repair.out.json) and [core replay](bell-native/repair-replay.out.json) check the two records. The core also verifies a separate rational phase control.

## 4. Next foundational reduction

For one maximizing signing per sufficiently large odd dimension, prove a lower bound $e^{-O(S)}$ on the largest eigenvalue of the positive operator
$$
 2^{-M}\sum_{F} e^{-d(F)/r} W_F^*\rho W_F.
$$
Here $W_F=Y^a Q^b$ for the two endpoint masks. A fixed deletion of $o(Mr)$ edges is allowed. The [soft test](Proof.md#5-a-smooth-version-and-its-limitations) would then exclude every fixed advantage. The atom cap alone cannot supply that lower bound, as the maximally mixed control shows. Failure of the sufficient test would not prove an energy advantage.
