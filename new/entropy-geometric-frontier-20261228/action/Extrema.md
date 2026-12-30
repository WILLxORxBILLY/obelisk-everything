# Equilibrium with whole words

[Report 25](README.md) · [Exact inequalities](equilibrium.py) · [Checks](equilibrium.log) · [Record assignments](equilibrium.json)

## 1. Which maximum?

Use the [December derivation](../Geometry.md), with bits as the entropy unit. The meridian has coordinates $(r,h)$ with depth $d=1-h$ and $0<d\le r\le1$. Its feet on the cone are $(d,h)$ and $(r,1-r)$. The folded point on a chosen sign branch is
$$
 (\sqrt{r^2-d^2}\cos\theta,\sqrt{r^2-d^2}\sin\theta,\pm d).
$$
At fixed depth the annular area element is preserved since $s\,ds=r\,dr$ for $s^2=r^2-d^2$. On $r=1$ the two tangent lengths on the sphere are $\sqrt{1-d^2}$ and its reciprocal. This gives exactly the cylindrical wall element in azimuth and height. At $s=0$ changing the meridian no longer moves the image. A port asking about the lost label can still distinguish inputs. Assigning this surface an occurrence measure would require an additional assumption.

Let $X$ be the signed answer, $m=E[X\mid R]$ and $d=EX\ge0$. The operational identification is $U=E(1-m^2)$, $V=\operatorname{Var}m$, $t=r^2=d^2+U=1-V$. Define
$$
 g(x)=h_2((1-x)/2),\qquad f(t)=g(\sqrt t).
$$
Axial entropy $H=g(d)$ peaks on the entire upper disk, spectral entropy $S=f(t)$ only at its centre. Conditional entropy $C=E g(m)$ and gain $H-S$ peak on its circumference. $C=0$ exactly on the cone, where $H=S$. Acquired sign information $H-C$ peaks at the centre. All these maxima of one bit refer to the closure. Joint entropy is $H(R)+C$ and can change with the number of labels.

For $P$ conditional expectation and $T$ multiplication by $X$, set $A=PTP$, $L=(I-P)TP$ and $J=2P-I$. On record inputs
$$
 D=PT(I-P)TP=L^*L=I-A^2,\quad
 b_j=\langle L1,LA^j1\rangle=E[(1-m^2)m^j].
$$
On a normalized mixed indicator and its normalized residual, $T$ has diagonal $m,-m$ and off-diagonal $\sqrt{1-m^2}$. Conditional balance is equivalent to orthogonality of the sign to every record function, $A=0$, $D=I$ on the record and $(JT)^2=-I$ on the generated carrier. Each equivalence follows row by row. A quarter turn here is a composition of two signed involutions. It imposes no four-call itinerary on a raw word.

The hierarchy together with $E1=1$ and signed $d$ recovers all moments by $E m^{j+2}=E m^j-b_j$. Polynomial interpolation on a union of finite supports recovers the bias law. This loses the names and the assignment to raw states. Already $d,U$ determine
$$
 U\le C\le f(1-U),\qquad S+C\le2 f((1+d^2)/2).
$$
Use the chord and strict concavity of $f$ on squared biases. The lower equality needs $m\in\{0,\pm1\}$. The conditional upper equality needs constant $|m|$. The last bound also needs $U=V=(1-d^2)/2$. At depth zero the resulting equilibrium circle has $r=1/\sqrt2$, with both readings $0.60087603669\ldots$. This is a simultaneous optimum, distinct from each one-bit maximum. Equal lengths alone allow a record revealing the sign half the time, leaving only half a conditional bit.

## 2. Finite equilibrium at one active address

Keep every atom indivisible and equally counted. Vary only a deterministic record of the **same** 512 words, 256 of either sign. Write $n_i$ for cell sizes and $x_i=|m_i|$. The unique maximizing count table for $S+C$, up to exchanging signs and rows, is
$$
 (218,37),\quad (38,219).
$$
In particular $t=32774/65535$ and the maximum is exactly
$$
 f(t)+\{255g(181/255)+257g(181/257)\}/512
 =1.20174792330\ldots .
$$
This is the actual finite maximum over all numbers of labels. Neither cell can be further split without decreasing it.

