# How much survives the first classical answer?

The first answer in this section is **given**. This is a conditional measurement theorem. Use the minimum pure maximally entangled realization of the [uniform optimum](Quantum.md) at $n\ge5$ and retain the same hardware. Set $d=2^{\lfloor(n-1)/2\rfloor}$. No fresh shared entanglement or communication is supplied. The two fields may synthesize operators in the specified complex unital algebra before measuring them. Access to an operator for this purpose is different from a stream of classical answers to separate measurements.

## A sharp record removes exactly one qubit per branch

Let $S=A_{12}$ be the first measured sign and $P=(I+sS)/2$ the projection for the recorded answer $s$. Use the sharp projective instrument. The two signs have equal probability. Each projector has rank $d/2$, since conjugating by any perpendicular generator exchanges the two sectors. In branch $s$, the first field occupies $P$ and the second occupies $P^\top$, with a maximally entangled state between them. Recording the second field's opposite sign gives the same branches. For local questions $M,-N^\top$ the branch correlation equals

$$-\frac{\operatorname{tr}(P M P N)}{d/2}.$$

A measurement of a Hermitian involution preserves the recorded sector for both initial signs precisely when its two projectors commute with $S$. This follows by testing that all vectors in each sector stay in that sector under either outcome. Throughout, preserving a record means keeping the original sign repeatable on the same system. A separately copied bit may of course survive disturbance of the system.

Every old comparison $A_{ij}$ on the remaining $N=n-2$ marks anticommutes with $S$ because its root is orthogonal to $u_{12}$. Thus $PA_{ij}P=0$. Repeating these old questions makes all four answer combinations equiprobable. Their uniform mean contact on the $N$ marks is $1/N$, since each side's unconditional mark is uniform. Measuring these questions also spoils repeatability of the old sign.

This loss can be reversed at the level of **which experiment is available**, while leaving the saved sign alone.

## A replacement that commutes with the record

Take the signed sum of comparisons joining the recorded pair to the other marks,

$$W=\sum_{i\in\{1,2\}}\sum_{j=3}^n A_{ij}.$$

In the coefficient space of the roots this vector is $(N,N,-2,\ldots,-2)/\sqrt2$. It is orthogonal both to $u_{12}$ and to every root on the remaining marks, and its squared length is $nN$. Consequently $W^2=nN I$. Define

$$D_e=i\,W A_e/\sqrt{nN}\qquad(e\subseteq\{3,\ldots,n\}).$$

These operators are Hermitian involutions. Both factors anticommute with $S$, so each $D_e$ commutes with $S$. Moreover $D_e D_f=A_e A_f$. The Gram relations, triangle identities and their operator products in even degree are preserved. On either recorded sector the $D_e$ still represent the full root system on the remaining marks. A perpendicular comparison direction within this system reverses a chosen $D_e$ and preserves the branch, so its mean is zero. The anticommutator and cyclicity of trace on the sector give $\operatorname{tr}(P D_e D_f)/(d/2)=\langle u_e,u_f\rangle$.

Measuring $D_e$ and $-D_f^\top$ therefore attains the entire $N$-mark optimum in either branch. There is no need to communicate the outcome. The factor $i$ and the normalization are part of the quantum reading. A sequential measurement of $W$ followed by $A_e$ would not implement this operator.

