# What can erasure force?

Two histories can have every possible continuation in common and still give different probabilities for the very next change. If even a redistribution of their weights cannot affect any later prediction, the two conditional laws must agree. **The split of the incoming mass remains free.** In particular, equality of the two incoming weights cannot be read from the surviving record.

[Lean proof](Probe.lean) · [Axiom audit](probe.log) · [Exact arithmetic checks](arithmetic.log) · [Replay](replay.sh)

## Which distinctions enter the proof?

We keep the [three-position exchange](../actual/Native.lean) and the [earlier reduction to possible future changes](../future/Futures.lean). A path P permits an unchanged contact 0 and a change 1 to a triangle T. T permits only 1, returning to P. A contact is counted even when unchanged. No position name, move multiplicity or persistent handle is reported. Starting at P, both A = 00 and B = 11 end at P, C = 01 ends at T, and D = 10 is illegal. The two-event cut specifies the question. It does not designate a first event of the universe.

These moves, a current path, and this choice of observations are supplied. They give the proposed derivation more information than the fact that alternatives differ. No probability or scheduler enters the possible-word test. In `guarded` and `merge`, ObeliskSearch.memory_iff with one singleton edge per suffix shows the same record of successes under all probe additions. Every common further word v leaves the continuation languages of Av and Bv equal. A recursive algorithm using only this record receives identical inputs.

For the numerical question, grant *candidate* laws u on finite words. Each starts with mass one, splits each mass into the two child masses, assigns zero to illegal words, and gives every legal word positive mass. This is the [earlier Law and faithful convention](../future/Weights.lean). We can compare the predictions of two such laws without assuming the system sees probabilities, chooses probes or makes fresh preparations. All numerical statements concern these laws. A relational distinction by itself supplies none of the numerical premises.

## The weakest failure occurs at the next event

Let R(p) give probability p to a change at P and one to a change at T. Take a single law

    u(h) = t R(p)(h) + (1−t) R(q)(h).

The mixture weights entire histories. Redrawing p or q at each step would give a different law. For all interior p, q, t this law has exactly the required support. It can depend on the past, so it is a test of whether support alone forbids that dependence. Lean proves the identity

    u(A) u(B1) − u(A1) u(B) = t(1−t)(p−q)²(1−pq).

For distinct components this is positive. Dividing by u(A)u(B) gives the difference in the next-change probabilities. Thus the entire conditional laws agree exactly when p = q within this family. See `blendLaw`, `determinant` and `blendShared`.

Take p = 1/4, q = 3/4, t = 1/2. The following three full laws have the same pooled record at **every finite depth**. The last two are derived from the first by the construction below. Each gives 3/16 to 01 and zero to 10.

| Law | u(00) | u(11) | Change given 00 | Change given 11 |
| --- | ---: | ---: | ---: | ---: |
| Mixture | 5/16 | 1/2 | 3/10 | 5/8 |
| Equal split | 13/32 | 13/32 | 1/2 | 1/2 |
| One-third split | 13/48 | 13/24 | 1/2 | 1/2 |

See `differentPredictions` and `concrete`. The fraction 1/3 is the share of the *returns* to P. Even retaining the first row's exact four past masses along with the pooled future cannot establish sharing. Use the same construction with share 5/13. The two marginals stay fixed and the association between the past and future vanishes (`sameMarginals`).

## A sufficient premise that does not specify a continuation kernel

For each legal intervening word w, let a(w) and b(w) be the conditional next-change probabilities after Aw and Bw. Keep those responses fixed. Compare two distinct hypothetical local proportions x and y of the A-origin branch at that point. The difference in the predicted next change is

    [x a(w) + (1−x)b(w)] − [y a(w) + (1−y)b(w)] = (x−y)(a(w)−b(w)).

If that difference always vanishes, then a(w) = b(w) for every w. The zero-bit probabilities follow by subtraction. Induction on a suffix, treating illegal words separately, gives equality of the full conditional laws. Conversely, shared conditional laws imply the local invariance. See `invisibleIff`, `recursiveTest` and `localInvariance`.

This comparison uses the linear addition of disjoint masses and fixes branch responses while varying proportions. It is a counterfactual test of numerical consequences. Agreement of possible words alone cannot establish its premise. There is no operation here for the system to perform the variations physically.

## All possible pasts for any fixed future record

For any candidate u retain the joint mass of each current state and every future suffix w, including the empty word ε.

    M(w) = u(00w) + u(11w)
    N(w) = u(01w)

