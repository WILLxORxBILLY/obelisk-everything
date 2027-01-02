# What a fresh anonymous graph can force

[Interactive pulse and route matrix](index.html) · [Plate](plate.pdf) · [Exact checker](replay.py) · [Expected output](evidence.log) · [Previous typed service](../../relative/Continuity.md)

The E and U banks both admit a two-attempt contact that identifies its own undo from **one common binary question at each cut**. The contact is identified up to one automorphism of the opening graph. No observer sees an attempted edge, an actor class, or even the correspondence between the vertices in different frames. The strongest version of this same observation service provably fails to identify the full U implementation from Report 47 within its six-letter compiler menu.

## Contract

Start with the eight live grades in either bank. One actual step may be any of the 56 ordered contacts between distinct slots. A miss is allowed and leaves the grades fixed. At a sampled cut, take the simple graph whose edges are the current positive comparisons. Its vertices can be permuted arbitrarily, afresh, on each reading. Tests concern only the current anonymous graph. No control over which contacts are attempted is needed for their soundness.

A cut here means the actual roster at that position of the history. The theorem is an implication between facts about a trajectory. Applying it to *received* messages requires that each message really constrain that trajectory. Two free binary claims, a detached computation or reads of another roster carry no such guarantee. Similarly, one step per interval is a contract, not an implication of a graph. An extra hit followed by its inverse can always hide between two samples. No observation of the restored terminal roster alone detects this pulse.

In formulas below let $G$ be the labelled comparison matrix used in the proof, $F_a G$ its update at ordered pair $a=(i,j)$, and $[G]$ its isomorphism class. A positive attempt updates the recipient to the sum of the endpoints. Equivalently, toggle the edges from j to the neighbours of i other than j. The graph transformation respects arbitrary simultaneous permutations of the graph and pair. Permutations here are a tool of the proof, never a message to the decoder.

## A one-bit pulse

Denote the opening by $G_0$, write $H=\operatorname{Aut}(G_0)$ and let $Y=(2,3)$ in the chart of Report 47. The physical target is the orbit $O=H Y$ followed by a repetition of exactly the same directed pair. It is impossible to specify an individual named element of this orbit by anonymous comparisons. Write $D(G)$ for the sorted string of the eight vertex degrees and define

$$
 f(G)=0\quad\Longleftrightarrow\quad
 D(G)\in\{33333333,55555555,14444555\}.
$$

**Pulse theorem.** If $G_1=F_a G_0$ and $G_2=F_b G_1$, then

$$
 (f(G_1),f(G_2))=(1,0)
 \quad\Longleftrightarrow\quad
 a\in O\ \text{and}\ b=a.
$$

The first transition is a hit. The second must use the same actor and the same recipient in the same direction. It restores all eight individual values. Either step replaced by an empty interval fails the test as well, under the same at-most-one-step bound.

*Proof by exhaustive finite substitution.* The opening orbit has 24 elements in E and 32 in U. The following are all the first-step possibilities. Multiplicities are over ordered pairs.

| Bank | Opening or miss | Desired hit orbit | Other hits |
|---|---|---|---|
| E | 33333333 × 32 | 33333445 × 24 | none |
| U | 55555555 × 16 | 44555566 × 32 | 14444555 × 8 |

After the representative Y the 56 second transitions yield a string from the zero set in exactly one case, Y itself. The checker verifies the premise by the two opening tables of Report 47, computes each group by testing all $8!$ permutations and substitutes all $56^2$ pair histories separately per bank. This argument uses only the first and second anonymous degree strings. No return to the opening is assumed. Since a miss and a valid contact followed by its inverse can have the same final state, a distinction at the middle is indispensable. Inspecting only the middle cannot identify the second contact. Thus one bit from each cut is sharp for this binary service.

Y on the opening is exactly the endpoint of the nonreal preparation in Report 47. This certifies that endpoint **relative to an opening orbit**, with literal undo. It does not return an absolute signed coordinate. For example the simultaneous opening symmetry swapping 01, 23, 45, 67 sends Y to X. The opening-frame readings are +1 and zero. Nor does success on a single launch establish the 54-input counterfactual action.

### Exact fixed comparison price

Let each exposure provide a fresh arbitrary enumeration of the eight vertices. A fixed mask queries a preassigned subset of the 28 edges. Each reading must come from a single actual graph. A decoder may perform arbitrary finite computations. In this model 24 first-cut and 27 second-cut scalar comparisons are necessary and sufficient, even for a joint decoder, with worst-case total **51**. The smallest common mask on both cuts has size **27**. These are prices of scalar comparisons, excluding installation, computation and obtaining the cuts. Adaptive tap minima are left open.

For the lower bound, compare a true E pulse against two misses. The second graph is identical. At the first cut the E opening and desired graph can differ in exactly two adjacent edges. Any mask omitting two adjacent edges can be defeated by reordering. An omitted matching has size at most four. At the second cut keep the first actual contact identical. Among wrong continuations, graphs exist differing from the restored E graph by two adjacent or by two disjoint toggles. For explicit witnesses, use the canonical E adjacency rows $(14,49,81,97,134,138,140,112)$ with the lowest bit at vertex zero, and toggle 04 and 05, or 04 and 56. The first pair of toggles also witnesses the first-cut claim. Any two omissions now fail.

