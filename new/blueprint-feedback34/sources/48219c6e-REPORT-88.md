# 88 · The price of selecting an act in an overlapping bank

[87 · Structural theorem](REPORT-87.md) · [Finite search](overlap/coverage7.py) · [Independent audit](overlap/independent.cpp) · [Native construction](overlap/native_loop.py) · [Formal checks](overlap/Fork.lean)

**In the 36-charge type of nondegenerate binary rank six, no fully dependent seven-actor circuit can repeatedly service all seven by a unique enabled hit with one raw extra actor comparison per arm. Five is the sharp maximum on a cycle. Two tests suffice for all seven on the actual E6 entrances.** This is a restriction on acquisition, even when the device may install arbitrarily many alternative arms per actor. An extra prepared reader changes the answer. We locate one already in each physical *model* bank, conditional on permission.

## The operational problem

Use the fixed destination x and seven charged actors of [87](REPORT-87.md), with full dependency, nondegenerate six-dimensional span, and ordinary forward hits. Every actor is available in principle. The task is recurring service of **each** of the seven, exact return of the signed bank, and just one enabled actor at each cut on the orbit. The row is the present seven comparisons $h_i=B(a_i,x)$. Multiple successful tests for the same actuator count as one option for the lower bound. There is no arbitration among different enabled actors. A raw one-reader arm asks

$$h_i=1\quad\text{and}\quad h_k=b.$$

Its action sends $x\mapsto xa_i$. The actor, reader and required bit are wired constants. A reader can be shared across arms. No memory, sign read, predecessor tag or count is consulted. The extra test is precisely the stationary atomic permission style of [Papers 19](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7692b19bfbca2c5ab0980fcbabc4bf8d18b35e46/new/correspondences/19/Control.md), restricted here to readings already on the fixed actors and a single changing role. Their general construction pays for a prepared tag alphabet and other witnesses. Their lower bound for zero extra tests applies here too.

**What is being proved.** We synthesize a stationary rule supporting the path. This is different from showing that preservation itself selects a path, which fails here by 87. Atomic sampling, a permitted update of this same x, continued operation and successful retention of the actual actors are implementation premises. This theorem is about mathematical productivity under these premises.

## 1 · The exact separating condition

Let $r_t$ be a row in a proposed finite path, and $i_t$ its required actuator. For that occurrence, define the family

$$\mathcal D_t=\{\operatorname{supp}(r_t+r_u):\ i_u\ne i_t,\ (r_u)_{i_t}=1\}.$$

A set of raw columns can grant this act without enabling it at a wrong cut iff it meets every member of $\mathcal D_t$. Necessity follows by matching the entire local input of the arm. Sufficiency uses the conjunction of the readings at t. Distinct occurrences may use different arms. Thus the exact least maximum width is the maximum over t of the minimum hitting-set size. For one column the test is nonempty intersection, with the empty family allowing any column. When no separating set exists, the same row requires incompatible acts.

This is the original collision, minimum repair and closure procedure. At t the question is whether to issue this actor. The cases are hot cuts. A missed difference gives two cases on the same retained reading with different required answers. Force is free on that fibre. The unambiguous demand cannot be inferred from that evidence. Adding a separating panel and checking all cuts closes the permission test under the chosen continuation. The local criterion is a specialization of elementary finite test cover. [Lean](overlap/Overlap.lean) proves the one-column iff.

**General single-lap compiler.** On any s-actor circuit of 87, an order using each actor once requires exactly the initial readings

$$h_i=1+\sum_{j\text{ earlier than }i}H_{ij}\pmod2.$$

Each required bit follows from the F18 updates. Conversely these bits make every hit effective. They sum to zero by charge, hence belong to the image of H. They are attainable as comparisons in the abstract linear model. This gives no installation for free. Reverse the order and the same row works since all degrees are even. The two products have opposite signs since $|E(H)|$ is odd. One order restores x. For a fixed entrance, some order exists iff there is an acyclic orientation with these prescribed indegree parities. A subset recurrence appends i whenever the displayed hit holds after the subset. It uses at most $s2^s$ candidate extensions and $2^s$ feasibility bits, with parity computations additional. No efficiency claim about the optimum order follows.

