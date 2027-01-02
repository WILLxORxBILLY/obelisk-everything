# 225 · A conditional third moment repels every nearly interleaved probe

[Optimized response 222](../../packet32/response/README.md) · [Probe 34](../../boundary/probe/README.md) · [Mixed self bound 35](../../boundary/coupling/README.md) · [Sharp ratio 85](../../survivors/spectral/README.md) · [Spectral pairing 218](../../packet32/adversary/README.md) · [Band theorem 36](../../boundary/lift/README.md)

## 1. An angular test of a mixed population

Use trace-four shapes and actual independent-product price $C=.86Q-.72M^2$ at $\kappa=7/172$. Q and M are the mean square and mean of the four product-root moduli. Take
$$
 X=I+\sqrt a\,\Gamma(n),\quad 2\le a\le5/2,\qquad
 E n=0,\quad E nn^T=I_5/5,\quad E n^{\otimes3}=0
$$
in a Clifford frame of five traceless anticommuting Hermitian involutions, with $|n|=1$. These conditions mean a weighted spherical 3-design. They do not require discrete support or antipodal symmetry. Examples include W and D, the spherical uniform law, or signed vertices of a regular five-dimensional simplex with both signs included and uniform weights.

Write the probe spectrum as $1+R\pm p,1-R\pm q$ with $R\ge1$, $0\le p\le R+1$, $0\le q\le R-1$, $t=(p+q)/2,\ s=(p-q)/2$. Then
$$
 \boxed{t^2\ge .98\quad\Longrightarrow\quad E_X C(X,Y)\ge .941.} \tag{1}
$$
This includes arbitrary orientations, simultaneous splitting, and singular or defective products. The same conclusion holds for $d=(2-p-q)_+/(2R-p+q)\le1/500$, the small-cap condition of 34 with a larger cutoff. If $t^2<.98$, then $t<.99$ and $R-s\ge500(1-t)>5$, forcing $R>4$ and $g^2=\det Y>(25-4)(9-4)$. The determinant floor alone suffices. The zero-denominator convention concerns only $t=1$.

Both estimates hold for arbitrary mixtures of these designs with frames and radii chosen together, provided the moment condition holds within each component. The proof below also works with every nonconstant coordinate monomial moment of degree at most three off by at most $10^{-10}$, giving price bound $.9409$.

**Population consequence.** Mix an arbitrary such balanced population with mass b of any population on $t^2\ge.98$. Then
$$
 L\ge .94(1-b)^2+2(.9409)b(1-b)+1.03b^2 .
$$
The first term uses 36. The last follows from 35 §1 since $.38+2(.98)/3>1.03$. Any positive b gives strictness. Equality requires uniform W or D by 36. One may instead take the second population on $d\le1/500$. Indeed if $L_B\le1.03$, then 35 §4 gives $E a_Y<9$ with $a_Y=\tau((Y-I)^2)$ and $E\min(t^2,1)\ge1-\sqrt{72}/500$. But $.38+2(1-\sqrt{72}/500)/3>1.03$, impossible.

By the squared-positive-trace tilt of [15](../../support/mixed/README.md) this transfers to the physical bound $S+(7/172)T\ge47/2752$ under the stated hypotheses on the normalized law. Equality requires trace one. In particular no such exterior component can lower a response consisting solely of such designs. If active rows in a candidate law are at most $.94$, the fraction a of a conditional design subpopulation and fraction b in either disjoint nearly interleaved population, with the rest unrestricted, must satisfy $.9409a+1.03b\le .94$ whenever $b>0$. Average the active rows there and discard only nonnegative interactions. A general optimized response has not been shown to obey the moment hypotheses.

## 2. The two angular statistics

Use $\tau=\operatorname{tr}/4$ and the orthogonal Clifford decomposition of 218,
$$
 Y=I+\Gamma(v)+Z,\qquad Z=\sum_{i<j}z_{ij}\,\mathrm i\Gamma_i\Gamma_j,
 \qquad V=|v|^2,\quad S=\tau Z^2,\quad A=V+S=R^2+t^2+s^2 .
$$
Here S denotes bivector norm squared only in the scalar proof. The rank-two trace maximization in 34 gives $|v|\le R$, hence $S\ge t^2+s^2$. Put $B=\sqrt{aV}$ and $m=n\cdot v/|v|$ for $V>0$, using any fixed unit direction when $V=0$. Write $H=\tau(XY)=1+Bm$ and $P=\tau(XYXY)$. For exact designs,
$$
 E P=1+a+(1-3a/5)V+(1+a/5)S,\qquad
 E mP=\frac{4\sqrt a}{5}\left(\sqrt V+\frac{Rts}{\sqrt V}\right)\quad(V>0).\tag{2}
