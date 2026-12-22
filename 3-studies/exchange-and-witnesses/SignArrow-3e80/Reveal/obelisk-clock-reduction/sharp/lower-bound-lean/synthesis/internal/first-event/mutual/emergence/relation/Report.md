# The Single Merge Theorem

## When a reversible relationship has a one-way record

**A pair can have an intrinsic point of contact even when its individual endpoints have no intrinsic origin.** On an infinite alternating component, the entire contact history can be represented by an integer relation. Compress it while keeping exact contact and one completed move calculable from the current record. The compression forces exactly one irreversible merge, a unique first persistent mark along the complete orbit, and the full set of admissible words.

The direction is conditional. The pairings permit the opposite order and lossless retention. A static restriction of allowed configurations can never by itself forbid the reverse of a legal path.

[Combined Lean proof](RelationalBoundary.lean)  ·  [New proof only](New.lean)  ·  [Axiom audit](audit.log)  ·  [Native results](native.log)

## 1. What the record forced

### The Contact Coordinate Theorem

Let A and B be perfect matchings on X, represented by fixed-point-free involutions. Set g = BA with A applied first. Work on components on which the integer powers of g acting on a point have no repeats. In Lean the type X is restricted to such components. The model contains two endpoints related by an odd word. Cases where the endpoints lie on different components or are related by even words are outside the construction.

Every odd word reduces to gʳA. Denote the pair by (x,y) with y = gʳAx. Write r in the unique form

    r = −2z       for c = 0
    r = 1 + 2z    for c = 1.

These are coordinates of a word. No physical distance, timestamp, phase origin or external marking operation enters this definition. Swapping x and y preserves r since gʳA is an involution. Interchanging A and B replaces r by 1−r, changing c and preserving z. Simultaneous relabelings commuting with both pairings preserve the mate formula. Aperiodicity makes the encoding injective. The integer z is thus an intrinsic relationship of the endpoints, even with the matching names exchanged.

The endpoints are direct partners under A or B exactly at z = 0. This is a distinguished origin supplied by a relationship. The earlier single-state theorem remains valid.

For clarity, c identifies the generator conjugate to gʳA by a power of g. Applying one and the same original pairing to both endpoints gives two possible updates.

| Selector | Physical choice on both endpoints | Action on z |
|---|---|---|
| α | The other generator, indexed by 1−c | −1−z |
| β | The generator indexed by c | −z |

The calculation is conjugation of gʳA by the selected pairing. On r it gives −r or 2−r. Both operations preserve c. Both lift to genuine fixed-point-free involutions on the represented ordered endpoint pairs. At direct contact β exchanges the two endpoints. The relationship stays fixed there.

Set d(z) = 2z for z ≥ 0 and d(z) = −2z−1 for z < 0. This is a bijection to the natural numbers. In depth coordinates the two rules give the alternating ray

    β fixes 0     0 ─α─ 1 ─β─ 2 ─α─ 3 ─β─ 4 ─α─ 5 …

The root is determined by contact. The two coordinate descriptions are equivalent. This ray follows from the permitted common action on two endpoints. A simultaneous choice on both is an operational assumption.

