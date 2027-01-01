# Two setpoints and the same chronological output

[Original coordinate ledger](../Geometry.md) · [T04 and F00–F11](../marked/Arc.md) · [Acquisition](../capture/README.md) · [Exact controls](geometry.py)

## E.1 Which sign lives on which space?

Use a specified exposure, a retained record $R$ and an attained answer $\sigma=\pm1$ on that exposure. Let $P$ take conditional means by cell, $T$ multiply by the sign, $m=E(\sigma\mid R)$. With the bilinear form of integration of products on weighted functions, $P$ is self-adjoint. This is a calculation derived from the observed law. It installs no physical vector space. On the retained part,
$$
 A=PTP=m,\quad L=(I-P)TP,\quad
 \mathcal D=PT(I-P)TP=L^*L=P-A^2=1-m^2 .
$$
The last scalars denote multiplication. For the normalized cell constant and normalized residual the signed return $(2P-I)T$ has rows $(m,\sqrt{1-m^2})$ and $(-\sqrt{1-m^2},m)$. Pure cells have no such mixed plane. A quarter turn is equivalent to a fair answer, full defect and one conditional bit **in that cell**. This calculation and the algebraic two-route calculation in D.5 are different realizations of the F09 identity.

Write $d=|E\sigma|$, $U=E(1-m^2)$, $V=\operatorname{Var}(m)$. Then
$$
 1=d^2+U+V,\qquad r^2=d^2+U,\qquad s=\sqrt U .
$$
The cone feet have radial and height coordinates $(d,1-d)$ and $(r,1-r)$, with common arm length $r-d$ from $(r,1-d)$. The annulus at depth $d$ folds to the disk of radius $s$ by $s\,ds=r\,dr$. At $r=1$ the sphere $(s\cos\theta,s\sin\theta,\pm d)$ and cylinder have the same band element $|dd|\,d\theta$. The area formula does not privilege a time cut.

With $g(z)=h_2((1+z)/2)$ the axial, spectral and conditional readings are $H=g(d)$, $S=g(r)$ from spectrum $(1\pm r)/2$, and $C=E g(m)$. Joint Shannon entropy is $H(R)+C$. Refining to $m'$ lowers $U$ by $E(m'-m)^2$ and lowers $C$ by conditional mutual information. Expand the square and use the chain rule. Either loss vanishes exactly for unchanged means on all attained subcells. This is why keeping a timestamp, rejection, actual address, prior operands or payment can matter.

On $d=0$ the axial maximum fills the disk, spectral maximum is the centre and conditional maximum the rim. Since $g(\sqrt x)$ is strictly concave (the power series of $1-g$ has positive coefficients in every positive even degree), chord and Jensen give
$$
 U\le C\le g(\sqrt{1-U}),\qquad
 S+C\le 2g(\sqrt{(1+d^2)/2}).
$$
The lower equality uses only $m=0,\pm1$. Upper equality for the sum requires constant $|m|$ and $U=(1-d^2)/2$. The absolute equilibrium circle has $d=0$, $r^2=1/2$ and equally weighted opposite biases $1/\sqrt2$ in magnitude. It is inaccessible to a finite periodic integer census. Maximal $C$ alone gives $S=0$.

## E.2 Complete operational range behind a fixed output

In D.4 keep $R=\ell(y)$, a linear bit with $\ell(w)=1$. In rank six use the original first coordinate on the **child**, in eight use bit mask 4. Since $y\mapsto y+w$ exchanges labels, exposures divide equally. Assign the means $a,b$ on those labels by the construction. The answer here is the relative sign $Z$, not the sign of $y$. Then
$$
 d=|a+b|/2,\quad v=\sqrt V=|a-b|/2,\quad
 r^2=1-v^2,\quad U=1-d^2-v^2,\quad C=[g(a)+g(b)]/2.
$$
Consequently the exact reachable set is $d,v\ge0$, $d+v\le1$, or $2d-d^2\le r^2\le1$. Necessity follows from $|a|,|b|\le1$. Conversely take $a=d+v,b=d-v$. This is a complete region over the same observed births, with no limiting distribution assigned to order choices. In particular $(a,b)=(1,-1),(0,0),(1/\sqrt2,-1/\sqrt2)$ give respectively spectral maximum, conditional maximum and maximum of the sum. The first two are periodic, the third is an empirical limit. One exact deterministic witness uses $\lfloor j(1-1/\sqrt2)/2\rfloor$ differences as in D.4, computable by integer square comparisons. These choices witness feasibility only.

