---
title: Critical saturated quartic on every endpoint-anchored triple
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-joint-margin.md
  - theory/acquisition/critical-equality-scale.md
  - theory/acquisition/off-center-witness.md
  - engine/coherent_bridge/verify_critical_anchored_gauge.py
---

# Critical saturated quartic on every endpoint-anchored triple

At $\eta=2\sqrt2$, use the fixed normalized spectral interval $[-1,1]$, critical gauge $g=-u^*(G/\sqrt2)v\ge0$, and $1/2\le s\le2/3$. For a saturated three-negative-level symbol with levels $(-1,y,1)$, arbitrary positive masses, orthonormal complex ports and arbitrary finite multiplicities, the sufficient quartic satisfies
$$
 C(1)=-\mathcal P\ge0 .
$$
In fact $C(1)>1/6000$ for $g\le37/200$ by the established uniform low-gauge theorem, and for $g\ge37/200$ the new certificate gives
$$
 C(1)\ge \frac{2\kappa}{225}(1-g^2)^3,\qquad \kappa=11/2700 .
$$
Zero negative masses and collisions use the established lower-support results at their original scope. In particular the balanced two-level equality symbol remains admissible on the closure.

The proof uses the full physical cubic, a gauge-compatible polynomial majorant of the actual signed $D$, and the established two-sided filtered-to-physical transfer. The degree-four Hermitian lift is a proof certificate for an auxiliary polynomial in the port coordinates. The physical phase sextic and its complete real Gram family remain available independently.

## Physical coordinates and gauge majorant

Use the three axes along the nonzero negative-port projections. Saturation says the positive port lies in their span, so any additional eigenspace axes have no effect. Up to normalization and diagonal changes of coordinate phase, take
$$
 v_0=(1,b,k),\qquad
 u_0=(k,0,-1)+z(-b,1+k^2,-bk),\qquad b,k>0,\quad z\in\mathbb C .
$$
These two real basis vectors for the perpendicular plane are orthogonal, with squared lengths $1+k^2$ and $(1+k^2)n_v$, where $n_v=1+b^2+k^2$. Their projective point $z=\infty$ is included by taking the second vector alone. Put $n_u=\|u_0\|^2$ and normalize the two ports separately. The global positive-port phase can be set after the raw direction is chosen. If $y<0$, reflect the levels and send $(u,v)$ to $(-\bar u,\bar v)$. The gauge and all forms agree, using $c(-y)=\overline{c(y)}$, the conjugate kernel, and the conjugate swap on the defect. Thus the checker uses $y\ge0$.

On anchored triples the endpoints each have $|c|^2=2/3$. The condition $s\le2/3$ forces $|y|\le\sqrt3/2<7/8$ for positive middle mass, by the factored overlap difference in the equality-scale proof. This uses the original interval throughout.

For the raw normalized ports let $\gamma_i=\bar u_i v_i$, $m=-\sum_i y_i\gamma_i$ and $g=|m|$. The critical gauge multiplies all $\gamma_i$ by $\bar m/g$ when $g>0$. On the raw data define
$$
 D_d=4s/3-A_u,\quad A_u=\sum_i |u_i|^2 L(y_i),\quad
 A=-\frac89 g^2+\Re\!\left(\bar m\sum_i\sigma_0(y_i)\gamma_i\right).
$$
The signed identities of the joint-margin note give $D=D_d+A/g$ in the critical gauge. In particular, $D_d$ is real and phase invariant. Both $g^2$ and $A$ are Hermitian quadratic expressions in the unnormalized projective port divided by $n_u n_v$. There is no unknown phase in these expressions, and neither sign of $\Im z$ is discarded.

Put $H=1-g^2$ and $P_2(g)=(15-10g^2+3g^4)/8$. The exact identity
$$
 1-gP_2(g)=\frac{(1-g)^3(3g^2+9g+8)}8
$$
gives $0\le1-gP_2(g)\le H^3$. By the centered disk bound with $\sum\gamma_i=0$, $A/g\le21/100-8g/9$. For $g\ge37/200$ define
$$
 \widehat D_3=D_d+P_2(g)A+H^3/20.