The s comparison cuts of that lap are affinely independent in the even-row space. Consecutive differences are s−1 independent columns of H after deleting the final transition. **Every arm therefore admits one affine comparison**, provided arbitrary prepared readers are allowed. For a pulse at position t, solve $H w=e_{\rm previous}+e_{\rm current}$ in actor coordinates. The grade $\sum w_j a_j$ has its comparison with x toggled only at the two boundaries of that position. Choose the correct polarity. A shared elimination suffices in cubic binary operations, with quadratic working bits and up to s fixed readers or s parity computations. Their charge need not be one. This separates one binary predicate from one *already present actor*.

## 2 · Exhaustive obstruction, including arbitrarily long programs

Since the row determines the only enabled act, a recurring productive orbit must eventually run on a simple cycle of distinct rows. A transient cannot service a missing actor recurrently. We may drop the signed test entirely for an upper bound. For each possible root, grow simple walks until the first repeated row. Keep a branch only when **every earlier required act** still has a possible single guard in the enlarged list. A failed intersection can never recover. Test closure to the root and count distinct actors used. The test allows a union of singleton guards per actor. A compatible cycle yields an explicit union from the sufficiency proof. Hence the enumeration is complete for any menu size, transient length and period. It does not assume a seven-hit word.

The graph classification itself uses neither E6 labels nor a preloaded list of exceptional cases. The last actor is the sum of the first six. Thus one may choose the first 15 pairing bits, complete the last row to even degrees and retain rank six and odd edge count. Conversely these conditions realize the desired quadratic circuit by taking the first six independent, setting their charges to one and extending by polarization. The final charge is one by the edge parity. The full graph has 6,976 labeled possibilities and ten types up to permutation. In rank six the two quadratic types contain 28 and 36 charge-one grades. These counts also follow directly by evaluating the quadratic form at 64 vectors.

| Type | Charged grades | Labeled graphs | Largest service support with one raw guard | Rooted full row circuits |
|---:|---:|---:|---:|---:|
| 0 | 36 | 105 | 3 | 0 |
| 1 | 36 | 1,260 | 5 | 0 |
| 2 | 28 | 630 | 3 | 0 |
| 3 · ring | 28 | 360 | 7 | 28 |
| 4 | 36 | 2,520 | 4 | 0 |
| 5 | 36 | 1,260 | 5 | 0 |
| 6 | 28 | 105 | 5 | 0 |
| 7 | 36 | 630 | 4 | 0 |
| 8 | 36 | 105 | 5 | 0 |
| 9 · complete | 28 | 1 | 7 | 15,120 |

The last column sums oriented row cycles rooted at all 63 nonzero even rows of **one representative**, before sign filtering. The maximum is achieved even with signed closure for some lift. To check that, sort the word into index order, counting positive swaps and repeated squares modulo two. If its parity support is empty its sign is fixed. For full support the closing sign may be chosen, or the path reversed as appropriate. [Explicit maximizing words](overlap/guards.json) are included.

[Python](overlap/coverage7.py) propagates feasible reader intersections. [C++](overlap/independent.cpp) independently screens all $2^{21}$ simple graphs, checks permutation coverage, then tries each candidate guard from scratch at each position. The rooted counters, depths, support maxima with and without signed closure and full counts agree in all 630 cases. The upper bound five holds over the **whole minus type**, regardless of the selected charged basis and of the sign of its ordered product. In particular changing the seven charged labels within that span cannot restore seven-role service by one raw guard. In the plus type the complete graph is a useful control. It admits installed guard selection although preservation alone is ambiguous by 87.

## 3 · Actual E and U preparation

Start at the ordered [eight roots](succession/inputs/eight.json). The search permits any effective ordered F18 hit on two of these eight existing positions. Seek six positions inducing a path A6 or the tree E6 of arms 1,2,2, plus a seventh position T meeting just one leaf. One position is unused by this specification. Positions may be freely *identified after search*. Requiring prescribed original identities would be a stricter problem. [Full table BFS](overlap/prep.cpp) retains the first arrival at each of the labeled eight-position tables. Future legality and the goal factor through those bits, so the first depth is exact. The [layer counts](evidence/ov-prep.txt) include all earlier layers.

