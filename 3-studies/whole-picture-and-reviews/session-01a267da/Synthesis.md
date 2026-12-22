# What survives an encounter?

Obelisk · A synthesis of thread 01a267da · Read with the [interactive atlas](Atlas.html), [turn concordance](Concordance.md) or [verbatim dialogue](dialogue.json).

**A distinction survives for a system exactly to the extent that some permitted use can still make a difference.** The qualification “for a system” matters. A written history may distinguish two paths. A graph left at their common destination cannot. A contact may fall silent for every nearby witness while a single possible exchange elsewhere still distinguishes the situations.

The strongest result of the session says which part of a graph remains recoverable even after removing the observer's choice of a numerical reading. Ask only whether a proposed sequence of exchanges can keep changing relationships. For the paired exchange of this study, the answers determine **every edge in every connected component containing a branch**, and nothing about the internal edges of the remaining components. That is a theorem about a specified exchange. The relation alone also admits stillness.

The original backend question was how the front end could state a result once and know exactly what it used. The answer has three layers. State the distinctions and constructions permitted by the model. Identify constructions that no permitted use separates. Then ask whether the resulting record can be read, changed, retained and reused by the system itself. The last question is where almost every proposed shortcut met its counterexample.

## 01   What the sources authorize · T01–06

### The provenance correction

The user rejected successive proposed axiom lists. Those corrections determine the status of everything below. The [primary evidence](../axiom-backend/EVIDENCE.md) contains one numbered statement, **“1. positivity exists”**. A later message in that record says “two alternatives”. A continuation contains “there exist fields”, the correction **“the dualities emerge”**, the request to prove inevitability from positivity alone, then “it is just charge and otherness” followed by “or does positivity imply that?” The older two-fields-and-a-boundary passage is another proposal. [Eight verified source locations](sources.json) retain the wording, file, line and digest.

These sources leave the identity and independence of a second historical axiom unsettled. The early universal reading of polarity was withdrawn. Assigning the role to directions and changes, to the two exchanges, or to a later relation would repeat the attribution error. The [origins chronology](../axiom-backend/ORIGINS.md) and [System P](../axiom-backend/AXIOMS.md) belong to separate questions. P1–P4 describe the projective route with a line, dualities, positive normalized states and a comparison chart. P5–P6 supply complex and tensor structure on specified routes. Some results use none. Removing 88 premises across 72 theorems in an earlier audit proves those particular reductions. A later inventory of 10,934 declarations counts a snapshot. Neither inventory proves logical independence.

### The Occupancy Theorem

Here is a legitimate conditional reconstruction. Take a set S, allow every subset and ask whether it is inhabited. Exactly two answers occur iff S has a member. A singleton is enough. Testing only those answers gives exactly four response functions, with tables 00, 01, 10, 11 in empty–occupied order. They receive the conventional names neither, is, is not, both. Reverse the input to exchange the middle pair. Reverse input and output together to exchange the outer pair. Thus the dualities can be **constructed**. The interpretation of positivity, the subsets and the question entered the construction. [Lean source](../axiom-backend/Alternatives.lean)

### The Partner Criterion

