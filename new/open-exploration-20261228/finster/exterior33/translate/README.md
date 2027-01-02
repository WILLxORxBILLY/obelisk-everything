# 226 · The optimized cost of a displaced word and of the two entire radial faces

[Translated trial 222](../../packet32/response/README.md) · [Quantitative stability 51](../../hinge/width/README.md) · [Contact kernel 17](../../support/split/README.md) · [Lorentz geometry 188](../../frontier28/lorentz/README.md) · [Exact trials](trials.csv) · [Verification](verification.log)

## 1. Results

Use trace-four coordinates, normalized Hilbert–Schmidt norm $|X|^2=\tau(X^*X)$ with $\tau=\mathrm{tr}/4$, inertia at most two of each strict sign, independent draws and $C=.86Q-.72M^2$ on the second and first moments of the four product-root moduli. Write $L=EC$, $c=.94$, and order the two spectral groups with zero padding as $1+R\pm p,1-R\pm n$. Set
$$
 h_0=10^{-512},\quad
 u=(\sqrt2-R)_+,\qquad v=(R-\sqrt{5/2})_+,\qquad
 \rho^2=u^2+v^2+(p^2+n^2)/2 .
$$
For **every** law satisfying just $E\min(1,\rho^2)\le h_0^2$, including unrestricted outliers, splitting, orientations and weight dependence, we obtain
$$
 \boxed{\quad L-c\ge1.85(E\rho)^2,\qquad
 (1+10^{-5})(L-c)\ge20T_W(Eu)^2+20T_D(Ev)^2 .\quad} \tag{1}
$$
Here $T_W=461/1250$, $T_D=2027/9375$. This gives a quadratic payment on the spectral mean where 51's Wasserstein estimate alone would be quartic. In compact units $z=X/|X|,\ t=\tau z$ it gives $I(\lambda)\ge1.85(\int t^2\rho(z/t)d\lambda)^2$ for any finite positive mass with its normalized $t^2$ tilt satisfying the hypothesis. Terms at zero trace are nonnegative and the weight there is zero by continuity. The threshold condition is essential to the proof.

Use the **whole free bank** $\rho\le h_0$ of 222 in compact units. Add one unit of marked compact mass. For $0<h\le h_0$ minimize I over this addition and all bank responses. Each row of the table gives a different allowed addition, with arbitrary orientation, supported on the stated balanced spectrum. Marked and free masses can occupy the same set. At $h=h_0$ these are actual exterior boundary points. Denote the minimum by $F_h$ separately for each row.

| Marked mass | $\lim_{h\downarrow0}F_h/h^2$ | Upper trial |
|---|---:|---|
| Single shape at $R=\sqrt2-h$ | $374/75$ | One-axis boost of W |
| Any law at $R=\sqrt2-h$ | $922/1125$ | Five-axis boost of W |
| Any law at $R=\sqrt{5/2}+h$ | $32432/91875$ | Coordinate boost of D |

**For all $0<h\le h_0$ the three ratios differ from their limits by less than $10^{-4}$ in relative value.** In particular the first estimate allows the other nine words to move, split, be replaced by arbitrary clouds, or disappear. The third trial bounds level eight and higher in 222. Section 7 gives the exact limiting coefficient at every marked support cap. These results do not settle the unrestricted crossing. They pay for the near-model configurations responsible for the small absolute scale. A law outside the hypothesis of (1) still requires a comparison.

In particular, for an arbitrary unit marked mass on the entire boundary $\rho=h_0$, including split shapes, (1) gives $I\ge 1.85 h_0^2/3.51^2>0.15 h_0^2$ after **all** free additions, since each marked shape has $|X|^2<3.51$.

## 2. The one-sided norm on the contact kernel

Use the W and D bases $X_i=I+\Gamma(v_i)$ with $|v_i|^2=a=2,5/2$, sizes $N=10,16$ respectively. Set $q=a-1,\ U_i=\Gamma(v_i)/\sqrt a$. Use the input norm, weights w, contact map $\mathcal A$, unweighted tuple projection and Taylor coefficient Q of [51 §§2–4](../../hinge/width/README.md). Here Q denotes the Taylor coefficient only. For each tuple project the displacements onto $\ker\mathcal A$, retaining the weights. By 17 the projected shape increments are a common unitary tangent plus
$$
 \Gamma(d)+qB-X_i B X_i
