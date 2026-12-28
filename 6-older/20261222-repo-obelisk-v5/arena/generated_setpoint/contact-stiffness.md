# One empty-pad return identifies a uniform contact stiffness

Consider the lossless scalar wave in homogeneous three-dimensional space with a conical lateral interface Γ. The interior and exterior traces may differ on Γ and must agree across the base. The stiffness operator has energy form given by bulk Dirichlet energy plus $\kappa\int_\Gamma |[u]|^2\,dS$, where $[u]$ is the trace jump and $\kappa$ is one spatially uniform nonnegative constant. The limit $\kappa=\infty$ imposes continuity. The exterior pad uses a known positive finite mask. Material, geometry, clock and absolute gain are inputs.

For this **one unknown, spatially uniform** spring strength, one additional observation in the empty fixture is enough in the exact model. Use the positive finite tent at $7/12$ as both the exterior monopole source and the receiver. The source and receiver have the same spatial weight up to a known normalization. Record the signed self response, weight it by $e^{-t}$ and integrate in time. Divide by the known Laplace transform of the emitted pulse at $s=1$ (assumed positive) and correct the known gain and mask normalization. Call the result $Y(\kappa)$. This requires collocated transmit/receive access at one surface pad.

Let $F$ be that exterior trace functional and let $u_\kappa$ solve $(A_\kappa+1)u_\kappa=F$ weakly on the fixed finite-contact form domain. Then

$$Y(\kappa)=F(u_\kappa),\qquad
Y'(\kappa)=-\int_\Gamma |[u_\kappa]|^2\,dS.$$

Indeed, differentiating the coercive form equation and testing against $u_\kappa$ gives this identity by reciprocity. The trace form is bounded on the fixed space, so the resolvent identity justifies the derivative for finite $\kappa$, with the right derivative at zero.

The derivative is **strictly** negative. If the jump vanished everywhere, the base traces would also agree, and glued tests would give the whole-space screened monopole potential with kernel $e^{-|X-y|}/(4\pi|X-y|)$. But testing the finite-contact problem on the interior at a remote smooth lateral patch would require zero normal derivative there. Choose the patch across azimuth from the entire source. At its points $X$, the outward cone normal satisfies $n_X\cdot(X-y)=r_y(1-\cos(\theta_X-\theta_y))/\sqrt2>0$ on the sending pad. The kernel is strictly decreasing in distance, giving a strictly negative normal derivative after integration against the positive mask. This contradiction does not involve a singular self evaluation. The finite-area self integral is well-defined.

For the transparent limit, the uniform energy bound gives weakly compact bulk fields and $\kappa\|[u_\kappa]\|^2_{L^2(\Gamma)}\le C$. Every weak limit therefore has a continuous trace and solves the unique glued equation when tested with continuous-trace functions. The bounded functional $F$ then gives $Y(\kappa)\to Y(\infty)$. Together with strict monotonicity this identifies $\kappa$ on $[0,\infty]$ from one **absolute**, all-time, empty-fixture response. A value outside the predicted range rejects the calibrated family already in the empty trial. A finite record with noise must carry a bound on its missing tail and instrument error through the inverse, producing a set of compatible strengths. The proof supplies no uniform resolution near perfect transmission. Unknown source gain, a different bulk or spatially varying contact would introduce additional unknowns.

For a planned finite calibration, one can bound the missing tail uniformly in $\kappa$. Take $C$ bounding the norm of $F$ dual to the energy norm $(a_\kappa+\|\cdot\|^2)^{1/2}$, for instance the trace bound at $\kappa=0$. For a smooth pulse $g$ and record ending at $L$ after the pulse, the missing contribution to $Y$ has absolute value at most

$$2 C^2 e^{-L}\big[(L+1)\|g\|_1+\|g'\|_1\big]/\widehat g(1).$$

To see this, apply the spectral theorem to the wave driven by $g F$, writing the solution as a multiplier on $(A_\kappa+1)^{-1}F$. After the pulse the multiplier at spectral value $\lambda$ is $(1+\lambda)\int g(\tau)\sin(\sqrt\lambda(t-\tau))/\sqrt\lambda\,d\tau$. For $\lambda\le1$ its absolute value is at most $2t\|g\|_1$. For $\lambda\ge1$ one integration by parts bounds it by $2\|g'\|_1$. The trace duality bound followed by integration against $e^{-t}$ gives the displayed error. The apparatus still needs an absolute calibration and a bound on $C$.

## Numerical calibration record

A blinded synthetic calibration predicted held-out values on each of its own two meshes. Across meshes the corresponding forecasts missed by 34–67%, and the simulated empty return was smaller than the continuum lower bound by a factor of 25.8. This is a non-converged simulation of the calibration procedure. [Archived model, protocol and results](https://github.com/WILLxORxBILLY/obelisk-v5/blob/2a95dc8aa113ebda5feb857446d6c5738ef12bea/arena/generated_setpoint/blind_contact/README.md)
