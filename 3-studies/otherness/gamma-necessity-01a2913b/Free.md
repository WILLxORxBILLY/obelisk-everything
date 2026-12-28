# What survives when the degree guard is removed?

[Original rule](Report.md) · [Viewer, tabs 2 and 3](View.html) · [Abstract proof](Obligation.lean) · [Cycle certificates](Certificates.lean)

Here a fixed named actor i can be requested on any preparation. With s the current contact answers, the F18 turn is

    (Tᵢs)ⱼ = sⱼ XOR (sᵢ AND Mᵢⱼ).

A silent request fixes the underlying state. A record W is reusable if equal values give equal updated values under each request. The comparison rows stay fixed under the turns. They may vary between realizations. Assume the offered actors form a connected comparison graph in each realization. No distance, path history, sender report, chosen contact probe or linearity of W is required.

## A hidden comparison freezes the record

Suppose two preparations with equal record disagree about i. One is silent, so i fixes the record. Therefore the other, positive preparation and its i successor have equal record. They disagree at **every neighbor of i**. Repeat in the positive preparation's wiring. Connectivity spreads the ambiguity to every actor. Every named request fixes that record. Hence every finite composition fixes it.

This proves a dichotomy. Anywhere the record can still change, it determines all the offered comparison answers. A single actor with a neighbor is positive exactly when its request changes the live record. To recover the wiring too, begin at a positive actor. Each neighbor is either positive already or can be made positive by this turn. Propagate along a path. Whenever i is positive, comparing the recovered answers before and after i gives its entire row. For equal starting records the same words work in both underlying realizations, so the induced labelled wiring agrees. Conversely the pair of contact vector and induced wiring updates itself. These statements are [freezes, recover, changed and wiring](Obligation.lean). The wiring result assumes liveness on the domain. The proof does not recover names that were never offered.

One visible change anywhere in a transitive turn orbit suffices for liveness throughout that orbit. A frozen value anywhere would be fixed along every path out. On a fixed connected wiring, a whole orbit of distinct contact vectors is therefore either collapsed or entirely distinguished. A constant record remains a counterexample if no change is required. On disconnected graphs the argument reaches only a component.

### The actual eight rows

Use wiring 0 of the [report](Report.md). Put s=Mx. On the nonzero preparations the eight primitive turns have two orbits of sizes 119 and 136. In coefficient coordinates let

    c(x) = parity of the edges among positions with x_i = 1,
    q(x) = c(x) XOR parity(x).

Both functions have polar form B given by M. A positive turn by a changes q by 1 XOR q(a), and similarly for c. Primitive turns preserve q. Breadth-first search gives exactly the two q sectors. Consequently there are just five reusable equivalences on the 255 active preparations. These distinguish both orbits internally, collapse either one alone, collapse them separately, or collapse them together. A cross-orbit identification would hide a contact and freeze both. Adding the fixed zero preparation gives ten equivalences.

For a two-position actor a=eᵢ+eⱼ, q(a)=Mᵢⱼ. Each of the 12 mutually silent pairs connects the sectors if admitted as an actor. Some preparation is positive on a and that move crosses. Each of the 16 mutually positive pairs preserves them. [Bridge.obl](Bridge.obl) gives 255 reusable classes starting with just q and adding BC. [Internal.obl](Internal.obl) gives two when adding BE. [extra.py](extra.py) checks all 28. Thus a single allowed silent pair makes **every nonconstant reusable record injective**. Forming a profile by other and admitting that profile as a turn are separate operations. F19 already realizes the positive pairs by conjugation. The primitive turns cannot realize a crossing of q sectors by composition alone.

For all 32,385 unordered pairs, reverse breadth-first search from disjoint positive supports gives the following shortest common **request** lengths to reach disjoint supports. Each request is an involution, including its silent cases.

|Length|0|1|2|3|4|5|
|---|---:|---:|---:|---:|---:|---:|
|Pairs|3,025|10,501|13,751|4,808|298|2|

The deepest examples are 29 versus 221 via GBIEC and 149 versus 199 via JFGEB. [evidence.json](evidence.json) and the viewer expose these steps. These words allow silent requests. They differ from the common active words of the guarded system.

## When the sender set itself has to be supported

In this variant a record emits one positive primitive actor on every preparation. It must be reusable under every actor it can emit somewhere, including silent requests. Denote that image by S. Necessarily every supported preparation touches S. Exhausting the nonempty subsets finds that every hitting S in these domains induces a connected graph with no isolated vertices, in each wiring present.

