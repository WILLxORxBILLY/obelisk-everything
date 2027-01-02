# The cost of choosing a first contact

Consider deterministic selection equivariant under simultaneous renaming of the eight ports. Time order is not permuted. This deliberately removes the printed port order as a free physical tie-break. An abstract law may still specify a goal, a stopping rule and which inequivalent possibilities to prefer. We do not derive those obligations here.

## Initial incidence versus the completed history

For a table G let A(G) be its automorphism group. Its number of distinct labelled versions is 8!/|A(G)|. This measures the size of a port-renaming orbit. It is not the description length of the abstract graph. No probabilistic premise is used.

| Maximum versions of the initial table | Fewer than 168 | 168–314 | 315–671 | 672–839 | At least 840 |
|---|---:|---:|---:|---:|---:|
| Minimum effective hits explaining the cube | Infeasible | 8 | 6 | 5 | 0 |

The [census](data/census.json) minimizes the exact distances over that cap. The most symmetric possible ancestor has 168 labelled versions and 240 automorphisms. It is the complete table except for two missing comparisons with a shared end, the minimal branching exception in the Claude start study. No ranking by symmetry is part of the primitive grammar.

The tradeoff reverses when the ordered history itself must also be carried. For a history from G to the cube its stabilizer consists of the automorphisms fixing every actor and recipient in its ordered word. Since every move is equivariant and reversible, compute the same subgroup at either end. A nonempty history fixes at least the final directed edge. The cube has 48 automorphisms acting transitively on 24 directed edges. Its directed-edge stabilizer has size two. Hence

* the empty explanation has 840 labelled versions,
* **every nonempty explanation has 20,160 or 40,320 versions**.

One hit in reverse from the cube attains 20,160. Thus even an assumption of minimum orbit size over the *whole* history would favour emptiness. The two least-supply criteria yield different answers.

## Exact initial choice price for every ancestor

For a fixed labelled starting table, the smallest orbit of any successful nonempty ordered word under A(G) has size |A(G)|/s, where s is the largest surviving history stabilizer. To have s=2, the entire reversed word must use vertices fixed by the reflection that fixes its first directed cube edge. Those four vertices induce a matching. Moves between fixed positions preserve that matching. There are six such fixed sets, equivalent by cube symmetry. [selection.py](selection.py) exhausts the 36 labelled comparison tables reachable with one fixed set. Exactly four shapes occur, with atlas IDs 0,1,2,4 and respective distances 0,1,2,2. A double hit handles the nonempty cube exception. All other shapes have s=1. This also proves attainment, since each of the four shapes occurs in the restricted search and every other shape has an ordinary path.

A selector with an external finite hint transforming with the input must distinguish at least that many hint values on a fixed table, by equivariance and orbit-stabilizer. A hint labelling the orbit of a chosen word suffices with a supplied transport convention. This is a cardinality statement about permitted symmetry-breaking data. It is not an installation theorem. The 168-version origin needs all 240 choices, or eight binary bits in a fixed-length encoding. Its apparent advantage as a starting table vanishes at the level of an ordered word.

## No prior record and no tie-breaking input

On a current table a directed contact can be deterministically selected by a renaming-equivariant rule only if both endpoints are fixed by every current automorphism. Conversely any such contact can be transported consistently to all labelled versions. Keep just those directed arcs and search backwards from the cube. This characterizes reachability under **some** deterministic current-table-only policy since always choosing a distance-decreasing fixed arc implements a stationary policy to that goal. At the cube one may stop. No rule requires this policy to be run.

Exactly 501 non-target shapes can reach the cube this way, comprising the 500 asymmetric tables and the unique one-turn predecessor. Twenty-two pay one additional hit relative to a shortest unrestricted word. From the tree, 47 of 85 shortest words pass this test. The [exhibited policy](data/selection.json) is replayed in [Rust](data/AnonymousTree.obl). From the cube itself no directed edge is fixed, so this form of policy cannot start an individual effective turn there. An unordered set, parallel enactment, memory, randomness and an indexed selector are different models.
