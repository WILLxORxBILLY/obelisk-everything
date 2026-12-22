---
id: note-9a8d6668d7a0f0f123db4175e9a30c45
---
# Representational completeness

[Interactive atlas](atlas.html) · [General closure proofs](Classify.lean) · [Table proofs](Mask.lean) · [Sharp example](Example.lean) · [Lean replay](proof.log) · [Finite audit](audit.log)

## Answer

Every incomplete population closed on positive pairs has an internal signature. Pick any active charge a. Restrict each profile to the comparisons where a is silent. Some position remains individually recognizable. If the zero profile is present, these recognizable positions themselves form a population closed on positive pairs, with a positive triangle through each of them. Conversely even one active a with no recognizable position forces full representation.

This diagnostic is static. The restriction is a statement about relations. No system is instructed to erase information. The signature can exist consistently, so bare otherness does not force a first addition.

## 1 · Scope and normal form

Let B be any symmetric Boolean relation with false diagonal. Identify duplicate rows for the profile analysis. Symmetry makes the quotient well defined. Arbitrary nonempty fibres can be restored by copying the quotient comparisons. Results on identifying positions refer to distinct profiles. We cannot infer the number of copies.

Write r(x) for the row of x, S for the set of represented rows and V for its binary span inside the space of all Boolean functions on the original positions. Use only finite sums, even on infinite populations. This is a mathematical envelope, with no requirement that a row sum be represented. A positive third in this document means a representative of the entire disagreement profile of a positive pair, the Third.sum convention of the emergence study. The weaker test on common silent comparisons alone need not imply this outside the full space.

There is a canonical alternating nondegenerate pairing on V. Set

    <Σ r(x_i), Σ r(y_j)> = Σ_i Σ_j B(x_i,y_j)   modulo two.

Zero row sums pair to zero with each generator by evaluation and on the other side by symmetry. Thus the definition descends to profiles. The diagonal vanishes by cancellation of cross terms. A vector pairing to zero against every generator is zero as a function. In particular this reduction does not assume V is finite. A table isomorphism extends uniquely by linearity because vanishing of a row sum is detected on the original positions. Conversely a pairing isomorphism carrying S to S' restricts to a table isomorphism.

This gives a constructive classification at every rank.

1. Take a nondegenerate alternating binary space V and a spanning set S of profiles. Equivalently choose a basis inside the population and use its alternating Gram matrix. Infinite matrices here act on finitely supported combinations and must have trivial radical.
2. On V draw the unordered triples {x,y,x+y} for every pairing value 1. Keep precisely spanning populations meeting each triple in 0, 1 or 3 vertices. Remove the full set to list incomplete populations. In complement language, an absent set must never meet a triple exactly once. The zero vector can be independently present or absent.
3. Identify sets carried into each other by pairing-preserving linear bijections. Every such set gives a table by restriction. Its profiles are distinct by spanning and nondegeneracy. Every original table occurs by the construction above. This is a parametrization and exact recognition test, not a finite list of named families for unbounded rank.

For a basis-driven enumeration, join v to v+b when the basis element b sees v. A closed set must be a union of the resulting components and contain every basis element. For each pair of chosen components retain all components reached by adding positive pairs between or within them. All choices satisfying these implications are allowed. This reduces the classification to a set of binary implications on component choices. Different bases can describe the same population.

Full representation means S=V. For a nonempty S this is equivalent to representing the disagreement of every pair, including repeated inputs. In rank zero only the zero row is possible in a nonempty separated table. For the empty population pairwise conditions are vacuous and the span still contains zero.

## 2 · Exactly which additions force everything?

For an original set A (including any proposed additions), on the nonzero profiles draw edges

    v —— v+a      if a belongs to A and <v,a>=1.

Only original labels a are needed. For nonzero rank and a spanning population, the full closure is V exactly when zero belongs to A and this graph is connected. This is seedTest. For one proposed missing w take A=S∪{w}. Equivalently, contract the old components and add just the bridges from w. Two missing charges in one old component have identical closure when added separately. In particular:

* Every missing charge works exactly when S is maximal among proper closed subsets of V.
* A given charge works exactly when it belongs to no proper closed superset of S.
* No individual charge works when those proper supersets cover V. In finite rank it suffices to check maximal proper supersets.

The criterion concerns the original envelope. Enlarging the ambient space or changing comparisons is a different experiment.

Proof. The elementary label a acts by the involution T_a(v)=v+<v,a>a. The identity T_(T_r a)=T_r T_a T_r shows that the turn about a reached vertex can itself be traced using the original labels. Hence the union of components meeting the original population is already closed, and it is contained in every closed extension. If all nonzero profiles are reached, any two positively related vertices are connected via the turn about their sum. Any two nonzero profiles have a common positive neighbor by nondegeneracy and binary linearity. This proves connectivity. The converse follows from a single occupied nonzero vertex. Zero is isolated and never produced by a positive triple. See generatedLeast, orbitCriterion, zeroTest and seedTest.

## 3 · A classification using only the original comparisons

Theorems in Mask.lean import [Third.lean](../../continuation-readout/emergence/Third.lean). Assume separated profiles, positive-third closure and a charge a with some positive comparison. Denote the profile restricted to probes silent against a by Q_a(x).

Directly by Obelisk.recovery_iff_constant_on_fibres, asking whether a position is x fails to be recoverable exactly when x shares its restricted row with a different position. The earlier criticality theorem, itself proved by the same criterion, means any one restored positive column recovers all positions. Hence two different occupants of a common fibre must disagree at every hidden column. They differ by exactly r(a). Conversely any representative of r(a)+r(x) is the other occupant. Therefore:

    x is individually recoverable from Q_a  iff  r(a)+r(x) is absent.

This is fibre, with the negated target formulation. By the same Obelisk criterion exactRepair proves an added original column recovers identity exactly when a sees that column. Zero additional bits cannot recover all positions because every positive partner is ambiguous. A single such binary answer suffices. These are identification statements, not costs of creating new charges.

Why one a suffices. If no restricted row is unique, translation by r(a) carries all of S into S. Call such a translation a period. If b sees a, b is a period too. For a position x silent to b, first translate x by a. Now b sees it, so positive closure allows adding b. Translate by a again to obtain x+b. The positive case was available directly. Choose one such b. For any x silent to b, x+a sees b and is therefore a period. Combining the periods x+a and a gives x. Thus all represented profiles are periods, and the population is complete. No connectedness hypothesis is used. See transport, propagate and oneMask.

A sharper test with zero. Let G_a be the set of individually recoverable positions. All are silent against a. If x belongs to G_a, its row cannot agree with a on every retained column. For x=a the zero row supplies the missing partner, and for x different from a the agreement would supply a partner by criticality. Hence some b silent to a sees x. The triple x,b,x+b lies in G_a. Indeed if a+b were present, combining it with x+b would supply a+x. If a+x+b were present, combining it with b would supply a+x. Both are positive comparisons. This proves through and gapClosed. Thus the absence of even one fully identifiable positive triangle for a single active mask is equivalent to full representation (threshold). Here “absence” means there exists no such triangle. With zero absent the full space minus zero leaves only a individually identifiable, so the extra hypothesis is essential.

## 4 · Can the first missing profile be forced?

No. In the [eleven-position model](../SessionBridge/README.md) take the empty subset and ten two-element subsets of five marks, comparing by odd intersection. For a=12 the three identifiable positions are exactly 34,35,45 (sharpThree). They are the smallest possible obstruction with zero present. The missing rows for them are 1234,1235,1245. Nothing in the existing comparison relation requires any position to carry those rows. The 11-position table is a model of every stated positive closure condition and is already closed under all its own turns (trapped). Even all relabeling symmetries of the five marks preserve that population. They permute the five missing four-sets transitively. There is no invariant single choice among them.

If one missing profile is admitted in that model, the other four are forced. This is conditional membership in every closed extension containing it. Neither the graph nor the mask supplies an event, a temporal mechanism or an obligation to enlarge the population. Requiring all restricted rows ambiguous at an active charge is precisely equivalent to completeness under the stated hypotheses. Invoking it as a premise would assume the desired result in another form.