$$
Then $\widehat D_3-D\ge H^3/225$, since
$1/20-(21/100-8(37/200)/9)=1/225$. The weaker implication $\widehat D_3-D\ge H^3/450$ is valid for $g\ge73/400$ and will be used in the inward comparison. All these bounds preserve the vanishing scale. At $g=0$ the original low-gauge theorem applies.

## Integer Gram certificate

Write $Q=9-4y^2+4y^4$, $d=9Q$, and $M=n_u n_v$. At the critical diameter, the original off-center checker gives an integer Hermitian pair matrix $P$ whose contraction at $(z^3,z^2,z,1)$ is
$$
 \frac{d^2 n_u^3 n_v^4}{2}(-F).
$$
This normalization follows by scaling its $X$ by $d n_u n_v$ and its $w$ by $d\sqrt{n_v}$, then using its exact polynomial divisor $2d^3$. The checker pins the original source and independently evaluates the form on exact physical data.

The new cap has numerator $400dM^3\widehat D_3$. It is polynomial of bidegree at most $(3,3)$ in $z,\bar z$. Subtract its appropriately scaled coefficients from those of $1080000 P$. The resulting $4\times4$ Hermitian pair matrix $H_3$ has contraction
$$
 540000\, d^2 n_u^3 n_v^4\,(-F-2\kappa\widehat D_3).
$$
The multiplier $1+n_v |z|^2>0$ is implemented by adding $n_v H_3$ in the upper $4\times4$ block and $H_3$ in the lower $4\times4$ block of a $5\times5$ matrix $H_3^\uparrow$. Its contraction uses $(z^4,z^3,z^2,z,1)$. This is an exact coefficient identity. It preserves the physical sign and does not select a phase or require a nonzero leading coefficient.

The checker finds the five leading principal minors of $H_3^\uparrow$ by exact fraction-free elimination over the pair field with $J^2=-2$. Each pivot is real, and each division by the previous pivot is exact. The fraction-free determinant identity gives the leading minors on the symbolic polynomial ring, before specializing parameters. The following checks certify those five polynomials.

