# The Separate Roots Theorem

*When two systems can each keep infinitely much and still lose their relationship*

Start with two roots joined by a pairing. Each system can keep its root and follow as many of the two pairings as it likes inside its own region. Suppose their regions share no endpoint when the roots touch. Keep those same instructions as the roots move apart.

**The very first gap destroys the ability of the joint record to count any further gaps.** Give a decoder both systems, including every equality and both possible pairings between every pair of retained endpoints. Allow infinite regions and unrestricted computation. All positive separations in the chosen orbit still have exactly the same record.

A different choice of accessible endpoints changes the conclusion. Let the division between the systems move in response to both roots. They can then keep the complete relationship while remaining disjoint. For *n* consecutive placements from contact, the exact cost in a connected pair model is **⌈n/2⌉ distinct joint shapes**. A changing boundary can carry information.

| Access to the two systems | Sharp conclusion |
|---|---|
| Fixed internal walks, disjoint at contact | Every positive placement has one common record |
| Fixed interleaved pairs | Perfect recovery, disjoint at all placements |
| Moving connected intervals, chosen with knowledge of z | Eight joint shapes suffice for 15 placements, seven fail |
| Moving connected intervals, chosen only from earlier answers | Fourteen queries distinguish 15 answers, thirteen fail |
| Restore N reverse steps from the maximal fixed views | N+1 auxiliary symbols or 2N extra retained pairs |

The last three rows concern different resources. A boundary chosen using the hidden relation can already contain information about it. A boundary built from previous observations cannot use that shortcut.

[Standalone Lean source](MutualRetention.lean) · [Main new proof sections](New.lean) · [Interleaved control](Interleave.lean) · [Kernel audit](audit.log) · [Obelisk replay](native.log)

## 1. What the record forced

### The Alternating Coordinate Theorem

A perfect pairing is a fixed-point-free involution. Write A and B for two such maps on the same set. Restrict to an infinite alternating component, where the powers of g = BA never repeat on a point. In the formal statement the type has been restricted to components with that property. Use the family of related roots

    x                         y(z) = g^(−2z) A x,      z ∈ ℤ.

The parameter z counts reduced words. No physical distance, time, coordinates on the ambient set, or external reference is an input to the two records. The family is a supplied sector of odd words. The earlier contact-coordinate result proves uniqueness of the label and invariance under exchanging the two roots. The present proof works with the A-contact sector. It does not presume an ordering of all possible pairing systems.

Use one B pair as a cell. In the chart at x the two ends of cell i are

    (i,0) ↦ g^(−i) x                 (i,1) ↦ B g^(−i) x.

B interchanges the ends. A joins (i,1) to (i+1,0). The independent chart at y(z) is obtained in the first chart by the reflection

    m_z(i,b) = (−1−2z−i, 1−b).

These formulas are theorems about the pairing action. The charts are injective, m_z commutes with both pairings and m_z exchanges the roots. No coordinates are written into the observed table. Its indices are the local pairing paths, which are meaningful in every placement.

