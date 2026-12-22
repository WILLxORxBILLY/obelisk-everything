# Remainders of remainders

[Interactive vector atlas](atlas.html) · [Lean](Recur.lean) · [Replay](proof.log) · [Direct recursion audit](tree.log) · [Connected census](count.log) · [Second enumeration](second.log) · [Depth counts](depth.log)

## Definition

Work on distinct Boolean comparison profiles. The table is symmetric with silent diagonal, and a positive pair has a representative of its pointwise disagreement on the entire current table. No other products are assumed. Choose an active position a, meaning it has a positive neighbor. Keep the positions individually recoverable after hiding all columns positive to a. Restrict the original table to those positions on both axes and repeat. Choices and steps index mathematical restrictions. No update rule, chronology, external observer or physical erasure is assumed. Stop when no active position remains. A zero row denotes a position silent against every current position. Do not artificially adjoin it at any stage.

Directly by Obelisk.recovery_iff_constant_on_fibres, a position is individually recoverable exactly when it is alone in its masked fibre. By [Mask.fibre and exactRepair](../Completeness/Mask.lean), also using that theorem, these are precisely positions x whose disagreement with a is absent. Two occupants of a nonsingleton fibre have opposite readings at every hidden column. Any one hidden column repairs identity, and no visible one does. Recur.decodes applies the same theorem to recovery from the new rows. No duplicate profiles are produced by restriction.

## Recursion theorem

Call the remainder G. Every member is silent against a. If x is in G and sees a retained probe p, then p is itself in G (internal). Indeed x+p exists. If a+p existed too, those two rows would be positive to each other and force a+x. Here and below + denotes disagreement of profiles, whether represented or absent. Thus G is a union of components among the silent positions. Its discarded silent columns are zero on G. Two equal restricted rows would agree on every silent column, contradicting their singleton status. Positive closure survives because a triangle through two members stays in G. These are restricted and inherited in Lean.

**Zero alternates.** If zero is present, the mask position has zero as its self-disagreement and is excluded. Every remaining position belongs to a positive triangle in G by the earlier through theorem. If zero is absent, a's self-disagreement is missing and a remains, now silent on all of G. Separation makes it the sole zero. This is toggles. Zero here is relative to the new table.

**Finite descent.** At least one positive neighbor is removed at every active step. Lean proves strict size descent and a finite length bound. A sharper written bound uses the canonical binary row span V from the [previous classification](../Completeness/README.md). For rank d the remainder lies in the perpendicular hyperplane of a. The form on that hyperplane has a in its radical, so the restricted table has rank at most d−2. Thus at most d/2 steps are possible. The bound is sharp for d/2 disjoint triangles plus zero. Each step removes one active triangle. The terminal table is empty or one zero row by separation. A nonempty starting table with zero ends at a singleton for even depth, empty for odd depth. An empty table has vacuous pair conditions. Neither ending inserts an absent row in the starting table.

**A genuine second obstruction.** Start with three disjoint positive triangles and one zero. The active sizes are 9 → 6 → 3 → 0 and total sizes 10 → 6 → 4 → 0. With six positions there are still two active components with no shared disagreement representative across them. Four positions form one full binary plane. In a longer example four triangles plus zero give 13 → 9 → 7 → 3 → 1. The seven-position second remainder is still incomplete even with its zero present. At the next step only the self-disagreements of the triangle are missing.

**Infinite persistence.** Take countably many disjoint three-point complete graphs, with or without a zero row. The comparison of points is positive exactly for unequal points in one triangle. The remaining vertex supplies the positive third. No point can represent a disagreement requiring a positive reading in two distinct components. Every active choice removes one whole active triangle and toggles zero. Thus arbitrarily many steps are possible and after two the table is isomorphic to the original. As subsets of the original positions these are strict restrictions, not literal returns. The Lean propositions Islands, keeps, hasActive and obstructed certify that every active choice leaves an incomplete population with further choices, and unbounded supplies every finite run length. The infinite trajectory can also be written explicitly by choosing the least remaining triangle index each time. That indexing is for demonstrating existence only.

## Why the finite depth is independent of the choices

Discard the potential isolated zero temporarily. The active comparison graph splits into connected components. Different components are orthogonal. A point outside the chosen component survives with all its old neighbors (separate). A proposed third for positions in two different components would have to see a neighbor of each, joining the components. Inside the selected component the active replacement depends only on that component. For two different positions there, their disagreement is nonzero and supported inside that component. If represented, it must be represented there. Self-disagreement determines only the isolated zero. Every nonisolated survivor retains a positive neighbor within that component by internal and separation.

All positions in one component give isomorphic replacements. For adjacent a,b the turn along their third is an involutive table symmetry exchanging them and transporting their remainders (exchange). Compose along a path. Choosing different components instead gives two independent replacements which commute, with the same zero status after two steps. This proves the one-step diamond property on isomorphism classes. Lean's equalDepth proves that any terminating lengths agree under this property. The component-to-diamond argument here is written, not a Lean instantiation of the abstract lemma.

Equivalently, the depth of a population is the sum of the depths of its active components. Each connected component contributes one plus the sum of the depths of its replacement components. No active component contributes zero. As an example the 19-position class consists of zero, a triangle and a full 15-position nonzero space. It allows 19 → 15 → 1 and 19 → 3 → 1.

## Testing the proposed class count

