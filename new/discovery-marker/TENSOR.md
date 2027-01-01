# Compile the complete 47-bit answer without supplying role order

[Net](tensor/net.json) · [Native verification](tensor/Apply.obl) · [Summary](tensor/summary.json) · [Compiler](tensor.py) · [Previous joint circuit](../force-discovery/README.md#the-full-joint-function)

From the same ten inputs the emitted circuit computes the two flags, five seven-bit offer replies and ten pop bits. This includes E and every denial. It is exactly zero on all 793 unused inputs. Its cost is **208 changes, 1,044 others and depth 26**, compared with the preceding 254, 1,353 and 54. This comparison uses the static answer contract. Request multiplexing belongs to a further stage.

## Forced part of the calculation

Partition the inputs into mask bits and local bits. For each live mask value take the matrix of answers on all local patterns, with missing rows set to zero. Subtract any one row from every row over the binary field. Let r be the rank of those differences. Equivalently this is column rank modulo the constant. If the mask indicator is available and local Boolean functions are free to read, **exactly r** products of this specific mask by local readings suffice to provide this slice, with only linear recombination allowed. Necessity follows by dimension. Sufficiency follows by selecting any basis modulo constants. This bound is additive in a compiler requiring separately available slices with separate products. It does not lower bound unrestricted shared circuits.

For b local bits, preparing all local readings has exact price 2^b−1−b by the dimension deficit. To construct them split all current point indicators by the next bit, omitting one product since their high children sum to that bit. On the mask side recursively choose between this full construction and disjoint coordinate splits joined by one product per occupied projected mask. Dynamic programming minimizes the price of that recipe over all such trees. The compiler checks every pin subset except where preparing local readings alone costs more than 231, above both reported witnesses. No ordering or partition of roles enters this search.

## What was supplied

The compiler family, rank algorithm, and an optional way to expose repeated outputs were designed here. The direct computation without output preprocessing takes 219 changes. A first attempt using only nearest-bit improvement retained unrelated pop columns and cost 220. In the final second pass, associate an output with a unique nearest input if the mismatch count is less than half the output's weight on live keys. Keep the most repeated associations by input multiplicity. This recovers six groups of five copies without supplying the role layout. Subtract the corresponding bits on live rows and add a support column. Multiply support by each reused bit once to restore the output everywhere.

The winning partition has 5 local pins and 13 live masks. It spends 26 on local preparation, 18 on mask generation, 158 on the 13 ranks and 6 on restoration. The mask contains all four grade pins and the highest history bit. Neither the particular decomposition family nor the echo heuristic is claimed to follow from static comparison. Basis and split ties may alter wiring.

## Replay

Use the pinned CORE and OBL exports in [history](HISTORY.md). The input extractor cross-checks the archived native columns against the atlas and Swift machine. The synthesis receives the case mapping. Both outputs are evaluated over all 1,024 inputs. The selected circuit is checked again by 47 native force judgments. Exit 0 with Python 3.12.14.

```bash
tmp=$(mktemp -d)
OUT="$tmp" python3 -B tensor.py
diff -r tensor "$tmp"
```
