# 5. Exact source data and reversals

[Data generator](examples.py) · [Affine address family](syntax.py) · [Walsh count](walsh.cpp) · [Log](examples.log) · [JSON](atlas.json)

## 5.1 The product frontier

The data include the entire gamma-coded circuit and tagged CNF, plus seed answers and full models at $b=1,\ldots,5$, $h=2$. There are additional cases at $(b,h)=(2,3),(2,4)$. For fixed $N,a,T$ seed, AND and NOT counts respectively, the tagged CNF has $V=N+3+a+T$ declared variables. Its clauses have multiplicities $3,2a+2T+2,a$ for lengths $1,2,3$. The prefix has variable index 0, the seeds indices 1 through $N$. The two constants and all gates follow. Use the [circuit and tagged conventions](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization). Both polarities of the prefix are tested for each seed. Defining clauses make wire values unique.

All 180 grid cells of §1 include the attainable count on the raw cube, tested against the formula in the positive region. For $b=2$ there is an independent optimization for zero and one product. Enumerate every linear subspace of the five exposed coordinates, or six with the product. A change of basis or constant just relabels decoder fibres. For the extra product, dependent linear parts give an affine result. Otherwise each pair spanning the same binary plane gives the same quadratic modulo affine terms, by expansion of a two-by-two invertible change of basis. This leaves 155 representative products. On each exposed image, accept exactly those nonempty fibres containing no disabled seed. The count for width at most $w$ is the maximum through dimension $w$. Lower rank can always be padded by adding independent formal linear forms up to full dimension, preserving any former decoder. The results are

| Products | Subspaces per case | Maximum out of 32 in order from width zero |
|---|---:|---|
| 0 | 374 | 0, 0, 0, 4, 8, 16 |
| 1 | 2,825 | 0, 0, 8, 16, 16, 16, 16 |

Once half is reached the inner loop skips further comparisons at that width. The five exact signed minorants and failure laws of [§4.7](SLICE.md#47-a-closed-form-on-the-start-cost-example) use integer Walsh sums without floating point.

## 5.2 Which small paths meet the actual promise?

For $M$ Walsh rows let $t=M/2+\lfloor r/2\rfloor+1$. For each of $b$ blocks compute the $2M$ complements once. For every ordered pair of distinct rows update $t$ unary thresholds for each of $M$ matches. Use one AND for the update product and one AND plus three NOTs for OR. The winner test uses $M-2$ further ANDs per candidate, then $M-1$ ORs for the block, and finally $b-1$ ANDs combine the blocks. With $J=M(M-1)$ the exact counts for this intentionally unreduced circuit are
$$ a=b(2tMJ+M(M-2)+M-1)+b-1,\qquad T=b(2M+3tMJ+3(M-1)). $$
The two input references of each AND are retained even if a constant or repeated. Large scales use [§2.4](HOPS.md#24-uniform-parameters-at-every-sufficiently-large-length) at $r=1$ and true $N=n$, including slack bits. The JSON flag `tested` means the sufficient arithmetic conditions pass. When they fail, the candidate's listed cost is for comparison only. The theorem's uniform construction uses the safe fallback. Printed logarithms are plotting coordinates. Lengths use integer arithmetic.

Here $b=1,r=1$. Count by replacing each repeated pair of input signs by its sum in $\{-2,0,2\}$ with respective multiplicities $1,2,1$. The C++ transform counts all $3^M$ possibilities with those weights, checking equal winner counts and total weight. The independent Python procedure also enumerates the raw cubes up to $M=8$.

| $M$ | Enabled | Total | At least half |
|---|---:|---:|---|
| 4 | 112 | 256 | No |
| 8 | 32,064 | 65,536 | No |
| 16 | 2,379,324,416 | 4,294,967,296 | Yes |

Only the third is used here as a legal dense instance. It has 16 equal components of 148,707,776 seeds each. The [circuit](walsh16.raw.gz) contains 4,537,782 bits and the [tagged CNF](walsh16.cnf.gz) contains 18,495,991 bits, stored as compressed ASCII zero/one streams. Both are generated, parsed back and evaluated on five selected seeds including the failed middle, the legal bridge endpoints and both standard rows. The [witness file](walsh16.cases.gz) is compressed JSON. Clause checks apply to those fixtures. The full census is a separate exact calculation on score margins. No claim of checking four billion full CNF assignments is needed. SHA-256 in the log applies to the decompressed streams.

## 5.3 Scope

The five address variants use [§3.5](SYNTAX.md#35-finite-checks-and-scope). The syntax length theorem also has a separate interpolation proof at every sufficiently large integer bit length. The nine plotted address scales use the simpler subsequence, with exact values in decimal strings. The [native examples](native/README.md) use their own declared seed bits and one-bit prefix. None of these small controls asserts a computational lower bound from an exponentially long table.