$$
with B a Hermitian Clifford bivector. The quadratic price on the projection is at least $T|d|^2+U|B|^2$, where $(T,U)=(T_W,11516/625)$ or $(T_D,1557/100)$, even with weights optimized. Write $\ell_i=v_i\cdot d/\sqrt a$.

Compressing onto the two eigenblocks gives the radial velocity $\ell_i$ and the split velocity measured by the norm of $-2 X_i B_{\parallel i}$, where $B_{\parallel i}=(B+U_i B U_i)/2$. The unitary tangent has zero compression. The parallel bivector is traceless in both blocks by trace orthogonality to I and $U_i$. Its uniform mean squared split velocity is
$$
 \frac{12}{5}(1+a)|B|^2 .
$$
Indeed the mean of $|B_{\parallel i}|^2$ is $3|B|^2/5$ by 17. The other term in expanding $X_i^2$ averages to zero because $\tau(U_i B_{\parallel i}^2)=\tau(U_i B^2)$ by cyclicity and $\sum U_i=0$.

For the one-sided radial velocity take $b_i=(-\ell_i)_+$ at W and $b_i=(\ell_i)_+$ at D. Uniform averages over labels obey
$$
 \overline{b}\le |d|/\sqrt{20},\qquad
 \overline{b^2}\le
 \begin{cases}|d|^2/10&\text{W},\\9|d|^2/80&\text{D}.\end{cases}
$$
The first follows by centering, Cauchy and isotropy, the W square by antipodes. For D take $|d|=1$, write $\ell_i=\sigma_i\cdot d/\sqrt5$ and $x=\sqrt5\,\sigma_i\cdot d$. The first four moments of x are $0,5,0,25(3-2\sum d_j^4)\le65$ in the last slot, since the five parity signs are four-wise independent. On $[-5,5]$ use
$$
 P(x)=3(x+1)^2(x+5)(x+21)/1024,\quad
 P(x)-x^2=(x-3)^2(3x^2+102x+35)/1024 .
$$
Thus $P\ge x_+^2$ by the two half-lines and $EP\le45/16$. Equality holds for $d=-(1,\ldots,1)/\sqrt5$ with x values $-5,-1,3$ of multiplicities $1,10,5$. In particular replacing D by a centrally symmetric frame at this step would incorrectly give $1/10$.

It follows that the quadratic price of the projection pays simultaneously for each of the following separate tests:

* $20T\,\overline b^{\,2}$.
* $(519/280)\overline{(b_i^2+4|X_i B_{\parallel i}|^2)}$. Indeed the D split coefficient is $(1557/100)/8.4=519/280$ and all other required ratios are larger.

## 3. The opposite word is visible at second order

For the single marked W label a stronger test is necessary. Designate one opposite pair $X_\pm=I\pm\sqrt2\,G$ with $G=\Gamma_1$. In the smooth lower comparison of 51 add
$$
 p_+p_-\big(\tau(Z^2)-\sqrt{\det Z}\big),\qquad Z=Y_+Y_- ,
$$
where $p_\pm$ are the probabilities and $Y_\pm$ the perturbed shapes. This replaces the determinant-only bound on the two ordered terms by adding half the displayed difference per order. It is valid up to a loss $10^7\delta^3$ for tuple norm $\delta\le10^{-50}$. Indeed $\|Z+I\|_{\rm op}\le20\delta$, hence each root modulus differs from one by at most $20\delta$. With $x_i=r_i/M-1$, $l=50\delta$ we have $|x_i|\le l$ and $s_2=\overline{x^2}$. Expanding $\prod(1+x_i)$ gives $1-2s_2$ up to $5l^3$, so its square root differs from $1-s_2$ by at most $6l^3$ by subtraction of squares. Using $\tau(Z^2)\le\overline{r^2}$, the possible loss per order is at most $.36|M^2-\sqrt{\det Z}-\operatorname{Var}r|\le .36\cdot4\cdot6l^3$.

