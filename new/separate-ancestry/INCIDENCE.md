# A pair of cases that every ancestral reading misses

On a common unchanged case the identity in [README](README.md) prohibits a genuinely new **pair** at a positive product. Now test what happens if the ancestral and child locations see different stages of a case. We make this change explicit. Separating access alone never implies a hidden transfer.

## Smallest active example

Use the original cube's first two ports a,b and z=produce(a,b). Every earlier reading in both candidate worlds is evaluated at a. At the child the case has passed through one of two unrecorded native turns.

| Earlier input | Turn actor | Later input | q_z later |
|---|---|---|---:|
| a | b | z | 0 |
| a | z | b | 1 |

Both turns are hot, both actually change the input, both words have length one. Even knowing that a turn occurred, its length and **every** earlier reading cannot determine the child answer. This is a new pair separation relative to the old data. The missing distinction is which transfer occurred. [TwoRoutes.obl](data/TwoRoutes.obl) refutes covers from the separating old basis, refutes either forced answer, checks both movements and derives the answer from the route bit. The earlier same-case target is constant. The two alternatives exhibit one bit that can enter through route choice. Nothing in the example requires such a choice to occur.

## All-size test for a hidden sequence of turns

Take any nonempty fibre U of a given old record on the possible input probes. This can be one local record, a whole branch, or even complete old identification. Let S be the allowed turn labels. Allow arbitrary finite words over S up to length L, including the empty word. Reuse and free choice of these words define the model being tested. The query is q_z on the resulting input.

* If q_z varies on U, the shortest ambiguity has length zero.
* Otherwise make the graph on S with an edge exactly for a positive comparison. Mark I, the labels meeting at least one member of U, and J, the labels meeting z. The least length permitting both final answers on that fibre is exactly **1 + distance(I,J)**. Distance to or from an empty set or across disconnected components is infinite.

Thus the answer is forced through budget L precisely when there was an old forced value and the distance threshold exceeds L. The value then equals the old one. No order on acts appears in the test. Word length measures the cost of a permitted intervention.

**Necessity.** Delete any cold steps, which leave their input unchanged. To flip the target at least one active step has its actor in J. For each active step either its actor met the original input or some earlier active actor met it, since the current input differs from the original by the sum of the previous hot labels. Trace such witnesses back to I. This gives a graph walk costing at most the number of active steps.

**Sufficiency.** Pick a shortest path from I to J and an input in U meeting its first vertex. No later vertex lies in I, no earlier vertex lies in J, and a chord would shorten the path. The first turn is hot. Each later actor is initially silent and meets just its immediate predecessor among the earlier path labels. So every turn is hot and only the last one flips the target. Compare the resulting answer with the no-turn alternative. This argument does not assert the same formula for an exact-length promise or for a restricted schedule. The explicit two-route example above separately handles an exact one-step promise.

**Complete old input.** With U={u}, the span of all reachable differences from u is exactly the span of the components of S meeting u. Every active step lies in those components. Conversely the path argument ending at an arbitrary member of a reached component makes that member the difference of two reachable inputs. This characterizes every invariant linear query. In particular a connected spanning menu makes every nonzero target ambiguous from every nonzero input at some finite budget. This does not imply that every nonzero input can reach every other one.

## Measured on native data

[incidence.py](incidence.py) compares the graph test to exhaustive breadth-first exploration of the actual input transitions for each old fibre and all 256 targets. The eight original ports form the connected cube. Complete identification of the old case gives the following counts over 65,536 ordered input and target pairs.

| Shortest ambiguity | Pairs |
|---|---:|
| 1 | 58,975 |
| 2 | 5,818 |
| 3 | 224 |
| 4 | 8 |
| Never | 511 |

The 511 are exactly zero input or zero target. The same 65,536 tests are performed on a disconnected menu. Two restricted-record trials add 8,192 fibre and target checks including ambiguity already at zero. [Exact ledger](data/incidence.json) · [Native shortest path replays for target 3](data/TransportPaths.obl). The graph test takes O(|S|²) comparisons to build adjacency, linear graph search after marking, plus the cost of finding the fibre and evaluating the marks. The separate exhaustive check enumerates exponentially many inputs in the rank. It supplies evidence, not a cheap oracle for physical transfers.
