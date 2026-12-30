# Blueprint 07 · What survives an effective call?

[Live code and port explorer](visual/index.html) · [Native programs](native/README.md) · [Rebuild](REPLAY.md) · [Full test log](evidence/verification.log)

**Yes, a finite exterior record can run and undo at the counting minimum, provided the live code actually reaches the next operation.** The key is to assign the incoming edges of each effect consecutive intervals. The new call chooses an interval. Add its starting offset to the incoming index. On undo the current index tells you both the last actor and the previous effect. Subtract the offset to recover the previous index. This uses no old call log. If only the complete effect reaches the next operation, recovering the order is already impossible on a plane.

![Two words with the same partial map](visual/collision.svg)

## 1. Start with the smallest execution

Supply either of the two effective directions at each step from plane point 3. The calls 1,1,2 and 2,3,3 each send 3 to 1 and fail on every other start. Both have duration three. One more bit is necessary even with this full effect. [Plane.obl](native/Plane.obl) computes all eight legal histories, carrying exactly one, two and three live bits across successive cuts. From the final three bits the inverse recovers every earlier code, direction and actor. The final register also gives the complete effect. Erasing the incoming register breaks 21 checks. [Lean](lean/README.md) proves the minimum. At rank four the two-call silent swap already collides. [RankFour.obl](native/RankFour.obl) and [Products.obl](native/Products.obl) handle a full-span schedule with four words, two effects and 60 nonzero start-word tests.

## 2. Reach the large fibres

| Regime | Largest fibre | Extra bits when effect and time are supplied | Separate fields including effect | Joint minimum at known time |
|---|---:|---:|---:|---:|
| Rank 4, eight calls | 1,075,200 | **21** | 32 | 28 |
| Rank 6, ten calls | 16,862,860,541,952 | **44** | 63 | 56 |

[07A](INDEX.md) proves the conditional minimum at every cut for arbitrary finite layered deterministic partial actions. It distinguishes a word from a start-word pair. The full unrestricted experiment admits any word effective from at least one start. The counts are independent of the choice of probabilities. At fixed ambient rank $N$, the worst-case supplementary bits grow as $(N-1)t+O_N(1)$.

[07B](FACTOR.md) gives a second, **polynomial bit algorithm** for unrestricted effective profiles. The last actor and a hyperplane functional specify a predecessor. A thirteen-flag scan of paired and radical coordinates sums the sizes of whole subtrees of predecessors. An isometry classification makes the number of counting classes quadratic in dimension. Ranking and unranking follow branches in the actual basis. This avoids enumerating the effect graph. [Independent expansion](evidence/cross.txt) matched every occupied effect at every duration through ten in ranks two, four and six, including 1,966,923 rank-six comparisons. At rank six and ten there are 39 candidate geometric types for that computation, versus 283,752 occupied effects. Types alone cannot replace the current effect on the live input.

![Known effect](visual/residual.svg)

![All live fields](visual/packing.svg)

## 3. What actually ran

[07C](NATIVE.md) audits the 32 words and gives the wire protocol and gate costs. The Rust generator emits fixed `.obl` Boolean networks. Inputs and outputs are executable case readings. The historical evaluator computes the arithmetic, comparisons, decoding and inverse. There is no trace lookup in the test harness.

* **Rank four** runs eight native forward modules and eight inverses. Three example histories finish at the same singleton effect, at indices 0, 1,075,199 and 1,048,576. The last actor is never passed to undo. Invalid keys and padding tests fail as required.
* **Rank six** runs the full ten-step codec in Rust. Native [pop](circuits/SixPop.obl) and [push](circuits/SixPush.obl) cover the final boundary of the maximum fibre $1\to4$, including all 528 incoming blocks. Four live ordinals, including one with the high bit set and the last legal value, round-trip in the historical evaluator. This is a specialized socket. A general rank-six ten-step native network is outside this release.
* The caller supplies a phase, a direction, each new actor and the transport of register pins between separate invocations. No self-starting operation, free actor identity or implicit persistent store follows from the dictionary. The smaller complete examples run as single native programs. The full effect and duration are paid inputs whenever the supplementary width alone is quoted.

