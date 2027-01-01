# 29W · When a minimum exchange can be reused

Run `python3 -B replay.py` with Python 3.10+ to regenerate all four JSON objects in memory and verify every byte. The script takes no graph, policy or cycle data as input. `--record` rewrites the files. [Replay log](replay.log).

## 1. Provenance and contract

The [source receipt](source.json) pins the December 22 MASTER at Git `40b85a58275272ba094c78797fd6b204e1c877b2`. In a checkout with the historical objects, `python3 -B recover.py` independently checks two ZIP chunks, the nested archive, the original S07 text and selected line ranges. See `01-previous/Fork-Blueprint-arc.md` P03 lines 211–216 and the earlier recovery ZIP's `sources/S07.md`, especially F0016–20 and F0054–61. These are historical accounts. The implementation here reconstructs the metric following [FOUR](../../blueprint-dec21/FOUR.md) and independently checks its predictions. No claim of recovering the earlier executable follows from agreement.

Use the declared balanced wiring. Each of four letters specifies one of three direct owners. Two detour copies have binary order at each half-letter in each of three sectors. There are 81 visible words and 2²⁴ realizations per word. For old and new words x,y the matching at half i of letter j must carry xⱼ to yⱼ. Two permutations in S₃ qualify. With cyclic orientation on the owners, odd parity exchanges the detour order. Thus the hidden action is XOR. The metric sums transposition distances between successive matchings with identity anchored at both ends. It charges 0 for equality, 1 for a transposition and 2 for a three-cycle.

Any nontrivial change costs at least two per sector. Equality requires entry into a single transposition and exit to identity, hence a contiguous swap interval. The changed letters determine the swap and the mandatory span. The span must obey that same swap everywhere. Only adjacent runs of the fixed third owner allow extensions. A run of r letters offers 2r+1 endpoints. Sectors choose independently in the fresh interface.

[graph.json](graph.json) compares all 256 matching tuples per sector for each of 3,240 pairs against a separate interval test. Costs 2, 4, 6 occur 648, 2,160, 432 times. Only cost two defines links. The counts for 1, 27, 125, 343, 729 and 3,375 three-sector choices are 402, 180, 36, 6, 18 and 6. IDs index zero-based arrays. A trit triple on a 27-choice link indexes the same edge's sorted `raw` mask list once per sector. Pack sector s at offset 8s, half h of letter j at 2j+h. The entry `norm` at the same index XORs both endpoint frames into the byte.

## 2. A prepared two-sheet cover

For unique links the swap indicator uⱼ is constant on both halves. Wherever u stays fixed, adjacent equality stays fixed. Wherever it changes, the untouched neighbour must be a moved owner, since a fixed neighbour would offer another extension. With just two moved owners the equality comparison therefore toggles. Consequently

    uⱼ XOR uⱼ₊₁ = [xⱼ=xⱼ₊₁] XOR [yⱼ=yⱼ₊₁].

Let F(x) repeat the prefix XOR of adjacent equalities before each letter in both halves and all sectors. Every normalized unique action is 0 or U, the 24-bit complement. Frames telescope along walks. The 80-edge tree in [cover.json](cover.json) proves connectivity. The triangle 0000 → 1111 → 2222 → 0000 contributes U. For initial resident r at v, exactly r XOR F(v) XOR F(x) and its complement occur at each x. This gives 2²³ disjoint components. The replay takes the raw zero start at 0000, visits 162 states and checks 1,608 directed transitions. The routes via 0001 and via 2222 to 1111 cost twelve exchanges each and give complementary residents.

When all hidden positions can be requested, the two outcomes require one additional live bit given preparation and visible word. Transporting the normalized sign attains it. Without the initial component those other 23 distinctions remain unspecified. This counts actual residents, independent of whether any particular observer has access.

## 3. Identifying an unknown binary connection

An arbitrary undirected binary edge assignment modulo changes of local frame has 402−80 = 322 free bits. Zero a spanning tree recursively. Only a global constant gauge remains and it changes no chords. Cycle masks restricted to chords lose no rank since a nonempty forest cannot have all degrees even. [cycles.json](cycles.json) lists simple cycles, including chorded cycles, least vertex first and second vertex smaller than last. The fields `odd` and `basis` index each length's list. The latter adds independent rows to all earlier lengths.

| Length | Cycles | Actual reversals | New pivots | Total rank |
|---:|---:|---:|---:|---:|
| 3 | 577 | 1 | 268 | 268 |
| 4 | 2,904 | 18 | 51 | 319 |
| 5 | 19,206 | 738 | 3 | 322 |