- Remove only positive integer content and exact positive factors $1+k^2$, $n_v$, $1+2(y+1)^2$, $1+2(y-1)^2$, $b$ and $k$.
- Substitute $y=7x/8$ and clear the positive denominator.
- Apply the [original rational projective chart](off-center-witness.md#signs-of-the-leading-principal-minors). It parameterizes $(1,b,k)$ proportionally to $(R(1+2j+2j^2),2j(1+j),1+2j)$ for $R,j>0$. The ratio $b/k$ gives all $j>0$, and then $R$ gives all $k>0$. The restricted level variable uses $x=s_*/(1+s_*)$ with $s_*\ge0$. Both chart sides $R\le1$ and $R\ge1$ are tested. When needed the chart splits the scaled offset at $1,2,4,8$, retaining the unbounded last interval.
- Every nonzero transformed coefficient is positive. The leading-minor chart counts are $(2,2,2,2,6)$. Sylvester's criterion gives positive definiteness on the dense open charts. Continuity gives PSD at their finite boundaries.

It follows that $F\le-2\kappa\widehat D_3$. This conclusion about the physical form holds on the whole checked projective chart even if the overlap is below $1/2$. Where $s\le2/3$, the established transfer is $|F_9-F|\le\kappa D$. It gives $C(1)\ge 2\kappa(\widehat D_3-D)$, proving the claimed high-gauge margin. Projective normalization includes $z=\infty$ by taking the normalized port limit before using the pointwise gauge bound. The collapsed coherence circle, singular measurement fibers, and lower actual degrees introduce no inverses in this proof. At filter nodes the exact diagonal transfer below remains valid with zero decrement.

### Additional margins and the obstruction to the undeformed matrix

For $P_1(g)=(3-g^2)/2$ the identity $1-gP_1(g)=(1-g)^2(1+g/2)$ gives the lower-degree majorant $\widehat D_2=D_d+P_1(g)A+H^2/20\ge D$ at $g\ge37/200$. The analogous four-row matrix for $-F-3\kappa\widehat D_2$ is positive semidefinite on $1/2\le |y|\le7/8$. Its real part is also positive semidefinite for the whole level range. Both statements follow by exact leading-minor checks with two charts per minor. Thus $C(1)\ge\kappa D$ for all phases in that spacing region, for all real ports up to a global phase, and for any conjugate-phase member for which the odd part of this Hermitian contraction is nonnegative. At fixed $|z|,\Re z$, the odd part reverses sign and $g=|m|$ is unchanged, so at least one member has the stronger bound.

At $k=1,b=3/4,y=1/20$ the undeformed four-row matrix for the three-\(\kappa\) majorant has strictly negative determinant. Multiplying its polynomial by $1+n_v|z|^2$ gives positive leading minors at that sample. The full-family proof uses the second-order majorant and its separately certified lift. At $z=1/8+J/9$ on the same data, the actual forms have $C(1)\approx0.00490893321$, $\mathcal P=-C(1)$, $F_9\approx-0.00502123188$ and $F\approx-0.00502123316$. The failed selector is a matrix obstruction with a positive physical margin.

## Filter audit and inward endpoint comparison

On endpoint-anchored triples the only discarded entry is diagonal at the middle axis. With $E_{22}$ the associated coordinate projection, $\delta=|\tau_9(y)|^2(|u_2|^2-|v_2|^2)$ and $\phi=Xw$,
$$
 \begin{aligned}
 X_9&=X-\delta E_{22},\\
 F_9-F
 &=-\delta\big(2\Re(\bar w_2(X^2w)_2)+|\phi_2|^2+\tfrac23\Re(\bar w_2\phi_2)\big)\\
 &\quad+\delta^2\big(2\Re(\bar w_2\phi_2)+(X_{22}+1/3)|w_2|^2\big)
              -\delta^3|w_2|^2 .
 \end{aligned}
$$
The checker evaluates this alongside the actual filtered cubic. There is no assumption of a one-sided filtered transfer.

For an arbitrary saturated ordered triple, let $d_{\rm out}=\max(1+y_1,1-y_3)$ and move just the two outer levels to $-1,1$, keeping the ports before the comparator is regauged. Let $H_0=1-g_0^2$ in the anchored comparator. For an original $g>37/200$ and $d_{\rm out}\le H^3/20000000$ with $H=1-g^2>0$, $g_0\ge73/400$ and $H_0\ge H/2$, since $|g-g_0|\le d_{\rm out}$. The outer levels of the original are outside $[-\sqrt3/2,\sqrt3/2]$, so its overlap forces $|y_2|\le\sqrt3/2$. The comparator therefore has $s_0\le2/3$, even if $s_0<1/2$.

A physical kernel entry changes by at most $2\sqrt2\,d_{\rm out}$. Since $\|uu^*-vv^*\|_{\rm F}=\sqrt2$, the operator $X$ changes by at most $4d_{\rm out}$. The input $w$ changes by at most $2d_{\rm out}$. Telescoping cubic and quadratic powers yields $|F-F_0|\le20d_{\rm out}$, with the regauging phase immaterial to $F_0$. The defect change before regauging is bounded by $12d_{\rm out}$ using the saved normalized Lipschitz bound $6$ on $W$ and total mass two. For the phase reset the phase change is at most $2d_{\rm out}/g$. The cross coefficient of the defect has modulus at most $8/9+21/100$ by splitting its affine gauge part and the centered disk. Hence $|D-D_0|\le25d_{\rm out}$. These estimates use the same original and comparator ports, rather than independent defect choices.

Use the anchored physical margin with $\widehat D_{3,0}-D_0\ge H_0^3/450$ and the two-sided transfer on the original:
$$
 C(1)\ge -F-2\kappa D
 \ge \frac{\kappa H^3}{1800}-21d_{\rm out}
 \ge \frac{H^3}{1000000}.
$$
This gives an explicit inward collar for every mass profile and every complex phase in this range. The previous low-gauge theorem covers smaller $g$, and $H=0$ is the established equality symbol. The proof stays in the fixed normalized spectral interval and does not recenter the witness.

There is also a pointwise allowance with the actual anchored physical margin $A_0=-F_0-2\kappa D_0$. The same estimates give $C(1)\ge A_0-(20+50\kappa)d_{\rm out}$ whenever the comparator meets the gauge and middle-level hypotheses above. This keeps whatever extra margin the full anchored polynomial has at that symbol.

A signed inward move need not increase the margin. Take the anchor with levels $(-1,0.85940612,1)$, first two masses $(0.60409838,0.35570655)$, $g/\sqrt V=0.7127413927377352$, and phase $1.8116282105728247$ radians in the standard saturated circle. Keep the same two ports while moving the right endpoint to $999/1000$, and reset the gauge. The checker reconstructs the inward circle coordinates from those very ports. It encloses $C_{\rm inward}-C_{\rm anchor}$ between $-15\cdot10^{-6}$ and $-14\cdot10^{-6}$. The two margins are approximately $0.04090542089$ and $0.04091952918$, respectively. On the inward symbol $\mathcal P$, $F_9$ and $F$ are separately certified negative. This rules out the monotone comparison $C_{\rm inward}\ge C_{\rm anchor}$ on the surviving domain. A wider comparison needs a bound on the signed loss.

## Search and remaining scope

Six differential-evolution starts targeted the actual sufficient margin in an endpoint chart, a log-scaled endpoint chart with middle mass down to $10^{-10}$, and a general chart forced outside a $1/100$ endpoint collar. The objectives used division by $D$ or by $D+(2/3-s)^2$ to keep small raw values visible. The overlap, variance, signed-scalar and moment cuts were included as search penalties. Exact-decimal reconstructions of all six minimizers pass the actual feasibility checks and have strictly negative $\mathcal P,F_9,F$ in the 192-bit replay. The smallest recorded raw positive margin is greater than $0.00212$. The search is finite evidence on the arbitrary-spacing complement.

An auxiliary real-port proposal $-F\ge H/60$ fails on the exact real-projective point $y=57/100$, $k=3/4$, $b=79/100$, $z=-57/100$. The actual $C(1)\approx0.00273949713$ is positive, with $\mathcal P,F_9,F$ separately negative. The proved gauge majorant retains actual signed defect information instead of charging the whole gauge deficit at that slope.

The full anchored saturated branch is closed. For the remaining arbitrary-spacing saturated branch the missing sign is a uniform comparison for larger inward displacements with its allowed loss, or a direct certificate on that complement. The endpoint-anchored gauge bound and the quantitative collar are available there with their proved scopes. The audited midpoint theorem, prior equality-scale interval and interior-budget partition remain inputs. This proof does not settle the unrestricted support problem or the surviving interior budgets.

Replay from the repository root with Python FLINT and SymPy:
~~~sh
python engine/coherent_bridge/verify_critical_anchored_gauge.py
~~~
The replay includes coefficient matching against independent physical contractions, exact Hermitian minors, rational chart checks, and the outward-rounded physical search receipt. This pass creates no commit or tag.

The physical phase matrix source is bound byte-for-byte to `1d82a40ddbb2dd46bb2795fc0dc1cd779e39123f`, with SHA-256 `ab5625c137c0815d886c4c252210b26bdd3f194e4d9b58fbe856e2edf8451490`. The low-gauge dependency is `50693687671d9f6081481d169cd957c21f2509da`. The audited midpoint subtheorem remains at `cc69ff9727d3570a3273ceaf5778d6706fa776c2`. The new local checker has SHA-256 `cd20c5c37fa9d19a0d0f5ebbaef6be68388bc3bcfe260ce4f0a7e19a11b0bb0e` and Git blob `c0cb768a453cc61a3cee0157707bb886475e25ff`.

The full checker exited successfully. The five exact leading-minor chart counts were $(2,2,2,2,6)$. Both four-minor certificates, the physical normalization and filter identity, the signed inward obstruction, and the six outward-rounded search reconstructions also passed. The repository theory and link gates passed.
