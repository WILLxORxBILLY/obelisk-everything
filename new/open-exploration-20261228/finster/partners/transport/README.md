# 118 · Fair signs, full recovery and unequal independent prices

[Installed transport](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d6130fd885585d265fcab542095295302018416b/new/joint-acquisition-frontier/Transport-Entropy.md) · [Six taps](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/Bridge.md) · [Public recovery](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/Closure.md) · [Source CSV](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2b2d9ef66a8a87ebc51878d7e3932691e4f7b202/new/entropy-geometric-frontier-20261228/marked/packet.csv) · [Character price](../../oneside/replace/README.md)

**Result.** Among the 96 linear public planes that keep the four-slide sign fair and recover the six taps with the private tag, minimizing the largest phase cell **maximizes** the average conditional D price. There are eight exact price levels ordered strictly opposite to worst cell size. With the phase available and a supplied uniform refinement, eliminating the price change while maintaining recovery requires a refinement factor divisible by **99,681,120**. No finite fixed number of fair independent bits suffices. These are finite counting and coding claims.

## 1. An explicit experiment

Use one active name with its 512 equally weighted phases from the [pinned packet](packet.csv). All eight active names give the same experiment. No flat histories are included. Use the six taps X of Bridge and the auxiliary tag $Y=FX$ in four bits. In low-to-high order its masks are 3, 4, 8 and 48. The four-slide sign is the character with mask 51 on X, or 9 on Y. The peer transport is invertible on the six visible bits and has comparison defect of rank four. Its auxiliary tag can be determined from the full transported value. These facts do not fix the distribution of the tag.

**Supplied measurement.** Send y to four signs $(-1)^{y_i}$ and their product in the fifth position, divide by $\sqrt5$ and use that D direction at $a=5/2$ in [16](../../support/codes/README.md). The trace-four price matrix is $.94J+10(I-J/16)$. No claim identifies an installed binary contact with the action or an occurrence. This encoding also cannot see the sixteen complementary imbalances if one first uses the [32-frame lift](../../assembly/six/README.md).

Write p for the Y law, $p_r$ for its conditional given record R. Fresh iid price is $L(p)=.94+10(\sum p_y^2-1/16)$. Sampling R once and then drawing twice independently **within** that record yields
$$
 E L(p_R)-L(p)=10E\|p_R-p\|_2^2
 =\frac{10}{16}\sum_{m=1}^{15}\operatorname{Var}(E[(-1)^{m\cdot Y}\mid R]).
$$
Expand squares and use character orthogonality. The gain vanishes exactly at independence of Y and R. Reusing the exact same Y instead costs $10.315$ including the baseline. No term here uses the inverse matching coupling of 103. With uniform X and a linear record each affine image fibre is uniform of size $2^h$ for $h=\dim F(\ker R)$. Only in that experiment does the peer dimension rule directly give the conditional price $.94+10(2^{-h}-1/16)$. For general weights the collision sum is at least $2^{-H(Y\mid R)}$ after averaging, by Jensen on negative log and on the exponential, with equality for conditionally uniform positive supports of constant size.

## 2. Actual counts

The sixteen tag counts in order are
~~~text
28 36 33 31 35 29 32 32 36 28 31 33 29 35 32 32
~~~
They give fresh price $386649/409600$. Enumerate distinct two-dimensional public mask spaces by $1\le u<v<u\oplus v<64$. For each of the four public values count tap multiplicities $n_{rx}$ and their totals $n_r$. Keep the plane if $\sum_x n_{rx}(-1)^{51\cdot x}=0$ in every cell. There are 240. Require the tag injective on the taps in every cell. There are 96. Their price is
$$
 .94+10\left(\sum_{r,x} n_{rx}^2/(512n_r)-1/16\right).
$$
The [ledger](planes.csv) also gives the fair planes failing recovery, accumulating by **tag** before squaring. The [exact table](check.log) yields the following extremal result. Worst occupancies in decreasing order are 208, 146, 140, 138, 136, 134, 132, 130. Their respective multiplicities are 8, 8, 8, 16, 24, 16, 8, 8. The strictly increasing prices start at $20927/20800$ (masks 1 and 44) and end at $22283/18200$ (1 and 40). A second enumeration uses orthogonality of all fifteen readings. These alternatives preserve the same selected sign, recover the same X and have the same comparison defect rank.

## 3. A sharp replication law

Give each phase B equally weighted copies. Allow any deterministic public function of phase and copy index. Require recovery of X from R and Y and no increase over fresh price. Independence then keeps every Y character at its original bias, including fairness of the designated sign.

Let $n_y$ be the original tag counts and $m_x$ the original tap counts. If $P(R=r)=p_r$, each $Bn_y p_r$ is an integer by independence. The gcd of the sixteen counts is one, hence $Bp_r$ is an integer. Recovery assigns one x to each pair $(r,y)$. Summing over all r assigned to x gives
$$
 Bm_x/n_{Fx}\in\mathbb Z \quad \text{for every }x .
$$
Conversely if these numbers are integral, on each tag separately allocate B public indices in consecutive blocks of these lengths, in order of increasing tap multiplicity. Each index receives $n_y$ copies of its assigned x, exhausting exactly the available copies. Thus R is independent of Y and X is recovered. Merge the common intervals between consecutive endpoints across all tags, still preserving both properties. For the minimum B there are 24 such intervals. No claim of minimal public alphabet size is needed.

The lcm of the reduced denominators is $99681120$. This proves necessity and sufficiency, including impossibility for $B=1$ and powers of two. Availability of the full phase is used in sufficiency. A controller seeing only X would face an additional divisibility constraint. This construction adds an explicitly declared hypothetical source of equal copies. No source binding, randomizer, execution cost or reversible reset is inferred.

[Reader](check.py) · [Orthogonal replay](replay.py) · [Checks](replay.log) · [Native comparisons](Tags.obl) · [Native driver](native.py) · [Log](native.log). The native model checks the fifteen parities on the declared 64-entry tag table and individually reversed judgments, using the documented core stand-in. The conditional counts and geometric valuation are separate host calculations.