## 5 · Finite census

The atlas and table count separated populations including zero, up to isomorphism. Rank is the binary dimension of the row span. Remove zero to obtain the corresponding zero-absent classes. In each such class adding a single profile can complete V only when zero was the sole omission.

| Rank | Classes with zero | Incomplete | No single addition works | Some but not all work | Every missing profile works |
|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 0 | 0 | 0 | 0 |
| 4 | 3 | 2 | 0 | 0 | 2 |
| 6 | 7 | 6 | 1 | 2 | 3 |
| 8 | 15 | 14 | 0 | 9 | 5 |

| Rank | Present | Missing | Successful additions | Identifiable positions per active mask |
|---:|---:|---:|---:|---:|
| 2 | 4 | 0 | 0 | 0 |
| 4 | 7 | 9 | 9 | 3 |
| 4 | 11 | 5 | 5 | 3 |
| 4 | 16 | 0 | 0 | 0 |
| 6 | 10 | 54 | 0 | 6 |
| 6 | 14 | 50 | 30 | 6–10 |
| 6 | 19 | 45 | 45 | 3–15 |
| 6 | 22 | 42 | 35 | 10 |
| 6 | 29 | 35 | 35 | 15 |
| 6 | 37 | 27 | 27 | 15 |
| 6 | 64 | 0 | 0 | 0 |
| 8 | 13 | 243 | 81 | 9 |
| 8 | 17 | 239 | 45 | 9–13 |
| 8 | 21 | 235 | 100 | 13 |
| 8 | 22 | 234 | 135 | 6–18 |
| 8 | 25 | 231 | 63 | 13–21 |
| 8 | 26 | 230 | 225 | 10–18 |
| 8 | 31 | 225 | 225 | 15 |
| 8 | 32 | 224 | 84 | 18–28 |
| 8 | 37 | 219 | 126 | 21 |
| 8 | 40 | 216 | 108 | 18–36 |
| 8 | 46 | 210 | 210 | 28 |
| 8 | 67 | 189 | 189 | 3–63 |
| 8 | 121 | 135 | 135 | 63 |
| 8 | 137 | 119 | 119 | 63 |
| 8 | 256 | 0 | 0 | 0 |

## Reproduction and limits

Run bash verify.sh in this folder. It uses the local compiled Closure and SessionBridge dependencies, Lean 4.36.0 and -j1 -DwarningAsError=true. The Lean proofs cover the closure and path tests, the original-table recovery and propagation theorems and the sharp obstruction. The profile-space reduction and census exhaustiveness arguments are mathematical arguments here. The census counts are computational results, not formal enumeration theorems.

Run python3 -B census.py then python3 -B extend.py. The first enumerates nonsingular alternating Gram matrices through rank six up to basis permutations. For each it starts from the coordinate basis and recursively adds representatives of all remaining orbits and closes. Isomorphism testing maps a basis to independent population members preserving its Gram matrix and membership of every sum. A valid mapping extends linearly. The second enumeration works through rank eight in standard coordinates with adjacent bit pairs.

Why the second enumeration covers all cases. From a spanning population select a positive pair, then extend its nondegenerate span two dimensions at a time. The projected population spans the orthogonal complement, so two projections there must pair positively whenever that complement is nonzero. At the penultimate stage the intersection with the selected span is closed and spans it. Put that intersection in a previously enumerated form. The last two selected vectors are a symplectic basis of the complement plus two offsets in the old space. Enumerate all offsets modulo simultaneous old turns, which preserve the old population. Close and recursively add representatives of each still missing orbit. This reaches every superpopulation up to isomorphism. The two enumerations agree through rank six and share the isomorphism routine.

Run python3 -B audit.py for full mask and single-addition checks. It tests 1,098 active masks, 3,216 individual additions and uses native Obelisk Core on 2,248 recovery cases for one active masking charge per class. The requests and replies are in core.json. Run python3 -B view.py and node test.cjs to regenerate and exercise the offline vector atlas. The script tests all selectable charges and compares success flags to the computed census. The plotted coordinates encode bits and have no physical interpretation.
