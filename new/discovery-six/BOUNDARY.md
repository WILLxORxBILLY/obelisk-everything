# A change in which starting frames can survive

[Geometric exclusion](prune.cpp) · [Independent minimal witnesses](blind.py) · [All twelve words](evidence/cores.log) · [Paid six-turn witness](first/plan.txt) · [Signed audit](first/signed.log)

Exactly **3,888 of the 4,104 candidate warm charts** admit indefinite operation under six turns and the shared 24-unit limit. They form 84 of 89 orbits. The old fixed reading rule found 3,528. A hard ceiling removes five orbits even before full payment for readings.

The all-absence history must have its first positive answer by turn three, by the [common adverse path](../discovery-exact/THEOREM.md). On that history the first three actions of motion form a word, independent of the hidden support. Every support must be visible by the end of this word. Consider just those invisible in the first three visited frames. They all remain possible through the third turn. Give the controller all ten observations free on arrival and at each successor. It has three turns left to acquire four independent signed grades and exit to any of the original 4,104 candidates. Treat an exit one move beyond the horizon as failure even if the object is already identified.

The descent in prune.cpp tests this necessary condition on every covering word, dropping starts with no successful word, then repeating with the reduced exit set. [The first step](evidence/prune.log) excludes five types. The second is stable. Necessity alone does not imply sufficiency. The first paid controller above independently realizes all surviving starts including all earlier exits and actual readings, and also starts cold under 25 operations and six turns. Its mean is 2.8927287397092316, an upper bound.

## Compact independent obstruction

At a given frame partition the surviving supports by the set of positive grades observable there. The observed signs can be fixed consistently on the common span, because each possible character extends on each surviving support. They give no further guaranteed separation. A part succeeds if its span has rank four and the frame is legal for handoff, or if some action leaves a successful problem on that part with one fewer turn. Every part must succeed. With free observations this recursion is exact. Ignoring information is always possible.

[The Python checker](blind.py) reconstructs the 12,096 frames directly from the eight comparison rows. It tests all covering words of each excluded representative against the original generous exit set. It enumerates subsets within each initial observation class in increasing size. A smallest losing subset lies in one class, since distinct observations allow independent decisions. Indices in the log are zero-based support rows in the regenerated input. One word at type 2936 requires a **triple** (0, 12, 52) with common positive grades 153 and 249. Every pair can be resolved there. At 1212 a single support suffices. At 387, 759 and 2062 every singleton can be handled but conflicting pairs cannot. All words on all presentations are covered by the 48 comparison symmetries and the signed lift.

The [initial search](attempt/i1.log) broke at 387. Its failure suggested looking at handoff feasibility. The independent witnesses prove the exclusions. They do not rely on failure of the priced optimizer. The stable residual set plus paid construction turns a necessary test into the exact boundary on this instance.

## Independent Lean check

[Exclusion.lean](evidence/Exclusion.lean) starts with the archived Joint comparison masks, the five representative frames and small losing support lists. It regenerates all three-action prefixes with the original eight actors in frame coordinates. For each covering word it requires some witness entirely invisible before turn three and losing after three further moves under free queries. At a candidate handoff frame it directly checks that some three-turn covering word exists, without loading the C++ chart list. The [four-move control](evidence/Exclusion.log) confirms for each representative some covering word succeeds on the applicable listed witnesses with the extra suffix move. This is a check of the finite obstructions, separate from the completeness argument and the price computation.

## Why the triple fails

[Action calculation](next.py) · [Eight-case force model](evidence/Next.obl) · [Checks](evidence/Next.receipt.json) · [Exact table](evidence/menus.json)

Follow 2936 → 6518 → 7531 → 9310. Supports 0, 12 and 52 have been invisible until this arrival and show precisely grades 153 and 249 here. Write W(S) for the original actors that allow a successful finish from demand S, when observations are free. Restriction to fewer supports can only enlarge this set.

* All three singleton menus contain both 2 and 128. Checking each possible object independently misses the obstruction.
* W({0,12}) contains only 128. W({12,52}) contains only 2. W({0,52}) contains 2, 16 and 128.
* The full demand would have to make its next movement in both disjoint menus. No new observation here can resolve that conflict. This proves failure even though each pair separately has a continuation.

The native model tests that every proper nonempty subset admits an action, that the singleton menus intersect and that the indicated pair menus have zero intersection. Actor numbers denote bit masks. The exact controller computation includes all readings at their full price.
