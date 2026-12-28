# Can a history identify its participants?

[Interactive 3D experiment](Index.html) · [Anonymous snapshots and certificate](certificate.json) · [Independent exhaustive check](check.py) · [Results](results.log)

**An ordered sequence of anonymous encounter graphs can force a unique continuation of every role after all original charge values have disappeared. The endpoints alone can leave every possible matching open, even when the exact number of encounters is known.**

## What the model keeps

Each instant supplies only a finite simple graph of possible encounters. Within a snapshot we can distinguish its positions for calculation. Across snapshots the names are local and can be changed independently. We have no charge numbers, colors, ages, locations, event log or persistent identifiers as inputs to the matching problem.

We keep the [earlier interaction law](../emergent-observer/README.md). Between consecutive snapshots exactly one ordered neighboring pair a,b acts. Toggle b's connection to each neighbor of a other than b. Everything else stays as it was. Denote the resulting abstract graph by M(G,a,b). The rule predicts a relational pattern on the old positions. We test how it can be realized in the next graph H. We assume a closed description of the whole pattern, with no additional unmodeled events. We do not derive this law or the temporal resolution.

## The Relational Matching Theorem

Allow a relation R from the predicted pattern to H. Require every position on both sides to participate and require agreement on eligibility and ineligibility for every two related pairs. We initially require neither uniqueness nor equal population sizes.

Positions with identical rows in the adjacency matrix have exactly the same neighbors. If two positions relate to the same one, they must have identical rows by coverage on the other side. The same holds in reverse. Also, any two positions with identical rows have images with identical rows, again by coverage. Thus R induces an isomorphism of the graphs obtained by grouping equal rows. Conversely any such isomorphism gives a valid relation by relating all members of matched groups. This is the precise point at which indistinguishable copies can split or merge.

In particular, when both graphs have distinct rows, every valid relation is a bijection. Full binary rank guarantees distinct rows. Every legal update preserves rank, since it adds the actor row to the target row and likewise for columns. A bijection then follows from the required coverage and relational agreement. These are substantive assumptions about continuity of the pattern. They do not identify any material carriers.