**Dimension limit.** The surviving dimension is $d/2=2^{\lfloor(N-1)/2\rfloor}$. The [dimension argument](Quantum.md#what-equality-forces) excludes recovering the full $n$-mark optimum in either branch, even with arbitrary new local questions. A perfect classical copy of the sign used as a control cannot circumvent this bound because each branch would need to attain the optimum. If the names may be reassigned freely, the largest possible new optimum has $2\log_2(d/2)+2$ marks, by constructing the optimal representation inside each block. That number is $n-1$ for odd $n$ and $n-2$ for even $n$. The explicit construction above always preserves the identities of the $n-2$ untouched marks.

The same procedure applies inductively on surviving comparisons. After $j$ such disjoint sharp records with the recoding repeated at each stage, all earlier recorded signs commute with the new questions. For $n-2j\ge3$ all $2^j$ branches are equally likely and each still realizes the optimum on its remaining $n-2j$ marks in dimension $d/2^j$. The saved classical information is $j$ bits. The entanglement in each pure branch has fallen by exactly $j$ bits. This recursion presupposes the measurements actually take place.

## How much access must be retained?

Suppose one retains $S$ as an operator and all comparisons on the untouched marks. Allow sums, complex scalar multiples, adjoints and products, but measure only operators commuting with $S$. Let $q=N-1=n-3$ and choose an orthonormal Clifford frame $G_1,\ldots,G_q$ for the untouched roots. Each $G_i$ anticommutes with $S$. Conjugation by $S$ negates odd words and fixes even words. Averaging with that conjugation shows that all accessible, record-preserving operators on a fixed branch lie in the even algebra. Multiplication by $S$ itself just supplies the branch sign there.

**Odd starting count.** Here $q$ is even. The Hermitian involution
$J=i^{q/2}G_1\cdots G_q$ commutes with $S$ and all even words, and anticommutes with every $G_i$. On each recorded sector the two eigenspaces of $J$ have equal dimension. The unitary $iWG_1/\sqrt{nN}$ exchanges them and preserves $S$, even if it cannot be used as a measurement under the restriction. Each accessible block thus has dimension at most $d/4$. This is exact. The $q-1$ anticommuting even words $iG_1G_j$ for $j>1$ already require $2^{(q-2)/2}=d/4$ dimensions on any nonzero invariant subspace, by the paired-sign argument.

The sector state tested by block-diagonal effects is operationally a mixture over those blocks. Even restricting just one side bounds the Schmidt rank in each component by $d/4$. The $N$-mark optimum requires $d/2$. No such mixture can attain it. The finite-dimensional effect sets are compact, so the gap is strictly positive. This is a bound on an algebra of operations, independent of the initial physical size of a stored list of answers.

**Even starting count.** Here $q$ is odd. Then $J=i^{(q-1)/2}G_1\cdots G_q$ commutes with each $G_i$, satisfies $J^2=I$, and anticommutes with $S$. The even replacements $J A_e$ preserve $S$ and all pairwise products. They attain the full $N$-mark law using only the untouched comparisons. Their required dimension $d/2$ is available.

**One connecting comparison suffices in the odd case.** The signed incidence vectors of $S$ and the untouched comparisons span the sum-zero vectors separately within the two groups. Adding any single edge across the cut connects these two components. Summing signed differences along paths gives every difference and hence $W$. Therefore the exact number of additional old edge operators needed in this access model is one for odd $n$ and zero for even $n$. A single newly allowed *comparison* can recover a full extra qubit of usable block dimension. The earlier [radical flags](../../../ObeliskV6/Analysis/Substrate/RadicalFlags.lean) classify such changes in signed comparison algebras. Here the cut comes from preserving a particular answer.

## Seven marks, then five

[Switch the three settings](index.html#survival). The two branches of the first sign each have dimension four per field. The table gives exact conditional means, identical for either outcome.

| Available questions | Contact probability | What is certified |
| --- | ---: | --- |
| Original five-mark comparisons repeated | $1/5$ | Independent fair answers, repeatability disturbed |
| Best local classical strategy | $1/10$ | Opposite rankings, using classical control |
| Record-preserving products on untouched marks | $2441/31250$ | Explicit achievable value of 7.8112% |
| Access to one connection | $3/40$ | Exact minimum of 7.5%, sign preserved |

The third line is an upper bound on the minimum contact under that restriction. The optimum is strictly above $3/40$ by the block proof. The exact restricted optimum is open here.

To reproduce that line, use the three anticommuting block axes $iG_1G_j$ with $j=2,3,4$. Their restrictions are Pauli axes up to signs and basis on each two-dimensional block. In local coordinates use two poles and three equatorial labels. With $a=3/5,b=4/5$ let $Q=((1,0),(-a,b),(-a,-b))$. Use $(0,0,1)$ between the poles. Use $(-bQ_{jx},-bQ_{jy},\pm a)$ from each pole to equatorial label $j$. Among equatorial labels use $(b,-a,0),(b,a,0),(0,1,0)$ in lexicographic order. These ten unit directions and their negative transposes produce the [exact table](locked.txt) on either block. The trace identity only uses the Gram matrix, so a different handedness on the two blocks is immaterial.

**Testable contrast.** Prepare three maximally entangled qubit pairs. Record AB sharply. Sample two independent uniform offers on C through G after the record. Score equal emitted marks and read AB again. The preserved strategy predicts a repeated sign with probability one and mean contact $3/40$. Repeating an old disjoint question on the recording side predicts sign agreement $1/2$ and contact $1/5$. Include both branches, keep preparation independent of offers, and report any missing answers separately. The classical bound for a complete local response is $1/10$. Under an explicit visibility model mixing ideal preserved outputs with independent fair answers of weight $1-v$, the predicted mean is $v(3/40)+(1-v)/5$. It beats $1/10$ exactly when $v>4/5$. These predictions follow in ordinary finite-dimensional quantum mechanics. They test the specified operation and access assumptions, with no claim of a measured effect or a departure from that theory.
