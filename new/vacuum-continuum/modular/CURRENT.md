# The energy current and a five-site converse

Two overlapping count generators give an **exact energy current observable** in the clean hopping implementation. Replacing their coefficients by the two actual reduced-state logarithms changes the observable. For the [v6 seam](SOURCES.md) this change measures something else too. Five sites suffice to test whether the current is concentrated near zero energy. The test is necessary and sufficient for universality of the small-current coefficient at every fixed triple under the hypotheses below.

## 1. Fixed count weights

Write $E_0=E_{\rm hop}>0$ and $H_m=-E_0(c^\dagger_{m-1}c_m+c^\dagger_m c_{m-1})$. With the clean Hamiltonian $\sum H_m$,
$$
j_m=i[H_m,H_{m+1}]/\hbar
=i E_0^2(c^\dagger_{m-1}c_{m+1}-c^\dagger_{m+1}c_{m-1})/\hbar,
\qquad \dot H_m=j_{m-1}-j_m.
$$
This is the physical rate in joules per second. The identities follow from CAR by cancellation of quartic terms. Constants in logarithms can be discarded. For adjacent positive lengths $a,b,c$ in **sites**, let $X=AB,Y=BC$. Take $K_X^0=(\pi/E_0)\sum x_m H_m$ with count weights from [the theorem](THEOREM.md), and likewise for $Y$. Then for **any state**
$$
i\langle[K_X^0,K_Y^0]\rangle
=\frac{\pi^2\hbar}{E_0^2}\sum_{l=0}^{b-1}
(x_{a+l} y_{a+l+1}-x_{a+l+1}y_{a+l})\langle j_{a+l}\rangle,
$$
where $x_{a+l}=(a+l)(b-l)/(a+b)$ and $y_{a+l}=l(b+c-l)/(b+c)$. Only adjacent bonds contribute. The weights are strictly positive since the ratio $y/x$ increases from zero to infinity. Summing the cubic-or-lower polynomial by powers of $l$ gives
$$
W=\frac{b[(a+c)(b^2-1)+3abc]}{3(a+b)(b+c)}.
$$
A one-site overlap reads a single current. Scaling every $E_0$ leaves the dimensionless answer unchanged at fixed state while changing the physical current quadratically. Counts alone do not observe the commutator. It needs a phase-sensitive correlation measurement or an independently realized response experiment.

Use $E_0=\hbar=1$ below. In a homogeneous state with $C_{jk}=G_{j-k}$ the signed current is $J=-2\Im G_2$. For a momentum occupation $p(k)$,
$G_d=\int_{-\pi}^{\pi}e^{ikd}p(k)\,dk/(2\pi)$, so $J=\int(-2\cos k)2\sin k\,p(k)\,dk/(2\pi)$. The equal-length count coefficient is $\pi^2(5b^2-2)/12$. Relative to the v6 small-interval prediction $F=\pi^2 abc(a+b+c)/(3(a+b)(b+c))$, the ratio is $5/3-2/(3b^2)$. Even the large-size coefficients differ.

## 2. The current measure

Take gauge-invariant quasifree states, translation invariant on the measured side. For $0<k<\pi$ set $E=-2\cos k,\ g(E)=p(k)-p(-k)$. Assume $g$ is odd in $E$, and $E g(E)$ has one sign almost everywhere with $J\ne0$. This includes the v6 transmitted Fermi difference $\mathcal T(E)(f_L(E)-f_R(E))$ with even nonnegative transmission and zero chemical potential. Introduce the **derived** current measure
$$
J=\int_{-2}^2 E g(E)\frac{dE}{2\pi},\qquad
d\nu(E)= E g(E)\frac{dE}{2\pi J},\qquad \mu_2=\int E^2\,d\nu.
$$
This is a normalized energy-flow weighting after the physical realization. There is no random choice of a primitive history. Its mean square in physical units is $E_0^2\mu_2$. Exact substitution gives
$$
\frac{\Im G_d}{J}=\int\frac{U_{d-1}(-E/2)}{E}\,d\nu(E)\quad(d>0),
$$
using $\sin(dk)=\sin k\, U_{d-1}(\cos k)$ and $dE=2\sin k\,dk$. For odd $d$ the integral vanishes by symmetry (use the original $g$ at zero). For even $d$ this is an even polynomial, with constant $d\cos(d\pi/2)/4$. In particular
$$
\Im G_2/J=-1/2,\qquad \Im G_4/J=1-\mu_2/2. \tag{8}
$$
Higher fixed moments obey $0\le\mu_{2r}\le4^{r-1}\mu_2$. Thus small $\mu_2$ controls **all fixed-distance** imaginary correlations per unit current.

## 3. Adaptive logarithms and exact inversion

Put $h(D)=\log(I-D)-\log D$ and let $H,G$ be $h(C_X),h(C_Y)$ padded by zero on the full triple. For faithful compressions the actual modular commutator is
$$
M(C)=i\operatorname{tr} C[H,G].
$$
This uses the one-body trace and the covariance convention above. For $(a,b,c)=(1,1,3)$, $H$ acts on sites 0 and 1, $G$ on sites 1 through 4. **Neither logarithm sees $C_{40}$.** With $B=H_{01}G_{14}$ the corner $[H,G]_{04}=B$. Let $C^*$ retain every entry except the imaginary part of that outer pair, where $\Im C^*_{40}=J$ and the conjugate is assigned accordingly. The two compressions are unchanged, hence $M(C^*)$ is algebraically defined even if the full substituted matrix is unphysical. The two trace terms and (8) give exactly
$$
M(C)-M(C^*)=J\,\Re B\,\mu_2. \tag{9}
$$
This is a finite inversion when $\Re B\ne0$. It requires the two shorter covariance blocks, the real outer correlation if needed, and the measured commutator. Computing the commutator from the entire covariance instead is an algebraic consistency check and carries no new data. A direct imaginary fourth-bond measurement gives the same moment more simply via (8). Additive error $\eta$ in the difference with other inputs exact costs at most $\eta/|J\Re B|$ in the inferred moment. The inversion becomes ill-conditioned at vanishing current.

