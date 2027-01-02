# Arf on J8 is a square sign, and fixed panels pay the full refinement

2 January 2027. Finite check on the source-pinned J8 chart. This is a native Force Logic replay plus an exact census. It does not enact a coherent readout, select a physical sector, or close U04, K01, C86, C67, or I09.

## Where the open price sat

Core LXXXVII, on `research/joint-acquisition-frontier-20261231` at `8d53d1931fdaa67f51ff9793742317acb726308f`, shows that every jointly spanning cut has the same rank profile for every quadratic refinement of the chart. Rank, Smith form, and the LXXXVI precision law therefore cannot certify the real versus quaternionic type. That type is the Arf invariant. LXXXVII also records that eight independent square signs recover an arbitrary refinement, and that a narrower target might cost less. The narrower target left unpaid is Arf itself.

The registry cut on main `840619dfeb9d387c1fb0755d84dff08f9d314fe6` still lists the older open items: persistent source access, the below-half noisy rank, the unconstrained 64 versus 66 charge reader, and the five-qubit message. Those stay open. The check below prices one signed bit that the rank profile cannot see.

## Chart

The comparison rows are `J = [22, 41, 73, 134, 97, 146, 148, 104]`. Write `B(x,y)` for the chart pairing and `q_c(x) = q_0(x) + <c,x>`, where `q_0` is the refinement with zero diagonal. Then `q_c(e_i) = c_i`. The 256 labels are exactly the 256 quadratic refinements of `B`.

The Gauss sum of `q_c` has absolute value 16. Arf is 0 when the sum is positive and 1 when it is negative. The census gives 136 refinements of Arf 0 and 120 of Arf 1. The declared all-odd charge has Gauss sum 16 and Arf 0.

## Arf is the base square sign

On this chart, for every label `c`,

`Arf(q_c) = q_0(c)`.

The algebraic normal form of both functions is the sum of the twelve products `c_i c_j` on the edges of the chart matrix. Both vanish at 0, and both polarize to `B`. A quadratic refinement of a nondegenerate form is determined by those data, so the two functions agree. The replay checks the equality on all 256 labels.

So the Arf bit of an unknown refinement is the base square sign of the refinement label. Recovering Arf is not a coarser question about a nameless invariant. It is the same quadratic sign, read on the label.

## Fixed panels

A square-sign read at grade `p` returns `q_c(p) = q_0(p) + <c,p>`. The known offset `q_0(p)` does not change the partition, so the read is the linear functional `<c,p>`.

Eight coordinate reads recover `c`, hence recover Arf. The native programs rebuild those coordinates from the eight chart comparisons, because the J8 matrix is symmetric and equal to its own inverse over `F_2`. On each 64-case block the interpreter proves `covers` and `derive` of Arf from the eight reconstructed signs, and the reconstructed signs match the label bits.

Seven reads cannot do the same. For every nonzero direction `k`, Arf changes on exactly 128 of the 256 labels under translation by `k`. A rank-7 panel leaves a one-dimensional kernel, so some fibre contains both Arf values. The replay checks this for every coordinate omission. Each omission also has a native collision bank: the interpreter refutes `covers` and `derive`, and the least collision is the first two cases of that bank. One reversal of every judgment is rejected.

A contiguous 64-case slice is the wrong negative control. On labels `0..63` the top two bits never change, so dropping one of those reads can look sufficient. The collision banks keep a pair that differs only in the omitted bit and has opposite Arf.

## Adaptive queries

A fixed panel is not the only legal schedule. After each linear answer the next grade may depend on the answers already paid. The adaptive price is the worst-case number of linear reads needed to force Arf.

The census enumerates the 417199 subspaces of `F_2^8` and every affine fibre. On a fibre where Arf is already constant, the remaining depth is 0. Otherwise the depth is one plus the best split, taking the worse of the two halves. The full label space has worst-case depth **5**.

The dimension maxima are 1, 2, 2, 3, 3, 4, 4, 5 for fibre dimensions 1 through 8. Every fibre of dimension at least 5 still has mixed Arf. Adaptation lowers the price from 8 to 5. It does not make Arf free, and it does not recover the refinement: five answers can force the square sign without naming the label.

The census is `adaptive.c`. Its output is `adaptive.json`.

## LXXXVII cuts, recomputed

All 70 oriented 4+4 partitions of the chart basis have `lambda = 0`. Exactly 14 have `rho = 2` and 56 have `rho = 4`. The signed flattening rank equals `2^rho` on every one of them.

The M20 split `A = span(1,2,6,33)`, `C = span(9,18,97,134)` has `lambda = s = rho = 0`. Each cell has Gauss sum `-4`. The whole declared refinement has Arf 0. The flattening rank is 1 for both an Arf 0 label and an Arf 1 label.

The overlapping panels `span(1,2,4,8,16)` and `span(8,16,32,64,128)` have `lambda = 2`, `s = 2`, `rho = 4`. The flattening rank is 16 for both Arf values.

On each 64-grade block the native interpreter proves that the joint M20 comparisons, and the joint overlapping comparisons, cover the eight chart comparisons of the grade. Either panel alone fails to cover them.

## Scope

The native engine is Fundamental Rust with the stand-in Space and receipt. The verdicts are finite `covers`, `derive`, and collision witnesses. The rank comparison is integer elimination in the replay, not a native tensor-rank word. Nothing here supplies a physical square-sign instrument, a charged frame, or a persistent source.