The added term has zero constant and first derivative. For $Z=-I+E$ its inner difference starts with $2(\tau(E^2)-(\tau E)^2)$ by determinant expansion. On the contact kernel the linear part of E is
$$
 E_1=2\Gamma(d)+\sqrt2[G,\Gamma(d)]+4B+2\sqrt2[G,B].
$$
The common unitary tangent vanishes here. This formula follows by multiplying the two first variations by the opposite factors, using $X_+X_-=-I$. In particular $\tau E_1=0$. The mixed terms in its squared trace vanish by cyclicity and vector-bivector orthogonality, including after reflection by G. With $B_\parallel=(B+GBG)/2$ this gives
$$
 \tau(E_1^2)=4(2d_1^2-|d|^2)+16(2|B_\parallel|^2-|B|^2).
$$
The added price coefficient is $2\tau(E_1^2)/100$. The whole projected quadratic therefore dominates $(T_W+.08)d_1^2$ since $T_W>.08$ and $U>.32$. In particular it pays for $(T_W+.08)b_j^2$ at either designated label j. Ignoring the opposite term would miss the .08. The one-axis trial below verifies this charge on actual roots.

## 4. Transfer to arbitrary independent clouds, with constants

Use the conditional cloud law of 51 §4 after aligning the means, one independent draw per label, tuple norm $\delta\le D_*=10^{-50}$, $H=E\delta^2$, $Z_c=H+ES$ where S sums the contact surpluses. Write $\Delta_c=L(\mu_c)-c$. From 51 (3)–(5),
$$
 \Delta_c\ge10^{-4}Z_c,\quad
 \|\mathcal A R\|\le10^5(S+\delta^{3/2}),\quad S\le10^5\delta,\quad
 E\|\mathcal A R\|^2,\ V_c\le10^{20}D_* Z_c .
$$
Here R denotes the tuple increments and $V_c$ the sum of conditional shape variances. Either smooth comparison, with or without §3, has quadratic norm at most $10^9$ and Taylor remainder at most $3\cdot10^{11}\delta^3$. Indeed the analytic disk of radius $.01$ from 51 §4 has shape operator norms below 3 and the added term has modulus below 500, so the same coefficient argument works. The projected increments are within $2\|\mathcal A R\|$. By the bilinear norm the loss in moving to the projected quadratic $Q_0$ is thus at most $4\cdot10^9\delta\|\mathcal A R\|$. As in 51 the independent-cloud diagonal replacement costs at most $10^4 V_c$. Therefore
$$
 EQ_0\le\Delta_c+10^{-10}Z_c\le(1+10^{-6})\Delta_c .
$$
For the first bound use $E\delta\|\mathcal A R\|\le10^5(D_* ES+\sqrt{D_*} H)$, the cubic bounds and nonnegative unspent contact surplus.

For each vertex the actual $(u,v,\sqrt{(p^2+n^2)/2})$ differs from the corresponding projected first-order quantities (one radial entry $b_i$, the other zero, and $2|X_i B_{\parallel i}|$) by at most $100\delta^2+4\|\mathcal A R\|$ in Euclidean norm. To see this, the spectral tuple map is contractive in normalized Hilbert–Schmidt norm by ordered eigenvalue comparison and the orthogonal mean and difference coordinates. Taking a norm for the split and the two positive parts for the radius does not increase distances. Apply the projection error first. For the projected increment H at one site remove its off-block part to first order by conjugation with $\exp D$, where $D_{+-}=H_{+-}/(2\sqrt a)$, $D_{-+}=-D_{+-}^*$ and diagonal blocks vanish. Then $\|D\|_{\rm op}\le\delta$. The commutator with the base cancels the off-block part, the commutator with H costs at most $2\delta^2$ in normalized norm, and the second derivative on this unitary path is bounded by $4\delta^2(|X_i|+\delta)$. The block-diagonal spectral parameters are exactly those computed in §2.

