# The exact price of putting 255 last

Keep the eight unnumbered ports, all 255 nonzero profiles and positive explanations. Require invariance of the explanation graph. Allow at least eight explanations per output. The two results below hold with ordered roles and with unordered pairs. No assumption of a fixed first label is made.

**Nine sources force 255 into the source set. Ten allow 255 to be the last output.** The cost difference is exactly one act. This counts sources. The last output in the exhibited layering need not be later in every possible topological sort.

The [earlier quadratic argument](../act-identity/SOURCES.md) needs at least nine sources even when arbitrariness is free. Independently, the present finite reduction shows that any source set must contain an odd-weight profile or else positive production never leaves even weight. Its entire orbit has size at least eight. An orbit of eight alone cannot generate the full carrier. All other orbits have even size except the singleton 255. Hence at nine the unique possibility is 255 plus an odd orbit of eight. At ten **without** 255 the only possibility is an odd orbit of eight plus the sole orbit of size two, {105,150}. Those are the two colour classes of the cube. They are complements and mutually silent. Their direct positive product cannot give 255.

[last.py](last.py) works directly on the labels. It checks that all four odd orbits of eight work in both constructions. It transports a stabilizer orbit of ordered pairs to every copy of an output, checks invariance under every one of the 48 permutations, and verifies that all inputs are earlier. Selecting one admissible orbit among alternatives is a witness of existence. It is not a primitive scheduling instruction. The exhibited examples start with the port orbit.

| Witness | Source masks beyond the eight ports | Layer sizes | Ordered explanations | Maximum allowed per output |
|---|---|---|---:|---:|
| [Source](data/Root.obl) | 255 | 9, 20, 88, 126, 12 | 560 | 4 |
| [Last](data/Last.obl) | 105 and 150 | 10, 20, 120, 104, 1 | 520 | 8 |

The final singleton in the second witness is 255. All eight port and complement routes agree there. No route uses 255 as an earlier input in that witness. The [full graph ledger](data/last.json) and the [native two-case control](data/Chronology.obl) distinguish primitive data from a declaration of source status. The latter fixture only checks the projection of these two separately verified witnesses.

At a cap below eight, delaying 255 this way is impossible by the free translation action in [Turn](TURN.md). At cap four or higher, all minimum graphs have 255 as a source, but an additional optimization hypothesis would be needed to restrict to those graphs. Even such a restriction would leave eight other sources, and supply no initial application.