To find all solutions, try all legal directed actions and all permutations between the two local enumerations. Retain every exact fit. In our graph-only model any succession of fits composes because there are no extra constraints across steps. A unique fit at each step therefore forces the whole route. A nontrivial automorphism of either snapshot prevents uniqueness of a complete matching by composition. Rigidity alone does not certify a unique action. For example a transition from a triangle to a path has six possible participant matchings and twelve action-and-matching explanations. The [first record](../emergent-observer/README.md#the-first-record-theorem) can exist without identifying its individual holders.

## The Complete Replacement Theorem

The following eight-position example admits exactly one matching and one action at each of eight consecutive steps. It also admits a binary realization where the final charge set is disjoint from the initial one. Eight actions are minimal for that replacement in this realization, since one action changes only one target.

Represent the initial graph G by its adjacency rows, with bit j recording the link to j. These are local enumeration numbers.

    138  41  112  195  196  198  188  121

G is symmetric, has zero diagonal and binary rank eight. It defines an alternating pairing on an eight-dimensional binary space. The eight initial charges are the coordinate vectors. An action replaces the target charge by its binary sum with the actor. The graph of pairings then evolves by exactly the stated law.

The recovered directed contacts, expressed in the transported starting order, are

    0→1   0→3   1→7   1→5   2→4   5→0   0→2   0→6

| Initial coordinate vectors as integers | Final charges in inferred order |
|---|---|
| 1, 2, 4, 8, 16, 32, 64, 128 | 34, 3, 38, 9, 20, 35, 98, 131 |

The final graph H has rows 244, 168, 193, 226, 225, 155, 29, 63. The matching calculation never examines a charge. The charge lists separately certify complete value replacement. This says nothing about destruction of the original degrees of freedom. The eight new vectors still form a basis, and the updates are reversible.

**Finite proof.** In [check.py](check.py), match indexes the predicted upper triangle for every directed action, retaining collisions. For each of 40,320 candidate permutations it encodes H in that order and collects all matching actions. Every step returns a singleton. A separate replay independently renumbers each of the nine snapshots and recovers the eight local maps. The certificate fields snapshots and maps contain those edge lists and solutions. Discovery by [search.py](search.py) uses a heuristic. Verification does not rely on that heuristic. [Figure](fresh.svg) · [16K](fresh.png)

## The Exchange Loop Theorem

An anonymous graph can return to its exact original shape while a uniquely forced history exchanges two positions. For any positive pair of charges x,y, perform three contacts, first left to right, then right to left, then left to right. All remain legal.

    (x,y) → (x,x+y) → (y,x+y) → (y,x)

This calculation alone supplies no uniqueness. On G the verifier finds unique stepwise fits for each of the three steps for all seven pairs below.

    0—1   1—3   1—5   2—5   3—7   4—6   4—7

At the end, the graph is an isomorphic copy of G. G has no nontrivial automorphism, so there is exactly one way to align its shape with the initial shape. The continuation through the three events differs from this alignment by the indicated transposition. The viewer places both endpoints in the same structural layout and colors positions by the inferred route. [Figure](loop.svg) · [16K](loop.png)

Those edges form a spanning tree. Swaps along a path, followed by the reverse sequence omitting the last swap, exchange its endpoints. Thus the seven loops generate all permutations. After each loop, realigning the shape also restores the original charge list in structural order. This permits concatenation without changing the next matching test. Breadth-first enumeration verifies 40,320 permutations and a maximum shortest length of 22 swaps using these seven generators.

This also answers a stronger version of the [shared identity question](../identity-arrow/README.md). Any value assigned to one position from the present graph alone that must follow its route through every permitted loop is constant across the eight positions. Every pair can be exchanged. A group of k positions can likewise be carried to any group of k. Only the empty and full groups are fixed by all routes.

## The Equal Horizon Theorem

Fix G and H above and exactly **76** directed contacts. For every one of the 40,320 correspondences from G to H, there exists an anonymous history of that length which uniquely forces that correspondence at every step. In all of them the final charges are disjoint from the initial ones.

Take a shortest word of k tree exchanges for the chosen permutation. This spends 3k steps. Two padding paths return to G with the identity correspondence in the structural layout. Every step again has a unique matching.

| Length | Actions | Effect on charges in structural order |
|---:|---|---|
| 2 | 0→1, 0→1 | No change after the two steps |
| 5 | 3→0, 3→6, 0→3, 3→6, 3→0 | 8, 2, 4, 1, 16, 32, 73, 128 |

The middle step in the five-step path has a degree-one actor. Its charge action is nontrivial although the graph stays fixed. An exact count of events matters. If idle steps were allowed, the event itself could be ambiguous.

For odd k, k ≤ 21 so there is room for the five-step path before step 68. For even k, k ≤ 22. Fill the remaining even gap to 68 with two-step paths. Append the same eight-step replacement in structural order. There are two possible final lists in that order, according to the padding parity.

    34   3   38   9   20   35   98   131
    34  10   38   9   20   42  107   138

Both give H, and neither contains any starting vector. No claim is made that 76 is the shortest common horizon. The histories differ in their intermediate graphs. There are not 40,320 solutions to a single fully observed history. [Explore any route](Index.html) · [Figure](routes.svg)

## Scope and replay

We recovered a role in a trajectory from complete snapshots. An internal participant is not assumed to possess the snapshots or a decoder. The result permits fresh carriers at every step if they realize the predicted relationships, and permits old carriers to remain. The graphs cannot decide between those implementations. No claim of biological, conscious or personal identity follows.

Run `python3 -B check.py` to regenerate certificate.json and Index.html and compare the console output with results.log. The exhaustive checker audits the fundamental moves, then verifies all 40,320 routes by composing those certified pieces. Run `python3 -B search.py` to reproduce discovery. Run `node browser.cjs` with Playwright and Chrome to check all 90 time-slider settings across the three views at each of two widths, sample route choices and export the SVG and 16,000 × 12,160 PNG views. Coordinates and colors are explanatory overlays. These are written arguments with finite enumeration, without a priority claim.
