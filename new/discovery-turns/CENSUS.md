# Every 38-panel belongs to one orbit

[Original record test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0915b42525b9813d12ab2dc58effe1f08fc95a93/algorithm-20261223/ALGORITHM.md#L34-L60) · [38 minimum](../discovery-37/README.md) · [Counting check](count.py) · [Totals](count.log)

The **5,806,080** panels counted here exhaust the unrestricted problem. They equal the size of the [native-turn orbit](ORBIT.md). Consequently the orbit minimum **55** is global. Only six panels attain it, all at depth at most three per location.

## 1. Force a tight reference point

Use the 135 singular nonzero grades of the case-derived split binary quadratic space. Write P for a successful 38-subset and p(v) for its indicator. The 270 supports G are the maximal singular four-spaces, here listed without zero. The selected points on each G must span G. Otherwise a sign character trivial on the selected span changes the required identity without changing the record. Conversely, the span of the hits determines G and their values determine its signs. See the [bank checks](../discovery-37/bank.py).

Let e(G)=|G ∩ P|−4. These are nonnegative integers totaling 60 because each point occurs 30 times. A tight G has e=0 and its selected points form a basis. There are at least 210 tight supports. By the [previous neighbor count](../discovery-37/PENCIL.md) the 15 neighbors of G across its seven-point hyperplanes have total excess 6e(G)+2. On a tight G choose x outside the one or two hyperplanes carrying the excess. This is possible since one or two nonzero binary functionals can simultaneously take value one.

Then **every support through x is tight**. For any x in G the sum of excesses through x is six times the sum on neighbors of G containing x, minus 12e(G). To see this, compare coefficients of any point y. Through x there are 30 occurrences for x itself, six for any other perpendicular point and zero otherwise. On the seven neighbors containing x the corresponding counts are seven for x, three for y in G other than x, one for an external perpendicular point and zero otherwise. Constants agree as well. [flags.py](flags.py) checks these identities at the chosen reference point. Transport to all points uses the eight native turns.

## 2. The two extra incidences per quotient plane

Fix such an x. Call the 71 points in its perpendicular internal, the other 64 exterior. For each of the 30 supports G through x, its eight neighbors avoiding x partition the exterior into octets. These neighbors meet G in the eight hyperplanes avoiding x. The 30 sets of eight account for all remaining 240 supports exactly once, since adding x to the perpendicular section of such a support recovers its G. Each octet partition carries exactly two excess units. Think of placing two tokens, possibly together, in the eight octets.

Each plane in the quotient by x has seven points represented by pairs {v,v+x} of internal points. In every octet partition each octet's support contains precisely one of these two lifts for each of the seven points. The number of excess tokens on the side containing v must agree across all planes using this pair. In fact summing e over the four neighbors containing v gives

    |P ∩ exterior ∩ v-perp| + 2(p(v)−p(v+x)) − 8 − 2p(x).

Each selected exterior point contributes once if perpendicular to v. In G the contributions are four for v, zero for x or v+x and two for each other point. This gives the formula by tightness. The right side has no remaining dependence on G.

[excess.py](excess.py) tries all 36 unordered placements with repetition in each partition. Encode the seven side counts by a one-hot mask per coordinate. They distinguish all 36 placements locally. Join compatible masks by testing all options on a plane and discarding only mismatches. The complete collection contains exactly **2,080** side-count vectors. Independently placing two actual exterior points a,b with repetition and counting each against all 35 represented directions by perpendicularity gives exactly this same set, with no duplicates. Hence throughout the bank

    e(H) = [a in H] + [b in H].

Both exterior points are initially unknown. This finite lemma imposes no bound on the allowed access depth and no initial geometry for the selected readings.

## 3. Enumerate internal choices before exterior choices

The center is fixed to grade 6 by transitivity. [local.py](local.py) constructs transport to every grade in the singular orbit and 93 stabilizer permutations by traversing a native turn and returning to the start. They act on pairs modulo x. We need no assumption that these generate the entire stabilizer.

On each G enumerate all four-subsets that form a basis and agree with the choice to include or omit x. Project to the seven pairs with multiplicities. Join by agreement on common pairs. When x is selected there are 28 patterns per plane and 672 consistent projections in one orbit. When omitted there are 119 patterns per plane and 75,880 consistent projections in 17 orbits. [Log](local.log).

[lifts.py](lifts.py) recovers actual points above each projection representative. Doubled lifts and x are fixed. For singly occupied pairs choose the lower-numbered lift on a basis of their span in the quotient. Exhaust all other lift bits. This is valid by the [linear flip isometry](../discovery-37/EXCLUSION.md), which changes lift by any linear functional on the quotient and permutes the exterior. Each normalized choice represents exactly two to the dimension of that span many lift choices. For four singles on one plane, the projected rank is three, so there is one relation. Toggling a lift on that relation changes its sum by x. Require the sum to be x. With x or a double present the spanning test is unchanged by lifts. Recheck all 30 bases. This leaves 512 normalized internal panels with x and 37 without. Their normalization weights are projection orbit size times lift multiplicity.

## 4. Exhaust exterior readings and restore multiplicities

[prepare.py](prepare.py) serializes the 549 panels. For each, [extend.cpp](extend.cpp) tabulates all subsets of each exterior octet that complete the corresponding support to rank four with excess zero, one or two. Run all 2,080 possible excess pairs. Each branch intersects the available lists with the assigned readings. If every option agrees on a selection or omission, propagate it. An empty list or an impossible remaining cardinality refutes the branch. On a stall split either way on one unsettled bit. Skipping a currently untouched non-singleton list until a later pass only delays propagation. No cost or supplied witness enters these tests.

[10,049,178 search nodes](search.log) give [17 normalized completions](completions.txt). The first four integers are internal index, multiplicity and the two excess centers. All 17 have a=b. [Direct verification](count.py) recomputes every full record and every span. Weights restore 344,064 panels containing the reference point and 2,408,448 omitting it. Every change of projection or lift transports the whole exterior completion set bijectively. Different lifted interiors cannot overlap. There is no further stabilizer divisor because every exterior completion of the chosen representative was enumerated.

For the double pencil through a, exactly 64 points have only tight supports through them, namely the points nonperpendicular to a. Of these eight are selected and 56 omitted. Each of the 135 possible reference points has the same count by transitivity. Double-count pairs of a panel and a tight reference point to obtain

    135 × (344064 + 2408448) / 64 = 5806080.

Counting just selected tight reference points gives the same result. Finally compare with the distinct visited keys in the orbit search. This establishes completeness before using the shortest-path price, which is not invariant under these permutations.
