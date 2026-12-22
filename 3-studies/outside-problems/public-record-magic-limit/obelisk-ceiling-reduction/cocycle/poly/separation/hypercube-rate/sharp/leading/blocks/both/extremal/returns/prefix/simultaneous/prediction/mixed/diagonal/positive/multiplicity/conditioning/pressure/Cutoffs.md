# A sharp size law for a fixed list of spectral counts

Use $t=2Mr$, $D=2^M$, $L=\ln D$, $P=\sum_x\exp[-t(1-x)]$. A query returns the cumulative number $C(u)$ of scaled deficits $d=t(1-x)\le u$, including multiplicities. The cutoff list is chosen in advance. The target is the log pressure $\ln P$ in nats. Knowledge of $M,r$ and the common second moment is free.

**Theorem.** For the [comparison spectra](Moments.md) with a prescribed normalized second moment $1/(MrB^2)$, $1/2\le B\le1$, the minimax absolute error after $m$ nonadaptive counts is
$$
 \boxed{\frac{M\ln2}{2(m+1)}+O(\ln M)}
$$
uniformly for $0\le m\le M$ as odd $r$ grows. The constructive upper estimate works for every signing and needs no second moment. The lower construction omits the cube constraints. At $s=M(\ln r)^{1+\gamma}/r$ the minimum number for error at most $s$ in the comparison class is $(\ln2/2+o(1))r/(\ln r)^{1+\gamma}$. In particular this scale does not demand exponentially many distinct spectral cutoffs. Their computational cost is a separate matter.

## Upper bound on the cube

Use spacing $h=L/(m+1)$, cutoffs $h,2h,\ldots,mh$, and
$$
 A=\max(0,\max_{1\le i\le m}(\ln C(ih)-ih)).
$$
For no queries take $A=0$. The top contributes one. Each queried initial segment contributes at least $C(ih)e^{-ih}$, so $\ln P\ge A$. For $i\le m$ the bin ending at $ih$ contributes at most $C(ih)e^{-(i-1)h}\le e^{A+h}$. The entire last tail contributes at most $D e^{-mh}=e^h$. This includes the negative spectrum. Taking the midpoint of
$$
 [A,A+h+\ln(m+1)]
$$
proves the claim. Lean's `mesh` sums the bounds over arbitrary finite cells. With $m$ at the stated order, the actual remaining problem is $\ln C(ih)\le ih+O(s)$ simultaneously at those cutoffs. The first bin includes $d=0$.

## Adversarial equal-count spectra

Consider any fixed cutoffs, even allowing queries among negative eigenvalues. Restrict first to deficits in $[10\ln M,L-10\ln M]$. Each cutoff can split this interval at most once after accounting for paired levels, since the paired deficits are $d$ and $2t-d$ in disjoint ranges. The largest open unsplit gap $(a,b)$ has length $g\ge(L-20\ln M)/(m+1)$. If $g\le 5$ the claimed lower bound is already trivial up to the additive error.

Otherwise set
$$
 x=1-(b-1)/t,\quad y=1-(a+1)/t,\quad
 z=\sqrt{(1-1/M)x^2+y^2/M}.
$$
Then $1/2<x<z<y<1$ and $t(z-x)=t(y-x)(y+x)/(M(z+x))\le2g/M<2$. Hence $t(1-z)\ge b-3$. Use $k=\lfloor e^{b-3}/M\rfloor$ blocks of $M$ positive levels, all $z$ in the first spectrum, replaced by one $y$ and $M-1$ copies of $x$ in the second. Append all negative partners. The counts agree at every query, and the square sums agree exactly.

Both spectra also have one pair $\pm1$. Fill the remaining $D-2-2Mk$ entries equally with $\pm f$, where
$$
 f^2=\frac{D/(Mr B^2)-2-2Mkz^2}{D-2-2Mk}.
$$
Since $Mk\le D/M^{10}$ and $r=1+\log_2 M$, this is positive and tends to zero. The first pressure is at most four for large $M$, as the positive blocks cost at most one and the filler and negative levels together cost at most $D e^{-t/2}$. In the second, $k\ge e^{b-3}/(2M)$, so the copies of $y$ alone give pressure at least $e^{g-4}/(2M)$. The log difference is at least $g-4-\ln(8M)$. A common prediction has error at least half this difference on one spectrum. This proves the leading constant and the size claim, since $\ln M=o(s)$.

The smaller example in Lean's `hiddenSquare` records the same second-moment collision for a two-level block. The sharp leading constant uses the weighted $M$-level construction above. The bound applies to a fixed list and exact counts. It is silent on adaptive schemes, and it does not produce two physical cube signings.
