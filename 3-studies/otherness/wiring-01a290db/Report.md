# Which wires does a copy force?

[Interactive replay](Replay.html) · [Lean proof](proof/Probe.lean) · [Dependency report](proof/check.log) · [Ten investigations](Studies.md) · [Checks](recheck.sh)

**The answer depends on what must survive.** Formation alone allows every connected graph on three named sites. Recurrent use with two copies continuously present forces two specific contacts. They constitute a unique minimum graph. On that graph even the next operation is forced at each stable copy. A spare binary distinction allows either missing contact to be replaced by a detour.

This is a side-study theorem in the existing four-state model. It concerns the support of interactions between record positions. Below I separately derive what those positions tell us about actual port incidence on Γ. The distinction matters because an interaction between positions and the vanishing of a form at a direction are different mathematical statements.

## 1 · Inputs and the fusion condition

Use the chart of [FourStates](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/FourStates.lean). Labels 0,1,2,3 mean is, neither, is not, both. Their two Boolean rails are 10,00,01,11. Use its crossing B(a,b)=(2a−b,a) modulo four, its inverse, and R(a,b)=(meet,join), in that order. The lattice order is additional structure in this bridge. A candidate edge permits any of those contacts, with the lower indexed site written first. The labels are roles. They have no distance or duration.

The [previous study](../five-01a290db/Report.md) gave an eight-state domain T of triples (x,e,y) with x,y odd and e even, including both phases of formation. Successful copying produces two occurrences of y and a single even label. Every fixed successful word on the original chain separates the two y values by its unmatched position. That argument left the chain supplied.

Here the total charge is the actual FourStates.fuse of three records. In numeric chart labels the binary operation is a⊕b⊕1, so the threefold charge is H=x⊕e⊕y. Two equal copies fuse to the unit, leaving exactly the unmatched label. Thus in a copy preserving total fusion that label must be H. This is stronger than the earlier five-contact result. Across the 198,024 reachable transformations, 288 copy, 18 preserve the total as well, and just one of those 18 is fixed by both adjacent R operations on every output. [Classification](native/classify.log) · [18 witnesses](native/conservative.json)

Call a copy stable when neither adjacent R changes it. For a fixed copied value y and total h, two triples have distinguished roles.

| y | Stable output O(y,h) | Receiving input D(y,h) in T |
|---|---|---|
| 1 | (1,1,h) | (1,h,1) |
| 3 | (h,3,3) | (3,h,3) |

Uniqueness follows by sorting the comparable labels for O, and by requiring the single even label in the middle for D. Stability is a test on the ordered records. It does not assume those two edges are installed. I also allowed the alternative graphs to produce exactly these outputs, testing the same contract in every case.

## 2 · A theorem about the missing contact

The device has three sites. Choose **any** subset of the three possible undirected edges. At each change, one allowed pair contact acts. The choice is deterministic from the current labelled triple. There is no other memory. During reuse, the same y remains present twice and one even label remains. States which repeat without change are omitted. The two stable outputs for each y must return exactly under continued use. Require a receiving configuration with the unmatched label in the middle to occur on at least one returning orbit for each y. It need not initially carry the correct h for the lower bound.

**Claim.** Edge 2–3 is necessary for y=1. Edge 1–2 is necessary for y=3. This remains true when edge 1–3 is available.

**Proof.** At any change that preserves both copies, the unmatched label changes sites. Indeed the equal pair cannot change, and a mixed contact either swaps the two roles, stays fixed, or destroys a copy. Fix y=1. Suppose 2–3 is absent. Both stable states have the unmatched record at 3. Each must send it to 1. A receiving state has the unmatched record at 2. It too must send it to 1. These are three distinct recurrent states. But only two states put the unmatched label at 1, since it can only be 0 or 2.

A deterministic map is injective on its periodic states. Three recurrent inputs cannot have only two available successors. The same argument with the outer sites exchanged proves the y=3 result. [Lean theorem need_edge](proof/Probe.lean)

More generally, for any subset of recurrent states, the union of their permitted successor sets must contain at least as many states as the subset. This is the counting principle behind the obstruction. With both receiving labels required, four recurrent states compete for two successors. A hidden state of cardinality m must satisfy 2m ≥ 4. The lower bound is attained.

