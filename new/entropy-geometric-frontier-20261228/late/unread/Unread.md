# Exactly one singleton question before readout

[Delayed receipt law](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a2818a12/new/paper-frontier/10/Receipt.md) · [Signed recurrence](../../reuse/Cycle.md) · [Fold](../../reuse/Geometry.md) · [Integer controls](verify.py) · [Log](verify.log)

## 1. Which law is transported?

Work on a counted active name. Start with a clean coherent optimum of Report 34 at one-fifth error for the rank-265 installation, with the full released symbol advancing by permutation along with its guessed phase. The apparatus must permit its original recurrent release. As an **alternative terminal test**, after preparing it ask whether the phase is $i$, chosen from all 512 possibilities. Demand worst error over questions and true phases. The new measurement need not itself give recurring posteriors. It does not receive the old live input. No instrument for it or attachment to a source is inferred. This alternative does not require delivering both outcomes in one run.

The peer proof is valid for the freely optimized singleton problem. Disjoint wrong-output summands preserve the individual effect probabilities and can increase survival. Coherent permutation averaging preserves the resulting survival and makes a real exchangeable Gram. For the target and the mean of its rivals, Cauchy in the two answer sectors gives the displayed quadratic bound on their overlap, with the restriction to the upper root justified by the peer's threshold check. At equality the two-plane realization gives every rival the same yes amplitude since its deviation from the mean is perpendicular to that plane. These operations may change rank and the permitted recurrent release. Using the free 512-label answer on this constrained apparatus would consequently be unjustified.

## 2. Every covariant optimum has the following Gram

Use the coherent square-root lift for both the rational-posterior and real-posterior comparisons. At optimal survival [sector equality](../../reuse/Law.md) forces that Gram under the pure retained-apparatus hypothesis. Any allowed sector may have its own common direction. The comparison with rational posteriors still uses coherent access before registration. A mixture with inaccessible seed is another experiment.

At angle type $j$, write $x_j$ for the posterior error of the guessed phase, $a_j=\sqrt{1-x_j}$ and $b_j=\sqrt{x_j/3}$. The real types are 75 and 76 with Report 34 interpolation weights $\lambda_j$. The rational types are a singleton and uniform four-set with $(x_0,x_1)=(0,3/4)$ and weights $(3/5,2/5)$. Write $p_{jg}$ for the conditional distribution of the undirected low gap $g=16,32,\ldots,128$ at type $j$. For a singleton the gap is immaterial. Define
$$
 r_j=2b_j(a_j+b_j),\quad R_g=\sum_j\lambda_j p_{jg}r_j,
 \quad R=\sum_g R_g=(512F-1)/3,\quad H=R_{128}.
$$

Indeed, at equality every column is either a singleton or one four-set with the guessed phase distinguished, as proved in Report 34. Combine duplicate columns of the same posterior and guess, adding their probabilities. This preserves the Gram by homogeneity of the affinity. Translation carries this data to the next guess with exactly the same directed gap, angle and total mass. Each orbit after combining therefore assigns equal mass to all 512 guesses. This proof allows unequal mixing of the two orientations and any number of duplicate labels. The uniform four-set can be oriented using its designated guess even when all four probabilities coincide.

Let $X_i$ be the unit reply vector for phase $i$. For one directed gap $g$ the conditional row is supported at guesses $i,i+256,i-g,i-g+256$ modulo 512, with amplitudes $a_j,b_j,b_j,b_j$. The Gram with the vertical mate $i+256$ is $r_j$. A different low neighbor at displacement $\pm g$ contributes $r_j/2$ for each occurrence of its displacement, independently of its high bit. At 128 both displacements coincide. After mixing, the exact entries are therefore $R$ vertically, $R_g/2$ at each neighbor for $g<128$, $H$ at 128 and zero elsewhere off the diagonal. In particular the 16 residue classes modulo 16 are mutually orthogonal, each containing 32 phases.

On vertical differences the eigenvalue is $1-R$. On the sums the eigenvalues by Fourier transformation on 256 low positions are
$$
       1+R+2\sum_g R_g\cos(2\pi ng/256),\qquad 0\le n<256.
