# A native circuit for labelled prefix draws

[Population.obl](Population.obl) computes the count and mass of every partial reading on four sites. Start with `0000`. Each of three independent labelled draws flips the first j sites, with j in 0 through 4. Stops carry weights `[2, 0, 1, 3, 2]` in that order. A path contributes one witness and the product of its three weights. Query characters are in site order. Each `x` leaves a site open. The 81 queries include all 16 fully specified words.

From `new/blueprint-width`, use the scratch evaluator from the [December 21 replay](../../blueprint-dec21/README.md#native-baseline-reproduced-here).

```sh
binary=/tmp/dec21-native/target/debug/obelisk-lang
python3 native/population.py --check "$binary"
"$binary" run native/Population.obl
```

The [generator](population.py) writes the complete source to stdout when run without arguments. With `--check` it requires byte equality, runs that source, checks all 24 judgments and compares the native reads in `payload.result.values` against integer enumeration.

## What the circuit computes

The only literal columns are `unit`, the four `known` bits and the four target `bit` values. The generator fixes the dimensions, initial state, weights, binomial factors, bit widths and wiring. It simplifies gates with known constants or identical inputs and shares repeated gates. The evaluator applies `other` (XOR) and `change` (AND) to the columns. The circuit uses ripple carry for addition and shifts and additions for multiplication by constants.

At threshold i from 1 through 4, r labels were still live and s of them stay live. The other r−s stop at i−1. The transition contributes

    state[r] × choose(r,s) × weight[i−1]^(r−s)

to the new state at s. The binomial factor chooses the surviving labels. The parity of s must agree with site i−1 when that site is known. Both parities pass at an open site. Initially only state 3 holds one. After threshold 4, sum the four states with factors `weight[4]^s`. The count circuit uses unit weights throughout. In particular, the mass circuit can discard a contribution whose count survives.

A live label contributes one unfinished alternative. At threshold i, ignoring filters, the total is `(sum(weights[:i]) + 1)^3`. After closing all draws it is `sum(weights)^3`. These totals bound each contribution and partial sum since all terms are nonnegative. Seven count bits and ten mass bits suffice, including the unobserved totals of 125 and 512. Read `count0` through `count6` and `mass0` through `mass9` low bit first. For example, `massT3S2B0` is the low mass bit after three thresholds with two live labels.

## Checks and counterexamples

A separate test circuit follows the population outputs. The generator computes the XOR mask and weight product of each of the 125 ordered triples. The evaluator matches those masks to the queries and adds all matching contributions in a binary tree. This circuit shares the query filters and arithmetic construction with the population circuit. Only the comparison judgments use its answers. Its explicit enumeration is specific to this small test.

For an independent check, Python tests each site by counting the lengths that extend past it. At each intermediate threshold i it enumerates lengths from 0 through i, with i denoting an unfinished label charged no weight. This checks **1,296 intermediate pairs** across all queries, thresholds and live populations. It then enumerates the full lengths with their actual weights and checks every bit of both final answers and both support predicates.

The native judgments compare 17 output bits, check the unobserved totals, exercise all four Force outcomes and refute two claims about sufficient records. There is one impossible query and 17 queries with witnesses but zero mass.

| Case index | Query | Count | Mass |
|---:|---|---:|---:|
| 0 | `0000` | 13 | 92 |
| 27 | `1000` | 13 | 0 |
| 9 | `0100` | 6 | 0 |
| 10 | `0101` | 0 | 0 |

The first two cases refute determination of positive mass by the entire count. The last two refute determination of possibility by the entire mass. A mismatch between the first two sites requires a stop at length 1, which has weight zero. The word `0101` also requires odd numbers of stops at lengths 2, 3 and 4, exceeding the three draws. These are finite checks on the stated inputs. A certificate for the evaluated judgment columns does not establish correctness of the generator or evaluator.

## Recovery from Rust checkpoints

[Recovery.obl](Recovery.obl) receives only total and single-site disagreement readings from [the Rust example](../examples/readings.rs). Three independent labelled draws use weights [2,0,1,3] and overlapping origins 0 and 1. For each of the sixteen four-bit targets Rust imposes the whole word, saves the last-stop bins, reloads them, and reuses the last stop at origin zero. [readings.json](../evidence/readings.json) records T[0] through T[3] as pairs, with T[0] the conditioned total. Bit zero is the first site. T[4] is always (0,0).

The generated circuit uses `other` and `change` to subtract successive pairs with a borrow wire. It checks every resulting bin against labelled triples computed independently in the generator. For word 0000 the inputs are (10,68), (6,40), (4,40), (2,36). Thus the four possible stop lengths have bins (4,28), (2,0), (2,4), (2,36). The zero-mass bin must still contribute two witnesses.

A separate native calculation undoes the shift overlap. It obtains p₀=y₀, p₁=y₁ XOR p₀, p₂=y₂ XOR p₁ and checks y₃=p₂. The leading block determines the parity stream but alone cannot certify the last site. Eight subtraction judgments and four geometry and coverage judgments are checked. [Generator](recovery.py) · [raw](../evidence/cert/Recovery.raw.lean) · [adjusted](../evidence/cert/Recovery.lean) · [Lean log](../evidence/cert/Recovery.log).

Both programs use the pinned grammar. Counts and masses have fixture-specific, proven-sufficient wire widths. The shared generator factors are supplied arithmetic coefficients. No new native construct chooses or samples a path.
