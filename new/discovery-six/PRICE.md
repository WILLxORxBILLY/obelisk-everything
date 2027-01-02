# Losing five possible starting types accounts for 71.27% of the price

An intermediate optimization separates two restrictions. Keep all seven movements available, but require every handoff, including the first, to go to one of the 84 orbits that can sustain six-turn service. Reoptimize the whole stream. Then also forbid movement seven.

| Constraints | Minimum turns | Seventh turns per million in witness | Increment per million |
|---|---:|---:|---:|
| Seven turns, 89 orbits | 2.891326566645 | 342.211113 | — |
| Seven turns, 84 orbits | 2.892266745331 | 311.152650 | 940.178686 |
| Six turns, 84 orbits | 2.892645661936 | 0 | 378.916605 |

[Exact arithmetic](evidence/decomposition.json) · [Counterfactual controller](bridge/plan.txt) · [GMP comparison](bridge/proof.log) · [Signed audit](bridge/signed.log)

The first increment is **71.27450858%** of the minimum penalty. It must be paid by any six-turn controller, even though the intermediate optimizer can still use movement seven. This attribution fixes the order of restrictions. The intermediate controller's frequency is measured from its exact stationary law. No claim is made about uniqueness of that frequency. This also differs from holding the new occupations fixed and splitting the overall price into immediate and future components.

[The extra computation](shadow.sh) uses the original seven-turn lower bound, substituting the new exit set in both the relaxation and paid attainment. It regenerates the probes, signed trees and price identities at all 84 starts. The four improvement rounds and two refined rows produce a matching feasible controller. As with the six-turn optimum, the controller simultaneously attains the minimum 11.5 mean reads.

## Using minimum repair on the obstruction itself

[The second native calculation](conflict.py) partitions each blind set by grades visible at the third move. Each resulting class contains six supports. For each distinct class and arrival frame evaluate all 64 subdemands by the adaptive free-observation recursion. Give the finite core one positive record for full demand and one negative record per feasible subdemand. Probe j reports inclusion of support j. A set of probes separates the records exactly when no feasible subdemand contains all its selected supports. Feasibility is downward closed, so minimum repair **is a smallest losing set**. A feasible full class yields an identical negative record and correctly fails separation.

Across 32 distinct problems, 21 whole classes are feasible. The [11 impossible classes](conflicts/audit.json) have minimum obstructions of sizes one (one class), two (nine) and three (one). The original language checks each conjunction by change, other and force, derives the goal and rejects each single deletion. [The result](evidence/conflict.log) matches the independent minimum cardinalities on all twelve covering words. The valuation, adaptation model and construction of the feasible subdemands are supplied explicitly.