$$
All are at least $1-R$. Thus **the exact pure input-span dimension is 512**, irrespective of whether 1,024 or more symbols are required later. Sufficiency follows by isometrically compressing the span and pulling the effects back to it. The phase shift is unitary there by Gram invariance. Expanding to orthogonal output labels, reversing with a later reply and registering a source are additional operations.

## 3. Exact minimax error for every gap mixture

Put $E=(1-\sqrt{1-R^2})/2$, $d=(1+R)/2$. For $E\le z\le 1/2$ let $a=\sqrt{1-z}$, $b=\sqrt z$, and $t_+=\max(t,0)$. Define
$$
 B(z,H)=\frac{1-2Rab}{1-R^2}
 +\frac{(H(a+b)/(1+R)-b)_+^2}{d-H^2/d}.
$$
The optimal delayed singleton error is the unique solution $B(z,H)=1$ on that interval. It equals $E$ for $H\le R/2+E$ and increases strictly with $H$ thereafter. Thus a single scalar of the gap distribution controls this test. For $H=R$ each component has four exchangeable states. The formula then specializes to the Papers 10 root for **four** labels, or equivalently the smaller error solving
$$
       R^2+\tfrac23(1-R)z=2R\sqrt{z(1-z)} .
$$
The larger-overlap root is the relevant one, since the symmetrized test at the maximal allowed overlap works at every smaller nonnegative overlap by diluting with orthogonal labels, and equal Gram families are isometric.

**Proof of the formula.** Fix target $X$, its vertical mate $Z$, and let $Y$ be the mean of the two opposite replies at low gap 128. Then $\|Y\|^2=d$ and $\langle X,Y\rangle=\langle Z,Y\rangle=H$. An effect with target success at least $a^2$ and rival success at most $b^2$ gives a vector $w$ of norm at most one with real target amplitude at least $a$ and absolute rival amplitudes at most $b$. Indeed apply the effect to $X$ and divide by the square root of the target probability, using Cauchy in the positive effect. Conversely $ww^*$ is an allowed effect. The real part of the amplitude against $Y$ must also be at most $b$. Discriminating $X,Z$ already requires $z\ge E$, by $R\le2ab$ from Cauchy in the two answer sectors.

At $z=E$ the unit vector $w=(aX-bZ)/(a^2-b^2)$ has amplitudes $a,b$ against $X,Z$. Its amplitudes on any other rival equal the common overlap with $X,Z$ divided by $a+b$. Thus all pass for $H\le b(a+b)=R/2+E$ since every other low gap contributes at most $R/2$. This gives the unique solution there. For $H$ above that threshold $B(E,H)>1$, and $B$ strictly decreases in $z$ because $ab$ increases and $b/(a+b)$ increases with $H/(1+R)<1/2$. At $z=1/2$ its value is $1/(1+R)$. At an interior root the second term is positive, and increases strictly with $H$.

At this root define $D=d-H^2/d>0$, $C=(H(a+b)/(1+R)-b)/D>0$. Take
$$
 w=\frac{a-b}{2(1-R)}(X-Z)+\frac{a+b}{2(1+R)}(X+Z)
       -C\left(Y-\frac{H}{1+R}(X+Z)\right).
$$
The three pieces are orthogonal. The squared norm is $B=1$, and the amplitudes on $X,Z,Y$ are $a,b,b$. Write $w=A X-J Z-C Y$. Here $A>0$ and
$$
 J(1-H)=A(R-H)+C(d-H)>0
$$
by the two equal rival amplitudes. For any feasible vector at this error, its real inner product with $w$ is at least $Aa-Jb-Cb=1$. At smaller error it would strictly exceed one. This proves necessity.

