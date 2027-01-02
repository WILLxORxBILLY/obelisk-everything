# Four tests, two bits

**Three allocations remain at 27 probes. At 28, the smaller opposite pair now needs at least ten.** In the square with some opposite pair costing at most nine, the exact minimum is 29. This gives 231 for E under that restriction. The unrestricted E minimum is still between 229 and 231.

The sharp local result concerns the last 2 + 7 versus 8 + 11 family in the coordinates below. Every panel in it has two-state ambiguity. A single common code for all 2,880 panels needs exactly **two Boolean bits**, while a single common list of literal ternary questions needs exactly **four questions**.

[Rotate the clique and try all 16 assignments](CliqueProof.html) · [Interactive 3D atlas](Forced.html) · [Lean](Probe.lean) · [Allocation ledger](ledger.csv) · [Open cases](open.json) · [Replay](verify.sh)

## 1. What the record forced

For a record R and a target T, the theorem `Obelisk.recovery_iff_constant_on_fibres` says that exact decoding on realized records is equivalent to T being constant whenever R agrees. Apply this with the normalized square state as the target. The [previous reduction](../Report.md) identifies this target with the unknown part of the named composition table on this component. Four permutations X, Y, Z, W act on the binary plane, and X(0) is normalized to zero. The count is 6 × 24³ = 82,944. All 256 questions have the form

$$[U(i)\oplus V(j)=d],\qquad (U,V)\in\{XY,XW,ZY,ZW\}.$$

A bit at position 16i + 4j + d of an edge mask asks this question. The allocation order is S = XW, T = ZY, A = XY, C = ZW. The first two are opposite. The four-word record stored in the certificates uses **A, S, T, C**. The independent components of E contribute 202 fixed tests. The [embedding check](embed.log) reconstructed 127 distinct full E tables used in 78 witness pairs. Each has 2,044 named triples, the frozen 6,132 named pairs and a successful rank round trip. For each witness, the answers agree on every selected question and every difference lies in the square.

| Square budget | Open before | Eliminated by domain tests | Eliminated by joining | Open now |
|---|---:|---:|---:|---:|
| 27 | 26 | 9 | 14 | 3 |
| 28 | 55 | 0 | 9 | 46 |

The surviving 27 allocations are **(6,6,7,8), (6,7,6,8), (6,7,7,7)** up to square symmetry. For 28 the newly eliminated allocations are

| Smaller opposite pair | Other pair |
|---|---|
| 2 + 7 | 8 + 11 |
| 3 + 6 | 8 + 11 or 9 + 10 |
| 4 + 5 | 9 + 10 |
| 2 + 8 | 8 + 10 or 9 + 9 |
| 3 + 7 | 7 + 11 or 8 + 10 |
| 4 + 6 | 8 + 10 |

Together with the [prior 83 exclusions](../ledger.csv), that is **92 of 138** at 28. Counts here concern allocations. They are different from the numbers of masks, aligned placements and answer words.

### How the cycle rejects distributed partial distinctions

**Keep a single frame.** Start from the frozen weight caps in [the earlier sieve](../sieve.log). The [domain calculation](new.cpp) uses complete small menu lists and generates larger ones with the [previous enumerator](../scarce.cpp), retaining every mask below the corresponding maximum fibre cap. Choose the largest of the twelve coordinate slices, put it first, and normalize its two remaining coordinates. Expand the possible choices of which axis plays the output role. Permuting positions and output symbols on a single edge preserves its local table statistics. Each permutation of four output symbols is affine on the binary plane. At assembly time, only one linear map can be used across the connected square.

A local edge has 144 relative tables, indexed by two zero-fixing shapes and one offset. For every menu record the histogram of distinct words by weight and the largest word fibre m. On a fixed pair of opposite edges a largest pair of word fibres leaves 4m₁m₂ states, with the four choices for the relative translation of the two components. Every remaining question is true in exactly one translation of each pair. For t remaining tests let h be the convolution of the two remaining word histograms. Injectivity therefore requires, for every integer k with 4k > t,

$$
(4k-t)m_1m_2 \le \sum_{i<k}(k-i)h_i .
$$

Indeed the left side sums k minus the weight of every selected word. Distinctness bounds this by the sum of the positive contributions of all available words. The code also enforces the opposite inequality with the two edge pairs interchanged.

**Propagate real collisions.** For each endpoint, record changes of shape and origin that can go unnoticed with its neighbour fixed. There are 84 unordered possibilities including six identities. The [edge relation](../arc.cpp) generates the allowed simultaneous changes by intersecting equal-answer pairs of tables, with all four ways of sharing the offset change. If one such change survives both adjacent edges, two states agree on the cycle with the remaining vertices fixed. The [reverse search](prune.h) propagates lack of support back to each neighbour. A trie skips subtrees whose common bits already conflict. These are necessary tests, so passing them only keeps a candidate for further checking.

Normalize S and T with independent input permutations and translations, keeping all six relative linear orientations modulo the common linear action. Their endpoints are disjoint. The remaining two edges absorb the induced changes. For A and C the [alignment index](index.h) applies the *same* symbol map at both ends of each edge. Position permutations are retained up to their action on positions used by S and T. At a fully read cell any three of the four equality questions give the same equality partition.