If an ambiguity propagated through S, every actor in S would be silent somewhere in that same fibre. No actor could then be emitted for the entire fibre. Hence every comparison in S is determined. Each state has a positive actor in S, and its turn changes a neighbor. The wiring proof applies. The exact record is the restriction of s and the labelled induced graph to S. It updates itself and can choose any of its positive contacts. A choice that uses a smaller image is covered by considering that subset separately.

|Domain|Feasible sets|Minimum classes|Attaining set or restriction|
|---|---:|---:|---|
|All 255 active|1|255|All eight, since singleton contacts occur|
|119-sector|2|91|BCEFGHI|
|136-sector containing linked start 26|17|31|BFGIJ|
|Same 136, preserving linked sender sequence|3|100|Omit B or omit C|
|Both wirings, orbit of 250 in each|11|116|Four six-actor sets|
|Both wirings, all 510 labelled preparations|1|510|All eight|

The linked sequence requires E and H as well as G,F,I. Its seven presentations can be assigned consistently on both minimizing restrictions. [study.py](study.py) checks all 32 unrestricted domain and menu combinations by comparing **partitions**, using one example positive decoder per set in Core. [Five.obl](Five.obl), [Seven.obl](Seven.obl), [OtherSeven.obl](OtherSeven.obl), [Small.obl](Small.obl) and [All.obl](All.obl) verify named realizations. Choosing the first positive bit is an implementation convention. A putative smaller realization cannot avoid the lower bound by changing its tie policy.

## A sharper consequence of requiring a single autonomous return

The [previous result](../gamma-reduction-01a2913b/Report.md) counts a minimum defect of 15 for a permutation on all 255 active preparations using positive primitive moves, with repairs allowing multiple cycles. A stronger, optional requirement asks for one cycle through all 255. Permit one positive F18 turn per step, with actor weight either one or two in the fixed primitive chart. Count a weight-two turn once, without assigning a physical cost to its synthesis.

**Exactly 19 weight-two turns are necessary and sufficient. At least four pair types are necessary. Both bounds can be attained together.**

* In contact coordinates compute c on x=M⁻¹s. There are 135 vertices with c=0 and 120 with c=1. Primitive turns flip c. Mutually positive pairs preserve c. Mutually silent pairs flip both c and q.
* Let u and v count the same-side edges inside c=0 and c=1, respectively. Counting the two incidences at each vertex gives u−v=15. The number e of mutually silent pair uses is even, since q must return. The total number of pair uses is 15+2v+e.
* Singleton **contact** preparations B, F and G have c=1. Each has only one primitive neighbor and needs a second, distinct neighbor in a single cycle of length 255. Each therefore requires at least one pair incidence. A c=1 internal edge supplies at most two and a crossing at most one. Thus 2v+e≥3. Evenness gives at least four. This proves 19. The same singleton argument for all eight positions requires each position in at least one pair type, hence at least four types.
* [Compact.obl](Compact.obl) attains the bounds with CE nine times, HJ six, FI twice and BG twice. [Continue.obl](Continue.obl) also uses 19, with CE, HJ and IJ five times each, BG three and FI once. It begins 26 → 116 → 79 → 250 → 102 → 245 → 105, following the original six sends. The seventh original send I would return to 250 and close a four-cycle. Here B takes 105 to 37. This extension necessarily departs from the original degree rule.

The discovery search used integer programming and subtour cuts in [search.py](search.py), [full.py](full.py) and [prefix.py](prefix.py). Verification takes only the two tours as certificates, reconstructs the actor at every preparation by inverting the comparison matrix, synthesizes a Boolean function of current contact bits, and checks the actual next contacts returned by the original .obl interpreter all the way around both cycles. [cycle.py](cycle.py) checks all admissible edges for the counting identities. Core independently finds 255 classes even when only one position of each cycle is marked for its replay test. The mark is absent from the control law. [Certificates.lean](Certificates.lean) checks the positive edges, coverage and 19 uses. [Phase.lean](Phase.lean) proves the counting implication. The optimization goal and the four-pair library are additional design choices.

The three questions have different answers. Operating on the guarded graph needs C. Substitution at a free-turn interface can force full contact recovery. A single unlabelled global cycle additionally demands the counted repairs. None of these arguments assigns particle statistics, an exchange sign, or a physical interpretation to the phase.