Suppose another law v has that record and agrees conditionally after 00 and 11. Writing K for the common response gives M(w) = M(ε)K(w). Hence **K(w) = M(w)/M(ε)**. This response is derived from the record. No choice of a tail kernel is needed. Let x = v(00)/M(ε). Necessarily

    v(00w) = x M(w)           v(11w) = (1−x) M(w)
    v(01w) = N(w)             v(10w) = 0.

Conversely, take any 0 < x < 1. These formulas define all the subtrees. Set v(0) = x M(ε) + N(ε), v(1) = (1−x) M(ε), and v(ε) = 1. Every split is coherent and support is preserved. Lean proves necessity, sufficiency and uniqueness of x in `classification`. The original input u can have arbitrary history dependence. The resulting laws may distinguish the first two events from later ones.

Even augmenting the record by **both** exact conditional functions gives the same answer for every x (`readFormula`). Any prediction that factors through the specified record therefore agrees. Named operations, hidden correlations or additional interventions outside that record require their own analysis.

## Symmetry, recovery and the scope of the conclusion

* Before erasure there is no injective map of legal prefixes preserving children and sending 00 to 11. It would send 0 to 1 and force two legal children into a single one (`noTreeSwap`).
* After erasure exchanging the two branch labels sends x to 1−x and preserves the entire record. Requiring the *lifted law itself* to be fixed selects exactly x = 1/2 (`flipCriterion`). Invariance of a record under exchange does not imply this extra requirement on a law representing it.
* If one additionally allows arbitrary silent refinements, even a selector that commutes with every merge is impossible. Three copies of weights a, b, c would require the same binary share x for each singleton and for the pair a+b. This contradicts normalization (`noAnonymousRefinement`). This is a separate test of a proposed selector. The graph has no assumed copying operation.
* Under the stronger condition that **all** prefixes with the same possible futures share conditional predictions, the earlier `freeParameter` theorem applies. The numerical record now gives p = M(1)/M(ε), recovering the whole R(p) (`stableDecode`, `stableRecovery`). Thus the continuum of indistinguishable lifts above concerns general laws. Even the stronger condition allows R(1/2), with weights 1/4 and 1/2 and identical conditional futures. For every w, R(1/2)(11w) = 2 R(1/2)(00w) (`homogeneous`). Equality would further require (1−p)² = p, selecting (3−√5)/2.

Every recovery claim below uses Obelisk.recovery_iff_constant_on_fibres directly. The supplemental information is a mathematical lower bound, with a decoder. Its presence in the system is never assumed.

| Inputs and record | Target | Exact repair |
| --- | --- | --- |
| 00 and 11 under the mixture, possible suffixes | Entire conditional law | Separate the two branches. One bit attains this on the pair (`supportRepair`). |
| Mixture and its 5/13 lift, past masses plus pooled record | Whether the branches share a law | Separate those two models. One bit suffices on this pair (`sharingRepair`). |
| Every x for a fixed record, even with both conditional laws | Whether past weights agree | The tag at 1/2 must differ from every other tag. One bit suffices (`equalityRepair`). |
| Same family | Exact past weight of 00 | The tag must be injective in x. Store the real share and multiply by M(ε) (`weightRepair`). |

The missing distinction is the allocation of the pooled mass. Under a criterion of physical meaning tied exclusively to surviving consequences, only the pooled mass has such meaning here. Declaring the separate historical weights physically redundant still leaves the arithmetic of their representatives undetermined.

## Verification

Run `bash replay.sh` here. The script uses the read-only v7 cache, local copies of prior Lean objects rebuilt one file at a time, and Lean 4.36.0 with `-j1 -DwarningAsError=true`. It replays the earlier matching and support checks, the erased and physical studies and the saved memory versus action fixture. It compares the four prior study logs to their preserved outputs and audits the axioms of every new theorem. The independent [rational check](check.py) is finite. The Lean statements quantify over all finite suffixes.

[Canon query receipts](canon.log) cover the continuation and probability terms. The closed probability matches concern a commutator invariant and a six-site leakage construction. Neither supplies a law here. The first has a [replay](action.log). The second lists no executable fixture. [Local session screening](sessions.log) covered plain and compressed files, searching event messages for targeted phrases. It produced no extra matches. The evidence for the previous derivation comes from the [prior study](../physical/README.md) and the rechecked sources.
