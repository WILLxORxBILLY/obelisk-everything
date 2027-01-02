# Six simultaneous questions and the exact cost of extending them

[32-word source](packed.obl) · [Incidence proof](packed.py) · [Lean](Packed.lean) · [Extension](buttons.py) · [Lower bound](context_cover.cpp) · [Physical test](BUTTONS.md)

Here a setting is **one joint measurement at the reference reader**. A square uses two logical qubits. Nothing about the actual reader's dimensions or its projectors is assumed. The physical argument in [Buttons](BUTTONS.md) supplies the joint sign relations on its state support from classical correlations with a separated reader. This page proves the algebraic part and prices a specified menu. A pair of abstract port names alone does not supply separation.

## 1. From positive production to a signed square

[The replay](NATIVE.md) gives the actual eight rows, positive closure, q, the polar b and the multipliers η so J_x J_y=(−1)^η(x,y) J_{x+y}. The first available singular hyperbolic pair and its successive orthogonal complements give

    (6,33), (9,18), (105,106), (151,255).

Each pair has b=1 and all other comparisons between the eight chosen entries vanish. Each J here squares to I. Group the pairs into two squares per bank. Within one square use local integer masks 1,2,4,8 for the two pairs in that order. The signed square uses the array

    X₁          X₂           X₁ X₂
    Z₂          Z₁           Z₂ Z₁
    X₁ Z₂       X₂ Z₁        (X₁ Z₂)(X₂ Z₁)

whose local masks are 1,4,5 / 8,2,10 / 9,6,15. Cells commute on each of the six lines. The row products and first two column products are positive. The last column product is negative. This is the Peres–Mermin square. The orientation matters. [The code](packed.py) evaluates the actual ordered products with Rust `word` and `enact`, not just the mask sums. For the raw section J, each triple x,y,x+y has sign bit η(x,y) instead. The decoder keeps those bits and the proof rephases the nine entries to the displayed products. The original first-pair program uses every dictionary word. The added `switch` calls encode the six Boolean parities as 24 clauses, refute a simultaneous classical table and exhibit feasibility after any single line deletion. The interpreter's switch test asserts forced off when the clauses are inconsistent.

Conversely write a,b,c,d for the four upper-left entries in row order. Joint measurability on the support gives commuting reflections in each line. The last cell has two expressions, so

    (ac)(bd) = −(ab)(cd).

Cancel a and d on the outer sides. This forces cb=−bc. Also (bd)(ac)=(ac)(bd), ab=ba and cd=dc, so cancelling b and c gives da=−ad. [Lean](Packed.lean) proves both identities on arbitrary involutive actions with a central inversion. Each pair is therefore a full two-by-two factor. For example the first reflection splits the space into its two eigenspaces and the second interchanges them unitarily. Identify their bases by that interchange. Operators commuting with both act only on the remaining multiplicity. Repeating for all commuting pairs identifies the full tensor factors, also over the reals.

## 2. Exact packing theorem

Use six settings. In each square permute its six lines across the settings, taking one line at a time. Each setting is answered jointly across **all** squares. For a square record the partition of the six settings into its three row times and three column times, forgetting which part was called rows.

**The six joint settings force all squares to act on mutually commuting factors if and only if no two partitions agree. The capacity is exactly ten squares.** This is the static incidence game with individual cells checked against the other reader. At least six settings are necessary to test every line in this menu. If a line is missing one can realize that square by scalar answers and let the other squares use separate factors.

For a pair of squares let S contain pairs of local masks whose operators commute across them. Every jointly read line pair adds nine entries. Include all pairs with a zero mask. If (a,x),(b,x) belong then so does (a+b,x), since within a square the sum denotes the product up to scalar, including skew products. Use the same rule on the other side. Iterate to closure. No inference presumes that *untested* commutators are central.

There are just 720 relative permutations of lines. The [exhaustive check](packed.py) builds the nine initial pairs per setting and runs this monotone deduction. For all 648 permutations with different partitions every one of the 225 nonzero pairs follows. For all 72 equal-partition permutations exactly 105 follow. The latter cases really can collapse. Relabel one square by permuting rows, columns and possibly transposing, so the two requested lines always coincide. Reuse the first square's operators. Correct any changed line signs by changing individual cell signs. The difference is an even parity vector on six lines, and cell changes realize all 32 such vectors, since they are the edges of the connected row-column incidence graph. Both squares then use just one factor. All other squares may remain independent. There are exactly (6 choose 3)/2=10 possible partitions, giving the bound and construction.