Accordingly each of the three actual cloud statistics
$$
 \sqrt{519/280}\ E_c\rho,\qquad
 (\sqrt{20T_W}\ E_c u,\sqrt{20T_D}\ E_c v),\qquad
 10\sqrt{T_W+.08}\ E_c[u\,1_j]\quad(\text{W only})
$$
has squared norm at most $(1+4\cdot10^{-6})\Delta_c$. Here $1_j$ selects the designated cloud. Indeed the projected uniform-label counterpart before averaging over tuples has squared norm at most $Q_0$ by §§2–3 and Jensen. Replacing the projected entries by actual entries and the uniform weights by the actual ones costs at most $10^4(\delta^2+\|\mathcal A R\|)$ in norm for each tuple. The weight error uses $\sum|w_i|\le4\delta$ and each unscaled spectral change is at most $\delta$. Thus the squared norm of the error in the expectation is at most $10^{-20}Z_c$. Apply $(x+y)^2\le(1+10^{-6})x^2+(1+10^6)y^2$. All the relative losses here tend to zero as the uniform tuple bound tends to zero, by the displayed estimates and taking the adjustable square-completion parameter to zero sufficiently slowly.

For (1), if $L-c>10^{-510}$, then $(E\rho)^2\le h_0^2(1+E|X|^2)$ by Cauchy with the clipped mark and $\rho^2\le |X|^2$. This suffices by $E|X|^2\le\sqrt{800L/7}$ from 72. Otherwise 51 §§5–7 produce one of the two cloud configurations above, with excluded mass $f\le16\cdot10^{-130}$ and outside moment $T_o=\int_{\rm out}(1+|X|^2)d\mu$. Their insertion calculation before weakening the cloud price gives
$$
 L-c\ge(1-f)^2\Delta_c+10^{-117}T_o .
$$
In each of the first two statistics the outside part has squared norm at most $100f T_o$ by Cauchy. The same square completion absorbs this loss and gives (1). The first conclusion weakens $(519/280)/(1+10^{-5})$ to 1.85.

## 5. Conditional optimization and sharpness

Fix any row of the table in §1. For each h the compact marked set avoids the two model spectra, so the mass-coercivity argument of 222 §1 applies unchanged, even when the marked set intersects the bank. A minimizing measure $\lambda$ exists. Write $a_0=\int t^2d\lambda$, $\mu=t^2\lambda/a_0$ pushed to trace-four shapes. Then $I(\lambda)=a_0^2(L-c)$ and $a_0\ge1/4$. By variation the compact excess potential is zero on the free support, and equals $F_h$ on every used marked site (also for a fixed singleton by integrating). The trace-four excess potential at a support point z is obtained by dividing by $t_z^2 a_0$.

The trials below give $F_h\le6h^2$. Thus all active trace-four rows have excess at most $96h^2$. By 51 §§5–7 the entire support lies in the large balls of the cloud decomposition, since any outside point would see at least $(1-f)(c+10^{-117})>c+96h^2$ from the clouds alone. The presence of the marked spectrum selects W for the lower radius and D for the higher one by eigenvalue comparison. For the single shape use the designated W cloud j containing it. The appropriate mean radial leakage is at least $h/[(1+R_h^2)a_0]$ from the marked mass alone. Section 4 therefore gives for the three rows respectively
$$
 \frac{F_h}{h^2}\ge
 \frac{100(T_W+.08),\quad20T_W,\quad20T_D}
 {(1+4\cdot10^{-6})(1+R_h^2)^2},
$$
where one numerator is used in each case.

As $h\downarrow0$, the compact trace-four laws on this fixed bank approach the corresponding orbit by 51 (1). Along any convergent subsequence the support also approaches that model support uniformly. Indeed an active point remaining away would have a limit with zero excess against the limiting model by joint continuity and the row bound, contradicting 34. In the cloud decomposition one may then label by this limiting model and align conditional means as in 51. The weights converge to uniform and tuple sizes tend uniformly to zero. The relative error of §4 therefore vanishes.

