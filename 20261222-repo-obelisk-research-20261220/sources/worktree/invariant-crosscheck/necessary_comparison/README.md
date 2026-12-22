# What repair has to compare

**A repair can expose the wrong motion of one reference and remain blind to the coordinated difference between all the correct motions.** The distinction matters even if every reference can be lost, the old fault is carried reversibly, and the repaired ports are subsequently read and used as controls.

There are three meanings of “exposes” here. A port can *carry* a difference. The machine can *branch* on a comparison affected by the difference. The answers it obtains can *determine* whether the motions agree. These are different claims. I count the wire addresses, the answers to all actual equality questions, the exchange guards and the resulting control decisions. Port values themselves remain live in the network. Giving every wire value to a second evaluator would permit new questions.

## The Repair Dependency Theorem

Take a terminating network of source ports, controlled exchanges and equality branches. Unfold shared wires for the proof. Along the executed path to a repaired port, follow the payload of each exchange and the selected arm of each branch backward. This picks a raw source i without naming it in advance.

Change only i to another value. If the port is repaired after any one substitution, its output must still be the same. Follow the two evaluations.

* An equality can select different arms.
* Otherwise start at the changed payload and follow the same path forward. At its first reunion the two inputs u and v differ and the outputs agree. Write A and B for the actual exchange maps at that gate. Then

      A(u) = B(v),    u ≠ v,    so A(u) ≠ B(u).

  The last step uses injectivity of B with its anchors fixed. At least one anchor changed. The two paths carry a genuine relative difference into a cancellation. B(u) in the argument is a mathematical counterfactual. The machine need never evaluate it.