| Bank | Type | Minimum hits, each pair actor then receiver | Six positions in product order | T | Idle |
|---|---|---|---|---:|---:|
| E | A6 | 5 · 01 12 41 64 47 | 1 3 6 2 5 7 | 0 | 4 |
| E | E6 | 6 · 01 12 25 41 64 56 | 0 4 5 2 6 1 | 3 | 7 |
| U | A6 | 5 · 01 02 34 50 03 | 1 3 4 5 7 6 | 2 | 0 |
| U | E6 | 5 · 07 10 25 30 43 | 0 3 4 1 2 5 | 7 | 6 |

Number the six **current** actors 0–5 in product order hereafter. Build actor 6 as their ordered product. Each new root attaches by a single positive edge to the preceding subtree. Five binary positive productions suffice. Five are necessary for the full six-input sum by the fan-in-two connected-cone bound. Positive production preserves charge. The resulting comparison with T is positive. The six actors alone generate 21 versus 36 charged meanings by positive production closure. This recovers the Lincoln and Ellis comparison fork directly on both original banks. The claw test in isolation would be invalid with indistinguishable copies. We use the entire six-role table. This observation says nothing about which source nature actually supplies.

**Incidence cost.** Eight independent roots stay independent under turns. Keeping all eight and a separately usable seventh actor constructed as their dependent product takes a ninth working incidence. Five arithmetic productions do not authorize it. With binary productions and a reusable accumulator, one evolving product is enough if that accumulator can be updated while keeping the parents. Keeping immutable intermediates instead uses five outputs. If the idle role can be retired, eight working positions suffice for the seven actors and T, losing that idle reader. With the six actors alone the starting T hits just one actor. Its row is a leaf. A simple returning path through it would have to be a two-hit bounce, which negates T. Adding no further actor therefore cannot realize the same clean through-entry return. This last lower bound fixes the entrance and permissions. The additional operational incidence and authority to retire or activate it are separate.

### Signed return and the optimal guard

On either E6 layout the seven actor adjacency masks in this order are `66 5 90 68 36 80 45` with bit zero first. This is type 1 up to permutation. There are four paths between the two degree-four actors, of lengths 1, 2, 3 and 3. The initial E hot mask is 96 and U is 65. For example, the unguarded E trajectories `54265426` and `62456245` both return exactly. The two actor orders go twice around a proper four-cycle, the external comparisons recording which lap is under way. Neither services all actors.

[Signed enumeration](overlap/bank.py) tries all $7!$ orders per entrance. Seven is the minimum possible number of successful writes to use all seven. There are two positive orders on each A6 entrance, one exact. Each E6 entrance admits six positive orders, three exact. The following are exact and selected by the stationary guards in the fixtures.

| Entrance | Exact order | Consecutive comparison masks before each hit |
|---|---|---|
| E · A6 | 6432015 | 96, 80, 24, 12, 5, 3, 34 |
| U · A6 | 5430126 | 96, 48, 24, 9, 3, 6, 68 |
| E · E6 | 6013245 | 96, 77, 15, 10, 78, 20, 48 |
| U · E6 | 6354210 | 65, 108, 40, 120, 92, 6, 3 |

For E · E6 actor 2 is wanted at row 78 and must decline rows 77, 15 and 20. It is hot on all four. Every single raw column collides between 78 and a wrong row. Columns 0 and 1 together distinguish it. Thus a local two-bit repair succeeds exactly where the per-arm single-bit test fails. Equivalently the parity of columns 0 and 3 separates the desired case, using the **silent** fusion of two actors as an arithmetic reader.

Every exact E6 order has six single guards and one double guard. Eight installed extra test occurrences are optimal under this accounting, even against longer cycles. Each serviced actor must have a guard, since it remains hot immediately after acting and an unguarded arm could bounce forever. Seven single tests are ruled out by the complete search. Static literals do not equal fresh physical contacts. Re-reading all guards and all hit bits separately costs up to 15 binary comparisons per decision. Sampling and broadcasting seven distinct hot bits once suffices, with explicit extra distribution and sampling consistency. Smaller central panels are analyzed below.