For an upper trial let b be respectively $e_1,\ (1,1,1,1,1)/\sqrt5,\ e_1$. Apply the boost of 188 with small $s>0$, and use the weight velocity of 17,
$$
 z_i=\sqrt q\sqrt{1+s^2}+s b\cdot v_i,\quad
 v_i'=v_i+\big(\sqrt q\,s+(\sqrt{1+s^2}-1)b\cdot v_i\big)b,\quad
 p_i=\frac1N-\frac{(4\cdot.14q+16/N)\sqrt q}{8a}(b\cdot v_i)s.
$$
Here $z_i$ denotes the Lorentz time and $R_i'=\sqrt{1+z_i^2}$. Mark the sites with decreasing radii for W and increasing radii for D. The marked sites have the same radius in each trial. Their counts are 1, 5, 8. The other sites move into the original band. The three positive slopes of h as a function of s are $1,1/\sqrt5,\sqrt{30}/10$. These curves realize the exact marked radii for every stated h.

In fact the weighted trace-four excess has second coefficients $561/1250,\ 461/1250,\ 2027/6250$ in s. The pair formula is
$$
 C_{ij}=.14 z_i^2 z_j^2+
 [(1+v_i'\cdot v_j')^2-z_i^2 z_j^2]_+ .
$$
All edges stay exactly closed by preservation of the Lorentz products. On a W opposite pair along axis j the unclipped hinge equals $4(2b_j^2-1)s^2$. All D off-diagonal nonedges stay strictly inactive. Summing gives the coefficients in [check.py](check.py). To get compact masses multiply $p_i$ by $2+z_i^2$ and divide all by $m=\sum_{\rm marked}p_i(2+z_i^2)$, whose constant term is $3/10,3/2,7/4$. Divide the trace-four excess by $m^2$ and by $h^2$ to obtain precisely the three limiting values of §1.

For explicit remainders on $|s|=.01$, use the fixed real branches of the hinges as analytic polynomials in the boosted variables. Here $|z_i|<1.5$, $|p_i|<.11$, $|z_i-\sqrt q|<.03$ and $1+z_i^2$ stays away from zero. The analytic h (signed radius change) has modulus below 5, m below 10 and the excess below 100, by the displayed formulas with diagonal hinge $4(1+z_i^2)$. Thus for $0\le s\le 6h_0$ the errors after the stated leading terms are at most $10^5s^2,2000s,2\cdot10^8s^3$ respectively by Cauchy's estimate. At $s=6h$ the displacement exceeds h by the slope bound. Use continuity to select a parameter in $(0,6h]$. The three leading terms have slope at least $1/3$, mass at least $.3$, and second coefficient above $.3$, so these errors give relative errors below $10^{-500}$ on the resulting trial ratios. This completes the bounds.

## 6. Controls

[replay.py](replay.py) independently inverts the displacement formula at $h=h_0$ and uses 5,500-bit Arb enclosures of the actual Lorentz products. [Leak.lean](Leak.lean) checks six scalar implications. The contact, compactness and transfer arguments are written proofs. [Angular.obl](Angular.obl) and [native.py](native.py) reuse the 112 productions of the [native encoder](../../matrix30/graph/Encoder.obl). The positive set in the sharp angular quartic is the five labels of bit weight four under $\sigma_j=(-1)^{b_j}$. The eight-site boost facet is the first bit zero. They intersect in one label. All twelve judgments are reversed individually. Neither the supplied spectral data nor the iid choices are generated by these membership comparisons. Run bash verify.sh with the release environment. The finite trials require $N^2$ pair evaluations each and are independent of the number of sites allowed in the free response.

## 7. Full sharp dependence on the number of available marked sites

Now cap the **marked** support by k, keeping the entire free bank. Write $F_{h,k}^\pm$ for the two minima over such laws on the high and low radial faces, with plus denoting high. Then
$$
 \lim_{h\downarrow0}\frac{F_{h,k}^-}{h^2}
 =\begin{cases}374/75& k=1,\\100T_W/(9\min(k,5))& k\ge2,\end{cases}
 \qquad
 \lim_{h\downarrow0}\frac{F_{h,k}^+}{h^2}=
 \frac{16^2\cdot 5T_D}{(7/2)^2 J_k},