**Intersect the ambiguity sets.** For a fixed S,T, form all pairs of distinct relative A tables left indistinguishable. Project them to X rows used by S and Y columns used by T. Equality of the projection gives one common translation on all those positions, which can be absorbed into the unconstrained offset. This is why one representative suffices. For each hidden pair on C, test both orders of that pair and all 16 choices of old and new cross offset. If S and T also agree, the two full states collide. Each C pair excludes a set of A choices. Their union must miss at least one A choice for C to survive.

[Direct loop](join.cpp) · [Inverted index](quick.cpp) · [Projection and compatibility](../compact.h) · [Detailed counts](ledger.log)

The inverted index stores the A groups containing each projected ambiguity. A bitwise union over compatible ambiguities gives the same rejection set as testing each group directly. A nonempty survivor triggers a direct full check. Across the two budgets the completed joins considered **3,132,483** relative S,T arrangements. **13,847** reached the final join, accounting for **496,254,096** C placements including duplicates. The ledger counts only finished allocations.

### The last 2 + 7 versus 8 + 11 family

After the necessary tests there is one orbit each for S and T, six for A and nine for C. The [two relative arrangements](a.log) are S = 0x3 with T = 0x703c0 or 0x705a0. The former has no aligned A. The latter leaves 16 literal A masks and 180 C masks. The product of these two lists includes every surviving placement in this frame. The statements below quantify over that whole product, even if a panel could be rejected by another preliminary filter.

## 2. What it did NOT force

Every one of these 2,880 panels fails to recover the square. In [Forced.obstruction](Probe.lean) a family of 44 rectangles of A and C menus covers the product. Each rectangle has a specific pair of distinct states with equal records. The test XY(0,2) = 2, site 10, separates every designated pair. On actual full panels this test still leaves **at least 1,464** colliding pairs. Selecting one example from each bad fibre can underestimate the repair cost.

A sharper obstruction comes from allowing the same four states to meet on different panels. The strings below give the four outputs in input order.

| State | X | Y | Z | W | Shared bits |
|---|---|---|---|---|---|
| A | 0123 | 1032 | 0123 | 2031 | 10 |
| B | 0213 | 1302 | 3102 | 3201 | 11 |
| C | 0213 | 3102 | 1302 | 2103 | 01 |
| D | 0321 | 3210 | 0312 | 2103 | 00 |

The [rotatable clique](CliqueProof.html) lets you try every one-bit labelling. Its six edges link to the corresponding witness panels. The menu indices in the viewer start at 1. In order AB, AC, AD, BC, BD, CD, the pairs (A index, C index) are (2,151), (3,124), (1,144), (1,88), (3,105), (3,36). The decoder is told which panel is in use. The shared code must be a function of the state alone. Each pair collides somewhere, so a common code must take four distinct values on these states. This proof uses no restriction on how the decoder works.

## 3. Exact minimum repair

| What may be supplied | Exact additional cost on this normalized family | Evidence |
|---|---:|---|
| A bit for the two states of any of the 44 designated witnesses | 1 bit, same literal site 10 works | Lean |
| Any code allowed to depend on the panel | 1 bit on every panel | Full word enumeration and fibre criterion |
| One state code shared by every panel | 2 bits | Lean |
| Fixed tests chosen separately for each panel | 2 tests on 2,048 panels, 3 on 832 panels | Full word enumeration and exact search |
| One list of fixed tests shared by every panel | 4 tests | Lean |

**Why the costs differ.** [Enumerating every word](augment.log) gives between 2,680 and 6,200 unordered collisions on each panel. For all 2,880 panels the collision count plus the number of distinct words equals 82,944. A fibre of size n contributes (n−1)(n−2)/2 to the excess above this equality. Each summand is nonnegative, so every realized fibre has size one or two. An arbitrary bit chosen separately on each panel can split every doubleton. The clique shows why that bit cannot have one definition across the family.

**An explicit common code.** Supply two Boolean values

$$
b_0=[X(0)\oplus Y(0)\in\{0,1\}],\qquad
b_1=[X(0)\oplus Y(1)\in\{1,3\}].
$$

These are the ORs of XY tests (0,1) and (5,7) in site numbering. Their physical names are {64,267,331}, {64,271,331}, {64,271,335}, {64,287,335}. The record alone leaves the following information to be inferred.

1. Since X(0) is zero, the two bits tell the high bit of Y(0) and the low bit of Y(1). T asks both odd values of Z(0) XOR Y(1) and both even values of Z(0) XOR Y(2). Hence it gives the low bit of Y(1) XOR Y(2). These data and A force Y(0). This is the first implication of `identifyA`.
2. T reads Z(1) XOR Y(0) exactly by asking three values. Thus Z(1) is known. The low bit of Z(0) follows from the first T cell and the low bit of Y(1). S gives the high bit of W(0). Consequently the low bit of Z(0) XOR Z(1) and the high bit of Z(1) XOR W(0) are both known.
3. These two bits together with C identify the entire ZW relative table, by `identifyC`. With Z(1) fixed this recovers Z and W. Now Z(0) XOR Y(0) is fixed, so the first two T cells resolve the last possible A ambiguity, by the second implication of `identifyA`. The state is unique.

