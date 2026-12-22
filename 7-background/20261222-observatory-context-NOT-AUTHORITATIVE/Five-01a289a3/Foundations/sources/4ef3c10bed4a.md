# Three costs of distinction and the order of repair

**An exact result for one family of the q = 32 square, and a realization theorem for general finite records.**

[Explore the four 3D views](Atlas.html) · [General Lean file](Probe.lean) · [Square proof](Frontier.lean) · [Order proof](Order.lean) · [Verification](verify.sh)

| Resource | Exact minimum for the 2,880 panels | Reason |
|---|---:|---|
| Local message, encoder told the ZW menu | 2 symbols, 1 bit | One doubleton occurs. A bit on the relative ZW table suffices. |
| One common message | 4 symbols, 2 bits | Four mutually conflicting states and a common four-coloring |
| Common literal ternary questions | 4 questions | Even a shared adaptive tree of depth three has an all-zero collision. |
| One common message **then** one literal | **3 symbols** | The message can select the question. |
| One literal **then** one common message | **4 symbols** | A four-color obstruction survives every first question. |

The two orders both fit in two fixed-length binary message bits. The order effect concerns the exact number of symbols available. A three-symbol alphabet separates the two protocols.

## 1. What the record forced

### Start with the recovery criterion

Let X be a nonempty finite state space. A nonempty family of panels i gives records Rᵢ(x). The target T(x) may be the state or any fixed observable, including a full continuation profile. All decoders know i and the initial reply. An encoder knows x. Only the local encoder may also depend on i. A common adaptive policy sees its own extra answers and has no access to i or its initial reply. The permitted literal questions q are fixed Boolean functions of x. We charge for extra information, with a worst-case zero-error requirement.

Apply `Obelisk.recovery_iff_constant_on_fibres` to the enlarged record (Rᵢ(x), extra(x)). For every pair with T(x) ≠ T(y) and Rᵢ(x) = Rᵢ(y), the extra data have to differ. Conversely those inequalities suffice, because any realized record now names a unique target. This one test gives three different optimization problems.

1. **Panel-dependent labels.** D is the maximum number of different targets over all fibres of individual panels. Pick a representative for each distinct target in a fibre. Their labels must differ. Independently number the targets in each fibre for the matching upper bound.
2. **Common labels.** Join two states if they conflict for at least one panel. A single working label map is exactly a proper coloring of this union graph G. Write H = χ(G).
3. **Fixed literal questions.** For every edge xy take the set of questions on which its endpoints disagree. A panel of extra questions works exactly when it intersects every such set. Write P for the minimum cardinality, infinite if any set is empty.

The two message costs are ⌈log₂ D⌉ and ⌈log₂ H⌉ in fixed binary bits. P counts calls to the specified library. Giving the common encoder arbitrary Boolean functions allows compound predicates that the literal library need not include.

[ThreeCosts.local_rule, shared_rule, literal_rule and finite_rule](Probe.lean) prove these criteria. The local rule uses distinct target values, so duplicate states with identical target do not inflate the lower bound.

### What adaptive access changes

Call a subset of states solvable at depth zero if it contains no conflict edge. At depth k + 1 it suffices that a single permitted question splits it into two sets solvable at depth k. Include the depth-zero sets at every depth. This recursive definition is exact by taking the root of a successful decision tree, and conversely by adjoining two subtree solutions. Solvability passes to subsets.

* **Message first.** The least alphabet size before k questions equals the fewest depth-k solvable sets covering X. Each label gives one such set. For the converse, give each state the index of any covering set containing it and run that set's tree.
* **Message last.** Minimize, over trees of depth at most k, the largest chromatic number of any leaf's induced graph. Each leaf can have its own optimal coloring because the transcript is available to the decoder.
* **Arbitrary interleaving.** With separate caps b arbitrary bits and k literal questions, one may send the arbitrary bits first. An unrestricted encoder knows the state and can simulate the full tree, concatenate its label replies, and pad to b bits. The later policy simulates the tree, consuming those bits when needed. The decoder can follow the same policy. This argument uses an unrestricted state-aware encoder. It does not give the same freedom to an encoder that must learn x by questioning it.