There is a second, literal route question on the same algebra. Restrict to all-one joined contacts and compare the two issued **order representatives** to a common reference. Swapping the two contacts at a slot exchanges $y$ with $t$ and the literal order with its negative. It need not preserve the child trace. If all orders of the same joined contacts are actually compared in both orientations with one fixed convention for the representative per unordered pair of contacts, there is one of each. Issuing only one orientation per pair can instead make the sign certain relative to that convention. The one-bit ceiling and the chronology of this different reading should not be inferred from $Z$.

## E.3 Matching even the counted point

The original point has $v=\sqrt{5/21}>1/7$ at $d=6/7$, outside the two-label range. Retain $y$ itself. There are $N=30$ or 126 equally exposed values, indexed in increasing order. Let $u_y$ be the observed negative fraction on each. Use the following switch counts as an explicit countermodel.

* At six take $(28,27,2,1,1,1)/28$, then zero.
* At eight take eight ones, seven entries $1/7$, then zero.

In both cases $E u=1/14$ and $E u^2=1/14-1/147$, so $d=6/7$, $U=4/147$ and $r^2=16/21$. In each period there are $Q/8$ freely switchable pairs per label. Both lists are attained in seven periods. This is the minimum number of whole periods in the repeated switch construction. For $K=jQ/8$ integer trials per label over $j$ periods, rank six requires $15K/7$ negatives in switch units. Rank eight requires $\sum(Ku_y)^2=399K^2/49$. Either forces seven to divide $j$.

Nevertheless **no** means on these equally exposed $y$ can reproduce both the counted coordinates and counted $C=4/147$. Equality $C=U$ would require exactly $4N/147$ fair cells, a noninteger in each rank. Even the defect spectrum cannot match the original fair-or-pure cells. This is a signed operational separation preserving the whole output trace, stronger than a scalar mismatch. A temporal law attaching extra weights to the cells changes its hypotheses.

## E.4 Return to the packet

The archived ledger counts 269 positive and 17 negative inactive names at 512 each and eight active names at 512 unit words each. For either historical sign, $d=6/7$, $U=C=4/147$, $V=5/21$, $r^2=16/21$. The shell $4k^2(r^2-d^2)=r^4$ at $k=4/\sqrt3$ is $3r^4-64U=0$. For fixed starts and refinement only, the residual decreases strictly in $U$ and vanishes just at the old maximum $U=4/147$. Thus each active subcell must stay balanced. Spectral entropy there is minimal among these refinements. Changing the flat bill breaks this equivalence. Counting each raw word once gives $d=252/4382$, $U=4096/4382$. The extra 18-bit installation of Report 37 recovers the counted proportions also on one-act paths passing A, by its proved acceptance fibres. Its range test and translatable flat codes are supplied.

On one phase lap the four-slide comparison splits 256 to 256. A hit alone keeps 128 to 128, versus 136 to 120 for the original. With one retained active label $r=1$ in all these experiments. A hit on the equally occupied nonzero production family gives 16 to 16. Without the hit it gives 31 to 32, so $U=3968/3969$. The slow schedule B.2 instead gives zero $U$ even among hits. On a single orbit of the installed transport the invariant sign is constant. None of these operations visits the inactive names. Keeping the full chronological phase generally determines the sign. Keeping even a parity label can already spoil fairness [under the robust filter](native/Native.md).

On the mounted echo paths, requiring existence of an all-one cross pair or paying each such pair changes historical exposure even when the orders have the same algebraic sign. The [actual counts](fixtures/Fixtures.md) place the historical maximum exactly by equality of the positive and negative totals. On the complete marked join the relative comparison has maximal conditional defect even with its first pair known. On a closed route with a fixed negative order comparison the algebraic return can have full defect while statistical sign defect is zero. No claim that any of these cut laws causes pivotal physical intervention follows.
