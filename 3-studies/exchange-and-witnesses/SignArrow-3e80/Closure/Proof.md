# The unavoidable pair

### A relation forced by symmetry and comparison, with no demand or deadline

Let P consist of disjoint unordered pairs on a finite even set X. Exactly two occurrences u,v are unused. Write T = P ∪ {{u,v}}. If a perfect matching is already required to extend P, T is the sole possibility by counting partners. The interesting case is when a realization may discard or rearrange any old pair. We prove that even then, the entire T is unavoidable in a natural closed family.

[Interactive diagrams](index.html) · [Lean](Closure.lean) · [Enumeration](checks.txt)

## 1. The mirror closure theorem

A perfect matching is a fixed-point-free involution on X. For M,N, overlay the two colors, keeping doubled edges, and pair opposite vertices on each alternating cycle. This defines a perfect matching M ★ N, invariant under interchanging the two colors and compatible with every renaming. On a doubled edge it preserves the edge. On a four-cycle it joins opposite vertices. These two elementary facts are the only properties of ★ needed for this theorem.

Let τ interchange u,v alone. The mirror of M is τMτ. Define

    K_uv(M) = M ★ (τMτ).

If M already pairs u to v, its mirror is itself and K_uv(M)=M. Otherwise suppose M has ua and vb, with a,b distinct and outside {u,v}. The mirror replaces them by va and ub. The only nontrivial cycle is

    u — a — v — b — u.

The opposite pairs are uv and ab. Thus K_uv inserts uv and preserves every edge disjoint from u,v. In particular

    K_uv(K_uv(M)) = K_uv(M).

**Consequence.** If a nonempty family of perfect matchings admits the exchange u↔v and contains comparisons of its members, some member contains uv. A family excluding that relationship entirely cannot satisfy both requirements. It suffices to close under mirror comparisons. There is no optimization, history target, liveness condition, schedule or time parameter in this argument.

The exchange assumption means the family of permitted possibilities respects the symmetry. It does not assert that a physical apparatus holds two copies, swaps them or executes a gate. The family of one chosen asymmetric matching need not be exchange-invariant.

## 2. The least completion theorem

Suppose a nonempty family F of perfect matchings is closed under ★ and invariant under every symmetry preserving P as an unordered set. For each pair xy of T, interchanging x and y and fixing every other occurrence preserves P. Therefore K_xy maps F into F. Start with any member. Apply the corresponding mathematical maps in any order. An inserted target edge survives every later distinct insertion because the target pairs are disjoint. The final matching equals T. Thus T belongs to F.

The singleton {T} is itself invariant under every symmetry of P and closed under comparison. It follows that **{T} is the unique least nonempty symmetric closed family**. No old edge had to be assumed present in the initial member.

In fact, for any even number of unused occurrences the least family is the set of all perfect extensions of P. For each proposed extension, the preceding proof works because exchanges between any two unused occurrences preserve P. Conversely, all extensions preserve P under ★ by the doubled-edge rule, and their family is invariant. For P empty this says a fully renaming-invariant nonempty family contains every perfect matching. Two unused occurrences are special because their pairing is unique.

The last two probes are distinguished by the given partial record. A bare set of 8,192 occurrences without P does not single them out. An admissible family is an added mathematical object. Closure and invariance are explicit hypotheses, derivable for the family of all expressions if its generators are themselves supplied together with their symmetry orbits.

## 3. The universal avoidance theorem

Let N=|X|≥4. Consider all perfect matchings omitting uv which retain as many old pairs as possible. At least one old pair ab must be broken. Breaking just one suffices, by replacing ab and the absent uv with ua,vb or ub,va. There are 2|P|=N−2 such alternatives.

**Every two distinct alternatives compare to a matching containing uv.** If they break the same pair, use the four-cycle above. If they break different pairs ab and cd, their overlay contains the six-cycle u,a,b,v,d,c,u after naming the partners appropriately. Its opposite points include u,v. All other old pairs are doubled.

