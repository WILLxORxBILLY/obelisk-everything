# 25.6 · One large class can carry many triples

[Algorithm](colors.py) · [Route tests](palette.log) · [Upper construction](CODES.md) · [Sharp lower](SLICE.md) · [General price](EXACT.md)

**Theorem.** Call a type heavy here if it occurs at least three times. Suppose the heavy types are independent, with multiplicities
$$ k,\ \underbrace{3,\ldots,3}_{g},\qquad 1\le g\le k-1,\qquad k\ge3.$$
Allow arbitrary other singletons and pairs, including dependencies with any heavy types. Then the exact unrestricted four-turn price is **$L+k$**. For $g=0$ with one heavy type it is $L+k-1$ by [24.8](../bank24/FOUR.md). Thus the first additional triple costs one extra direction and up to $k-2$ more triples can share that increase. This concerns the excess. The change to the rank floor itself can be large.

The lower bound is [25.3](SLICE.md). For attainment, extend the heavy directions to a basis of output space in descending multiplicity order. Use $r+k$ gate labels $[I_r\mid P]$ in these coordinates. Positions are called primary and extra respectively. Index the extras by a center and $k-1$ leaves. Construct the rows of P as follows.

1. The large class uses all leaves.
2. Each additional triple uses the center and its own distinct leaf.
3. Remaining rows each use one extra, prescribed below.

For each heavy class use the direct primary position and, for each of its incident extras j, a recovery using j and the primary coordinates of **all other rows** incident with j. Each such recovery has the correct XOR. Two rows share at most one extra, so the recoveries within each heavy class are disjoint. Every singleton is a primary sum, possibly involving several coordinates.

Let h be any double's target in this basis. If a vector x of extras gives Px equal to one everywhere on the support of h, then the disjoint masks $(h,0),(h+Px,x)$ suffice. Here is how to generate the needed masks uniformly.

* If there is an unused leaf among the triples, choose it together with the center. Use the lowest indexed chosen extra for all remaining rows. Now $Px=\mathbf1$.
* If every leaf is used and $k-1$ is odd, select all leaves and put the remaining rows on the first leaf. Again $Px=\mathbf1$.
* If every leaf is used and $k-1$ is even, put remaining rows on the center. Start with x the center alone. Px misses only the large row. If h needs it and omits some triple row, add that omitted triple's leaf to x. This toggles just the large and omitted rows.
* The last possibility in that even case is h containing **all** heavy coordinates. Use two masks $(h+Pu,u),(h+Pv,v)$ where u selects one leaf and v selects the center. The large row sees the leaf. Every triple sees the center, and the chosen leaf's triple sees both. On every heavy row the two primary corrections therefore have no overlap. On any remaining row only the center is seen, so regardless of the target bit the two corrections remain disjoint.

All recoveries have their assigned label XOR. At most one site per type uses each gate. Apply [the shared diagonal identity](CODES.md) using the available cross terms, then change the output basis back. Elimination and scanning positions suffice in polynomial time in the route length, before emitting the full bank. The rank-two version can use [the shorter direct arrangement](CODES.md). No guard, decoder or free choice of a route has been added.

### A genuinely dependent route

Take consecutive edges 01, 12 and 23 three times each, and edge 03 twice. The [literal path and computed columns](palette.log) give types 19, 22, 28 and 25 with $19+22+28=25$ under XOR. The heavy three are independent. This triggers the last case above. The rank is three, the full dimension 193,747 and the rank floor 193,702. The six shared slots have the following labels in the measured row basis, low bit first in the integer mask.

| Slot | Site indices starting at zero | Mask |
|---:|---|---:|
| 1 | 0,4,7,10 | 3 |
| 2 | 1,3,8 | 6 |
| 3 | 2,5,6,9 | 4 |
| 4 | 1,4,9 | 5 |
| 5 | 2,7 | 7 |
| 6 | 5,8,10 | 2 |

For example sites 9 and 10 recover the same direction by $4\oplus5=3\oplus2$. Three slots beyond the rank yield **193,705**. This large count is a mathematical price with checked slot masks. [The control](palette.py) also verifies 35 actual switch paths, 27 auxiliary label systems including every remaining nonzero binary type doubled, and a smaller 25,189-product emitted bank on 256 rows.

### Remove the independence hypothesis in dimension three

**Second theorem.** If the heavy span has rank three, one heavy type has multiplicity $k\ge3$ and all other heavy types are triples, the cost is again **$L+k$**, even for dependent heavy types and with all remaining pairs and singletons arbitrary. This includes **four dependent triples**. On a route at most four distinct heavy types occur in this span by the terminal constraint.

Choose heavy basis vectors starting with the large direction. In their three coordinates take the six labels $(1,2,4,3,5,6)$, represented by binary masks. Here are disjoint recovery sets, themselves encoded as six-bit masks with the first position least significant. The last column gives two disjoint representations with exactly one using position four, even for a zero local target.

| Target | Three | Marked pair |
|---:|---|---|
| 0 | unused | 11,0 |
| 1 | 1,10,20 | 10,1 |
| 2 | 2,9,36 | 9,2 |
| 3 | 3,8,48 | 8,3 |
| 4 | 4,17,34 | 26,4 |
| 5 | 5,16,40 | 14,16 |
| 6 | 6,24,32 | 13,32 |
| 7 | 12,18,33 | 12,18 |

Verify each entry by XOR of its indexed labels and disjointness by bit intersection. Add a primary label for each of the other $r-3$ basis directions, and XOR all these directions into the fourth of the original six labels. Heavy targets have zero outside part. Use the three representations, compensating the one using position four, if present, by all new primary labels. Pairs use their marked pair on the three-dimensional projection. Add each new primary to just the representation requiring correction on that coordinate. The two uncompensated outside parts are complements, so no position is used twice. Singletons can use the first representation. Add $k-3$ dedicated labels for the large class. This gives $6+(r-3)+(k-3)=r+k$ positions. The [slice lower bound](SLICE.md) completes the proof.

On the same cycle with multiplicities 3,3,3,3 the price is **256,114**. The extra site 11 uses positions 1 and 6 with $3\oplus2=1$. [Tests](palette.log) check the six-label algebra even with all seven possible heavy directions and 24 additional pairs as auxiliary data. The actual route with an extra disjoint triple edge raises the heavy rank to four and keeps the dependency. Neither shortcut applies. The reported refusal there concerns these two constructions alone.
