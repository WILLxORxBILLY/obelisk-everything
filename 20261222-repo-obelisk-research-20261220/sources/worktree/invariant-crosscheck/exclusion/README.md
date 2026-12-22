# Does exclusion force implication?

[Interactive vector diagram](index.html) · [Incidence](Incidence.lean) · [Boundary](Boundary.lean) · [Optional interpretation](Audit.lean) · [Verification](check.log)

The [previous result](../common/README.md) started from a relation of permitted combinations. It quantified over predicates on two domains and checked which implications held on every permitted pair. Its reconstruction theorem is correct under those inputs. It cannot establish that exclusion itself supplies those predicates or a space of combinations.

Here the main input is only a type of positions, a type of explicit two-ended records and two endpoint maps. The maps list the ends. Their order has no significance in the incidence test. Distinct records may have the same ends. Where specified, no record joins a position to itself. This is one precise reading of a symmetric exclusion. An isolated absence without even identifiable ends supplies less structure. In particular this does not turn every positive comparison in otherness into a prohibition, or turn an omitted entry into a permission.

No object in the input stands for a proposition, truth value, possible world, combination of alternatives or inference rule. The proofs use mathematics, including equality and quantification, outside the structure. A literal derivation without any inference even in the proof would be incoherent. Theorems below concern what the structure determines. No statement infers that it performs reasoning.

## The Interchange Theorem

One record with two distinct ends admits an exchange preserving incidence. Any directed relation selected invariantly must give the same result in both directions between them. This precludes a preferred direction. It leaves both directions or neither available. [symmetry and noDirection](Boundary.lean)

## The Exclusion Order Theorem

Compare positions by containment of their recorded neighborhoods. Write x ≤ y when every recorded neighbor of x is also a recorded neighbor of y. This structural preorder is reflexive and transitive by incidence alone. It is a comparison about the records. Which comparisons to ask is not prescribed by the records.

Suppose one asks for substitutions that include leaving every position unchanged and that retain each exclusion when its ends are substituted independently. Then ≤ is the greatest such relation. One end can be left alone, proving necessity of inclusion. Inclusion at the first end and then the second proves sufficiency. The identity relation also works. Neither the demand to preserve exclusions nor the choice of the greatest rule is forced. The two ends of an exclusion are incomparable, and they lack even a common upper bound, since that would require a self-exclusion. [largest and conflict](Incidence.lean#L32)

## The Four Positions Theorem

On the path A–B–C–D the recorded neighbors of A are strictly contained in those of C. Four positions are minimal if the smaller neighborhood is nonempty. A common neighbor and one extra neighbor at C must be distinct from both A and C since the latter two cannot be linked. An isolated position would allow strict containment already on three positions. [four and sharp](Boundary.lean)

## The One Record Theorem

For distinct x,y add a fresh position and just one record joining it to x. Every incidence and nonincidence among old positions stays fixed. The neighborhood of x is now outside that of y. Thus among reflexive substitution rules preserving exclusions, only identity survives a requirement that every earlier judgment remain valid under all such enlargements. This is a comparison of static structures, never a claim that enlargements happen or should be allowed. [old, fragility and rigidity](Incidence.lean#L71)

## The Preorder Theorem

Every preorder P occurs as the inclusion pattern on one part of a symmetric exclusion structure. Use two disjoint copies of its positions. Put a record between left x and right t for each t P x. Then the neighbors of left x are precisely its predecessors. Transitivity and reflexivity give inclusion iff x P y. This supplies examples for the range of the test. P is input to the examples only. [induced](Incidence.lean#L137)

## The Exact Consequence Theorem

Only [Audit.lean](Audit.lean) adds meaning to exclusion. Give each position an evidence type and each record a prohibition against evidence for both ends. Across all such interpretations, evidence for x forces evidence for y exactly when x=y. Giving evidence to x alone refutes every other positive consequence. Evidence for x rules out evidence for y exactly when an explicit record joins them. If no such record exists, giving evidence only to those two positions is consistent with every recorded prohibition. This does not claim they actually coexist.

The two readings “x rules out y” and “y rules out x” are interchangeable descriptions once denial is available. No new positive conclusion is produced. In particular “not y” is not an independently supplied position. One could name a complement or impose an exhaustive choice, but that adds structure.

## Verification

Run `sh replay.sh` for the three local Lean modules. The script uses Lean 4.36.0, one job and warnings as errors. No imports from the optional audit enter the structural proofs. No collision or minimum repair problem is posed. The four-position minimum is a cardinality bound on incidence structures. Run `node test.cjs` for all four vector diagram cases and coordinate sanity in a simulated document. Actual browser rendering was not tested.
