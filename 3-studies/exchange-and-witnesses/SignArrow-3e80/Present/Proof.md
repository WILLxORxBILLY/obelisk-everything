# The present without a pointer

### When a subsystem can read its layer, and why a layer need never pass

There are three questions. Which depth does a given record encode? Can independently constructed records belong to one consistent layer? What makes a particular record current? The first two have exact answers in a counted matching construction. The third is independent of its pairing equations.

[Interactive diagrams](index.html) · [Lean proofs](Present.lean) · [Exact enumeration](verify.py)

## The model and the recovery law

Take two perfect matchings forming one alternating cycle on 90 occurrences. Compare any two matchings by pairing opposite occurrences on each alternating component, including doubled edges. Denote the result by ★. Use proof coordinates Rᵢ pairing eₓ to oₓ₋ᵢ modulo 45, with the two generators R₋₈ and R₈. Any such cycle admits these coordinates because 16 is a unit. Two steps translate by j−i. The half-length m=45/gcd(45,j−i) is odd, so the opposite index i−(m−1)(j−i)/2 is the modular midpoint (i+j)/2. The comparison family contains all 45 indices, since six balanced levels already give 65 successive terms with invertible increment.

A finite full binary tree describes one expression shape. Independently label each leaf by either generator and count every assignment once. Equivalently put equal independent weights on the two choices. The record is the exact root histogram, optionally normalized. Height means greatest root-to-leaf edge count. A balanced tree of depth d has every leaf at distance d from the root. Distances here count edges of the expression. They do not measure physical duration. Independence excludes shared random leaf values. Results about histograms require the specified readout, which is definable from a tree and the pair but is not an axiom requiring physical storage or sampling.

Every collision and repair statement below uses **[Obelisk.recovery_iff_constant_on_fibres](../Obelisk/Recovery.lean)**. An exact decoder on reachable readings r exists for target T iff r(x)=r(y) implies T(x)=T(y). Apply the same theorem to (r,s) if a label s can be saved before a merge. The largest number of targets sharing a reading is the minimum label alphabet. Those targets require distinct labels, and numbering the targets separately within each fibre attains the bound. A label derived only from the merged reading cannot help.

## 1. The one-endpoint clock theorem

**Every endpoint has a three-class view whose exact frequencies determine the number of leaves of any expression tree, even when its shape is hidden.**

Fix one endpoint. Its possible partners form a 45-cycle under the product of the generators. Take the three orbits of the cube of this product on the partner side. These are precisely residue classes modulo three. Exchanging generators reverses the cycle and preserves the partition. The partner given by the comparison of the generators identifies the center class. The other two are interchangeable. This partition can be constructed from the original wiring. It is an additional access assumption to make its histogram available to a subsystem. A single actual partner does not supply that histogram.

In center-relative coordinates the leaf gives counts (0,1,1). Modulo three the midpoint is the negative of the sum. Two child tallies (a,b,b) and (c,e,e) therefore give

    (ac+2be, ae+bc+be, ae+bc+be).

Both total a+2b and signed gap a−b multiply under this operation. At the leaf they are 2 and −1. By induction any tree with L leaves satisfies

    a+2b = 2^L,       a−b = (−1)^L.

For normalized frequencies the absolute difference between center and either outer class is 2^(−L). Thus

    L = −log₂ |p_center − p_outer|.

Equivalently use max minus min across the three frequencies, without naming any class. With the center identifiable, its exact probability alone suffices because p_outer=(1−p_center)/2. Balance gives d=log₂ L. At depth three the three counts are 86,85,85. At depth 13 the normalized gap is 2^(−8192). This exact observable is not a bounded-precision experimental clock.

The same quotient proof works for any single alternating cycle of odd half-length divisible by three, since the generator difference is invertible.

## 2. The compulsory meeting theorem

Suppose two incoming records are balanced, with depths i and j and independent assignments from the same generators. Their comparison has 2^i+2^j leaves. Its ternary signature agrees with some balanced depth k precisely when

    2^i + 2^j = 2^k    ⇔    i = j  and  k = i+1.

