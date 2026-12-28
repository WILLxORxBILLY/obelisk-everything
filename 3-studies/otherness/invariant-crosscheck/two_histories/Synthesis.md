# What survives the last exchange?

Two histories of Obelisk, read together. **P** follows otherness from a quantum loop to the operation that consumes its inputs. **B** follows BACKREACTION from a referee’s objection about which sectors exist to the repair of a network’s own references. The numbered turns in the companion reader are the primary record. Each chapter distinguishes the result, the experiment that makes it true and what can still go wrong.

**The joint finding.** If a whole line of exchanges answers identically, the line can have been entirely still or advancing by a single nonrepeating shift. With one possible error, three old readings at different known sites tell exactly which of those two things happened. Every reliable question about the old line reduces to that distinction. A fourth reading at a different known site, with the same total error budget, recovers the whole line, including the exchange that produced any specified answer. This holds at every positive error budget with the counts adjusted below.

A second result answers the last question of BACKREACTION. For a transfer that toggles reference roles on each crossing, every route between two different vertices of a complete graph with an even number of vertices at least four must change a closed return. Every odd complete graph with at least three vertices admits a silent transfer. Chapter 10 derives the general test, and the four-frame experiment lets you change the links. The toggling premise is essential.

The first result also identifies the missing operation. The same shift that can vanish from the answers prevents a fixed corrective exchange from working unchanged around its loop. The answers can lose the action. A network that must reuse that action has to distinguish what the answers discarded.

## 1 · The foundation and the question

### The Fibre Theorem

Choose legal histories X, a record R and a target T. A decoder on attainable records exists precisely when

    R(x) = R(y)    ⇒    T(x) = T(y).

This is [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean). Equality of records partitions X. Every recoverable question is a function of the resulting class. One collision with different targets rules out every decoder, regardless of computation time. In the other direction one can select any legal preimage of an attained reading. This proves existence. It does not build that selector out of exchanges, give a runtime, or schedule a call.

The user’s repeated request to remove an assumption can be made exact. Enlarge X to include worlds where that assumption fails, or remove the corresponding field from R. Look for a collision. If one exists, test how few additional distinctions split all conflicting pairs. **A fact that survives loss is constant across the conflicts. A repair tag must separate the conflicts on which the desired answer changes.** P27–P28 and B42 get opposite requirements out of the same pairs.

### The Damage Overlap Theorem

If x can give several readings, apply the fibre theorem to legal pairs (x,r), with record r and target T(x). Connect x and y whenever they can produce one identical damaged reading. Equality propagates along paths. Thus the connected component is the most informative fact that can be recovered with certainty. Any two different components can be distinguished by a binary membership question. This is the precise content of [Anchor.criterion and forces_iff](../../exchange-visibility/mutual-reference/Anchor.lean) from B65. A path of ambiguities does not require one reading common to the entire path.

For e substitutions, two clean lists share a damaged reading exactly when they differ in at most 2e places. Split the differing positions into two sets of size at most e and take one side’s value on each part. Conversely, any mismatch lies in the union of the two sets of errors. All the sharp counts in Chapters 8 and 9 use this construction against the fibre theorem.

### The Dependency Cut Theorem

P57–P58 supply the physical interpretation one can justify for a deterministic closed calculation. Cut across all dependencies of a later answer, including live arguments, controlling decisions, reliable clocks and routing state. Two histories equal there remain equal downstream. If a later answer differs, the cut carried a difference. In a finite network of simultaneous reconstruction equations, trace a disagreement between two solutions backward. Some predecessor must disagree. Repetition gives a circuit. An infinite chain can avoid a circuit.

A dependency circuit permits a distinction to recur. It imposes no obligation to keep it. A specification that two future answers must differ, an algebraic law that implies the answers differ, and a device actually executing the comparison are three separate claims. This distinction resolves much of the apparent tension between the sessions.

## 2 · The first two traps

### The Represented Sector Theorem

B01 opens with the referee’s objection. A quotient algebra can contain a formal sector with zero weight in the chosen representation. The ℤ₃ four-cycle has quotient order three, but a represented fibre holds at most two. The referee also rejects universal forest acyclicity for the stated braid class using a pure braid with β₁ = 0 and index three. The corrected Fibonacci cable claim applies in the label-consistent model at L = 2 and L ≥ 4, with value L F_L / F_(L−1). The surviving L = 3 evidence includes signed words through length 18 and two infinite classes. Neither the finite search nor a limiting probability of one settles every word. The full referee text is preserved in B01. The absent original five-theorem report has not been reconstructed as a source.

P01 starts from a complementary trap. All available local tests on a spanning tree can agree even when a closing phase distinguishes capacities of two and three messages in the specified quantum experiment. In B01 a formal distinction can disappear on realization. In P01 a realized distinction can disappear on restriction. One must specify both maps.

### The Compulsory Interior Theorem

P02 describes the least dimension d of a binary subspace of ker H whose support covers every name. In the encoded experiment, three-message feasibility is equivalent to d = 2. P03 turns the question into minimizing positive interior over all assignments compatible with the endpoint data. At the locked depths each unavoidable interior contribution costs 5/64. Prism and Petersen agree on coarse counts but differ on feasibility. On Petersen every chosen name can be moved out in some legal assignment while at least one name must remain inside in every assignment.

    For every assignment, some name is inside.
    There need be no name inside for every assignment.

