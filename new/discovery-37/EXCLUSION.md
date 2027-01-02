# Thirty-eight fixed coefficient readings are necessary and sufficient

[Force at the source](PENCIL.md) · [Earlier 36 exclusion](../discovery-recursion/FIXED.md) · [All decisions](exclude.py) · [Transcript](exclude.log) · [Counterexamples](pairs.bin) · [38 witness](../discovery-recursion/state/panel.log)

**Theorem.** On the pinned 4,320-state bank the optimum is 38 even if every singular location is allowed. The optimum remains 38 under the three-turn location limit. The cost unit is one exact scalar coefficient of a stable state in the specified reference. The list is fixed before any reading. Allow arbitrary decoding.

## Remove a supplied center and a supplied ordering

The [pencil lemma](PENCIL.md) forces a point x. Each support through x has five selections and every other one has a basis of four. No ordered coordinates or choice of center are required in the premise.

Take any support G through x. Its five selected vectors have rank four and exactly one nonempty dependence D. Necessarily x lies in the span of D. Otherwise there is a hyperplane of G containing D and avoiding x. Its other maximal singular extension is tight, so contains a dependence among four required independent readings, impossible. If x is selected, it must then belong to D. Indeed if it were outside D it would be independent of the other four by uniqueness of the dependence. Removing x now leaves a basis everywhere. This contradicts the [36-exclusion](../discovery-recursion/obstruction.py), replayed in [center.log](center.log).

Suppose x is absent. Since D sums to zero, x can be written using at most half its members by taking complements. It cannot be a singleton. Thus it is the sum of a pair and D has size four or five. Project G modulo x.

* A four-circuit consists of two pairs summing to x. The fifth point lies outside their span. This gives two doubled points and a singleton off their line, with 21·4 = 84 possibilities.
* A five-circuit has one such pair and the other three points sum to x. They project to three distinct collinear points, with the doubled point off their line, giving 7·4 = 28 possibilities. A second pair would already give a four-circuit.

Thus the unknown panel inside the perpendicular of x projects to multiplicities 0,1,2 on 35 points. The 30 quotient planes each have one of these 112 patterns. No other pattern can preserve the answer.

## Exhaustion and the symmetries it uses

For this lower bound use all axes. Orthogonal changes of coordinates preserve the spanning test. They need not preserve the shortest access depth. One may carry a singular point and a maximal singular space through it to any such flag by extending adapted ordered bases to hyperbolic bases. Arbitrary changes of basis of the quotient plane are realized, so within each type we fix one of the patterns on the first plane. The line and external point in the second type, and the independent triple with distinguished singleton in the first, are each transitive.

[Enumeration](exclude.py) glues the other 29 plane patterns by equality on their common points. It branches on every remaining option of a plane with the fewest possibilities. The two seeds give 72 and 56 complete assignments, respectively. Each assignment has total multiplicity 25 since each point occurs in six planes. There are 12 readings still to place among the 64 points outside the perpendicular.

At a doubled point both lifts must be selected. For singleton points choose representatives freely modulo a linear functional. Indeed write the ambient space as a hyperbolic pair x,z and its complement W. For any t in W the map fixing x and sending

    w ↦ w + B(t,w)x       for w in W
    z ↦ z + t + q(t)x

preserves the quadratic form by direct substitution. On the quotient these flips realize every linear functional by nondegeneracy. Set the lift choices on a basis of the singleton span to the lower-numbered representatives and exhaust every dependent choice. This may also permute the exterior points, all of which are available. The search tries 2,752 lifted assignments.

Reject dependent selected intersections on any tight support. For each of the 240 tight supports, its eight exterior positions must supply exactly four minus its current hit count. Select one residual equation and enumerate every subset of its remaining positions of the required size. Subtract the assigned counts from all equations and delete those positions. Reject negative requirements or demands larger than the remaining set. Each branch fixes at least one new position and every exterior point occurs. This enumeration cannot lose a solution. Counts alone leave **4,832** distinct normalized panels. They are search leaves, with no assertion of inequivalence.

| Supports failing to span | Panels |
|---:|---:|
| 34 | 864 |
| 40 | 1,728 |
| 44 | 1,344 |
| 54 | 896 |

Every row fails. [pairs.bin](pairs.bin) is sorted records of 41 bytes each. The first 37 bytes name the selected axes. Two big-endian 16-bit state indices follow, numbered from zero in the pinned native file. Their selected readings agree and their identities differ. This refutes force even with arbitrary postprocessing. The initial incidence-only trial had returned a false positive, which is why the actual fibre control is essential.

There is a 38-reading panel within three turns in the [original receipt](../discovery-recursion/state/Fixed.receipt.json). This proves both optima. Only the fixed-query decision is settled here. A batching time, the cost of installing axes, obtaining exact coefficients, selecting a demand and discovery work are separate. The proof combines ordinary finite polar geometry, linear algebra and constraint enumeration with the original record test. Its enumeration is finite executable evidence.