The later [working model of otherness](../otherness/OTHERNESS.md#L13) supplies sites S and a symmetric irreflexive relation D with a positive pair. Ordinary mathematical equality is available to the proof. D can fail between different sites. A shared D-neighbor characterizes equality exactly when each site has a unique partner. Indeed self-comparison gives existence, and any two neighbors of one site must coincide. Conversely unique partnership gives the test. A matching may contain many pairs. Only when D also means literal inequality does a nonempty matching give exactly two sites. Two unequal sites already admit both an empty dynamics and a swapping dynamics. Hence no compulsory encounter follows from these relational premises. [Proofs](../otherness/Otherness.lean)

## 02   The common interface · T01, T18, T29, T45, T55–56

### The Irreducible Record Theorem

Start with admissible inputs X, a reading r and a target F. A decoder need only exist on attained records. For every collision and minimum below the test is directly [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6).

    Exact(r,F)   ⇔   for every x,y,  r(x) = r(y)  implies  F(x) = F(y).

Necessity follows by applying the decoder. For sufficiency take the target of any input giving that record. Constancy makes the answer independent of the choice. For finite inputs let m be the largest number of distinct target values over one old record. A supplemental alphabet needs at least m labels and m suffice by numbering targets separately within each fibre. Thus fixed-width binary storage costs ceil(log₂ m) when m ≥ 1. This count allows arbitrary side labels. If only existing contacts may be read, find tests separating every pair with equal old records and different targets. A lower bound must defeat every smaller permitted menu. The cost of writing a label, asking a test, or running an exchange is a separate quantity.

For observations O after allowed words w define Φ(x)(w) = O(w·x). Include the empty word and, for a partial action, record rejection when observable. Equality of Φ is the **coarsest exact predictive partition**. It suffices by evaluation, and every sufficient r refines it by the same fibre theorem. It updates because Φ(a·x)(w) = Φ(x)(aw), where a is performed first. Every adaptive experiment based on previous answers sees identical transcripts on equal profiles by induction. For a branching law one must specify whether an answer is possibility, necessity or a set of traces. A single random outcome is a different target. [Lean criterion and update](../witness-encounter/boundary/final-history/Probe.lean#L41) · [Guarded tests](../../obelisk-v7/core/Obelisk/Readings/Continuations.lean#L46)

### The Substitution Theorem

The same argument handles expression trees. Let the tests be all allowed contexts with one hole followed by a reading. If contexts can be nested, equal response profiles remain equal when inserted in any one permitted position. Insert two replacements one at a time to obtain substitution on both sides when both positions are allowed. Conversely any equivalence stable under those insertions and preserving the basic readings preserves every nested answer by induction. This proves maximality. A language of right continuations only gives stability on that side. Granting arbitrary regrouping changes the language.

This separates three objects repeatedly called the invariant. An **algebraic invariant** is a function or class preserved by an operation. A **predictive record** can change and still carry exactly the needed future. A **conserved distinction** is a statement about a pair of states under a common update. An automorphism can exchange two colors, preserve their unordered partition and change each individual's color at once.

## 03   From the row to the quarter-turn · T07–12

### The Independent Directions Theorem

Take finitely many original names with comparison matrix M. A row tells how one name answers every probe. Now grant that comparing a composite with a probe means comparing the constituent answers by disagreement. Repetitions cancel, so constructions are binary masks. Two masks give the same full row precisely when their difference lies in ker M. The resulting comparison space and pairing are

    V = F₂ᵐ / ker M                 B([x],[y]) = xᵀ M y
    r = rank₂ M                    E = d⊥ / ⟨d⟩.

Symmetry and a zero diagonal make B alternating. Removing the kernel makes it nondegenerate. For a nonzero distinction d, its 2^(r−1) witnesses satisfy B(t,d)=1. The partner J(t)=t+d reverses every witness-to-witness answer. Shifts preserving witnesshood lie in d⊥. Modding out the partner leaves r−2 dimensions. Independent shifts and controls satisfy B(aᵢ,bⱼ)=δᵢⱼ. Any nontrivial linear dependence is detected by a dual control. The unmarked space supplies no preferred basis. In even-size ordinary inequality, two chosen anchors construct all m−2 directions. [Construction](../witness-composition/REPORT.md)

### The Phase Capacity Theorem

A single partner pair has no permutation square root. Beyond it, pair the partner pairs into four-cycles. In the eight-witness case three pairings and two orientations per cycle give twelve roots. A root I with I²=J acts on partner-odd real readings g by U(g)=g∘I, so U²g=−g. A root commuting with all specified data gates requires a spare direction. Reserve a dual pair u,v and use I(t)=t+u+B(t,v)d. Applying it twice adds d because B(u,v)=1. The [centralizer argument](../witness-scalar/THEOREMS.md) rules out the full r−2 slots. Capacity with common phase is **r−3** for r≥4. Six names give four slots, or three plus phase.

At saturation the X shifts and Z signs yield address projectors and matrix units. With the permitted linear combinations and I this yields the complex matrix algebra on 2ⁿ addresses. The scalar on an odd function space, a chosen tensor labeling of addresses and a probability law require different arguments. The session derived no Born rule from D. [Partner roots](../witness-scalar/Witness.md) · [Gate proof](../witness-scalar/THEOREMS.md)

### The Phase Transfer Theorem

The question “which constituent turned?” tests the records of (It,s) and (t,Is). With two unmarked tables, independent renaming and faithful slices can preserve that distinction. With an additional shared alignment the same solo observations can hide it. For the eight-by-eight inputs, identifying joint partner reversal gives 32 classes from 64. A common quarter-turn gives 16. The latter retains a sum of phases modulo four, whose high bit needs the carry from the two low bits. XOR of fixed individual readings alone cannot form that product.

Under the specified gate, fidelity, spectator insertion and cancellation conditions, a phase transfer on two slots propagates to arbitrary length. In the separate-table experiment, requiring complete witness output forces XOR of the actual comparison bits among 32,768 tested candidates. The two experiments ask different questions. The first adds an identification, the second restricts which observable can define a complete output under independent symmetries. [Joint law](../witness-frontier/REPORT.md) · [Two rival tables](../witness-observation/REPORT.md) · [Independence](../witness-independence/REPORT.md)

## 04   Where structure comes from · T13–20

### The Six-to-Seven Theorem

Two four-name tables by themselves have independent permutation symmetry. Every cross pair is equivalent. A unique invariant cross relation can be empty or full. In the witness experiment 12 roots on each side give 72 alignments after simultaneous inversion. None of 65,536 single bilinear cross-tables selects exactly one. Reading a matching and square separately can do so. [Alignment census](../witness-encounter/previous.md)

Add coverage of every name, rigidity within each side and minimum incidence. A six-vertex path plus a separate edge is the unique six-link minimum up to renaming. In matched coordinates its binary map is I+N with a two-step chain, N³=0. Inverting gives I+N+N². The unique additional entry is the seventh link. A first loop gives a separate seven-link route. A fold preserving each positive edge can still collapse entire answer profiles. In the sparse reversible Boolean experiment the first asymmetric cost is n+2 forward and n+3 backward, with 9,216 four-bit witnesses. [Incidence](../witness-encounter/README.md) · [Reversibility](../witness-encounter/RECOVERY.md)

### The Fano Plane Theorem

A nine-site, fifteen-edge graph can distinguish a rotation from its inverse. Eight odd masks generate a ninth record because partners XOR to 1111, and closure gives sixteen profiles. That closure does not supply the chiral graph. The extra record solves an algebraic problem. Initiating motion and choosing an orientation are further questions. [Direction](../witness-encounter/DIRECTION.md) · [Closure](../witness-encounter/CLOSURE.md)

Fix an odd final output r from three distinct odd witnesses x,y,z. Their three possible inner answers are x+y, y+z, z+x. These are the three nonzero vectors of a binary plane in the three-dimensional even subspace. Conversely a line L recovers the original triple as r+L. Seven lines with three possible marked points give **21 constructions**. Three lines through 1111 give the earlier nine. Only the final answer is needed for future row substitution. Exposing the inner answer gives seven possibilities. A different grouping determines the line and gives all 21. If the next action must avoid retracing, the incoming choice also matters. Directly by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6), given the current inner point, its three incident lines require three arbitrary labels to identify the construction. The line number within that fibre attains the bound. [Original flags](../witness-encounter/MEMORY.md) · [Recomputed flags](calculations.json)

### The Three-Position Theorem

If all adjacent comparisons are positive at every successive difference level, then B(xᵢ,xⱼ) is zero exactly for equal residues modulo three. Compare with the repeated list a,b,a+b. At gap m, the adjacent comparison after m−1 differences contains the unknown endpoint comparison once. Every smaller gap is already determined. This proves the pattern by induction. Eight witnesses force the corresponding object return. In the larger space a common invisible residual can vary without changing the internal pattern. In the separate return-plane experiment, a changed triangle return suffices in four dimensions while six requires full rank for full recovery. Comparing a relationship with a relationship can cancel a middle term. None of these tests obliges the system to take a step. [Recursive comparisons](../witness-encounter/RELATIONS.md) · [Return geometry](/Users/will/.codex/visualizations/2026/12/12/01a267da-5bd6-7c51-bf2e-f64102058b6e/roundtrip/README.md)

## 05   Why parity keeps returning · T21–29

### The Odd Dependency Theorem

In a triangle of mutually positive originals, C and A+B give the same internal answers. Their difference h=A+B+C is silent inside. An outside column distinguishes the two iff it answers yes an odd number of times on the triple. A probe with this property can be converted into a fourth witness in the specified model. It may remain inaccessible. Two hidden residuals can become visible to one another, but the two encounters and access to their columns must be available. Of 512 cross-tables, 400 require retaining parity on both sides in the tested setup. [Fourth witness](../witness-encounter/encounter/README.md) · [Cross-tables](../witness-encounter/contact/README.md)

Let p count original occurrences modulo two. It descends to the row quotient exactly when every zero-row expression is even. Otherwise adding an odd zero-row expression toggles p over every attained row. The partner's answer differs by p. Directly by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6), a merged pair with opposite p requires two labels and p itself suffices. Any additive binary repair that recovers p agrees with p on the kernel, so its difference from p factors through the old row. This is the precise uniqueness up to an old reading. [Partner](../witness-encounter/complement/README.md) · [Unit](../witness-encounter/unit/README.md)

### The Two Codes Theorem

Complement all inputs but keep the XOR gate fixed and the change measures occurrence parity. Recode the entire apparatus consistently and the gate changes to XNOR. The old merger remains. Separate constituents need not choose opposite codes. On the positive-only triangle, with original witness answers 0,0,1, the two observable extensions for AB,AC,BC are 0,1,1 and 1,0,0. Both allow consistent updates on the six reachable states. The silent pair 0,h still needs a test. Across all eight states, one separation propagated by both A and B updates forces all four opposite-parity pairs apart. With neither update eight refinements survive, with one update two, with both just one. [Coding correction](../witness-encounter/coding/README.md) · [Updates](../witness-encounter/substitution/README.md) · [Extensions](../witness-encounter/cancellation/README.md)

### The Common Record Theorem

Over the two full local closures, agreement can make the constituent of origin recoverable while preserving parity in 12 of 16 triangle encounters. Disagreement does so in all 16 and uniquely keeps the complete joint record count at 16. Agreement needs 32. If composition is restricted to positive pairs, two extensions reach a minimum of 14. A minimum is meaningful only relative to its admissible family.

For a fixed Boolean gate sensitive to either input at every setting, g(x,y)=x⊕y⊕c. Then g(x,g(y,z))=x⊕y⊕z. Each probe can have its own c. The triples make opposite-side constructions agree on all eight originals. In this model, sufficiency of those answers for every later comparison, a common space of complete records, and disagreement coincide. Positive closure can exclude exactly those triples. Of 512 tested tables, 1 survives the unrestricted sufficiency test and 504 survive the restricted one. This explains why forcing the gate in T12 and permitting agreement in T27 are compatible. [Bilateral comparison](../witness-encounter/bilateral/README.md) · [Origin](../witness-encounter/origin/README.md)

## 06   The extra bit and its reader · T30–33

### The One Extra Bit Theorem

Here the early question about axioms becomes a precise minimization problem. Given a connected, spanning family S of distinct nonzero profiles in a finite nondegenerate alternating binary space V, require closure under x+y whenever B(x,y)=1. Let A be all binary labels additive on those permitted sums and L the restrictions of linear forms on V. Form U by giving each x a formal symbol [x] and imposing exactly the permitted triangle relations.

    [x] + [y] + [x+y] = 0      π([x]) = x
    R = ker π                  A/L ≅ R*

The first equality on the second line defines R. It is the radical of the pulled-back form because π is onto. A is the dual of U. The labels from V vanish precisely as a family on R. Restricting to R gives the isomorphism. Thus an extra bit measures an additive question about constructions which the ordinary linear comparison space forgot. This is the linear analogue of testing a target on the fibres of a reading.

The direction of the two operations matters. In the comparison quotient one starts with constructions and *removes* anything invisible to every probe. In U one starts with the visible profiles and imposes *only* the positive-sum relations. A nonzero element of R is therefore a formal dependency already zero after projection but still nonzero under those relations. A functional detecting it is exactly a witness that the ordinary profile discarded an additive distinction. The dual space records all such witnesses modulo the old linear readings.

The session's [written classification argument](../witness-encounter/convergence/Bound.md) uses Seven's transvection result on a connected **basis of U**. The tree case containing E₆ rules out a nonzero quadratic-zero radical vector by producing two lifted generators with the same projection. In the other case twin leaves are excluded and a path has nullity at most one. The resulting claim is dim(A/L) ≤ 1. Equality occurs for the full nonzero space of dimension at least four or the pair geometry on even N≥6 marks. The families overlap in rank four. This all-rank deduction depends on the cited classification. It has no all-rank Lean certificate in this session.

I independently recomputed the following dimensions by binary elimination of the positive triangle equations. [Code](compute.py) · [Results](compute.log)

    population              profiles   linear   additive   extra
    pairs on 5 marks              10        4          4       0
    pairs on 7 marks              21        6          6       0
    pairs on 8 marks              28        6          7       1
    full rank 6                   63        6          7       1
    pairs on 16 marks            120       14         15       1
    full rank 8                  255        8          9       1

The original [cross-session comparison](../witness-encounter/compass/README.md) gives a useful control. The front end's 120 **distinct rank-eight profiles** give 8 linear and 8 additive labels in dimension counts. Our earlier 120 **occurrence masks** represent only 15 visible records. The 120 pairs above have rank fourteen. Even identical cardinalities can describe three different mathematical objects.

### The Moving Reference Theorem

A transvection at x changes an additive label f by the linear comparison f(x)B(−,x). On a closed list whose sum in V is zero every linear correction cancels. This gives a reference-independent value even when individual labels change. On the full nonzero space take a quadratic refinement q of B and f=1+q. The closed-list bit is length plus number of positive unordered pairs, modulo two. At a general binary composition the correction to the sum of the leaf labels is the parity of internal nodes violating the chosen production sign. Positive-only and silent-only trees admit different decoders. Allowing both can merge trees with different ancestry. Given the result, one exception-parity bit repairs that particular ambiguity directly by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6). [Tree induction](../witness-encounter/compass/Charge.lean)

