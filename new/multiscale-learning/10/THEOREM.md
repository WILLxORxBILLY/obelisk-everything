# X · Three turns on three live grades

## The closed experiment

IX used independent scalar stops. A word of minima and maxima with constants is a clamp or a constant, hence idempotent. Even on one finite chain an increasing self-map cannot have a nontrivial cycle. The experiment here fixes the actors' **positions**, direction and word. Follow each stored grade at its own position each lap. Never load a lap number or a new input. A motion source or rule application is supplied. The arrested state is not expected to move without work.

Use the alternating binary comparison B of Lift.obl and the ordinary directed turn on two different positions

    u → v      v ← v + B(u,v) u       (addition over F₂).

### Theorem 1. Maximal mobile triple

For three positions and any fixed word of such turns, with no external actors, every grade orbit has length at most 16. The three-turn lap

    F = (a → b), then (b → c), then (c → a)

attains 16, and no shorter word can. For initial comparisons q=(B(a,b), B(a,c), B(b,c))=101 the least period is **16 exactly when a+c ≠ 0**, otherwise 8. Internal comparisons alone have least period 4 in either case. All changes are reversible.

**Proof.** Each turn is its own inverse by alternation. The first turn toggles z by xy for q=(x,y,z). The other two turns toggle the analogous opposite edges using the live data. The low-weight patterns are fixed. On the remaining patterns each generator transposes the all-ones pattern with one neighbor. Thus the period d of q is at most four. For F the sequence is

    101 → 011 → 111 → 110 → 101.

In particular the middle comparison changes 0,1,1,1 around these phases, while **x XOR z** changes 0,1,0,1. That fixed relational bit is order-reversed every lap. No moving observation point is involved.

At return of q, the accumulated linear change of formal basis M preserves the initial Gram matrix, even when the actual three vectors are dependent. For zero matrix all turns idle. Otherwise the radical in the formal space is a line. M fixes its unique nonzero vector r. On the four linear functionals taking r to 1 this stabilizer acts faithfully, since their span is the full dual. Each permutation on four letters has order at most four. Repeating the q-tour repeats M, giving period at most 4d. Two or fewer transpositions on the star have d≤3. Two live positions alone have constant comparison and at most the order three of an element of GL(2,2).

From 101, composing the twelve turns gives

    F⁴(a,b,c) = (b+c, a+b+c, a+b)
    F⁸(a,b,c) = (c,b,a)
    F¹⁶(a,b,c) = (a,b,c).

If a=c, the first return sends (a,b,a) to (a+b,b,a+b), different because B(a,b)=1. This proves the dichotomy. For 101 the actual span has rank three precisely when a+c is nonzero. In other active phases, transport to 101 first. Every turn preserves the span. The same classification therefore holds by rank. On the original bank use (p0,p1,p3) and (p0,p1,p0). Deleting the first, second or last turn from F gives periods 6, 2 and 6 on the first seed. See ring.json, verify.json and the kernel-checked formal coefficient orbit in Feedback.lean.

### Collision, repair and closure

Write Oⱼ=Fʲ(p0,p1,p3), subscripts modulo 16. For all signed lap continuations q is exactly the quotient j mod 4 in the displayed phase order. Even allowing arbitrary additional internal turns and internal comparisons cannot distinguish two equal q. Induct on turns using the opposite-edge rule. Any such internal receiver is permanently blind to the missing states.

One fixed external comparison per lap suffices. Supply a stationary witness w, excluded from the updates. For any one fixed slot read B(w,slot). The necessary and sufficient condition for resolving all 16 phases from a history is

    B(w,a+c)=1                         (initial 101 frame).

