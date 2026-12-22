# The Blank Fibre Theorem

**Two seven-corner monitors can give one another a reference. Perfect matchings alone leave the first write optional.** A stronger conclusion holds if each individual matching must respect the monitor’s no-reset law. Then no finite sequence can make the first write. At a boundary drawn around two moves, a reversible first write becomes possible. Its precise signature is a collision in the hidden output.

[Combined Lean proof](FirstContact.lean) · [Kernel audit](FirstContact.log) · [New results only](Mutual.lean) · [Native and integrity audit](audit.log)

## 1. What the record forced

### The Blank Fibre Theorem

Let Q be the seven register states and let e be the pair of blank registers. Let H contain everything else. Allow every combination in H × Q², including combinations that the machine would never visit from one special start. Write R for the update at the chosen boundary. Assume

* R is a bijection on the full product.
* An output with two blank registers can only have come from two blank registers.

The second property follows by checking the two seven-state update tables and the idle operation. It also holds if the two signals are different and depend arbitrarily on the whole input.

Start with the registers blank. Keep only the next hidden state

$$F(z)=\pi_H R(z,e).$$

**For every hidden output y, exactly one member of the fibre F⁻¹(y) stays blank. Every other member must write.** Thus

$$\boxed{\exists z\;[\pi_{Q^2}R(z,e)\ne e]\quad\Longleftrightarrow\quad F\text{ is noninjective}.}$$

**Proof.** The complete output (y,e) has one and only one preimage. By no reset that preimage has the form (z,e). This supplies exactly one unmarked member of each fibre. A second unmarked member would violate injectivity of R. A mark therefore implies two different blank inputs with the same hidden output, and any such collision forces a mark somewhere in that fibre. ∎

This criterion concerns the existence of a write somewhere among blank inputs. It does not say which member writes or guarantee a write on a particular orbit. In a finite H the map F is onto, hence one-to-one. That rules out a first write on every orbit from the blank slice. The same obstruction holds for infinite H whenever the hidden motion on that slice is injective.