Rank d means binary row rank. We count isomorphism classes of separated, spanning, positive-third-closed populations with zero, including the full space. The active part can also be used without zero. Repeated copies of profiles are outside this counting convention.

| d | Connected active classes | Total | 2^(d/2) − 1 |
|---:|---:|---:|---:|
| 2 | 1 | 1 | 1 |
| 4 | 2 | 3 | 3 |
| 6 | 4 | 7 | 7 |
| 8 | 5 | 15 | 15 |
| 10 | 5 | 28 | 31 |
| 12 | 5 | 57 | 63 |
| 14 | 5 | 104 | 127 |
| 16 | 5 | 194 | 255 |

The conjecture fails at rank ten. The exact general counting identity is a multiset generating function. Write c_j for the number of connected active classes at rank 2j, and A_m for the total with zero at rank 2m. Then

    Σ A_m t^m = ∏ (1−t^j)^(-c_j),    j ≥ 1, A_0 = 1.

Indeed different components span mutually perpendicular nondegenerate subspaces. Any vector in a component's radical would be orthogonal to the whole population and hence zero. The sum is direct, and conversely every orthogonal combination of the components is allowed. Graph isomorphisms preserve the unordered list of component types. The values c_j=5 from j=4 through j=8 are computed here; no extrapolation is needed.

## Exhaustion argument for the new enumeration

The new C++ programs start from a single binary plane. They do not read the earlier rank files. They use the pairing exchanging adjacent bits. Each connected closed spanning population is obtained as follows.

* Choose a positive pair as initial basis. Given a connected nondegenerate partial basis of smaller rank, choose an outside vertex adjacent to an inside vertex using a path in the full population. It sees some basis member. Its projection into the perpendicular complement is nonzero. The projections of the population span that complement, so choose a second outside vertex whose projection pairs positively with the first. If the second offset in the old space is nonzero it sees an old basis member. Otherwise it sees the first new vertex. The augmented basis is connected and nondegenerate. All vertices inside each selected span see some basis member, so the intersection there is connected and closed.
* Thus every connected rank d population contains a connected rank d−2 population plus two vertices e+x and f+y with e,f the new symplectic pair and x,y old offsets, at least one nonzero. Enumerate these offsets up to old symmetries. count.cpp traverses simultaneous pairs of offsets through rank 14. second.cpp through rank 16 first chooses x up to old turns, then chooses y under a subgroup generated by old axes perpendicular to x. A smaller stabilizer subgroup can add cases but cannot remove a required case. Both implementations share family verification and the connected reduction.
* Generate the least closed set from these labels using the [orbit criterion](../Completeness/Classify.lean). The generated labels are checked to be in one orbit. For every resulting type, also add each possible outside vector up to old turns and repeat until no new type appears. This covers all closed supersets because each addition increases the population, and a missing nonzero vertex sees a spanning basis. Existing representative changes are legitimate because comparison isomorphisms extend linearly.
* Every candidate must pass a family test or the program aborts. The full set is recognized by cardinality. An edge class is certified by a positive clique of k−1 spokes whose individual vectors and distinct pair sums produce exactly the entire set of k(k−1)/2 vectors. Their mutual comparisons determine the graph of two-element subsets of k marks. A quadratic class is tested pointwise against Q=1 for a quadratic refinement defined on a basis and extended using the pairing. Two such forms with the same value counts are equivalent. To see this, split off a plane based on a singular nonzero vector and a partner, adjusting the partner by the vector to make both singular. If no singular nonzero vector exists the remaining dimension is at most two, since two distinct perpendicular nonzero vectors would sum to a singular one. In a split plane the difference of the zero and one counts is 2, and on an anisotropic plane it is −2. The differences multiply across orthogonal sums, distinguishing the two possible normal forms. At each measured rank the accepted tags have distinct sizes. Low-dimensional coincidences are counted once, by testing edge sets before quadratic forms.
* depth.py independently counts unordered combinations of these tags. A full nonzero component contributes depth one. For quadratic types, the active remainder contains one of each nonzero coset of the perpendicular space modulo the chosen axis, since Q toggles there on addition of the axis. It gives a full nonzero space of rank d−2. For an edge type, choosing an edge leaves the edges avoiding both endpoints. Their sum with the chosen edge is absent since a disjoint four-set is not an edge, even modulo complements in the even k ≥ 8 case. This reduces k by two. The small outcomes on 3 or 6 marks are the full nonzero planes of ranks 2 or 4 respectively. These formulas are checked against the constructed sizes and the direct low-rank recursion.

## Verification scope and replay

From this folder use bash verify.sh for Lean 4.36.0 with -j1 -DwarningAsError=true. The earlier local modules must be present. The replay excludes one compiler-generated unsafe recursion helper, recorded in proof.log. Lean proves the local and recursive statements listed above. The sharper rank bound, component argument, and census are written or computational results.

Run bash count.sh >count.log and bash second.sh >second.log, then python3 -B recurse.py >tree.log, python3 -B depth.py >depth.log, python3 -B make.py and node test.cjs. The direct audit reads the original low-rank tables in the sibling Completeness folder, tests all 2,196 active choices across their zero-present and zero-absent forms, and runs 206 native Obelisk Core checks on representative transitions. core.json holds requests and receipts. The atlas uses connected-component reductions for the 409 classes at ranks 2 through 16 with zero. The two-order test exercises every class, not every route at higher ranks.