Indeed all differences Oⱼ₊₈ + Oⱼ lie slotwise in the initial radical line spanned by a+c, by the swap above and identical subsequent coefficient updates. A blind witness loses at least that pair forever. For sufficiency there are only four dual rows on (a,b,c) taking a+c to one. Under the four-lap transport these are a single 4-cycle, since its square swaps a,c. Changing row only shifts the sequence by multiples of four. To change slots use the next-actor frame

    G(a,b,c)=(b+B(a,b)a,c,a),    G³=F,    G(Oⱼ)=Oⱼ₊₁₁.

The last equality follows from G(O₀)=O₁₁ and commutation. The current third slot becomes second and the first becomes third on a G step. This realizes both other single-slot streams by time shifts. For w=p4 on the first slot the word is 1000001001011111. The largest equal-window classes at lengths 1 through 6 have sizes **8,5,4,3,2,1**. Five zeros occur twice, six symbols resolve phase. Feedback.lean checks the two endpoints. The result is exact for these probes and all starting phases of the indicated orbit. Choosing w is access supplied by the receiver. A globally degenerate comparison bank may lack such a witness.

Thus internal data alone require four labels, the enriched future needs sixteen. The minimum extra retained distinction at known internal phase is two bits. Store j=ℓ+4h with ℓ,h in Z/4. Then a lap increments ℓ, adding one to h exactly at old ℓ=3. Reversal borrows exactly at ℓ=0. High phase is a writable carried coordinate, with four genuine states above **each** internal record. A probe can reveal it from history. Simultaneous q plus the three p4 readings distinguish all sixteen directly (ring.py). No second physical writer is inferred.

For any two still-colliding phases in a short history there exists a future binary answer with contrast one. With L=[1,−1] its squared defect against L*L is one and the minimax absolute error at that observation is 1/2. A constant half attains this worst-case bound. After six exact readings all future errors can be zero. This is deterministic indistinguishability, with no probability measure or noise claim. For a typed readout with per-state implementation error ε the contrast is at least max(0,1−2ε) by the triangle inequality.

**Important distinction.** G uses cyclic placement in the frame of the next actor. In the lab the active pair advances, and after three contacts the frame is identical. Indexing G by an event counter k therefore gives O₁₁ₖ, with placement restored at k divisible by three. The physical design in BUILD.md uses this conjugacy at *every contact port*. The rank-two counterexample requires another encoding. It cannot use the same distinct 16-state identification.

## Theorem 2. Which coupled binary memories double at every scale?

A second construction trades compactness for a direct binary encoding and extension to arbitrary finite depth. At a common port take n bits from low to high. A bijection commuting with all prefix restrictions, with bijective reduced dynamics, must have

    xᵢ′ = xᵢ XOR fᵢ(x₀,…,xᵢ₋₁).

For fixed old lower prefix the two extensions must map to distinct extensions of its image. This also proves sufficiency and inverse reconstruction low-first. Composition and inverse preserve the quotient for every signed word. Prefix-compatible readouts descend, as do compares and conditional updates on retained positions. A joint probe involving higher bits requires constancy on each entire fiber, including after the requested continuation. Prefix projection alone does not promise this.

**Full cycle iff each fᵢ has odd weight.** Induct from the singleton empty prefix. Over a full lower tour the high bit receives the XOR of the entire table. Odd weight doubles the period. Even weight splits it into two equal tours. A lower projection with several cycles already precludes transitivity. Hence there are 2^(2ⁿ−1−n) full-cycle laws. Removing dependence on any one lower bit makes a table even by pairing. The fewest active rows per table is one, achieved by the all-ones carry. Applying these flips high-first adds one. Low-first subtracts one. These are fixed words, independent of the state. The compatible inverse limit is the dyadic adding machine. Any positive return time would have to be divisible by every power of two. Only the infinite mathematical limit is aperiodic.

At n=4 all 32,768 tables give 2,048 full cycles. A missing middle carry reduces the two-wheel period to four. A carry one phase early retains period 16 but sends 2 to 7 instead of 3. Test transitions. For the binary counter's highest bit the word is 0ʰ1ʰ with h=2ⁿ⁻¹. At window length k≤h the largest class is h−k+1 since a window spanning a change determines its location. This probe costs eight consecutive readings at n=4 versus six for the triple probe. The distinction depends on the receiver.