There are three different ways of paying for the exceptional test.

* **Two current raw columns** need no new comparison source. The readings must refer to the same state. The two-actor parity witness is uncharged. A silent sum being computable does not make it a positive occupied product.
* **One positively produced charged reader** can also work. Among the supplied seven the minimum construction costs three or four positive productions depending on the chosen order, even with sharing. The BFS in `bank.py` grows sets of available nonzero grades and stops on the first separator. A positive pair of charged operands yields a charged sum and conversely a charged sum of such operands is positive. Central signs do not affect reader behavior. A read-only supplied result is extra access. Treating it as an eighth actuator instead changes the problem.
* **One existing idle reader** works for two of the three exact E orders and all three U orders, including the displayed ones. That solution still requires one additional authorized incidence from the preserved idle role to the actual mobile. The lower bound above deliberately excludes this reader. Reusing the idle position for the dependent product forfeits this repair.

All eight root signs are varied jointly as 256 bit-sliced cases. The cap follows its actual parents. Reversing the actor order with ordinary forward hits negates the signed return. True inverse commands in reverse order recover the original. Single omissions of prescribed hits fail the signed endpoint test. These omissions do not simulate every fault in a feedback controller.

## 4 · Native value circuit and the execution boundary

Set $D_a(z)=\operatorname{other}(\operatorname{turn}(a,z),z)=B(a,z)a$. A comparison reader w that separates a firing cut of actor i from the immediately following cut must satisfy $B(w,a_i)=1$. A parity reader has this same property. Therefore $D_{a_i}(D_w(x))=B(w,x)a_i$. For a zero guard add $a_i$ using `other`. Call that gated value y. Then $D_y(x)$ is the contribution of that arm, zero or $a_i$. Combine all contributions with x by `other`. The proved unique mover makes this exactly the desired next grade. None of these intermediate grade values is automatically a new port.

This is a repeated formula with the **same operands at every cut except x**. Before subexpression sharing each application uses 21 `turn` and 28 `other` evaluations plus the guard complements and formation of the optional parity sum. The latter is fixed and can be shared. Separate `compare` and `change` expressions test each enabled flag. [Native fixtures](overlap/native_loop.py) feed the grade result of this formula into itself seven times without supplying the next index. A separate ordered `enact` calculation checks the predicted signed products against the resulting grade, with the selected flags verified. There are 19 checked feedback laps and 931 verified enabled bits. Signed physical commit of that actor into the actual same resident is an extra premise. The native arithmetic checker has no authority to issue contacts.

## 5 · The price reverses on reuse

The minimal raw panel identifying the seven cuts on each chosen A6 lap has size four. On each chosen E6 lap it has size three. This ordering **reverses** with arbitrary admitted interventions by the seven actors. For a fixed nonempty observed column, closure under every actor forces the entire row. Indeed if adjacent i and j compare positively, observation of j after the i turn is $h_j+h_i$. Knowing j before and after forces i. Propagate along connected H. This is a continuation argument, not a requirement to execute every possible trial.

| Granted future | A6 | E6 |
|---|---:|---:|
| Chosen lap, raw probes | 4 | 3 |
| Chosen lap, freely compiled binary parity probes | 3 | 3 |
| Arbitrary actor turns, reachable unsigned rows | 7 | 27 |
| Arbitrary turns, minimum raw probes | 4 | 6 |
| Arbitrary turns, minimum binary linear probes | 3 | 6 |
| Arbitrary turns, minimum unrestricted binary label width | 3 | 5 |
| Signed resident states if sign observable | 14 | 54 |

[Orbit BFS and panel checks](overlap/futures.py) give all figures. A6 has 21 nonzero differences. E6 realizes **all 63** in its six-dimensional row space. Any five binary linear probes have a nonzero kernel direction and hence confuse an actual pair. Six coordinates attain the bound. Signed states double because two consecutive hits by an available actor negate x. An unsigned reader never sees this sign, even with more unsigned turns. On E, panel mask 70 identifies all seven selected cuts yet merges 96 and 113. Input 0 splits them immediately. [Lean](overlap/Fork.lean) verifies the positive seven moves, the single-column collision, this failed extension, the 27-row closure and the 63-difference obstruction. Native `reuse` tests the same domains under the original turns. Free storage of a decoded current-state name is never assumed.