This uses no external change during the real run. Single substitutions are rival inputs in the definition of correct repair. If “repair” only means a clean update without a specified class of disturbances, even this conclusion need not follow. [Formal proof](Dependencies.lean#L50)

## The Sensitive Guard Theorem

For implementations that actually evaluate the two payload–anchor equalities, **some substitution at the source just derived must change an executed test**. Neither an error flag nor a classification of transports is required. The proof only needs two port values and S(v,v,v) = v. Treat the selected input as a variable w. Suppose all those comparisons and all branches stay unchanged for every w.

By induction each wire is either constant or carries w unchanged, according to the origin of its payload. At an exchange, a constant and a copy of w cannot have constant equality for every w. If the payload tracks w, both anchors must track w too. Idempotence passes w through. A constant payload has constant anchors. Branches follow their original arms. The repaired output therefore tracks w, a contradiction. The changed predicate is an actual predicate of the program. A primitive supplied as an opaque map need not expose its internal equalities. [Formal proof](Dependencies.lean#L86)

## The Live Input Theorem

Here is the test to apply to a particular pair of executions. Trace the repaired outputs backward. Keep the anchors and payloads of exchanges, and only the selected data arm of each conditional. Keep a separate account of the predicates. Call the raw sources reached through the data arms the live inputs.

If the outputs cannot be carried into one another by any map preserving exchange, then

1. an executed predicate changes, or
2. **the live inputs already cannot be carried into one another by any such map.**

Proof by contradiction. If every test has the same result, the selected value expressions are the same. Any exchange-preserving map matching all their raw arguments must match their outputs by induction. This quantifies over candidate maps. The operation receives none. [Formal proof](Dependencies.lean#L98)

This gives a useful sufficient condition. In the rational projective model, three distinct live source values with the same equality pattern in the second run can always be matched, since the two triples each define a projective chart. With only such a triple feeding the new outputs as values, a change of intrinsic shape forces a real predicate change. A circuit can evade this conclusion by retaining more live relations. This is a condition on actual dependencies, not a new axiom.

If the answer itself is a discrete action selected solely by comparison bits, two different actions have a first unequal test on a common execution prefix. The leaf action factors through the trace by [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7). For unbounded terminating reads compare the two finite executed paths. [Finite tree proof](Dependencies.lean#L196)

## The Overlapping Triples Theorem

Here is a predicate taken directly from [the repair loop](network.py#L22). Write S(a,b,z) for the guarded harmonic exchange of z with anchors a,b on the rational projective line. With a=b it returns z. With anchors ∞ and x it sends z to 2x−z. With distinct finite anchors a,b it sends ∞ to (a+b)/2 and a finite z to

    ((a+b)z − 2ab)/(2z−a−b).

A zero denominator gives the pole. Each exchange is projectively natural. In homogeneous coordinates it fixes its anchor lines and acts by opposite signs on representatives of them. Conjugation transports that description. The special symbols in this proof denote coordinates. The program receives handles only.

For three consecutive terms z,b,c of a progression, infer the pole p = S(z,c,b). The previous term is

    V(z,b,c) = S(p,z,b).

To replace entry 0, the machine generates one vote from entries 1,2,3 and a second by going two steps back from entries 2,3,4. Its majority score compares the votes. The first nontrivial vote comparison is exactly

    V(x₁,x₂,x₃) = V(V(x₂,x₃,x₄),x₂,x₃).

If 2,3,4 are intact this holds **if and only if entry 1 is correct**, including arbitrary replacement by a pole or a repeated value. To prove it choose coordinates in which b is ∞ and c is 0. The correct z is finite and nonzero. On all regular inputs V(z,∞,0) = 3z/4. Both excluded inputs give ∞. Thus no wrong z gives the right vote. The two chart positions are proof conveniences. The equality was already evaluated by the repair. [Lean proof in this chart](Local.lean) · [Actual wire trace](causal.log)

For a clean transition in the example below, the initial row starts 0,19,38,57,76. Its successor starts 1,21,41,61,81. If position 1 takes position 0's motion it lands at 20. Event 261, counting from zero and including exchange calls, compares handles 53 and 56. Its answer changes from **1 = 1** to **−27/13 ≠ 1**. The next repair recovers 21. The substituted run is a test of the theorem. No corruption or additional comparison is inserted into the autonomous runs.

## The Silent Motion Theorem

There is a closed, connected exchange network correcting any one bad symbol in which **no function of the whole executed comparison record can decide whether the reference motions agree**. The difference is necessary for the evolving reference configuration itself.

### The law

The network has 13 columns and four rows of indexed wires. Order and row types are wiring. No particular port value, column, undamageable anchor or chart is supplied as a reference. An admissible array consists of projective progressions across each row and down each column, with row offsets 0,1,2,N for an integer N at least 3. For closure take arrays sampled from a function projective and nonconstant in each index separately on the required rows and columns, including future ones. The network never receives this function, its parameters or an external clock.

1. Repair every slot from all consecutive triples in its row avoiding the slot. Eleven triples exist, at most three are excluded, and at most three of the remaining votes use the bad entry. At least five of eight agree in the worst case. The reconstructed value is unique. Compare the raw slot with this value to locate the discrepancy. This handles all control positions.
2. Derive a new pole in every column from its repaired triple. Generate successive points until equality with the fourth port. Each column reads N exactly. The shared count follows from the encoding. Every column is read. The counter and address arithmetic are discrete control and use no port constants.
3. Advance k steps, with k = 1 + ((N + presence of fault) mod 2). Retain even N. For odd N = 2H+1 append the parity bit b of the damaged row to H, using b = 0 on a clean input. The next label is 2(2H+b)+1. The comparison loop has unbounded cost. Nothing here limits precision or claims polynomial readout.
4. Move every raw value one column across, then one row around within that column, then through that destination's own temporal motion. All indices wrap in the wiring. Each move from a clean x to y with locally recovered pole u uses S(u,mid,S(u,x,z)) on the actual payload z, where mid = S(x,y,u). Equal endpoints use identity. This is translation by y−x in that line's chart. The map is bijective, so an actual discrepancy stays a discrepancy and moves exactly one slot along the permutation. The formerly damaged position receives a correct symbol. Since 4 and 13 are coprime, a surviving fault visits all 52 positions. There is no reset or new fault supply.
5. From the new repaired array and fault address one can recover the previous address, the previous label and k. Shift the column progressions backward, reconstruct the old controls and reverse each move. [Forward law and inverse on the image](network.py)

The construction relies on indexed wiring, an error-correcting pattern and one-substitution correctness. It supplies an example inside the proposed class. It does not claim these premises follow from bare otherness. A shared pole is unnecessary for the law. For instance (i−q+iq)/(1+i+q) has row poles 1+q and column poles i−1. Its two fractional linear determinants are 1+3q+q² and i²−i−1, both nonzero on nonnegative integers.

### Two compatible runs

For the proof only, display the array as

    P_d(i,q) = 19i + (1+di)q,    q = t + (0,1,2,N) by row.

The network has no t register. Start t at zero, N at 4 and a single wrong entry equal to the pole. The fault is transported by the network. Its presence makes k = 2. Compare d = 0 with d = 1.

* Every row is an affine copy of the index i with slope 19+dq. Every column is an affine copy of q with slope 1+di. All these slopes are nonzero. Every exchange word and every equality on one line is transported faithfully. The wrong pole is fixed by all these affine maps.
* The repair uses row words only. The scanner and constructor use column words only. A change of direction passes a correct cell or the wrong pole, matched by both descriptions. This also covers the two intermediate routing moves. The time and fault controls therefore coincide by induction, including all future guard outcomes and the selected wire indices.
* The temporal map of column i on every row is translation by k(1+di). All agree when d = 0. All 13 differ when d = 1. The location of a mistake is detected in both runs. The correct pattern of motions is invisible to the same questions.

The stronger reading in [Lines.lean](Lines.lean#L64) gives *every* equality of arbitrary exchange words built in any one entire row or column, including the pole and all natural continuations. This contains enough to simulate the two traces with the stated seed and pole fault. It is constant in d. The target that all the reference motions agree holds exactly at d = 0. Directly by [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), the target fails on that fibre and on every coarser reading. The same theorem gives both bounds for the binary target. Any successful augmentation must separate zero from each positive d. One Boolean equality of the two diagonal midpoints of the initial unit cell suffices, using the pole derived from its first column. Those midpoints are (20+d)/2 and 20/2. This last equality is an **unexecuted** witness to what is missing. The actual circuit does not use it. [Lower and upper bounds](Lines.lean#L117)

### Why this motion is necessary

Column zero's first three ports generate an intrinsic sequence. At epoch t, its term with index 19+dt, counting the initial term as zero, is exactly the first port of column one. After k steps its index must be 19+d(t+k). These are different for positive d and k. An exchange-preserving map taking the three initial ports to their successors must also take every generated term to the term of the same index. **Even an arbitrary endomorphism cannot carry these four ports to their required successors.** This removes a possible explanation in terms of a poorly chosen common coordinate change. [Lean proof](Lines.lean#L166)

The fourth port is used. At update 40 counting from zero, it is the damaged one. Its recovered handle 118 enters the read, the horizontal transfer, the rotation and the advance. Its index in the two runs is 19 versus 99. The machine rebuilds and uses the corresponding port. It never counts this cross-column index. If that very index must be returned as a discrete answer, the first unequal test is compulsory. The stored integer N is a different quantity.

### Active writing

Starting at N = 5 with a fault at row 0, compare d = 0 and d = 4. The first update writes 9. The actual writer motion in column zero is +5 in both runs. The adjacent reference motion is +1 or +5. The answers to every executed comparison agree between the two runs, including the complete integer read. Nine writes reach N = 2389. The indefinite proof of equal traces is the same induction. In this growing case a change of the decoded label already forces a shape change in both runs. The example hides **which routes agree**, not the existence of some change when unequal labels are actually read. The bits on this orbit are deterministic.

## The Write Site Theorem

The old seven-port controller has an exact answer on its own wires. Let i be an arbitrary route of interest, j the site the actual repair decides to rewrite, Y the arrived record and C the corrected one. Suppose all arrivals except possibly i are right. The operation rewrites at most j. No assumption identifies i with j. If i and j differ, both sites were already right. If they coincide, their two equalities are literally the same. Hence

    Yⱼ = Cⱼ    ⇔    Yᵢ = Cᵢ.

When the required endpoint is A(z) and what arrived is B(z), the left side is exactly the zero-digit comparison and the right side is **B(z) = A(z)**. This is a test of the actual arrival against the independently forced endpoint. The proof never calls either transport on an extra argument. It never requires that a rival motion be tried. It also shows why two different motions can pass. They may each deliver the correct endpoint of their own role. [Lean proof](Local.lean#L47)

The single-write behavior here is a fact about this implementation. The general dependency argument above does not assume it. The program uses the comparison to choose its history digit. An implementation that only returns a port has no corresponding obligation to output this digit.


In the earlier [seven-port program](../../exchange-visibility/archive-geometry/wires.py#L68), five surviving positions generate an inferred label. A sixth is compared with its predicted value. The [fault digit](../../exchange-visibility/archive-geometry/logbook.py#L25) comes from comparing an omitted raw position with its reconstructed port. The optional [digit reader](../../exchange-visibility/archive-geometry/reader.py#L3) compares an internally generated count to the label. These are genuine predicates. The [temporal update](../../exchange-visibility/archive-geometry/wires.py#L99) computes each displacement and checks the realized output against its intended endpoint. None of these facts alone implies a comparison of two transports on the same probe. A check against the expected endpoint can pass for every legal motion.

The new network addresses the universal question by varying the encoding. It does not prove that all programs for that particular seven-port encoding can avoid a specified comparison. The earlier [two-neighbor result](../grand_synthesis/Four.md) establishes availability. The dependency theorem above gives a way to prove necessity on a specified implementation or restricted class. This agrees with the correction at the end of [BACKREACTION](codex://threads/01a26755-3b88-7052-9831-51a316a56b57). Even disclosure of the whole exchange history would leave any independently selectable physical source undetermined. No result here identifies a source of gravitational focusing or a metric.

## Evidence

[Checks and limits](Checks.md) · [Network](network.py) · [Guard audit](audit.log) · [Exact local comparison](causal.log) · [Dependencies](Dependencies.lean) · [Line invariance](Lines.lean) · [Local vote](Local.lean)