This family is sharp even among arbitrary avoiders. Suppose every two distinct members of a family omitting uv produce uv under ★. No two can use the same partner a for u, since their shared edge ua would persist. The partner map is injective into X minus {u,v}. Hence at most N−2 members exist.

Minimal disturbance can also be removed from the definition. Suppose the family is nonempty and invariant under all symmetries of P, and has this every-two-distinct property. Take M pairing u to a. Interchanging the ends of any old pair not containing a fixes u and a, so its image must be the same M by injectivity. In a matching an exchange of two points alone can preserve the matching only if those points are paired together. Thus all old pairs other than the one containing a are present. The remaining partner of v is forced. Symmetry of P acts transitively on the N−2 options for a, so the entire family is exactly the nearest alternatives.

For N=8,192 this yields 8,190 alternatives and 33,533,955 unordered distinct comparisons. All produce uv. This counts possible comparisons, not required steps. Comparing a matching with itself always gives that matching, including an avoider.

## 4. The exact fold repair theorem

Every recovery and minimum-repair statement here applies [Obelisk.recovery_iff_constant_on_fibres](../Obelisk/Recovery.lean) directly. A target is exactly recoverable on reachable readings iff equal readings imply equal targets. A fibre containing k different target values requires at least k distinct auxiliary labels supplied before the merge. Numbering targets within each fibre attains the largest such k with a fixed codebook.

Take the reading K_uv(M) and target M. Every output Y contains uv. Its preimages are Y itself and precisely the two ways to break uv and one other edge of Y for each of its N/2−1 other edges. The four-cycle formula proves both inclusion and exhaustiveness. Every fibre has

    1+2(N/2−1)=N−1

different inputs. The exact minimum auxiliary alphabet is N−1. An intrinsic optimal record is the old partner M(u), if u is designated. If that partner is v the input was already Y. Otherwise, given a=M(u), find b=Y(a) and undo uv,ab to ua,vb. Without naming one endpoint, retaining the entire old attachment map on {u,v} is another equivariant repair; it need not use the same abstract alphabet globally. At N=8,192 there are 8,191 possibilities per fibre, costing 13 fixed-length bits. Restricted to inputs omitting uv the price is N−2 labels.

For just one fixed output, all nearest alternatives and that output itself give the same reading. Thus, by the same theorem, the question “was this edge already present before the fold?” has exactly two answers in one fibre and needs exactly one saved bit when N≥4. The completed state alone cannot distinguish eternal presence from a recent completion.

## 5. The six-occurrence agreement theorem

Here we can dispense with a supplied partial record. Take the following unordered triple of matchings on six occurrences. The numerals are for verification.

    A = 01 23 45      B = 01 24 35      C = 02 15 34

Only A,B share an edge. The pair of endpoints sent by C from that repeated edge is {2,5}. Thus the choice survives every simultaneous renaming and permutation of the three inputs. No input contains 25. Yet

    A ★ B = 01 25 34
    A ★ C = 04 13 25
    B ★ C = 03 14 25.

Each possible comparison of distinct inputs produces 25. The same argument covers every triple with exactly one pairwise overlap on six occurrences: name the shared edge 01, then label the other four along their alternating square. To avoid sharing another edge, C must use one diagonal of that square and connect 0,1 to the endpoints of the other. This gives the displayed form up to renaming.

**Minimality under endpoint and input symmetry.** A single perfect matching has no invariant fresh edge. For two, each alternating component has a color-preserving symmetry group transitive on its vertices which acts independently of other components. An invariant unordered two-point subset must be a union of vertex orbits. A size-two component is a doubled old edge. For fewer than six occurrences a triple of distinct matchings is possible only on four, where it exhausts every edge. Thus three matchings and six occurrences suffice and are minimal for this particular fresh-edge selection. The triple is an example allowed by perfect pairing, not a deduction that a system originally carrying two generators must acquire a third independent one.

## 6. The one-round projection theorem

