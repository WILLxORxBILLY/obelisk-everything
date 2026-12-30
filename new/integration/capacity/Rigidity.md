# A dimension-independent strict converse

For the [two-qubit example](Bloch.md) the closed sequential rate is **strictly greater** than $L=1+S(B)-S(m_{++})$. This rules out approaching the averaged-state answer with successively larger one-step quantum memories. The numerical separation proved below is deliberately conservative.

## A necessary equality condition

Use any admissible states $\tau_{iz}$ in the [one-step theorem](HiddenQuantum.md). Dilate their **common** decoder to an isometry into output space times environment. Retain the same notation for the dilated states. Let
$$
 M_z=(\tau_{0z}+\tau_{1z})/2,\quad
 N_z=(\tau_{0z}-\tau_{1z})/2,\quad K=\tfrac14\sum_z M_z .
$$
Same-letter orthogonality gives a self-adjoint contraction $H_z$ with $H_z M_z=M_z H_z=N_z$. The environment is arbitrary. Partial traces of $M_z,N_z,K$ approach $m_z,d_z=(\sigma_{0z}-\sigma_{1z})/2,B$ as the tolerance goes to zero. The uniform input Holevo information is exactly $1+\frac14\sum_z D(M_z\|K)$ in bits.

For fixed $t>0$ solve the small Sylvester equations
$$
 B X_z+t X_z m_z=m_z,\qquad G_z=I-tX_z,\qquad F_z=X_z G_z^*.
$$
Lift small matrices by tensoring with identity. If all $G_z$ are invertible and the linear system $V F_z=F_z^* V$ for all $z$ has complex solution space $\mathbb C B$, then attaining the lower bound even in the limit requires
$$
 [m_z,d_z]=0\quad\text{for every }z.
$$
This condition comes from reversibility with the **same** letter. No origin measurement common to different letters was assumed.

## Proof and explicit margin

Here use natural logs for relative entropy until conversion at the end. For states $M,K$ with $\mathrm{supp}(M)\subseteq\mathrm{supp}(K)$ set
$$
 g_s(M,K)=\sup_X\{2\Re\operatorname{Tr}(M X)-\operatorname{Tr}(X^*K X)-s\operatorname{Tr}(M X^*X)\}.
$$
The identity
$$
 D_{\rm nat}(M\|K)=\int_0^\infty [g_s(M,K)-(1+s)^{-1}]\,ds
$$
follows by using the row eigenbasis of $K$ and column eigenbasis of $M$. For eigenvalues $k,m$ the optimized term is $m^2/(k+sm)$ times the squared basis overlap. Zero numerator terms contribute zero. Integrating after distributing the subtraction with weights $m$ times those overlaps gives the scalar logarithm identity.

At the small optimizer for the **actual** reduced pair, lift $X$ by identity. The resulting functional equals the reduced optimum. Vary it by a scalar multiple of the polar factor of $Y=M-KX-sXM$. The linear gain is twice the scalar times $\|Y\|_1$, and the quadratic cost is at most $1+s$ times its square since the polar factor is contractive. Thus the full-minus-reduced integrand is nonnegative and at least $\|Y\|_1^2/(1+s)$. In finite output dimension the actual small optimizers converge uniformly on compact positive intervals to $X_z(s)$ from the target equations, since $B$ is faithful. The corresponding trace-norm residuals change by $o(1)$, independent of environment size.

Evaluate now at $t=1/3$ with the **target** small matrices. Put $Y_z=G_zM_z-KX_z$ and $u=\sum_z\|Y_z\|_1$. Then
$$
 KF_z-F_z^*K=G_zY_z^*-Y_zG_z^*.
$$
The [rational check](obstruction.py) verifies the following facts by exact matrix operations.

* The sums of absolute entries of $X_z,G_z,G_z^{-1}$ are below $5,5,8$ respectively.
* Stack the four maps $V\mapsto VF_z-F_z^*V$ using row-major vectorization. The stack annihilates $B$. Appending the trace functional gives a left-invertible matrix $A$. The checker constructs $(A^\top A)^{-1}A^\top$, verifies its product with $A$ is identity, and bounds each absolute column sum for the residual columns by 20. This proves rank 15 before appending the trace. All coefficients here are real rational.

Let $\omega=\operatorname{Tr}_{\rm out}K$. Apply the left inverse to the environment-valued blocks of $K-B\otimes\omega$. Its trace row vanishes. The sum of the trace norms of the 16 blocks of any matrix is at most four times its trace norm, by a singular value decomposition and Cauchy–Schwarz on each pair of singular vectors. The trace norm of the assembled matrix is at most the block sum. Consequently
$$
 \|K-B\otimes\omega\|_1\le20\cdot4\cdot10\,u=800u,\qquad
 \|M_z-m_z\otimes\omega\|_1\le8(1+5\cdot800)u .
$$
The second estimate uses $B X_z=G_z m_z$. These estimates have no hidden environmental dimension factor.

Contract $H_z$ against $\omega$ to get the output operator $T_z=\operatorname{Tr}_{E}[H_z(I\otimes\omega)]$. Both $T_z m_z$ and $m_z T_z$ are within $\|M_z-m_z\otimes\omega\|_1+o(1)$ of $d_z$ in trace norm by the two identities for $N_z$. In particular
$$
 \|[m_z,d_z]\|_1\le 2\|m_z\|_\infty\,\|M_z-m_z\otimes\omega\|_1+o(1).
$$
Indeed insert $m_z T_z m_z$ between the two products. For $z=++$ entry $(0,1)$ in zero-based order is $23/1250$. Hence $u>10^{-7}$ for sufficiently small output error. The same argument with finite constants gives the general necessary condition above at any parameter satisfying the two rank hypotheses.

At least one residual therefore exceeds $2.5\cdot10^{-8}$. On $[1/3,1/2]$ the Hilbert–Schmidt norm of $X_z(s)$ is at most $1/\lambda_{\min}(B)=6.25$ and that of its derivative at most $6.25^2$, by differentiating the Sylvester equation. Thus the target residual varies by at most $100|s-t|$ in trace norm. On $[t,t+10^{-10}]$ the actual residual for that index is at least $10^{-8}$ for all sufficiently small errors. Integrating, averaging four tuples and converting to bits shows
$$
 \liminf_{\delta\downarrow0}\ \inf_{\tau\ {\rm feasible\ at}\ \delta}
 \chi(\mathrm{uniform},\tau)\ \ge L+10^{-27}.
$$
Here the reduced Holevo term converges to $L-1$ by continuity. The one-step map at zero potential has identical destination rows, so the sequential worst-case rate obeys the same lower bound. The tiny explicit margin certifies strictness. It does not resolve the exact location of the sequential optimum.

[Parallel consequence](Parallel.md) · [Arithmetic receipt](../logs/obstruction.txt). No extrapolation from a fixed auxiliary dimension is used.