These are general written deductions. The square's lower bound in [Price.adaptive_lower](Frontier.lean) is stronger than a bound with separate caps. It applies to the maximum of the sum of the actual branch costs even if different branches use different mixes.

### The fixed square where the costs were measured

This is the retained 2 + 7 opposite 8 + 11 frame of the [preceding study](../Report.md). X, Y, Z, W are permutations of the binary plane. X(0) = 0 fixes the common translation. There are 6 × 24³ = 82,944 normalized states. Each literal tests one named ternary relation

    [U(i) xor V(j) = d]    with UV ∈ {XY, XW, ZY, ZW} in that edge order.

More precisely the site is 64e + 16i + 4j + d for edge e and i,j,d between 0 and 3. The [256 names](names.json) are triples in E. A panel uses one of 16 XY masks A, XW mask 3, ZY mask 0x705a0 and one of 180 ZW masks C. The supplied menus are exactly [those lists](../cover.json). A and C indices start at zero.

The [census](census.cpp) enumerated 12,171,776 panel-pair collisions, giving 429,952 distinct unordered edges. The union graph has 188,832 triangles and 3,648 four-cliques. Repeated edges are charged once. The proof needs only the explicit small [certificate](certificate.json). Its 116 listed pairs use 140 different states. [An independent decoder check](embed.log) lifts all 140 to 2,044-triple E tables with identical 6,132 named pairs. All their differences in the tested collisions belong to the square.

**Local repair with restricted access.** Represent a relative ZW table by its two zero-fixing shapes and relative offset. There are 144 possibilities. For a fixed C, no C reply leaves more than two of these tables. Number the first zero and the second one within each tied class. The assignment depends only on C and this relative table, even as A varies over all 16 choices. [Price.tag_valid](Frontier.lean) verifies these simultaneous separations in packed lanes.

Why does this recover the rest of the square? Write the origins of Z,Y,W as u,v,t. The full ZW relative table gives the Z and W shapes and u xor t. The XW answer gives the high bit of t. The fully distinguished ZY cell, together with the Z shape, gives u xor v. Thus the high bit of v is fixed. The other ZY answers give the low bit of the Y shape at 1 and the low bit of the xor of that shape at 1 and 2. With these features and A, the finite check `high_check` fixes v. This fixes u and t, and the earlier `Forced.identifyA` resolves the remaining shapes. [Price.givenC and Price.local_min](Frontier.lean) compose these steps. Every panel has an actual collision by `Forced.obstruction`. Hence the local bit is exact. The enumeration order is a supplied coding convention.

## 2. What it did NOT force

### A local bit cannot be made common

The states 203, 5735, 8646 and 9575 form a clique. In lexicographic pair order their panel IDs are 465, 320, 148, 75, 395 and 482, with ID = 180A + C. No single panel has to hide all four together. Every pairing must nevertheless be separated by the same code. The clique forbids even three labels. [Explore a tetrahedron](Four.png) · [3D model](Four.glb)

### One literal cannot reduce the common alphabet

For each of the 256 possible first sites, restrict the graph to states answering zero. Six selected four-cliques cover 247 sites. For the other nine use one chain of four diamonds. Among all 3,648 cliques, none survives the zero branch at sites 66 or 67. That last absence is an enumeration result. The lower bound itself only uses the exhibited edges.

![Four linked diamonds and one forbidden closing edge](Diamond-small.png)

In a diamond (x,a,b,y), require conflicts xa, xb, ab, ay, by. In any three-coloring a and b take two colors, forcing x and y to share the third. All four rows below occur in the same zero branch at each of the nine sites.

| x | a | b | y |
|---:|---:|---:|---:|
|32|36504|72668|10408|
|10408|70356|74580|12716|
|12716|72656|76872|6552|
|6552|36|12080|5564|