Here is a short integer certificate. At $z=1/2$ set $G(y)=f(z)+f'(z)(y-z)-f(y)$. For $0\le y\le1$,
$$
 f(y)=1-\frac1{\ln2}\sum_{j\ge1}\frac{y^j}{2j(2j-1)},
 \qquad G(y)\ge .18(y-z)^2.
$$
Indeed the terms of degrees two through four alone give coefficient at least $(1/12+1/30+3/224)/\ln2$. At $y\le .505$, $-f''(y)<.56$, so the corresponding upper estimate is $.28(y-z)^2$. The [rational test](equilibrium.py) sums through degree nine and bounds the remaining second derivative coefficients before division by $\ln2$ by $1/4$. It brackets $\ln2=2\operatorname{atanh}(1/3)$ using its positive series.

The shortfall from continuous equilibrium multiplied by 512 is
$$
 512G(t)+\sum_i n_iG(x_i^2).
$$
The proposed counts give less than $.0022$ by the upper estimate. Any competitor doing as well therefore has all $x_i>.62$, $t<.52$, and
$$
 \sum n_i(x_i-1/\sqrt2)^2 < .0022/(.18\cdot1.32^2).
$$
Let $p$ be the population with positive bias. Each orientation has the same total absolute sign imbalance $e$ by balance. Apply Cauchy to the deviations, first unsigned and then with the orientation signs. This gives $|e-256/\sqrt2|<.96$ and $|p-256|<2$. Thus $e=181$ and parity forces $p=255$ or 257.

Within each orientation replace all magnitudes by their weighted mean. To justify the simultaneous change of $t$, interpolate linearly toward the means. The second moment decreases, so $t$ increases to the proposed value, still below $.52$. The derivative of $512(S+C)$ along this interpolation is
$$
 \sum_i n_i\big(g'(x_i)+2\lambda x_i\big)x_i',\qquad \lambda=-f'(t)<1.1.
$$
On $x>.62$ the coefficient is strictly decreasing in $x$, by $g''(x)=-1/((1-x^2)\ln2)$. The derivative is positive until all entries within each orientation agree, by subtracting the coefficient at the corresponding mean. This proves optimality. Both proposed pairs are coprime, excluding any equal-ratio subdivision.

Each winning cell has raw affine dimension nine. A mixed sign on an affine eight-flat has only 128 points of each sign, while each majority here exceeds 128. Thus both posterior cells have precisely the original common hit set. Even though a new bit records the cell, the 257-word cell still needs nine further bits for worst-case raw reconstruction.

## 3. Finite equilibrium of the full original packet

Keep all 294 names and allow arbitrary deterministic refinements of them, with **no** redraw or split atom. One can also impose the original crossing as a further constraint, treated below. First maximize $S+C$ without that constraint. Each active name must have totals
$$
 (238,18),\quad(18,238)
$$
in its two bias orientations. Each of these can independently be split into two identical halves. These are all maximizers up to membership of the words. Thus with $\alpha=4/147$ the answer is
$$
 f(t_0)+\alpha g(55/64),\qquad
 t_0=(6/7)^2+\alpha(1-(55/64)^2)=37221/50176.
$$

For a proof put $c=55/64$, $a=\sqrt{t_0}$ and $\lambda=-f'(t_0)$. By the supporting tangent for $f$, the difference in objective from the proposal is at most the active mass times the difference in the active average of
$$
 F(x)=g(x)+\lambda x^2 .
$$
This separates the eight addresses. The maximum of $F$ on $[0,1]$ is at $a$ since $F(x)=f(x^2)+\lambda x^2$. The series for $\operatorname{atanh}$ gives $.8612<a<.8613$, $1.08<\lambda<1.10$. For $x\ge .79$ the negative second derivative exceeds $1.55$, and from $c$ through $a$ it is below $3.6$.

A competing single address must have total loss $\sum n_i(F(a)-F(x_i))$ at most $512(F(a)-F(c))<.0035$. Even one $x\le .79$ exceeds this budget by monotonicity and the curvature bound. Hence $\sum n_i(x_i-a)^2<.0035/.775$. Cauchy as above gives $|p-256|<1$ and $|e-256a|<1$. Therefore $p=256$ and $e=220$ by parity. Strict concavity on this interval now forces equal magnitudes. The counts have common divisor two. These tables attain the tangent and prove the claim globally.

A two-label refinement per address needs eight more bits to identify the word. Splitting both rows needs seven more. For each half-row the affine dimension is at least eight since the majority exceeds 64. This lower bound is attainable. Divide the input by its high bit and use within each half 119 positives with nine negatives in one group and the converse in the other. The [explicit assignment](equilibrium.json) exchanges the group of the last nine words per sign in that half. Each group spans the corresponding hyperplane. Next swap the group labels at codes 0 and 256, and at 1 and 257. In every group the 127 unchanged points still span the old hyperplane by the same majority test. The incoming point raises the dimension to nine.

Both four-label records have identical masses, named sign matrices, defect and every $b_j$. One allows twice the common actors of the other on the full comparison interface. They are different raw projections. Retaining the old high bit already detects the change jointly with the group. The signed carriers on the whole packet have dimensions 318 for the unsplit optimum and 350 for the fully split one, by counting one direction per label and one per mixed row.

## 4. What if the crossing must survive?

Keep the original name counts. For any refinement of the old record, compare the variance drop with the shell residual.
$$
 U-U'=E(m'-m)^2,\qquad
 R(U)=64U-3(d^2+U)^2.
