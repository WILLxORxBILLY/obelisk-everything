# What turns a generated query into a participating port?

[Interactive comparisons](Index.html) · [14 native programs](manifest.tsv) · [Kernel lemmas](Probe.lean) · [32 words](../gamma-support-01a2913b/Dictionary.md) · [Complexity register](../gamma-support-01a2913b/Complexity.md) · [Reproduction](run.sh)

**F8 fixes every comparison a generated profile would have. Port membership is still an execution decision.** There is a further mathematical obstruction. On the original full-rank frame, even granting every positive crossing output a port cannot create the dependency required by continued reciprocal crossing. One specific fusion of two silent profiles breaks that obstruction. The single fusion supplies a missing kind of profile. It takes six additional ports in total to repair the original preparation directly.

## What is being tested

The [author register](../../../ArkenOS/qntm-oblsk/obelisk/spec/README.md) gives [D7](../../../ArkenOS/qntm-oblsk/obelisk/spec/D7/text.md), [F4](../../../ArkenOS/qntm-oblsk/obelisk/spec/F4/text.md), [F7](../../../ArkenOS/qntm-oblsk/obelisk/spec/F7/text.md), [F8](../../../ArkenOS/qntm-oblsk/obelisk/spec/F8/text.md), [F12](../../../ArkenOS/qntm-oblsk/obelisk/spec/F12/text.md), [F16](../../../ArkenOS/qntm-oblsk/obelisk/spec/F16/text.md), [F18](../../../ArkenOS/qntm-oblsk/obelisk/spec/F18/text.md), [F19](../../../ArkenOS/qntm-oblsk/obelisk/spec/F19/text.md) and [F20](../../../ArkenOS/qntm-oblsk/obelisk/spec/F20/text.md). The current dictionary implements a typed profile algebra and a port algebra. In [Actor.obl](Actor.obl) the profile from other(G,H) equals produce(G,H), its list of port representatives is empty, and turn(candidate,D) evaluates. The [line](reject.log) and [physical graph turn](rejectGraph.log) independently reject that same candidate as a port. See the [checker](../fundamental-9d56c052/rust/src/checker.rs#L750). The author leaves A1 and A2 open independently of this implementation.

In F12 terms, X is the explicitly enumerated family in each test. S contains named comparisons on the current carrier, and a unit bit when used. T asks about admissible sends and a pair's indefinite F19 crossing from either starting order. The operation set includes ordinary F7 disagreement, F8 comparisons and [the existing receiver guard](../participation-trace/selector/Probe.lean#L168). An actor s compares positively with t, t has a degree-one neighbor and exactly one common neighbor has degree below that of s. The current comparison structure determines the entire menu. A positive physical turn adds s to t and updates all reciprocal comparisons. F19 exchanges slot order. Three turns exchange the two physical profiles and six return them. Thus checking three starts per orientation suffices. C counts shared Boolean products under F11. Added names, links, comparison reads and profile types are separate quantities.

The experimental extension admits a set of distinct, unrepresented, nonzero F7 profiles as extra port occurrences, keeping all old ports and comparisons. No deletion, slot replacement or intervening turn enters a direct repair. For a matrix D and coefficient columns S, F8 prescribes the extended table

    [ D       D S   ]
    [ Sᵀ D    Sᵀ D S ].

Its rank equals rank D by factorization through D and inclusion of D. Each extra column supplies a formal dependency. Every new port still has an old expression. Recomputing a query, replacing a slot by its turn and retaining an additional occurrence are three distinct operations. A D7 Boolean query formed with change need not belong to the F7 row space and then has no automatic F8 port interpretation.

Γ here means the finite port study at the fusion boundary. [The two-field invariants](../../obelisk-v7/core/Obelisk/Primitives.lean) give Γ, Γ₀ and two-setpoint admissibility. No new physical site, field metric, global clock or map from arbitrary comparison graphs into those fields is inferred. All path indices below are proof indices.

## 1. Which dependency matters?

A repeatable pair needs one exterior port touching only the first endpoint, one touching only the second, and one touching exactly both. Call their profiles u, v and w. The [three-phase argument](../gamma-joint-01a2913b/Report.md) rotates the outside groups 10, 01 and 11. Each must supply a receiver leaf in some phase. When shared, that same port is a lower common neighbor, so a duplicate violates uniqueness. The three required ports compare silently with one another and **w = u + v** as full rows.

Two consequences follow.

* A newly appended profile cannot be a repeatable endpoint while all its generating ports remain unchanged alongside it. Its exclusive leaf would evaluate to zero on every generator and to one on their sum. [Separator lemma](Probe.lean). It can act once, serve as support or change what others can do. This argument applies to the current span, and must be checked anew after replacement or erasure.
* With independent starting profiles define Q(s) as the parity of the number of selected anchors plus the parity of the number of positive pairs among them. This is the [earlier active-edge form](../gamma-reduction-01a2913b/Report.md) used on the full ten-port basis. Its polarization is B, since only cross terms survive. Each initial basis element has Q=1. If Q(a)=Q(x)=1 and B(a,x)=1 then Q(a+x)=1. Silent turns keep x. A silent produce gives zero, which cannot be a marker. Thus any positive production or crossing history, with arbitrary retention of outputs and continued spanning of the original space, leaves every nonzero participant at Q=1. Two silent such profiles have a sum with Q=0. They cannot supply the required triple. [Lean proof](lean.log)

The exact test beyond independent bases is whether Q descends to profiles. On formal anchor sums its value changes on adding a kernel vector k by Q(k), because B(k,s)=0. Consequently it descends exactly when Q vanishes on the kernel. A relation of odd Q removes this obstruction. It alone guarantees no particular legal send. This explains why the eleven-port example below behaves differently.

## 2. What the original ten ports force

Use [the actual initial matrix](../witness-29078/Relay.lean#L17) reordered B C E F G H I J D A, with low bit first. Its D contacts among the first eight have mask 26. The sole current send is G → D. Among the 45 pair sums, exactly **G + H** would become the only admitted sender after separate admission, acting on D. It has degree six. Its two common neighbors with D are C of degree five and G of degree seven. A remains the leaf. The sum G + D from the current send would remove the final leaf if appended separately. Every ordinary send then fails. [Candidates.obl](Candidates.obl) computes all guards with each new comparison derived from the chosen anchor bits. The same loss of all moves occurs for each of 512 admitted events in the two original wirings.

For G and D the existing leaf A gives v. Solving the two unit-column equations against the invertible old matrix forces exactly

    w = B + E + H + I + J + A    profile on old ports 272, coefficient mask 741
    u = B + E + H + I + J        profile on old ports  16, coefficient mask 229
    u = other(A,w)               compare(A,w) = 0

The plus signs mean F7. In [Actor.obl](Actor.obl), positive productions construct w. The named missing profile is u. The silent product is zero. No choice of signs or continuous frame enters this computation. Positive generation on this preparation reaches exactly 528 profiles, all the Q=1 profiles. Adjoining u creates the relation among A, w and u. Two markers alone still fail the degree guard.

For each non-marker in a group of size a, its number of contacts outside G,D must reach a + max(b,c) − 1 where b,c are the other group sizes. Its shared degree is that number plus two. Comparing with the two possible actor degrees gives the bound. After the two markers, the group sizes are 4,1,3. The remaining deficits at C,E,F,H,I are 4,2,2,3,3. Each added helper supplies at most one contact to C. Extra endpoint contacts cannot lower the bound. Thus at least four more helpers are necessary.

Here is an attaining six-port set. The coefficient masks in order are **229, 741, 584, 224, 235, 37**. The last four are F8 columns 38, 103, 202, 235. All five Q=1 profiles are built by actual positive products in Actor.obl. One silent disagreement suffices for the remaining profile. Only G → D and D → G pass initially. [Orbit.obl](Orbit.obl) returns the entire matrix after six physical turns in either order. [Presence.obl](Presence.obl) evaluates all 64 subsets of these six additions, with missing rows isolated for fixed-width evaluation. Only the full set works. [Six.obl](Six.obl) and its [certificate](Six.cert.json) recover readiness as the product of all six membership bits. Every raw bit is necessary. Five shared change nodes suffice and are necessary for direct evaluation on the full cube. With k products the Boolean degree is at most k+1 by replacing the first product by a new variable, inducting on the remaining products, then substituting the first quadratic expression into a multilinear polynomial. A precomputed readiness bit costs one retained bit. Its acquisition has separate cost.

### Why the repair still leaves a choice

For any minimum repair the four helpers must all touch C. None can contain G or D as a coefficient because it must be silent to the two exclusive leaves. None can touch G, since that would raise C's required degree in group 11. These four linear conditions leave 64 possible new profiles. [Direct enumeration](exhaustive.py) executes both crossing orders for all 635,376 unordered four-subsets. [A second calculation](full.py) uses degree bounds first. They agree on **14,409** repairs including 1,592 whose four helpers all avoid both endpoints. Their helper intersection is empty. The two marker profiles alone occur in every minimum repair. Another 2,298 repairs admit a new sender alongside the repaired pair. [Additional sends](added.log) show that 89 of 2,518 such sends preserve this pair's readiness.

| New Q=0 profiles | Least added links | Repairs at that link count |
|---:|---:|---:|
|1|23|10|
|2|20|1|
|3|21|30|
|4|20|8|
|5|21|6|

One exception is necessary and sufficient even at minimum port count. Minimizing links alone leaves nine repairs. Minimizing links and then minimizing exceptional profiles leaves one with helper columns 38,103,106,202. That priority is supplied. [Force checks](Ties.obl) and [counts](all26.json).

## 3. Can support be generated as a set without selecting individual helpers?

Yes, conditional on one designated admitted pair and the port admission rule. For sender i and D, compute the two forced markers as above. Form every positive product recursively to closure. Keep profiles silent to i, D, A and the common marker. The [parallel query study](../generated-29078/Probe.lean) suggests the filter

    other(turn(a,x),produce(a,x))

It evaluates to x on silence and zero on positivity in every dimension. Apply it four times. Include each nonzero surviving profile once, retaining existing representatives. Include the two forced markers. [Closure.obl](Closure.obl) performs the generation and filtering at mask 26. It retains 28 profiles in the filtered space, two already present. With the markers this gives 38 total ports. It admits five sends. Its purpose is to remove individual helper choices.

[Both wirings](census.py) were tested over all 256 masks each. In every one of the 512 admitted sender cases the positive closure is exactly Q=1. One marker falls outside it. The filtered set has 28 or 36 profiles. Every old non-marker meeting the pair has at least 12 contacts in this set, more than required. The filters preserve the marker conditions. All 512 pairs pass. [Native tests on the case ledger](Both.obl).

Each wiring has 74 masks with no sender, 123 with one, and 59 with two or more. On all 59, pooling the competing repairs leaves none of the original candidates repeatable. Even outside this construction, two repeatable partners for D would require two different degree-two common markers at D, forbidden by the [partner theorem](../gamma-joint-01a2913b/Report.md). At mask 93, E,F,G,I each works individually. If all four completions remain possible, recovering which one was chosen requires four labels, attained by two bits. That is a recovery bound for a choice already made. It does not force an external selector or exclude a further intrinsic law.

## 4. A generated query that actually opens a crossing

[Writers.obl](Writers.obl) gives an eleven-port configuration derived by varying the [earlier support witness](../gamma-support-01a2913b/Reduced.obl) and removing its writer. It was found by search, so this is an existence witness. Its rows are 790,781,3,2,1,512,1536,256,131,99,64. No ordinary move is admitted. The relation p2+p3+p4=0 is already present among mutually silent profiles. The earlier obstruction has therefore already been broken. All 1,023 nonzero profiles are reachable by positive products. Of these, 1,012 lack a port.

Give each such query a separate trial as port 11. In 303 trials exactly one send is possible. In 120 of them the added query is the sole sender. Search over every pair after the sole send. Exactly three trials open any repeatable pair. All three yield 11 → 9 and open 0 ↔ 1. Neither the actor, the receiver nor the pair was filtered by name. [Enumeration](dead.py) · [all 303 before and after guard panels](SoleMoves.obl) · [force judgments](Dead.obl).

| New profile on old ports | F7 expression | Additional legal sends after opening, besides 0 ↔ 1 |
|---:|---|---|
|1856|p6 + p7 + p10|8 → 9 and 11 → 9|
|1859|1856 + p2|none|
|1984|1859 + p8|8 → 9|

Consequently the demand for an unambiguous first send opening continued reciprocal composition forces the actor role, receiver and supported pair here. The profile itself remains free. Requiring the writer to be admitted again for an immediate inverse forces 1856. [Release.obl](Release.obl) also verifies an opening, six ordered physical turns and the writer's return, restoring the complete enlarged matrix. Requiring an exclusive immediate handoff forces 1859. Demanding both is infeasible. Neither requirement follows from mere repeatability. Undoing the send does not remove the port.

[Compact.obl](Compact.obl) reduces the whole three-way distinction to comparison bits b0 and b7. The immediate inverse test is 1 XOR b0 XOR b7, exclusivity is b0 and the third case is b7. Two bits are necessary to distinguish three outcomes. No shared product is needed on the attained three cases. This is the exact residual information, conditional on the stated trial family.

## 5. The remaining implication

Take the same initial record and the same generated query. One completion retains its meaning as an expression. Another also gives it a port using the F8 extension. Every old comparison and every old expression answer agrees. Possible sends disagree. Thus D4 fails for the proposed target across those completions. F16 returns free. If only those two alternatives are allowed, one membership bit is necessary and sufficient by [exactRepair](Probe.lean) and [native replay](receipt.json). The bit records the decision. It cannot justify it.

An autonomous rule needs to determine **which generated expressions acquire separate occurrences in the current carrier, when those occurrences cease to participate, and which future permissions must survive**. Granting every nonzero query a port fails immediately in the rank-ten example. Each would have 512 positive comparisons and there would be no receiver leaf. The two compact witnesses separate the missing choices. The ten-port example needs a silent fusion to establish the relation. The eleven-port example already has the relation and needs a criterion for using it. The admission and continuation requirements are independently visible in the resulting menus.

## Verification boundary

[Probe.lean](Probe.lean) checks closure, obstruction, separation and the two-label repair with the frozen cache. [Checks](verify.log) validate sources and the reduced certificate. The full graph classifications use written proofs and exact enumeration. The interpreter checks expressions and finite judgments, and Python generates candidate sets, compares readings, constructs extended models and iterates the guard. No dynamic port constructor was added to the language. Programs with zero judgments compute profiles or graph turns inspected by the host. Large saved results omit internal numbered columns. Recompute from source for complete receipts. The viewer uses exact matrices and was exercised through a simulated DOM. It depicts incidence, with no inferred metric.

[Replay scope](status.txt) documents an initial replay in the prior study and the independent byte comparisons. The commands in run.sh were checked in stages. The script starts in its own folder. It expects the local compiler, original side-study inputs, Python 3.12, Node and the existing Lean cache.

[Compact certificate](Compact.cert.json) checks 14 declarations for the three-case reduction. [Six certificate](Six.cert.json) checks 12 for the six membership bits. The native runs comprise 623 satisfied judgments across 14 programs, plus two intentional type rejections. The certificates establish the finite reductions on the supplied columns. The upstream enumeration and general mathematical argument have their own evidence above.
