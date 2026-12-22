# The First Mark Theorem

**Verdict on compulsory observation from perfect pairings alone — refuted.** The same two perfect pairings, the same ordered product, the same moving microscopic state and the same initial visible register admit both eternal silence and a first mark at any prescribed positive depth. The mark can be internal. Its selection requires structure that the pairings leave undetermined.

**The positive result** is a sharp law of memory. If a fixed autonomous unitary makes a first mark perfectly readable through step N, the system must distinguish every age from 0 through N by orthogonal states. A first mark requires exactly N+1 total Hilbert dimensions for this task. Preserving either of two initially possible internal signs in the displayed record costs exactly 2(N+1) for the two specified traces. A permanent probability advantage is also impossible in finite dimension.

[Single Lean source](FirstEvent.lean) · [Axiom inspection](FirstEvent.log) · [Native receipts](native.log) · [Verification audit](audit.log)

## 1. What the record forced

### The One-Way Register Theorem

A perfect pairing is a fixed-point-free involution. The six-site device has two distinct such pairings. A history visits the sites obtained by applying its letters from left to right. The inherited seven-corner register records which centers of a three-site arc still fit all visited sites. In order, these are the current site's port-1 neighbor, port-0 neighbor and the current site itself.

The same three bits answer whether the walk would remain covered after appending 10, 01 and 110. That future interpretation is proved in Centers.threeProbes. The blank register is 111. The empty candidate set 000 means escape. A first write is the transition out of 111. It is distinct from escape and from the later act of consulting a register.

The two active updates and an explicit idle option have the following form.

    0       (a,b,c) ↦ (0,c,b)
    1       (a,b,c) ↦ (c,0,a)
    idle    (a,b,c) ↦ (a,b,c)

At the first active step, 111 becomes 011 or 101. Its first coordinate identifies the port. Each later update preserves or decreases the number of surviving centers. No legal active update outputs 111.

Let the same autonomous rule govern every step. If it sends a port from a blank state at depth k, then for every depth i

    blank(i)  ↔  i < k+1.

The reverse implication follows by tracing a blank state backward. Its predecessor had to be blank and idle. The forward implication follows because no update after the write can recover 111. Thus the first write is unique if it occurs. The time index here counts iterates of one rule. The rule takes no time input.

[Origin.first and Origin.irreversible](Origin.lean) · [Event.threshold and Event.unique](Event.lean)

### The Identity Loop Theorem

Consider the strongest possible endpoint record, the complete action of a word on **every** starting state. The following six words act as the identity for any two involutions on any set, including infinite sets. Adjacent equal letters cancel until the word is empty. Yet in the hexagon monitor their records differ.

| Word | Complete endpoint action | Center register | Still covered |
|---|---|---|---|
| Empty | Identity | 111 | Yes |
| 000000 | Identity | 011 | Yes |
| 111111 | Identity | 101 | Yes |
| 100001 | Identity | 100 | Yes |
| 000110 | Identity | 010 | Yes |
| 001001 | Identity | 000 | No |
| 000011 | Identity | 001 | Yes |

Six is the earliest length at which a walk from site 0 can return there having escaped. Return.short checks every smaller length in Lean. Even a supplied clock leaves six distinct responses at the same depth.

There is a stronger algebraic obstruction. Assume two globally available microscopic maps F₀,F₁ satisfy Fᵦ² = I. Suppose a register r on their common state space satisfies r(Fᵦx) = Tᵦ(r(x)) at every state for both choices. Apply the word 010010. It cancels to the identity by three nested reversals. Its first three monitor updates already annihilate **every** triple. Hence r(x)=000 for all x. This argument uses no finiteness, probability, or initial condition.

This rules out implementing the cumulative register as a state function of the two unmodified involutions with both moves globally enabled. A reversible recorder may enlarge the dynamics, change which actions are enabled, or implement a reverse step that removes a mark. The proof makes the hypothesis explicit.

[Return.cancel, Return.anyPair, Return.noProjection and Return.short](Loops.lean)

### The Finite Reversible Silence Theorem

For an arbitrary autonomous hidden-state device, require the stated site and register updates on each step. On a finite state space with bijective dynamics, summing the rank of the register over every state gives the same total before and after applying the dynamics. Every summand is nonincreasing. Hence each rank is constant, and a blank state cannot write. This includes hidden controllers of any finite size.

Actual movement can coexist with a constant monitor. Origin.runner applies the port-0 pairing at every step, moves from each site to a distinct site, and maintains 011 forever. It starts already marked. A different counterexample below starts blank and its microscopic state moves forever.

[Origin.closed, Origin.noStart and Origin.motion](Origin.lean)

## 2. What it did NOT force

### The Origin Symmetry Theorem

For a concrete autonomous model take X = ℤ × {0,1}. Define

    A(m,b) = (−m,1−b)
    B(m,b) = (1−m,1−b).

Both are perfect pairings. Even granting a fixed order, the resulting reversible product is

    F(m,b) = B(A(m,b)) = (m+1,b).

Compare two physical couplings.