$$
Indeed the sum of five Clifford conjugations acts by $5,-3,1$ on the scalar, vector and bivector spaces by anticommutation. Only $2\sqrt a\,\tau(\Gamma(n)Y^2)$ contributes to $E mP$ since the third moment vanishes. The vector part of $Y^2$ equals $2v$ plus the vector part w of $Z^2$. The anticommutator of vector and bivector has zero vector component by trace orthogonality. Also $3v\cdot w=\tau((Y-I)^3)=6Rts$, since $Z^2$ has only scalar and vector components and $\tau Z^3=0$.

## 3. A cubic minorant and a variable slope

Let $G=(a-1)g$, $F=C-.14G$, $D=A-1$, $T=.36((a-1)D-G)$. Set
$$
 x=\frac{g}{D+\sqrt{D^2-g^2}},\quad
 w=\frac{4(1-x)}{\sqrt{(9-x)(1-x)}+4.44x-.44},\quad
 c=\frac1{2+.72w},\quad e=\frac1{1+.86w}.
$$
The available inequalities are
$$
 F\ge\max\{0,\ c(P-G),\ e(H^2-G),\ (P-G)/2-T\}.\tag{3}
$$
For the second and third bounds use 85 §1, $2M^2-Q-G\le wF$. The true ratio there uses $D-2s^2$ in place of D and so is at least x. The function w decreases by the positive derivative of its reciprocal in 85 §2. If that ratio is assigned one when both products vanish, the same ordering holds. Now $Q-G=2F+.72(2M^2-Q-G)$ and $M^2-G=F+.86(2M^2-Q-G)$, while $P\le Q$ and $H^2\le M^2$. The last bound uses $2M^2-Q\le(a-1)D$ from the pairing argument of 34 §2 with $r=a-1$. That argument only requires the balanced spectrum of X. Decreasing c or e preserves (3) since $F\ge0$.

First, for $G\ge1,B>0$, write $b=(\sqrt G-1)/B$ and $u=(\sqrt G+1)/B$. For $0\le z\le1$ with $z\le b+2u$,
$$
 [H^2-G]_+\ge B^2(m-b)(m+z)^2(1+u)/(1+z)^2 .
$$
Below b the right side is nonpositive. Above b the ratio $(m+z)^2/(m+u)$ increases since $m+2u-z\ge0$. Expanding gives the **cubic payment**
$$
 E F\ge e(B+1+\sqrt G)
 \frac{.4 z B-(.2+z^2)(\sqrt G-1)}{(1+z)^2}.\tag{4}
$$

Second, we can raise the slope on $P-G$ when m is large. Choose $c\le l<1/2$, put $y=2c/l-1$, and require $0\le y\le1$. If
$$
 e((1+Bm)^2-G)(1/2-\lambda)\ge T\lambda,\qquad
 \lambda=l(1+m)/2,\qquad y\le m\le1,\tag{5}
$$
then
$$
 E F\ge l(E P+E mP-G)/2 .\tag{6}
$$
For $m\le y$ use (3) directly. On the upper interval weight its last inequality by $2\lambda$ and the third by $1-2\lambda$. The remainder is nonnegative by (5). Thus $F\ge\lambda(P-G)$ everywhere, giving (6). The slope $l=c$ always works directly. This weights a pointwise inequality without changing the draw.

## 4. Independent directed checks

The compact domain of [tree.bin](tree.bin) is $(V,S,G,a)\in[0,16]\times[.98,16]\times[0,7]\times[2,5/2]$. At larger G use $.14G$ alone. At larger V use $.14 E H^2=.14(1+aV/5)$. For larger S with $V\le16$, $EP\ge3-8+1.4S$. Use $c\ge.32$ in (3) when $G\le7$. These estimates have slack even with the moment errors below.

In a box with lower and upper endpoints use the following directed bounds in [audit.py](audit.py), all over exact rationals with square roots enclosed by integer square root to an absolute $10^{-12}$. Take $g_{\rm lo}=G_{\rm lo}/(a_{\rm hi}-1)$, $D_{\rm hi}=V_{\rm hi}+S_{\rm hi}-1$. By 35 §3,
$$
 g^2=(D-2t^2)^2-4(Rs-t)^2,\quad D-2t^2\ge0.
