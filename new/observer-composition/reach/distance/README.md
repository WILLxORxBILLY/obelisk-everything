# How the eight suppress a possible effect

[Independent checker](check.py) · [Exact transcript](checks.log) · [Launch data](../../REPORT-51.md)

A real restriction survives **every choice of physical encounter opportunities**. Starting at suitable cuts of the original eight, a pair that once hit cannot change either partner by their mutual encounter until at least five other effective writes have occurred. This applies even to schedules that use the whole current comparison graph, coordinate multiple residents, remember the entire history or wait arbitrarily long. It forbids an effect. An attempted encounter may still take place and return silence.

## 1 · A bound in units of actual changes

Assume each realized nonstationary update is one ordinary live F18 hit on the present residents, with no other changes of the comparison table. Positions in a proof identify continuing residents. No persistent names are supplied to a controller. Let G be the current undirected positive graph. Let d be the distance in G between distinct residents x and y.

**Theorem.** Every subsequent hit changes d by at most one. Distinct connected components remain separate. If a positive mutual hit of x and y actually occurs, at least $d-1$ effective writes must intervene beforehand.

**Proof.** A hit from a into b toggles exactly the edges joining b to the other neighbors of a. The acting edge ab remains. In a new shortest path, one new edge can be replaced by two old edges through a. Two new edges must be consecutive at b and can be replaced together by two through a. This gives an old walk at most one longer, and an inverse algebraic update gives the other inequality. Actual permission to reverse is unnecessary. Disconnected endpoints could not be joined this way. A positive hit requires distance one before the hit.

**Independent certificate.** Assign nonnegative integer levels f to residents so the ends of every positive edge differ by at most one. A hit from a into b permits the following proof update. Set $k=\min(f(a),f(b))$ and decrease every level above k by one. Previously adjacent levels remain adjacent or equal, and a,b now agree. A new neighbor of b was a neighbor of a, so the levels remain valid. Each update costs at most one unit of level separation. If $f(x)-f(y)=d$, the two can compare positively only after at least $d-1$ hits. Taking distances to y on its component attains the full initial separation. These levels are proof witnesses, with no physical memory or arithmetic presumed. [Lean](Distance.lean) checks the collapse, transport and bound for arbitrary vertex types and finite strings of positive updates. Run `lean -j2 -DwarningAsError=true Distance.lean | cmp - lean.log` with Lean 4.36.0. The [axiom list](lean.log) covers four theorems. The geodesic classification and counts below have written proofs and finite computational checks.

For **equality** each step must decrease distance by one. Read a resulting shortest path backward through one such step. It must use exactly one new edge. Its expansion through the actor has shortest possible length and is therefore a simple path. Iterating recovers one unique initial geodesic. Forward, each step removes an interior vertex of this path by adding it into either of its two current neighbors. It retires the acting vertex from the path, while the resident itself stays on the roster. Conversely a shortest path is chordless, so each such contraction leaves precisely a chordless path on its surviving vertices. It attains the one-step bound. These are all the shortest algebraic witnesses.

Thus if there are r initial geodesics, with $m=d-1$ interior vertices each, the number of shortest strings before the mutual hit is

$$r\,2^m m!.$$

The order of removal and each direction are free in this algebraic count. A physical history may realize only some of these strings, or none. No unrestricted opportunity axiom enters the lower bound or characterization.

## 2 · What shortest exposure remembers

Assume additionally that the starting grades are independent and the initial and terminal ordered grades can be compared in one chart. The shortest strings give exactly

$$r\,\frac{2}{3m+2}\binom{3m+2}{m}$$

distinct ordered terminal rosters. For $m>0$, precisely $r\,2\cdot3^{m-1}$ of these identify **one** shortest chronological string. These are statements under the shortest-exposure promise.

**Proof.** Draw each retired vertex's arrow into its chosen neighbor. The result is a forest rooted at x and y. At every stage the surviving vertices carry disjoint intervals of the source path. A write merges adjacent intervals. A retired vertex keeps its full interval as its grade in source coordinates. There is no cancellation since the intervals joined are disjoint. The two root supports identify exactly the path vertices. Their induced source graph is a path, so its order from x to y is fixed. Each retired vertex's parent is given by the smallest strictly containing support. This recovers the whole forest.

