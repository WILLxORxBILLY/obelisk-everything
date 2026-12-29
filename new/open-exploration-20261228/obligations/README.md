# Which distinctions must survive?

**No universal choice of what to retain follows from comparison and preservation alone.** There can still be differences that every functioning record must retain. These two statements hold together in the same nine-state system below.

**[Can a distinction disappear forever?](Recurrence.md)** Every finite sequence of actions can recur on histories with opposite outcomes for every distinguishable pair of continuations. [Lean revival test](Recurrence.lean)

**[Same display and actions, incompatible futures](Survival.md)** A set of named tests can stay distinct forever exactly when their probes fail to span the whole space. [Lean thresholds](Survival.lean) · [Native check](Choice.obl)

**[Classification for all fixed turn networks](Components.md)** Every reusable record on one orbit keeps a set of whole components. Across orbits, minimizing live storage becomes a weighted covering problem. [Lean](Components.lean)

## What "must" means here

For any class of admissible records R on cases X, two cases are **forced apart** when every R gives them different values. A **mandatory report** is a function q of the cases that can be decoded from every R. Each record may have its own decoder. A **coarsest record** would itself be admissible and decodable from all the rest. These are three separate questions.

D4 and F15 give the exact answer for a supplied q. Every pair with different q values must stay distinct. For a family of reports, use the tuple. To find what is decodable from *every* admissible record, join two cases when **some** admissible record merges them. The connected components give the finest common report. Indeed each such report is constant along every edge and hence every path. Conversely no record can confuse different components. The component report itself need not be an admissible record.

The register at d92abba426b55635cc47e15e88d22c280556e9bf puts required outcomes in [F12](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md) and distinguishes the required equivalences in [F14](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F14/text.md). The reference evaluator has explicit trace and reproducibility duties in F13–14. Given a view and continuations, F21–22 determine the unique minimal predictive partition. None of this elects a universal target q for every operating expression.

We can ask a harder question without a designated report. Take the [archived free-turn task](../../../3-studies/otherness/gamma-necessity-01a2913b/Free.md). Fix a turn-closed set of preparations, their comparison bits and every named F18 turn. Require both

* **Reuse.** The present record and requested actor determine the next record, with no hidden lookup of the preparation.
* **Liveness.** At each preparation at least one named turn changes the record.

These are operational hypotheses. They do not require selection of a particular actor or that a step actually occurs. Forcing a particular comparison even here would be stronger than simply asking for it as an output.

## Two incomparable minimum records with no arbitrary labels

Take two independent binary planes. On the first offer actors a,b with B(a,b)=1. On the second offer c,d,e=c+d with B(c,d)=1. All cross-plane pairs are silent. Start with any nonzero point on each plane. This gives nine states in one orbit. On its own plane each actor fixes one point and exchanges the other two. All five requests remain available.

The record of the first point alone updates itself under every request and can always change. The record of the second point alone does too. Both partitions respect **every relabeling of the comparison graph**. One component is a single edge and the other a triangle. No symmetry exchanges them. The two records retain incomparable distinctions while the expression, allowed requests, cost in record values and operating requirement are all held fixed.

Here is a direct completeness proof. If a reusable record merges two points with different first coordinates, apply an actor fixing one first coordinate but moving the other. There is such an actor since only one of the three points lacks a named actor. The changed point and its successor must now agree in record, with the second coordinate unchanged. Independent permutations generated on each plane transport this merger to every pair agreeing in the second coordinate. So the first point is wholly forgotten. Likewise for the second point. Forgetting both makes the record constant. This argument uses all possible encodings, including nonlinear ones.

Thus exactly three live partitions work, the two projections and the full pair. Each projection has three values. Even minimizing storage leaves two choices. Requiring symmetry of the partition, reuse, liveness and minimum size together still fails to choose one.

**What is forced?** A pair must remain distinct iff it differs on both planes. There are 18 such unordered pairs out of 36. Yet every mandatory report is constant. For example (a,c) and (a,d) can merge in one record, and (a,d) and (b,d) in another. The endpoints can never merge in a live record. All points are connected by such two-edge paths. The compulsory pairwise differences therefore do not even form the separation relation of a single partition. There is no coarsest live record.

For comparison, taking a particular view as given restores uniqueness. Among the 512 Boolean views of these nine states, 2 have a one-state F22 quotient, 12 a three-state quotient and 498 a nine-state quotient. The latter views detect some dependence on both planes in their futures.

## Checks

From here, export B as in [REPLAY](../REPLAY.md) using the consolidated v8 stand-in. Python 3.12.14. Both commands exited 0.

```sh
python3 -B Records.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
```

[Records.py](Records.py) enumerates all 21,147 partitions, verifies closure and liveness, checks the universal pair test and all Boolean reports, and refines each view by all successors to stability. [Two.obl](Two.obl) constructs the nine cases from z=a+c and computes actual turns for both records. All 16 native judgments in this file passed. Each reversal failed individually. The two failures of mutual recovery have row witnesses (0,1) and (0,3).

## Full replay

With Lean 4.36.0 on PATH, L an absolute path to Lean 4.15.0, and B exported as above, run `sh replay.sh`. This checks both original dependencies in isolation, the new proofs, enumeration and both native programs. Local exit 0 with [output](replay.log). The 24 native judgments use the stand-in dependency, and every single reversal was rejected.