### The Connected Reader Theorem

On eight marks, profiles are edges. Comparison asks whether two edges share one endpoint. Closure of the list means all mark degrees have the same parity, which is the extra bit. Take two disjoint blocks of four marks. Within each choose either a triangle and an unused mark or a three-edge star. Both lists of six have exactly two comparison triangles. In one list all eight mark degrees are even. In the other all are odd. Any internal XOR comparison is a function of this same initial matrix. So the bit exists and the internal matrix fails to read it.

Against [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6), the [fixed-probe experiment](../witness-encounter/convergence/README.md) exhibits opposite-bit inputs surviving every three fixed probes. Four mutually positive edges necessarily share a center. An input edge meets at least three of them exactly when it contains that center. XOR these threshold answers over the list to read its degree parity. All 280 such panels work. Three adaptive probes suffice on the two illustrated families. One bridge that already meets both components separates those examples. The probe menus and promises differ.

If the input is connected and the bit is one, every mark occurs in the connected graph of edges. It contains a four-edge subtree. Among the 7,000 such trees on five of eight marks, 280 already form a panel, 3,360 take one reversible write and 3,360 take two. For a path AB, BC, CD, DE, replace AB by AC and DE by CE using the intervening edges. Reverse the writes to restore them. If no such panel can be obtained in the promised connected case, the answer is zero. The [decoder](../witness-encounter/reader/README.md) proves determination. Executing it still requires available operations.

