# Which way does a pencil of rays focus?

Two optical histories can agree at every time on the unprepared area, both diagonal shears, and the determinant of the Obelisk pairing matrix. At the first zero of any prepared area, the two cross-shear readings are $(2d,0)$ in one history and $(0,2d)$ in the other, with $d>0$. **One calibrated cross-shear reading separates them.** The determinant fixes the size of the missing contrast at the boundary. Its sign requires an orientation reference.

## Which assumptions give the cone?

Use the [two screen shears](../../gravity-recovery/screens.md#L9-L20) $E_1=\operatorname{diag}(1,-1)$ and $E_2=\begin{pmatrix}0&1\\1&0\end{pmatrix}$. Put $B_\phi=b(E_1\cos\phi+E_2\sin\phi)$. The shear amplitude $b$ is fixed. Its principal axis turns by $\phi/2$.

Take **any** real two-by-two matrices $X,Y$ at one instant. Expand the signed area using $\det B_\phi=-b^2$ and $Z=\operatorname{adj}(X)Y$.

$$
\begin{aligned}
D(\phi)&=\det(X+YB_\phi)=a+x\cos\phi+y\sin\phi,\\
a&=\det X-b^2\det Y,\quad
x=b(Z_{11}-Z_{22}),\quad y=b(Z_{12}+Z_{21}).
\end{aligned}
$$

No propagation law or inverse of $X$ enters. Conversely, at $b=1$, choose
$X=\begin{pmatrix}a&0\\0&1\end{pmatrix}$ and $Y=\begin{pmatrix}x&y\\0&0\end{pmatrix}$.
This realizes every first harmonic. The statement concerns one instant. A common time evolution puts additional constraints on the matrices.

Write $(F,B,L,R)$ for $D$ at $0,\pi,\pi/2,-\pi/2$, respectively. With the project's [pairing operator](../../chatgpt-intake/ObeliskV6/Analysis/Substrate/PairingSpace.lean#L44-L47) the [turn identity](../../fusion-turn/Turn.lean#L48-L61) now reads

$$
4FB-(L-R)^2=4\det\begin{pmatrix}a+x&y\\y&a-x\end{pmatrix}.
$$

This equality always holds for the signed areas. Nonnegativity at **every** angle is equivalent to $a\ge0$ and $\det M=a^2-x^2-y^2\ge0$ for the displayed matrix $M$. The minimum is $a-\sqrt{x^2+y^2}$. Within this cone, $\det M=0$ precisely when some angle gives zero, including the all-zero case. Replacing signed areas by absolute values across a sign change can introduce higher harmonics. For example, $D=\sin\phi$ has $|D|=0$ at both diagonal settings and $|D|=1$ at both cross settings. Those four unsigned values already violate $F+B=L+R$.

If $A=\det X>0$ and $S=X^{-1}Y=sI+uE_1+vE_2$ is symmetric as in the [Jacobi histories](../../gravity-recovery/screens.md#L59-L73), then $(a,x,y)=A(1-b^2\det S,2bu,2bv)$. For the eigenvalues $\lambda_\pm=s\pm\sqrt{u^2+v^2}$ this gives

$$\det M=A^2(1-b^2\lambda_+^2)(1-b^2\lambda_-^2).$$

## Two histories that force an orientation question

Assume the [screen equation and initial data](../../gravity-recovery/screens.md#L9-L13) $J''=-KJ$, $J(0)=I$, $J'(0)=B_\phi$. Fix the same screen basis in both histories. Use dimensionless time, $b=1$, and $K_\sigma=\sigma E_2$ for $\sigma=\pm1$.

Let $C=\cos t$, $H=\cosh t$, $P=\sin t$, $Q=\sinh t$. The projections $U_\pm=(I\pm\sigma E_2)/2$ have eigenvalues of $K_\sigma$ equal to $\pm1$ on their respective ranges. The functions

$$
X=CU_++HU_-,\qquad Y=PU_++QU_-,\qquad J=X+YB_\phi
$$

solve the stated equation and initial conditions by differentiation. Substitution gives the complete histories

$$
\det X=CH,\qquad D_\sigma(\phi)=CH-PQ+\sigma(PH-CQ)\sin\phi .
$$

Both signs give $F=B=CH-PQ$ and the same $\det M$. For $\sigma=+1$, the cross readings are $L=e^{-t}(C+P)$ and $R=e^t(C-P)$. For $\sigma=-1$ the two exchange. For $0\le t<\pi/4$ both are positive and bracket every angular reading. At $t=\pi/4$ one first vanishes. With $d=e^{-\pi/4}/\sqrt{2}\approx0.322397$ the two cases are

| $\sigma$ | $F$ | $B$ | $L$ | $R$ | $\det M$ |
|---|---:|---:|---:|---:|---:|
| $+1$ | $d$ | $d$ | $2d$ | $0$ | $0$ |
| $-1$ | $d$ | $d$ | $0$ | $2d$ | $0$ |

Dividing by $d$ gives precisely the [two recoupled channel readings](../../fusion-turn/Turn.lean#L79-L87). Even exact knowledge of the entire common history leaves a worst-case absolute error $d$ for predicting $L$ at that instant. The midpoint attains it. One additional sign resolves it within this pair, matching the [delayed question](../../cell-and-milieu/CELL.md#L100-L114). Rotating both the tide and the apparatus together changes no relative observation. The separation requires keeping the apparatus calibration fixed while changing the tide.

## Verification and scope

[ShearTurn.lean](ShearTurn.lean) checks the determinant expansion, converse, cone criterion, factorization, and the two algebraic histories with free mode amplitudes, including their values when $P=C$. The differential solution, trigonometric substitution and first-zero timing are analytic arguments above. The optical equation is an input. The calculation supplies no derivation of field dynamics from cells or of a physical identification with fusion.

[Verification log](verification.log) records the Lean version, checkout, source digest and axioms. Reproduce from the workspace root using the existing build in `chatgpt-intake`.

~~~sh
cd chatgpt-intake
export LEAN_PATH=$(printf '%s:' .lake/build/lib/lean .lake/packages/*/.lake/build/lib/lean)
lean -j2 -DwarningAsError=true ../invariant-reduction/optics/ShearTurn.lean
~~~