## Compiling the binary construction in the same turn algebra

Each bit is grade 1 or 2. Lowercase letters a through h are fixed port actors p0 through p7. X,Y are live lower grades. Each letter turns the single target. The shortest words for a flip controlled on zero, one or two ones are

    aba                acfXbfXca                acXbfYfXfbYca

All three fix 10,17,63 on every control branch. Lean checks all five letters. search.py breadth-first searches joint truth tables on the two input letters, alternating complete layers from start and goal until the first intersection. Moves are involutions. Disjoint balls rule out every shorter path. The lower bounds concern this target-only alphabet, with no multi-target gates or preassembled actors.

The five grades Q=(1,2,10,17,63) compare pairwise to one off-diagonal. A turn through Qᵢ+Qⱼ exchanges those two and fixes the other three. cycle.json lists a word for every exchange by conjugating a port turn with a comparison-preserving transport. Conjugate the short words to get any conditional exchange. For three controls take the commutator of (01) on the first condition with (02)(13) on the other two. When both hold this gives (01)(23), otherwise identity. The resulting 78 turns plus 13+9+3 give **103** per four-bit forward lap. No optimality claim for 78 or 103.

More generally request a 3-cycle (i j k) conditional on all controls. With one or two controls use two exchanges. Split larger lists in half and form the commutator of conditional (i h j) and (i l k) with h,l the two unused letters. It cancels if either half is false. Direct multiplication gives the requested rotation or its inverse, corrected by reversing the word. This balanced recursion has cost O(k²) for k controls by padding to the next power of two or bounding the depth and branching factor four. Two such rotations give a double exchange. Thus O(n³) turns suffice for the entire lap. cycle.py uses single-character variable names for the tested sizes, with exhaustive control tests through eight. General lists use distinct names.

A useful parity obstruction explains the excursions. Every reversible gate on fewer than n binary positions, extended by identity on the others, has even sign by repetition. One 2ⁿ-cycle is odd. For n≥3 no composition of binary-position gates of arity ≤2 that preserve the binary alphabet at every step can give this lap with no auxiliary positions. Here a target leaves that alphabet. In fact the controlled flips also suffice for arbitrary finite binary permutations. Invert selected controls before and after a fully controlled flip to exchange neighboring cube vertices, then use connected paths to generate all transpositions. A permutation need not preserve the prescribed prefix scales.

## Matched resources and boundaries

On the 16-phase task with exact outputs and inverse, any deterministic predictor at arbitrary initialization needs at least 16 distinguishable states whenever the full future separates phases. A four-bit state-space counter attains it. A forward binary implementation uses one inversion and three conditional toggles, with one, two and three controls. A one-hot recurrent threshold implementation uses 16 state units, 16 unit-weight recurrent links with threshold 1/2, and a selected output sum per binary channel. Reversal needs reverse wiring or selection. The unifilar future partition has 16 states on the separating task, four on internal q alone. No entropy or training-rate comparison is implied.

The compact construction uses three eight-coordinate grades, a fixed three-pair order and three turns per lap. The single probe adds a fixed witness and one comparison per lap, plus six samples for synchronization if phase is unknown. The binary compiler uses four live grades, eight fixed actor ports, ordered routing, 103 turns and four comparisons for full state. Both share the supplied 8×8 comparison table. These costs describe live semantics. The archived language uses fresh names. Ring.obl retains 192 turn results and 1,152 probe results including both seeds and inverses. Orbit.obl retains 3,296 turn results plus 128 observations. Neither file runs an infinite feedback loop. Repeatability follows from closure on outputs. The physical encoding additionally pays for input orientation, stored shaft positions, contact geometry, braking and work. No claim of faster learning, free timing, universal scaling of the analytic cone, or autonomous extraction of energy.