The tips force 32 and 5564 to agree. Panel A3, C87 hides that very pair, so recovery forces them to differ. These two tables disagree at 96 sites, yet all 28 initial answers and the chosen zero reply agree. The two named sites 66 and 67 are (64,314,362) and (64,318,362). [Price.four_survive](Frontier.lean) proves the obstruction for every first site. [Full image](Diamond.png) · [3D model with panel IDs](Diamond.glb)

### Three literal calls can all be silent

For a collision pair take the bitwise **union** of its two 256-bit truth tables. A zero bit means both answers vanish. Using xor here would only imply equality and would fail to certify a prescribed adaptive path.

The [59 pairs](silent.json) have this property for every triple of sites, including repeats. For each first site discard masks containing that site. For each remaining mask v, form a 256 by 256 bit array with entry v[j] OR v[k]. The intersection of the retained arrays is zero. [Price.noThreePositive, uncovered and block3](Frontier.lean) check the array rows, all intersections and their interpretation at arbitrary sites. They also check that the masks actually come from legal collisions.

Walk the zero branch of any depth-three decision tree, padding early stops. The three chosen sites determine a pair realizing that whole branch with a common initial panel record. For example sites 0, 1, 5 leave states 49 and 6577 tied under A0, C6. [Compare their 256 answers](Silent.png) · [3D arrays](Silent.glb)

The policy must be common. If it could first see the original panel and replies, it could choose a distinguishing site for the particular tied pair. The cost of that stronger feedback protocol is one literal for this family.

## 3. Exact minimum repair

### A four-unit inequality for every adaptive tree

Let a literal cost one unit and an arbitrary shared Boolean label cost two. For this square any successful tree has a branch costing at least four. If the first test is literal and the entire budget is three, follow its zero reply. A remaining Boolean label cannot color the surviving graph. Two remaining literals fail by the all-zero path. If an arbitrary label comes first, at most one site remains on either branch, say i and j after padding. On the subgraph where i is zero, the first branch can produce only one transcript, the other at most two. This would three-color a graph needing four. The empty plan also fails.

Let a,b,c,d denote replies at sites 0,1,5,7. The two Boolean labels are

    A* = a OR b           B* = c OR d.

The frozen common decoder proves that (A*, B*) separates all conflicts. Three attaining plans use four literals, two literals a,b plus B*, or the two labels. Thus with separate integer budgets k literals and b₀ free-form Boolean questions, success is equivalent to **k + 2b₀ ≥ 4**. The coefficient is specific to the frontier here. [Price.price_exact](Frontier.lean) checks the weighted lower bound and all three attaining trees.

### The order effect

| Literal allowance k | 0 | 1 | 2 | 3 | ≥ 4 |
|---|---:|---:|---:|---:|---:|
| Minimum symbols sent before the literals | 4 | **3** | 2 | 2 | 1 |
| Minimum symbols sent after the literals | 4 | **4** | 2 | 2 | 1 |

The clique and common decoder give the first column. Two or three literals still leave a collision, and one Boolean message B* together with a,b suffices in either order. Four literals suffice alone. The exceptional column is proved directly by [OrderCost.order_gap](Order.lean).

![Choosing the question with a three-symbol message](Order-small.png)

A three-symbol encoder sends 0 for code 00, 1 for 01, and 2 for 11. For code 10 send 0 if a is true and 1 otherwise. In the latter case b must be true.

| Message | Ask | Reply 0 | Reply 1 |
|---:|---|---|---|
|0|site 0|00|10|
|1|site 1|01|10|
|2|optional site 0|11|11|

A two-symbol choice followed by one literal violates the four-unit inequality. In reverse order, the zero-branch obstruction rules out every three-symbol answer, including a message chosen after seeing the reply. An [independent enumeration](selection.log) checked the decoder on every state and every distinct edge. [Full image](Order.png) · [3D model](Order.glb)

### Complete spectrum of the original three finite costs

**Written theorem.** Over nonempty systems with n states and finite P, the only trivial triple (D,H,P) is (1,1,0). The nontrivial triples are exactly

    2 ≤ D ≤ H ≤ n,          ⌈log₂ H⌉ ≤ P ≤ n − 1.

