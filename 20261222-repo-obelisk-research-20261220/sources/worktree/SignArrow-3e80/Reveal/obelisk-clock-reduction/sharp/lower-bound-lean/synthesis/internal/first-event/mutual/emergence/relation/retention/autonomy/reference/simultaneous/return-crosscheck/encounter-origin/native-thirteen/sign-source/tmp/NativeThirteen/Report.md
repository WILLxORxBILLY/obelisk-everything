# The Four-Contact Theorem

**Obelisk · Causal Boundary Rigidity · 18 December 2026**

[Explore the 13 states](Thirteen.html) · [Complete Lean proof](Probe.lean) · [Axiom output](Probe.log) · [Verification](Check.md)

**Charge and otherness admit both outcomes.** A single stationary circuit can expose the difference between $ABAB$ and $BABA$, retain the common squares and visit all thirteen futures by itself. Disconnect one guarded write. The same feedback circuit returns exactly to its origin and no continuation can recover the difference.

The decisive local observation in the specified receiver family is **different, different, same**. Whenever four consecutive self-selected contacts have this pattern, equality of the two squares already determines the entire update rule. The rule implies $AA\sim BB\sim ABAB$, the strict break $ABAB\not\sim BABA$ and a unique initial future. No test needs an absolute time or the names of the contacts to recognize this pattern. Its occurrence is extra information.

## 1. What the record forced

Words run left to right. Write $u\sim v$ if $f(ut)=f(vt)$ for every finite continuation $t$, including the empty one. The common-square law $D$ requires $pAA\sim pBB\sim pABAB$ for **every** prefix $p$. The break compares $ABAB$ and $BABA$ from the initial state. Open tests may choose a contact at a vacant boundary. In a closed run the circuit chooses every contact itself. These two kinds of experiment must be distinguished.

### The Sign Response Theorem

The first contact on active unequal charges is $A=(x,y)$. The borrowed work sites generate $B=(F(x,y),F(F(x,y),y))=(x\oplus y,x)$. These are called A and C in the existing routing library. The signed bank implements right multiplication by $i,j$ in $Q_8$. Take a boundary state $(q,m)$ with $m$ one occupancy bit, initially $(1,0)$. Use only the following three mutually exclusive readings of $q$ to update $m$.

| Reading | Values | Mark after A, B if vacant | Mark after A, B if occupied |
|---|---|---|---|
| E | $1,\pm k$ | 1, 0 | 1, 1 |
| O | $\pm i,\pm j$ | 0, 1 | 1, 1 |
| S | $-1$ | 1, 1 | 1, 1 |

The displayed table is the first solution. In the classification each of its twelve Boolean responses is free. No monotonicity, reset, irreversibility or reversibility is imposed.

Call a rule **active** if for some common mark $m$ both $(1,m)$ and $(-1,m)$ are reachable and contact $B$ gives different next marks there. This is a test of the response to the central sign while holding occupancy and the selected contact fixed.

1. Suppose only that $AA$ and $BB$ give equal endpoint states at every prefix. Then activity is equivalent to membership in a set of exactly two rules. Each forces $D$, the break and the same thirteen-state future partition.
2. Conversely, under $D$ the break is equivalent to activity. The second rule is obtained from the first by changing the encoding to $m\oplus [q\in O]$. This conjugates both open transitions and fixes the start. Feeding the stored bit back into the selector can distinguish these encodings.

**Proof.** Code each pair of responses by $r_A+2r_B$. Order the entries E, O, S first with $m=0$ and then with $m=1$. The two rules are $(1,2,3,3,3,3)$ and $(2,3,0,0,2,0)$. A necessary test compares the two squares at ten prefixes of length at most three. For every surviving rival with nominal sign sensitivity the kernel checks a set containing the start, closed under both transitions, excluding simultaneous reachable sensitivity. Induction excludes activity at arbitrary depth. The two survivors implement the same quotient of the 17 universal rows for $D$. The four mergers are $10\to1,11\to5,13\to8,16\to3$. For the converse, the finite tests, the alternating-square equality at the empty prefix and the two single-letter prefixes, and the break already imply one of the two rules.