At the sea $P$, $H_{01}=-2\operatorname{artanh}(2/\pi)$. Reflection splits $P_4$ into two blocks. The even block is $I/2+\pi^{-1}\begin{pmatrix}-1/3&1\\1&1\end{pmatrix}$. Staggering exchanges the blocks and negates the logarithm. Hence
$$
G_{14}=-\sum_{\sigma=\pm1}(1-2\sigma/\sqrt{13})
\operatorname{artanh}\!\left(\frac{2(1+\sigma\sqrt{13})}{3\pi}\right)
\in(-0.0270,-0.0269).
$$
The enclosure follows by rational bounds for $\sqrt{13},\pi$ and the odd series with geometric tail in [audit.py](audit.py). Thus $B_0=B(P)>0$ and there is an open neighborhood of invertibility. For totals of at most four sites all imaginary entries are already fixed by $J$ within this class. No lower-order imaginary moment test is possible with the same real part. Holding the even momentum background fixed and varying a small odd component at fixed $J$ realizes different $\mu_2$.

## 4. A necessary and sufficient low-current test

Consider a sequence with the hypotheses of Section 2 and $C\to P$ entrywise on all fixed blocks. Define $W_{jk}'=i(j-k)\cos((j-k)\pi/2)/4$ and $L_{abc}=DM_P[W']$. Then
$$
\boxed{\quad \nu\Rightarrow\delta_0
\ \Longleftrightarrow\quad
 M_{113}/J\to L_{113}
\ \Longleftrightarrow\quad
 M_{abc}/J\to L_{abc}\ \text{for every fixed triple}.\quad}
$$
In fact the discrepancy for 113 is $B_0\mu_2+O(\|C_5-P_5\|)$, and for every fixed triple is $O_{abc}(\mu_2+\|C-P\|)$ on its block.

**Proof.** $M$ is real analytic near the sea compression since both spectra are strictly interior. It vanishes on real symmetric inputs by skew symmetry. In the expansion about the real part, the entire remainder after the linear term at $P$ is bounded by a local Hessian bound times $\|C-P\|\|\Im C\|$. Here $\Im$ denotes entrywise imaginary part. By Section 2 the last norm is $O_{abc}(|J|)$. For 113, $C^*$ has precisely the imaginary tangent $J W'$ after multiplication by $i$, so (9) gives the stated coefficient. For general lengths the difference from that tangent is $O_{abc}(|J|\mu_2)$. Compact support and positivity give $\nu\Rightarrow\delta_0$ iff $\mu_2\to0$. This proves all directions. No estimate uniform in growing block size has been used.

For numerical or symbolic evaluation,
$$
L_{abc}=i\operatorname{tr}\{W'[H,G]+P([Dh_X[W'_X],G]+[H,Dh_Y[W'_Y]])\}
$$
at the sea, with the same padding. In each eigenbasis multiply entries by $(h(p_i)-h(p_j))/(p_i-p_j)$, using $-1/[p_i(1-p_i)]$ on the diagonal. This follows by differentiating the analytic functional calculus, or by differentiating the spectral projections. [seam.csv](seam.csv) separates the two terms divided by $F$. For $8,8,8$ they are about $1.660196$ and $-0.659430$, giving $1.000766$. For $1,1,1$ the ratio is $0.917905$. The near-unit value at eight is a cancellation. For fixed unequal positive temperature ratios sent to zero and fixed nonzero seam hopping, v6 has $\mu_2=O(T_{\max}^2)$ and $\|C-P\|=O_{abc}(T_{\max}^2)$. Indeed rescale $E=T_{\max}u$ in the current integrals. The denominator has nonzero leading coefficient from transmission at zero, and the numerator of order four has an exponentially bounded rescaled integrand. Each occupation change from the step is odd in energy with smooth Fourier weight near zero, so the constant cancels. Band endpoints have integrable Jacobian and exponentially small contribution. The theorem gives an $O_{abc}(T_{\max}^2)$ ratio error at fixed lengths. It leaves the subsequent large-length limit of $L/F$ open.

## 5. Adversaries

* At each small amplitude $s>0$ mix the sea with weight $s$ of a background $p_\pm(E)=1/2\pm g(E)/2$ in the two directions, taking the resulting **occupation** as quasifree. Use odd $g$ supported on two reflected bands strictly away from zero with $E g\ge0$ and $|g|\le1$. The blocks converge to $P$, while $\mu_2$ stays positive. Different bands with matched first flux have identical real correlations, current and all blocks through length four. Equation (9) separates them.
* If signs can cancel, take two positive-side bands $[1/2,1]$ and $[1,3/2]$, with $g$ proportional to $1,-3/13$ there, extended oddly. Their third moments cancel, the first survives. The five-site slope passes with no carrier near zero. A distance-six moment still detects the difference. The positivity premise is doing work.
* A different obstruction holds away from the sea. At $p(k)=1/2+2r\cos k+2s\sin(2k)$ with $2(|r|+|s|)<1/2$, the two-site modular coefficient for 111 is $\log^2((1/2+r)/(1/2-r))$ multiplying $J=-2s$. At $r=0$ the adaptive reading vanishes with nonzero physical current. Flipping $s$ leaves every real correlation and every rank count unchanged.

The CAR realization, state family, energy scale and phase readout are substantive inputs. The theorem does not derive their laboratory availability from comparisons.
