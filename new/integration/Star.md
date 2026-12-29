# The six-leaf star fails

## 1. What is forced

For the [eight-name menu](Six.md), take **all finite chronological words**. Retain just six separate ordered lists, one per fixed positive target. Require the full response to arbitrary extensions. **Only two disjoint three-leaf stars remain possible at six.** This eliminates 376,180 of the 376,740 distinct six-pair banks. Repeats already fail. The previous [19 failures](Runs.md) and insertion argument leave two shapes. The following single collision eliminates the 56 placements of shape 270 by common-prefix transport. No one-probe equivalence is assumed.

The center is site 2 and the unused site is 3. Compare these cases in order.

```
EFAHEFHEFDHHEFEGFEGFECGBGFE
AHEFEFDHEFDHEGFEFECGFECBG
```

| Target | Complete list in either case |
|---|---|
| 12 | EFEFEFEFEFEFEB |
| 24 | AEFEFEFEFEFEFE |
| 25 | AEFEFEFEGGFECB |
| 26 | AEFEFEFEFEFECGBG |
| 27 | AHHEFDEFEFEFEB |
| 28 | AEFEFDHHEFEFEFEB |

Both permutations end at 31426587 in site order. The sign sets in starting coordinates are 123457 and 68. They are complements. A direct test of the original turn recurrence on the column touching A alone gives output masks **35 and 19** in little-endian A through H order. The E coefficient goes from 0 to 1. Equivalently add X touching A and Y touching E with X and Y mutually silent. After the words applied to X, Y reads 0 and 1. These probes witness the answer difference. Neither is an input history.

[Lean](Star.lean) checks the six full lists at their comparison profiles and both response values. [Python](doublecheck.py) checks both positive lifts, all other pairs, the shape orbit, signed description and all 256 columns. Exactly the six displayed pairs agree as ordered lists. [Replay](logs/star.txt).

## 2. What is supplied

The discovery used the two pendant paths 378 and 156. Here is why. On 378 let x,y be the tokens at 8,7. Write c for center, o for unused, L for any leaf, and pᵢ for the running parity of F on list i. This is the XOR of signs of c and i. Track the sign of x except that in state (o,L) track the sign of L. This bit starts at zero. Each ordinary command outside H,D leaves it unchanged. At D its change is

* the XOR of the two reporting parities for two leaves,
* the XOR of all six for c,o, by even total sign,
* zero for a leaf with o,
* pᵢ for c with leaf i. That list is silent here, but the value is constant throughout this stay together on 78. It was zero initially or read at the preceding H bringing them together.

At H the bit changes only when x is o. For two exchanged leaves the change is the XOR of the two reporting parities. For c with leaf i it is the XOR of the other five parities, again by even total sign. These formulas follow by cancelling the old and new tracked signs. They apply after reflecting the tree as well.

Thus matching ordered rosters of exchanged tokens on **either** pendant path would suffice with the six lists. In fact only the parity of use of each reporting ordinal in this calculation matters. Matching rosters match the ordinals on the path, hence match every parity used. Equal final lists give identical final placements and permit only a simultaneous eight-token sign reversal as a nonzero difference. A single agreement of tracked signs excludes that. The displayed words disprove any inference of this extra synchronization from the six lists.

## 3. The minimum repair

On this ordered two-case domain the least collision is (0,1). Neither answer is forced. One extra binary distinction suffices and zero cannot. [Native source](Star.obl) encodes the common record by a constant after the list check, and executes the actual words on the augmented table. [Receipt](logs/star.json) · [five negative controls](logs/star-native.txt). For the entire star bank one additional history to the unused site gives the [seven-target star](Triangle.md), hence exactly one additional history is needed when retaining this bank. For arbitrary fixed banks the lower and upper bounds are still six and seven.

## 4. The next irreducible reduction

The construction uses two different factorizations of an endpoint exchange. Read each column down and concatenate, ignoring the gaps.

| Left | Right |
|---|---|
| EF | |
| AH | AH |
| EFHEFDH | EFEFDHEFD |
| H | H |
| EF | |
| EG | EG |
| FEGFECG | FEFECGFEC |
| BG | BG |
| FE | |

In the first unequal long row suppress the duplicate-edge pairs. HDH and DHD exchange the same endpoints. Place the center at 1 and the unused token at 7, as the prefix does. The lists for the leaves on 3 and 8 agree across that row. Each of the four other lists sees two EF blocks on the left and three on the right. The difference of sign sets is all four tokens on 1378. The second unequal long row reflects the construction and reverses each duplicate block. This is how a discrepancy can move between the branches despite the [common reduction exclusion](Runs.md). The full lists above check the joins, which are essential. The total length is 52. [Horizon](Horizon.md) gives 34 as a lower bound, so minimal length is open.

There is now a **single fixed decision problem**. For example take 12,15,16 and 34,37,38. Any success at six transports to this bank. Any failure here proves seven necessary. Its two centers require separate absolute sign tests. There is no unused token to transfer the construction verbatim.