For sufficiency, separate the two classes on the first cut. Given first-cut success, separate the two classes on the second. A collision hiding in a missing matching requires that one canonical zero-class graph can become a one-class graph by toggling some matching. The first test rejects all such collisions over all 764 matchings of the eight vertices, including the empty one. For the common mask test, pool both cut populations, and check every possible single toggle on every zero class. None reaches a one class. This is exactly the required sufficiency criterion under arbitrary per-cut reordering. Classification on inputs outside the promised populations is immaterial.

### Exact nonlinear degree of a reusable anonymous bit

A different cost is the algebraic degree over binary scalars of a fixed Boolean function of all 28 edges, invariant under reordering on **all** simple eight-graphs. Use the same function and accept the pair of replies $(1,0)$ on both banks. Its minimum degree is **six**, or **five** when only one bank must be served. These degree results do not measure the number of paid products, nor the complexity of a noninvariant circuit defined only on a promised data set.

To see necessity of the labels, valid repetitions force the opening value to zero and the desired first graphs to one. Every wrong first contact can repeat itself and restore, forcing its first graph to zero. After Y every wrong second contact must give one. This fixes the demanded values on 13 E classes and 20 U classes. An invariant multilinear Boolean polynomial has equal coefficients on each orbit of squarefree monomials, by uniqueness of the multilinear normal form. Conversely orbit sums are invariant. No averaging by an even group order is needed.

Form the matrix of orbit sums evaluated on the demanded graph classes. Each squarefree monomial is a set of edges. The checker traverses its orbit by adjacent vertex transpositions and accumulates the evaluations by disagreement. E and U have cumulative ranks through degree four of $(1,2,4,8,12)$ and $(1,2,4,8,17)$. Neither contains its required column until degree five. The combined ranks through degree five are $(1,2,4,8,18,30)$, with the target first attained in degree six. This proves necessity and sufficiency by binary elimination. The simple degree-string formula above is an independent behavioral specification.

## Which directed words can ever be identified?

A more generous observer receives the entire isomorphism class at every cut. For a prescribed word $a_1\ldots a_m$ define $H_i$ to be the opening automorphisms fixing each of the first i ordered contacts pointwise. For the nominal matrix $G_i$, set

$$
 C_i=\{b:[F_bG_i]=[G_{i+1}]\}.
$$

**Exact orbit test.** All literal words giving these observations are simultaneous opening relabellings of the prescribed word if and only if $C_i=H_i a_{i+1}$ at every step. More generally, the number of compatible literal words is $\prod_i |C_i|$.

*Proof.* Every compatible prefix ends at a graph isomorphic to the intended graph. Transport along any isomorphism bijects its choices of the next contact with $C_i$, proving the product rule. Each element of $H_i$ preserves the labelled matrix at cut i by induction. Thus $H_i a_{i+1}\subseteq C_i$. The orbit of a whole word under simultaneous opening relabelling has cardinality $|H_0|/|H_m|$, the telescoping product of those smaller orbit sizes. Equality holds exactly when every factor agrees. In particular no later anonymous observation can remove a failed prefix. A wrong prefix yielding the right graph can always continue by a transported suffix. This uses precisely the freedom to choose any ordered pair.

An example beyond the single pulse is 01, 12, 12, 01. Candidate sizes in E are 24, 2, 1, 1. In U they are 32, 2, 1, 1. Thus even the common vertex in the first two contacts and the complete reverse are certified up to one opening symmetry. After two contacts the remaining stabilizer is trivial in E and has size two in U.

### Sharp limit on the Report 47 compiler

Restrict the *intended* synthesis to the six letters of Report 47, while the unknown actual router can still choose any of the 56 contacts. Require the directed history up to one opening permutation and the nominal action U on every one of the 54 original cuts. **No such word exists on either bank**, even allowing arbitrary length.

*Proof.* Enumerate the reachable pairs $(G_i,H_i)$, retaining precisely the letter transitions that pass the orbit test. This graph is finite. Discard vertices from which the labelled graph of the required opening endpoint cannot be reached. This pruning is necessary since the target action agrees there with Y. Finally traverse the product graph with the current permutation of the 54 literal rosters, initialized to identity. Every letter acts on all 54 rosters directly by F18. The finite closure in the checker gives

| Bank | Reachable pairs | Retained pairs | Reachable product vertices | Product vertices at the endpoint | With action U |
|---|---:|---:|---:|---:|---:|
| E | 27 | 4 | 4 | 2 | 0 |
| U | 53 | 14 | 23 | 5 | 0 |

In E the only retained paths to the desired graph are Y and YCC. Both have the single-letter action Y. The U product search includes cycles and terminates upon repeated product vertices. It tests the complete permutation against three independent specifications of U in Report 47. This argument excludes forcing the **directed word** together with that whole action. It says nothing against observations that join consecutive cuts, a different synthesis alphabet, or an implementation judged only by numerical returns.

## Reproduce

Run `python3 -I replay.py` in this directory. Only the standard library is needed. Compare standard output with [evidence.log](evidence.log). The verifier is independent of the Report 47 code. It canonically orders graph vertices by iterated neighbour-colour refinement, then tries every permutation within unresolved cells. Refinement never separates vertices related by an isomorphism. Checking the remaining permutations makes the isomorphism test exact. No group action, comparison law or compiler result is imported from another script.

Open the self-contained HTML offline. Use keys 1 and 2 for views, A for audit and S for a new display order. To test both views and reproduce the vector plate use `bash visual.sh` with Python Playwright, Chromium and pypdf. With FIGDIR set to an absolute directory this emits `anonymous.pdf` there. Without it the script regenerates `plate.pdf` here. The browser checker compares every one of the 6,272 route cells against the Python graph update.