In the Lean certificate, `lanes` packs 180 masked words into separate 64-bit blocks for each relative table. `lane_check` checks each block against its actual C mask. `spread_sound` proves that a set bit after six rounds of shifting and OR has a source in its own 64-position interval. Thus `apart_check` proves a difference in **every** slot whenever distinct tables agree on the two supplied side bits. This gives the universal implication in step 3.

**Why no three literal probes suffice.** A collision of p and q requires a new test where their two complete 256-bit answer words differ. For a proposed panel extension, every such difference must be hit. A question which misses the first difference cannot help with that pair, so one may branch on a question in it. Retain the differences that it misses, choose a second question the same way, and intersect the remaining differences. A third test works precisely when this last intersection contains a site, or when no differences remain. This accounts for all orders of fixed questions, including repetitions.

[The 28-pair certificate](core.json) suffices to make every branch fail. The Lean theorem `lower` sends an arbitrary triple of sites to a panel and a pair that still collide. `common_four` proves full-state sufficiency of sites 0, 1, 5, 7. The independent [enumeration and repair search](demand.cpp) found 279,208 distinct difference masks over the full product. The [panel ledger](augment.log) gives A and C masks in hexadecimal, pairs before and after site 10, distinct original words, distinct demands, optimal added count and four hexadecimal extension masks. Its final line summarizes the union.

**Restricted square minimum.** The earlier [29-question decoder](../../Probe.lean) uses 3 + 3 on one opposite pair. If a smaller solution with some opposite pair costing at most nine existed, padding the other pair to total 28 would preserve recovery and that small pair. All such allocations have been excluded. Therefore the restricted square cost is exactly 29, giving 231 fixed probes for E under the same restriction.

### Verification boundary

* [Probe.lean](Probe.lean) imports Obelisk. `criterion` applies `Obelisk.recovery_iff_constant_on_fibres`. `obstruction` proves failure on the full literal product. `bits_min` proves the two-bit minimum. `lower` and `common_four` prove the four-test minimum. See [axiom listings](Probe.log), [kernel replay](kernel.log) and [version](version.log).
* [Native witness replays](native.log) and [all 16 one-bit clique assignments plus the two-bit code](cliquenative.log) use the local recovery tool and the pinned core finite step with a checked SHA-256 rerun. The witness records include their index. Clique records include the actual A,C menu indices. Each native call tests only the finite rows supplied. The universal quantifiers are handled in Lean. [Full receipts](native.json) · [Clique receipts](cliquenative.json) · [Prior controls](controls.log) · [Canon route checks](routes.log).
* The input classification, coverage of placements by menu enumeration, orbit reductions, joins outside the stated product, per-panel counts and embedding into E are computer-assisted results outside the kernel. The two-bit and four-site results are in the specified common frame. An arbitrary relabelling transports the tests along with the frame. A single list for a union over all independent relabellings would be a different claim.
* [verify.sh](verify.sh) rechecks the retained evidence. The `local` option regenerates the 2,880-panel branch from the frozen small masks. The `full` option regenerates all 32 newly excluded allocations. Those two options compile the finite checkers locally, with zero Lake builds. Both can take substantially longer than the basic audit. The scripts expect the original workspace layout and read-only toolchain caches. Browser checks use the bundled Node dependencies and Chrome Headless Shell. Set BIN to an existing headless shell executable if its location differs. The visualizations themselves run offline in a browser.

## 4. Next foundational reduction

The three remaining 27 allocations all have a six-test edge. A useful next target is to classify the endpoint changes of a six-test menu that can be supported by both neighbours **in the same frame**, then retain the compatible off-diagonal boundary pairs. A collision assigned to only one side of the square cannot establish a lower bound on the other side. The same simultaneous compatibility issue remains at 28, including 7 + 7 opposite 7 + 7. The partial run on 3 + 7 opposite 9 + 9 is excluded from the elimination counts.

**The unrestricted square cost remains in {27, 28, 29}.** The shared-code result measures the cost of supplementing a prescribed incomplete panel. A new panel can spend its budget differently.

### Reproduction notes

The [manifest](SHA256SUMS) covers the report, visualizations, code, proof and retained receipts. The [local regeneration](regen.log) matched both the original aligned-menu join and the optimal repair counts on all 2,880 panels. The rank-ten setup and the previous 200 checksummed files are dependencies of the workspace replay. [The packaged study](Forced.zip) includes the offline viewers and the retained evidence. Extract it as a single directory so the links between the two viewers work. The frozen workspace and the browser executable are external dependencies for rerunning the verification scripts.

The discovery scripts for the small certificate and clique are optional. Running the demand search writes a binary difference file for `transversal.py`. The graph search reads the same A and C menu lines as the demand search and writes a graph for `project.py`. The Lean proofs check the resulting explicit witnesses independently of those discovery heuristics.