For sufficiency the two individual opposite amplitudes both equal $b$. For any remaining rival its overlaps with $X,Z$ coincide at some $u\in[0,R-H]$, and the overlap with $Y$ lies in the same interval. Set $s=A-J>0$, $h_0=b(1+R)/(a+b)$. Since $z\ge E$ one has $R/2\le h_0<H<d$. Solving for $s,C$ from the amplitudes gives
$$
 \frac Cs=\frac{d(H-h_0)}{d^2-Hh_0}<1,\qquad
 \frac{dC}s\le\frac{d^2(H-R/2)}{d^2-HR/2}\le 2H-R.
$$
The first bound on $dC/s$ uses monotonic decrease in $h_0$, the next uses $HR\le d^2$. Hence each remaining absolute amplitude is at most $s(R-H)\le sH-Cd=b$. This proves the claimed test on the actual reply span.

## 4. The entropy optimizer under a delayed-choice budget

Require the strongest achievable singleton accuracy at the chosen survival optimum, or relax its error ceiling to $\delta\ge E$. By §3 the admissible opposite mass satisfies $H\le h$, where $h$ is the largest value in $[0,R]$ with $B(\delta,h)\le1$ for $\delta\le1/2$. In particular $h=R/2+E$ at the strongest accuracy. The following prices assume that the later alphabet can accommodate the specified releases. They do not assert that it can implement an arbitrary gap mixture under a more restrictive continuation.

* On the rational-posterior optimum $R=2/5$. The strongest error is approximately $0.04174243$, while a pure 128 gap requires $0.05467002$. Gap **80** maximizes $S+C$ for every feasible ceiling because it has the smallest number of balanced starts, and $H=0$.
* On the real optimum write $u=\lambda_{75}r_{75}$, $v=\lambda_{76}r_{76}$. Then $u\approx0.31747016$, $v\approx0.41166009$, $R=u+v$. At the best error $E\approx0.15781252$ the permitted opposite mass reaches $0.52237765$. Either angle may on its own use gap 128, while both need $\delta\ge0.18380651$ approximately. Use the exact §3 root for boundary comparisons.

At the minimum 1,024 released labels each real angle has a single directed gap. For $h<R$ the maximum is **96 for angle 75 and 128 for angle 76**. For $h=R$ both gaps are 128. The minimum is both 80 throughout. Indeed the fold formulas in Report 34 prove strict increase of $S+C$ in each angle's fraction of balanced starts. The largest count away from 128 occurs at 96. When only one angle may take gap 128, the two orders $(128,96),(96,128)$ give respectively $0.371787463130\ldots$ and $0.371787697505\ldots$ bits by the integer bounds. At the same sharp choice accuracy the opposite entropy preference between 80 and 96 therefore survives.

With unrestricted gap mixtures the best solution puts **all of angle 75 at 128**, and the fraction $(h-u)/v$ of angle 76 at 128, using 96 for the rest. Between the two accuracy thresholds this needs 1,536 symbols, since all three distinct types of column must occur at every translated guess. At the strongest accuracy the fraction is $0.497758929007\ldots$ and the optimum $S+C$ is $0.371788644011\ldots$ bits.

To prove this last assertion write $c_j=\cos(2\pi j/512)$, $g(x)=h_2((1+x)/2)$, $\rho=\sqrt{36/49+U}$. Per unit of extra $H$ moved from 96 to 128 at angle $j$ the gain, apart from the common positive factor $(4/147)(2/256)$, is
$$
   \frac{g(c_j)-m(1-c_j^2)}{r_j},
   \qquad m=\frac{\operatorname{atanh}\rho}{2\rho\ln 2}.
$$
The [integer enclosure](verify.py) certifies that both gains are positive and the first strictly exceeds the second at the two endpoints $\rho=6/7,0.866$ enclosing all installations considered. The comparison is affine in the increasing $m$, so holds throughout. An exchange at fixed $H$ thus exhausts angle 75 before using any opposite mass of 76. The script starts from Report 34's outward angle bounds and rounds interval operations out to 32 decimal places, summing 300 terms of the positive series for $\operatorname{atanh}$ and $1-g$, then bounding the tail by the first omitted term over one minus the squared argument. For the entropy series the factor $1/\ln 2$ is applied after bounding the sum. All displayed decimal decisions have separating rational bounds.