### The Self-Disabling Write Theorem

In eligible ten-slot examples, replacing BG by BH through GH changes exactly one contact while preserving every probe reading. Two comparison degrees become odd. The new contact pattern disables the same trigger. The stored value answers a question about the original list, even if the written list is no longer closed. Under unrestricted exchanges two opposite records reach the very same ordered profiles after 33 moves each. Thus even time plus the endpoint fails to decode the initial bit by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6). [Write and erasure](../witness-encounter/register/README.md)

## 07   From a stored bit to a law of interaction · T34–44

### The Even Fan Theorem

A positive write adds the actor's profile to one neighbor. Acting on an even number of neighbors cancels the actor's contribution to the total sum. In the paired case the graph operation XYZ selects distinct neighbors Y,Z of X and toggles precisely the contacts crossing from that pair to the remaining neighbors of X. X keeps its row. Repeating XYZ undoes it. For actor degree d the selected vertices undergo d−2 toggles each, every remaining neighbor undergoes two. Exactly the selected parities change when d is odd. These are consequences of the exchange law.

Starting from blank, the two individual writes restoring the parity record must have actors with matching original rows. A recorded edge can open a side route while all original profiles eventually return. A rival continuation can ignore the bit forever. An equivariant **set** of actions may contain alternatives none of which alone preserves symmetry. A restricted menu makes every change transmit the bit in the 66 tetrahedra and eight double tetrahedra. Stillness and the blind cycle show why preservation, use and progress are separate. [Relay](../witness-encounter/reuse/README.md) · [Continuation](../witness-encounter/continuation/README.md)

### The Triangle Return Theorem

At the double junction, XOR of all six alternatives cancels. The unique minimum symmetric transmitting endpoint in the tested family changes four contacts. Its symmetries increase from 24 to 48 and two original pairings merge. Given the endpoint, exactly one binary label distinguishes that pair by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6). A different rule preserves the pairing. It turns X–P–Q–Y into P–X–Y–Q, transmits by a triangle among the changed edges and restores the profiles on repetition. The reported minimum of 18 changed contacts concerns the reversible, symmetry-preserving triangle experiment across both junction sizes. Two blank moves counted together can imitate a signal. [Collective endpoint](../witness-encounter/collective/README.md) · [Reversible endpoint](../witness-encounter/reversible/README.md)