* In the silent device, every visible signal is idle. The visible site stays 0 and the register stays 111. Every microscopic state changes on every application of F.
* In the writing device the signal is idle for m < −1. At m = −1 and thereafter it sends b. The visible site alternates along that edge once activated. The register becomes 011 or 101. The transition functions contain no observer, time argument or reset.

Prepare either at (−t,b), with t positive. Both start at site 0 with register 111. The first remains blank and the second first writes at depth t. The same preexisting sign b is encoded in the latter's mark. The writing device has a hidden counter, a chosen origin, and a coupling to the visible register. It does not generate a random outcome from a unique undifferentiated state.

Why is the origin additional? For every integer n, translate the b=0 sheet by n and the b=1 sheet by −n. This bijection commutes separately with A and B. Flipping the two sheets also commutes with both. These symmetries act transitively. Every state label invariant under all automorphisms preserving the two named pairings is constant. Therefore the crossing m=−1 to m=0 is unavailable as an intrinsic distinguished event of this unpointed system. Choosing a reference point changes the hypotheses.

The complete microscopic motion is still invertible. Given (m,b) its predecessor is (m−1,b). The visible register's persistent change tells us nothing by itself about the destruction of microscopic information.

[Line.perfect, Line.reversible, Line.noOrigin and Line.program](Line.lean) · [Event.scheduled and Event.undecided](Event.lean)

### The Symmetric Start Theorem

In the six-site model consider a deterministic policy whose only inputs are the current site and register. It can idle, send 0 or send 1. At (0,111) a policy that idles remains there forever. A policy that sends immediately leaves the blank state. There is no third possibility of a deterministic delayed start without another input or hidden state.

Reflecting the hexagon at site 0 exchanges the two ports and swaps the first two coordinates of the register. The starting configuration is fixed. A deterministic policy respecting that exchange has to choose a signal fixed by the exchange. Only idle qualifies. Designating a named port, permitting a stochastic choice, or using a coherent superposition changes this restriction. The quantum bounds below do not rely on this deterministic argument.

The repository's port-only sentence and a pair of perfect matchings are separate formal objects. Return.seedCases uses the guarded Seed.both witnesses for Obelisk.One.Axiom. On two ports the identity and the flip both satisfy that sentence. This small model has no three distinct ports. The six-site and integer-line witnesses independently handle nontrivial perfect matchings.

[Origin.covariant, Origin.silence and Origin.alternatives](Origin.lean) · [Return.seedCases](Loops.lean)

## 3. Exact minimum repair

### The Missing Decision Theorem

The recovery statements use Obelisk.recovery_iff_constant_on_fibres directly. A target admits a decoder on the attained records exactly when equal records imply equal targets.

| Known record | Requested answer | Attained minimum |
|---|---|---|
| Two pairings and the blank visible configuration, over all deterministic policies | Will it start immediately? | Two symbols, one bit |
| Active start with an unspecified port | The first marked register | Two symbols, the port itself |
| Complete endpoint action | All future confinement tests | Seven symbols |
| Endpoint action and depth on the six displayed nonempty loops | All future confinement tests | Six symbols |
| Same visible blank state for all waiting depths on the line | Entire future blank/marked profile | Countably many symbols |

For the first row, the idle and port-0 policies collide. The activation bit itself decodes the answer. This is a cost of recovering a decision, not a physical mechanism obligating an interaction. In the next row the register's first bit identifies the port. In the loop rows every member of the same-action family has a distinct future profile. Use its register as the supplementary tag. In the last row two different waiting depths disagree at the earlier first-write time. The remaining waiting depth is an attaining tag, and no finite tag suffices.

[Origin.decision, Origin.bit, Origin.oneBit and Origin.exchange](Origin.lean) · [Return.allLost, Return.sameTime, Return.minimum and Return.attained](Loops.lean) · [Line.forecast, Line.unbounded and Line.sufficient](Line.lean)

### The Orthogonal Ages Theorem

Fix one unitary U on a complex Hilbert space, an initially normalized state x, and one time-independent sharp readout. The readout consists of two linear branches into a common output space whose inner products sum to the original inner product. Assume the outcome is certainly blank through step t−1 and certainly marked at each step from t through N, with 1 ≤ t ≤ N. Each read is a possible test at that depth, without intermediate measurements being supplied as part of the evolution.

Write vᵢ = Uⁱx. Any pair of states on opposite sides of the transition is orthogonal, since the two wrong-output amplitudes vanish. For each lag k between 1 and N choose

    r = max(0,t−k).

Then r < t ≤ r+k ≤ N. Therefore

    ⟨v₀,vₖ⟩ = ⟨vᵣ,vᵣ₊ₖ⟩ = 0.

Time-translation invariance of inner products now gives ⟨vᵢ,vⱼ⟩=0 for every distinct i,j in the window. There are N+1 orthogonal unit vectors. A cyclic permutation of N+1 basis states, with the last N−t+1 states marked, attains this dimension. At step N+1 it returns to the initial state. This last step is outside the promised window.

Event.equivalence derives the hypothesis from the native seven-corner update and a single actual write. Event.minimum and Event.realize prove the exact dimension **N+1**. This counts the total system implementing the prescribed blank/used trace. It need not simulate unspecified additional degrees of freedom.

