# A quantitative cost for hiding a binary predecessor

For the [Bloch experiment](Bloch.md) the sequential rate obeys
$$
 \boxed{1.270426537008 < R < 1.270619955522}.
$$
The upper certificate is [here](Coherent.md). The lower proof compresses an arbitrary environment to a fixed list of output matrices and uses both orders of multiplication by the same-letter sign. The whole experiment has one terminal output. A simultaneous list of different requested observables would require separate justification.

## A Hessian estimate

Use $M_z,N_z,K,H_z$ and the resolvent functional $g_s$ of [Rigidity](Rigidity.md). Until specified, write $m_z,B$ for **actual** reduced states and their mean. These are uniformly positive definite for sufficiently small tolerance. Work in nats. Let
$$
 \mathcal E(m)=\sum_z \mathrm{Tr}(m_z\ln m_z)-4\mathrm{Tr}(B\ln B),\quad
 \mathcal G=\mathrm{diag}_z D\ln(m_z)-\tfrac{\mathbf1\mathbf1^T}{4}\otimes D\ln(B).
$$
Here $D\ln$ acts on matrices with Hilbert–Schmidt inner product. The Hessian $\mathcal G$ is positive semidefinite by joint convexity of relative entropy, including for unnormalized tuples. The extension from Hermitian to complex matrices follows by splitting into Hermitian and skew-Hermitian parts.

Take any self-adjoint environment observables $J_r$ with $\sum J_r^2\le cI$, $c>0$. Define
$$
 T_{z,r}=\mathrm{Tr}_E[(I\otimes J_r)M_z],\quad \bar T_r=\tfrac14\sum_z T_{z,r}.
$$
Then
$$
 \mathcal E(M)-\mathcal E(m)\ \ge\ \frac1{2c}\sum_r\langle T_{\cdot,r},\mathcal G T_{\cdot,r}\rangle . \tag{1}
$$

Indeed solve $BX+sXm_z=m_z$ and perturb its lift to the full space by $\Delta=\sum_r D_r\otimes J_r$, separately at each $z,s$. The linear gain in the variational objective is
$$
 2\Re\sum_r\mathrm{Tr}(D_r^*Y_r),\qquad
 Y_r=(I-sX)T_{z,r}-\bar T_r X.
$$
The quadratic loss is bounded above by $c\sum_r\langle D_r,\mathcal A D_r\rangle$, where $\mathcal A D=B D+sD m_z$. In fact $\Delta^*\Delta\le c\sum D_r^*D_r\otimes I$ by factoring out the row of $J_r$, and applying this to the adjoint gives the other order. Optimize in each $D_r$. This gives $c^{-1}\sum_r\langle Y_r,\mathcal A^{-1}Y_r\rangle$ as a lower bound on the full-minus-reduced integrand.

For one $r$, vary the small tuple by $uT_{\cdot,r}$. Completing the square about the old optimizer shows the exact nonlinear remainder of each $g_s$ after removing the affine part is $u^2\langle Y_r,\mathcal A(u)^{-1}Y_r\rangle$, with $\mathcal A(u)$ using the perturbed matrices. In the integral for general positive matrices subtract $\mathrm{Tr}(m_z)/(1+s)$, also affine. Take the symmetric second difference. Uniformly for small $u$, $\|\mathcal A(u)^{-1}\|=O((1+s)^{-1})$, and $X,I-sX=O((1+s)^{-1})$ by the equation $I-sX=BXm_z^{-1}$. Thus the divided remainder is dominated by a constant times $(1+s)^{-3}$. Integrating and summing gives half the Hessian quadratic for each $r$. This proves (1).

## Compression and linear constraints

Use just $H=H_{++}$. Write $H=\sum_r F_r\otimes J_r$ in an orthonormal Hermitian output basis. The $J_r$ are self-adjoint and $\sum J_r^2=\mathrm{Tr}_{\rm out} H^2\le4I$. Also
$\|T_{z,r}\|_2^2\le\|T_{z,r}\|_1^2\le\mathrm{Tr}[(I\otimes J_r^2)M_z]$
by trace duality and Cauchy–Schwarz with state $M_z$. Thus all sixteen directions together have bounded squared norm, at most 16 summed over the four signs.

Change coefficient basis unitarily to the matrix units. The sum of quadratics is invariant. Now $T_{z,ab}=\mathrm{Tr}_E[(I\otimes H_{ab})M_z]$ can be complex. Replace the small Hessian by its target value $G_*$ with uniform $o(1)$ error by continuity and the norm bound. It is real, so we may discard the imaginary parts. Stack the real parts into columns $x_{ab}$, signs in order $--,-+,+-,++$, row-major within a sign. From $HM_{++}=M_{++}H=N_{++}$, at the final sign and writing $x_{ab}[i,j]$ for its entries there,
$$
 \sum_b x_{ab}[b,j]=d_{++}[a,j]+o(1),\qquad
 \sum_a x_{ab}[i,a]=d_{++}[i,b]+o(1).
$$
All $o(1)$ terms vanish as the tolerance goes to zero independently of dimension. The uniform prior costs one bit plus $\mathcal E(M)/(4\ln 2)$. With $c=4$, (1) therefore adds at least $\sum x_{ab}^T G_* x_{ab}/(32\ln 2)$ to the limiting averaged lower bound, up to vanishing errors.

## Rational dual certificate

[Checker](curvature.py) · [receipt](../logs/curvature.txt). Run `python3 -B capacity/curvature.py` with assertions enabled. For $\rho=B,m_{++}$ the checker proves $I/25<\rho<I$. In row-major coordinates use
$$
 D\ln(\rho)=\sum_{n\ge0}\frac{\sum_{u+v=n}(I-\rho)^u\otimes(I-\rho)^v}{n+1}.
$$
This is the differentiated log series for real symmetric $\rho$. Through degree 800 round each entry of each summand down to multiples of $10^{-19}$. Total operator error is at most $25(24/25)^{801}+16\cdot801\cdot10^{-19}<e=10^{-12}$. The other signs are permutations. The two Hessian terms together have error at most $2e$. Add $3e I$ to this approximation to get $G_*+eI\le G\le G_*+5eI$.

Use the rational multiplier $R_0$ printed in the checker as R on the first constraints and $R_0^T$ on the second. The corresponding coefficient columns $\ell_{ab}$ vanish outside the final sign and there equal
$\mathbf1_{i=b}R_0[a,j]+\mathbf1_{j=a}R_0^T[i,b]$.
Complete the square with $G$ on each column. Using the looser norm bound 64 gives
$$
 \sum x_{ab}^T G_* x_{ab}\ge
 2\langle R_0+R_0^T,d_{++}\rangle-\sum\ell_{ab}^T G^{-1}\ell_{ab}-64\cdot5e-o(1).
$$
The checker verifies the entire linear solve over the rationals. After conversion this gives more than $0.000004444788$ bits above $L$. No bound on dilation dimension, common predecessor measurement or regularization in time enters this converse. The relaxation retains only necessary constraints and need not be tight.
