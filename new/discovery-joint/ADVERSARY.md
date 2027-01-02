# A common adverse path forces 19 readings and six turns together

[Finite search](path.cpp) · [Counts](evidence/path.log) · [Surviving candidates](evidence/endpoints) · [Historical sign and neighbor theorem](../discovery-recursion/STATE.md)

Choose a stable member of the 4,320-state bank. A reader returns absence or one of two signs. The player can choose the next slot or original positive actor after **every** answer. The frame starts at the ten historical grades, motion applies to the readers only, and return is unnecessary.

**Theorem.** Every exact deterministic policy has at least 16 distinct states on which it uses at least 19 readings **and** at least six turns. Consequently the worst combined cost is at least 25. More generally the lower bound for any nonnegative prices r,t is 19r + 6t, on a single run. The [previous executable upper bound](../discovery-expend/SYNTHESIS.md) gives equality. No assumption of optimality in the mean or in either marginal maximum is needed.

## Give absence priority

Keep all compatible supports. If some survivor lacks the requested grade, return absence and discard every support containing it. Otherwise the hit is forced as a membership event. A new independent hit can take either sign, and a dependent hit has the sign fixed by the common ordered multiplication law. Neither eliminates a support. Indeed on any surviving support the sign extensions differ by all linear characters. The same prior signs on the common span extend to every such support. Thus this adversary describes realizable histories, even against policies that steer on signs.

At a terminal history write L for the true support. Every one of its fifteen neighbors must have been eliminated by an absence. A grade outside L lies on exactly one of these neighbors. Thus at least fifteen misses occurred. The hits must span L, or a different sign extension on L is still possible. At least four hits are needed. On this same history we now bound movement.

## Give the controller more information

Fix the realized actor word and the putative L for the purpose of a lower bound. At each visited frame, first delete **all** supports meeting any currently available grade outside L. Grant all those absences at zero cost, even if never requested. Then collect every current grade present on all remaining supports. Retain the span of these grades across stops. The new set of survivors is a subset of the actual survivors when any actual hit in that frame was taken and still contains L. Hence every forced hit the real policy could have collected at that time is included. A past grade that becomes forced only later is unavailable until revisited. This timing is essential.

A support invisible along the entire word survives every possible absence and prevents the first hit. Otherwise test all 270 choices of L. The table reports the number of ordered actor words, the number leaving no invisible support, how often a single support remains among tested pairs, and the rank histogram of all tested pairs. The script includes stationary moves and immediate reversals.

| Turns | Words | No invisible support | One survivor | Rank 0 | Rank 1 | Rank 2 | Rank 3 | Rank 4 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0–3 | 585 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 4 | 4,096 | 24 | 2,376 | 2,960 | 0 | 3,520 | 0 | 0 |
| 5 | 32,768 | 620 | 66,468 | 72,216 | 0 | 85,228 | 9,956 | 0 |

No word through five turns permits rank four. Thus **this very history** needs at least six turns. The proof does not add independently obtained maxima. It excludes their separation.

Each independent hit splits the adverse run into two nonempty sign branches. Every such branch can be continued under the same rule, regardless of its new motion. Four binary splits give at least 16 disjoint realizable terminal histories. The eventual supports need not agree across them. This lower bound also holds conditional on any fixed seed of an always-correct randomized policy, for pathwise worst cost.

## Inputs and boundary

[Historical reconstruction](../discovery-37/roots.py) generates the comparison and charge masks, the signed orbit and original readers. [Geometry helpers](../discovery-expend/geometry.h) apply original turns and other to compute chart and span. The bank, exact identity demand, stable object, actor convention and unit prices are the stated model. The adversary and the finite search are proof methods. Physical acquisition time, identification with noise and expected cost against a randomized policy have different meanings.