In particular the fewest states realizing any nontrivial triple is max(H,P+1). Sufficiency holds even with identity target and with the initial panels drawn from the very same binary library as the possible repairs.

**Necessity.** A largest fibre gives a clique on one representative per distinct target. A P-question reply gives at most 2ᴾ colors. A different color for each state always works. For the remaining upper bound, if a set of states still contains an edge, choose a question separating the endpoints. Both sides are nonempty. Recurse on each side, and take the union of the chosen tests, including the first one. It is a fixed set. If the two sides have sizes s and t, the size is at most 1 + (s−1) + (t−1) = s+t−1. [ThreeCosts.split_bound](Probe.lean) proves this for any relation whose required pairs are distinguishable. Empty difference sets give the separate impossibility case.

**Sufficiency.** Put r = min(P,H−1) and u = P−r. Use H core states with distinct r-bit words including the all-zero anchor and all r unit words. These choices fit since r+1 ≤ H ≤ 2ʳ. Add u leaves projecting to the anchor. The questions are the r word coordinates, the H core singletons evaluated after projection, and the u individual leaf singletons. For any additional states beyond H+u, extend these questions by zero, add singleton questions for those extra states, and include those last questions in every initial panel.

* For each core pair, read every leaf singleton and every core singleton except those two. Exactly that pair is hidden.
* Suppress D core singletons in one further panel with all leaf singletons read. Its largest fibre has size D.
* For each leaf read every core singleton and every other leaf singleton. Only that leaf and the anchor collide.

The graph is a clique of size H with leaves at its anchor and any added isolated vertices. It needs H colors. Each leaf singleton is compulsory. On the anchor and the r unit states, every other test isolates at most one of them or is constant. Separating these r+1 mutually conflicting states needs r more tests. The r coordinates and all u leaf questions attain r+u = P. This proves the full classification. [Spectrum explorer](Atlas.html) · [Five-state model](Minimum.glb) · [Small exhaustive check](spectrum.log)

### Sharp examples and the fourth distinction

* Four states suffice for **1 local bit, 2 common bits, 3 literal questions**. Use only singleton tests and let each panel suppress a pair. Every pair conflicts, and a fixed list must read all but one singleton. Fewer than four states cannot exhibit three strictly increasing finite costs in bits and calls. The [Lean proof](Probe.lean) includes the general singleton family, the four-state instance and the lower bound. For n = 2ˢ this family gives 1, s and 2ˢ−1. Both gaps can grow without bound.
* Five states suffice for **1, 2, 4** with fixed questions. Take D = 2, H = 4, P = 4 in the construction. The extra state is a leaf. Here adaptive depth drops to three. Ask the anchor's projected singleton, which splits the anchor and leaf from the other three core states. Their two branches need at most one and two additional tests respectively. The four-clique cannot be resolved with two calls because any first question leaves at least three core states together.
* **Six states are necessary and sufficient** for D = 2, H = 4 and adaptive literal depth four when initial panels are from the same library and the target is identity. For five states any 2-versus-3 question gives depth at most three by the recursive bound. Otherwise all nonconstant questions are singleton cuts up to negation. If all five singleton cuts are present, leave out two nonadjacent vertices, which exist since H = 4. The other three questions work. If one singleton is missing, call its state v. Every panel hiding two states other than v also hides v with them, contrary to D = 2. Every conflict then touches v, giving H ≤ 2. Two missing singletons would already make exact identity repair impossible. For six states take a disjoint four-clique and two-clique realized by singleton panels suppressing each edge. On the all-zero path one must test at least three states in the first clique and one in the second. Four fixed tests suffice.
* **Even (D,H,P,adaptive depth) fails to determine the ordered costs.** The six-state example has (2,4,4,4), exactly as on the square. Its message-first minimum with one question is only **two** symbols. Split each clique evenly with a bit. In each half one singleton separates the two remaining four-clique vertices, and the leftover vertex from the two-clique is isolated. The square needs **three** symbols. The missing invariant is which subsets a given question library can resolve together.