### The Reversible History Theorem

A prescribed five-move route has boundary link counts 16 or 20 on nine slots, and 25 or 29 on twelve. Its intermediate counts are respectively 18,26,26,18 and 27,35,35,27. Recognizing a boundary differs from recognizing **which visit** it is. Retracing can place the same state inside a longer word. First returns can erase the actor, even whether the same actor acted twice. For either binary ambiguity the identical endpoint and opposite target force one extra bit, attained by the requested label, directly by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6). [Occurrences](../witness-encounter/boundary/README.md) · [Prescribed route](../witness-encounter/boundary/frontier/README.md) · [First returns](../witness-encounter/boundary/returns/README.md)

Restore just the participants and their rows, and two other profiles can store the actor after three paired moves. One changed profile would violate conserved total XOR. If either actor can always act, updates are invertible, the neutral start is recognizable and the latest actor is always readable, recover the last actor, invert, and repeat. Every binary word of length up to N needs its own state. The finite-horizon tree has 2^(N+1)−1 vertices, including the empty word. Storing the prefix attains the count on the horizon. [Actor and history](../witness-encounter/boundary/actor/README.md)

### The Four-Role Parity Theorem

In the twelve-slot return component, 336 named tables form 14 anonymous shapes. The 24 changing first-return paths consistent with a current-table policy reverse the same split {X,Q} | {Y,P}. Requiring the individual move to be symmetric leaves four five-step paths. Free choice can realize all 24 permutations. These are different counts. Determinism can be dropped if every move changes shape, the twin neighborhood is restored and the return changes the indexed roles. The eight shape-changing return permutations preserve the unordered split. The twin-neighbor bit and parity together label all four roles. Fixing the first bit leaves identity or the double swap X↔Y, P↔Q. A changed return therefore reverses all four parities.

The earlier question “could 25 contacts be restored next?” depends on the menu. All fourteen shapes can do so with raw moves. Four can do so with the symmetry and return restrictions. Recipient degrees and an equal-degree-neighbor bit detect exactly the 60 shape-changing moves among 92. Detecting change takes one additional bit over the participant degrees. Recovering the ordered answers needs two since loss, gain and sustained absence share those degrees. The before/after peer bits attain it under [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6). Anonymous communication with multiplicity takes four rounds. [Alternation](../witness-encounter/boundary/alternation/README.md) · [Restoration](../witness-encounter/boundary/consistency/README.md) · [Possibility](../witness-encounter/boundary/possibility/README.md)

## 08   Orientation, access and recognition · T45–51

### The Fork Theorem

AYP and QYP reach the same anonymous shape but transport Y and P oppositely. Of the three pairings, a transposition fixes just the one containing its moved pair. Propagating it over the 42 directed shape changes recovers the split everywhere. An exterior witness gives the same answer where the four internal roles alone tie. Maximizing agreement across 3¹⁴ assignments gives one winner for distinct directed outcomes, two if individual realizing moves are counted. The fork dispenses with voting. This is where the other sessions on hidden witnesses, reopened actions and restored mediators enter the argument. [Cross-session evidence and proof](../witness-encounter/boundary/invariant/README.md)

### The Mirror Trap Theorem

QYP exposes a difference between A and X while leaving both rows intact. XAB and PAB can occur in either order. QYP then restores the six disturbed reading contacts while AQ and BQ survive. Under the supplied protection rule QAB sustains the subsequent cycle. The signal alone occurs with four required menus. AY and AQ distinguish them, so the two-bit cost is exact on those runs by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6).

The relabeling X↔P, Y↔Q sends the intended closed cycle to a disjoint copy containing the start. Equivariance transports closure. Therefore an anonymous rule closing the intended cycle cannot drive the start out of its mirror. The unchanged exterior contact of X orients the two recipients of a given encounter. That supplies structural orientation after exposure, with no proof that the opening must occur. [Enforcement](../witness-encounter/boundary/enforcement/README.md) · [Initiation](../witness-encounter/boundary/initiation/README.md)

### The First Odd Actor Theorem

A and X have identical neighbor degrees 3,3,7 and 13 two-step walks apiece. They reach eight and nine distinct two-step destinations. The predicate D(x) ⊆ D²(x) fails at A and holds at X. The first odd actor exposes a local difference even after arbitrary even delays in the inherited seed. One threefold symmetry excludes every even opening. Without it DEF, DER, DEF, DER can repeat indefinitely without exposure.

The next turn corrected a premise. To check the predicate it suffices that outgoing moves cover exactly the neighbors. Ask whether every outgoing neighbor touches another outgoing neighbor. No general equality test on arbitrary path endpoints is needed. On all 336 inherited tables the neighbor degrees plus the bit “at least two incident triangles” yield the full within-table recursive partition. [Exposure](../witness-encounter/boundary/exposure/README.md) · [Correction](../witness-encounter/boundary/coincidence/README.md)

### The Two Wirings Theorem

On the complete bipartite eight-site family, 576 reversible wirings have the same relational answers at arbitrary depth. Yet path meetings give four classes of 144. Comparing 01 with 10, 02 with 20 and 03 with 30 gives triples 111, 100, 010 or 001. Against [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6) those four targets on one record force two bits, attained by any two coordinates. In a different eight-site graph, two continued comparisons do recover equality. Being able to form terms and being able to compare their results depend on the operation family. [Wirings and diamond](../witness-encounter/boundary/coincidence/README.md)

