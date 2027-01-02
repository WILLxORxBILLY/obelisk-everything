+# Obelisk: making closed-loop trace visible through gap response
+
+Date: 2026-11-14
+
+Reference: [CANONICAL_INVARIANTS.md](/Users/will/Developer/OBELISK_INVENTOR_BRIEF/CANONICAL_INVARIANTS.md).
+
+## The proposed relationship
+
+A closed excursion can return the configuration exactly to its starting point while changing trace. The excursion then has zero endpoint reading, whenever that reading is defined. A subsequent, identical probe can turn the difference in trace into a difference in gap.
+
+For a smooth class of trace-transport realizations, the leading response is
+
+\[
+\boxed{
+\text{difference in probe-induced gap contraction}
+=2\,\text{loop area}\,\text{probe strength}\,
+\underbrace{\bigl(\text{trace curvature}\bigr)
+\mathbin{\cdot}\bigl(\text{trace sensitivity of gap dynamics}\bigr)}_{
+\text{observable coefficient}}
++\text{higher-order terms}.}
+\]
+
+Here curvature describes transport of trace over configuration space. It is not the curvature of the spatial cone. The coefficient is independent of the choice of coordinates used to describe trace, although its components depend on the chosen, calibrated control parameters.
+
+This is a conditional structural theorem, not a proposed universal evolution law. It holds across arbitrary smooth trace-transport coefficients and arbitrary smooth gap rules in the class specified below. An explicit example demonstrates that the coefficient can be nonzero without putting trace into the measurement.
+
+## 1. What the invariants already force
+
+Write the full state as x, its configuration as q(x), and its gap as
+
+\[
+g(x)=G(q(x))=\operatorname{vol}(S(q(x)))-\operatorname{vol}(C).
+\]
+
+Use C for the fixed cone, reserving A for the given axiom. All readings discussed below are restricted to admissible windows: A is fixed, L1 = 1 throughout, L2 is externally supplied, known and positive, and the endpoint records are readable. Outside those conditions V has no numerical value.
+
+If a trajectory returns to the same configuration, its endpoint gaps agree. Thus
+
+\[
+q(x_1)=q(x_0)\quad\Longrightarrow\quad V((t_0,t_1])=0.
+\]
+
+This conclusion is independent of the interior trajectory, the trace left behind, the dynamics of the two fields, and the rule drawing S. A zero reading does not imply a return of the full state.
+
+Strict monotonicity of n makes it invertible on its image. When the normalization is known, an individual admissible reading determines its endpoint contraction:
+
+\[
+n^{-1}\!\left(\frac{V(W)}{L2(W)}\right)
+=G(t')-G(t).
+\]
+
+The raw endpoint records give the same contraction directly. No differentiability or oddness of n is needed. This decoding is not an additive law for V across windows.
+
+## 2. An exact construction that also works in discrete time
+
+Let T+ and T− be two allowable protocols, starting from the same full state x, whose final configurations agree with the initial configuration. Let P be a common subsequent probe transition. Define
+
+\[
+x_+=T_+x,\qquad x_-=T_-x,
+\qquad q(x_+)=q(x_-)=q(x).
+\]
+
+The two probe contractions are
+
+\[
+D_+=g(x)-g(Px_+),\qquad
+D_-=g(x)-g(Px_-).
+\]
+
+Their difference is an auxiliary comparison of endpoint records from two protocols. It is not a new definition of V, nor a reading assigned to concatenated windows.
+
+If D+ differs from D−, the states x+ and x− cannot be the same: the Markov transition P would otherwise produce the same result. Since their configurations agree, their difference lies beyond the returned configuration. In a realization whose remaining relevant state is trace, this certifies trace that changes subsequent gap dynamics.
+
+This observation requires neither differentiable time nor reversible dynamics. It requires two available configuration-returning protocols and the same probe rule. Matching the initial gap alone is insufficient: different configurations or different initial traces can produce different responses for other reasons. For stochastic realizations, one must compare matched transition distributions or expectations instead of identifying a single noisy outcome with a deterministic state difference.
+
+## 3. Additional structure for a smooth theorem
+
+Consider a smooth deterministic local sector of the theory with relevant state
+
+\[
+x=(q^1,\ldots,q^m,z^1,\ldots,z^k),
+\]
+
+where q describes configuration and z describes trace. Other state variables are absent, included explicitly, or held fixed. Assume g(q) is smooth in the region considered.
+
+Suppose the available elementary configuration controls transport trace through vector fields
+
+\[
+H_i=\frac{\partial}{\partial q^i}
++\sum_{\alpha=1}^k
+\Gamma_i^\alpha(q,z)\frac{\partial}{\partial z^\alpha}.
+\]
+
+This is a chosen class of realizations: changing one configuration coordinate also changes trace. The coefficients Γ are completely unspecified. Autonomous drift is absent during these idealized controls, compensated, or explicitly included in a more general protocol. The theorem does not silently treat drift-contaminated controls as local interventions.
+
+Positive and negative small control strengths are assumed available for the rectangle below. They are protocol parameters, not an extra spatial axis or an intrinsic metric on time.
+
+With the convention [X,Y]f = X(Yf) − Y(Xf), direct calculation gives
+
+\[
+[H_i,H_j]
+=\sum_\alpha F_{ij}^\alpha\partial_{z^\alpha},
+\]
+
+where
+
+\[
+F_{ij}^\alpha
+=\partial_i\Gamma_j^\alpha-\partial_j\Gamma_i^\alpha
++\sum_\beta\left(
+\Gamma_i^\beta\partial_{z^\beta}\Gamma_j^\alpha
+-\Gamma_j^\beta\partial_{z^\beta}\Gamma_i^\alpha
+\right).
+\]
+
+The bracket has no configuration component. It is the curvature of this trace transport: the leading trace displacement left by a small configuration rectangle.
+
+Let L+ execute, in order,
+
+\[
+H_i(\epsilon),\ H_j(\eta),\ H_i(-\epsilon),\ H_j(-\eta),
+\]
+
+and let L− execute the same rectangle with opposite orientation,
+
+\[
+H_j(\eta),\ H_i(\epsilon),\ H_j(-\eta),\ H_i(-\epsilon).
+\]
+
+Both return q exactly. Their traces satisfy
+
+\[
+z_\pm=z\pm\epsilon\eta F_{ij}(q,z)
++O\!\left(|\epsilon\eta|(|\epsilon|+|\eta|)\right).
+\]
+
+Since g has no trace argument,
+
+\[
+[H_i,H_j]g=0.
+\]
+
+The leading change produced by the loop is therefore invisible to the direct gap readout. In fact, the gap returns exactly because q does.
+
+## 4. The probe converts curvature into a reading
+
+Let R be a smooth probe vector field on the full state, with small positive strength δ. Define its local gap-contraction rate per unit probe strength by
+
+\[
+K_R(q,z)=-Rg(q,z).
+\]
+
+The measurement g still depends only on configuration. Its response to R may depend on trace because R is a transition law.
+
+Apply the same probe to the two loop endpoints and calculate D+ and D− from their gap records as in Section 2. Taylor expansion yields
+
+\[
+D_+-D_-
+=2\epsilon\eta\delta\,\mathcal H_{ij;R}(x)
++O\!\left(|\epsilon\eta\delta|
+(|\epsilon|+|\eta|+|\delta|)\right),
+\]
+
+with
+
+\[
+\boxed{
+\mathcal H_{ij;R}
+=\sum_\alpha F_{ij}^\alpha\partial_{z^\alpha}K_R
+=-[[H_i,H_j],R]g.}
+\]
+
+Equivalently,
+
+\[
+\mathcal H_{ij;R}
+=\lim_{\epsilon,\eta,\delta\to0^+}
+\frac{D_+-D_-}{2\epsilon\eta\delta}.
+\]
+
+**Proof.** The probe contraction at a state is δK_R + O(δ²). The loop endpoint traces differ by 2εηF_ij to leading order, while their configurations are identical. Expanding K_R along this trace difference produces the first equality. Also [H_i,H_j]g vanishes identically, so
+
+\[
+[[H_i,H_j],R]g
+=[H_i,H_j](Rg)-R([H_i,H_j]g)
+=F_{ij}\mathbin{\cdot}\partial_z(Rg).
+\]
+
+The stated remainder follows for sufficiently smooth fields in a common local neighborhood: the contrast vanishes when either loop side or the probe strength is zero. ∎
+
+If all three strengths scale with a common small parameter s, the leading observable contrast scales as s³. The loop can store a second-order change that first appears in gap response at third order.
+
+The coefficient identifies a product. Nonzero curvature alone is insufficient if the chosen probe cannot convert that trace direction into a gap change. Conversely, a trace-sensitive probe does not produce this orientation contrast when the loop leaves no relevant trace displacement.
+
+## 5. Why the coefficient is meaningful without choosing trace units
+
+Under a smooth invertible change of trace coordinates z′ = φ(q,z), the vertical curvature vector transforms by the trace Jacobian. The trace derivative of the scalar K_R transforms by the inverse Jacobian. Their contraction is unchanged.
+
+For example, replacing z by cz multiplies the numerical curvature by c and divides the numerical probe sensitivity by c. Their product stays the same. This is a natural quantity to infer before assigning an arbitrary absolute scale to trace.
+
+The observable still depends on the chosen configuration controls and probe. Rescaling their calibrated strengths rescales its components accordingly. It is an operational response coefficient, not an unqualified scalar attached to every system independent of how it is probed.
+
+## 6. When the response witnesses collective coupling
+
+Suppose the relevant state factors into independent subsystems, and H_i acts only on one factor while H_j acts only on another, with each field depending only on its own factor. Then
+
+\[
+[H_i,H_j]=0
+\quad\Longrightarrow\quad
+\mathcal H_{ij;R}=0
+\]
+
+for every probe R and every configuration-only gap rule, even a nonlinear rule coupling configuration coordinates algebraically.
+
+A nonzero response from genuinely separate local controls therefore rules out that independent product realization. It witnesses a dynamical relation between the controlled parts that is transmitted into the gap through the probe. A shared trace variable is one possible mechanism. This does not, by itself, identify the coupling mechanism or establish target-maintaining agency as defined in invariant 14.
+
+The assumption that the controls act locally matters. Shared uncontrolled drift or an intervention that directly changes several parts can also create order effects. A zero response, meanwhile, does not establish independence: the probe may be blind, curvature contributions may cancel, or coupling may first appear in a different protocol or at higher order.
+
+## 7. An exact example in the prescribed cone geometry
+
+The following is an existence example, not a law selected by the invariants.
+
+Let the configuration have three expression amplitudes (a,b,g), assigned to fixed permissible cells; these amplitudes are not cell positions. Let z be scalar trace, and take g > 0. In normalized cone units, choose the configuration-determined region
+
+\[
+S(g)=\left\{(r,\theta,h):
+0\le h\le1,\quad 0\le r\le
+\sqrt{(1-h)^2+g/\pi},\quad0\le\theta<2\pi\right\}.
+\]
+
+It contains the canonical cone, is finite, and has
+
+\[
+\operatorname{vol}(S(g))
+=\pi\int_0^1\left((1-h)^2+g/\pi\right)dh
+=\pi/3+g.
+\]
+
+Thus its gap is exactly g. Neither trace nor earlier history enters S. This choice does not replace the fixed cone boundary or truncate its apex. Its independence of a and b is permitted because the canonical requirements do not require the gap to distinguish every configuration.
+
+Choose the controls and probe
+
+\[
+H_a=\partial_a-\frac{\kappa b}{2}\partial_z,
+\qquad
+H_b=\partial_b+\frac{\kappa a}{2}\partial_z,
+\qquad
+R=-z\partial_g.
+\]
+
+Equivalently, during configuration controls,
+
+\[
+dz=\frac{\kappa}{2}(a\,db-b\,da).
+\]
+
+For any closed planar loop, this trace increment is κ times its signed enclosed area, with the usual multiplicity for oriented loops. For the two rectangles of area ±εη, starting from z = 0,
+
+\[
+z_+=\kappa\epsilon\eta,
+\qquad z_-=-\kappa\epsilon\eta.
+\]
+
+Both loops return (a,b,g) exactly. Both loop readings are zero. The common probe of strength δ then gives, exactly,
+
+\[
+g_+=g_0-\delta\kappa\epsilon\eta,
+\qquad
+g_-=g_0+\delta\kappa\epsilon\eta.
+\]
+
+Choose strengths so that g0 > |δκεη|. The two admissible probe readings are
+
+\[
+V_+=\ell_+\,n(\delta\kappa\epsilon\eta),
+\qquad
+V_-=\ell_-\,n(-\delta\kappa\epsilon\eta),
+\]
+
+where ℓ+ and ℓ− are their externally supplied positive L2 values. For κ > 0 these readings have opposite signs. They need not have equal magnitudes: n need not be odd, and L2 can differ.
+
+Here
+
+\[
+[H_a,H_b]=\kappa\partial_z,
+\quad [H_a,H_b]g=0,
+\quad [[H_a,H_b],R]g=-\kappa,
+\quad\mathcal H_{ab;R}=\kappa.
+\]
+
+The hidden loop displacement and its later gap response are exact, not merely asymptotic. The loop calculations were also checked by composing the four flows with exact rational arithmetic at nonzero initial a and b.
+
+This is a local configuration-and-trace sector. A complete field realization must additionally specify the required interior field, exterior field, and boundary dynamics. Those laws are not supplied or claimed to follow from this example. The response theorem itself does not require choosing them, or choosing a fold. No special role for the proved 45° swap is asserted by this derivation.
+
+## 8. The mathematical opportunity
+
+The object worth developing is the family of gap-visible loop responses over different controls, probes, and base configurations. It can distinguish states that all have the same present configuration and the same current gap. Persistence of a stored response, its erasure, and changes in its coupling across parts become separate mathematical questions.
+
+Several consequences guide further construction:
+
+- The canonical endpoint measurement and rich historical observability are compatible. Trace reaches the instrument through transitions.
+- The scalar reading need not expose trace directly to reveal trace-dependent collective dynamics.
+- Local curvature and probe sensitivity are individually coordinate-dependent descriptions; their contracted response has a direct operational definition.
+- A single probe measures only selected trace directions. Multiple independent probes could expose more of the hidden state.
+- Vanishing local curvature does not exclude global holonomy on configuration spaces with nontrivial topology. That extension needs a specified global space and transport law.
+- Neither persistence nor target restoration follows from this calculation. Those require additional dynamics, which remain free.
+
+The basic mathematical ingredients are established. Hermann and Krener developed nonlinear observability using observation functions and their Lie derivatives in [Nonlinear Controllability and Observability (1977)](https://www.math.ucdavis.edu/~krener/1-25/10.IEEETAC77.pdf). Shapere and Wilczek formulated locomotion through a gauge field over shape space in [Geometry of self-propulsion at low Reynolds number (1989)](https://doi.org/10.1017/S002211208900025X), with an [author-affiliated abstract](https://scholars.uky.edu/en/publications/geometry-of-self-propulsion-at-low-reynolds-number).
+
+The derivation here adapts those structures to Obelisk's particular separation of configuration, trace, and endpoint-only gap measurement. It establishes a mathematical possibility and a response identity within a stated class. It does not claim a new general theorem of differential geometry or an exhaustive novelty search.
