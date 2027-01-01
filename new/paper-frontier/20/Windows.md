# A square-root improvement in the boundary count

## Main result

Use [the independent normalized, total-call model](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d1fc4021c76407e368b6b49f4f62733d538f713a/new/paper-frontier/19/Theorem.md#L3-L13). For a binary comparison table $\Gamma$ and installed guard $y$ a word starts at $x=0$. A call $i$ with $y_i+(\Gamma x)_i=1$ adds the $i$th unit to $x$ and adds $\sum_{j>i}\Gamma_{ij}x_j$ to the sign bit. Every call costs one. Grade loops return all reachable masks. Price the smallest length cap that lets their signs span the entire sign kernel. Maximize over independent normalized rosters fitting even dimension $d$. This gives $B(d)$.

The leading coefficient survives the audit. We improve the **lower** estimate to
$$
 \boxed{2d^2-O(d^{3/2})\ \le B(d)\le\ 2d^2+O(d).}
$$
The previous error guarantee was $O(d^{9/5})$. The new exponent concerns the guaranteed deficit bound. Its sharpness remains open. The proof also gives a quantitative obstruction with growing head size.

The lower example has $N=L+1$ path registers, $4\mid L$, with a seven-bit head, total $M=N+7$. The [reduction from the radical trace](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d1fc4021c76407e368b6b49f4f62733d538f713a/new/paper-frontier/19/Theorem.md#L14-L31) forces at least one spanning word to act on the whole register as $I+uz^t$, with $u,z$ both one on all path coordinates and $z^tu=0$. Every rotation has every off-diagonal path dependency. The lower proof allows any reversible binary linear head operations at the port, with no pass assumption. The upper bound uses [the earlier two-route and token theorem](../18/Ceiling.md).

## Audit of the moving flag

Here and below, a boundary leaves $h$ head registers including at least the port, $m=M-h\ge3$ suffix slots, $k$ boundary exchanges and $S$ strictly exterior swaps. Retain the first $n=2\lfloor(m-1)/2\rfloor$ initial residents in order of exit $f_1<\dots<f_n=F$. A resident follows physical swaps regardless of values. Write $l_i$ for the final entry supplying retained position $i$.

I checked the following possible failures of [the earlier argument](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d1fc4021c76407e368b6b49f4f62733d538f713a/new/paper-frontier/19/Theorem.md#L32-L105).

* **Absent diagonal.** Causality gives $f_i<l_j$ only for different positions. Every final entrance is after $F$ because at least one later first exit was discarded. For the position of that discarded last exit use the distinct retained exit at $F$. For another position use the last exit itself.
* **Seam.** If an internal resident lives on $(s,t)$ and $s<f_i$, rotate just after $s$. The initial wire for $i$ is then still exterior. Its position at the new end is supplied by the terminal wire for $i$ which entered after $s$. An entry before $t$ could not depend on the distinct slot holding the internal resident. Hence $l_i\ge t$. Equality is harmless because swaps on the open interval alone are charged.
* **Singular change of basis.** Rank labels run from $n$ down to 1, then through all remaining registers. For an even batch size $b$, activate a prefix through the rounded-up label just before each retained final entry, taking the running maximum. Each activated input $e_i$ becomes $e_i+u$. The prefix size is even, so this is a shear with square-zero increment. An odd prefix can fail this test. A completed wire has an exclusive column by inverse propagation. Before completion this privilege is unavailable.
* **Pivot identity.** Eliminate from the far end with highest priority first. A swap can leave the assigned labels in place. Only a change of the suffix threshold rank counts. The [Lean exchange proof](Flag.lean) works with linear tests and explicit separating inputs. A quotient gain is impossible when the outward row is the common row.

## Auditing the price of a change

Let $V$ count pairs with higher priority farther out, excluding pairs internal to the head. A test change costs at most $2M$ in this statistic. Here is a cross-check of the subtle truncation. For full inversion length, upper triangular factors preserve southwest ranks. Elimination reduces to a permutation. Thus length is subadditive by adjacent swaps and is invariant under inversion. An invertible identity plus rank one has at most one pivot crossing each diagonal cut in each direction. Absolute displacement is at most $2(M-1)$ and bounds inversions by [the explicit charging argument](../18/Passes.md). Apply this to the quotient of the two matrices. For the truncated length minimize full length over left operations inside the head. Such operations preserve the suffix pivot sets and can sort the head pivots. The same bound is uniform for each choice of left operation, so it survives minimization.

If $U$ counts exterior increases, changes of the head alone leave $V$ fixed. A boundary exchange affects at most $h$ units. There are $q\le\lceil n/b\rceil$ flag changes and one endpoint comparison of rank difference at most one. Thus
$$
 S+hk+2M(q+1)\ge2U.
$$
Initial pair crossings contribute at least $C-P$, with $C=\binom n2$ and $P$ the number of retained pairs whose earlier exit is initially nearer. Each completed wire pays for increases in the count of priorities below its own label lying nearer. At its entry at most $h$ are nearer. A flag change alters this count by at most one by the threshold rank bound. At the endpoint the sum is at least $P$. These two classes therefore supply $C-n(h+q)$ increases. In particular one cannot freely grant the $P$ payments at the instant of entry.

I found no counterexample to these steps under the stated all-column and all-rotation hypotheses. The gain below comes from replacing a valid but expensive estimate.

## The internal ledger

An internal resident $E$ enters at $s$, leaves at $t$, and straddles $d_E$ retained exits strictly between them. Each $f_i$ has $i-1$ such residents by the absence of finished wires. Hence $\sum d_E=C$.

Let $a$ count retained exits through $s$. When $t\le F$ choose all labels above $a$ as high. No batch activation has yet occurred. Otherwise, use labels above the rounded-up $a$. Only residents spanning $F$ can lose any exits by rounding. There are at most $m$ of these.

The row of $E$ is zero on high input tests since these inputs were untouched at birth. Throughout the residence the high tests remain original by the seam condition. Follow the projected rank of the rows farther out than $E$. It starts full. Each covered high first exit forces a drop since its exclusive column first crosses inward. Just before death at most $h$ high dimensions are missing. Every gain gives an increasing exchange by the pivot rule.

After $F$ measure this rank modulo the all-ones row on the high tests. The switch loses at most one. Every completed retained output that passes $E$ has this common restriction by the seam condition. Thus a paid gain cannot be a final payment. Each counted swap identifies its single inward resident. The three classes are disjoint. Empty high sets need no rank argument.

The long residences together lose at most $m(b+h+1)$. The issue is the short ones, those ending by $F$. Their total loss is at most
$$
 R=\sum_{t_E\le F}\min(h,d_E).
$$
The old per-resident estimate would lose an amount proportional to $hk$.

## Short windows force travel

Charge each short residence to the last $\min(h,d_E)$ first exits that it straddles. At $f_i$, let $L_i$ be the number charging it. These are precisely the short residents present then that leave before $f_{\min(i+h,n)}$. No internal resident can depart at an initial exit. In particular $L_n=0$.

Immediately after $f_i$ those $L_i$ residents occupy different suffix slots. They must each reach the front by the deadline. Their total inward distance is at least $0+1+\cdots+(L_i-1)$. A single exterior swap moves only one wire inward. This argument counts **distances**, without assuming that every pair of departing residents actually crosses one another. If $J_i$ counts the strictly exterior swaps in this open window,
$$
 \binom{L_i}2\le J_i,\qquad
 \sum J_i\le h S,\qquad
 R(R-n)\le2nhS .
$$
Indeed any given swap is inside at most $h$ consecutive windows. Apply Cauchy to the sum of the $L_i$. The last step is checked in [Crowd.lean](Crowd.lean) by summing squares of $n L_i-R$.

Combining all charges gives the new finite inequality
$$
 \boxed{S+hk+2R\ge G},\qquad
 G=4C-2n(h+q)-2m(b+h+1)-2M(q+1).
$$
Only the inversion potential still charges $hk$. This reduction to coefficient one is crucial to the next summation.

## The second-order estimate

Take the even batch size $b=2\lceil\sqrt M/2\rceil$. Work up to $h=\lfloor M/2\rfloor$ and assume total path cost at most $2M^2$, since otherwise the lower claim is immediate. Then
$$
 R\le n+\sqrt{2nhS}\le M+2M^{3/2}\sqrt h.
$$
The explicit terms in $2M^2-G$ are $O(Mh+M^{3/2})$, since $m-2\le n\le m$. Write $A_h=S+k$, $A_{h+1}=S$ and $D_h=2M^2-A_h$. It follows that
$$
 \frac{D_h}{h-1}\le\frac{D_{h+1}}h
 +O\left(\frac{Mh+M^{3/2}\sqrt h}{h(h-1)}\right).
$$
Start at $h_0=c+1$ for a head of size $c\ge1$. The terminal contribution is $O(M)$. Sum $1/h$ and $h^{-3/2}$ to obtain
$$
 D_{h_0}\le O\left(M h_0(1+\log(M/h_0))+M^{3/2}\sqrt{h_0}\right)
 =O(M^{3/2}\sqrt{h_0}).
$$
Here $1+\log x=O(\sqrt x)$ for $x\ge1$. The bound is trivial with a larger absolute constant if $h_0>M/2$. For Obelisk $c=7$ and $M=4\lfloor(d-8)/4\rfloor+8$, losing at most two ambient dimensions. This proves the result. It also gives an explicit tradeoff for added head space with the same full return conditions.

## An integer lower bound

Let $A$ already bound $S$ from below. Replacing $S$ by $A$ directly in the upper bound on $R$ would generally be invalid. Instead use
$$
 h(S+k)\ge G+(h-1)S-n-\sqrt{n^2+8nhS}.
$$
The right side is increasing for $S\ge A$ whenever $(h-1)^2 A\ge2nh$ by differentiation. Under that check use $A$, take the integer square root of the radicand and then round the division upward. This is exact because all other terms are integers. The [solver](scale.py) takes the maximum with the earlier causal floors and applies the new step only for $h<M/4$. Compare the [two lower certificates](scale.json) by taking their maximum.

At $d=1,048,576$ the earlier flag floor is 2,068,923,422,139. The improved floor is 2,170,144,106,804. The known path word costs 2,199,010,672,653. These are analytic integer calculations, without executing trillions of calls. They leave open both the sharp correction on the path and the sign of the second-order correction for the worst roster.

