# A sharp uniform control for the triangular matrix

[Lean statements](Tags.lean) · [Six reports](Tags.log) · [Exact data](controls.json) · [Shared cost semantics](../../ALGORITHM.md) · [Conditional order theorem](../atlas/SWITCH.md)

## 9. Identical comparison, three different ambiguity profiles

For $p\ge1$, take a $p$-bit integer $i$ and bit $b$. Use the actual [Promise.code](../Promise.lean) with the $p$ tags for $i$ in big-endian order, no extra index block, prefix $x$ and one free suffix variable $z$. Each tag is the tautology $(x=i_j)\lor(x\ne i_j)$ with this literal order. Append the unit $(x=b)$. The solutions are $(b,0),(b,1)$.

There are $p+1$ clauses and $2p+1$ literals. The [gamma format](../atlas/scale/README.md) takes exactly $H(p)=9+7p+g(p+2)$ bits per formula. One uniform generating procedure copies the index bits into tags with their complements. One uniform polynomial-time observation parses both inputs and reads
$$
 D((i,b),(j,e))=b[i<j].
$$
Use ordinary comparison of the tag integers even across different lengths. Give zero on syntax outside this family. For the $N=2^p-1$ rows $i=0,\ldots,N-1$ compare opposite $b$ values against columns with indices $j+1$, $j=0,\ldots,N-1$. The difference is $[i\le j]$, of rank $N$ over every field. This realizes every finite size inside a fixed uniform family. The fixed-layout grids need not form one nested infinite sequence. The same observation also admits an infinite sequence with growing tag lengths by writing each nonnegative integer in binary, using at least one digit.

Record all ordered pairs with repetition on a nonempty list of length $m$. On this family the **maximum** answers per record are

| Raw outputs on each pair | Maximum support | Reason |
|---|---:|---|
| $D$ | $2^m$ | Equal tags make every comparison zero |
| $D,b\oplus e$ | 2 | Relative XOR leaves at most a common shift and both shifts attain the same record at equal tags |
| $D,b\oplus e,b$ | 1 | Every first sign of a pair's final unit is exposed |

The second column describes these particular panels. The minimum on this restricted family is one. An observation is free to read the final units. The matrix alone cannot distinguish any of the three cases.

## 10. Exact shared cost at fixed layout

On two $p$-tag slots consider the raw $2p+2$ independent bits $(i,b,j,e)$. All remaining input fields are fixed or affine in these bits. For each of the three pair panels the minimum number of paid products for the actual output wires is **exactly $p+1$**.

* Upper bound. Start $l=0$. Scan from the least significant position to the most significant. With left and right bits $a,d$ replace $l$ by $l\oplus (a\oplus d)(d\oplus l)$. At equality keep the previous comparison. Otherwise take $d$. This uses one shared product per position and one more for multiplication by $b$. Other outputs are affine.
* Lower bound. Set every right tag bit but the low bit $d$ to zero. Then $D=b\,d\prod_h (1+i_h)$ over the binary field. Its degree is $p+2$. By [the shared expansion](../../GATES.md) an actual single output of a bank with $s$ products has degree at most $s+1$, even with arbitrary reuse. Projecting to this wire gives $s\ge p+1$.
* With zero products and a free decoder, the minimum widths are **$2p+1,2p+2,2p+2$** respectively. Every kernel direction of the affine record is a translation preserving the requested outputs everywhere. A period of $D$ cannot flip $b$, since all zero-$b$ inputs have output zero and some one-$b$ inputs give one. For $b=1$ all rows of the comparison have different weights $2^p-1-i$ and all columns have different weights $j$. Translation permutes columns and preserves row weights, so it cannot move any row. The same holds for columns. Only $e$ can be forgotten, and even that direction changes $b\oplus e$. Rank-nullity gives the lower bounds. Revealing the corresponding raw bits suffices.

These are pair costs. Invoking the comparator separately for $m^2$ pairs costs at most $m(m-1)(p+1)$ paid products for equal layouts since the diagonal comparisons vanish. This is not claimed optimal with joint sharing. Variable-layout parsing is included in the uniform time argument, outside the fixed-layout gate count.

[Tags.lean](Tags.lean) proves the CNF, syntax, triangle and tie identities for any bijection between ordered tags and words, the common shift equivalence and the one-product recurrence. The binary bijection, degree restriction, width and rank arguments are by hand. Run `lean -j2 -DwarningAsError=true Tags.lean` with [PairFamily](../atlas/native/PairFamily.lean) and its dependencies on `LEAN_PATH`. It reproduced `Tags.log` with exit zero. Run `python3 -B uniform.py` in this folder for the [finite checks](uniform.log), including all tag comparisons through eight bits, all translation directions through four bits and all list records for $p=2$ through length four. Other controls in the same file exhaust every nonempty sound omission set at every threshold through $m=10$, two small guarded bases with both switch fixes, and six exact labelled-stop examples.