$$
Discard a box if $D_{\rm hi}<g_{\rm lo}+2j$ with $j=.98$. Otherwise lower x using $g_{\rm lo},D_{\rm hi}$, upper w there, and lower c,e. Bound $E P$ below using the smaller a except on the negative V term where both upper endpoints apply. In (2) bound $Rts$ below by the larger of
$$
 j-\tfrac12\sqrt{S_{\rm hi}((D_{\rm hi}-2j)^2-g_{\rm lo}^2)},\qquad
 -\sqrt{(D_{\rm hi}+1)S_{\rm hi}(S_{\rm hi}-j)}.
$$
These follow from $Rts=t^2+t(Rs-t)$ and $s^2\le S-j$. Divide by the larger square root of V for a nonnegative numerator, the smaller for a negative one, using only boxes with $V_{\rm lo}>0$ and positive resulting bracket for this test.

Pay the baseline $.14G_{\rm lo}$ throughout. The tags of a terminal box are as follows.

| Tag | Tested bound |
|---|---|
| 1 | Empty by determinant |
| 2 | Baseline or $.14 E H^2$ |
| 3 | (3) averaged with the second or third test, or the third test weighted by $(1+m)/2$. Here $E H^2=1+B^2/5$ and $E m H^2=.4B$. |
| 4 | (4) with z from $.53,.60,.47,.42,.70$ |
| 5 | (6) with $l=c$ |
| 6 | (6) using the stored slope |

Use lower B in all positive terms and upper G in all negative ones. In (4) check the condition on z with upper B and lower G, lower the positive prefactor with lower B and G, and require a positive bracket. For (5) use the same selected c and l throughout the cell, upper T and G, lower e and B, as $m\ge y\ge0$. Positivity of the resulting cubic on $[y,1]$ follows from its four Bernstein coefficients. The endpoint values and a third of the interval length times endpoint derivatives yield the two interior coefficients by addition at the left and subtraction at the right. This is used only with positive $(1+Bm)^2-G$ on the upper interval, as follows already at y by the left endpoint check and positive upper T.

The stream is a prefix tree. Bytes 7 through 10 bisect the indicated coordinate in order, flooring the midpoint in millionths. Visit both closed halves, lower first. Bytes 1 through 6 terminate, with a three-byte big-endian slope in millionths after tag 6. [check.cpp](check.cpp) constructs this proof using fixed-point arithmetic with integer-checked roots and direct polarization for the Bernstein controls. Its floating square root merely initializes an integer search. The independent rational reader checks every leaf directly from the stream, including split validity, coverage and termination. It uses no stored margins. There are 87,056 leaves, maximum depth 36. Cost is linear in the tree size with a constant number of scalar operations per node at these fixed precisions.

## 5. Tolerance and control

The scalar comparison at each exact probe chooses a polynomial lower bound in n of degree at most three, valid on the entire sphere. Thus it applies to perturbed moments by bounding the sum of absolute coefficients. For $V,S\le16$ the coefficient sum for m is at most $\sqrt5<3$. The sum for P is at most $(1+5\sqrt a)^2(1+A)<2700$ by expanding and using $|\tau(UYVY)|\le\tau Y^2$ for unitary U,V. For $H^2$ use $(1+3B)^2<410$. For the cubic hinge minorant after cancellation use
$$
 (B+1+\sqrt G)(B m+1-\sqrt G)(m+z)^2/(1+z)^2 .
$$
Its coefficient sum is at most $11(3\sqrt{40}+4)16<4100$. Multiplication by $(1+m)/2$ where used costs at most two. The coefficient sums of the chosen bounds including the constant terms are below 10,000. Thus the cost loss is below $.0001$ at the claimed coordinate tolerance. On the large V tail the loss in $E H^2$ is at most $(1+3B)^2 10^{-10}$, dominated by the reserve for $B^2\ge32$. On the large S tail the loss in $EP$ is at most $81(1+16+S)10^{-10}$ and the reserve grows faster.

The conditional law may be specified by any mixture representation meeting these tests. A mass concentrated on a single direction need not work. In [control.py](control.py), $X=\operatorname{diag}(1+\sqrt2,1+\sqrt2,1-\sqrt2,1-\sqrt2)$ and Y is the trace-four rank-one matrix in the direction $(1,0,1+\sqrt2,0)$. Then $t=1$ and the product is nonzero nilpotent, with zero price.

Run Bash [verify.sh](verify.sh) with g++, Python, python-flint, SymPy and Lean with Mathlib. [Active.lean](Active.lean) checks the scalar lever, cubic minorant factor and mixture implication. The tree and matrix arguments are separately certified and written respectively. The full unrestricted crossing remains open.
