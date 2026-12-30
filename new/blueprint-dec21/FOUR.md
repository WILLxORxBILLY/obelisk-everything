# Four-letter exchange replay

Run `cargo test --locked --release --test four -- --nocapture`. The [test](tests/four.rs) constructs the visible graph, enumerates microscopic choices and compares the independent decoder with integer counts. The recovered accounts specify the owners, two halves, minimum exchanges, adjacent-equality invariant, interval decomposition and numerical checks. See the [source guide](README.md) for T02 G00083, G00085, G00122–G00124, S07 G00091–G00092 and S13 G01117. The following cost convention, normalization, walks and test cases are a reconstruction. Agreement with the reported counts cannot establish that these inputs match the missing implementation.

## From permutations to prefix actions

A word in `{0,1,2}⁴` names the direct owner at each letter. A sector has two positions per letter. For words x and y, a local matching at half-position i must send the old direct owner xⱼ to the new one yⱼ, where j = ⌊i/2⌋. Either order of the other two owners is allowed. Modulo three the two permutations are

```text
gᵢ(t) = sᵢ t + yⱼ − sᵢ xⱼ,    sᵢ ∈ {1, −1}.
```

Set a bit for each negative sign. Fix identity permutations at both ends and sum the transposition distances between consecutive permutations. Equal permutations cost zero. Unequal signs cost one. Distinct permutations of the same sign differ by a three-cycle and cost two. For distinct words, minimum nonzero cost two requires entering a transposition and leaving it again. Thus one fixed owner swap acts on a contiguous block of half-positions. Each visible edge admits such a matching. The test evaluates all 256 sign masks for each of 3,240 unordered pairs.

The first and last changed letters force the swap across their entire span. Runs of the untouched owner immediately beside that span permit independent extensions by any number of half-positions. A leftward extension is a suffix. XOR the whole left run into the fixed shift and use the complementary prefix to represent it. The rightward extension is already a prefix.

Normalize using the recorded adjacent-equality relation. At letter j repeat the bit
`fⱼ(x) = XOR over h < j of [xₕ = xₕ₊₁]` on both halves. XOR the frames of x and y into the matching mask. The interior frames cancel along every walk, and a closed walk has zero net frame correction. The test checks equality of the sorted normalized mask lists from both constructions on every edge, including multiplicities.

| Choices per sector | Three independent sectors | Undirected links |
|---:|---:|---:|
| 1 | 1 | 402 |
| 3 | 27 | 180 |
| 5 | 125 | 36 |
| 7 | 343 | 6 |
| 9 | 729 | 18 |
| 15 | 3,375 | 6 |

## Closure and concrete witnesses

Deduplicating those lists gives 21 actions. Starting with the zero assignment, the test closes supports by union of XOR translates and parity sets by symmetric difference. It obtains 1,597 supports, 33,537 support/action transitions, 1,024 parity sets and 12,486 reachable pairs of support and parity in the normalized machine.

A second breadth-first traversal permits only incident edges at each word. From `0000` it visits all 129,357 word/support pairs. Full support takes at least six steps, seven when the walk must close. The test selects one shortest closed representative for every support. The longest uses eleven steps, so the total number of ordered one-sector choices is at most 15¹¹ and fits a 64-bit unsigned integer.

| Missing assignment in position order, bit 0 first | Closed walk |
|---|---|
| None | `0000 0010 0020 0010 0100 0200 0100 0000` |
| `10101010` | `0000 0001 0002 0012 0022 0122 0100 0200 0000` |
| `01010101` | `0000 0010 0020 0120 0100 0200 2000 1000 0000` |

All three admit every assignment on every proper subset. Across the full collection, the number of distinct support profiles for observation widths one through eight is 41, 317, 753, 1,211, 1,471, 1,577, 1,595 and 1,597. A profile records every possibility answer up to the chosen width. Projection commutes with XOR translation and union, so equal profiles stay equal under the same continuation. Distinct profiles already differ on a permitted observation.

## Decoder checks

For each selected walk the test advances a 256-entry integer vector by adding the count for each ordered choice to the corresponding XOR destination. Separately, it advances the decoder using only fixed flips and prefix intervals. It tests every mask and target, including the empty observation, by summing counts over the matching assignments. This gives **10,477,917** comparisons of both possibility and odd multiplicity. The 408,832 full assignments and the 19,683 observations on the three displayed walks are overlapping subsets of that total. The original 452,954-event list is unavailable.

Six condition/query pairs per walk exercise alternating targets, disjoint parity-indexed position sets, overlapping conditions and contradictory requests. The oracle scans positive-count assignments satisfying the condition and tests both sides of the query. The 9,582 comparisons give 61 Is, 7,118 Isn't, 1,537 Both and 866 Neither. Each comparison starts from the unconditioned record. All counts assume fresh independent choices.
