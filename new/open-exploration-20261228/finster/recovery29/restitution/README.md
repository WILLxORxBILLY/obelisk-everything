# 194 · Recovering a linear loss from the same population

[191 angular ledger](../alignment/README.md) · [189 failure](../../frontier28/obstruction/README.md) · [186A notation](../../frontier28/spin/Angular.md) · [37 radial and resolvent bounds](../../boundary/margin/README.md) · [14 shell reserve](../../support/triples/README.md) · [52 pencil](../../hinge/split/README.md) · [Closed-square proof](cert.py) · [Integer reader](replay.py) · [Controls](verify.sh)

## 1. Theorem

Use the supplied price at $\kappa=7/172$ and normalization of 52 §1. On the probability of trace-four shapes write
$$
 X=I+R U+Z+N,\qquad
 r^2=R^2+.23p^2\in[2,5/2],\qquad
 0\le p\le10^{-40},\quad 0\le n\le10^{-7}p .
$$
Here $R>0$, $U$ is any traceless Hermitian involution, and $Z,N$ are traceless Hermitian operators on its positive and negative planes, extended by zero, of operator norms $p,n$. **No centering, common star, angular restriction, contact graph, smooth density, finite support or independence among marks of a site is required.** Draw two sites independently from one law $\mu$. Use the mean and mean square modulus $M,Q$ of the four eigenvalues of $XY$ with multiplicity.

Then
$$
 \boxed{ L=E_{\mu^2} C,\quad C=.86Q-.72M^2,\qquad
 L\ge .94+.01 E_\mu p^2 . }\tag{1}
$$
At $.94$ exactly W and D attain equality up to common unitary. Restoring physical traces as in 52, positive-trace-square mass $B\ge1$ multiplies the right side by $B^2$ for $64(S+\kappa T)/(1+4\kappa)$. At finite price B is finite by the determinant floor on this band. Equality at $47/2752$ requires trace one almost surely.

The projected radius **increases** with splitting at fixed R. It differs from the determinant radius of 186. This matters, particularly at the top of the band. The cutoff is explicit and conservative. The earlier uncentered isolation result [51](../../hinge/width/README.md) permits more kinds of outliers but its uniform RMS scale is $10^{-512}$ and its global stability payment is quartic in transport distance. The new coefficient in (1) is quadratic in the actual split, on an overlapping domain.

## 2. Two insertions turn small row loss into simultaneous angular control

Minimize $L-.01 E p^2$ over this compact marked space. The kernel is continuous including at multiple roots. W is available, so the minimum is at most $.94$. Its modified rows are equal to the minimum throughout the support, by adding a point and averaging. Thus every ordinary row costs at most $.94+.01\cdot10^{-80}$. Applying this to an arbitrary law would be invalid.

Here is a stronger independent lemma. For **any** probability on marked planes in the projected band suppose the balanced cost $C_0$ for $I+rU$ has
$$
 \sup_X E_Y C_0(X,Y)\le .94+10^{-36} \tag{2}