| Available contacts | Forms all four stable outputs from T | Recurrent transfer of both y values | Minimum extra binary storage |
|---|---|---|---:|
| 1–2 and 2–3 | Yes | Yes | 0 |
| 1–2 and 1–3 | Yes | With extra storage | 1 |
| 1–3 and 2–3 | Yes | With extra storage | 1 |
| All three | Yes | Yes | 0 |

[Formation searches](native/formation.log) · [All seven nonempty graphs](native/support.log) · [Explicit augmented state tables](native/graph_read.log). The empty graph has no change. All tests use one fixed formation word per graph. Reuse is a separate current-state question.

### Exact repair

Delete 2–3 and keep the other two. The detour for 110 is

    110 → 211 → 101 → 211 → 110.

The two visits to 211 require incompatible successors. The entire current triple, its fusion charge and every function of that triple agree. Add a bit carried in the current state. The five bit readings along this path are 0,0,0,1,0. For 112 exchange 0 and 2. The other copied value uses its direct edge. The mirror construction covers the other missing edge. The resulting two state tables are deterministic permutations on their 12 occupied augmented states. [Native collision](native/detour.result.json)

The bit is an explicit additional degree of freedom. No argument here locates it in the physical interior field. It cannot be replaced by total fusion alone, since both occurrences of 211 have the same charge.

## 3 · The operation emerges on the minimum graph

Now retain exactly the necessary edges. Write h′=h⊕2, the other even distinction. From a stable output only one change preserves the two copies. It is B₂ for y=1 and B₁⁻¹ for y=3. It gives D(y,h′). This already fixes the first active pair **and its crossing direction** without a branching instruction.

There is a shorter route to the entire law than prescribing the receiving target and checking every circuit. Impose two local conditions on the copied sector.

1. Every stable output can itself be produced by a change from a state containing the same two copies.
2. A change out of that stable output is not immediately undone.

The only possible predecessors of O(y,h) are D(y,h) and D(y,h′). The latter is its forced successor, so condition 2 rules it out as a predecessor. Hence D(y,h) must map to O(y,h). This is exactly the changing R on that input. These two local conditions suffice even without assuming a period. They are explicit hypotheses of the theorem. Exact recurrence implies the first, and exact receipt of the original fusion while recurring excludes the immediate undo.

    O(y,h)  →  D(y,h′)  →  O(y,h′)  →  D(y,h)  →  O(y,h)
             B          R           B          R

Here B means B₂ or B₁⁻¹ according to y, and R means R₂ or R₁ respectively. The four distinct states give a period of four. The correctly charged receiving state occurs after three changes. Its occurrence is a deduction in this local formulation. No global clock or four-step schedule is used. [Lean forced_reuse](proof/Probe.lean)

For example, 110 → 121 → 112 → 101 → 110. Each crossing changes which even label is carried while the copies stay present. Each R returns the copies to the stable arrangement.

### What did the recovery algorithm remove?

There are 12 ordered states with one even record and two equal odd ones. The other four beyond the O and D families are the reversed stable arrangements. Enumerating every deterministic choice of an effective copy-preserving contact gives 1,296 full tables. On the eight relevant states there are initially 81 distinct restrictions.

| Conditions | Full tables | Rules on the eight states | Minimum binary action tests to identify the rule |
|---|---:|---:|---:|
| Every stable output has a predecessor | 64 | 4 | 2 |
| No immediate undo at a stable output | 256 | 16 | 4 |
| Both | 16 | **1** | **0** |

The probes ask whether a specified central input uses a specified contact. The surviving 16 tables differ only on states never visited from a stable copy. [Enumeration](native/recurrence.log) · [Obelisk native minima and replay digests](native/recover.log)

A running cycle has a separate stopping problem. If asked to halt on the D with the initial charge, a rule seeing only the current triple cannot distinguish the two origins. A single accumulated change bit suffices. More generally, even allowing temporary loss of the two copies in this stopping problem, every first change from O either reaches the wrong D, which must be a stopping state for the other charge, or reaches (1,h,3), identical for both y. [Stopping check](native/cycle.log) · [Shortest paths](native/paths.log)