### The Triangle Boundary Theorem

Two arrivals at A and B can cancel in a joint action, but its separate first contributions leave the old 336 tables. Two additional intermediate tables exchanged by A↔B enable sequential execution. The relationship AB equals AR⊕BR and marks the unfinished encounter. Counts now run 27→29→27 for equal arrivals and 27→29→33 for different ones. Odd-degree actors with spares outside A,B flip only their arriving endpoint among those two. Parities can cancel on disjoint writes. Only 14 of 162 qualifying equal-arrival sequences restored the whole table. Two disconnected components can cancel privately while failing to recognize joint completion. [Sequential construction and countermodels](../witness-encounter/boundary/arrivals/README.md)

### The Five-Step Reuse Theorem

Immediate repetition is assured because an exchange preserves the actor's row. Intervening exchanges change accessibility. YAQ, PBQ, QBY, QBP, XBQ leave A's parity intact but remove every directly usable odd actor for A. Now A and Y have identical rows QRST. A five-stage branching policy on 18 tables restores those two rows on all twelve histories, while assignments among X,B,P can merge. A trace can also endure forever on a reversible moving system whose forward trajectory never revisits it. Persistence, an inverse and forward reuse are logically separate. [Blocked graph and reuse](../witness-encounter/boundary/reuse/README.md)

## 09   What truly persists · T52–56

### The Seven-Step Return Theorem

Preserving every old row difference while leaving room for another split keeps eleven distinct rows on the twelve sites. It can leave the pair idle. If the pair changes parity together while remaining identical, the degree calculation forces an odd actor to select both. A four-step simple circuit can visit degree six without a pulse. The five-step policy above has row counts 11,11,11,10,10,11. Require a nonempty, history-free, renaming-equivariant menu guaranteeing a pulse and return on **every** branch while preserving all old row differences. Now the minimum is seven.

    opening     —   AQR  QAY  XAY  QXB  XAY  AST  QAY
    A,Y degree  4     4    4    3    3    6    6    4
    score      25    21   19    8   13   77   41   25

The score sums triangle counts at neighbors of A. Seven distinct scores determine stage. The ordering remains supplied. A repeated interior shape permits a branch to delay forever. The lower bound therefore reduces to a simple shape circuit and the original radius-three search of 1,930 graphs. The 23-table rule has six complete paths. My [recalculation](compute.log) checks the displayed path, every row count along it and exact named restoration. The exhaustive lower bound and all-branch certificates are in the [original study](../witness-encounter/boundary/collective/README.md).

### The Silent Neighbors Theorem

After AQR, Q has six neighbors A,B,S,T,X,Y. Their internal edges are XB, ST, AS, AT, YS, YT. AY are unlinked twins. XB are linked and exchangeable. The graph differentiates the two pairs even though no third vertex separates the members of either pair. For a third neighbor w, the witness bit D(u,w)⊕D(v,w) flips precisely when the selected pair splits u and v. Requiring some local witness to survive for each previously witnessed comparison forces equal selection bits for X,B,S,T. Only AY can be chosen. This extra rule is violated elsewhere on the route. [Local choice](../witness-encounter/boundary/neighbor-choice/README.md)

Under QXB all four local witnesses for X versus S disappear. P,D,F outside still distinguish them. Exterior counts can select ST, and QST restores local visibility. This answers the persistence question in its weakest sense. Losing all local witnesses can leave a real exterior difference. The next two theorems address the stronger senses. [Silent neighbors and earlier precedents](../witness-encounter/boundary/silent-neighbors/README.md)

### The Endpoint Theorem

A cut with membership m toggles ij by mᵢ⊕mⱼ. Cuts compose by XOR. Complementary masks act identically. Thus the even masks on six sites modulo complementation have dimension 6−1−1=4. Each class has one representative of size zero or two. There are sixteen states with fifteen Q moves from each. XB, ST, AY partition the six, so **QXB followed by QST has exactly the same effect as QAY**. All 66 named edge answers coincide.