$$
The first identity follows by conditional orthogonality. The residual increases strictly since its derivative is at least 58 on the cell. Therefore a refinement preserves the counted crossing **iff** it preserves every original conditional bias. At each active address it must remain balanced on each child. All such records tie on $S+C$. An arbitrary pairing of positive and negative words already permits eight bits of refinement. The optimum of section 3 has $U=51/7168$ and leaves the crossing. The appendix on [controlled histories](Dynamics.md) imposes the same test at every continuation.

For a fair pivotal switch with unchanged interpretation, forced positive, forced negative and pivotal masses have to be $(1-U+d)/2,(1-U-d)/2,U$. In particular $U\le1-d$. The geometric first shell $64U=3t^2$ extends past this bound near the wall. The [original derivation](../crossing/README.md) proves the equal-count minimum of 294 and its exact calibrated meaning. A finite mixture of forced and fair rows has $C=U$ and cannot satisfy the interior conditional upper equality. The packet crossing and continuous entropy equilibrium are different constraints.

## 5. The counted crossing as a direct test of the fold

Use the [ordered real representative product](../native/README.md), with its explicitly granted unit rim operands, cap and positive output depth. Fix $Q=(1,1,0)$ and compare it to
$$
 P=(1,13/14,3\sqrt3/14).
$$
Both inputs fold to exactly the same pole, with zero axial and spectral entropy. Yet $K(Q,Q)=0$ is inadmissible and $K(P,Q)=(6/7,6/7,2/(7\sqrt3))$ has exactly the original counted depth and squared radius $16/21$. One bit is necessary and sufficient to retain the response on this pair. The product realizes the coordinates only. It cannot name the 294 occurrences.

**Exact finite cost on that pole.** With $m\ge1$ specified right rim operands, the largest possible number of different one-call legality rows on the entire left rim is $2m$. Thus $\lceil\log_2(2m)\rceil$ bits can be necessary even with precisely the same folded state. Granting every right operand requires distinguishing every angle. Already a dense countable menu separates them.

Indeed let $\theta$ be the left angle minus the right angle modulo $2\pi$. The output has depth $k\sin\theta$ and squared radius $2k^2(1-\cos\theta)$. The difference of squared radius and depth squared is $k^2(1-\cos\theta)^2$. Thus acceptance is exactly the half-open arc $(0,\beta]$ where $\cos\beta=29/32$. Each right operand rotates that arc. With at most $2m$ endpoints there are at most $2m$ rows, including endpoint ties since all arcs have the same closure convention. Distinct angles give distinct translated response arcs differing on an open interval.

For $m\le14$ place successive starts $3\beta/4$ apart. The total length is below $2\pi$, and the empty row, all singletons and all neighboring pairs occur. For $m\ge15$ place the starts equally around the circle. Here $2\pi/15<\beta<2\pi/14$ by the cosine Taylor bounds through degrees two and four. Also $\beta/(2\pi)$ is irrational. Otherwise $2\cos\beta$ would be a rational algebraic integer, whereas it is $29/16$. The rows are all consecutive circular blocks of either $\lfloor m\beta/(2\pi)\rfloor$ or one more starts, both sizes positive and below $m$. Both occur between consecutive starting angles and rotation gives every translate. This attains $2m$ in both cases. Only the response of each single probe on the original case is requested.