Every forest so obtained specifies its admissible chronologies. An arrow $i\to j$ must wait for the arrows into i and for all vertices strictly between i and j to retire. Conversely those precedences suffice. At each step j must still be present since its own arrow, if any, depends on i. All intervening vertices have retired, so i and j are adjacent. Consequently the strings for this endpoint are exactly the linear extensions of these precedences. Incomparable writes are disjoint or enter a common vertex from opposite sides. In the latter case the two actors are mutually silent on that surviving path. Either order agrees on the grades.

At one side of a root, the incident subtrees are a sequence in order of increasing distance from the root. Each subtree is a vertex with two more such sequences. These descriptions are bijective. The intervals determine each child position from the sizes of its two sides. Conversely process the two sequences recursively and send the children in order from nearest to farthest. Let F count one sequence by its number of vertices. Then $F=1/(1-zF^2)=1+zF^3$. The two endpoint sequences give $F^2$. Applying power series inversion to $F-1=z(1+(F-1))^3$ gives the displayed coefficient.

For a unique chronology at most one side can be occupied, both at the roots together and at any internal vertex. On an occupied side only the nearest child may have descendants. Otherwise internal work in the farther subtree can occur before or after the nearest child's arrow. Conversely these conditions order every arrow. Counting the empty forest and the two choices of side gives $H=1+2zH/(1-z)$ for unique histories. This yields the second formula.

## 3 · Maximal suppression on the actual eight

The full algebraic envelope of E and U has the following diameter census.

| Diameter | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|
| Shapes | 258 | 722 | 228 | 32 | 2 |

The two extremal shapes are a tree with arms of lengths 1, 2 and 4, and a diamond with leaves on paths of lengths 1 and 3 attached to the two nonadjacent diamond vertices. In each there is a unique diametral pair. Call its endpoints L and S in decreasing order of distance to the nearest branch vertex of degree at least three. The tree has one geodesic, the diamond two. On the tree there are 3,840 shortest ways to reenable the pair, yielding 728 terminal rosters, 162 with unique chronology under the stated promise.

**Shortest arrival theorem.** Every actual first arrival at diameter six takes at least eight effective hits from E or seven from U. At equality the final diametral pair was initially positive. From E the first directed hit must have been L into S. From U it must have been the sole current neighbor of L into L. These identifications depend on the final graph and launch type alone within the promise.

| Launch | Terminal shape | Effective hits | Ordered words | Distinct ordered tables |
|---|---|---:|---:|---:|
| E | Diamond | 8 | 144 | 48 |
| U | Diamond | 7 | 256 | 128 |
| U | Tree | 7 | 128 | 128 |

In particular, from **either** launch, the tree together with an upper bound of seven hits determines every directed hit in order. The tree has no nonidentity symmetry. Transporting all the words to the same terminal drawing gives exactly one string. This supplies a retrospective identification, with no selection or enactment claim.

~~~text
E       01 12 41 64 76 36 57 25
U tree  07 10 30 63 46 26 52
U rival 13 07 30 13 63 46 26 52
~~~

At E the opening pair 01 goes from distance one to six. After either U word the ordered roster is $(4,13,43,71,16,32,91,142)$. Yet the two openings differ. Even the unmarked prefix shapes are distinct within each word. A single additional hit breaks the seven-hit certificate. Elapsed time, misses and the number of effective hits cannot be read off the terminal roster. From this common roster $07,67,27,57,47$ reduce the distance between 7 and 1 by exactly one each. Only then can 71 change grade 13 to 199. This is a sharp obstruction on the difference itself.

**Finite proof and replay.** Run `python3 -B check.py | cmp - checks.log` in this directory with Python 3.12. The checker independently closes the two launch tables under the algebraic update, using walk counts for bucketing and exact adjacency-preserving bijections for equality. Every abstract walk lifts to a labelled algebraic word because the update commutes with permutations. Breadth-first search from the two extremal shapes gives distance to the target set. Any earliest word must decrease this number at every step. The checker traverses all such choices from both launches, carries the permutation at every step and tests every final identification. It verifies the three examples on actual grades, and independently enumerates the ordered-support counts and recovered precedences on paths through distance six. No saved graph data or controller is imported.