[Certificate](Probe.lean#L2181) · [Conjugacy](Probe.lean#L2210) · [Rigidity](Probe.lean#L2244) · [Converse](Probe.lean#L3689)

### The Four-Contact Theorem

Use the stationary selector
\[
 c=B\quad\Longleftrightarrow\quad m=[q\in O].
\]
This is the same selector for every candidate update. It sees the phase and the occupancy. It carries no previous contact, clock or position index.

Assume equality of the $AA$ and $BB$ endpoints at every reachable prefix. The following equivalence holds over the 4,096 possible rules.
\[
 \exists n\quad c_n\ne c_{n+1},\quad c_{n+1}\ne c_{n+2},\quad c_{n+2}=c_{n+3}
 \quad\Longleftrightarrow\quad r=(1,2,3,3,3,3).
\]

If the contacts are named and $AA$ also ends where $ABAB$ ends **at the initial state**, the shorter witness $ABB$ anywhere is equivalent to that same rule. In particular it works under $D$. The four-contact event occurs only at position 2, counting from zero. The three-contact event occurs only at position 3.

**Proof.** For each candidate passing the finite square tests, the kernel verifies a set of states containing the start and closed under the deterministic selector. At every member the four-contact pattern implies the first rule. The triple implies it given the initial tie. Induction makes the test valid at arbitrary offsets. Direct iteration supplies both witnesses and proves uniqueness using the recurrent eight-cycle. This is an exhaustive finite proof over the stated sensors, with no search cutoff on the run.

**Sharpness.** Every length-three block occurring in the first run is also produced by a square-preserving rival without the break. The all-zero rule supplies the alternating triples. The rule $(0,3,0,3,0,3)$ supplies the others and violates the initial alternating tie. Even under $D$, every length-two block is shared with a rival having no break. The all-zero rule and $(2,2,2,1,1,1)$ suffice. Thus the lengths are sharp for a single contiguous positive witness at an unknown offset. This gives no bound on arbitrary observations of other registers.

[Closed-set certificate](Probe.lean#L3615) · [Two equivalences](Probe.lean#L3642) · [Unique occurrence](Probe.lean#L3661) · [Shorter rivals](Probe.lean#L3719)

### The Autonomous Observer Theorem

The contact engine uses the existing mixed writes, mask probes, source routing and signed tracking. At a boundary the visible fields $r,d,u$ are vacant. The selector reads the phase from the displacement using the mask against $x$. The negative center is zero displacement with the sign flag lit. The work site $e$ stores $m$ by its occupancy. The only extra write is $e\gets\operatorname{put}(e,x,y)$ when vacant and either the negative center is present or the selected contact differs from the vacant selector's ordinary choice. This gives exactly the first table. At intermediate steps the moving fields keep the contact selected. The same gate function runs at every tick.

In closed operation the mismatch condition cannot fire. The first four contacts $BABA$ carry the vacant state to $(-1,0)$. The fifth contact is $B$, just as at the start, at the same vacancy and displacement, but now the sign is negative. This time the mark is written. On the next choice the mark changes the selected contact. The repeated $B$ is the visible consequence.

| Position | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Product | 1 | j | −k | i | −1 | −j | 1 | i | k | j | −1 | −i | −k |
| Mark | 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| Next | B | A | B | A | B | B | A | B | A | B | A | B | A |
| Output | 0 | 1 | 1 | 0 | 1 | 0 | 1 | 1 | 1 | 1 | 0 | 0 | 0 |

After 12 the run goes to 5. The first five positions never recur and all eight marked positions recur. One can see why the count is five plus eight directly from the table. At each of the first four vacant states just one contact keeps the mark clear. Both choices at the fifth state set it, and every subsequent contact preserves it. The trace exhibits every reachable product with the mark set. In open operation **no positive word** restores the initial future. Every reachable open state occurs on the closed run. The closed run does not physically traverse both histories from the same start.

The Lean simulation covers all six orientations and arbitrary permitted hidden offsets. It proves that the vacant fields indicate precisely the opening tick in each eight-tick encounter and that the selected source stays fixed throughout. The certificate of intermediate states is used only in the proof. A separate gate replay counted 104 distinct microstates, with a 40-tick initial segment and a 64-tick cycle.

[Gate simulation](Probe.lean#L2452) · [Open and closed operation](Probe.lean#L2846) · [Cycle](Probe.lean#L2933) · [Boundary detection](Probe.lean#L3778) · [Actual contacts](Probe.lean#L3823) · [Exact replay](evidence/device.log)

### The Four Readings Theorem

One stationary binary output suffices. When $e$ is occupied read the complement of the sign. Otherwise read the disjunction of the sign and the nonzero displacement mask against $F(x,y)$. This gives the stream
\[
 01101\,\overline{01111000}.
\]
From **any** open history $u$, let $P(u)$ be the current output and the next three outputs obtained by letting the machine run freely. Then
\[
 P(u)=P(v)\quad\Longleftrightarrow\quad
 \forall t,\ f(ut)=f(vt).
\]
For the forward direction all thirteen four-bit windows are distinct and the closed run covers every reachable state. Conversely the fixed tests $\epsilon,A,AA,AB,BA$ separate the thirteen states, so equal open futures imply equal states. Any three-bit encoding has at most eight values. The kernel proves this lower bound both for full continuation tests and for the autonomous stream alone. The four readings suffice for inference, without a claim that a four-sample recording register is physically installed.

[Windows and streams](Probe.lean#L2971) · [Open separation](Probe.lean#L3016) · [Equivalence and minimum](Probe.lean#L3063) · [All rows](evidence/rows.json)

## 2. What it did NOT force

### The Disconnected Write Theorem

Delete only the conditional write on $e$. Keep the ordered charges, initial registers, mask probes, feedback selector, mixed-write contacts, sign tracking and binary output. For every word the complete endpoint is now the embedding of $(q(w),0)$. Its binary future distinguishes exactly the eight quaternion products. The circuit returns to its full initial state after 64 ticks.

Both devices obey $D$. In the disconnected device $ABAB$ and $BABA$ give identical physical states under every common continuation. Thus the existence of unequal charges, a working sign signal, internally selected contacts and the common squares still do not force the break. A reversible boundary action is even more restrictive. Under $D$ either next contact identifies the two futures. If that action is injective on futures, the two must already be equal.

The supplied choices include the mixed-write representation, active unequal seed, visible vacancy and blank scratch conditions, accessible sign, allowed guards, distinguished order of the two contacts, stationary response class, selector and readout. In particular the extra guarded write can merge states. Its physical availability is a construction. Nothing in the bare charge comparison requires its use. The rule class permits arbitrary Boolean responses to the three specified phases and mark. A circuit with other sensors or extra history is outside this classification.

[Matched control](Probe.lean#L3283) · [Return](Probe.lean#L3319) · [Exact eight](Probe.lean#L3330) · [Joint counterexample](Probe.lean#L3346)

## 3. Exact minimum repair

### The One-Contact Erasure Theorem

| History | Marked device endpoint | Output | After A | After B |
|---|---|---|---|---|
| $AA,BB,ABAB$ | $(-1,1)$ | 0 | $(-i,1)$ | $(-j,1)$ |
| $BABA$ | $(-1,0)$ | 1 | $(-i,1)$ | $(-j,1)$ |

For any deterministic output satisfying $D$, appending either common letter makes the two futures equal. This follows from the universal row reduction, independently of the physical model. In the new device it is equality of full endpoint states. Before the merger there is one bit of difference. After it, any auxiliary label recovering the predecessor future must have two different values on the two histories. That is sufficient as well.

The image form of **Obelisk.recovery_iff_constant_on_fibres** proves both necessity and attainment. For all words, adding the physical occupancy bit to the disconnected endpoint recovers the connected future. Every repair must distinguish the displayed pair. The least additional alphabet therefore has size two, even with all finite continuations required. The complete future record needs thirteen symbols, hence four fixed binary bits. The actual binary sensor also separates $AAAB$ and $AABA$, with values 0 and 1. The [general thirteen-state bound](Probe.lean#L1833) applies to any detector satisfying $D$ and both four-letter distinctions. The constructed detector attains it. The bare break by itself is not being used as a general lower bound of thirteen. This is a classical boundary cost. It is neither a quantum memory lower bound nor a count of physical work sites.

[Universal collision and repair](Probe.lean#L2298) · [Thirteen-symbol minimum](Probe.lean#L3035) · [Physical merger](Probe.lean#L3049) · [All-word repair](Probe.lean#L3841) · [Native receipts](evidence/native.log)

## 4. Next foundational reduction

The remaining independence question has an exact answer in this model. Under $D$, retaining the order distinction is equivalent to the generated contact responding differently to two reachable central signs at equal occupancy. Under the fixed selector one can certify the first encoding from the anonymous four-contact pattern alone together with square equality. A record of the charges and the common squares cannot certify that the pattern ever occurs. The disconnected circuit is an explicit witness.

The first pattern is a local certificate of a unique place in the history. Its recognition does not supply a law requiring that history to begin or a law requiring an additional interaction to occur. [End-to-end statement](Probe.lean#L3859)
