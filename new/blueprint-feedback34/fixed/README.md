# Fixed handoffs · how much of the old interface can survive?

[Forward reconstruction](check.py) \cdot  [Pressure calculation](pressure.cpp) \cdot  [Lean](Fixed.lean) \cdot  [Live](Live.obl) \cdot  [Padding](Padding.obl) \cdot  [Results](replay.log)

The input is exactly the second received word of [Blueprint 33](../../blueprint-demand33/REUSE.md). The first lifted permutation permutes the live balls and leaves their union unchanged. The second systematic code appends five checks with data columns $3,5,6,7,9,10,11,12,13,14,15,17,18,19,20$ and check columns $1,2,4,8,16$. Every previous error, including no error, must remain recoverable. Thus the word ranges over $M=1848\cdot 16\cdot 21=620928$ points in twenty bits. We seek a **fixed** binary word correcting zero or one new flipped position. Two centres at distance at most two have intersecting received sets and fail the restoration target by a collision. Distance at least three suffices by disjointness.

**Results.** Twenty-five positions are exact for a systematic extension, for any common-slope affine transport with arbitrary nonlinear dependence on the second syndrome, and even for arbitrary Boolean transport retaining at least thirteen original pins literally. A hypothetical unrestricted 24-position encoder must change at least eight input pins, have full affine output span, and use at least four independent new nonlinear directions. None of these arguments excludes all unrestricted 24-codes or applies to an adaptive transcript.

## 1 \cdot  Three saturation obstructions

A matching upper bound throughout is the binary shortened Hamming check with five rows, twenty distinct data columns of weight at least two and five unit check columns. Preserve every input pin and XOR the selected data columns as the new checks. The syndrome identifies the error, including a zero syndrome for no error. This costs at most 95 XORs for the check bits, excluding optional sharing, and 25 output positions. For example, a literal unoptimized syndrome decoder computes five parities and 25 equality indicators on five bits, at most 100 binary products plus affine operations. The original corrected bits and recovered error permit reconstruction of the received word. Inverse workspace and measurement are separate.

1. A systematic extension of an $n$-bit population containing any radius-one ball requires $2^r\ge n+1+r$ for $r$ extra pins. Its centre and $n$ neighbours must all receive distinct suffixes, and the $r$ suffix neighbours of the centre are unavailable too. This bound is exact in general by shortened Hamming coding. Our second-round population contains 29,568 such complete balls.
2. Suppose each inhabited fibre of a linear statistic is denser than half its ambient coset, and transport on the coset is $Lx+g(s)$ with a common linear part and arbitrary function of the statistic. Any two full-coset inputs with a prescribed difference can be moved together into the two legal fibres. Indeed the first fibre and the translate of the second to its coset must intersect. The output difference is unchanged. Thus minimum distance on the legal population automatically holds on **all** inhabited full cosets. Here each of 21 second syndromes admits 29,568 out of 32,768 words. A fixed 24-position map of this form would therefore protect $21\cdot 32768=688128$ words, contradicting $25\cdot 688128>2^{24}$. This includes all affine encoders.
3. In decoded coordinates let $k$ be the eight-bit nonlinear label, $v$ the other twelve bits (request, first error, second error). The legal bank has 231 of 256 labels independently at every admitted $v$. Even an encoder $Lk+g(Pk,v)$ with arbitrary $g$ and rank of $P$ at most two is excluded at 24 by the same proof. Each coset has at least 64 members with at most 25 missing. Consequently if the only nonlinear key access is through inputs to binary products, at least three independent affine key directions must reach those products. This counts access rank, distinct from product count.

The **extension argument itself** is sharp at rank two. At rank three take the flag $(k_0,k_4+k_5,k_6+k_7)$ and an independent bit $t$ from the request. If the flag vanishes and $t=1$, replace $(k,t)$ by $(k+48,0)$, with 48 a binary XOR mask. Otherwise keep the input. The computed chart has no two occupied labels at difference 48 inside that zero flag. [Live](Live.obl) derives recovery of $t$ and verifies injectivity on all 462 cases. [Padding](Padding.obl) shows $(0,1)$ and $(48,0)$ coincide on the enlarged domain and leave $t$ free. Applying a linear distance-three encoder after this map preserves the counterexample to automatic extension. It makes no claim of attaining length 24.

