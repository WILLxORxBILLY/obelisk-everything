# Where the next command comes from

**There are exactly six closed update laws under the four conditions below.** Each asks whether the current endpoint belongs to one of three quaternion subgroups and uses the answer to choose which participant to replace. Exchanging the two answers gives the other three laws. The updated pair generates the next write by the original field product.

[Main theorem](SourceResult.lean#L179) · [Independence of the four conditions](SourceResult.lean#L209) · [Autonomous cycles](SourceClass.lean#L92) · [Proof and computation transcript](verify.txt)

## What the device sees

Work inside the established regular sixteen-state return, with the three original marked writes on G = Q₈ × C₂. The current endpoint is g. The two distinct active participants have mixed label i in {A,B,C}. A strict handoff replaces one participant by that mixed result and leaves the other in place. The updated pair has a new mixed label j, which acts by left multiplication on g.

There are three possible live pairs over each endpoint in one preparation sector. The order of the participants reverses on every strict replacement, and the C₂ coordinate changes on every marked write. Their relative orientation is therefore fixed by the preparation. [begins and handoff](SourcePair.lean#L37) use one normalized orientation. Reversing the preparation complements the slot rule. The 48 states (g,i) describe one sector. No elapsed time, independent orientation register, future word or externally supplied sequence of commands enters the update. Iteration counts below only index compositions.

## Four conditions on an arbitrary function of the 48 states

1. **Strict replacement.** Each output is one of the two possible handoffs just described.
2. **Separation.** The three configurations above any fixed g give three distinct successor states.
3. **Closure.** There exists a family containing exactly two of the three configurations above every g, and the device maps that family into itself. Which configuration is excluded may vary with g.
4. **Participation.** Each of the two slots is replaced somewhere in the domain.

The last two are substantive operational restrictions. In particular closure allows **two different next writes at every endpoint** in the family by [ambiguous](SourceResult.lean#L18). There is no assumption that an endpoint predicts a write, no chosen graph, no assumption about an orbit's size and no memory optimization.

These conditions are jointly equivalent to the six laws. For a nonzero binary character φ of Q₈, the slot bit is the truth value of

    g = (q,a) ∈ Hφ    iff    a = φ(q)

or its complement. The three choices of φ are x, y and x + y modulo two in [QuaternionBoundaries](../../../core/ObeliskV6/Bridges/QuaternionBoundaries.lean). The zero character fails. No individual character or assignment of the two slot names is singled out.

### Why the classification works

At a fixed endpoint there are two ways to replace a slot at each of the three possible incoming labels. Distinct successors require a permutation with no fixed label. Only the two cyclic permutations remain. Thus [uniform](SourceResult.lean#L140) derives one slot choice per endpoint, even though the original device could inspect the whole live pair. [unique_rule](SourceResult.lean#L136) makes the rule unique for that device.

Every such update is reversible. The new label identifies the group multiplication to undo. With the earlier endpoint restored, its slot choice determines the earlier label. Consequently the excluded configuration at each endpoint is itself carried into the excluded family. [complement](SourceFamily.lean#L84) proves both directions. This explains precisely how much structure the two-alternative closure supplies.

On that excluded family, assigning the outgoing labels gives a permutation of the sixteen endpoints, with no adjacent repeated label. The eight endpoints of each C₂ value must map bijectively to the other eight. [The kernel search](SourceCensus.lean#L31) constructs 33 injective assignments on each half, then checks all 1,089 combinations. [Completeness](SourceFamily.lean#L13) and [reconstruction](SourceFamily.lean#L120) prove that every possible device is covered. The resulting rules are the six above and the two constant choices. Participation eliminates the constants.

[each_needed](SourceResult.lean#L209) gives four countermodels. Allow a pause at the identity, merge two incoming labels, use the full-grid coincidence rule, or always replace the same slot. In that order each device violates exactly its corresponding condition. These are independence claims within this domain.

## A second characterization by a single run

From one prepared mixed pair, ask whether the run visits every persistent endpoint and two visits to the same endpoint always give the same next write. [equivalence](SourceResult.lean#L35) proves that such a preparation exists exactly for the six laws. It need not work from every start. In fact [no_universal_start](SourceResult.lean#L75) rules that out.

The two-alternative family and this particular run need not be the same set. Prediction is forced on a suitable run even though the larger family leaves every next write ambiguous. This distinction prevents using the desired prediction property as a premise of the four-condition theorem.

The second proof is independent of the 33 by 33 search. [The period proof](SourcePeriod.lean#L80) deduces a first return at sixteen from coverage and prediction. [The branch search](SourceSearch.lean#L30) tries both replacements, discards repeated endpoints and checks for return of the full live state. Exactly four tours survive for each normalized start. [The classification](SourceClass.lean#L92) converts their slot traces into whole rules because every endpoint was visited. Even if only a stream of strict transitions is given, [origin](SourceOrigin.lean#L71) recovers a graph rule when the stream returns once to its initial live state, covers all endpoints and predicts its next label from the endpoint.

For example, start with label A and use the second nontrivial character with no complement. The incoming labels read ABAC four times. The slots used next read 0011 four times. The accumulated group endpoint returns after sixteen writes. The example is generated by testing the endpoint at each step.

## What the two fields determine

On a successful run, the two current depths in a faithful chart suffice to generate the next command and their own successor by [autonomous](SourceResult.lean#L83). Neither individual depth suffices by [needs_both](SourceChart.lean#L82). Even fixing one entire quaternion transport leaves two possibilities, and the next emitted write distinguishes them by [neither](SourcePhase.lean#L72).

There is a further choice one can impose on the connection to the invariants. Allow the slot decision to read **only whether the two setpoints coincide**. The two constant Boolean maps are included. With coincidence at the identity, [alignment](SourceChart.lean#L22) proves that a successful rule exists exactly when coincidence itself is one of the three nontrivial graphs. With the prior candidate assumptions this means two independent coincidence directions and exclusion of the zero-character graph. Equivalently, the chart has a missing cross pair and is outside that graph. [consequence](SourceResult.lean#L98) and [realizations](SourceResult.lean#L107) link the criterion to the earlier boundary analysis and instantiate all ten choices on one machine.

The six-rule classification uses the regular return. The comparison-only restriction connects it to a particular depth chart. A controller allowed to inspect both numerical depths can compute another graph test even in a full grid. The earlier conditional C76 result still uses the bulk trivializations, odd central decoration, reusable machine and compatible faithful chart with order response. The autonomous calculation does not derive these hypotheses from two fields alone.

## Controls and duplication

| What the update may use | Exact result |
| --- | --- |
| One fixed slot | An eight-state run predicts locally and misses half the endpoints. |
| Any slot bit separately computable from both raw transports on all histories | At most fourteen endpoints. The bound is attained. |
| Just the first quaternion transport | A thirty-step example covers all endpoints. At steps 0 and 18 the same endpoint emits C and A. |
| Coincidence on the A-even full grid | A forty-step example covers all endpoints. At steps 0 and 26 the same endpoint emits B and A. |
| A successful graph rule | The endpoint determines the next write on the chosen run. Four states are necessary and sufficient for its entire future command sequence. |

The [common-information bound](SourceRivals.lean#L43) uses the existing raw-transport quotients. The [single-arm control](SourceRivals.lean#L86) and [grid collision](SourceRivals.lean#L68) explain why mere exploration cannot select the six laws. The step numbers refer to the first mixed write as step zero.

The [future command quotient](SourcePhase.lean#L46) has four classes, determined exactly by the next two commands or by the slot bit together with the endpoint's C₂ coordinate. [four](SourceCopies.lean#L65) gives the attainable autonomous memory bound. If an individual device must also report its own transport, the sharp bound rises to sixteen. Its transport plus the C₂ bit suffice by [local_copies](SourceCopies.lean#L100). Each copy can advance from its own stored value. The reciprocal dependence of the two current readings therefore does not imply physical transmission between private implementations.

More generally, [duplicate](SourceCopies.lean#L13) proves that pulling both a reading and its target back along a surjection preserves every recovery decision. [synchronized](SourceCopies.lean#L30) realizes the two outputs of any deterministic closed system using identical initial states and separate updates. This obstruction persists when commands are generated internally. Tests that only observe the same projected behavior cannot determine how many physical instances carry it.

## Reproduction

Use the [pinned Obelisk binary](References.md#replay) and this checkout's compiled core.

```sh
python3 -B research/v7/topological-twist/source.py
bash research/v7/topological-twist/replay.sh
```

[Python](source.py) follows all 65,536 binary rules from all three normalized starts to exact return. It independently enumerates the permutation pairs, checks the 24 preserved families and uses the original rational charts in both transport orders. There are twelve successful rule and start pairs. The frozen binary checks 288 recovery, minimum-probe and future-memory problems with [15 receipt hashes](source-receipts.json). These checks include duplicated preparations with a changing or constant copy tag. Python verifies each reported partition and every minimum probe set against direct enumeration. The standalone Lean proofs and the finite cross-checks live outside the live guard registry.