[Coordinate identities](RelationalBoundary.lean#L4424) · [Matching exchange](RelationalBoundary.lean#L4531) · [Endpoint lift](RelationalBoundary.lean#L4563) · [Concrete infinite model](RelationalBoundary.lean#L5037)

### The Two Selector Theorem

Consider every deterministic rule on the relationship alone which chooses one permitted common move at each z. If the result is a bijection on relationship classes, it is exactly α or β.

Indeed, if f(z) = −z, the output −z−1 still needs a preimage. Its only candidates are z and z+1. The first is already occupied, so f(z+1) must equal −(z+1). Conversely, that choice at z+1 prohibits f(z) = −1−z by injectivity. The Boolean choice is consequently constant on ℤ. Either selector alone undoes itself at the next application.

If a completed block uses two distinct such reversible selectors and the first has to change the relation at contact, the only order is α then β. Its action G is z ↦ z+1. Reversing the order gives z ↦ z−1. Here the first-change condition is explicit. Reversibility alone supplies both orders.

[Selector classification](RelationalBoundary.lean#L4609) · [Unique block under the first-change condition](RelationalBoundary.lean#L5149)

### The Single Merge Theorem

Write R for any deterministic record of z taking values in an arbitrary set. A transformation u **descends** to the record if there is a function on attained records that sends R(z) to R(u(z)) for every z. The exact Obelisk test is

    R(x) = R(y)  ⇒  R(u(x)) = R(u(y)).

This quantifies over all representatives of every attained record. No hidden copy of z is available to the decoder.

Assume that R answers whether the endpoints are in direct contact, G descends, and R identifies at least two positions. Then the following conclusions hold simultaneously.

1. The induced successor of record values is onto. Precisely one value has two distinct predecessor values. All others have one.
2. The record itself determines a persistent flag. It changes from false to true across a unique edge of the full signed orbit.
3. For every finite word in α,β, three tests agree. The word descends to R, it preserves that flag on all inputs, and its action on relationships is Gᵏ for some k ≥ 0.
4. No finite set of record values suffices for this exact contact task on the whole orbit. Restoring every reverse query requires distinguishing all integer positions.

**Proof.** If both unit directions descended, any equal records at distinct x and y could be shifted by −x to equal records at 0 and y−x. The contact answer forbids this. Therefore the inverse fails the fibre test. There are a < b such that

    R(a) ≠ R(b),      R(a+1) = R(b+1).

Put p = b−a. Forward determinism propagates this equality and makes the entire tail from a+1 periodic with period p. Within that tail an equal successor forces equal predecessors by advancing p−1 more times. Consequently the smaller argument of a second genuinely distinct merging pair cannot be larger than a. Interchanging the two witnesses rules out a smaller one. Its other predecessor must have record R(b) by the same tail argument. Every record has a predecessor since the original shift is onto. This proves the single merge.

Define the mark without introducing a designated terminal value.

    M(z)  ⇔  some positive number of completed turns returns to R(z).

Equality of records determines identical future values. Thus M is readable from R. Every z > a is marked. If any z ≤ a recurred, its period would propagate to both a and b, and the successor equality would imply R(a) = R(b). Thus M(z) holds precisely when z > a. The unique transition occurs at a. This is the no-reset law.

A negative shift that descended could be followed by forward unit turns to implement −1. A descending reflection would conjugate G to its inverse and give the same contradiction. Every word reduces to a translation or a reflection. These facts classify all descending words. They are exactly the words preserving the derived flag. All positions up to a are distinct in the record, which proves the infinite lower bound. Any two positions can be translated to opposite sides of a, so full signed profiles separate every pair. ∎

The single merge and recurrence arguments actually require only forward descent and failure of inverse descent. Exact contact plus genuine compression imply that failure. This makes no-reset a consequence of record consistency under the stated conditions. The predicate M need not be decidable by a finite search for a general R.

[Single merge](RelationalBoundary.lean#L4720) · [Readable recurrence](RelationalBoundary.lean#L4778) · [Exact word equivalence](RelationalBoundary.lean#L4789) · [Contact forces the obstruction](RelationalBoundary.lean#L4913)

### The Contact Record Theorem

Ask whether the endpoints are direct partners now and after any nonnegative number of completed turns in the chosen order. The coarsest exact record, up to relabeling, is

    C(z) = max(1−z, 0).

There are three equivalent descriptions. The integer formula gives the label. Its value is 1 at depth zero, 0 at positive even depth, and floor(d/2)+2 at odd depth. Its fibres are exactly equality of the entire Boolean profile n ↦ [z+n = 0] for n ≥ 0. The label is zero when no such n exists and otherwise equals n+1. Every contact-preserving record admitting G must determine this profile.

The induced dynamics is simply C ↦ max(C−1,0). The first irreversible event is 1 → 0. The flag M is exactly C = 0. On the earlier two seven-corner displays, use joint blank (0,0) for C > 0 and (1,1) for C = 0. A shared A signal occurs exactly at C = 1, with idle elsewhere. Lean verifies this update against the original gates. An endpoint pair at contact therefore causes a first write at the next completed turn. It stays written under every further forward turn.

The displays are outputs of the joint relation. They do not themselves store the unbounded countdown. No independent local protocol for acquiring c, computing z, or selecting a block schedule is assumed proven. The pulse uses the joint record.

[Static formula and profile](RelationalBoundary.lean#L4854) · [Minimality](RelationalBoundary.lean#L4888) · [Two-monitor update](RelationalBoundary.lean#L5068) · [End-to-end witness](RelationalBoundary.lean#L5158)

## 2. What it did NOT force

### The Retracing Theorem

For any number of internal variables, any predicate selecting admissible complete configurations, and any family of involutions, every path that remains within the selected states can be reversed within them. Reverse its edges in order. Each inverse is the same involution and the reversed path visits only the same states. The Lean path induction includes the empty path, a permitted edge and composition.

Consequently a state constraint alone cannot make microscopic reversal impossible. The premise that only a specified record is available to predict the next record changes the question in a measurable way.

| Premise removed | Exact rival or collision |
|---|---|
| Access restricted to the compressed record | Retain z. Both directions act bijectively. |
| Demand for contact | A constant record admits every word. |
| Proper compression | Jointly retain C(z) and C(−z). These recover z. |
| Preferred order | At z = 0 the two ordered blocks give the same initial C = 1 and different next C, namely 0 and 2. The mirrored reading C(−z) admits the reverse order. |
| A second distinct selector | Repeating either selector gives identity. |
| Infinite component | On a finite complete state space a permutation has finite order. Any quotient admitting that permutation admits its inverse as a nonnegative power. |
| Synchronized endpoint choice | The proof classifies only common moves on the odd-word sector. Independent endpoint controls give a different action. |

The ordered block is a composition of two reversible *selectors*. The actual letters A and B used by them depend on the endpoints. Finite words in the statement of the theorem are uniform words in these selectors. The theorem does not forbid external control, access to a finer record or postselection of representatives.

The strict write is existential on the full orbit. A system prepared beyond contact has already entered the recurrent part. A system that never executes a block has no compulsory event. The abstract rule for one port in Obelisk is separate from the fixed-point-free global model studied here.

[Reversible paths](RelationalBoundary.lean#L5139) · [Mirror witness](RelationalBoundary.lean#L4921) · [Order collision](RelationalBoundary.lean#L5119)

## 3. Exact minimum repair

### The One-Bit Predecessor Theorem

For the canonical record the smallest counterexample is z = 1 and z = 2. Both read 0. Reversing one turn would have to produce respectively 1 and 0. There can be no function of the current reading with those answers.

In the general single-merge setting a tag on the previous record repairs the next record exactly when it separates R(a) and R(b). Necessity follows by testing that pair. Sufficiency follows because it is the only distinct merging pair of record values. The bit testing equality with R(b) attains the bound. At contact the separate task of identifying which block order was selected also needs and admits one bit.

[Exact predecessor criterion](RelationalBoundary.lean#L4736) · [Attaining bit](RelationalBoundary.lean#L4746) · [Order bit](RelationalBoundary.lean#L5131)

### The Reverse Memory Theorem

With C available, ask for all readings C(z+k) for k ≥ −N. This is a bound on net displacement. The exact supplemental alphabet size is **N+1**. A fixed-length classical code costs ⌈log₂(N+1)⌉ bits.

On C = 0 the positions 1,…,N+1 have the same record, and at k = −N have N+1 different outputs. The achieving tag is min(N,max(z−1,0)). If C > 0 then z = 1−C. Otherwise the tag determines z until saturation, after which every permitted answer is 0. This also implements all Boolean contact queries in the window.

Even asking only for direct contact after j reverse turns for 0 ≤ j ≤ N forces a quantum carrier of dimension **N+1** on the C = 0 fibre. Each pair of profiles differs for some j, including the all-negative profile of the final class. Exact readout separates their supports into orthogonal subspaces. The Lean proof allows mixed preparations as normalized finite ensembles and two linear branches per query whose combined map preserves inner products. A basis indexed by the capped tag with diagonal masks attains equality. This is an exact query cost conditional on the supplied record. It does not claim a finite reversible implementation of an unbounded history.

All classical target and repair tests use **Obelisk.recovery_iff_constant_on_fibres**. In particular allowing arbitrary reverse depth forces an injective refinement on the entire relation line. Remembering the full position attains it.

[Classical necessity and attainment](RelationalBoundary.lean#L4984) · [Quantum necessity and attainment](RelationalBoundary.lean#L5013) · [Unlimited reversal](RelationalBoundary.lean#L4822)

## 4. Next foundational reduction

### The Contact Order Criterion

Within the two-selector model one question remains before the conditional arrow can become compulsory. Must the first selector of a completed interaction change the relationship at direct contact? The unique reversible selector with this property is α. Requiring two distinct selectors then fixes β second. If β acts first at contact it exchanges the underlying endpoints while leaving their relationship unchanged. This is a legal microscopic move and supplies the opposing witness.

Even after order is selected, preserving the entire relation allows reversal. The exact mathematical alternative is now sharp. For a contact-resolving record supporting the selected forward turn, **reverse descent is equivalent to retaining the complete signed relation**. Any genuine identification enforces the causal boundary. The pairings by themselves do not compel that identification or the execution of any turn.

[Block uniqueness](RelationalBoundary.lean#L5149) · [Full-retention equivalence](RelationalBoundary.lean#L4897)

---

### Verification

* The [5,187-line combined source](RelationalBoundary.lean) was checked with Lean 4.36.0 using one thread and warnings as errors. The [axiom output](RelationalBoundary.log) covers 398 inherited and 90 new lemmas and theorems plus the recovery theorem. All use only standard axioms or none. The [guarded probe](Probe.lean) uses the continuation theorem. Zero Lake builds.
* [Earlier cases](replayed) include 48 core and 58 local checks. The inherited dimension-nine binary-word rejection was also reproduced. The [new replay](replay.py) checked 13,192 endpoint combinations, eight reversal horizons, quantum dimensions 2, 4, 8 and four periodic tail controls. Six finite path tests are computational controls. The negative orientation routes in the [canon transcript](queries) are respected. Neither unsigned transport nor an entropy gradient is used to infer an orientation.
* All 15 core jobs were submitted with checked SHA-256 expectations and [repeated independently](independently.log). The local suite completed once. An extra repeat of the 14-state memory example hit the local engine's 15-second limit during a second sweep. The identical input subsequently passed and matched the archived result. The full second local sweep was not needed to establish the kernel theorems.
* [Interaction checks](visual.log) exercised 140 routes and 80 query settings across five widths. Light and dark previews were inspected and both controls exercised in the browser. These diagrams illustrate finite windows. No visual truncation enters the proof.
* Run **sh Recheck.sh** from the extracted study on the configured host to reproduce the principal checks. The shared read-only cache and named Obelisk executables must already be installed. [Engine hashes](engines.sha256), frozen parent digests, input files and expected outputs are included. The combined Lean file is the standalone entry point against the shared cache. The other section files are source fragments.