[Lean](FirstContact.lean#L3144) — Extension.origin, oneBlank, feedback and finite. Twin.fullProduct treats an injective hidden update independent of the registers.

![The physical output distinguishes a pair of inputs that share the next hidden state.](Fibre.svg)

In the example below g is the coupled turn. Start with z at an A contact or with gz and two blank registers. The first input writes. The second stays fixed. Both end at the same hidden point gz. For the full dynamics to be reversible, the visible distinction is compulsory once this hidden collision is required.

### The Atomic Silence Theorem

Suppose one perfect matching J itself respects no reset. If x is blank, J(Jx) is blank, so the no-reset property applied to Jx forces Jx to be blank. Induct over the letters of any word. This works on infinite carriers and with arbitrarily many interacting degrees of freedom.

This is the key difference between imposing the register law after each involution and imposing it only after a complete turn. In the reversible construction below, at least one constituent matching fails the individual no-reset requirement. The kernel checks that failure explicitly. It prevents treating that construction as a derivation of a one-way law at the finer boundary.

[Lean](FirstContact.lean#L3308) — Boundary.atom, everyWord and obstruction.

### The Half-Orbit Theorem

Take any involutions A and B on a common set. Supply the ordered turn g = BA, applied once to each participant. At turn n a contact means that one is the other’s A or B mate. The relation is reciprocal. Since gⁿ A gⁿ = A and gⁿ B gⁿ = B,

$$g^n y=B g^n x\iff g^{2n}y=Bx,\qquad
g^n y=A g^n x\iff g^{2n+1}y=Bx.$$

So an encounter exists exactly when Bx belongs to the forward g-orbit of y. If the least exponent is m, the first contact occurs at ⌊m/2⌋. Even m gives B and odd m gives A. The proof permits degenerate overlapping matchings. On a free forward orbit at most one time and colour can occur. On a cycle of least period p every achievable first time is at most ⌊(p−1)/2⌋. Taking x = B g^(p−1)y attains it. Contacts on finite carriers recur.

The two guarded six-site pairings give a concrete check. Of 36 ordered inputs, the 18 of equal parity never meet. Opposite parities meet in turn 0 or 1. The native replay found 18 copies of the silent period and six copies of each of the periods idle–B–A, A–idle–B and B–A–idle. All four classes are needed even if one observes only whether contact happened, allowing arbitrary further synchronous turns. This periodic contact signal alone gives no distinguished first moment.

[Lean](FirstContact.lean#L2062) — Encounter.half, contact, exactTime, unique, ceiling, sharp, repeats, finitePeriod, hexagon and Hex.six. [Native memory calculation](native/orbits.out).

### The Mutual Reference Theorem

Use one common alternating line X = ℤ × {0,1} with

$$A(m,c)=(-m,1-c),\qquad B(m,c)=(1-m,1-c).$$

Each is a fixed-point-free involution. Their ordered product increases m by one. The coordinates give a model and permit a proof. A device never has to know an absolute origin.

Any scalar invariant under independent matching-preserving changes of coordinates on the two copies is constant. Apply Line.noOrigin first in the left argument, then in the right. Once the two copies share a pairing structure, both undergo the same change of coordinates. The question “Is my partner my A mate, my B mate, or neither?” survives every such common change. It is symmetric in the two monitors. A shared identification is essential here.

For the coupled example let z = (x,y), with x = (m,c), y = (r,d). At each substep labelled b, apply pairing b to both coordinates when their Boolean components differ. Apply the opposite pairing to both when their components agree. The test is preserved by each substep, so each is again a perfect matching. Changing just the partner can change the selected port. The completed turn g increases both integer coordinates by one on opposite components and decreases both by one on equal components. Every state moves.

On opposite components q = m+r rises by two. Contact occurs at q = 0 for A or q = 1 for B. In particular, prepare

$$z_{k,b}=((0,0),(b-2k,1)).$$

The pair meets exactly at turn k and writes at state k+1 under the responsive rule. Either partner may be relabelled as the first. The coordinate q can itself be recovered from equality of words in the matchings. On opposite components, for an integer t,

$$q=t\iff (BA)^{\max(t,0)} A x=(BA)^{\max(-t,0)} y.$$

The past-contact register has value b precisely when y = (BA)^(2j+2) F_b x for some natural j, with F₀ = A and F₁ = B. Equivalently it flags the region q ≥ 2 on opposite components, with sign q modulo 2. This is a relative fact about the present pair. No external turn counter is read. It uses the supplied orientation of the word BA.

[Lean](FirstContact.lean#L2187) — Sensor.independent, ready and reciprocal. Coupled.perfectJoint, cross, step, neverStops, law, parallelView, pulseTime and history. Hex.relative, intrinsic and past.

## 2. What it did NOT force

### The Two Response Laws Theorem

Assume a deterministic, memoryless signal on a pair of line positions. It can only name an actual mate, is invariant under every common automorphism of the named pairings, and exchanges the signal labels under the reflection (m,c) ↦ (c−m,c) interchanging A and B. There are exactly two such rules.

1. Emit no signal on any input.
2. Emit the true sign at every contact and otherwise stay silent.

To prove this, restrict a rule to (x,F_b x). Transitivity makes the response independent of x. The reflection ties the two contact colours. Off contact, honesty allows only silence. Both rules satisfy the assumptions. Any genuine register change anywhere rules out the first rule. Given a blank start at zₖ,ᵦ, that extra premise forces the entire displayed history, including the onset time, on every such prepared orbit. This is an exact conditional statement. Liveness remains a premise.

The two rules share the same moving base, the same cross-dependence and the same initially blank display. One stays blank on a genuine encounter. Even the responsive rule can move forever on distinct equal-component inputs and never encounter a mate. An invariant Boolean flag that only grows along g and is also blind to the port-exchanging reflection must be constant along each orbit. The reflection conjugates g to its inverse, so monotonicity runs in both directions.

[Lean](FirstContact.lean#L2243) — Sensor.dichotomy and compelled, Coupled.orientation, both and forever, Hex.forced.

### The Reversible Lift Theorem

There is an exact construction on the full space Z × Q², where Z = X². Write d(z) for the two equal legal register values just defined from the past-contact relation. Let Γ be the graph of d. On Γ lift each coupled pairing Jᵦ by

$$(z,d(z))\longmapsto(J_b z,d(J_b z)).$$

On the complement, for each of the two pairings flip both Boolean components and leave the registers untouched. The flip preserves d, hence the complement. Each lifted matching is an involution without fixed points. Their ordered product R is a bijection. On Γ it follows the coupled motion and makes precisely the required seven-corner updates. Off Γ it is the identity. It obeys the native register rule at every completed turn even for arbitrary independent initial registers.

At z = z₀,₀, the blank input lies on Γ. It goes to gz with two A marks. The blank input at gz is off Γ and stays at gz. The hidden output collides. One blank-or-written bit read from either resulting register recovers the lost distinction on the whole blank slice. For a marked input, invert g. For a blank output, take the unique blank preimage of the complete output.

The graph restriction, the treatment of its complement, the infinite carrier, the synchronization, the order BA and the decision to evaluate after a full turn are all supplied. The two lifted matchings are perfect matchings of the full state set in the explicit sense of fixed-point-free involutions. The finite two-register system alone cannot do this reversibly. A globally reversible example still admits mathematical inversion. Its apparent arrow comes from the allowed forward register operations.

[Lean](FirstContact.lean#L3144) — Extension.pairing, reversible, acts, fixed, lawful, follows, concrete, readable, minimum and loss.

## 3. Exact minimum repair

All exact decoder statements below use Obelisk.recovery_iff_constant_on_fibres. The decoder on a realizable record returns the common target in its fibre. Each lower bound exhibits incompatible targets in the same fibre, and each upper bound gives a separating record.

### The Signed Repair Theorem

| Information already retained | Target | Exact auxiliary alphabet | Kernel result |
|---|---|---|---|
| Fixed line pairings and rule constraints | The entire valid response law | 2 choices | Sensor.cost and oneBit |
| One participant’s entire coordinate motion before reading a contact signal | Present contact | 3 symbols | Hex.referenceCost and ternary |
| Next hidden state on the blank slice of the reversible lift | Previous hidden state | 2 symbols | Extension.minimum |
| Final hidden and register state in the autonomous base model, after any fixed positive number of turns | Arbitrary initial pair of seven-corner registers and hidden state | 4 symbols | Twin.sharp |
| Blank display, horizon N ≥ 1 | Shared histories with either sign, any first mark in 1 through N, or silence | 2N+1 symbols | Cost.repair and classicalMinimum |

For the ternary collision hold the first position at (0,0) initially. Use the three partners (−2,1), (0,1), (1,1). All give exactly the same entire first-coordinate motion. At turn zero the answers are respectively neither, A, B. Retaining the contact symbol attains the minimum. These are auxiliary alphabet sizes given the stated record. They do not specify an independently implemented communication protocol.

More generally, under a common signal on the blank slice of a reversible machine, no auxiliary data are needed when F is injective. With collisions, a blank-or-marked bit suffices exactly when no fibre contains both an A write and a B write. If the signs meet in one fibre, its unique blank member makes three distinct inputs. The full ternary signal always suffices by global injectivity. These three cases exhaust the minimum.

[Lean](FirstContact.lean#L3320) — Boundary.signed, bitCriterion and three.

### The Two-Bit Loss Theorem

In a different regime insist that the coupled hidden motion is always g, even when the two seven-corner states are supplied independently. A contact applies the same native gate to each register. Each sign maps seven possible inputs onto four outputs. The pair maps 49 possibilities onto 16. The largest fibre has four members. At A, use all pairs from {0,1}². At B, use {0,2}².

A single choice works for both signs. Store, for each initial register, whether its state belongs to {0,5,6}, with the inherited Seven.step7 numbering. This separates every one-register collision at either port. Recover z by reversing the hidden motion. The line meets at most once, so these same two original bits suffice at every positive depth. On the unrestricted product with autonomous hidden motion any active position-only rule destroys injectivity. In contrast, the lifted example above changes the hidden motion on the complement of Γ.

[Lean](FirstContact.lean#L3001) — Twin.single, retain, necessity, sharp and reversible_iff. [Paired native receipts](twin.log).

### The Surviving Ages Theorem

Use one autonomous machine for both displayed records. For each possible input, test after any number of turns from 0 through N. At that time either register may be queried for confinement after any finite binary continuation. A query is a terminal test. This task does not specify a sequence of interventions followed by resumed evolution. The two displayed records agree, so the same carrier can answer either query. No two private copies are required.

| Exact task, N ≥ 1 | Minimum |
|---|---|
| Distinct initial profiles | 2N+1 |
| Deterministic autonomous classical states with erasure allowed | 2N+3 |
| Hilbert dimension with a fixed autonomous unitary and fixed binary readouts, including mixed preparations | 4N+1 |

Here the signs A and B correspond to the first updates 111 → 011 and 111 → 101. The two continuations 01 and 10 already distinguish these displays from blank and from each other. The responses in that order are (1,1), (1,0) and (0,1). Cost.transition, continued and operational identify these tests with Seven.step7 and Seven.read7 for every word.

**Classical proof.** Two distinct first-write times separate at the earlier mark. Opposite signs separate when both are marked. Silence is a further initial state. This gives 2N+1 distinct blank starts. Two already marked states are required as well. Count down to A or B, then stay in that marked state. The never-writing state stays fixed. This gives 2N+3 and works beyond the horizon.

**Unitary lower bound.** Select one initial vector from each of the 2N+1 preparations. For a mixed state, choose any nonzero ensemble component. Exactness means the wrong output has zero squared norm for each component, since their sum is zero. Two inputs separated by a definite future binary test give orthogonal vectors at test time, and hence at their common initial time by unitarity. Now follow the earliest writer of each sign for ages 0 through N−1 after its mark. These 2N vectors are orthogonal to the blank initial vectors and to the other sign. For unequal ages of one sign, translate both backwards until the younger vector is blank and the older is marked. Their inner product vanishes. Thus there are 4N+1 orthogonal nonzero directions.

**Attainment.** Use two length-2N cycles of basis vectors and one silent fixed vector. Each cycle has N blank positions followed by N marked positions of its sign. Place a preparation with first mark t at index N−t, counting from zero. No permitted test sees the wraparound. For each continuation use the diagonal mask computed from its seven-corner answer. This works for all finite words. The excess 2N−2 over deterministic irreversible states measures the restriction to closed reversible evolution in these two specific models. It is not a universal quantum versus classical separation.

[Lean](FirstContact.lean#L2676) — Cost.mixed and common, with n = N−1. [Classical proof](FirstContact.lean#L2920) — Collapse.lower and sharp. The mixed-state proof quantifies over arbitrary finite ensembles on complex inner-product spaces. The isometric two-branch instruments include extra readout environments.

## 4. Next foundational reduction

### The Boundary Placement Theorem

There are three logically separate decisions. Is there a common pairing relation? Is the monitor allowed to report it? At what level must the no-reset law hold? At the individual pairing level the first write is impossible. At the completed-turn level a reversible machine can write exactly when its blank-input hidden map has a collision somewhere, under the full-product and no-reset hypotheses. A specified collision makes some observation compulsory. The pairings alone provide no reason to choose such a map, nor to select that turn boundary.

The remaining physical question is whether the native admissibility law fixes a boundary enclosing several moves and requires a collision of that particular hidden projection. In this model, simply requiring nontrivial interaction, relabelling symmetry, or a reversible global law does not achieve either aim. The no-go and construction use different boundary placements explicitly.

### Verification record

Lean 4.36.0 checked the combined source with one worker, warnings as errors and a local output path. There are 123 new lemmas and theorems and 175 inherited ones. The 299 axiom inspections include Obelisk.recovery_iff_constant_on_fibres. Every printed dependency is among propext, Classical.choice and Quot.sound. Probe.lean separately invokes the guarded continuation theorem. The combined proof imports the specific cached Obelisk modules. No Lake build or native decision was used.

The canon and closed-route queries are saved in [queries](queries). The earlier exchange-symmetry obstruction remains intact. The present conditional response theorem explicitly supplies honesty and port covariance and still permits silence. The exact matching computations are internal deductions, with no claim about priority in the literature.

The [frozen replay](replayed) checks 60 earlier jobs. Ten new core calculations have pinned engine digests in [pins.json](pins.json) and [twins.json](twins.json). The native quantum command rejected dimension nine because it takes binary-word dimensions. The dynamics engine checked the actual nine-dimensional permutation at N = 2. The quantum engine checked its invariant nine-dimensional subspace inside dimension sixteen, with seven unused basis vectors. [Additional checks](verify.log) tested all 511 words of length at most eight on each of 15 samples and the irreversible state counts at four horizons. Only the kernel proof covers every N and every finite continuation.

The dual-register and age diagrams use the explicit examples above. Their plotted line is a labelling of the alternating graph, and the seven vertices represent the actual reachable Boolean triples. [Checks](visual.log) cover 240 parameter and width combinations. The paired register view shows the coupled base motion in both response regimes. The changing return arrows in the age diagram describe the finite-horizon unitary construction.

[Recheck script](Recheck.sh) uses the same local read-only dependency cache and native engines. Run it from an extracted copy within the study sandbox. The proof can be checked separately using the environment in cache.sh and the single-file command in check. The originally observed 203 parent checksum entries agreed before and after the study.
