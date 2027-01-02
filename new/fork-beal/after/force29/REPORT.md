# Report 29 · What must survive between two executions?

[Interactive atlas](atlas/index.html) · [Evidence and replay](README.md) · [Handoff](HANDOFF.md) · [Source ledger](pins.json) · [Report 28](../shared28/REPORT.md)

**One more retained bit can save two paid changes, even when the narrow message already determines every future answer.** The theorem below gives the exact cost of this effect at every size for the two intersecting affine spaces of the historical SAT experiment. The lower bound lets all products share earlier work, and lets the compiler choose the labels and their meaning. The narrowest boundary determines the price even on a chain of arbitrarily many fresh receivers.

## 1. Start with the failure of Force

Use the [December 21 procedure](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e5cac119df8b72cd8a64168e90d304a7f189ae82/algorithm-20261223/ALGORITHM.md) ``2.1–2.4, 4.1 and [Report 28 H1–H4](../shared28/historical/README.md). Take a ≥ b ≥ 2 and c ≥ 0. Write n=a+b+c. Admit all binary prefixes x=(u,v,z) in those block sizes. Opposite nonzero arms are forbidden by the ab clauses ¬uᵢ ∨ ¬vⱼ. Two copying clauses per position require the suffix y to equal x. Ask jointly for the acceptance bit at every possible y. The source has 2n variables and ab+2n binary clauses. Direct literal serialization uses O((ab+n) log(n+2)) bits.

* The record “a completion exists” gives yes at both 0 and 1. At suffix 0 they disagree. The answer is split. An empty fibre is a separate refusal.
* Every live prefix has a different singleton answer row. All rejected prefixes have the zero row. Restricting a row by another suffix bit preserves equality, so this is already the least continuation-closed repair. The retained record must represent **exactly** this partition, including one common rejected label.
* [Core](core.py) runs the original Swift collision, repair and decision routines on the literal cases, with the available supplement menu explicit. In the [native construction](program.py), disjoint positive pairs pᵢ,qᵢ have self-silent comparisons and no cross charge. Form the case as a sum of p ports by `other`, compare with each q port and obtain x by the existing pairing law. The sender sees just those results and unit. The receiver sees only the sent record and constants. Tests use the suffix columns computed from clauses. No specification column enters as a paid input.

The 116-byte [14-clause fixture](../shared28/historical/cut221.cnf) has 32 prefixes, 14 live answers and 15 required classes. Four bits suffice to distinguish them. The best four-bit sender uses six products. The fifth bit lets the sender **and** the receiver each save a product.

| Boundary | Sender | Fresh full receiver | Total products | Native program |
|---|---:|---:|---:|---|
| 4 bits | 6 | 10 | 16 | [Minimum](Minimum.obl) |
| 5 bits | 5 | 9 | 14 | [Extra](Extra.obl) |

[All assignments and collisions](exception.json) · [Prices across 50 sizes](atlas/price.png) · [Raw clause grid](atlas/clauses.png)

## 2. Exact theorem for arbitrary shared products

Charge one for each binary `change`, allow affine expressions including `other`, constants and reuse at zero product price. Count total logical products in straight-line programs. Temporary wires do not cross the boundary. Set

    s = (2^a + 2^b − 1) 2^c     live rows
    m = a+c+1                    minimum width for the s+1 labels
    h = a+b−4                    minimum hidden rank for the complete bank.

Let r be the affine dimension of the attained message words. All r from m through s occur. The least sender cost at that rank is **h+r+e(r)**. For **every** exact message of that rank the least fresh cost to output the full literal suffix bank is **s−r**.

| Geometry | e(m) | e(m+1) | e(r) for r≥m+2 |
|---|---:|---:|---:|
| a>b or c=0 | 1 | 0 | 0 |
| a=b and c>0, except below | 2 | 1 | 0 |
| a=b=2 and c=1 | 2 | 0 | 0 |

For any nonempty chain of such boundaries of minimum allowed width w, w<m is impossible. Otherwise the exact total is **s+h+e(min(w,s))**. Cut at a narrowest boundary to get the lower bound. Attain it by relaying the optimal record unchanged. The cost of moving the bits still accrues at each hop. Invertible affine changes of inputs and messages preserve the price. In particular this covers two affine arms meeting along a c-dimensional space and jointly spanning the ambient space. Splitting rejected rows, preserving error histories, allowing side information or requesting only one output changes the problem.