The general spectrum construction, five- and six-state arguments, and common encoder normal form above are written proofs. [spectrum.py](spectrum.py) independently checks all 550 nontrivial admissible parameter choices through nine states and the five-state singleton alternatives. The Lean files prove the general recovery and splitting rules, singleton family, and the exact square statements. They do not formalize the entire realization construction or five-to-six-state boundary.

### Verification and reproduction

The three files contain 68 explicit named theorems. Each was checked using Lean 4.36.0 with `lean -j1 -DwarningAsError=true`, one source at a time, with only local object output and no Lake builds. All printed dependencies lie in propext, Classical.choice and Quot.sound. [General axioms](Probe.log) · [Square axioms](Frontier.log) · [Order axioms](Order.log)

The independent kernel replay succeeded for [Probe](kernel.log), [Frontier](frontier-kernel.log) and [Order](order-kernel.log). The checker skips one generated unsafe implementation of the inductive constructor index, `Price.Plan.ctorIdx._impl`. No theorem is excluded. Replay counts include compiler-generated declarations. This directory's Probe.lean is the general argument. Frontier imports the **parent's** frozen Probe.olean for the particular square and its previous attaining code. The two search paths are selected explicitly by `strict` and `try`. The parent object is a supplied dependency, with [all 225 parent manifest entries checked](frozen.log).

The [canon and closed searches](routes.log) included the earlier adaptive fold tree question. That question counts signatures. Here each strategy must be a decoder on every realized record, and all counterexamples are pairs with a specified initial mask. The archive's self-check expects a different executable hash from the current engine. The [pinned baseline](pinned.log) reproduced 23 archived outputs byte for byte. The [current engine](legacy.log) agreed on all 23 parsed results. The [41 prior paired checks](controls.log) and the 16 new paired checks use the local recovery tool and the native finite engine with expected SHA-256 replay. [Witness receipts](native.json) · [Order receipts](order.json) · [Ledger](native.log)

A recovery call here measures the particular rows supplied to it, with a panel ID in the record where applicable. It cannot by itself prove an impossibility for every common encoder. The explicit graph and path arguments give those quantifiers. The witness files use zero-based state IDs. With the lexicographic six zero-fixing shapes and offsets in 0 through 3 the seven-tuple (x,z,u,y,v,w,t) has ID

    ((24x + 4z + u) · 24 + 4y + v) · 24 + 4w + t.

[verify.sh](verify.sh) checks the retained hashes and ledger in the original workspace. Its full mode invokes each of the single-file checks, native replays, enumeration, witness embedding and offline browser verification. The original parent and q32 files, toolchains and frozen native tools remain external dependencies. The interactive viewer opens offline with no server. The [browser test](browser.log) exercised 256 first sites, 24 three-site samples and four mobile views. The universal three-question result is proved separately in Lean. The [five GLB files](mesh.log) use the exact displayed node and edge coordinates. Only the four arrays in the silent-pair view have coordinate axes with mathematical meaning. Distances in the graph and protocol layouts are illustrative.

## 4. Next foundational reduction

The order effect identifies a specific missing datum. At depth one, a subset is solvable precisely if one literal separates **all** its internal conflicts, or it contains no conflict at all. Thus a three-symbol message before one question asks for a cover by three such subsets. A three-symbol message after a question asks for one cut whose two sides can each be three-colored. The square separates those two properties.

The next reduction is to determine how small a same-library system can retain the entire ordered table above. The six-state example shows why matching the four scalar costs alone is inadequate. For a finite attack, track the inclusion-maximal subsets solvable by one permitted cut. Test a proposed cover against the collision graph, then require a four-color obstruction on a side of every candidate first cut.

This study concerns the 2,880 fixed initial panels only. The four extra questions repair all of them simultaneously. They give no four-question lower bound for a designer free to replace the initial 28 questions. The earlier unrestricted E interval of 229–231 and the [previous open allocations](../open.json) are unchanged by these results.
