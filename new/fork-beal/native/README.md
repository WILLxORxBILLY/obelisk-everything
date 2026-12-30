# Same price, same leading term, different attainable words

New finite controls for the [Fork and Beal questions](../../../recovery-20261228/reports/Codex-midnight-to-morning-breakthrough-chain.md). The calculations use the [algorithm's fibre and force tests](../../../algorithm-20261223/ALGORITHM.md#11-the-judgment), [the 32-word dictionary](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md), and [the Rust affine-bank implementation](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L1266-L1331) at the consolidated base. The selectors illustrate the [recovered shared cost statement](../../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L546). The checks below are independent of having that original Lean source.

## A shared product with two different uses

[Saturation.obl](Saturation.obl) uses all 16 assignments of $x,y,z,t$. The target word is $(x,y)$. Write $h=yz$. Each row is a separate record choice.

| Record | Counts of 00, 01, 10, 11 at level 1 | Parities of sums of $1,x,y,xy$ there |
|---|---|---|
| $A=xh\oplus t$ | 2, 2, 2, 2 | 0, 0, 0, 0 |
| $B=x(h\oplus t)\oplus y$ | 0, 4, 2, 2 | 0, 0, 0, 0 |
| $C=z(xy\oplus t)\oplus x$ | 1, 1, 3, 3 | 0, 0, 0, 1 |
| $D=(1\oplus x)zt\oplus y$ | 1, 3, 0, 4 | 0, 0, 1, 0 |

At level 0 subtract each count from four. All four records use every input, split the cases eight and eight, and take exactly two changes apiece. The cubic term in each rules out a single change of affine inputs. The first three have **the same cubic term** $xyz$. Although $A$ and $B$ have identical parities on both fibres, only $A$ leaves every word possible. In $C$ the lower term $zt$ times $xy$ supplies the complete degree-four term. The highest term $xyz$ times $xy$ reduces to $xyz$ on Boolean inputs and contributes nothing to the parity. In $D$ the product with $y$ reaches degree four, while multiplication by $xy$ cancels the two contributions because $x(1\oplus x)=0$.

The four indicator functions are external probes excluded from the formation price. The program checks the force verdict for each probe on each of eight attained fibres. Here "free" proves that word occurs and some other word occurs. Forced zero proves absence. Seven one-step `build` queries check the availability of each intermediate and each subsequent use. The four counts are independently read from native outputs and checked against the exported target tables in [Cubic.lean](Cubic.lean).

**The joint cost of $A,B$ is exactly three.** They share $h$ and use one further gate each. For the lower bound [Cubic.two_impossible](Cubic.lean) rules out two shared gates in affine-layer normal form. Either input to the second can be any affine combination of raw inputs and the first gate. Each answer can use both gates arbitrarily often, which collects to one coefficient per gate by XOR. One can pad shorter programs with unused gates. On the face $t=0$ both answers have odd parity. The first product of affines has even parity there, so both outputs must use the second gate. Their XOR has odd parity on the rectangle $y=z=0$, so their first-gate coefficients differ. But on $t=0$ their XOR is affine. Therefore the first gate is affine there and so the second gate is a product of affines there, a contradiction. The normal form argument is by hand. `Cubic.backed` matches both functions to the native certificate at every input.

## An unbounded family by hand

For every $n\ge4$ take $x,y,t$ and $n-3$ further bits, replacing $z$ everywhere by their conjunction. Now the counts in rows $A,B$ multiply by $2^{n-4}$. For $C$ the counts are $1,1,2^{n-2}-1,2^{n-2}-1$. For $D$ they are $1,2^{n-2}-1,0,2^{n-2}$. The parity columns stay unchanged. Each record has degree $n-1$ and exact cost $n-2$. In particular, for arbitrarily many inputs the entire highest homogeneous part, exact cost, fibre sizes and **all** target moments modulo two still fail to determine support.

Here is the degree bound with arbitrary sharing. Start with one output, expand its affine expression in the bank and substitute gates in reverse order. In each monomial each variable appears at most once by idempotence. Replacing one gate by the product of its two affine operands therefore increases each monomial's degree by at most one. This gives degree at most one plus the number of changes. The displayed expressions attain the bound, including the cost of constructing $z$.

The joint cost of $A,B$ is exactly $n-1$. For any shared bank their combination $A\oplus B\oplus y=t(1\oplus x)$ requires at least one gate coefficient, since it is nonlinear. On restricting $t=0$ it vanishes. The last gate having nonzero coefficient in that combination can then be replaced by an affine expression in earlier wires everywhere downstream. One gate is saved. Yet $A$ restricted to that face still has degree $n-1$, so at least $n-2$ gates must remain. Sharing $h$ attains the resulting lower bound. This is a finite circuit family, with no uniform complexity conclusion.

## Full degree, including every multiplier through degree two

[Sharp.obl](Sharp.obl) uses a different four-input example. Let $t=bc$, $J=a(b\oplus c\oplus t\oplus td)$ and $K=J\oplus(1\oplus a)$. The target is now $(ab,ac)$. The three shared changes produce both records, with three also necessary by degree. The target products and word indicators are separately formed probes. At level 1 the two count tables are $(0,2,2,1)$ and $(8,2,2,1)$. Each word occurs for $K=1$, but 00 is missing for $J=1$.

For each target word and each fixed record level, multiply its fibre indicator by any squarefree monomial in $a,b,c,d$ and sum over the 16 cases modulo two. The two tables agree throughout degrees zero, one and two. Indeed the only change between the indicators is for word 00 on $a=0$, an entire three-dimensional face. Every monomial containing $a$ vanishes on that face. Any monomial using fewer than three of $b,c,d$ sums to zero there. Exactly $bcd$ distinguishes them. This is a sharp test for [the multiplier argument](../PARITY.md). The native program verifies force verdicts for every word and both record levels. Python checks all 16 monomials on the native columns. The two record levels need not have equal cardinalities in this example.

[If the exact fibre size is also supplied](SIZE.md), the worst-case distinguishing degree drops by one for a fixed target map with at least three globally attained words. The bound is sharp even at optimal shared cost.

## Selector and seven-row checks

[Selector.obl](Selector.obl) forms three two-switch decisions on all 64 inputs, then the seven nonempty XORs of these decisions. It checks the three one-change constructions, seven dependent lines, an independent direction, joint recovery and four free fibres. [The verifier](replay.py) separately groups all 128 subsets of the seven outputs by rank and number of used decision blocks. It gets 1, 7, 28, 92 subsets of ranks 0, 1, 2, 3. Rank here is the base-two logarithm of the number of distinct attained records, with no assumption of uniform output weights. A second calculation restricts the last block's inputs to zero. Exhausting all $a\oplus bc$ for affine $a,b,c$ on the remaining four inputs gives 1,152 functions. Only four achieve at most two target words per fibre, exactly the two block products and their complements. Their mixed XOR is absent from that one-change list. This is a small direct check of fixed-subset retention.

The separate Gram test checks the algebraic core of the [seven-point obstruction](../PROVENANCE.md). Given nonzero rows and $C^\top C=0$ over the binary field, the column space is self-orthogonal. With at most seven rows its rank is at most three. Choosing a column basis and padding to three columns preserves nonzero rows. Of the 128 possible odd-multiplicity subsets of the seven nonzero rows, only the empty and full subsets have zero Gram sum. Thus odd length at most seven forces length seven with every row present once. This check assumes the row conditions. It neither derives them from observer dynamics nor replays a turn schedule.

## Reproduction and limits

Run from this folder with Python 3.12, Lean 4.36.0 on PATH and the [archived stand-in build](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bedf8ac9baff6e9af5736346cb8a198bada58865/new/report-parity/FIRST-SESSION.md) supplied as the argument.

```sh
set -eo pipefail
python3 -IB replay.py /path/to/obelisk-lang | diff -u replay.log -
```

[Replay log](replay.log). The default command rebuilds the 20 dictionary dependencies from Git at `5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d`, checking [module hashes](modules.txt) copied from [the first-session manifest](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/new/first-principles/modules.txt). The tested executable had SHA-256 `b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606`. The checker compares payloads, reverses each judgment separately, and requires exactly that reversal to fail. The archived compiler's raw `certify` exits 2 for missing `StandardComplexity`. The verifier checks this diagnostic and removes only that unused import before compiling the three exports with Lean. The 74 native judgments and 74 expected reversal failures are finite controls. The three Lean export logs and handwritten bridge contain 78 dependency reports combined. No compiler correctness theorem, proof of the original sources' provenance, or reconstruction of a missing dialogue is claimed.

### Additional certificate check

The [second replay](../standard/README.md#unedited-native-certificates) supplies the independent reconstruction of the missing dependency. All seven unedited exports passed `certify` in that environment. The [first replay](../native/replay.log) preserves the original missing-import diagnostic.
