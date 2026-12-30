# Report 08 · When all the tests see blanks

[Native source](Anchor.obl) · [Native results](Anchor.json) · [All models and exact counts](fixtures.json) · [Linear interpolation proof](Interpolate.lean) · [Replay](verify.py) · [Log](verify.log)

## 1. One disclosed dense source, one partial proposal

Use two seed bits. Both enable and payload are equality of the bits. Seeds 00 and 11 pass and certify answer 1 under the dense single-colour promise. The [Report 05 serialization](../../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) uses three AND and five NOT gates, 76 circuit bits, 13 CNF variables, 24 clauses and 335 CNF bits. We enumerate all 8,192 Boolean assignments to the tagged CNF. Exactly two satisfy it, one for each passing seed, both with prefix 1. See `source` in the [data](fixtures.json) for the complete circuit, clauses, bit strings and models. The gate references are zero-based with seed wires first. The prefix occupies CNF index zero.

The separate sampler uses three tape bits $abc$. It emits $(a,a)$ on tapes of weight at least two and blank otherwise. In the native model the source test on $(a,b)$ ignores $c$. The proposal is checked on its own two output coordinates.

| Tape | Test anchor | Observed | Affine value | Quadratic alternative |
|---|---|---|---|---|
| 000 | yes | blank | 00 | 10 |
| 001 | yes | blank | 00 | 00 |
| 010 | yes | blank | 00 | 00 |
| 011 | | 00 | 00 | 00 |
| 100 | yes | blank | 11 | 01 |
| 101 | | 11 | 11 | 11 |
| 110 | | 11 | 11 | 11 |
| 111 | | 11 | 11 | 11 |

The four test points form an affine basis. They attain every value of every scalar affine form that occurs anywhere. The script tests all 16 forms. This claim covers single equations and the two repeated output coordinates in this example. It gives no general guarantee for simultaneous equations. Each test returns blank when the sampler is inspected directly. The nonblank output words differ, so feeding the observed two-bit words to an exclusion procedure for a single common word would violate its promise.

## 2. Interpolating the blank at 100

The heavy output 11 has mass $3/8$. With features $\phi(a,b,c)=(1,a,b,c)$,

$$
 \phi(101)\oplus\phi(110)\oplus\phi(111)=\phi(100).
$$

The three vectors span exactly the feature points with $a=1$. The first coordinate makes the XOR use an odd number of terms. The valid interpolant at 100 is therefore 11. The extra live row 011 cannot replace any of those three. Its first two features disagree, so it occurs an even number of times in any representation of the anchor.

With $T$ independent uniform draws, the interpolation trial at 100 succeeds precisely when all three heavy rows were sampled. Every success gives 11. Inclusion–exclusion gives

$$
 \Pr[\text{success}]=\frac{8^T-3\cdot7^T+3\cdot6^T-5^T}{8^T}.
$$

The first $T$ satisfying the half-density promise is **13**. At 12 the fraction is $33481821516/68719476736$ and at 13 it is $297050161590/549755813888$. The script checks the formula by an independent eight-state counting recurrence for $1\le T\le20$ and tests every subset for span membership, with and without the light row. The count strings in the JSON keep exact integers past machine floating-point precision.

The quadratic alternative changes the first bit by $(1+b)(1+c)$ over the binary field. It agrees on all live tapes but gives 01 at 100. If degree two is allowed, the feature vector at 100 lies outside the span of **all** live rows. Indeed the displayed quadratic vanishes on every live row and equals one there at the anchor. A degree-two interpolation trial at that point must abstain. The example addresses the choice of anchor and the stated degree. Another anchor, or direct evaluation of the simple source, remains possible.

## 3. What is checked

[Interpolate.lean](Interpolate.lean) proves that XOR interpolation through any sample list agreeing with one linear extension is independent of the chosen representation and agrees across runs. It proves preservation of a common word when a constant feature is present, then combines these facts in `recover`. The linear map is a hypothesis about the data. No evaluator is passed to an interpolation algorithm. The proof does not assume a probability distribution or a deterministic recovery rule.

[Anchor.obl](Anchor.obl) has 29 Force, 10 Build and nine coverage judgments. The sampler's live flag is $a\oplus((a\oplus b)(a\oplus c))$ and costs exactly one shared product on the raw tape bank with a constant. Both raw proposal coordinates are free there. The quadratic perturbation of the first coordinate costs one product, and the heavy-row test costs one product from the stated bank including the live flag. These are separate budgets. No claim about the total cost of Gaussian elimination or circuit generation follows. The native column `span` is the asserted predicate $a=1$, with the span identity separately checked by enumeration. The conflict between a tested and a live row gives an infeasible Force judgment.

## 4. Replay

Use Python 3.12, Lean 4.36.0, the [pinned CLI and kernel dictionary](../../../native/README.md#reproduction-and-limits) and the [StandardReplay replacement](../../../standard/README.md#unedited-native-certificates) with its Mathlib dependencies on the enclosing Lean path. The script adapts the [Report 07 verifier](../../replace/native/verify.py) at `c6695e0bcc10e15bf286e930238f2a6644490bd6`. From this directory run

```sh
set -eo pipefail
python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -
```

The baseline returns 0. All 48 individually reversed judgments return 2 at just the affected index. The isolated dictionary lacks the unused StandardComplexity import. The verifier first reproduces this failure, checks the [export omitting only that import](Anchor.cert.lean), then compiles the [unaltered export](Anchor.raw.lean) with the independent replacement. Both paths yield the same [48 dependency reports](Anchor.lean.log). The [six handwritten reports](Interpolate.lean.log) use only standard Lean dependencies. No new rule or axiom was added.