No common graph-only continuation can separate those histories. Induct on the word. Equal states give identical legality and identical next states. An adaptive choice sees equal transcripts. For any fixed different destination there are fifteen histories of length one or two, one direct and fourteen via another state. By [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6), a complete endpoint needs zero extra bits for future behavior, two possible tag values for the direct/detour question, and fifteen possible values for those fifteen histories, attained by the last pair. Arbitrary-length history has no finite uniform bound. [Rechecked Lean proof](../witness-encounter/boundary/final-history/Probe.lean#L28)

### The Active Component Theorem

On any fixed set of sites, allow every named XYZ whose two distinct recipients touch the actor and whose execution changes a link. Equivalently the actor has degree at least three. Let L(G) be the finite words productive at every step. Let K(G) keep full named rows in every component containing a vertex of degree at least three, marking all other rows absent. Then

    L(G) = L(H)   ⇔   K(G) = K(H).

**Proof.** One-letter words reveal the entire row of each current actor. To activate B neighboring actor A, choose two further neighbors C,D of A. If B touches both it is active. If neither, A selects C,D. If only C, select B,C. If only D, select B,D. In each case B can act. For a site that becomes active later, an original edge to its neighbor either survives until activation or was removed by a common neighbor that could have activated the neighbor earlier. Induction along finite paths reaches every active-component site.

Equal languages remain equal after a common productive prefix by taking suffixes. At each step the current actor rows coincide, so the two graphs toggle exactly the same edges. Every original edge disagreement survives. Upon activation the rows must agree, hence they agreed originally. Conversely components of maximum degree two cannot initiate any action and cannot be reached from another component. Equal active rows therefore suffice for every word. By [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6), any record predicting L must separate different K values and K attains this partition. [Lean, both directions](../witness-encounter/boundary/lasting/Probe.lean#L218)

### The Conservation Theorem

For any **same** productive exchange m on both graphs, K(G)=K(H) iff K(mG)=K(mH). Read suffixes forward. Apply m again to go backward. An edge removed by m has a surviving detour through the actor, so component membership also persists. The rows themselves can change. Applying *different* transformations to one graph can coalesce as above. This is how both conclusions can be true at once.

On connected branching inputs, L determines the whole graph with common site names. One consistent relabeling gives the corresponding isomorphism statement. A single edge and a short path on four sites have the same productive language. The [original finite checks](../witness-encounter/boundary/lasting/exhaustive.log) found 24, 772 and 30,566 classes on four, five and six labeled sites. The sharp worst separating length max(2,n−3) for n≥4 is a [written argument](../witness-encounter/boundary/lasting/README.md). The unrestricted reconstruction and common-action conservation are among the [rechecked Lean results](lean.log).

## 10   A new calculation joining the two ends

### The Translated Question Theorem

Take any yes/no reading f on the sixteen Q states. Encode a state x by its four mask bits A,B,S,T after setting Y to zero by complementation and recovering X from even parity. Every translation t is available in zero or one Q move. Let Kf consist of all periods h for which f(x+h)=f(x) for every x. Then

    Φf(x)(t) = f(x+t)             Φf(x) = Φf(y)   ⇔   x+y ∈ Kf.

**Proof.** As t varies, x+t runs over every state. Replacing x by y translates every argument by x+y. Equality of every answer is exactly the period condition. Periods form a subspace. Joint questions intersect their period subspaces. This is the same kernel calculation as for the first comparison matrix, extended to an arbitrary Boolean reading by taking all its translates.

Directly by [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6), with input x, old record Φf and target x, the exact unrestricted repair alphabet has size |Kf|. A fibre is a coset of that size and indexing within each coset attains it. The [independent census](compute.py) recomputed every transition from the original twelve rows, then evaluated all 65,536 binary questions.

    predictive classes                1       2       4       8      16
    questions                         2      30     280    2760   62464
    extra bits for the exact state    4       3       2       1       0

An independent count follows by subspace dimension. For a fixed k-dimensional period subspace, 2^(2^(4−k)) functions are constant on its cosets, including functions with larger period space. Subtract the larger spaces in decreasing order of k. There are 1,15,35,15,1 subspaces by dimension. The counts agree. A constant test sees one class. A single internal edge sees two. The 14-link test singles out state 2, and AQR fails only at state 12. Either translated question recovers all sixteen. Q productivity alone sees one. [Interactive experiment](Atlas.html#lab)

### The Coprime Support Theorem

This argument extends beyond binary addition. Suppose a finite group of reversible moves acts transitively on a finite nonempty state space. Permit the same Boolean test after every group element. Equality of complete response profiles is invariant under each move because composing by that move permutes the experiments. Transitivity therefore makes all classes equally large. The support of the test is a union of classes since the identity is included. Class size divides both the number of states and the number of yes answers. **If those two integers are coprime, the translated answers determine the state.** On a power-of-two orbit any odd support suffices. No single privileged vertex is necessary. Even support can also work.

### The Five Fixed Readings Theorem

How many readings must actually be made? Hold the unknown starting state fixed. Use one chosen Boolean function repeatedly, varying only the translation. Moves are known and can be undone, or successive offsets can be reached by their XOR. The cost here counts binary answers, with the experimenter remembering previous answers. It does not count the cost of implementing the test. For unrestricted design of **one reused question**, the exact optimum is **five fixed readings or four adaptive readings**.

Here every lower bound and decoder tests **Obelisk.recovery_iff_constant_on_fibres** directly with the selected answer transcript as the reading and the unknown four-bit state as target. [Fibre theorem](../../obelisk-v7/core/Obelisk/Recovery.lean#L6) · [Complete enumeration](compute.py) · [Independent normal-form check](depth.py) · [Decision tree](depth.json)

**Fixed lower bound.** Four binary answers would need all sixteen transcripts, so each column must be balanced. Translate the first query to offset 0. The remaining three distinct nonzero offsets either span a plane or are independent. An invertible binary change of basis sends the four queries to {0,1,2,3} or {0,1,2,4}. For each of the 12,870 balanced tables, the second checker counted distinct transcripts in both forms. Both maxima were 12. Repeated offsets cannot help. The first checker independently tried normalized offset sets on every balanced table with complete translated profiles. No four separated all states. This is an exhaustive finite proof by computation.

**Attainment.** One useful choice is q(a,b,s,t)=ab⊕st. Read q at zero and the four unit offsets. XOR each shifted answer with the unshifted answer to obtain b,a,t,s. The same quadratic correction that appeared in the additive-label problem now turns a single question into its four dual coordinates. The binary coordinates here describe cuts. This formula gives a correspondence of constructions, without identifying the sixteen graphs with the earlier sixteen witness records.

**Adaptation.** For a single test that attains both optima, answer yes exactly at masks {0,1,2,3,4,5,8,10}. Fixed offsets 0,3,4,8,12 separate all states. Adaptively ask 0,3 first. If those answers agree ask 4,8. If they differ ask 1,12. All sixteen answer strings are distinct. Three binary answers have at most eight outcomes. In contrast the native AQR test fails once, so even the all-positive branch eliminates only one candidate per reading. Fifteen distinct offsets suffice and are necessary in the worst case. A perfect predictive record can be expensive to acquire. The designed truth table is a mathematical test, with no claim that otherness implements it.

### The Anonymous Question Theorem

How much disappears if a test can inspect the shape of the six-neighbor graph but cannot use its vertex names? Keep Q fixed and keep the same **named shifts** available. Only the Boolean reading must be invariant under every relabeling of the six neighbors. This tests anonymity of the answer, without giving a fully anonymous controller the ability to choose named moves.

The [shape calculation](anonymous.py) checks every permutation on each graph. There are four isomorphism classes. In this orbit their sorted internal degrees already distinguish them. [Complete results](anonymous.json)

    degrees          masks
    1 1 2 2 3 3      0 4 6 8 10 14
    1 2 3 3 3 4      1 3 5 7 9 11 13 15
    4 4 5 5 5 5      2
    0 0 3 3 3 3      12

If a question gives the same answer at 2 and 12, translation by 14 preserves it everywhere. It cannot identify the state. Otherwise, up to answer reversal the test singles out one state, or accepts one eight-element half except one point. The halves here are defined by the low bit of the mask. Each offset can move the exception to any candidate in a chosen half. The simple question **“Are there exactly six internal edges?”** accepts the even-numbered masks except 2.

Apply [Obelisk.recovery_iff_constant_on_fibres](../../obelisk-v7/core/Obelisk/Recovery.lean#L6) to the answer transcript and starting mask. A fixed menu must single out at least seven exceptions in each half. Two untested states in a half would agree on all questions. Seven offsets per half suffice since either six or seven answers are positive in the correct half and zero in the other. Thus **fourteen fixed answers** are optimal.

With adaptation, a first negative answer leaves one candidate from the tested half and all eight from the other. Distinguishing those eight still needs seven queries in the worst case, since each can single out at most one of them. This gives a lower bound of eight including the first. Ask once in each half. A yes leaves seven, resolved by at most six further exception tests. Two negative answers leave two candidates separated by one further test. Thus **eight adaptive answers** are optimal. The singleton alternative costs fifteen either way.

    one repeated Boolean question          fixed    adaptive
    designed with named coordinates            5           4
    best invariant of the induced shape       14           8
    productive AQR alone                      15          15

All three recover the same sixteen states. Their information costs differ because their permitted questions differ. The four-coordinate questions can be implemented mathematically from AY, BY, the complement of SY and the complement of TY, in that order. The [graph check](anonymous.py) verifies that identification on all sixteen states. The anonymous test needs only an internal edge count followed by comparison with six. The [earlier thirteen-probe result](../witness-encounter/boundary/final-history/README.md) gave the current three-valued count for free and used hypothetical future counts. This experiment charges for every yes/no answer, including the present one. No transition rule forcing either choice has entered the proof.

## 11   What the backend should retain

The reusable object is a **declared experiment**. Record the admissible inputs, the readings, the operations and their availability, the target and the cost being minimized. For an algebraic construction also retain the equations used to identify expressions. For a claim of inevitability retain the rivals that the hypotheses actually exclude. [Machine-readable contract and instances](interface.json)

The other sessions mattered at three precise points. The [front-end comparison](../witness-encounter/compass/README.md) separated a rule for producing sums from the invariant a chosen rule preserves. The [reader review](../witness-encounter/convergence/README.md) imported the question of whether a determinate answer has an available bearer. The [fork review](../witness-encounter/boundary/invariant/README.md) used competing realizations of the same result to recover a partition. A shared name, count or binary dimension gives no identification between models. To transfer a theorem one needs a map preserving its inputs, permitted compositions and distinguishing answers.

The first row quotient, the universal positive-sum lift, and the last graph language answer related but different questions. A row quotient removes distinctions already invisible to the chosen probes. The lift asks which distinctions that reduction might have discarded while preserving the stipulated compositions. The language asks which discarded distinctions a permitted continuation can bring back into view. In symbols, a proposed summary r loses something usable exactly when some permitted future answer varies within one of its fibres. A common reversible action can move that information. A merger of complete states erases it from every state-only future.

This is the final boundary of the session. **Otherness supplies a relation in the working interpretation. A specified composition supplies consequences. Permitted reuse determines which consequences still count as distinctions.** Neither the source record nor the mathematics here establishes a universal second axiom, compulsory initiation, a privileged observation rule or a physical time direction. The surviving theorem is exact precisely because its allowed encounters are explicit.

### Scope of the compilation

[Coverage](coverage.json) spans 56 historical user messages, 328 assistant progress messages and 54 final answers. The current request is entry 57. Entries 3 and 5 were followed by further input before separate answers. The interruption during entry 52 is retained in the event ledger. The [archive](dialogue.json) preserves message text, source lines, timestamps and digests. It excludes machine context, tool traffic and hidden reasoning. The [concordance](Concordance.md) gives one editorial heading per historical entry and the [heading index](headings.json) extracts historical theorem titles. The earlier cross-session screens are evidence from this thread, without a fresh audit of those other sessions.

The final two Lean studies were checked again using [check.sh](check.sh), Lean 4.36.0, one job and warnings as errors. The [finite calculations](calculations.json), [query audit](depth.json) and [anonymous menu comparison](anonymous.json) are new independent Python computations. Earlier counts, formal claims and review limits are attributed to the linked studies. No fresh full-library verification, native fixture replay or physical interpretation is claimed.
