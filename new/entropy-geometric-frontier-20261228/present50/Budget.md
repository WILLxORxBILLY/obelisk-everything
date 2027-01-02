# The complete price of sharing the orientation

For the [nine-label opening](Carry.md) let $P(L)$ be the minimum number of public states driven by the command word alone, allowing at most L private labels in each public state. The hidden grade has no second input into either update. Membership of the target in the current class is tested after any finite prefix. The native safety criterion is unconditional within this task. Its interpretation at the one-percent cap uses the separate carrier assumptions. For integer $L\ge9$ the exact answer is
$$
 P(L)=\begin{cases}
 1920 & 9\le L\le64,\\
 270 &65\le L\le134,\\
 2 &135\le L\le269,\\
 1 &270\le L.
 \end{cases}
$$
Fewer than nine private labels cannot handle even the initial input. In particular six private bits buy no reduction in the 1920 possible public orientations. The seventh bit opens a 270-state implementation. The eighth reduces the public record to a single toggling bit.

By the orbit argument in [the transport proof](Carry.md) minimize the orbit size of a family of at most L singular four-spaces containing a spread. Three witnesses were given there. For the remaining branch choose any opening plane U and take U together with the 64 planes disjoint from U except at zero. This family contains the opening spread and is determined by U, so at most 270 public states suffice.

## Lower bound and external theorem used

Write $G$ for the actual eight-turn group on the 270 planes and $N$ for the subgroup of even words, preserving both halves. The [generator check](carry.py) gives order 348,364,800, the full orthogonal order $2\cdot 2^{12}(2^4-1)\prod_{i=1}^3(2^{2i}-1)$. The action is faithful since distinct singular points have different incident plane sets and the points span. The generators exchange halves. All have the same image in the abelianization because hitting basis pairs are conjugate and the basis graph is connected. Hence N is the derived group of order 174,182,400.

The following step uses the **published maximal subgroup classification**. In the ATLAS convention the simple derived group is [O8+(2)](https://www.math.rwth-aachen.de/homes/sam/ctbllib/ctbltoc/data/O8%2B%282%29.html). Its maximal subgroups of index below 1920 have indices 120, 135, 960, 1120, 1575 with respectively three, three, three, three and one conjugacy classes. A proper subgroup at index below 1920 can occur below one of these only in the index-135 case. Indeed the index-120 group [Sp6(2)](https://www.math.rwth-aachen.de/homes/sam/ctbllib/ctbltoc/data/S6%282%29.html) has minimum proper index 28. For index 135 the point stabilizer has structure $2^6:A_8$. In the quotient [A8](https://www.math.rwth-aachen.de/homes/sam/ctbllib/ctbltoc/data/A8.html) the only proper subgroup class of index at most 14 has index eight. Its preimage gives index 1080 in N.

For completeness a subgroup projecting onto that whole quotient cannot have relative index 2 through 14. For a singular point e the normal six-space is the additive group of $e^\perp/\langle e\rangle$. Indeed for $a\in e^\perp$ the maps
$$
 x\longmapsto x+B(x,e)a+\big(B(x,a)+q(a)B(x,e)\big)e
$$
depend only on the class of a, compose by addition and preserve q. They are even by the classical Dickson invariant (rank of the difference from identity is zero or two). Conjugation is the natural quotient action. Its two nonzero orbits have lengths 28 and 35 by [direct computation](budget.py), ruling out any nonzero proper invariant subspace by cardinality. Thus a subgroup projecting onto the quotient contains the whole radical or has relative index 64. For proper projected index eight the radical must be entire to stay within the relative budget.

## Constructing and checking every candidate

[Replay](budget.py) uses only Python, the actual comparison chart and [the computed planes and spreads](carry.json). It does not assume that a named model of triality agrees with the port order. Use three charts of 135 points each, namely the singular points and the two halves of the plane set. In either half take nine spread planes. Assign each plane its nine disjointness bits against them. Match those bits to comparison against nine pairwise hitting singular points in the first chart. The script verifies each bijection and linear extension of every even generator, including charge preservation. Thus the charts really realize the same abstract group with the indicated actions.

In each chart take stabilizers of a charged point, a singular point, nine pairwise hitting singular points, and a charged triple spanning an anisotropic plane. Their indices are 120, 135, 960 and 1120. Orbit lengths on the three charts distinguish the three classes at each index. They are maximal by the index and subgroup bounds above. A singular two-space stabilizer gives 1575. Inside each index-135 stabilizer, fix seven pairwise hitting charged points of its six-dimensional quotient as a set. The measured relative index eight realizes the additional 1080 class. Schreier generators give the actual subgroup actions without enumerating all group elements.

For each representative J and each half, minimize the size of the union of J-orbits meeting a spread in that half. This is exactly the smallest J-invariant set containing such a spread. All 960 spreads per half enter the count. At indices $120,135,960,1080,1120,1575$ the minima across classes and halves are respectively $135,65,9,65,108,99$. For **each individual representative**, the sum of its two half minima is at least 135. The [log](budget.log) lists both values for all 16 representatives.

Now let A be an eligible family with $|A|<135$. Put $J=\operatorname{Stab}_N(A)$. If the full stabilizer contains an odd word then A contains spreads in both halves. The preceding sum bound rules out every index below 1920, including index one by transitivity in each half. Otherwise the public orbit size is $2[N:J]$. For $L<65$ no index below 960 is possible, and for $L<135$ no index below 135 is possible. This proves the two lower branches. The remaining branches follow by transitivity on the 270 planes and the two exchanged halves. These conclusions depend on the cited subgroup lists. The underlying orbit reduction and charged-register construction are independent of the classification.