Let D replace an unordered triple of distinct perfect matchings on six occurrences by its three pairwise comparisons. Every such triple satisfies D²=D.

For a self-contained verification label the fifteen matchings by the nonzero four-bit words, written as integers 1 through 15 in this order.

    1  01 23 45       6  05 14 23      11  03 15 24
    2  01 24 35       7  04 15 23      12  02 15 34
    3  01 25 34       8  02 14 35      13  04 13 25
    4  02 13 45       9  05 13 24      14  03 14 25
    5  03 12 45      10  04 12 35      15  05 12 34

For distinct words x,y their comparison has label x XOR y. This finite identity is checked for all 105 pairs by [verify.py](verify.py) using alternating traversal in [core.py](core.py). Equal words are idempotent, so no zero word represents a matching. For a triple x,y,z the differences x+y,x+z,y+z over the binary field are distinct, nonzero and sum to zero. Comparing any two gives the third. This proves the projection identity.

There are 105/3=35 fixed triples, each the nonzero points of a two-dimensional binary subspace L. For a given L, its preimages are exactly the triples in a single coset of L: their differences span L, and conversely any three distinct points in such a coset have precisely those three differences. The zero coset contributes only its three nonzero members as one triple. Each of the three other cosets contributes four choices. Thus every image has 1+3·4=13 preimages. By Obelisk.recovery_iff_constant_on_fibres applied to D and the full input triple, exact reversal costs 13 labels, or four fixed bits.

There is an even stronger stationary obstruction for the displayed fresh-edge example. Its output is the set of all three matchings containing 25. The subgroup permuting the other four occurrences arbitrarily and interchanging 2 with 5 preserves this output. Its orbits on the 15 matchings have sizes 3 and 12 according to presence of 25. Any deterministic renaming-equivariant update required to return an unordered triple of distinct matchings on these same occurrences must return an invariant three-element subset. There is only one. **Even changing the update rule cannot move this state within that representation.** Additional memory, a different state space, or symmetry breaking changes the argument.

## 7. The stationary completion theorem

Return to the [last two probes](../Passage/Proof.md). There are two kinds of relation. Pairing u with v in the schedule is one. Whether those two addresses lie in the same hidden branch is another. The 4,095 old same-branch contacts permit a balanced split (height 13) and a singleton split (height 25). The completed schedule T is the same for both. The balanced split puts u,v together by evenness; the singleton split separates them. By Obelisk.recovery_iff_constant_on_fibres the schedule alone cannot recover the height. Exactly one saved bit suffices and is necessary. An aligned contact supplies that bit if the branch interface is accessible.

A closed description cannot consistently exclude T under §2. But the singleton {T} is itself a stationary realization of all those closure equations. It admits the same value at every index of any proposed history. The same is true of the entire set of matchings with all comparison tables supplied at once. Merely requiring K_uv as an update when invoked changes any avoiding input once and then fixes its output. There is no continuing passage from that rule.

The obligation obtained without a deadline is therefore an obligation of membership in a closed family. Nothing in these equations requires invocation, a readout event or elapsed time. A partial matching alone does not say it is a snapshot taken before completion. If the axiom refers only to perfect matchings, the partial matching cannot itself be a whole state satisfying the axiom. It can describe an incomplete view of an already complete state.

## Verification boundary

[Closure.lean](Closure.lean) proves the mirror insertion, preservation, finite closure theorem and idempotence from the two local comparison clauses and the stated matching hypotheses. It also proves the binary difference identity, stationary model construction and normalized label prices using the local Obelisk theorem. Derivation of the local clauses from alternating traversal, the orbit arguments, counting the concrete fibres, and identifying them with the Lean normal forms are written proofs. [Checks](checks.txt) include all matchings and target edges on even sizes 2 through 10, all 455 six-point triples and the coordinate table. The 8,192 figures use the general formula. The [viewer](index.html) is self-contained. Run sh check.sh, python3 verify.py and node test.js here. Lean uses 4.36.0 with one job and warnings treated as errors.