### Complexity boundary

These are finite acquisition and interface theorems. The table and signed products are classically simulable by binary linear algebra, with linear work in the represented row length per elementary XOR update given the relevant column. Masks for a chosen lap can be searched in $O(2^s s^2)$ subset-pair tests. Searching a stationary policy on all attainable rows by the prefix method can be exponential in the number of rows, itself exponential in s. The rank-six proof reports actual [exploration sizes](evidence/ov-guards.txt) and a [second implementation](evidence/ov-independent.txt). It gives no asymptotic hardness separation, universal controller or quantum speedup. No physical preparation time, stable sampling, coherence or measurement cost can be inferred from these arithmetic calls.

## 6 · Fresh serial acquisition after Papers 20

The [new checkpoint 1d0e84f2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1d0e84f2aa7075eabf10185390e1d177e404949b/new/correspondences/20/Theorem.md) supplies the right operational comparison. Their moving head has a changing neighbor. In this circuit there is only **one changing position**. Under the following supplied owner contract we can eliminate simultaneous multi-input testing entirely.

Keep the actors fixed and available. Only x's owner may write x. It begins each attempt at the root of the installed query tree, reads one raw comparison at a time, issues the leaf's one forward hit and discards the local poll state before a fresh poll. A precommit interruption may discard the partial poll. A successful write is indivisible and a restart must never reissue the old leaf. The finite poll can be paused arbitrarily since no sampled operand can change during it. At each leaf the actor is determined. Induction on completed hits gives the same exact lap. At a committed cut the inverse tree selects the **preceding** actor for the observed row and issues its inverse. This requires a choice of mode and inverse authority. No row counter, previous phase, prepared output sign or competing active site is supplied. The owner, its permitted reads and action wiring, reset semantics, initialization, and eventual actual service remain premises.

The actual [trees and leaf maps](overlap/owner.json) are synthesized by [depth-bounded partition recursion](overlap/owner.py). A singleton costs zero further queries. At positive remaining depth, try every raw column yielding a proper split and require both children feasible with depth one less. Among depth-optimal trees minimize the sum of reads over the distinct input rows by adding the size of the current set at each internal node. This is exact by the first question of an arbitrary adaptive decision tree. With N input rows, s available tests and a depth cap d, the naive memoized bound is O(d 2^N s N) operations on indexed cases. This is classical decision-tree synthesis. The geometry and actual costs here use the displayed cases.

| Domain | A6 maximum | E6 maximum | A6 sum | E6 sum |
|---|---:|---:|---:|---:|
| Seven selected cuts | 4 | 3 | 21 | 20 |
| All intervenable rows | 4 | 5 | 21 | 130 |

On a selected lap, distinct next actors require distinguishing all seven rows. Each occurs exactly once, so the sum is a per-lap acquisition price under the owner interface. On the unrestricted domain the task is to identify the row as a diagnostic. There is no claim about which extra action should be taken off the prescribed lap. The sums in the second row are counts over the test set, with no assumed distribution. The A6 lower bound of four follows already from the first split, since a raw column cuts its ring 2 against 5. For E6 the binary counting bounds of three and five are attained. Adaptive access can beat the fixed linear rank requirement without changing the stored actor grades. A full binary tree on N answers uses N−1 test nodes and N leaves. A generic node pointer costs at most ⌈log₂(2N−1)⌉ bits, in addition to the installed choice of questions, branches, outputs and control protocol. Dedicated wiring still implements a controller.

**Negative control.** Without ownership, two polls at 96 can both select actor 6 in E · E6. One writes 77. The other is stale but still positive and returns the row to 96 with x negated. The correct next actor at 77 was 0. Every cut has the same stale-hit failure. Thus sample stability is a precise remaining obligation even after eliminating simultaneous reads. [Native branch evaluation](overlap/FutureEE6.obl) checks all decoded bits on the whole orbit. It does not time physical polls or guarantee a completed poll.