The three `alternatives` are independent edge-flip sets invisible through length four. XOR any subset into the actual signs. Three pentagons separate them with response differences 010, 001, 100. Thus arbitrary identification costs exactly 322 independent binary loop answers and at least **1,023 link traversals** in the model of separately started closed tests with one return bit each. The displayed basis achieves 268·3 + 51·4 + 3·5. Every closed walk decomposes into simple cycles no longer than itself plus cancelling backtracks. Along any adaptive identification branch the answers must have full rank or a second connection follows the same branch. At most 268 independent rows have length below four and at most 319 below five, proving the bound. Transport to test origins, resets, preparation and actual comparison are separate. Known minimum wiring already determines the signs.

## 4. All subsets of the 27-choice links

Keep the unique graph. Of the next 180 links, allow any subset. Each has one optional letter j. Write nⱼ for its type count and S for the types present. The available counts are (48,42,42,48). Let P(t)=2ᵗ−1. Up to a common complement, the normalized menu at j is P(2j), P(2j+1), P(2j+2) independently in each sector. The replay checks this identity for all 4,860 actions.

Closed returns generate exactly the binary span of U and admitted normalized actions. Indeed unique paths can reach and leave either endpoint at only a possible complement in normalized coordinates. The triangle corrects that complement. Conversely every return adds just such vectors.

**Fresh interface.** When choices may vary on each use the rank is exactly

    f(S) = 6 |S| + number of maximal runs of untouched letters.

Adjacent menu differences isolate each of the six bits of each touched letter. On untouched letters every remaining generator is constant across each run, all sectors together. Prefix cuts at touched letters together with U generate every such run indicator by differences. This proves both directions. With actual position queries, exactly f(S) extra bits suffice and are necessary given preparation and the visible word. One may store coordinates in this return basis after frame adjustment.

Four optional links are necessary and sufficient for rank 24. [actions.json](actions.json) gives 24 individual bit returns using 0110–0210, 0100–0120, 0010–0012 and 0001–0021. Each witness gives the route, edge IDs, sector choices and successive raw registers. It goes out and back with **different** choices. True undo uses the same action again, requiring that choice to be available or recoverable. Existence of these routes supplies neither selection nor an occurrence issuer.

## 5. Reusing a fixed symmetric choice

Fix one triple per enabled undirected optional link for every traversal. Over such policies all integer ranks in the interval below are attained.

    minimum = 1 + [S intersects {1,2}]
    maximum = min over T contained in S of f(T) + sum over j outside T of nⱼ.

The compulsory U gives one. Interior letters force a nonconstant cut. Choose equal sector cuts at positions 0, 4, 4, 8 respectively to attain the minimum.

For the maximum quotient by U. Each edge is a menu of vectors. For any subset J of enabled edges, write r(J) for the rank of the union of their menus. One chosen vector per edge can span at most r(J)+|E−J|. To attain the minimum of these bounds add d = max over J of |J|−r(J) new independent dummy vectors, common to all menus. Now every subfamily spans at least its size. This guarantees an independent transversal by induction. For a nonempty proper tight subfamily solve it first. Its representatives span its whole union, so in the quotient any remaining subset still spans at least its size by applying the inequality to its union with the tight family. Lift the resulting representatives. If no such tight family exists, pick a nonzero vector from one menu and quotient by it. Every remaining nonempty subset had one spare dimension. Empty and singleton cases are immediate. Deleting at most d dummy representatives and filling missing choices arbitrarily proves attainment. Menus coincide by type modulo U, so minimizing J can contain every edge of each represented type. Restoring U yields the formula.

Changing one edge choice changes rank by at most one. Interpolating between extremal assignments reaches all intermediate ranks. With all 180 optional edges the replay exhibits every rank 2 through 24 in `policy_path`, indexed by `policy_order`. Its `fixed_basis` uses just 23 optional links to reach 24, optimal since each adds at most one dimension. Policy storage is additional. A fixed choice permits undo by link reversal. A fresh menu permits many possible returns. Neither model supplies a probability distribution or a physical selector.

**Executable extremizer.** Call `fixed_maximum(enabled)` in [replay.py](replay.py) on any subset of optional edge objects. It returns the trit triple to install at each ID. Let B span U and the normalized choices already fixed. For a candidate prefix, the same transversal theorem in the quotient by B gives the exact best continuation rank

    min_T dim(B + span of remaining menus of types in T)
          + number of remaining edges of types outside T.

Here T ranges over subsets of remaining types. Adjoin the repeated P(2j) and six coordinate vectors to represent each such type j. This spans the same subspace in the presence of U by the menu differences. Try each next triple until this bound still meets the original optimum. An optimal continuation has some first choice, so a trial always succeeds. At most 27 × 16 small rank tests per edge suffice. The replay independently ranks the resulting choices on all 256 count patterns in {0,1,4,7}⁴ and constructs a policy on the complete family.