[Coordinate uniqueness](MutualRetention.lean#L4499) · [Pairing charts on arbitrary carriers](MutualRetention.lean#L5842) · [Actual root comparison](MutualRetention.lean#L6121)

### The Separate Roots Theorem

The two retained sets L and R may differ. They may even end halfway through a B pair. Each contains its own root. Every retained endpoint can be reached by a finite pairing walk from that root through retained endpoints. The sets of local addresses are fixed across placements. At z = 0 the two embedded sets are disjoint. This last condition is imposed at **one placement only**.

For each z take the entire induced table D(z). For all local addresses on either side, record whether both are retained and the endpoints are equal, A-mates or B-mates. In particular a self-equality test reveals membership. The two sides can pool all of this information. The target is z itself. There is no additional comparison through an unretained intermediary and no auxiliary memory of a prior placement.

**Proof.** At contact, the A partner of each root is the other root. No internal walk can cross that edge. In the chart at either root, the first step into a negative cell would land on exactly that forbidden partner. Induction on arbitrary internal walks bounds both domains by the outward half consisting of all cells i ≥ 0. Conversely, every endpoint of this half can be reached internally. Thus there is a unique greatest allowed pair of fixed views. It was unnecessary to prescribe rays, equal views, whole cells, finite memory or a compression map.

For z > 0 the outward halves lie in cells i ≥ 0 and i ≤ −1−2z. No equality or pairing joins them. Each internal table is unchanged because the chart transition preserves the pairings. Therefore

    D(0) ≠ D(1) = D(2) = D(3) = ⋯ .

At z = 0 the two roots themselves witness the A edge. The equality above holds for every allowed pair of views, including the greatest pair. All positive z labels are distinct in the full system. The collision survives any further function of D.

By [Obelisk.recovery_iff_constant_on_fibres](MutualRetention.lean#L6), a target is recoverable precisely when equal records imply equal targets. Apply it first to z and then to D(z−1). The records at 1 and 2 coincide but their predecessors differ. Neither decoder exists. In the [native table](native/out.table.json) the first reverse collision on the sampled rows has indices 11 and 12, corresponding to z = 1 and 2. [Local recovery](native/outminuslocal.out) needs two auxiliary values and the [checked native run](native/outminus.checked.out) needs one binary probe. [Forward recovery](native/outpluslocal.out) needs no extra bit. Any exact tag would have to separate all positive integers, so a finite tag cannot repair it.

[Internal walks and maximality](MutualRetention.lean#L5993) · [Disjointness at contact](MutualRetention.lean#L6031) · [Collision](MutualRetention.lean#L6069) · [End-to-end theorem](MutualRetention.lean#L6126)

### The Contact Countdown Theorem

For the greatest views, equality of the complete induced tables is equivalent to equality of either one of the following records.

    C(z) = max(1−z,0)            H_z(n) = [z+n=0],    n ≥ 0.

The second record asks about root contact after every nonnegative translation. For z ≤ 0 its single positive answer locates z. For z > 0 every answer is negative.

The complete turn B then A, applied on both roots and expressed back in their local charts, sends z to z+1. The reverse order sends z to z−1. The visible update in the first order is C ↦ max(C−1,0). In particular 0 and 1 as *placements* begin with different tables and acquire the same table. This is a genuine many-to-one update of an attained record. At the microscopic level both pairings and the completed turn are bijections.

For smaller separate views the forward update need not exist. If it does, every future contact is calculable from the current table, so the table determines H. The greatest table already determines every smaller one. These bounds coincide. The same conclusion holds for any further function of the greatest table which still decodes contact and updates itself exactly. For this record, the finite words in the two common pairing moves that act consistently on every representative are precisely the nonnegative translations. No such word carries a separated pair back to contact.

[Turn and trimming](MutualRetention.lean#L5238) · [Countdown and permitted words](MutualRetention.lean#L5609) · [Two-sided determination](MutualRetention.lean#L5658) · [Maximal attainment](MutualRetention.lean#L6090)

### The Incidence Theorem

For arbitrary sets P and Q of whole B cells, including scattered sets, write V(z) when at least one cross equality or paired edge exists. Direct inspection gives

    V(z)   ⇔   ∃ i ∈ P, j ∈ Q with −2 ≤ 2z+i+j ≤ 0.
    D(z) = D(w)   ⇔   z = w  or  (¬V(z) and ¬V(w)).

The three integer offsets describe an A edge on one side, a shared cell, or an A edge on the other side. A particular positive indexed cross test fixes z by equating its two endpoint addresses. If every cross test fails, each chart still has the same internal table. This proves both implications. It also gives a decoder on the visible placements. For a fixed shape the only possible loss is the merging of placements with no cross evidence.

[All indexed comparisons](MutualRetention.lean#L5260) · [Separation and repair](MutualRetention.lean#L5351)

### The Direction Theorem

Suppose P and Q are each an interval of whole cells containing their local cell zero. Say a unit shift is readable if a decoder can return the shifted table from the current table for every integer placement. Then the following equivalences hold.

| What the table can do | Exactly when |
|---|---|
| Compute the shift +1 | P or Q extends unboundedly above |
| Compute the shift −1 | P or Q extends unboundedly below |
| Recover the full z | Both preceding conditions hold |

For instance, when both sets have upper bounds, sufficiently negative placements give the same table. Repeated +1 shifts would take one such pair to 0 and −1, which are distinguished by root contact. This rules out +1. When either set extends unboundedly above, interval filling gives a cross test at every negative placement. Any invisible placement stays invisible as z increases. This proves sufficiency. Reversing the inequalities proves the other case.

Consequently identical proper rooted intervals **always** have an infinite collision, even when each is infinite. Identical unbounded proper intervals select exactly one of the two directions. In that orientation, recurrence of the current record after a positive displacement is itself readable and has a unique transition from false to true. This conclusion uses the orientation of the views. It gives no law compelling an update to occur.

[Interval classification](MutualRetention.lean#L5437) · [Infinite collision](MutualRetention.lean#L5569) · [Unique direction on the actual carrier](MutualRetention.lean#L5978)

## 2. What it did NOT force

### The Interleaving Theorem

Keep the same set of addresses on both sides, independently of z. Each retains precisely the even-numbered B cells in its own chart. Its root is present. The reflection m_z changes the parity of every cell index. The two embedded regions therefore partition the entire component at every placement, without a single shared endpoint.

The relationship is nevertheless perfectly readable. The A edge at the first root lands in cell −1 of its chart. That same endpoint belongs to cell −2z in the other chart, which is always retained. Reading which local address meets the first root determines z. The systems never need to select different domains. They pay for this access by keeping scattered endpoints beyond the reach of any walk internal to one system.

This gives a countermodel even to a stronger proposed axiom that the systems must be disjoint, identical in their own charts and together exhaustive. The extra condition needed by the Separate Roots Theorem is the ability to reach every retained endpoint internally.

[Fixed disjoint partition](MutualRetention.lean#L6361) · [Native recovery](native/interleavealllocal.out)

### The Moving Boundary Theorem

**Perfect pairings alone do not force universal forgetting.** Even requiring the two regions to be connected and disjoint at every placement leaves a lossless, exchange-symmetric alternative. Here is an explicit rival on exactly the same alternating component.

Let the two systems divide every whole B cell between them. Require the same rooted interval in their own charts and allow its shape to depend on both roots. There is precisely one possible division. In either local chart it is

    z ≥ 0         retain i ≥ −z
    z < 0         retain i < −z.

The exchange map sends cell i to −1−2z−i. It interchanges cells −z−1 and −z. These are the two cells incident on the middle A edge. Each interval must contain the side of this edge that contains its own root. Reaching the far cell would require both cells and violate disjointness. Exhaustion forces every cell on the near side. The middle comparison always survives, so its indexed endpoints recover the placement exactly.

There is a coordinate-free description. Exchange the two roots by the pairing-preserving reflection. Delete the edge whose endpoints this exchange interchanges and keep the connected component of each root. The exchange has only one such edge since an interchanged B cell would require 2i = −1−2z, and an interchanged A edge fixes the cut between −z−1 and −z. This description is a written deduction from the chart identities. The interval division, its uniqueness and recovery are formalized.

**What changed?** The systems now have access to a joint rule for where their regions end. A decoder can learn something from that decision. Fixed addresses and moving addresses are different records. Existence of the division does not give separated systems a protocol to construct it with zero communication.

[Unique exhaustive division](MutualRetention.lean#L6159) · [Recovery from the moving table](MutualRetention.lean#L6187)

### The Closure Theorem

If a rooted domain on the alternating component is closed under both pairings, iteration from the root reaches the entire component. Keeping the full component is always an admissible mathematical model of the bare pairings. Even two proper fixed domains, one extending upward and one downward in its own chart, can recover z if overlap is allowed. The absence of an obligation to forget therefore persists under several interpretations of a subsystem.

All losses here concern an explicitly specified record. The whole pairing structure continues to distinguish y(1) from y(2). Recovering the missing endpoints, retaining earlier observations, permitting comparison by a word through the outside, or letting the availability of addresses itself encode the placement changes the input. Nor do the static pairings force motion, the occurrence of an observation or a thermodynamic arrow.

[Full closure](MutualRetention.lean#L5709) · [Two proper lossless views](MutualRetention.lean#L5670)

### The Scattered Pair Theorem

Contiguity matters. Add just cell −6 to one outward view. The placements with a cross test are exactly z ≤ 3. A +1 update still works, whichever side receives this extra pair. Give both sides that extra cell and its comparison with its counterpart also exposes 5 and 6. Placements 4 and 7 now collide, while 5 and 8 differ. A +1 decoder fails. Jointly adding the two isolated pairs introduces a comparison absent from either one-sided extension.

[Exact witness](MutualRetention.lean#L5752) · [Saved input](native/holepluslocal.in) · [Obelisk collision](native/holepluslocal.out)

## 3. Exact minimum repair

### The Two Placements Theorem

Consider n placements z = 0,…,n−1. Let a joint shape specify any two connected intervals of B cells, each containing its own root. The intervals can differ and change with z, but each selected pair must be disjoint in the actual embedding. The decoder receives the full indexed table. It sees which addresses exist through the diagonal equality tests. It does not receive the shape index separately.

**The minimum number of distinct joint shapes needed to recover z is ⌈n/2⌉.**

Fix one shape. Disjointness rules out i+j = −1−2z. Because both intervals contain zero, every integer from i+j to zero occurs among their sums whenever i+j ≤ 0. Hence every sum satisfies i+j ≥ −2z. A mixed test can now occur only at the minimum sum −2z. For this fixed shape at most one admissible z has such a test. Every other admissible z has the very same silent table.

A shape and one bit saying whether a mixed test exists therefore determine the whole record on this family. If the record decodes z, the map from placements to shape and bit must be injective. With m shapes this gives n ≤ 2m. It also proves that finitely many shapes cannot retain every nonnegative placement.

For attainment, at z = 2s or 2s+1 give each side all cells i ≥ −2s. The systems are disjoint. Each can identify the endpoint of its own interval from its retained addresses. The mixed A edge exists exactly at the even placement. Read off s, then append the parity indicated by that edge. This uses precisely ⌈n/2⌉ shapes. For n = 15 there are eight choices, with just one use of the last shape. The word “cost” counts distinct pairs of retained regions. A physical mechanism for choosing them is a separate resource.

[One shape gives at most two tables](MutualRetention.lean#L6209) · [Injection bound](MutualRetention.lean#L6223) · [Attaining family](MutualRetention.lean#L6242) · [Fifteen-placement replay](native/moving15local.out)

### The Reversal Memory Theorem

For fixed whole-cell domains, any extra tag recovers the full relation if and only if it separates the placements with no mixed comparison. For separate internally accessible views, the positive ray already requires countably many tag values. This lower bound is attained by retaining z. For the maximal outward views it suffices to retain max(z,0), since C already gives every nonpositive z.

For the finite reversal problem let the two outward views reach a and b extra B cells inward, with a,b nonnegative integers. Put c = ⌊(a+b)/2⌋. The full table has exactly the fibres of

    C_c(z) = max(1+c−z,0).

The requested target is the entire family of these tables at z+k for **every** k ≥ −N, including arbitrarily long forward continuations. This is a family of net translations from the original input. It does not grant a fresh N reversals after each step.

**Auxiliary register.** Exactly N+1 symbols are necessary and sufficient. The placements c+1,…,c+N+1 coincide now and give N+1 distinct responses at k = −N. Store min(N,max(0,z−c−1)). When the countdown is positive it gives z directly. At zero, a tag below N specifies z exactly, and a saturated tag implies that every requested countdown is zero. This gives an explicit decoder. A binary register needs ⌈log₂(N+1)⌉ bits. The register must have been written while these distinctions were available.

**Extra physical reach.** If the only repair is to change the retained intervals to depths p and q, the complete feasible region is

    ⌊(p+q)/2⌋ ≥ ⌊(a+b)/2⌋ + N.

At a = b = 0 this reduces to p+q ≥ 2N. Any distribution along the frontier is optimal. An added single cell can therefore be useless alone and decisive with its counterpart.

**Quantum scope.** The inherited exact binary question model also requires and attains dimension N+1 for distinguishing the N+1 silent cases by the permitted contact questions at the baseline. This is the specific readability predicate in the source. No bound on approximate readout or arbitrary noisy dynamics is inferred here.

[General tag condition](MutualRetention.lean#L5396) · [Full reversal proofs](MutualRetention.lean#L5786) · [Distributed region](MutualRetention.lean#L5817) · [Quantum predicate and dimension](MutualRetention.lean#L4997)

## 4. Next foundational reduction

### The Ordered Search Theorem

Who selects the moving boundary? Requiring it to be selected from prior observations changes the answer. There is an exact time cost.

Let z be a fixed unknown nonnegative integer. A query selects two rooted connected intervals of whole B pairs. It must keep the regions disjoint on every placement still possible. The answer is their complete joint table. The query may depend on the entire transcript. The requested output min(z,N) distinguishes the N+1 cases 0,1,…,N−1, and “at least N”. There is no limit on local computation, memory, or the length of an interval.

**Exactly N queries are necessary and sufficient in the worst case.** In fact every legal procedure has the very same transcript through t queries on all placements z ≥ t. An optimal procedure can make this the only remaining ambiguity.

For five placements, the following rows show the finest attainable distinctions after each query. Each bracket is one unresolved class.

    queries        0      1      2      3      4
       0         [                              ]
       1          0     [                       ]
       2          0      1     [                ]
       3          0      1      2     [         ]
       4          0      1      2      3      4

**Lower bound.** The empty transcript is common to all. Suppose the transcript is common on z ≥ t. The next shape must be the same on that entire set. In particular it is disjoint at t. The sum inequality from the Two Placements Theorem gives i+j ≥ −2t. For any z > t a cross test would require i+j ≤ −2z, impossible. Thus all placements z ≥ t+1 give identical answers. Induction proves the claim. When t < N, places t and t+1 have identical histories and different required answers. The Obelisk fibre test excludes a decoder.

**Attainment.** At query index t, starting at zero, extend both regions t cells inward until they first meet across an A edge. Once they meet, leave them there. In the formal model their inward depth is min(t,z). The previous t answers already determine min(t,z), so the shape is a function of the transcript alone. The Lean theorem proves precisely this factorization. Disjointness holds at every step. The first contact query identifies z. After N unanswered queries only the saturated case remains.

### The Endpoint Extension Theorem

The ordered-search bound also holds for internally reachable sets that stop partway through a B cell. Here is a written extension beyond the whole-cell Lean result. Number the ends (i,b) by h = 2i+b. Each pairing step changes h by one, so a reachable set containing the root is an integer interval. In these indices the opposite chart is h ↦ −1−4z−h. Disjointness at t excludes a sum of −1−4t. Since the two intervals contain zero, all sums are at least −4t. At z > t a cross equality or pairing would need a sum at most −4z, which is impossible. The induction and the whole-cell attaining procedure therefore apply unchanged. The same argument gives the two-placements-per-shape bound for reachable endpoint sets.

The result is an optimal order for a specified task. Only the smallest remaining candidate can be singled out by the next disjoint query. In particular, choosing the midpoint by consulting the full relation and generating a midpoint from past disjoint observations are operationally distinct. There is no requirement in the pairing axioms to launch that search. The static inability to recover a past record cannot by itself make another interaction happen.

[Full-history lower bound](MutualRetention.lean#L6291) · [Causal attainment](MutualRetention.lean#L6314) · [Exact if and only if](MutualRetention.lean#L6339)

### Verification record

* **Kernel.** The [combined file](MutualRetention.lean) contains 488 inherited results and 115 new lemmas and theorems. The [axiom output](MutualRetention.log) includes the Obelisk recovery equivalence and a check for every declaration counted. The [probe](Probe.lean) uses the guarded continuation theorem. Lean 4.36.0 ran with one thread and warnings as errors. Only propext, Classical.choice and Quot.sound are permitted. No Lake builds.
* **Native evidence.** The [replay](native_study.py) builds finite indexed comparison tables directly from endpoint permutations, before assigning integer identifiers to equal tables. All [44 checks](pins.json) use the engine's embedded SHA-256 expectation and are paired with local recovery runs. [Four memory tests](native.log) independently exercise finite countdowns. Plain table windows sample placements −11 through 11, with the central 21 used for ±1 tests. They include the outward, reversed, complementary, bounded, extended, interleaved and scattered cases. Further tests cover 144 endpoint restrictions, 400 interval choices, moving cuts and full histories. The 14-query example collides [one query early](native/scan14at13local.out) and is [exact at 14](native/scan14at14local.out). Finite replays are witnesses and checks. The universal whole-cell bounds are proved in Lean. The endpoint extension above is a written argument.
* **Reproduction.** The native engine used its command-line launcher. The installed local suite's public Python interface was used for batch recovery and memory runs. A [command-line cross-check](launcher-check.json) returned the same reverse collision. [Prior fixtures](verified.log) include 63 checked core and 78 local results. The [dimension-nine rejection](reject.log) was reproduced. The [canon queries](queries), engine hashes and frozen input results are included. The two final native sweeps matched. The first 432 checks of the parent package matched the repeat checks exactly. The [interaction tests](visual.log) exercise the plots and saved-state restoration at five widths. The browser preview also confirmed the interleaving contrast, the four-step allocation and full identification at query 14.
* Run **sh Recheck.sh** inside the extracted folder on the configured host with the read-only Lean cache and both installed Obelisk suites. The [audit](audit.py) checks declarations, receipts and native results. The combined source is the standalone entry point. Files named for individual sections are assembly inputs.