[Age.ages, Age.lower and Age.upper](Age.lean) · [Event.equivalence through Event.allDepths](Event.lean)

### The Two-Sign Clock Theorem

Require one common unitary and the same fixed readouts for both preparations (−t,0) and (−t,1) of the writing model. Read both whether a mark exists and the first bit of the register. Together they distinguish the three possible displayed triples for these runs.

The lag argument applies between different preparations as well. Any two different ages are orthogonal irrespective of sign. At the same age, translate both branches to step t, where the fixed sign test distinguishes them perfectly. This gives two mutually orthogonal families of N+1 unit vectors. Two disjoint cyclic shifts of length N+1, with diagonal register tests, attain the lower bound **2(N+1)**. The signs are latent inputs, not an externally supplied time signal.

[PairCost.Shows, PairCost.cross, PairCost.distinguish, PairCost.lower and PairCost.upper](PairCost.lean)

### The No Permanent Bias Theorem

An approximation cannot maintain a fixed probability gap forever in finite closed unitary dynamics. On an orbit in a compact metric set whose distances are invariant under joint shifts, every earlier state is approached again arbitrarily late. Pick two sufficiently separated terms of a converging subsequence that are sufficiently close, then transport their distance to the desired lag.

For any continuous detector score f, if f(vⱼ) ≥ p for every j ≥ L, then f(vᵢ) ≥ p for every i. Hence every monotone continuous readout on this orbit is constant. Lean specializes this to ‖D Uⁱx‖² for any fixed linear D in finite dimension. Oscillations, arbitrarily long finite plateaus and repeated interventions are different regimes.

[Again.returns, Again.noGap, Again.noDurableBias and Again.noArrow](Recurrence.lean)

## 4. Next foundational reduction

### The Boundary of the Implication

The first irreversible fact in the monitor is a one-way statement about an already specified readout. Every legal new letter discards at least one candidate from a blank register. A perfect pairing itself has an inverse. Treating a backtrack as another forward observation, instead of undoing the previous observation, is an additional operation on records.

A proposed derivation of compulsory observation must therefore specify a derived physical coupling, establish that its first active signal exists and show why its reference survives all automorphisms of the supplied data. The integer-line witness refutes a universally distinguished origin on bare pairings. With a finite autonomous closed unitary, demanding a permanent readable bias is inconsistent even after an activation is chosen. A reversible infinite model can pay with unbounded distinguishable ages. None of these results selects the preparation, order, clock, observer or semantic target from the port sentence alone.

### Proof audit and provenance

This is a self-review. The claim under review quantifies over all pairing realizations and asserts that a first observation and global irreversibility are unavoidable. The counterexample uses two genuine matchings and admits no fixed microscopic state. The comparison holds even after supplying their order. All positive theorems have the restricted hypotheses stated above.

| Obligation | Verdict | Evidence |
|---|---|---|
| Bare pairings necessitate a first mark | Refuted | Same reversible product, silent and writing realizations |
| A first active move forces a persistent register change | Passed | Event.threshold |
| Persistent register change implies global noninvertibility | Refuted | Line.reversible and Line.program |
| A globally available pair of involutions carries the full register as a state function | Refuted | Return.noProjection |
| A finite closed unitary supports the sharp marked window | Passed at the stated minimum | Event.minimum, Event.realize, PairCost.lower, PairCost.upper |
| A finite closed unitary supports a permanent readout advantage | Refuted | Again.noDurableBias |
| Irreversible thermodynamics or subjective awareness | Outside scope | No such target was defined |

The guarded source was read at v7 revision a8768943. The inherited source hash is checked by merge.py. [Probe.lean](Probe.lean) invokes the guarded continuation result. [FirstEvent.lean](FirstEvent.lean) directly imports the guarded pairing semantics, port seed, recovery and two-port visibility modules. No external literature result is needed as a premise.

Verification used Lean 4.36.0 with `lean -j1 -DwarningAsError=true` and local object output. There were zero Lake builds. The combined proof has 93 inherited declarations and 82 new ones, checked individually for standard axioms alongside recovery. The exact source hash and native digests are in [audit.log](audit.log).

The native engine and local tools replayed 43 prior fixtures. The new suite has nine pinned native SHA-256 receipts, including recovery, cyclic dynamics and the eight-dimensional two-sign calculation. The native quantum routine rejected a preliminary twelve-dimensional input under its binary-word restriction. The [rejected input](rejected/twelve.in) and [message](rejected/twelve.log) are retained. The successful two-sign replay uses N=3, t=1, with eight dimensions. The kernel proof has no power-of-two restriction. The non-power-of-two six-dimensional classical cycle remains in the dynamics checks.

To reproduce the computations on the designated machine, run `sh verify` inside this folder. It uses only the shared read-only Lean cache and the supplied local engines. The original 71 parent entries matched before and after verification. The [display checks](visual.log) cover all six paths at every depth and 880 clock settings. Only the finite replays and displays use sampling or bounded enumeration outside Lean.