When i<j the sum lies strictly between 2^j and 2^(j+1). The other unequal case is symmetric. Equal inputs give the next power. Thus a meeting required to stay in the balanced family fixes both synchrony and the successor. The pairing operation itself also accepts unequal depths.

**Local-to-global statement.** At every internal node test only whether the output leaf count read from the ternary signature is a power of two. Every test passes iff the entire tree is balanced. For sufficiency apply induction to both children and the displayed equality at their parent. Necessity follows by inspecting balanced subtrees. One pass/fail flag propagated from below suffices in addition to the exact counts. Checking the root alone fails even for the four-leaf tree with children of sizes one and three.

For a network of stipulated product comparisons, each accepted edge from a child to its parent increases the grade by one. Along a directed path the grade difference equals path length by induction. Hence all paths with common endpoints have equal length, and no positive directed cycle is possible. On a connected component, two such integer gradings differ by a single additive constant, since their difference is equal at adjacent vertices. Generator leaves fix the constant. These claims concern the specified directed composition network. The original pair has not acquired a physical direction of time.

**Cost of universal synchrony.** For n admissible depths 0 through n−1, consider the target response function that accepts precisely the partners of the same depth. Any two distinct depths give different answers against the first depth itself. By Obelisk.recovery_iff_constant_on_fibres, an independent deterministic sender with no other depth-dependent reading must distinguish all n values. Sending the depth attains n labels. The result holds for each sender, even with a free joint receiver. A fixed finite alphabet cannot support every depth exactly. A single preselected equality question is weaker.

## 3. The first hidden height theorem

**On the 45-matching family, the full exact output distribution of a balanced depth d certifies balance for 0 ≤ d ≤ 12. At d=13 the possible true heights are exactly 13 and 25.**

This comparison is among all finite full binary expression trees over the same two generators with the independent assignment convention. It includes normalized outputs. By §1 any competing tree must have exactly 2^d leaves. The leaf-only case d=0 is immediate.

Write k for a leaf's distance from the root. Each such leaf contributes an independent ±8·2^(−k) modulo 45 to the final index. For any integer f the expected value of exp(2πif·index/45) factors by independence as

    product over leaves of cos(2π f · 8 · 2^(−k) / 45),

with the powers of two inside the cosine interpreted modularly. Choose f so that f·8·2^(−d)=22 modulo 45. Every leaf weight in this test is a unit. Among nonzero residues the absolute cosine is maximized exactly at 22 and 23. They lie half a residue from 45/2, while the closest allowed residues to zero are a full residue away. The balanced product saturates the bound on every factor. Equality of histograms therefore forces every competing factor to attain the same absolute maximum. Equivalently 2^(k−d) = ±1 modulo 45. The powers for exponents one through twelve are

    2, 4, 8, 16, 32, 19, 38, 31, 17, 34, 23, 1.

Hence every k is congruent to d modulo 12. Conversely under this congruence the modular weights agree exactly, so equal leaf count gives equal distributions. This establishes a complete test for equality with a balanced histogram at any depth.

**Counting shapes.** Let s be the representative of d modulo 12 in 1,…,12. All nodes before level s must branch. At level s each of 2^s slots either terminates or branches for a whole block of twelve levels. Each expanded slot replaces one leaf by 4,096 leaves. Repeating this description gives the exact count

    2^d = 2^s + 4,095 E

where E counts expanded slots. For d≤12, E=0. At d=13, s=1 and E=2. Expand both first-level slots and the tree is balanced. Expand only one, then one of its descendants twelve levels lower, and the tree has the following leaf profile.

| Leaf depth | Balanced | Uneven |
|---|---:|---:|
| 1 | 0 | 1 |
| 13 | 8,192 | 4,095 |
| 25 | 0 | 4,096 |

There are no other heights. The uneven tree has an internal meeting at depth 12 between a single leaf and a 4,096-leaf subtree. Their sum 4,097 fails the local test. Yet the final 45 integer counts are identical because 2^12 = 1 modulo 45. The direct check in verify.py constructs these trees separately by recursively combining histograms. It does not iterate through 2^8192 individual assignments.