The quantifiers recur in P58 when a distinction must cross every cut but every bearer can be replaced, and in B64 when each subsystem may admit a correction but no single correction fits all of them.

### The Decision Boundary Theorem

P02–P03 and B04 encode searches for rival completions. In their specified families efficient decisions about inevitability have reductions both ways with P = NP. Granting the hypothesis would accelerate the encoded search. It cannot turn two genuinely compatible histories with opposite physical readings into a unique answer. Even an unbounded computation fails at that collision. None of the proofs in this edition depends on P = NP.

### The Paired Disagreement Theorem

P04 starts with the user’s two independent preparations of one state, a common charge and a retained disagreement bit. For probabilities a,b,c summing to one, twice the disagreement probability is 1 − ax² − by² − cz². Unequal weights give the same reading at (√b,0,0) and (0,√a,0), with different radii when a ≠ b. The corresponding other axis comparison forces all weights equal if every radius must be recoverable. Hence

    r² = 3 − 6q                 h_max = 1 − √(3 − 6q).

This is about an exact probability, with the signed exchange and quantum preparation law supplied. It loses direction. It also differs from estimating the exact fraction of distinct names inside across all legal mixtures, the target the user selected in P06. At the locked depths the specified pooled protocol gives 1/2 + K/(192N). Its two rival rows give 1/2 and 289/576 with the pairing, and both give 865/1728 after shuffling. Sampling occurrences instead of distinct names changes the target. Repetition alone does not correct that bias.

P05–P08 sharpen the point. In the cyclic nine-setting family a fixed nonzero dot product suffices in place of identical directions. For a silent diagonal and a positive pair, one endpoint itself distinguishes the two when used as the common argument. The common question is mathematically available. A particular device still has to carry the association that lets it ask that question. B27’s two active reflections with endpoints 0 and 4, B35’s unpaired outputs and B61’s hidden delivery order replay this exact loss at different interfaces.

## 3 · Why a distinction needs no permanent bearer

### The Future Quotient Theorem

Two internal states are predictively equivalent if every allowed future question sequence has the same answers. This is the canonical state space for the complete future law. P09–P14 show why minimality requires specifying that law. The nine questions identify the charge behavior in the deterministic four-state class. The repeated-word experiment forces persistence at a four-state minimum, yet a fifth state can permit total forgetting. Incomplete evidence can have incompatible minimal mergers. A cube of eight profiles extracted from eighteen cycle bits constrains the representation of that experiment.

P15–P17 change the interface from a fresh result to an operation usable on another input. The example has 32 operations but 16 outputs on a fresh preparation. XZ and ZX can agree on the usual questions yet differ inside the larger reversible instrument. Access to the comparison can be delayed arbitrarily. Reuse changes what counts as an equal history.

P58’s different equivalence ignores finite prefixes when future decisions eventually coincide forever. Removing one initial symbol preserves and reflects that equivalence. The induced update is injective, and therefore bijective if the quotient is finite. This conclusion concerns the quotient. There can still be irreversible loss in the underlying network.

### The Moving Memory Theorem

P18–P19 give equal marginal records with a differing joint relation, then produce a needed preparation using earlier encounters under the same law. P20–P22 ask who chooses those encounters. A deterministic choice respecting a symmetry cannot select one of two options exchanged by that symmetry when the starting state is fixed. Neither action, both actions, or a static distinction can be consistent. Making a preparation possible leaves its schedule open.

B20–B22 move a lost distinction into the environment without changing its internal comparisons. B30–B43 ask what it costs to see the distinction again. A ring can bring a record back. An infinite line can carry it away. A register updated by y′ = 4y + b can hold exponentially many histories at growing precision. B31’s three registers evade a finite-future argument. B40’s bounded reader can fail even on a recent digit. B63 gives a finite observational bound of M − r + 1 next observations with its reversible dynamics and M future sequences over r observed current symbols. Hardware count alone supplies none of these bounds.

P58 makes the movement concrete. Two banks reconstruct one another. At the narrow cut three surviving ports are the same across six histories. The choice of which reconstruction to run carries the missing information. The minima are three future classes without bank names and six with them. The clean fixed-site reader needs eight of twelve positions, and the one-substitution reader needs all twelve. These are costs in different units.

## 4 · What bare otherness leaves undecided

### The Witness Theorem

P22–P26 replace equipment with a comparison table. A witness for x,y is a position where their profiles differ. Under the specified separation and minimal witness assumptions, hiding a minimal set can determine a partner and yield reversal or exchange identities. A participant outside the set may have no partner. The one-exception completion works only with the stated restriction. Comparing two hypothetical absences can cancel a common proposed extension, exposing a split among existing witnesses without creating the missing objects.

P27–P33 distinguish a relative split, its orientation and its bearer. Requiring a bit chosen before a later single loss to distinguish adjacent alternatives can force parity. Bare multiplicity does not. Profile inequality forbids exactly one positive edge in a triangle and can stabilize after reapplication. The original relation can still vary. Even perfect finite matches need not yield one participant carrying every difference. A collective four-entry comparison can work when no individual profile works.

### The Exclusion Theorem

P34–P39 separate three symmetries. A suitable internal triangle can orient one relative split. A symmetric example leaves reversal free. A connected crossing record can therefore determine only questions unchanged under reversal. A forbidden joint combination need not create a nonconstant fact separately readable by both sides. Inclusion of exclusion neighborhoods gives a preorder. For two opposite readings F,H of one directed incidence log, FHF = F already follows. That identity requires no separately occurring reverse encounter. P39 corrects the stronger reading of P38.