## 4. When can two interfaces share one record?

[07D](PORTS.md) gives the finite simultaneous feasibility test. Check joint support and population alignment first. Require one common operation on every class of identical **actual local inputs**, including the loader, each forward step, refusals, decoding and undo. The proof constructs Boolean circuits when unrestricted gates on those inputs are permitted. With a fixed set of actuators, check their transitions too.

[Pair.obl](circuits/Pair.obl) wires two independent three-call plane computations. Of 64 ordered pairs, 14 have equal complete effects and just eight have equal histories. On these three success contracts the minimal joint registers are **six, four and three bits** respectively. All fourteen intermediate cases undo on both sides from four wires alone. Discarding both tags before joining loses even the two alternatives on a shared double. [Join.obl](circuits/Join.obl) gives the smallest inconsistent three-port example. All pair marginals pass at total two, yet three opposite relations have no joint realization.

With an independently callable [Report 06](../blueprint-port/REPORT-06.md) controller preserving the exterior, multiply its exact 47,278,194,688 slots by the number of required exterior rows before rounding. On the rank-four maximum fibre the diagonal needs **56** live bits and the product **76**. At rank six these are **80** and **124**. The known controller input and saved digit per control tick remain obligations. The [feedback run](evidence/product.jsonl) preserves exactness and bounds. General constrained allocation retains the width-two obstruction.

## 5. Relation to the parallel work

The [manifest](evidence/peers.tsv) pins 21 cross-read files. The replay ZIP includes those exact bytes.

* [Observer 17](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d0c3ef1908ced46b86a4dc41e78c43ef6f0d4f/new/observer-composition/REPORT-17.md) requires uniform installation and stable joint reuse. [18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/61d0c3ef1908ced46b86a4dc41e78c43ef6f0d4f/new/observer-composition/REPORT-18.md) separates complete partial effects by two-sided feasibility probes. Words already equal as partial maps defeat every such test. The added spelling challenge is explicit.
* [Relational Origin 09–12](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a02af82478e3fb746d717e3e9393c76afaecf16e/new/relational-origin) supply the collision, equal-spelling mixture law, repeat condition and transported tests. The encoder requires none of the probabilistic hypotheses. Domain-weighted counts verify the uniform-start normalization separately.
* [Integration 08](https://github.com/WILLxORxBILLY/obelisk-everything/tree/ce65596c73becb07441694f50e496d68c27c188e/new/integration/report-08) requires one installed design serving the whole game. Here the exact deterministic specialization imposes simultaneous local equations with shared occurrences before projection. An unknown alignment cannot be chosen separately at each challenge.
* [Entropy 23](https://github.com/WILLxORxBILLY/obelisk-everything/blob/016832379c5d0fb22af566b1b6b93673d2526c77/new/entropy-geometric-frontier-20261228/cycle/README.md) obtains dimension 265 for the fair nine-sign cycle. [24](https://github.com/WILLxORxBILLY/obelisk-everything/blob/016832379c5d0fb22af566b1b6b93673d2526c77/new/entropy-geometric-frontier-20261228/prepare/README.md) charges 258 shared products for its prescribed preparation and excludes fixed turns from a common private start. Those numbers belong to that task. We likewise distinguish code cardinality, Boolean preparation and physical actuation.

## 6. Verification boundary

There are 35 standalone Lean theorem receipts and 94 new native judgments across five small programs, including 15 deliberate refutations. The historical certifier emits a missing `StandardComplexity` import. Raw failures are preserved. Deleting only that import yields 105 checked axiom reports. Large native circuits have execution receipts and independent arithmetic checks. The geometric classification, complexity and general compositional proofs are written proofs. The historical compiler and foundational files are unchanged.

The next implementation question is the cost of lowering the compact geometric scan directly to small reusable native gates under a fixed interface. The present generator materializes intervals. No minimal gate count or universal polynomial compiler is claimed.