$$
on support. By 37 §2 this holds for the projection of the minimizer. That proof uses only the projected band and the operator displacements within the same spectral blocks, here at most $2p$ per site. Its resolvent and pairing calculation gives $C\ge C_0-768P$ where $P=\max(p,p')$.

Let $A=E r^2$. Add a fraction $s=10^{-18}$ of **any support point** to the projected law. The new balanced excess is at most $10^{-36}+12s^2$ since $C_0\le12$ and (2) holds. By 37 §1, for both the original and enlarged laws the excess is at least
$$
 (A-2)(5-2A)/2500\ge \operatorname{dist}(A,\{2,5/2\})/5000
$$
using their respective means. They must be within $7\cdot10^{-32}$ of the same endpoint $a_*$, since the change in A is at most $s/2$. The new mean is a convex combination on one side of that endpoint. Therefore **every** support point satisfies $|r^2-a_*|\le7\cdot10^{-14}$.

Replace all radii by $\sqrt{a_*}$. Each row now costs at most $.94+10^{-10}$ by 37 §2 (total displacement below $1.4\cdot10^{-13}$). Use 14 (1)–(2) at that endpoint. In its notation $\Delta=0$, and the pointwise inequality is
$$
 J-G\ge c m+K B_0(m^2+d^2/3-.2)+K(m^3+md^2-3m/8)
 + w/4+d^2/14
$$
where $m=\tau(UV)$, $\tau=\operatorname{tr}/4$, $d$ the wedge norm of the corresponding simple unit bivectors, $w=(1-m)(m-l)_+$, $B_0=2v-l$ and $l=1-2/a_*$. All three kernels are positive semidefinite, their diagonals at most one, all coefficients exceed $.1$ and sum to less than four. For every fixed direction their row means have absolute value below $2\cdot10^{-5}$ by Gram Cauchy, since the global angular excess is at most $10^{-10}/4$. Thus the row J is at least $G-.0001$. To bound the nonnegative reserve at each support row, add mass $10^{-6}$ there to the shell law. The new excess is at most $10^{-10}+12\cdot10^{-12}$. Keep only cross terms of the nonnegative reserve and use $a_*^2\ge4$ to get
$$
 E_Y(w/4+d^2/14)\le .000015 .
$$

For a support direction V use $p_m=(m-l)_+$. The endpoint formula in 14 implies $J\le 2p_m+2d+.72d^2$ since each clipped increment is at most $p_m+d$ and their difference at most $2d$. Therefore
$$
 E p_m\ge(.1-.0001-2\sqrt{.00021}-.72\cdot.00021)/2>.035 .
$$
The part with $1-m>.008$ carries at most $.00006/.008=.0075$ of this expectation. Since $p_m\le1$, at least .0275 of the population lies at bivector distance at most $\sqrt{.016}$ from V. For any second support point U, the mass with wedge to U above $.1$ is at most $.021$. Choose one common leaf in the first set outside the second. Wedging by a unit simple bivector is contractive, so
$$
 d(U,V)\le.1+\sqrt{.016}<.227 .
$$
This proves more than required. Small average wedge alone would permit a pair of rare incompatible points.

A sharper version weights the common leaf Y by $p_m$ at V. Multiply the wedge triangle inequality by that weight and use Cauchy, $p_m^2\le p_m$ and $Ew\le .00006$. This gives
$$
 d(U,V)\le(\sqrt{.00021}+\sqrt{.00012})/\sqrt{.035}<.137 .
$$

## 3. What has to be recovered

Write $Y=I+T V+W+N'$ with marks $t,p',n'$. Reset
$$
 w=r^2-1,\quad w'=t^2-1,\quad u=ww',\quad s=\sqrt u,\quad l=(s-1)/(rt),\quad
 a=m-l,\quad q=s/(rt),\quad g=a_+(2q+a),\quad h=1+rtm .
$$
Use the continuous angular comparison $J_*$ (called J in 191), dominated here by $J^\sharp$. We need
$$
 .99g\le J_*\le j_{.999d},\qquad
 J_*\le [g+(.42+.55m_+)d^2-.001|a|(1-m)]_+\quad(a\ge-.001).
$$
By §2 we are inside its certified region $d\le.375$. Define
$$
 B=.14u+r^2t^2J_*,\quad \omega_X=1+.24p^2,\quad
 b_r=\sqrt{2(1+r^2)+6.88r},\quad c_m=(1+m)/2,
 \quad K=b_r b_t c_m^{16}\tau(ZW).
$$
We prove the **signed pointwise estimate**
$$
 \boxed{ C\ge .94+\omega_X\omega_Y(B-.94)+K+.005(p^2+p'^2) . }\tag{3}
$$
K averages to the squared norm of the mean of $b_r((1,U)/\sqrt2)^{\otimes16}\otimes Z$ in the real Hilbert space with pairing $\tau$. In the second term use **one** probability with density proportional to $\omega_X r^2$. By 191 the expectation of $J_*-G$ there is nonnegative, with $r^2t^2G=.94-.14u$. This proves (1) at a minimizer of the modified price, hence everywhere. Equality at $.94$ implies no splitting, then 36 classifies the law.

Write $D=p^2+p'^2$, $P^2\le D\le2P^2$. For $P=0$ the balanced formula dominates (3). For positive P the next sections partition all pairs. Let $F=h^2-.86u$. In the smooth calculation tilt and radius change cost per $p^2$
$$
 f_X(m)=.24(F-.94)+.23(htm/r-.86 w').
$$
Exchange the two sites for terms indexed by Y. All decimals are rational.

## 4. Zero demand and separated blocks

If $J_*=0$, then $m\le l\le.2$. By the determinant floor
$$
 C\ge .14\sqrt{\det X\det Y},\qquad
 \sqrt{\det X}=(R^2-1)\sqrt{1-p^2/(1+R)^2}\sqrt{1-n^2/(R-1)^2}.
$$
The latter is at least $w-(.23+(r-1)/(2(r+1))+.0001)p^2$. Use $\sqrt{1-z}\ge1-z/2-z^2$ for $0\le z\le.01$, $R-1>.4$ and the negative split cutoff. Thus before K and $.005D$ the margin per $p^2$ is at least
$$
 .24(.94-.14u)-(.0322+.07(r-1)/(r+1))w'-.0001>.0169
$$
by §7. Since $b_rb_t<19$ and $|\tau(ZW)|\le D/4$, $|K|\le19(.6)^{16}D/4<.0014D$.

If $J_*>0$ and $d\ge10^{-12}$ then $a>-.999d$. On $[.999d,d]$ the derivative of $j_z$ is at least $.5z$ on both branches, so $j_d-j_{.999d}\ge.0004d^2$. The balanced pair formula dominates $.14u+r^2t^2j_d$ including when the second angle clips negatively. Hence 37 §2 gives $C\ge B+.0016d^2-768P$, which suffices since the additional costs in (3) total at most $20D$. Nothing here differentiates a root.

## 5. The smooth polynomial

It remains that $J_*>0$, $d<10^{-12}$, $a>-.999d$. Use
$$
 C\ge F_{\rm sm}(X,Y):=.86\tau(XYXY)-.72\tau(XY)^2 . \tag{4}
$$
For $a\ge10^{-4}$ the pencil $X-hY^{-1}$ is positive definite. Its balanced blocks have trace $2(1+h/w')<10$ and determinant $(h^2-u\pm 2hrt d)/w'>.0002$. The perturbation costs at most $100P$ by the inverse identity. Thus $XY-hI$ is similar to a Hermitian matrix, with two positive and two negative eigenvalues by inertia. The negative shifts exceed $-h$, since the inertia of $X-zY^{-1}$ changes from two to four positives on $[0,h]$, requiring at least two roots with multiplicity. All roots are positive.

For smaller a, $M_0=(X_0Y_0+u(X_0Y_0)^{-1})/2$ for the projected pair is Hermitian with eigenvalues $h\pm rt d$. Every root z of XY has $|z|\le7$, $|z|^{-1}\le7$. By the inverse identity the corresponding matrix for XY differs from $M_0$ by at most $10^4P$ in operator norm. Applying it to an eigenvector gives $|(z-s)^2|\le2|z|(.00026+10^4P)<.01$. Thus $\Re z\ge.9s$, $|z|\le1.1s$. For the uniform eigenvalue average, $M^2-\tau(XY)^2$ is at most $(2.2/1.8)E(\Im z)^2$ by subtraction of squares, whereas $Q-\tau(XYXY)=2E(\Im z)^2$. This proves (4) through collision.

The constant in the internal splits is $(1+RTm)^2-.86(R^2-1)(T^2-1)+1.72 R^2T^2d^2$. Use the two-angle coordinates of 16,
$$
 U=\begin{pmatrix}I&0\\0&-I\end{pmatrix},\quad
 V=\begin{pmatrix}H&\sqrt{I-H^2}\\\sqrt{I-H^2}&-H\end{pmatrix},
 \quad H=mI+d\sigma_3.
$$
Take Pauli vectors $e,f$ of $Z,W$ in the upper frame and the V-positive frame $\binom{\sqrt{(I+H)/2}}{\sqrt{(I-H)/2}}$, respectively. Their lengths are $p,p'$. The first variation in these splits at projected radii is
$$
 rt d(y_X e_3+y_Y f_3),\qquad
 y_X(m)=\{1.72(1+r+2rtm)-.72h\}/r .
$$
Indeed the compression of $(I+tV)(I+rU)(I+tV)$ has traceless part $2td(1+r+2rtm)\sigma_3$ on the U-positive block, and the trace variation is $td e_3/2$. Negative-block linear contributions cost at most $100d(n+n')$ by the same compression with changed signs.

At $d=0$ the pure and mixed quadratic coefficients at projected radii are
$$
 A_X(m)=.43(1+tm)^2,\qquad
 B_{12}(m)=\big[3.44(1+r+t+rt(2m-1))-1.44h\big]\,c_m/2
$$
multiplying $p^2$ and $e\cdot f$, respectively, plus the exchanged pure term. Indeed $\tau(ZW)=c_m(e\cdot f)/2$ and $\tau(ZWUV)=(2m-1)\tau(ZW)$. The second identity is essential. Using m there gives an incorrect contact cost.

For reuse, here are explicit error budgets for this calculation. Write $z=rt d\,\mathbf e_3$. In (4) subtract $.94+\omega_X\omega_Y(F-.94)$. The result is
$$
 1.72|z|^2+z\cdot(y_X e+y_Y f)
 + (A_X-f_X)p^2+(A_Y-f_Y)p'^2+B_{12} e\cdot f+\mathcal E ,
 \qquad |\mathcal E|\le.001D+100d(n+n').\tag{5}
$$

* Replacing the balanced constant by its Taylor polynomial in squared radii, retaining the $d^2$ term at projected radii, costs at most $1000(P^4+d^2D)$. Differentiate the displayed constant on $[1.99,2.51]^2$, where first and second partials have modulus below 100. The same bound includes the product of tilt increments. Switching radii in the split-linear term and dropping cubic and quartic terms costs at most $1000P^3$ by multilinearity with norm bounds $3, P$ for balanced and split slots.
* Each of the six quadratic choices is bounded by 1.58 times the product of operator norms. Moving to zero d with m fixed changes the V-positive frame in norm by at most $\sqrt d$ by the square-root inequality componentwise, hence the partner split by $2P\sqrt d$ and the involution by at most $4\sqrt d$. Dropping negative blocks and changing radii included, the two split slots each cost at most $2.1\cdot10^{-6}P$ in difference, the two balanced slots at most $7\cdot10^{-6}$ each. Telescoping with norms $P,3$ costs at most $6(1.58)(2(2.1)9+2(7)3)10^{-6}P^2<.0008D$.
* Likewise $K$ differs from $b_r b_t c_m^{17}(e\cdot f)/2$ by at most $.0001D$. The $100d(n+n')$ term in (5) will only need to be small compared with D after controlling d.

## 6. Failure forces cancellation of the opening

Suppose (3) fails. For $a\ge0$, (5) and the angular reserve imply
$$
 .7|z|^2+.004 a(1-m)\le100dP+100D .
$$
Use $1.72-.97>.7$, $|A_X-f_X|\le12, |B_{12}|\le40, |y_X|\le12$, $|K|\le5D$ and the tilt differs from one by at most D. Thus $d\le1000P$ and $a(1-m)\le10^8P^2$. Since $a+1-m=1-l\ge.8$, either $1-m\le10^9P^2$ or $a\le10^9P^2$.

In the first case $d\le1-m$. Use (5) at $m=1$ for quadratic coefficients and K, losing under $.002D$ total including the linear term and all errors. The displayed scalar coefficients including $b_r b_t c_m^{17}$ have derivatives of modulus below 500. Here $B\le F+7d^2$ and
$$
 A_X(1)-f_X(1)-|2(1+rt)+3.44(r+t)-b_r b_t|/4>.030
$$
by §7. Since $|e\cdot f|\le D/2$, failure is impossible.

In the other case, and also for $a<0$ where $J_*>0$ implies $|a|\le1000d^2$, we have
$$
 |a|\le10^9P^2+1000d^2 .\tag{6}
$$
Set $x_X=(1+tl-s/(1+r))/2$, $x_Y=(1+rl-s/(1+t))/2$. Both are positive and below $.5$. We claim failure forces
$$
 d\le P,\qquad |z+x_X e+x_Y f|\le10^{-5}P .\tag{7}
$$

Take the pencil $K_s=X-sY^{-1}$ of 52 at fixed s. At $m=l,d=0$ and zero splits with projected radii, it has eigenvalues $2c,2c,0,0$ with $c=1+s/w'$. On the **fixed** low space its compression is
$$
 \frac{s}{w'c}\big[rt a I+(z+x_X e+x_Y f)\cdot\sigma\big]+E,\qquad
 \|E\|\le10^4(P^2+d^2+a^2)+2\cdot10^{-6}P . \tag{8}
$$
To see the coefficient, first perturb one scalar block. At the base the compression derivative is the determinant derivative divided by $2c$. The pencil determinant is the product characteristic polynomial at s divided by $\det Y_{\rm block}=-w'$. The change of the half trace is $rt\,\Delta m+(1+tl)\Delta X_+/2+(1+rl)\Delta Y_+/2$, and the change in the product determinant is $u(\Delta X_+/(1+r)+\Delta Y_+/(1+t))$. This gives (8). In the two-angle coordinates the unperturbed block and its low eigenline are tensored with the identity on the two labels. Consequently each label matrix, including both off-diagonal Pauli directions, has that same scalar derivative.

For explicit errors, $\delta=|a|+d$. In the indicated range the first two derivatives of $\sqrt{1-m^2}$ and $\sqrt{(1\pm m)/2}$ have moduli below 3. Thus changing the angular variable in V after subtracting its linear part costs at most $2\delta^2$, and in the positive frame costs at most $5\delta$ before linearization. In $Y^{-1}$ use the balanced inverse $(tV-I)/w'$ and linear term $-W/(1+t)^2$ at moving angle. Remaining terms have norm below $100P^2+7n'$ by the scalar inverse expansion on the two blocks, $|t-T|\le P^2$ and $T-1>.4$. Freezing the frame of W costs at most $10\delta P$. The X errors are bounded by $P^2+n$. These give (8) and norm change of the full pencil below $30(P+\delta)$.

Let $\lambda_i$ be descending pencil eigenvalues. Then $\lambda_2>3$. By adjoining the high two-space to a maximizing low vector, $\lambda_3$ is at least the top low compression minus $10^4(P^2+d^2+a^2)$. Indeed the high block after subtracting that Rayleigh value is above $2I$ and the off-diagonal norm is at most $30(P+\delta)$, so use the Schur complement. In 52 (1) the product of the minimum absolute sign eigenvalues of Y exceeds $.9$. Failure of (3), the angular upper estimate and §4 imply
$$
 \lambda_3\le 100(|a|+d^2+D).
$$
Here $g\le3|a|$ and the true floor differs from $.14u$ by less than D. As $s/(w'c)>.3$, (8) implies
$$
 |z+x_X e+x_Y f|\le 7\cdot10^{-6}P+10^6(|a|+d^2+P^2).
$$
By (6) and $d<10^{-12}$ the right side is at most $.000008P+.002d$. But $|z|\ge2d$ and $|x_X e+x_Y f|\le P$, so $d\le P$. Substituting once more proves (7).

## 7. Pay both sides, including a negative half-trace displacement

For $-10^{-12}<a<0,\ d<10^{-12}$ use the improved bound for the **continuous J** of 191
$$
 J_*\le[.456d^2+.31(2q)a]_+ .\tag{9}
$$
Indeed write $\rho=-a$. In 191's notation [debit.py](debit.py) proves on the entire mark square
$$
 .456\gamma-(H/3+lZ)>10^{-8},\qquad V_1-.31(2q)\gamma>10^{-8}.
$$
Use $V(l-\rho)=V_0+\rho(V_1+V_2\rho+Z\rho^2)$, $V_0\ge0,V_2\ge-.5,Z>0$. The harmonic requirement when positive is divided by $\gamma$, the other nonzero candidate $F_*$ is negative by 191 §2. This proves (9). The two checks use the 191 feature programs separately with direct interval evaluation and recursive quartering. There are 17,407 Arb leaves and 16,981 fixed-point leaves.

Use $m=l$ in the coefficients of (5), and replace z by $-x_X e-x_Y f$. The latter operation costs below $.0004D$ since (7) holds, $|z|\le2.5P$, $|y_X|,|y_Y|\le12$. The former costs below $.0001D$ by (6), $d\le P$ and the derivative bounds. At the contact $|K|<.0015D$ by $m\le.201$. We retain the **actual m** in the base value F.

* At $a\ge0$, (5) pays the smooth part and the angular d term costs at most $.6|z|^2$ including tilt. Use $\lambda=1,\ b=1.12$ below.
* At $a<0$, take $.31$ of (4) and $.69$ of the actual determinant floor. In the base values, $F=.14u+r^2t^2(2qa+a^2)$, so (9) and $J_*>0$ cancel the negative linear term exactly even with tilt. Use $\lambda=.31,\ b=.31(1.72)-.456$ below. In this step the tilt on $.456|z|^2$ costs less than $.0001D$ beyond the displayed coefficient.

Denote the §4 floor coefficient **before** the $.0001$ deduction by $F_X$. For either choice, the remaining quadratic has pure coefficient
$$
 Q_X=(1-\lambda)F_X+\lambda[A_X(l)-f_X(l)-y_X(l)x_X]+b x_X^2
$$
and mixed dot coefficient
$$
 Q_{12}=\lambda[B_{12}(l)-y_X(l)x_Y-y_Y(l)x_X]+2b x_X x_Y.
$$
The last two rows below use $2|e\cdot f|\le D$. Both site orders are covered.

| Directed test over the closed radius square | Required lower bound | Integer replay lower bound |
|---|---:|---:|
| $F_X$ | .017 | .078053 |
| §6 self coefficient | .030 | .034237 |
| $Q_X-\lvert Q_{12}\rvert/2$ active | .025 | .025110 |
| $Q_X-\lvert Q_{12}\rvert/2$ inactive | .012 | .012012 |

The total deductions are under $.004D$ including (5), negative linear terms since $d\le P$, the floor error, K and both substitutions. This leaves more than $.005D$. This contradiction finishes (3) and hence (1).

[cert.py](cert.py) uses 112-bit Arb to subdivide the squared-radius square into [2,329 leaves](radii.csv). Triples $(i,j,N)$ encode dyadic squares of side $1/N$ in $(2r^2-4,2t^2-4)$. [replay.py](replay.py) independently reconstructs the tiling, evaluates the quadratic using displacement in d rather than z, rounds outwards at scale $10^{20}$ including square roots, and subdivides as needed to 2,764 leaves. Both reject an unproved cell. A discarded first calculation only controlled the active quadratic at the contact. The signed term in (9) and the separate blended test are essential to this proof.

## 8. What survives at arbitrary scales

For arbitrary positive-trace shapes one can **clip** $R^2+.23p^2$ to the projected band and keep all directions. Define $B$ using the universal continuous J of 191. For bounded shapes form
$$
 \mathcal R(X,Y)= C-.94-\omega_X\omega_Y(B-.94)-K .
$$
Then the identity
$$
 L-.94=(E\omega_Xr^2)^2 E_{\nu^2}(J_*-G)+
 \left\|E b_r((1,U)/\sqrt2)^{\otimes16}\otimes Z\right\|^2+E\mathcal R
$$
holds with both leading terms nonnegative and no angular hypothesis. The same holds under absolute integrability. **Every** pair in the proved band and cone with $d\le.375$ pays at least $.005D$ to the residual, even in a larger population. Thus the complementary pairs have to finance that entire debit as well as both moment terms for any strict improvement. One may set $\omega_X=1$ and Z zero **in the test features** at arbitrary exceptional sites, retaining their true C and the same conclusion for all unaffected pairs. This bounded-feature variant works at every finite price. It costs quadratic pair evaluations and constant extra accumulators on a supplied finite list, without materializing the tensor. The original geometric inputs and iid experiment are supplied. This test does not acquire matrices from comparison labels.

The missing inequality is a bound on these exceptional interactions or a law realizing a net negative residual after both positive terms. It includes large positive splits, comparable negative splits and exterior radii. Even a balanced pair can fail the raw comparison, as [191 §4](../alignment/README.md) proves. Thus pointwise domination at all angles by retuning those harmonic coefficients would ask too much. The row lemma avoids that obstruction for the stated band.
