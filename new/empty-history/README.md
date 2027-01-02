# The empty history and the first act

**No unconditional first act follows.** With the triple and calibration removed, the empty word is a model. More strongly, for any chosen first hot contact in a connected independent basis of at least three residents, **every length from four onward** admits a legal return to the entire original ordered grade basis without adjacent repeated hits. This holds for all 24 directed contacts of the native cube. The same state also lies on a two-sided active history without a first event. [Construction and proof](RETURNS.md) · [Physical obligation](HANDOFF.md)

[Offline interactive replay](Lab.html) · [Acquisition](DETECTION.md) · [Selection](SELECTION.md) · [Memory and passive control](MEMORY.md) · [Pinned sources](SOURCES.md) · [Archive](Obelisk-Empty-History.zip)

![Interactive replay after two hits](Preview.png)

## Can the empty history explain the native cube?

The [previous three-register construction](../first-act/ZERO.md), its calibration tests and all physical evolution laws have been removed. Here we run the historical eight-resident algebra **backwards from its actual comparison table**. No occurrence flag is used to compute the possible ancestries.

**Conditional result.** With no cycle in the initial incidence graph, the only starting shape capable of reaching the observed cube is the E₈ tree. At least nine effective resident turns have happened on any such history. There are exactly 85 shortest directed histories from one labelled tree to the cube up to relabelling of the final slots. Seven first directed contacts occur among them. There is no unique first action.

**Unconditional limit.** The original algebra permits the cube as an initial table. The empty word acts as its identity. Neither F2 nor the validity of an active line requires the initial graph to be a forest. Removing a physical feedback path does not imply the absence of cycles in a table of comparisons. Without an independently justified restriction on origins or actual evidence of change, the empty explanation survives.

## Formulate, strip, collide, repair

* X consists of finite ordered histories on eight distinct labelled residents. A nontrivial step is an in-place F18 replacement of one resident x by turn(a,x) using another current resident a with compare(a,x)=1. No readout, external actuator or new resident is inserted. A directed history distinguishes actor and recipient. A cold call leaves the table unchanged and is omitted from the effective count.
* S is the final undirected comparison table up to simultaneous slot renaming. The historical eight ports give rows 22,41,73,134,97,146,148,104 in low-bit-first order. This table is a **mathematical target**. Asserting that a physical instance of it is presently attained would require evidence.
* T asks whether the empty history is possible, how many effective turns are necessary, and which first contacts survive. The progression from a possible word to a statement about a past is conditional on that history model and the endpoint evidence.
* Allowed operations use charged basis actors, compare, other and turn. Acting by a hot resident replaces x by x+a. A hot result is still charged since q(a+x)=q(a)+q(x)+B(a,x)=1. The basis persists by an invertible column addition. The initial charge refinement is fixed by q=1 on the resident basis. The time of the step, its selection and residency are absent from the value operation. We examine all choices.
* Cost here is effective single-resident hits. It excludes cold attempts, implementation, measurement, basis preparation, control and erasure. This is a family of adjacent history models. A global turn of every resident at once preserves every comparison and cannot traverse this graph.

## Exact reverse search

[Native force and charge](../physical-bridge/source.py) regenerate the form and the charged profiles. [derive.py](derive.py) realizes all eight ordered local triples (old edge, actor-to-third edge, actor-to-recipient contact) on charged profiles, executes Rust turn and synthesizes the updated comparison with [derive](data/Rule.obl). Evaluation of the returned expression gives the table 01010110 in increasing input order. [The search](search.py) uses that table directly.

Each legal move is its own inverse. At an edge i→j it toggles the j-to-k edge for each neighbour k of i other than j. The i,j edge remains. It preserves connectedness because each deleted edge has a two-edge bypass through i. It preserves nonsingularity by simultaneous column and row addition. Thus every ancestor of the cube is a connected rank-eight table. Removing all initial incidence is infeasible, including for a positive-length history.

The breadth-first search quotients by simultaneous slot permutation. Local row colouring only prunes permutation trials. Every remaining tied order is tried. A move in the quotient always lifts by transporting the index map, with no free permutation enacted. The complete [graph certificate](data/graph.json.gz) contains 1,242 classes representing 31,671,671 labelled tables and 33,486 directed move entries across representatives. Each entry records actor, recipient, successor ID and permutation. [Independent audit](audit.py) uses degree-sorted permutations and a different matrix update. It checks distinct classes, every automorphism, full rank, every allowed arc, closure, a unique distance-zero cube, unit distance inequalities and a descending neighbour from each positive distance. These certify distance lower and upper bounds without trusting discovery order.

| Maximum initial cycle rank m−7 for m positive edges | 0 | 1 | 2 | 3 | 4 | 5 or more |
|---|---:|---:|---:|---:|---:|---:|
| Minimum effective turns to the cube | 9 | 7 | 6 | 4 | 3 | 0 |

The sole seven-edge representative has edges 03,14,27,35,47,56,67 using slots 0–7. Its central vertex 7 has arms of lengths 1,2,4. The name E₈ describes this graph shape only. For each table at distance d>0 add the numbers of shortest words over all directed moves to distance d−1, with one empty word at the cube. Counting each successor class only once gives 51 shortest shape paths. Counting the moves gives 85 shortest ordered words. [All words and concrete paths](data/paths.json) · [Native nine-hit trace](data/Tree.obl) · [Two-hit return](data/Twice.obl). These raw traces check each full intermediate matrix in the original Rust evaluator. The latter gives an empty-versus-nonempty collision even on labelled output.

A minimal table for the opposite criterion, fewest missing edges, has 26 positive edges. Its two absent edges share one endpoint. It reaches the cube in eight hits. Neither sparse nor dense origin has been stipulated as actual. Replacing the starting restriction by any represented shape gives its exact answer in the [census](data/census.json).

## Reproduce

Download and extract the archive with its directory layout intact. In empty-history run the following commands. The outer [manifest](SHA256SUMS) also checks the archive in the repository. The inner manifest covers the study, raw evidence, evaluator and Core sources. Additional historical links resolve in the repository.

```sh
sha256sum --quiet -c CONTENTS.sha256
bash replay.sh
python3 lab.py
```

Use the tools in [Replay.txt](Replay.txt), g++ with C++17 support, Python 3.12, a configured Swift compiler and Cargo with access to locked dependencies. On systems using a Swift wrapper, set SWIFTC. The replay builds in a fresh temporary directory and compares the regenerated data and Lean logs byte for byte. The interactive Lab.html opens offline. The optional python3 ui_test.py needs Playwright and Chromium and writes a new screenshot. Run UI tests on a copy to preserve the original screenshot hash. The bundle builder is python3 bundle.py with the original files and Python/zlib versions.