### The Restoration Theorem

P40–P44 distinguish collective replacement from disagreement closure. Every participant in the binary-string construction can be reproduced collectively by children. Positive disagreement closure makes active profiles indispensable up to duplicate bearers. Four mutually distinct positions defeat the converse. The equivalence uses the stronger test of replacement on a restriction followed by failure upon restoring any one omitted column, for the stated positive pairs. Bare otherness supplies neither that intervention nor its target.

Even the guarded port sentence admits a two-port identity example. With three ports, the test “does this pair move something?” still reads just inequality. The decisive move in P45 is to compare two whole operations on their arguments. It changes the type of the thing being distinguished.

## 5 · When the exchange becomes the object

### The Unique Agreement Theorem

The input from here on is the [guarded port sentence](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean#L243) and at least three distinct ports. Write S(a,b)x for its exchange. Coincident anchors act by identity under the guarded definition. For distinct anchors one gets an involution fixing exactly those anchors, covariance under exchange, and the fourth-port rule. For a distinct triple, d = S(a,b)c differs from all three and S(c,d)a = b. These are algebraic consequences of the guarded model. Bare relational otherness did not imply the model.

For distinct primitive exchanges, unique agreement on their inputs detects a shared anchor. Two operations sharing exactly one anchor have that point as their unique common fixed port. P45–P46 use agreement to reconstruct incidence. B65 uses the fixed port to recover a reference from two maintained full actions. Knowing the two actual actions is stronger than knowing that they passed one test.

### The Anonymous Graph Theorem

P47–P54 erase the ports and retain exchanges as vertices, joining distinct commuting ones. The full rational projective graph recovers incidence and its port operation up to relabeling. The written division-ring extension and partial Lean checks have their stated scope. General rigidity would require eliminating additional local symmetries. The universal tripling test and its reciprocal ambiguity remain separate from the rational solution. P52 and P53 stopped before a completed answer. P54 is the completed graph result. No universal reconstruction is used below.

### The Two-Neighbor Theorem

P55–P56 found a way around that open problem. Choose two different neighbors A,B of X for which X is their sole common neighbor. Such witnesses exist in the legal nondegenerate graph. If V preserves the graph and C means equality or adjacency, then

    C(U X, V A) and C(U X, V B)    ⇔    U X = V X.

The neighbors cannot be adjacent. Pull the tested vertex back by V and apply uniqueness. A single initially positive comparison has a rival at another neighbor, so the fibre theorem gives the two-test minimum for this interface. The proof needs no unique choice of pair and says nothing about the cost of finding or physically applying the pair. See [Cross.lean](../grand_synthesis/Cross.lean).

### The Anonymous Archive Theorem

B55’s rational six-role family has points i(h+i) for i = 0,…,5. With roles erased, one error can confuse h = 0 and h = 1. Replace 25 by −80 and 30 by 162/17 respectively. The projectivity 18x/(8+x) aligns the two damaged sets. The earlier indexed result survives because its reading is different.

For a protected tag chosen before damage, the [quartet calculation](../grand_synthesis/Four.md) gives clashes at differences 1 through 4 plus the cross pairs from {0,1} to {9,11}. Every five consecutive histories form a clique. With five colors the sliding cliques force period five, contradicting the edge from 1 to 11. Six suffice by reserving one new color for 1 on top of residues modulo five. Restricting histories to 5m costs no tag but changes the code. The conflict classification uses written mathematics and exact arithmetic. [Tags.lean](../grand_synthesis/Tags.lean) checks the consequent minimum. Counting whole exchange marks instead of ports changes the error model again.

## 6 · Why a loop can close while a repair matters

### The Flat Archive Witness Theorem

B17–B19 construct a six-port ruler whose equations fix a ratio but permit global rescaling. Matching roles across overlaps can yield −16, keeping global identity can yield zero and an alternative anonymous policy can give +20. B23–B29 add reach, a third reference and internal contact tests. Their hidden variable is which comparisons between two cells survive. In the binary model with c disconnected comparison components, c−1 relative choices remain. A shared unit or alignment was never free.

B55 and P56 finally test two different observables on the same saved seven-role archive. Across 42 transitions, all 294 operating squares returned identically. Yet 168 transported pairs lost commutation. For a root a use X(z) = 2a − z and P(z) = a + 1/(z−a). Initially they commute. Transport X by the role shift v and P by the root shift δ. On the original pole the difference in orders is 2(v−δ). One shift can cancel around its own circuit while differing from another. This is an exact historical calculation, with [details and scope](../grand_synthesis/Four.md).

P56’s visible discrepancy bound M + H ≥ d uses aligned exchange records, counts of failed comparisons M and failed returns H, and aligned mismatches d. With e-error protection and u,v actual substitutions it gives at least 2e + 1 − u − v in that interface. It says where a discrepancy can be measured if the tests are available. B56 explicitly corrects the earlier suggestion that this alone advanced the derivation of a gravitational field law.

### The Silent Repair Theorem

P57 traces the first point at which two distinct live values meet. If A(u) = B(v) and u ≠ v, injectivity of B gives A(u) ≠ B(u). This forces a differential action when the same branches are followed. The repair may consume that difference without ever branching on its value. In the original writer a one-fault promise makes the write-site comparison informative. A separate 52-position network admits common and differential motions with identical results on all 642,408 recorded comparisons across the two runs. Those recordings test an implemented circuit. P56’s complete set of possible comparisons tests a larger interface.

B44–B48 exhibit self-scheduled loops, hidden controls and sign tests. B61’s receiver sees the same sequence 1, 2, ∞, 0 indefinitely from opposite histories. A shared nonpole pilot through the actual gates separates them. B62 uses answers as fresh inputs to certify a stable exchange-preserving device on the domain generated by the recovered frame. A copied expected circuit is insufficient. A device that changes behavior between tests evades the stability premise.

### The Necessary Correction Theorem

B63 separates verification from feedback. A spare can reset a fault while its correctly computed verdict is ignored. Where all inputs q are possible and the only controller inputs are a report rᵢ and Uᵢq for invertible Uᵢ, the exact condition is

    Recover((rᵢ, Uᵢq), Lq)   ⇔   Recover(rᵢ, L ∘ Uᵢ⁻¹).

For equal reports force the same received value y by choosing q = Uᵢ⁻¹y in each world. The required outputs must agree for every y. Conversely the correction function acts on the received value. A common transported fault K acquires correction D K D⁻¹. Neither this equation nor the pilot theorem asserts that a closed network must offer only these controller inputs.

## 7 · What survives a write

### The Four-Register Extinction Theorem

P59 sets d = S(a,b)c and e = S(a,c)b. The four values a,b,c,d each admit reconstruction from the other three. With the longer simultaneous programs in that construction, all four outputs become e and remain there. The alternative a,a,c,c preserves its distinction under the same wiring. Self-dependence permits extinction.

### The Generated Set Theorem

P60 restricts the implementation. An in-place write replaces its target by an exchange while keeping its controlling values available. Every new value is generated from old ones. Applying the same involution with the still available anchors recovers the old target, giving the reverse inclusion of generated sets. A fixed finite sequence is invertible. For state-selected invertible words, recovering the input is equivalent to recovering the selected word from the final state. Once that word is known it can be inverted, and knowing the old state determines the deterministic selection.

### The Last Exchange Theorem

P61 changes the write convention. The outgoing state contains one answer per site, all calculated on the same old array. On a square with two neighboring anchors, both of these rational arrays yield the following record.

    (∞, −1, 0, 3)   ↘
                       (1, 1, −3, −3)
    (−1, ∞, 3, 0)   ↗

The first exchange applied again to its delivered 1 gives ∞ in one case and −1 in the other. Its identity has disappeared. In the collision family a known old site suffices and every fixed finite supplementary alphabet fails. A triangle under that rule is involutive. The square establishes loss of a specific relationship while leaving two values. Concluding total extinction here would be an error.

### The Last Difference Theorem

P62 fixes the narrow rule precisely. At each site i, use its old value once as the target. The two old anchors are selected by L,R. Whenever i uses j, j uses i. All replies replace the array together.

    yᵢ = S(x_(L i), x_(R i)) xᵢ          D(x) = “some two old values differ”
    finite mutual wiring                 D(y) ⇔ D(x)

P59 used longer local programs. P60 retained controlling values. P61 already obeys this rule and loses four-way distinctness while preserving nonconstancy. All four results can hold at once. Mutuality of wiring is a choice of dependencies, separate from reciprocity of the port table.

For arbitrary size, extinction of some nonconstant configuration is possible under mutual wiring exactly when a component extends infinitely in both directions. A changing site with answer p requires two different active neighbors. Following the two directions forces a nonrepeating progression. Conversely such a progression can be installed on a double ray with p elsewhere. On a changing finite ring of N ≥ 3 sites, at most N−2 answers equal any specified p, and the bound is attained. The rational ring 0,1,2,3 gives 3/2,∞,∞,3/2. The qualifier “changing” matters.

P62 also proves the finite directed result for rational ports by an extreme point argument after moving p to infinity. In all guarded models the directed problem reduces to excluding a finite nonempty set disjoint from p, each member a midpoint of two distinct members relative to p. The order argument has no general conclusion here. See the [network proof and counterexample](../last_difference/README.md).

## 8 · The shift that both histories found

### The Lost Shift Theorem

**Joint proof in this edition.** Fix one double ray indexed by the integers and a known reply p. Let w be any old line satisfying S(wᵢ₋₁,wᵢ₊₁)wᵢ = p everywhere. It is either identically p or injective and everywhere different from p. The latter is called active here. On an active line the exchanges force

    wᵢ₊₁ = S(p,wᵢ) wᵢ₋₁
    F = S(p,S(a,b)p) ∘ S(p,a)      for any consecutive a,b in that order
    F(wᵢ) = wᵢ₊₁                  Fix(F) = {p}.

P62 proves neighboring expressions for F agree as maps on the entire port set. Reversing the index gives the inverse. Neither orientation is privileged. The index labels positions in a mathematical configuration and supplies no clock.

B64’s other object is a two-exchange return with one shared anchor. Take p,a,c pairwise distinct and let F = S(p,c) ∘ S(p,a). Put b = S(p,c)a. The fourth-port law gives S(a,b)p = c. Extend a,b in both directions by the forced recurrence. This constructs an active uniform-reply line having exactly the prescribed return as its shift. In the reverse direction take c = S(a,b)p. Thus the two families agree, in every nondegenerate guarded model. See [identify and lostShift](Winding.lean).

For any primitive C = S(u,v), u ≠ v, no positive power of this F commutes with C. Otherwise it preserves the unordered pair of fixed ports of C. Its square then fixes each, contradicting the nonrepeating dynamics off p, as formalized by [LoopStudy.no_repeat](LoopStudy.lean). Therefore Cₙ = Fⁿ C F⁻ⁿ is different for every nonnegative n.

### The Winding Memory Theorem

For any tag r of the lap count, [Join.winding](Winding.lean) applies the fibre theorem directly. Recovering Cₙ from r(n) is equivalent to injectivity of r. For N distinct counts, N tag values suffice and are necessary, costing ⌈log₂ N⌉ fixed binary digits. This counts actions on all ports. A single probe on which several actions agree can cost less.

Take p = ∞, a = 0 and c = 1/2 in the rational model. F(t) = t + 1. On wᵢ = i, every actual answer is ∞. For C(t) = −t, Cₙ(t) = 2n − t. B64’s example uses step two and yields 4n − t. There is no inconsistency between a constant answer and infinitely many distinguishable corrections. The first forgets which map acted on which argument. The second must implement that map on arbitrary future arguments.

## 9 · Exactly one bit between nothing and everything

### The Last Bit Theorem

**Joint proof in this edition.** The domain consists of all the old lines in Chapter 8, including the constant line. Fix p and the guarded operation with three distinct ports available. Sample n old values at any n distinct, known integer addresses. Keep the addresses and p reliable. At most e values can be replaced arbitrarily without indicating which. There is no auxiliary history, phase bit or promise of a common step across candidate lines.

| Samples | Complete description of recoverable facts |
|---|---|
| n ≤ 2e | Every reliable target is constant |
| n = 2e + 1 and e ≥ 1 | Exactly the functions of whether the line was active |
| n ≥ 2e + 2 | Every function of the old line |
| e = 0 and n = 1 | Exactly the functions of the one sampled value |

Here “one bit” means exactly two distinguishable classes. It does not assert an entropy or a distribution. An active line and the flat line exist, so both classes occur. If the only prior information is that the line was active, even that bit is already settled.

**Below the boundary.** Any two words differ in at most 2e places. The hybrid reading from Chapter 1 defeats every nonconstant target.

**At the boundary.** One untouched common site suffices for a collision between two hypotheses. Constant and active lines differ everywhere and can be separated by counting how often p occurs. Two active lines x and z need not share even one site. Choose a sampled address i. Among two other addresses choose j with zⱼ ≠ xᵢ. This is possible because the line z is injective. There is a legal third line y with yᵢ = xᵢ and yⱼ = zⱼ. To build it, take the unique positive stride root of the prescribed displacement over the known integer gap and extend in both directions. [Join.stride and interpolate](Residue.lean) derive its existence using the port progression law. This step matters. Uniqueness of interpolation by itself would not give existence.

    x shares a damaged reading with y.
    y shares another damaged reading with z.
    Every reliably recoverable T satisfies T(x) = T(y) = T(z).

Every two active lines are linked by at most two collisions. The active component has diameter exactly two. A line and its one-site offset disagree everywhere, so one link cannot suffice. This last sentence follows from the proof and injectivity. There are no additional hidden classes. [Join.residue](Residue.lean) checks the equivalence with a decoder on the active bit for arbitrary target types, including whole operations.

**Above the boundary.** Two candidate originals explaining the same damaged record agree at no fewer than n−2e addresses. Two distinct sites determine the line by the known stride and involutive recurrence. A mathematical decoder can fit candidate lines to agreeing pairs and keep the unique line within e changes. The constant candidate must also be considered. With unrestricted computation this is an exact specification on attainable records. [Join.precise and detect](Protection.lean) give both minima including the clean case.

**Why the domain matters.** If a particular progression is already known and only its integer offset is unknown, different offsets disagree everywhere. Then 2e+1 samples suffice to recover the offset. The bridging history used above may no longer be admissible. Supplying a common transport across candidate histories would silently remove the decisive collision.

### The Producer Theorem

Fix any site i before seeing the corrupted data. Ask only for C(w) = S(wᵢ₋₁,wᵢ₊₁), the actual exchange that produced the reply at i. With e ≥ 1 this single action is recoverable exactly when n ≥ 2e+2. The position i need not be sampled. [Join.exactProducer](Service.lean) derives this from covariance of the actual exchange.

The more general [Join.service](Service.lean) needs only one active line w on which the requested action is primitive, with the action on the one-site offset transported by F. At the boundary every reliable target agrees on those two lines. Transport would then make F commute with that primitive action, which the Lost Shift Theorem excludes. Below the boundary all targets are constant. Above it the entire line is recoverable. The transport condition for the actual producer is proved from its two old anchors. No common reference across rival histories is postulated.

### The Unnamed Exchange Theorem

**Even forgetting all the names of a finite collection does not save it.** Suppose at least one active history w has a finite collection A(w) of actions containing one primitive exchange C. On passing to the shifted history, require only that each old action transported by F belongs to the new collection. No labels, ordering, preferred member, distinguished pair or exact equality of collections under transport is required.

At n = 2e+1 with e positive, a reliable decoder would have to give the same collection on w and its one-site offset. Forward inclusion would put C, F C F⁻¹, F² C F⁻², … all in the original collection. These are pairwise different by the Winding Memory Theorem. That contradicts finiteness. The argument below the boundary is identical, and one more sample recovers everything. [Join.orbit and Join.unnamed](Unnamed.lean) verify the sharp threshold. There is no bound on the size of the collection beyond finiteness on that one history.

For instance take the unordered set of producers at any fixed, nonempty finite selection of sites. The hypotheses follow from exchange covariance. The result rules out a finite list that must be carried in this way. A constant list with no transport requirement, recovery of a conjugacy class alone, or a list that is permitted to omit transported members poses a different question. No finite physical capacity has been inferred.

### The Three Histories Theorem

For one error take the rational lines x(t) = t, y(t) = 2t+1 and z(t) = t+2. All answer ∞. Observe sites −1,0,1.

| Old line | Clean values | Possible received record |
|---|---|---|
| x | −1, 0, 1 | −1, 0, 3 |
| y | −1, 1, 3 | −1, 0, 3 or −1, 2, 3 |
| z | 1, 2, 3 | −1, 2, 3 |

The outer lines have identical step and different offsets. They cannot be confused directly. The middle line changes the step and connects them. Add site 2. The clean fourth entries are 2,5,4, so each pair now differs in at least three places. The two ambiguous readings have no continuation that preserves the collision. The reader plots these three exact records in three-dimensional sample space.

## 10 · What the gravitational argument actually requires

### The Curvature Readout Theorem

B02–B05 begin from a pulse whose local intensity can return to zero while accumulated energy remains. In the supplied spherical model this governs a later exterior. Counting with positive updates and a square area table can reproduce a k/n profile. Directional data plus an absolute measurement can recover the twenty specified tensor components in the 9 + 10 + 1 construction. Reconstructing a tensor in a supplied geometry and producing the geometry obeying a field equation are different tasks.

B06–B16 repeatedly remove assumptions. A clock construction does not select a future direction. The twin probes in B08 undo the memory restriction used in B07. A four-corner return scales by 81/64. A real bilinear representation can identify a signature up to sign and a fourth span direction. A trace geometry, choice of ruler and interpretation as physical spacetime remain additional inputs. Conservation permits zero coupling. Different composition rules for the same transfers can make a proposed curvature rise, fall or stay fixed.

B23–B24 and B32–B34 then separate exact detection from a displacement bound. A sign can disappear on squaring. A visible affine separation can have vanishing second difference. A finite positive gap needs a specified way of confusing close states. B49–B54 return with a physically sharper model. In the regular stationary wave sector αRᵤᵤ = χp² with χ = Z − 2ξ at the indicated event. Zero is allowed. Under the tested common recalibration, κ = 2(c+d) shifts by 4λ while Δ = 2(c−d) persists. Opposite tides can have zero trace. Changing the physical ruler assignment has different consequences from changing coordinates within a fixed interpretation.

### The Signed Area Theorem

B57–B60 instead define an operational mixed response. In the calibrated harmonic experiment T(q) = q + p²/4 and D(q) = (1+h)²q. Lowercase letters denote inverse moves. For a closed count walk with signed area A, the stated derivative of the displacement W is

    χ_ex = −½ ∂²_p ∂_h W at (0,0) = −A/2.

Here χ_ex and the physical χ in the wave model have different definitions. Holding TTtt and DDdd separately fixed, the schedules DTDTdtdt, TDDTdttd and TDTDtdtd give +1, 0 and −1. The middle one still gives W(1,1) = 9/64. B58’s three well-chosen cross-program dependencies exclude zero in the stated example. B60’s indispensable circuit shows that indispensability alone does not supply them.

### The Response Duality Theorem

With balanced strictly alternating unit programs of n moves each, internal absolute variation is at least n/4 in the stated normalization. For the horizontal counts Xⱼ seen by vertical choices, the least variation after a shared reference shift equals the greatest endpoint response over balanced vertical signs.

    min_α ½ Σⱼ |Xⱼ + α|  =  max_(tⱼ=±1, Σtⱼ=0) |χ_ex|.

A median minimizes the left side. Put one sign on the upper half of the sorted counts and the opposite sign on the lower half. This realizes the balanced extremum on the right. Copying incoming directions yields −n/4 under the given convention. It requires access to the directions. B61 shows the receiver’s ordinary readings can lose them. Even mandatory local corrective feedback in B63 permits a whole word with identity return. Interior response, the maximum achievable response and the response of the executed program must be kept separate.

### The Common Correction Theorem

B64 supplies a different necessity. If transport Dᵢⱼ and corrections Cᵢ must satisfy Dᵢⱼ Cᵢ = Cⱼ Dᵢⱼ, choose a route to every site from a root. Transport the root correction along the chosen routes. It works on every remaining edge exactly when it commutes with each closed return and the transported corrections meet all local constraints. For a primitive corrective exchange the unordered fixed pair must be preserved.

Consider the three projective exchanges at {∞,0}, {1,4} and {7,28}. The pairs separately admit exchanges at {−2,2}, {−14,14} and {14/5,10}, respectively. Only the identity works for all three together in the projective class. In the specified repair family, hold the first pair fixed, use {1,q} and keep endpoint 7 of the last pair. The required nonidentity common projectivity x ↦ q/x forces u = q/7 on the swapped branch. Another circuit, which never traverses the variable second exchange, then has invariant

    J = 4 ((49+q)/(49−q))²        for 1 < q < 49.

It is strictly increasing. Allowing the protected endpoint to move can keep this one invariant constant. This is a precise conditional response of another exchange loop.

### The Two Return Theorem

B65 asks what happens if the two required operations share one anchor and a closed return preserves them as an unordered pair. A return must fix their common fixed port. It may only fix or trade the two remaining ports. On the set generated by that triple, covariance therefore restricts the return to identity or the exchange that swaps the two outer ports. A return acting trivially on this generated domain can still go undetected elsewhere.

This explains exactly why forgetting labels fails in Chapter 9. A shift from an active uniform-reply line has an infinite conjugation orbit on every primitive. It cannot be a return preserving even a finite unnamed family containing one primitive. One can have a self-maintained pair or admit that particular shift as a closed return on those same actions, but the two specifications cannot both hold. The impossibility concerns the required interface. It does not forbid a network from discarding its actions when it collapses.

### The Moving Reference Theorem

B65’s [mutual repair study](../../exchange-visibility/mutual-reference/Results.md) makes that escape explicit. Maintaining two actions with one common fixed port recovers that port. A step between two readable states that changes the recovered port must change at least 2e+1 record slots. For one error, three simultaneous changes suffice. Requiring each intermediate single write to remain decodable would forbid the same move. The example changes the normalized anchor from 7 to 14 and the source from 4 to 16. Both are generated by the same state. No independent intervention was established.

In the two-finite-endpoint family, preservation by x ↦ q/x allows either cu = q or both c² = u² = q. The second possibility corrects an overgeneralization of the product equation. With the supplied frame ∞,0,1 and a stable device C = S(c,u), query y = C(∞). If y ≠ 0, then y C(0) = q on the swapped branch. If y = 0, the fixed pair gives C(1) = q. The [two-call construction](../../exchange-visibility/mutual-reference/Results.md) includes one-call collisions. Making a diagnostic route an additional compulsory transport constraint changes the problem again. It can eliminate the common correction altogether.

### The Cycle Parity Theorem

P34–P35 asked how much of a relative orientation survives after the names of the sides are removed. B65 now produces a setting where a binary choice is derived. Once each link must carry an unordered pair of overlapping operations, it either preserves the two roles or swaps them. The two possibilities form a group of order two on the generated ports. Addition modulo two here comes from composing permutations. It was unavailable in the bare witness problem.

Temporarily name the roles at each vertex of a finite connected graph. Put a bit on each edge for whether its transport swaps those names. For two configurations let δ be the set of edges whose bits differ. Every closed return agrees between them exactly when δ is a cut. In symbols, δᵢⱼ = rᵢ + rⱼ modulo two for some choice r of local renamings. Around a cycle every vertex bit occurs twice. Conversely, if all cycle sums vanish, choose a root and sum changes along paths to each vertex. The result is independent of path and gives r. The root is disposable.

For m edges and n vertices, gauge away the n−1 tree edges. Each remaining edge gives one independent cycle comparison. All 2^(m−n+1) assignments can occur in the unrestricted binary model. Hence m−n+1 bits are necessary and sufficient to identify the full loop pattern from a shared anchor that itself never changes, by the fibre theorem. This is the binary counterpart of P01’s phase around a triangle. The groups and physical experiments differ.

### The Transfer Theorem

**Joint deduction answering the closing question of B65.** A transferred conserved distinction need not change any closed return. Even when traversing a link toggles its role matching, some graphs hide the entire transfer and other graphs force it to appear. The difference can be calculated before choosing a route.

Here is the extra premise, isolated. Compare the two configurations using a definite matching of each frame’s roles across the update. Suppose the vertices incident to an odd number of changed edges are precisely the source and destination of a transfer. For example, a single token can toggle a matching on every crossing. Intermediate arrivals and departures cancel in pairs. Conservation of the token alone never required the links to toggle. The odd-endpoints condition is meaningful for the supplied matching across the update. It can change under independent renamings of one snapshot.

Let B be the vertex-by-edge incidence matrix over the two-element field. Then b = Bδ records the odd endpoints, and the cut from renaming vertices r is Bᵀr. Put L = BBᵀ, the graph Laplacian reduced modulo two. In the class of all edge changes with the given boundary, the exact test is

    Some transfer with boundary b is silent    ⇔    Lr = b has a solution.
    Every such transfer changes a return      ⇔    b is outside the image of L.

Indeed silence means δ = Bᵀr. Taking the boundary gives the necessary equation, and every solution supplies the required edge pattern. For a single pair of endpoints, any such pattern can be realized by a walk if repeated crossings are allowed. The two odd vertices lie in the same component of the selected edges. Connect any other components to it by paths used twice and traverse the resulting edges in an Euler trail. A simple path restriction would change this last assertion.

**What exactly survives?** Closing a loop can read b only up to addition of Lr. Every attainable b with the same coset can occur for that return pattern, by adding the corresponding cut. Thus the class of b modulo the image of L is the most informative recoverable fact about the endpoints. This is the fibre theorem applied to the role changes. Here the boundary space consists of even-parity vectors, since a connected graph can route every pairing of an even set of endpoints. The space of allowed vertex renamings includes odd choices as well. A nonzero class guarantees a change. A zero class permits both quiet and visible routes when such routes exist. It does not diagnose a measured return without the actual edge data.

There is also an explicit witness. Because L is symmetric, its image is the orthogonal complement of its kernel. A transfer from u to v must appear exactly when some binary vertex marking h satisfies Lh = 0 and hᵤ ≠ hᵥ. Then the crossed edges Bᵀh have even degree at every vertex and decompose into cycles. Their total changed parity is hᵀb = 1, so at least one of those cycles must change. This brings the incidence kernel of P02 back into B65, now as a way to construct a witness. No complexity collapse is needed.

### The Four Frames Theorem

For a triangle, move from A to B through C and flip AC and CB. These are exactly the edges of the cut at C. The endpoint parity is A and B, yet the triangle has two flips and returns identically. This counterexample needs only a simple path.

For four mutually linked frames, the binary Laplacian is the all-ones matrix. Its image contains only 0000 and 1111. Two distinct endpoints give weight two, so a return must change. In fact exactly two triangles change. For endpoints A,B the triangles ABC and ABD have equal parity. The other two also agree, and the groups differ. Selecting AB alone or the route AC,CB exchanges which group is odd. Flipping all three links incident on A is a mere renaming. This is a direct way to see why the boundary condition could not be dropped.

The four triangles contain only three independent bits. They determine the endpoint vector up to simultaneous complement. The all-clear configuration and the three links at A have the same returns with opposite endpoint vectors. One extra reliable bit, the parity at A, resolves the ambiguity. [Transfer.lean](Transfer.lean) verifies that collision and minimum against the fibre theorem, the triangle counterexample, and the forced four-frame response. The abstract Lean statements isolate the assumed cut characterization. The incidence proof for arbitrary connected graphs and the walk construction above are written deductions.

The [independent enumeration](transfer_graphs.py) checked all 55,894 edge patterns across all 771 connected labeled simple graphs on two through five vertices. Among 7,521 graph and unordered endpoint choices, 1,842 force a changed cycle and 5,679 permit a silent route. These counts describe this finite population only. The reader’s four-frame experiment also checks all 4,096 ordered pairs of edge assignments. Exactly 512 preserve the return pattern.

### The Complete Graph Theorem

For a complete graph on n vertices the binary Laplacian is nI + J, where J is the all-ones matrix. When n is even it reduces to J. With at least four vertices every endpoint pair must then change a closed return. Those returns identify the exact unordered endpoint pair if n ≥ 6 and exactly two odd endpoints are promised. Indeed two different weight-two vectors can differ by the all-ones vector only when n = 4. In that four-frame case they are complementary pairs. Directly by the fibre criterion the one-bit ambiguity is real. Flipping just AB or just CD does not give equal signatures, but adding the cut at A to the AB change gives a silent difference in signatures and changes the endpoint pair to CD. One endpoint-membership bit suffices to decide which complementary pair occurred.

When n is odd, Jb = 0 for every even boundary. Therefore Lb = b, and the cut selected by the endpoints themselves hides the transfer. This is an existence statement over walks that may revisit links. It does not say every route on an odd complete graph is silent. With two vertices there are no cycles and the only endpoint pair is silent.

There is a simpler escape if the coupling is removed altogether. Use the same self-inverse exchange on each route between two frames. Move a payload by that exchange and transport it back by the same exchange. A distinction between two payloads is transferred injectively and every complete return is identity. The mutual-maintenance construction in B65 realizes the flat routing option even with genuine joint repair. An implication from physical transfer to changed geometry still needs an argument tying the transfer to the role changes.

## 11 · What remains irreducible

**The strongest unconditional answer depends on what is given.** In a bare comparison table the positive edge and a silent diagonal provide a witness. They supply no execution. In a nondegenerate guarded table one gets concrete exchange identities and free progressions. In a finite mutually wired single-exchange round one gets preservation of nonconstancy. Across all old lines with common answer p and positive error budget, the boundary observable is exactly that same binary distinction. A reusable primitive that follows the line cannot live on that two-class quotient.

| Supplied structure | Forced conclusion | Counterexample to the stronger reading |
|---|---|---|
| Legal worlds and a record | All decodable targets factor through its fibres | A decoder need never run |
| Damaged readings and a task | Constant values on chains of shared readings | A valid batch can move a protected anchor |
| Deterministic closed dependencies | A later distinction needs a distinguishing cut | Every physical bearer can be replaced |
| Nondegenerate guarded exchange | Reciprocal fourth port, covariance and free progressions | No schedule or unique orientation of an unmarked triple |
| One simultaneous exchange at each finite mutual site | Some difference survives if one existed | The square loses which operation acted |
| Complete collapse along an active mutual line | A unique shift per orientation, with a fixed pole | The reply list loses every lap |
| Reliable old samples with e ≥ 1 at the boundary | Exactly the active bit survives | No actual producer survives as a full action |
| One more reliable address with the same value error budget | The whole line and every producer are recoverable | Recovery alone adds no controller or physical metric |
| Compatible corrections on a specified network | A common action in the intersection of all return constraints | Pairwise compatibility need not extend globally |

**The organizing invariant is the distinction left after every allowed way of confusing histories has been taken into account.** In general it is a partition. In the last-bit experiment we can calculate that partition completely. The shift acts on the exchanges that produced the replies. The operational obstruction is exact. A required action that changes along an ambiguity component cannot be recovered on that component.

The unresolved physical question is what in an exchange requires its passage to change the matching of reference roles. The four-frame result identifies a sufficient coupling and the triangle shows its limits. A separate implementation question is whether an actual repair circuit, given just the reliable addresses, available port operations and corrupted values, can realize the attaining decoder at cost bounded in terms of sample count and address gaps. The existence proof uses stride roots, comparisons and selection among explanations. A universal autonomous circuit, a forced choice to run it, a noncancelling physical response and a spacetime field equation all require further arguments. Universal directed finite persistence, full anonymous rigidity and the unrestricted Fibonacci three-column case remain independent mathematical questions.