$$
where $J_k=5,12,21,32,45,45,49,64$ for k from one through eight and 64 thereafter. See [limits.csv](limits.csv). These are sharp asymptotic coefficients. The fixed-h relative error statement in §1 only uses its three specified rows.

**Lower bound.** The $O(h^2)$ trials below let us repeat §5 for each fixed k. Restricting the number of marked atoms leaves the row identity on active sites intact by variation of their positive weights. In §4 take a shrinking tuple bound along a subsequence. Now $H\le Z_c=O(h^2/a_0^2)$. The probability of a marked draw is $1/[(1+R_h^2)a_0]$. Every marked draw has displacement at least h from the aligned base, by the ordered spectra. Its contribution to H is therefore at least $h^2/[(1+R_h^2)a_0]$. Thus $a_0$ stays bounded. Pass to a subsequence with $a_0\to A>0$ and converging marked mass fractions per label. Let S consist of the m labels with positive limiting marked mass. Their total shape probability shows $1/[(1+a)A]\le m/N$, and $1\le m\le k$.

In each cloud the signed radial increment divided by h converges in mean square to $\ell_i(D)$ after taking a subsequence with $Ed/h\to D$. Indeed $\ell_i$ is linear, the projected comparison error has squared expectation $o(Z_c)$ by §4 with shrinking tuple bound (the same argument applies to the signed R coordinate), and $V_c=o(Z_c)$ bounds the total conditional variance by spectral contraction. Equivalently the variance of the tuple projection divided by h tends to zero since projection and extraction of d are fixed linear maps. Boundedness of $Ed/h$ follows from H. Every label in S therefore has $\ell_i(D)=-1$ for W or $+1$ for D, since a fraction bounded away from zero there is marked. The projected energy gives
$$
 \liminf I/h^2\ge T A^2 |D|^2\ \ge\
 \frac{N^2 T}{(1+a)^2}\frac{|D|^2}{m^2} .
$$
Take subsequences realizing the lower limit. For W the m marked labels lie on distinct axes, $m\le5$, and $|D|^2\ge m$. For $k=1$ use the stronger opposite contribution of §3.

For D the m sign strings in S satisfy $\sigma\cdot D=\sqrt5$. Hence
$$
 m^2/|D|^2\le |\sum_{S}\sigma|^2/5 .
$$
Across all m-element subsets the integer maximum on the right before division by five is $5,12,21,32,45,44,53,64$ for m through eight. Larger entries follow by complementation. [sizes.py](sizes.py) checks every subset by coordinate addition. The only unresolved upper bound is the apparent 53 at seven. All 80 seven-subsets giving more than 49 contain a pair differing on four coordinates. Their sum has length 2 and dot product $2\sqrt5$ with D. Consequently $|D|^2\ge5$ and the numerator 53 drops to **49**. Treating all marked probabilities as a scalar support constraint would miss this simultaneous radial equality.

**Attainment.** For W use §5 with b the normalized sum of the first $\min(k,5)$ coordinate vectors. For at least two axes all opposite hinges are inactive, including the threshold at two, since $2b_i^2\le1$. For D at $k\le6$ use the first $m=\min(k,5)$ sign vectors with one plus and four minuses, and take b parallel to their sum. Each has the same projection and their sum has squared norm $m^2+4m$. At $k\ge7$ use $\min(k,8)$ members of a coordinate facet and b that coordinate axis. For k seven the eighth high point is carried by the free bank. In each case mark just the specified sites. The chosen projections are equal and extremal and other displacements remain admitted for small h. The derivative of the radius is $\sqrt q$ times the projection onto b of the unit direction. The weight choice of §5 cancels the weight square of 17, and the Lorentz deformation keeps every edge at exact contact. Thus the energy coefficient in s is $qT$ when no opposite hinge reopens, by the projected quadratic of 17 with translation $\sqrt q\,b$ (the first-order displacement of every point). Dividing by the squared radius slope and by $[(1+a)m/N]^2$ gives precisely the asserted values. The single-axis exception was evaluated in §5.