**Proof route.** [Saturation ``1–4](Saturation.md) keeps one selected point on each arm alive while eliminating products by restrictions. With a tight budget every wire becomes affine on their common terminal plane. Erasing earlier supported pivots forces two separated masks and forces actual intermediate products to belong to individual arms. A mixed shortcut passes the first balance check and fails on the first pivot that has to separate the opposite arm. [Free](Free.md) lifts the argument to every affine graph of the common bits. At equal arms an extra hidden gate can be removed by fixing its first operand involving a common bit, paying close attention to the order of evaluation. In the other case a forbidden quarter of the label cube can finance at most one exceptional position. It works exactly at (2,2,1). Every projection to four bits then collides. The proof includes the explicit five-product formula.

The receiver statement has a wider use. On M distinct attained words of affine dimension r, writing a basis of all functions costs exactly M−1−r. Each product adds at most one independent function. Multiply a current basis element by a transmitted coordinate whenever that increases rank. If this stops early the span is closed under all coordinates and already contains every point indicator, a contradiction. Here the unit and the live suffix answers span the whole function space. This gives a constructive receiver and allows the sender to move any number of these independent steps upstream. [Detailed growth and bounds](Saturation.md#6-exact-cost-of-forgetting-the-intermediate-wires).

The narrow emitters use O(n) Boolean operations, O(n) buffered bits and O(log(n+2)) counter bits. The general basis search can use O(s²) working bits and O(s⁴(m+2) log(s+2)) bit operations with indexed pivot scans. Add O(s² log(s+2)) bits for affine instructions and O(n 2^n) bit work for a streamed literal directory. These are upper bounds. A single requested suffix admits a linear test. Pruning the present SAT question on this family needs just two labels at every depth. Thus expensive literal output coexists with simple uniform decision. See [F06 and F08](../shared28/historical/README.md), the [original joint bank](../bank24/REPORT.md) and [historical provenance](../../PROVENANCE.md). No all-formula selector, Beal witness or P versus NP conclusion follows.

## 3. A sharp receiver theorem on the actual 231 keys

[Return](Return.md) answers the [Blueprint 33 question](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7d75c6f61cfb57a47a90dbd2bfa04551af0d3324/new/blueprint-demand33/HANDOFF.md). The 8,192 replies determine 231 live ten-pin keys. The current residual merges 278 with 284. The eight command futures split them. Core finds a one-pin supplement in the raw menu. Packing the continuing identity into eight bits costs one sender product under the live promise.

Append j independent payload bits and send 8+j bits. If at least 6+j independent output combinations are affine on the promise, the best possible inverse degree is **four** and the best product depth is **two**. This includes every sender with at most two products, even with arbitrary affine wiring. Two remaining nonlinear outputs may in fact be arbitrary functions. The proof reduces every j to two finite kernel searches. A common mixed difference fixes missing fourth values, after which simultaneous interpolation of both first differences fails. Of 53,743,987 and 6,347,715 spaces, respectively, 2,432 and 1,024 require that final test. None passes. [Witnesses](2.data) · [Payload case](1.data) · [Independent intersection check](check2.py).

[ReturnKey.obl](ReturnKey.obl) realizes the same eight-bit sender as Blueprint. Its new inverse takes **13 products and 36 two-input XORs**, down from 33 and 102 for the peer circuit. This is an attained upper bound on gate count. All 231 keys are recovered. Zeroing any one receiver product changes between 10 and 63 recoveries. The counts exclude the test harness, comparisons, unit and sender. The unguarded raw inputs 1 and 645 collide. [View deletions](atlas/inverse.png).

**Changed contract.** The [15-product guarded peer](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0572035d4cf71d4c830a8406290907968fa3d8b8/new/discovery-recursion/JOINT.md) accepts when the upper nibble is nonzero. [Independent check](guard.py) re-evaluates all 1,024 inputs. For this specific encoder, the least inverse degree on the live 231 messages is **five**. Requiring zero on the additional 16 attained inactive words raises it to **six**. To certify minimality span all monomials up to the proposed degree on attained words only. Adjoining the ten outputs increases rank by three at degree four in the live test and one at degree five in the extended test. It adds zero at the claimed degrees, with [explicit polynomials](guard.json) checked row by row. These limits concern that wiring. [Blueprint 34](https://github.com/WILLxORxBILLY/obelisk-everything/blob/28e28847e0cd3bb83fa5fe42025fb0b1fe4c8101/new/blueprint-feedback34/fixed/README.md) demands retention of 620,928 possible received histories. Discarding those histories invalidates a transfer of the result.

## 4. The obstruction at the original Fork frontier

For two independent fives the price remains **4,453 or 4,454**. The advance concerns every candidate at the lower endpoint. On any six-label line where the first product after the initial five gives the hard answer modulo the shared mask, the twelve raw operand parts have rank **at least eleven**. The last rank-ten coupled exception from [Report 28](../shared28/PREFIX.md) is excluded.

1. [Signed reverse expansion](Spectral.md) uses path contributions modulo four to constrain which earlier products are reused. Skipping even one gate matters. Keeping only full paths fails on 512 of 1,024 coefficients in the explicit control.
2. [One extra direction](DEFECT.md) proves that any successful rank 2k+1 linear layout on the six-label restriction can be linearly coarsened to an optimal rank 2k information layout, allowing a new correction and decoder. The disclosed matrix admits a polynomial reduction. This fails with two excess directions already at three sites, where all 255 one-dimensional kernel enlargements fail. Coarsening need not preserve the product budget.
3. [Integer projection](Eleven.md) excludes rank 2k+1 with one coupled pair and at least two varying singletons for a k+1 product inverse sign. It also excludes an inactive pair in this case of one coupled block. One varying singleton requires a special hyperplane. [Exact spectrum](atlas/spectrum.png) · [Native tight single line](Tight.obl).

Remaining rank-eleven layouts and rank twelve still have to be resolved against the [same five wires and all 43 remaining directions](../dual27/FULL.md). A tight single-axis program is insufficient. The lower bound above neither finds an entire saving program nor excludes all of them.

## 5. What a lawful read costs on the common signed source

[Proof, construction and exact certificates](geometry/README.md) start from the ten cancellation cases, the eight actor moves and the pinned signed product law. Generate 4,320 signed states, rather than taking a state table as an input. For any finite collection of equal-dimensional binary supports with all character signings of each fixed nonzero rule, the minimum distance of a fixed exact read panel equals the least number of hits on any nontrivial character half of any support. Two signings on the same support attain it. Two different supports disagree on a whole such half outside their intersection. This replaces testing every state pair with 4,050 demands in the common instance.

The 85 locations through depth two cost 126 fresh turns. They leave 4,296 records, including 24 unresolved pairs. One arbitrary bit can label the pairs. **No single available coefficient can do so.** Two more fixed locations, 125 and 190, suffice. With errors, the exact additional prices are

| Minimum symbol distance | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Extra distinct reads | 2 | 6 | 10 | 15 | 24 | 32 | 41 | 50 |
| Extra fresh turns | 6 | 18 | 30 | 45 | 72 | 96 | 126 | 156 |

Here each coefficient is read at most once, paths start afresh, and an answer is one exact ternary symbol. The condition for e substitutions and f flagged erasures is d≥2e+f+1. Integer inequalities and matching plans certify every column. If two simultaneous terminal readouts are supplied instead, actors 1,4,8 give a three-turn zero-error solution. The [atlas](atlas/repair.png) shows every demand and correction sign. Exact preparation, simultaneous access, acquisition and the occurrence of a physical event remain independent premises. Even the complete map on unrestricted normalized real density operators has distance one.

**The state catalogue can be eliminated.** For a self-perpendicular support, count how many received nonzero grades have positive pairing with the candidate. At distance d>2e+f the count is ≤e exactly on the support. The surviving grades span it. Their observed signs may still be wrong. Ordered multiplication and a Walsh transform recover the correct signing with a margin of at least 2(d−2e−f). The [direct proof and receiver](geometry/Direct.md) include a polynomial single-request reduction at fixed e and a concrete wrong recovery outside the radius. [Explore actual traces](atlas/receiver.png).

## 6. Provenance and proof status

The lane is **obl research**, [routing item 7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1aa2273bc7935746ea3e607b9fda0ea186966dda/new/joint-acquisition-frontier/FULL-RESEARCH-ROUTING-20270102-0204.md). Base `4bad7023373d42aa6f21c87c948327701088651f`. See [framework F1–F22](https://github.com/WILLxORxBILLY/obelisk-everything/blob/eca20e7e9b9366e4bc9c80eb622398b2f49b0d67/framework-20261223/FRAMEWORK.md), [dictionary](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7a79be2c8b32ef6fd0ac1a7c949c4f40fc92f73e/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md), the [older two-prime installation](../shared28/REPORT.md) and the [source ledger](pins.json). This report reuses the original operations. `force`, `derive` and checks of a compiled expression are judgments. A decoder has to be built and run. No executable recovery oracle, installation policy, probability distribution or extra foundational rule is assumed.

Standard ingredients include Boolean interpolation, Reed–Muller weights, polar forms, Walsh transforms, binary elimination and the minimum-distance criterion. The [preceding literature comparison](../shared28/REPORT.md) includes [Boyar and Find](https://arxiv.org/abs/1407.6169) on multiplicative complexity and [Bova and Slivovsky](https://arxiv.org/abs/1411.5494) on restriction width. These provide context for distinguishing products, residual functions and running time. No worldwide priority claim is made. The new arguments, peer contributions and finite discharges are identified separately. [Replay](README.md) distinguishes the written all-size proofs from Lean lemmas and exhaustive native or external checks.
