# Who gets to know the question?

O058–059 supply the square. B013 distinguishes information available to the encoder from evidence that arrives at the decoder. J064 distinguishes the price of a prepared answer from the cost of finding it. P033 supplies the criterion for an unavoidable distinction. C031 motivates asking who selects the command.

## One fixed domain

Use exactly the 2,880 panels of the 2+7 versus 8+11 family from [the square investigation](../../../location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/cycle/forced/Report.md). The [input copy](../../menus.json) includes the hash of its source. Each state assigns permutations X,Y,Z,W to the four binary pairs 0,1,2,3. Common output translation is invisible, so normalize X(0)=0. This leaves 6·24³=82,944 states. A literal test reads whether U(i) XOR V(j) equals d. Its mask index is 16i+4j+d. Use XY mask L from the 16 choices, XW mask 3, ZY mask 0x705a0, ZW mask R from the 180 choices. Indices below are zero based.

The receiver knows L,R and the 28 answers. The sender sees the whole state and transmits a supplement. Unless specified, the sender cannot use the masks except through the allowed hint. Require exact recovery of the normalized state, for every state and every specified panel.

| Sender access or restriction | Minimum or bounds |
|---|---|
| Both masks known, arbitrary supplement | 1 bit |
| Only R known, arbitrary supplement | 1 bit |
| Only L known, arbitrary supplement | 2 bits |
| Neither known, arbitrary supplement | 2 bits |
| A literal test list chosen for each panel | 2 tests on 2,048 panels and 3 on 832 |
| One literal list for all panels | 4 tests |
| One-bit supplement, encoder selected by a hint depending only on R | Between 3 and 20 selectable encoders, hence 2 to 5 fixed hint bits |

The last row is a bound. These masks have different sizes and geometry. None of these results decides whether a different 27- or 28-probe design separates all states.

## Reconstruction and repair

For each panel connect distinct states when their 28 answers agree. A fixed supplement works exactly when its values are a proper coloring of the union of all graphs to which that sender must respond. A monochromatic edge gives two states with the same complete receiver data. Conversely the receiver can look up the unique state matching the answer and color.

Our [independent census](../../census.cpp) formed each full answer from the four permutations. Every nontrivial fibre is a pair. Across 238,878,720 state–panel combinations there are 12,171,776 pair occurrences and 429,952 different pairs. Every panel has a collision. The code also searched literal repairs by branching on a differing test of the first unseparated pair. Any successful list must contain one. A second computation verifies [28 explicit pairs](../../core28.json) whose difference sets cannot all be hit by three literal tests.

Let b be the 64-bit XY answer word before masking. Two Boolean values are enough for all panels,

    ( [b AND 3 ≠ 0], [b AND 160 ≠ 0] ).

Both bits are ORs of pairs of literals. The census checked that at least one changes on every collision. Four states 34, 36,511, 33,214 and 78,430 form a clique, with a possibly different panel on each edge. The [six edge panels](../../square.json) were rechecked directly from their masks. This forces four labels. The clique also forces four dimensions for zero-error quantum messages with no prior entanglement, since each pair is perfectly separated by some common receiver test.

## What partial information about the panel buys

For each fixed L, the graph over all R fails a two-coloring test. For each fixed R, the graph over all L passes. Moreover **every one of the 16,110 pairs of R masks passes**, even allowing all L for both. These are exhaustive parity constraints. For each edge force its endpoint bits to have XOR one. A contradiction in a connected component is an odd cycle. Conversely assigning an arbitrary root bit and propagating the parities gives an encoder. See [mask counts](../../choice.log), [pair counts](../../advice.log) and [code](../../advice.cpp). The failed trial of putting all masks together in that log has no role in the lower bound below.

Suppose a bit depending only on R chooses between two functions of the state, each outputting one bit. The receiver knows R and therefore knows which function was used. If a triangle's three edges occur under three different R masks, those masks cannot receive the same instruction. A two-coloring of a triangle is impossible.

One such triangle consists of states 71,398, 74,071 and 77,386. With L=0 their three edges occur at R=2,64,103 respectively, in lexicographic edge order.

The [48 triangles](../../triangles-witness.json) use 32 R indices. Each witness lists the two states and the L and R indices on each edge. [Direct verification](../../certify.py) checks those equalities. Give each R index a Boolean variable. Each triple i,j,k contributes the clauses (i ∨ j ∨ k) and (¬i ∨ ¬j ∨ ¬k). A valid instruction would satisfy all 96. The [Obelisk count](../../receipts/advice-sat.json) is **zero**. The first numerical variable ordering exceeded the 50,000-state residual limit. Ordering by descending frequency reduced it to 14,398 residual states, without changing any constraint. The direct [recursive check](../../triangles.py) also finds no assignment. The [force switch](../../receipts/force-triangle.json) separately verifies the elementary three-edge contradiction with the first vertex pinned by complement symmetry.

For an upper bound, [greedy grouping](../../partition.cpp) keeps an R mask with an existing group exactly when the union remains bipartite, starting a new group on failure. The first ordering gave 20 groups. [The certificate](../../hint.txt) gives the 180 instructions, then one 82,944-bit encoder per group. [The verifier](../../verify_hint.cpp) checked all 12,171,776 occurrences against the chosen functions. These are arbitrary lookup functions. There is no implementation cost bound on their evaluation.

Pairwise availability of a code is weaker than availability of a single code that works jointly. Here even a choice between two codes cannot bridge that gap. The witness concerns one message from the panel side before encoding. An adaptive protocol, advice depending on both masks or a different family of panels is a different problem.