**Exact repair.** Apply Obelisk.recovery_iff_constant_on_fibres to the root histogram and true height on this fibre. The displayed pair supplies an equal reading with distinct heights. The expansion count proves that only two heights occur. A single saved bit reporting whether all local tests passed separates the two targets. Thus the minimum auxiliary alphabet is two, even for a receiver with all 45 final frequencies. It need not tell which particular slot was expanded.

### The hidden height spectrum theorem

For any d≥1 the same expansion picture gives all possible heights, not just the first ambiguity. With B=4,096 and E=(2^d−2^s)/(B−1), the heights are exactly

    d, d+12, d+24, …, s+12E.

Indeed h blocks below the s-level slots permit at most 2^s B^h leaves, so h≥(d−s)/12. A longest chain needs h expansions, hence h≤E. For any h in this interval, expand a single chain h times, then expand any remaining leaf above the depth limit until E expansions are used. If there were no such leaf the entire forest would be full to the chosen limit, whose capacity is at least the required count. Each move adds exactly B−1 leaves. This proves attainment.

By Obelisk.recovery_iff_constant_on_fibres the exact minimum number of labels to recover true height on that balanced-output fibre is 1+E−(d−s)/12, obtained by numbering the possible heights. At d=14 there are four heights, 14, 26, 38 and 50. At d=25 there are 8,193 heights, from 25 through 98,329. The exact root distribution can therefore conceal arbitrarily large variation in the amount of nesting.

## 4. The unpointed present theorem

Call a record internally readable for a target if a decoder of that record alone suffices. This gives an operational question. It makes no assumption about consciousness.

Construct the static collection of all finite expression trees, their assignments, their evaluations and their histograms. Include every balanced layer, every synchrony answer and every successor equation. This is one consistent mathematical structure. Restricting to balanced trees and their legal equal-depth joins also gives a static collection satisfying all the local tests. No current layer is needed.

To ask whether the structure identifies a current layer, consider the same collection with an extra designation j, and let a subsystem read everything except that designation. For two possible designations the reading is identical. By Obelisk.recovery_iff_constant_on_fibres the target j is unrecoverable. On n possible designations the exact minimum repair is n labels because the sole fibre has n targets. A distinguished base layer is definable, and one can always define a rule selecting it. Such a rule does not prove that this layer is presently occupied.

A different subsystem given a particular certified histogram does have a unique local depth. Even then, holding that record fixed preserves its answers on all fibres. Another model executes a new legal equal-depth join. Its successor depth must be one larger by §2. Both models satisfy the comparison identities. Requiring an execution excludes the first model by an added premise. A function describing the successor for every input can be fully defined without being invoked.

**Therefore a checked interaction determines the relation between two local presents, but the pairings do not demand that either present be instantiated or that another interaction happen.** The balanced progression also admits recovery of the previous depth by subtraction when positive. There is no necessary irreversible loss in the grading itself. No statement about subjective experience follows from an operational decoder.

## Verification boundary

[Present.lean](Present.lean) proves the tally product identities, leaf-count invariant, local-to-global balance theorem, successor law, path law, finite synchrony and pointer prices, the unpointed obstruction and stationary extension, modular period, first expansion arithmetic and normalized two-height repair. It imports [Arrow.lean](../Arrow.lean) and [the recovery theorem](../Obelisk/Recovery.lean). The geometric identification, extremal cosine step, general height spectrum and its application to actual histogram fibres are written proofs. The Lean two-height price uses the already reduced two-target model.

[verify.py](verify.py) checks all 2,025 comparisons by traversing the matchings, all 540 origins for the frequency congruences through the first threshold, the 45-coordinate integer equality and the ternary counts. [test.js](test.js) checks the diagram controls in a mock DOM. The default rendered page was inspected in Chrome. Run `sh check.sh`, `python3 verify.py`, and `node test.js` here. All browser data are embedded. The local Lean invocation uses 4.36.0, one job and warnings as errors.