With one uniform setting, one uniform square and a uniform cell in its requested line, a local classical strategy succeeds at most 17/18. Condition on its shared randomness. A fixed cell table violates at least one line per square, so at least one of eighteen responses must fail. Tables with one violated line and a one-cell repair there attain this bound. This calibration game has a different distribution from the full button test.

## 3. Four squares and fourteen real settings

Use four squares, two in each bank. Take the first four distinct partitions in lexicographic order of the part containing setting zero. Within each part take lines in index order. For the full button test a setting now reads a commuting real basis of **four independent grades per bank**, returning one byte across the two. The initial six settings use the selected pair of lines in each bank. Their products are also usable. A rank-four totally singular space supplies fifteen nonidentity readings, with the correct η signs. In a bank the first six settings give 67 distinct grades. In each original four-dimensional square space the nine singular masks are already fixed by the signed-square proof. The other readings in the initial six follow by multiplication across the two squares.

The full terminal orbit requires all 135 nonzero singular grades per bank. [Extension data](cover.py) specify eight more bases per bank. These use a local byte with the high nibble for square one and the low nibble for square two. The decoder converts both by the displayed hyperbolic pairs. The replay verifies singularity, commutation and independence for every basis. It then repeatedly closes the known labels *within each measured space*. If x and y are fixed and jointly read, the output at x+y is fixed with sign η(x,y). This determines all 135 labels in each bank. The full prescription uses fourteen settings with the same number of bits in each. Only the first six have to contain square lines.

### Why seven additional settings never suffice here

Fix the initial six settings above, allow any further totally singular joint spaces on each bank, and require full raw signed calibration by these predictions. Smaller spaces can be enlarged to rank four. This follows by extension in the split hyperbolic geometry or directly by generating the spaces level by level. The first bank alone gives the lower bound.

1. [Generate](cover.py) every span by adjoining a singular vector above the current maximum whose sums with the previous space are all singular. No space is lost. In binary echelon order a basis with increasing leading bits has exactly this property. There are 270 rank-four possibilities. Among the 135 points, 36 are sums of a charged point in each square. None is in the initial six. At most six of them belong to any additional space.
2. [Enumerate](context_cover.cpp) every cover with at most seven more spaces. Branch on a missing point and try every space through it. Discard a branch only if its remaining slots cannot cover all missing points at fifteen each or all missing double charges at six each. Deduplicate unordered covers. There are **58** covers. Six additional spaces do not cover. The rank test below also excludes shorter menus by extending them to seven.
3. Permit an unknown flip f_x of each raw observable. Set f_x=0 on the initial 67 points. Impose f_x+f_y+f_{x+y}=0 on all measured triples. Binary elimination gives the following counts.

| Dimension of surviving flips | 2 | 3 | 5 | 6 | 8 |
|---|---:|---:|---:|---:|---:|
| Covers | 8 | 18 | 2 | 24 | 6 |

These flips are physical ambiguities under the stated untrusted controls. Alice flips the corresponding bits, consistent with every tested product. Bob can keep his initial entangled factors untouched and update a finite label for the entire ideal signed conjugation permutation as the two buttons arrive. At the stop he measures the requested initial grade with the computed sign and the same extra flip. No future input or cut delimiter is needed. All comparisons pass. Yet the initial square generators are fixed, and their products have a unique sign. The nonzero flip cannot agree with the prescribed complete signed action, which predicts those products for the terminal scripts. If a point is absent, the same construction can change that point alone. This proves minimality for the indicated extension of the six settings, without claiming a lower bound for arbitrary measurements or alternate initial geometries.

Run `python3 -B packed.py "$OBELISK_LANG"`, `python3 -B buttons.py "$OBELISK_LANG"`, and `lean Packed.lean`. The full [replay](replay.sh) builds the C++17 cover search from source, feeds the generated spaces and prints the nullity distribution. The group extraction and support arguments are mathematical.