## 2 \cdot  Every output must supply rank

Let $A$ be cube adjacency in even length $n$, $C$ the centre indicator, $S=AC$ the one-flip shell and $H=1-C-S$ the holes. All are indicators. At a shell point exactly one neighbour is a centre. The number of neighbouring shell points is even since $A^2 C$ has diagonal $n$ and off-diagonal entries zero or two. At least one neighbour is therefore a hole. Pointwise $AH\ge S$, equivalently

$$A(A+2I)C\le n\cdot 1.$$

Summing shows at least as many holes as centres and gives the classical even-length bound $|C|\le 2^n/(n+2)$. We use the local version below.

If a proposed length-24 code obeyed even one nonconstant affine parity constraint of weight $s$, the no-error and single-error possibilities would occupy two half cubes in counts $(25-s)M$ and $sM$. Each must fit in $2^{23}$, forcing $s=12$ or 13. For weight 12 fix eleven positions of the constrained set. Its last position is determined, giving a length-12 distance-three code on the complement. For weight 13 fix the eleven complementary positions. The remaining words have constant parity and hence minimum distance at least four. Puncture one position. In either case there are at most $2^{11}\lfloor 2^{12}/14\rfloor =598016$ centres, too few.

Thus all 24 output columns and a unit are linearly independent as functions of actual inputs. Starting with twenty pins and a unit, a circuit of XOR and binary products needs at least four scalar products, each adding at most one rank. The bound already grants arbitrary affine mixing.

## 3 \cdot  Pressure after retaining pins

Keep any $p$ distinct old coordinates as distinct output coordinates up to fixed complements and permutations. All other outputs may be arbitrary. At each retained value $y$, let $m(y)$ count the actual old words above $y$. Marginalization of a cube adjacency over hidden coordinates gives $B=A_p+(24-p)I$ because each hidden flip permutes the summed fibre. Therefore

$$ B(B+2I)m(y) \le  24\cdot 2^{24-p} $$

for every $y$. This tests the old population alone. For each proposed coordinate subset we compute the left side at its worst $y$. The pressure shown is the smallest such worst value over the subsets.

| Pins kept | Subsets | Minimum peak | Allowed | Passing |
|---:|---:|---:|---:|---:|
| 13 | 77,520 | 49,330 | 49,152 | 0 |
| 12 | 125,970 | 97,044 | 98,304 | 44 |

Any larger literal retention would also retain a thirteen-pin subset, so at least eight pins must be recoded. A passing subset only survives this necessary test. This conclusion is layout dependent.

[The calculation](pressure.cpp) generates the full twenty-bit support by decoding first the outer then the inner syndrome. Start the pressure array at $p=20$ with $m$ the support indicator. Summing over a dropped pin simply projects this array by the same adjacency identity. Recurse over dropped positions in strictly decreasing order to visit each subset once. Compute the two displayed minima and verify both extremizers independently by explicit single and double neighbours on retained bits. [Python](check.py) instead generates the 620,928 words by forward transmission and flips and independently checks the best thirteen-pin mask, dropping positions selected by 16503 in little-endian binary. On $n$ pins the exhaustive certificate costs $O(n2^n+3^n)$ elementary array operations and $O(2^n)$ words. This is offline evidence on an explicit finite bank. No such search is billed to a deployed read.

Run `python3 -B fixed/check.py` with C++17, Lean 4.36 and `OBL` set to the pinned interpreter. The default demand is the regenerated Blueprint 33 relation. `DEMAND33` can supply an independently regenerated path. Both programs are regenerated and five judgments individually inverted. Lean checks the shell parity arithmetic, edge counting bound, shortening and density inequalities. The general geometric arguments are written proofs and the layout search is an exact finite check.