## 4 · What is actually wired on Γ?

The official [ExteriorField](/Users/will/Developer/obelisk-v7/core/Obelisk/ExteriorField.lean#L86) test is Wired(E,w) iff [E.p,w][E.q,w]=0. Use the named directions in [Distinctions](/Users/will/Developer/obelisk-v7/core/Obelisk/Distinctions.lean) in a common chart. Reading adjacent records as excitations is the specified bridge from this experiment to the port language.

For O the two adjacent excitations are (y,y) and (y,h), in one order or the other. The first is on Γ₀ when the chart equations of Distinctions hold. The other is exterior. Their common projective direction is uniquely y. In the original bracket algebra their cross is

    2 [q₁,q₃] [y,w]².

The coefficient is nonzero. At D the two adjacent excitations coincide up to order, so the adjacent cross vanishes identically. Their common root set now has two directions. The outer-pair excitation recovers the square at y. Thus a sole reading of the adjacent cross is inadequate across the cycle. [SharedPorts](/Users/will/Developer/obelisk-v7/core/Obelisk/SharedPorts.lean#L94) · [Unordered recovery](studies/w09.md)

The interior unit Q(u,v)=u²+v² is already obtained from the cross of the two distinction pairs. Its algebraic quarter map J(u,v)=(−v,u) exchanges the two even directions projectively. For the copied odd direction y the harmonic reflection in y and Jy acts on h by Jh. This is exactly the change h→h′ in the forced first contact. The reflection identity is checked on all 16 chart pairs. No external metric is used. [Derivation](studies/w04.md) · [What full frame covariance forces](studies/w05.md)

The interior form itself has no port. A common interior unit alone cannot align two independent charts. Identity and a reflection have identical local unit forms yet give opposite answers to whether the two marked directions match. The first of these external alignment ambiguities costs one bit when the two direction pairs are aligned. [Counterexample](studies/w06.md)

## 5 · The fusion and linking calculation

Two different readings of the same chart enter here. In [ToricDatum.over](/Users/will/Developer/obelisk-v7/core/ObeliskV6/Bridges/ToricDatum.lean#L57), the even labels lie over X and both odd labels lie over Z. In the rail fusion reading, the unit is 1 and the rail charge (1,1) has chart label 3. Keeping these readings distinct gives an exact identity.

    fuse(B(a,b)) = fuse(a,b) ⊗ f^χ(over(a),over(b))

Here fuse of an ordered pair means fuse its two entries, f is rail charge (1,1), and ⊗ denotes rail XOR. The same holds for the inverse. R preserves the fused pair value. On mixed pairs the crossing thus changes total fusion by f. A complete handoff uses two such changes, so total fusion returns. A model demanding conservation at every elementary contact would need a compensating charge elsewhere. The proposed cycle by itself only conserves the total between completed endpoints.

At O the two adjacent linking readings are (0,1) or (1,0). The unique linked pair is exactly where the forced crossing happens. At D the readings are (1,1). The applicable R is then selected by which adjacent pair changes under meet and join. The emitted copies themselves both lie over the bosonic Z. No fermion exchange phase is inferred for them. [Conditional fermionic reading](studies/w10.md)

## 6 · Limits and verification

The minimum support follows within the given class of two-site contacts, three named roles and deterministic recurrence without auxiliary state. It does not choose a new external receiving object, determine all extra edges, identify an independently oriented chart, or turn a pair of equal labels into two intrinsically named strands. A triangle also works and admits other periods. Allowing a hidden binary record changes the necessary edge set. Unrestricted multi-site operations, additional hidden state, or different contact laws are distinct models.

The [Lean source](proof/Probe.lean) and [21 new theorem dependency reports](proof/check.log) include the generic periodic-injectivity argument, the missing-edge theorem, the two local predecessor results, the cycle, the canonical wired direction, the linking readings and the fusion-charge identity. The finite classification, exact minimum bit costs and detour witnesses are computational checks. The original 33 checked requests were replayed first, and 16 new native requests were checked against the local compiler. [All investigations](Studies.md) · [Reproduction](recheck.sh)
