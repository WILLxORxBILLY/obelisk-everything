# Does the Obelisk cone imply a material-to-constitutive continuum?

**Independent conditional mathematical investigation — 15 November 2026**  
**Status:** research only. No canonical amendment, ontology change, or automatic adoption.

## Finding

**The cone has a natural continuum of geometric intermediate meanings. It does not, by itself, have a unique continuum of constitutive meanings. A substantive material-to-constitutive theory is possible if height is tied to independently specified response-preserving reductions or physical relaxation scales.**

Geometry gives the scale \(D=1-h\), nested disks, complementary area fractions \(D^2\) and \(1-D^2\), a narrowing interface, and a singular endpoint. These support several inequivalent physical realizations. They do not select a probability law, microscopic states, relevant responses, admissible interventions, memory density, or dynamics.

The strongest positive physical construction here is ordinary diffusion on homothetic sections: nonuniform internal modes relax on a timescale proportional to \(D^2\). At a fixed observational timescale, higher sections can therefore admit a simpler effective description. The strongest general formulation is a response-equivalence theorem: a reduction is exactly constitutively sufficient precisely when it retains every distinction that changes an admissible response. Ordered reductions can discard material detail without losing predictive information.

The strongest obstruction is equally concrete: shrinking geometry can preserve **all** noiseless information at every \(h<1\). Conversely, a bounded-gain readout with fixed nonzero noise loses all position-encoded information at the apex. Geometry determines neither which model applies nor whether an independently supplied axiom \(A\) is operative.

Two additional findings matter:

- The interior collapses to the apex; the admissible exterior does not. Its limiting horizontal section is the unit disk. Most exterior sequences with \(h\to1\) do not approach \(A\).
- Under bounded conductivity and finite dissipation, the zero-area apex cannot carry a nonzero steady flux. A constitutive reference and a physical source, sink, or processor are different constructions.

The principal ingredients—similarity, sufficient statistics, diffusion spectral gaps, Schur complements, and projection-generated memory—are established mathematics. This investigation does not establish a new general mathematical principle unique to Obelisk.

![Exact geometry and distinct conditional continua](/Users/will/.codex/.chatgpt-projects/g-p-6af8abed1278819187e3357ebe9eb70a/research/material-constitutive-2026-11-15/continuum.png)

*Figure 1. Panel A shows the actual equal-unit meridional geometry; B gives its exact Euclidean area fractions. C compares independently specified diffusion and exchange models. D contrasts region-label entropy, an exact noiseless bit code, and a fixed-noise readout bound. The latter two panels illustrate different assumptions, not universal predictions.*

## Scope and conventions

The geometry in the current request is the authoritative premise. The local mirror contains historical archives and research notes, but no separately identifiable current committed geometry document. Historical references were used to distinguish earlier investigations from current foundations, not as proof premises. Synced source files were read only.

Write \(K\) for the closed solid cone, \(\Gamma\) for its lateral surface, and \(E\) for the admissible exterior site region. These are geometric sets, not assigned state spaces. Their shared boundary has zero ordinary volume. Cells may form a discrete subset of \(E\); admissibility does not specify their number or density.

The radius-one envelope is a **derived measurement domain**, not an independently imposed wall. Treating its outer surface as reflecting, insulating, or conducting would be an additional assumption.

Geometry uses the common unit in the question. Physical formulas introduce a common length \(L\), so physical height is \(Lh\) and section radius is \(L(1-h)\). Information logs are base two unless specified otherwise. Axiom \(A\), area, and system generators are kept distinct.

## 1. Exact slices, measures, and ordering

Identify horizontal sections with one reference plane by vertical projection. For \(h<1\) and \(D=1-h\),

\[
K_h=\{x\in\mathbb R^2:|x|\le D\},\qquad
E_h=\{x:D\le|x|\le1\}.
\]

Interior radius is \(D\); exterior radial width is \(h\). Euclidean section areas are

\[
S_i=\pi D^2,\qquad S_e=\pi(1-D^2)=\pi h(2-h).
\]

Therefore

\[
\boxed{p(h)=(1-h)^2,\quad q(h)=h(2-h),\quad p+q=1.}
\]

Their derivatives are \(p'=-2D\), \(q'=2D\). Near the base, exterior area grows linearly: \(q=2h-h^2\). Near the apex, interior area vanishes quadratically. Equal radial widths do not give equal areas because Euclidean area has radial weight \(r\).

Values of exterior fractions at \(h=1\) mean continuous limits, not admitted sites on that plane. At \(h=0\), the exterior section is the base rim: zero area does not exclude discrete cells there or storage assigned by a lower-dimensional measure.

The shared circle has length \(P(h)=2\pi D\). Surface and volume elements are

\[
dS_\Gamma=\sqrt2D\,d\theta\,dh,\qquad
dV=r\,dr\,d\theta\,dh.
\]

Thus conical interface area per height is \(2\pi\sqrt2D\); interior and exterior volume densities per height are \(\pi D^2\) and \(\pi(1-D^2)\).

For the **tip cap above \(h\)**,

\[
V_i^{\rm tip}=\frac{\pi}{3}D^3,\qquad
S_\Gamma^{\rm tip}=\pi\sqrt2D^2,\qquad
V_e^{\rm tip}=\pi\left(D-\frac{D^3}{3}\right).
\]

The exterior tip formula integrates over \(h\le z<1\); including its limiting top face changes no volume. Total cone, exterior, and envelope volumes are \(\pi/3,2\pi/3,\pi\), giving ratio \(1:2:3\). The cone's base has area \(\pi\), but it is not the shared conical interface.

### Theorem 1 — geometric filtration and similarity

Under the fixed vertical identification:

1. \(h_2>h_1\) implies \(K_{h_2}\subset K_{h_1}\) and \(E_{h_1}\subset E_{h_2}\).
2. \(K_h=DB\), where \(B\) is the unit disk. A homothetic \(k\)-dimensional object's Euclidean \(k\)-measure scales as \(D^k\).
3. \(p(h)\) is a continuous strictly decreasing bijection of \([0,1]\) onto \([0,1]\); \(q(h)\) is a continuous strictly increasing bijection.
4. For **any one fixed finite measure** \(\mu\) on the reference disk, \(\mu(K_h)\) is nonincreasing and \(\mu(E_h)\) nondecreasing. Boundary conventions must avoid double counting if \(\mu\) charges circles.

**Proof.** Radius decreases with height, giving inclusion. The dilation \(x\mapsto Dx\) has area Jacobian \(D^2\); homotheties give the other powers. The area functions establish strict monotonicity. Measure monotonicity gives item 4. ∎

This is a genuine continuum theorem. Its intermediate meaning is **remaining transverse scale and the relative extent of complementary regions**. Item 4 is stronger than the uniform-area result, but requires a single common measure. A family of height-dependent densities need not preserve probability monotonicity.

### A natural composition law: logarithmic scale

There is more structure than an arbitrary interval of labels. Contraction about the apex by factor \(a\in(0,1]\) sends Cartesian cone coordinates to

\[
C_a(x,h)=(ax,1-a(1-h)).
\]

It maps the full cone onto its tip cap starting at height \(1-a\), and \(C_aC_b=C_{ab}\). If a contraction is labeled by the height \(u=1-a\) of its image base, composition becomes

\[
u\oplus v=u+v-uv.
\]

Consequently \(p(u\oplus v)=p(u)p(v)\). The logarithmic coordinate

\[
s=-\log(1-h)
\]

is additive under these contractions. Apart from a constant factor, it is the unique nontrivial continuous scale coordinate with that additivity: the multiplicative Cauchy equation becomes the ordinary additive equation after taking a logarithm.

In this coordinate, radius, area, and tip volume scale as \(e^{-s},e^{-2s},e^{-3s}\). The apex is at infinite logarithmic scale even though it is at finite Euclidean distance. This is a natural mathematical continuum of similarity scales. It resembles the scale parameter used in coarse-graining, but contraction itself is invertible onto its image at every finite \(s\); integrating out variables, rescaling fields, and renormalizing laws are additional operations. Also, these contractions do not map the full exterior onto the full exterior tip region.

### Invariants and limited dualities

Total section area is invariant. Similarity-normalized quantities include

\[
\frac{P^2}{4\pi S_i}=1,\qquad
\frac{S_\Gamma^{\rm tip}}{(V_i^{\rm tip})^{2/3}}
=\pi\sqrt2(3/\pi)^{2/3}.
\]

The pair \((p,q)\) traverses the one-dimensional probability simplex **as an area pair**. Interpreting it probabilistically requires a sampling rule. Signed area balance is \(p-q=2D^2-1\).

Exchanging the fractions induces the exact involution

\[
T(h)=1-\sqrt{1-(1-h)^2},\qquad T(T(h))=h.
\]

It exchanges endpoints and fixes \(h_*=1-1/\sqrt2\). It is an area-complement symmetry, not a three-dimensional isometry, a density symmetry, or a physical field duality. A disk and a genuine annulus also have different topology.

Angular symmetry is rotation/reflection symmetry in the transverse plane. No semantic poles follow.

### Distinguished positions depend on the criterion

| Criterion | Height |
|---|---:|
| Equal interior/exterior radial widths | \(1/2\) |
| Equal section areas | \(1-1/\sqrt2\approx0.292893\) |
| Half the cone volume remains above the slice | \(1-2^{-1/3}\approx0.206299\) |
| Half the lateral conical surface remains above it | \(1-1/\sqrt2\) |

The equal-area/half-surface coincidence follows from their shared exponent \(D^2\). It is not independent evidence of a material transition. Area balance also maximizes \(pq\) and the entropy of a binary region label **under uniform area sampling**. Other densities, rates, or losses generally select other heights.

## 2. Setpoints, distances, slope, and fold

For an exterior point \(P=(r,\theta,h)\), radial and vertical coordinate intersections with \(\Gamma\) are

\[
R=(D,\theta,h),\qquad V=(r,\theta,1-r).
\]

Exteriority requires \(r\ge D\); a valid vertical setpoint requires \(r\le1\). These yield the supplied envelope without independently imposing it. At \(r=D\), the two setpoints coincide. Excluding coincidence would change the stated admissible boundary.

Set \(e=r-D=r+h-1\). Then

\[
|P-R|=|P-V|=e,\qquad |R-V|=\sqrt2e.
\]

The nearest conical surface point is the meridional midpoint of \(R,V\), giving

\[
\boxed{\operatorname{dist}(P,\Gamma)=e/\sqrt2.}
\]

For an interior point, distance to the lateral surface is \((D-r)/\sqrt2\). Distance to the **whole solid boundary**, including the base, is

\[
\min\{h,(D-r)/\sqrt2\}.
\]

At exterior height \(h\), \(0\le e\le h\), so maximum lateral distance is \(h/\sqrt2\). The two setpoint heights differ by \(e\). Exterior sites can equivalently be specified by ordered boundary heights \(0\le h_V\le h_R<1\), plus angle; the diagonal gives boundary sites.

For the comparison cone \(r=a(1-h)\), keeping radial/vertical coordinate intersections and equal physical coordinate units, the derived envelope is \(r\le a\). If \(e_r=r-aD\),

\[
e_h=e_r/a,\qquad
\operatorname{dist}(P,\Gamma_a)=\frac{e_r}{\sqrt{1+a^2}}.
\]

Equal radial and vertical legs occur only at \(a=1\). But the normalized section fractions remain \(D^2,1-D^2\). Their powers arise from dimension and conical similarity, not uniquely from 45°. The two-setpoint condition supplies the fixed exterior envelope needed for the complementary normalization; an unbounded exterior has infinite area.

In meridional coordinates \((r,D)\), the 45° fold is

\[
F(r,D)=(D,r).
\]

It exchanges the unit square's two triangles and preserves \(dr\,dD\). Upon revolution,

\[
dV=r\,dr\,dD\,d\theta,\qquad
F^*(dV)=D\,dr\,dD\,d\theta.
\]

Its volume Jacobian is \(D/r\), away from degeneracies. It is not a volume-preserving interior/exterior equivalence. The angular metric coefficient also changes from \(r^2\) to \(D^2\). On the closures, exterior top circles collapse to interior axis points, preventing a homeomorphism of the closures.

A density pushforward can preserve probability with the correct Jacobian. That does not prove equal capacity, entropy, or invertible dynamics. A rotating observation axis adds an observation rule; if density-conditioned, its own information must be included in the channel analysis.

## 3. What the apex actually requires

### Theorem 2 — collapse of regular observables

Let \(f:K\to M\) be continuous, with \(M\) a metric space. Then

\[
\sup_{x\in K_h}d_M(f(x,h),f(A))\longrightarrow0.
\]

Any probability measures \(\nu_h\) supported on \(K_h\), regarded as measures on the cone, satisfy \(\nu_h\Rightarrow\delta_A\). If \(f\) is \(B\)-Lipschitz, its distance from the apex value on the slice is at most \(B\sqrt2D\).

**Proof.** Every point in \(K_h\) is within \(\sqrt2D\) of \(A\). Apply continuity at \(A\), or the Lipschitz bound. Integrating the uniform convergence for bounded continuous test functions proves weak convergence. ∎

This constrains the endpoint **when continuity is required**. Infinitely many continuous fields share a tip value; no dynamics or constitutive meaning is selected.

The parametrization \((u,h)\mapsto(Du,h)\), \(|u|\le1\), collapses the entire normalized disk at \(h=1\). A field in normalized coordinates descends continuously to the cone only if its endpoint limit is independent of \(u\). Surface angular dependence must likewise collapse. The quantity \(r/D\) is well-defined below the apex but has no path-independent apex value.

**The corresponding exterior assertion is false.** At fixed \(r_0>0\), exterior points \((r_0,\theta,h)\) tend to \((r_0,\theta,1)\), not \(A\). A unique endpoint constitutive description for all exterior sites requires an additional quotient or convergence rule.

### Measures and singular densities

A bounded volume density places \(O(D^3)\) mass in an interior tip cap. A bounded surface density places \(O(D^2)\) there. Neither produces an apex atom.

One may instead add a point mass at \(A\), or normalize every shrinking cap to unit probability. A volume density behaving as \(D^{-\alpha}\) is tip-integrable precisely for \(\alpha<3\), since its mass scales as \(\int_0^\epsilon D^{2-\alpha}\,dD\). A conical surface density has threshold \(\alpha<2\).

The singularity therefore gives integrability conditions **after** a reference measure and density class are chosen.

### A point label does not impose a PDE law

In the usual three-dimensional finite-energy \(H^1\) setting, one point has zero capacity. To see the relevant local fact, take a cutoff equal to one near \(A\), supported in a ball of radius \(2\epsilon\), with gradient \(O(\epsilon^{-1})\). Its squared \(L^2\) norm is \(O(\epsilon^3)\), and Dirichlet energy is \(O(\epsilon)\). Both vanish. Prescribing a value at \(A\) alone is therefore not an effective ordinary Dirichlet constraint on an \(H^1\) field.

A separately required continuous solution can have a definite tip value. That is not arbitrary additional control over all weak solutions. Global operativity requires an explicit admissibility rule, constitutive relation, sufficiently substantial boundary condition, or other coupling. This neither proves nor disproves the independently chosen axiom's operativity.

## 4. A geometry-only information no-go result

### Proposition 3 — shrinkage is not compression

For every \(h<1\), \(u\mapsto Du\) is invertible between the unit disk and \(K_h\). Any statistical experiment encoded in \(u\) is information-equivalent to its position encoding when height is known and position is observed exactly.

Choose distinct \(u_1,\ldots,u_M\) and uniform message \(J\). Encoding \(J\) as \(Du_J\) gives

\[
I(J;Du_J)=\log_2M\qquad(h<1).
\]

At \(h=1\), position collapses and this code has zero information. There is no compulsory smooth decline before the endpoint; \(M\) can be arbitrarily large in the noiseless idealization. ∎

This disproves “less interior area necessarily means less stored information.” It identifies the missing resolution/noise/resource assumption; it does not propose physically unlimited storage.

### Conditional converse: bounded gain and fixed noise

Let \(Z_h\) be a random position in \(K_h\), \(f\) an \(\mathbb R^m\)-valued \(B\)-Lipschitz readout, and

\[
Y_h=f(Z_h)+\eta,\qquad
\eta\sim N(0,\sigma^2I_m),\quad\sigma>0,
\]

with independent noise. Comparing with the slice-center value \(f(0,h)\) bounds signal power by \(B^2D^2\). Gaussian maximum entropy then gives

\[
\boxed{I(Z_h;Y_h)\le
\frac m2\log_2\left(1+\frac{B^2D^2}{m\sigma^2}\right).}
\]

**Derivation.** Covariance trace is at most mean-square displacement from any fixed vector, hence at most \(B^2D^2\). Bound output entropy by the Gaussian with the same covariance, use the arithmetic-mean bound on its covariance determinant, and subtract noise entropy. ∎

The bound vanishes as \(D^2\). Preserving nonzero distinguishability through this channel needs singular gain, vanishing noise, a noncollapsing variable, or a separate state space attached to the apex. Concentrating probability alone cannot evade the bound.

This concerns position-encoded information. An abstract state fiber at a point can carry additional variables; geometry alone neither supplies nor bounds them.

## 5. “Constitutive” in actual physics

A constitutive law specifies material response under stated conditions, complementing balance laws and kinematics. Stress–strain laws, heat-flux laws, and internal-variable evolution are examples. Such laws apply at the material base as well as at higher positions. Standard physics has no scalar measuring how much matter has become a law.

Coleman and Gurtin's internal-variable theory concerns nonlinear materials with internal differential evolution and restrictions from the Clausius–Duhem inequality. It supports distinguishing state, response, evolution, and thermodynamic admissibility. The original abstract/metadata were verified, but its full text was not accessible here. [Coleman & Gurtin, 1967](https://doi.org/10.1063/1.1711937).

A concrete isothermal example uses strain \(\varepsilon\), internal variable \(\alpha\), and free energy

\[
\psi=\tfrac12E_\infty\varepsilon^2+
\tfrac12E_1(\varepsilon-\alpha)^2,\qquad E_\infty,E_1>0.
\]

Choose

\[
\sigma=\partial_\varepsilon\psi,\qquad
\dot\alpha=(\varepsilon-\alpha)/\tau,\qquad\tau>0.
\]

Then

\[
\sigma\dot\varepsilon-\dot\psi
=\frac{E_1}{\tau}(\varepsilon-\alpha)^2\ge0.
\]

Writing \(q=E_1(\varepsilon-\alpha)\) yields

\[
\dot q+q/\tau=E_1\dot\varepsilon,\qquad
\sigma=E_\infty\varepsilon+q.
\]

The internal state carries constitutive memory and can equivalently be represented by an exponentially weighted history. Nothing in the cone fixes these parameters or places the memory in one field. The calculation is an independently derived admissible example; accessible detailed constitutive developments appear in [Berezovski, 2023, Sections 3–5](https://pmc.ncbi.nlm.nih.gov/articles/PMC10217598/).

The promising meaning is **a progression from resolved material realization to a description sufficient for specified responses**. It is a progression of descriptions and needed states, not the conversion of matter into law.

Three complexities must remain distinct: material microstate/record complexity; predictive-state complexity for chosen responses; and complexity of the law mapping states and inputs to responses. A short law can govern many state variables. A small observed state can require a complicated memory kernel.

## 6. Strong positive realization: diffusion and diminishing unresolved memory

Consider homogeneous insulated disks, or thin layers with suppressed axial exchange, of actual section radii \(R_h=L(1-h)\). This standard physical model is applied to the geometry. It is **not** asserted to be the unspecified full cone's dynamics.

Let

\[
\partial_tu_h=\kappa\Delta u_h+f(t),\qquad
\partial_nu_h=0\text{ at }|x|=R_h,\qquad\kappa>0,
\]

with spatially uniform source. Use normalized area for means and \(L^2\) norms. Then \(\dot{\bar u}_h=f(t)\), while \(v_h=u_h-\bar u_h\) obeys pure diffusion.

### Theorem 4 — geometric relaxation law

If \(\lambda_1>0\) is the unit disk's first nonzero Neumann eigenvalue,

\[
\boxed{\|v_h(t)\|_2\le
\exp\left[-\frac{\kappa\lambda_1t}{L^2(1-h)^2}\right]
\|v_h(0)\|_2.}
\]

The slowest nonuniform relaxation time is exactly

\[
\boxed{\tau_{\rm mix}(h)=
\frac{L^2}{\kappa\lambda_1}(1-h)^2.}
\]

**Proof.** Rescaling \(x=R_hy\) multiplies Laplacian eigenvalues by \(R_h^{-2}\). Equivalently,

\[
\tfrac12\frac d{dt}\|v_h\|_2^2
=-\kappa\|\nabla v_h\|_2^2
\le-\frac{\kappa\lambda_1}{R_h^2}\|v_h\|_2^2.
\]

Integrate and take square roots. A first-eigenfunction initial condition attains the bound. ∎

A fixed observation time \(\tau_{\rm obs}>0\) gives a physical continuum parameter

\[
\epsilon_{\rm dyn}(h)=\frac{\tau_{\rm mix}}{\tau_{\rm obs}}
=\frac{L^2(1-h)^2}{\kappa\lambda_1\tau_{\rm obs}}.
\]

Small \(\epsilon_{\rm dyn}\) means unresolved nonuniform transients have decayed. With initial deviation norm at most one, error after \(\tau_{\rm obs}\) is at most \(0<\eta<1\) whenever

\[
h\ge\max\left\{0,\,
1-\sqrt{\frac{\kappa\lambda_1\tau_{\rm obs}}
{L^2\log(1/\eta)}}\right\}.
\]

The crossover depends on material diffusivity, size, observational time, and accuracy. Equal-area height is not privileged.

The **mean is exactly closed at every height** in this model. Height improves finite-accuracy prediction of the whole field from its mean; it cannot improve an already exact mean equation. Bounded normalized linear observations inherit the deviation bound.

For nonuniform zero-mean forcing bounded by \(F\), variation of constants gives

\[
\|v_h(t)\|_2\le e^{-a_ht}\|v_h(0)\|_2+
\frac{F}{a_h}(1-e^{-a_ht}),\qquad
a_h=\frac{\kappa\lambda_1}{L^2D^2}.
\]

Persistent bounded forcing leaves an \(O(D^2)\) residual. Divergent forcing/readout gain or sufficiently vanishing diffusivity can invalidate the conclusion.

There is an explicit hierarchy of finite-accuracy descriptions here. In unit-disk coordinates, retain the mean and every eigenmode satisfying

\[
\lambda_n<\frac{L^2D^2}{\kappa t_0}\log(1/\eta),
\qquad t_0>0.
\]

For unforced deviations of initial norm at most one, omitting the other modes gives error at most \(\eta\) for all \(t\ge t_0\): every omitted modal multiplier is at most \(\eta\), and the eigenbasis is orthonormal. The retained mode count is nonincreasing with height, generally in steps. This is a concrete response-resolution hierarchy, with physical parameters fixing its thresholds.

This construction compares homothetic physical sections whose diffusion operators depend on height. It is not automatically a reduction tower for one fixed microscopic process and one fixed future target; that stronger identification needs an additional correspondence. The exact same-process formulation appears in Section 9.

### An explicit information version

Take finitely many nonuniform modes with independent initial coefficients \(U_n\sim N(0,v_n)\). Measure evolved coefficients after \(t>0\) with independent Gaussian noise variance \(\sigma_n^2>0\). Then

\[
I(U;Y)=\frac12\sum_{n=1}^{N}
\log_2\left[
1+\frac{v_n}{\sigma_n^2}
\exp\left(-\frac{2\kappa\lambda_nt}{L^2D^2}\right)
\right].
\]

It decreases with height and tends to zero. A separately retained mean can preserve its predictive information. The result uses a specified semigroup, preparation, time, modal normalization, and noise. At \(t=0\) this decay does not occur.

### Why the full 45° cone does not automatically inherit this theorem

Full-cone diffusion couples radial and axial motion. A cross-sectionally uniform but axially varying field \(u(z)\) has nonzero normal derivative on the sloped side. With insulating sides, that ansatz satisfies the side condition only when \(u'(z)=0\). Thus nonconstant cross-sectionally uniform fields do not form an exactly invariant subsystem.

Near a homothetic tip, transverse radius and the axial distance over which it changes appreciably are both \(O(D)\). Narrowing alone does not separate those diffusion times. A 45° slope is not a small-slope asymptotic parameter.

The primary Fick–Jacobs literature explicitly requires transverse equilibration. [Reguera & Rubí, 2001, Sections 3–4](https://arxiv.org/html/cond-mat/0110442v1). Numerical conical-tube studies find useful corrected approximations up to slope magnitude one in the investigated setting, but that is not an exact Obelisk tip-closure theorem. [Berezhkovskii, Pustovoit & Bezrukov, 2007](https://pubmed.ncbi.nlm.nih.gov/17430055/).

Axial insulation, much faster transverse diffusion, controlled forcing, or an independently proved reduction estimate could supply the missing mechanism. Each adds physical content.

## 7. A second physical route: boundary response and homogenization

For a connected finite resistor network with positive conductances, partition nodes into accessible terminals \(b\) and unforced interior nodes \(i\). Kirchhoff's and Ohm's laws give

\[
\begin{pmatrix}I_b\\0\end{pmatrix}
=\begin{pmatrix}G_{bb}&G_{bi}\\G_{ib}&G_{ii}\end{pmatrix}
\begin{pmatrix}V_b\\V_i\end{pmatrix}.
\]

With nonempty terminals, \(G_{ii}\) is invertible. Eliminating interior voltages gives

\[
\boxed{I_b=\Lambda V_b,\qquad
\Lambda=G_{bb}-G_{bi}G_{ii}^{-1}G_{ib}.}
\]

This exactly replaces internal realization by a terminal response law. Successive elimination gives the same terminal law as direct elimination, by uniqueness of the interior solution or the Schur-complement quotient identity. Passivity is preserved. [Dörfler & Bullo, arXiv:1102.2950v1, Sections 1–3; journal publication 2013](https://arxiv.org/html/1102.2950v1).

This is a clean material-to-constitutive reduction. A finite network supplies a discrete chain, however. Geometry may order eliminated nodes, but physical terminal access determines the ordering's relevance. Elimination can make the effective graph dense: fewer states need not mean a shorter law. Capacitors replace static response with a frequency-dependent operator and initial-state terms, so internal elimination generally generates memory.

A continuum example is a steady conducting rod of length \(\ell\), with \(k(x)>0\) and no internal source. In magnitudes,

\[
\Delta T=J\int_0^\ell\frac{dx}{k(x)},\qquad
k_{\rm eff}=\frac{\ell}{\int_0^\ell k(x)^{-1}dx}.
\]

For bounded positive periodic \(k(x)=k_0(x/\epsilon)\), averaging reciprocal conductivity as \(\epsilon/\ell\to0\) gives the harmonic-mean effective law. This follows directly by integrating Fourier's law. The independently meaningful scale is microstructure length relative to observation length. Equating it to \(D\) still requires calibration. Errors and finite-scale effective coefficients need not be monotone for every microstructure.

These examples establish response-preserving reduction as real physics, without identifying Obelisk height uniquely with elimination depth, homogenization, or predictive compression.

## 8. Eliminating detail can increase constitutive memory

For the linear system

\[
\dot y=ay+bz,\qquad \dot z=cy+dz,
\]

exact elimination yields

\[
\dot y(t)=ay(t)+be^{dt}z(0)+
bc\int_0^t e^{d(t-s)}y(s)\,ds.
\]

The full state is Markovian. The reduced coordinate retains a hidden-initial-state term and a history kernel. Smaller state coordinates have not made the constitutive relation memoryless. This elementary derivation exhibits the mechanism generalized by Mori–Zwanzig projection theory. [Zwanzig, 1961](https://journals.aps.org/pr/abstract/10.1103/PhysRev.124.983); [Mori, 1965](https://academic.oup.com/ptp/article/33/3/423/1925580); [Chorin, Hald & Kupferman, 2002, Sections 2 and 7](https://math.berkeley.edu/~chorin/CHK02.pdf).

For \(\dot x=L_{\rm dyn}x\) and linear reduction \(y=Px\), exact autonomous closure for every initial state is equivalent to

\[
PL_{\rm dyn}=\bar LP
\quad\Longleftrightarrow\quad
\ker P\text{ is invariant under }L_{\rm dyn}.
\]

**Proof.** Two states in one fiber have the same closed derivative exactly when \(PL_{\rm dyn}v=0\) for every \(v\in\ker P\). Then \(\bar L(Px)=PL_{\rm dyn}x\) is well-defined. ∎

For nonlinear \(\dot x=F(x)\), the analogous condition is that \(PF(x)\) depend only on \(Px\). For a nonlinear differentiable reduction \(T\), \(DT(x)F(x)\) must factor through \(T(x)\), with appropriate well-posedness.

The cone implies none of these conditions. Its fold may identify states with different futures. Constitutive use of that fold requires proving irrelevance of those differences or controlling their predictive effect.

There is also no bound on constitutive complexity from the support shape. Generalize the viscoelastic example to

\[
\sigma=E_\infty\varepsilon+\sum_{j=1}^nq_j,\qquad
\dot q_j+q_j/\tau_j=E_j\dot\varepsilon,\quad E_j,\tau_j>0.
\]

Free energy \(\frac12E_\infty\varepsilon^2+\sum_jq_j^2/(2E_j)\) gives dissipation \(\sum_jq_j^2/(E_j\tau_j)\ge0\). Distinct relaxation times produce distinct noncancelling poles in the zero-initial-state transfer function. Exact finite-dimensional linear realization needs at least the corresponding number of modes. Arbitrarily many can be specified on the same geometry; a continuous relaxation spectrum may require infinitely many.

## 9. The response-sufficiency theorem

This supplies an intrinsic endpoint **once physics and the response question are fixed**. It does not supply a unique path to that endpoint.

Fix the independently supplied \(A\), a finite microscopic state space \(\mathcal X\), and a family \(\mathcal U\) of admissible input protocols. Let the physics supply response kernels

\[
Q_u^A(\cdot\mid x),\qquad u\in\mathcal U.
\]

A response can be a terminal observable, time series, or whole future trajectory. Deterministic responses are point-mass kernels. Specifying interventions prevents passive observational equivalence from being silently promoted to constitutive equivalence.

Define

\[
x\sim_Ax'
\Longleftrightarrow
Q_u^A(\cdot\mid x)=Q_u^A(\cdot\mid x')
\text{ for every }u\in\mathcal U,
\]

and \(S_A(x)=[x]\).

### Theorem 5 — minimal constitutive sufficiency

A deterministic description \(T:\mathcal X\to\mathcal Z\) preserves every declared response exactly if and only if \(S_A\) is a function of \(T\). Equivalently, \(T\) may identify only response-equivalent states.

**Proof.** If response kernels factor through \(T\), equal \(T\)-values imply equal kernels for all inputs, hence equal equivalence classes. Thus \(S_A=g(T)\). Conversely, \(S_A=g(T)\) makes each response kernel well-defined on \(T\). ∎

For any preparation distribution \(\mu\), exact sufficiency implies \(H(S_A)\le H(T)\). For fixed protocol \(u\) with response \(Y_u\),

\[
I(X;Y_u\mid T)=0,\qquad I(T;Y_u)=I(X;Y_u).
\]

The pointwise criterion is stronger than sufficiency only almost surely under a particular preparation. States absent in one preparation may matter under another. General measurable-space extensions require regular conditional probabilities and measurable factorization; the finite theorem avoids those ambiguities.

For passive stationary prediction, equivalence of histories by future distributions is the causal-state construction. Its minimality and sufficiency are established, not new Obelisk results. Predicting every future length differs from predicting one finite horizon. [Shalizi & Crutchfield, 2001; arXiv:cond-mat/9907176v2, Section IV and Theorems 1–3](https://arxiv.org/html/cond-mat/9907176v2).

### Corollary — an exact ordered continuum, when supplied

Suppose \(T_h(X)\) obeys, for \(h_2\ge h_1\),

\[
T_{h_2}=g_{h_2,h_1}(T_{h_1}),\qquad
S_A=f_h(T_h).
\]

Then, assuming finite entropies,

\[
H(T_{h_2})\le H(T_{h_1}),\qquad
I(T_h;Y_u)=I(X;Y_u).
\]

The first factorization gives a genuine ordering by discarded distinctions. The second prevents discarding response-relevant distinctions. For stochastic reductions, data processing applies to \(I(X;T_h)\); output entropy need not decrease when added noise is present.

If all descriptions are already minimal and sufficient for the same task, they are equivalent up to relabeling. No strict constitutive progression remains. Intermediate stages retain different quantities of irrelevant detail, or accept controlled response error.

For a finite state set, a nested chain of deterministic partitions has at most \(|\mathcal X|-1\) strict coarsenings. Continuously indexed height does not guarantee continuously different descriptions. Smooth expected curves need randomization, ensembles, continuous states, or an approximation criterion.

**The endpoint statistic \(S_A\) is not axiom \(A\).** It is a response state conditional on \(A\) and the physical model. A nontrivial endpoint state must be represented separately from the single geometric point, for example in a state fiber. The construction does not infer, optimize, or replace \(A\).

## 10. Explicit probability and information models

### Four distinctions, plus two common confusions

| Quantity | Required specification |
|---|---|
| Euclidean region volume | Geometry and metric |
| Probability of a region | Measure or sampling protocol |
| Storage capacity | Distinguishable states, resources, resolution, noise, coding constraints |
| Actual stored information | Ensemble and variable being remembered |
| Predictive information | Joint law of records and specified future responses |
| Minimum predictive state | Probes, horizon, accuracy, representation class |
| Description length of a law | Coding/model class and parameter precision |

Uniform envelope-section sampling gives \(P(\mathrm{interior})=p(h)\). The binary region-label entropy is

\[
H_b(p)=-p\log_2p-(1-p)\log_2(1-p).
\]

It is zero at both endpoints and one bit at area balance. It is **not monotone** and measures a region label, not either region's storage capacity.

For any desired \(a(h)\in[0,1]\), at intermediate heights choose

\[
\rho_h=\frac{a(h)}{\pi D^2}\text{ on }K_h,\qquad
\rho_h=\frac{1-a(h)}{\pi(1-D^2)}\text{ on }E_h.
\]

The interior probability is then \(a(h)\): increasing, decreasing, or oscillating as chosen. Endpoint regularity may exclude some densities; it is an additional condition. One uniformly sampled point in a disk has differential entropy \(\log_2(\pi D^2)\), tending to minus infinity. This is not a negative number of stored bits; differential entropy depends on coordinates and units.

### Theorem 6 — an exact area–memory law under explicit assumptions

Assume:

1. A finite-entropy response-sufficient state \(S_A\) is retained at every height.
2. Nuisance records occupy a homogeneous Poisson set \(P\) of sites in the reference unit disk, intensity \(\rho\) per unit area. Locations are known side information and independent of \(S_A\).
3. Each site holds an independent unbiased bit, independent of \(S_A\). These bits and site locations do not affect any specified response.
4. \(T_h\) retains \(S_A\) and precisely the bits at reference locations in \(K_h\).

Let \(X\) include \(S_A\), positions, and all bits. Then

\[
\boxed{
H(T_h\mid P)=H(S_A)+\rho\pi(1-h)^2,\qquad
I(T_h;Y_u\mid P)=I(X;Y_u\mid P).
}
\]

The discarded fraction of nuisance entropy is exactly \(q(h)=1-D^2\).

**Proof.** Conditional on positions, retained nuisance entropy equals the number of retained independent bits. Its expectation is \(\rho|K_h|=\rho\pi D^2\). Add independent \(S_A\) entropy. Responses depend only on \(S_A\), so sufficiency holds at every height. Disk inclusion makes the descriptions nested. ∎

The entropy curve is ensemble-averaged; any particular finite record loses bits at discrete radii. A physical scale \(L\) inserts \(\pi L^2\) with dimensional site intensity.

This is a proof of possibility, deliberately exposing the extra assumptions. The cone does not prove that discarded records are nuisance or independently distributed. The retained \(S_A\) is separate from shrinking positional support; it is not physically encoded into a noisy zero-size point.

### Information bottleneck and statistical experiments

For a specified joint law \(P(X,Y)\), let \(T\) be generated from \(X\). One formulation is

\[
R(\delta)=
\inf_{P(T\mid X):\,I(X;Y\mid T)\le\delta}I(X;T).
\]

The associated information-bottleneck objective is \(I(X;T)-\beta I(T;Y)\). Relevance, preparation, and tolerance are necessary inputs. The original variational construction provides no canonical map from \(\beta\) to Obelisk height. [Tishby, Pereira & Bialek, 1999/2000, Section 3](https://www.princeton.edu/~wbialek/our_papers/tishby+al_99.pdf).

Continuous \(\beta\) and individual optimality do not force optima to form a nested garbling chain. Distinct optima and changes of representation structure are possible. Nestedness must be established separately.

In Blackwell comparison, one experiment is obtainable from another by a parameter-independent stochastic postprocessing channel. This gives loss of information a decision-theoretic meaning. Equal mutual information for a particular target is insufficient to establish that universal ordering. The original publisher record was verified at abstract depth; the finite postprocessing implication used here follows directly by composing decision rules. [Blackwell, 1953](https://projecteuclid.org/journals/annals-of-mathematical-statistics/volume-24/issue-2/Equivalent-Comparisons-of-Experiments/10.1214/aoms/1177729032.full).

Physical access, relaxation, resolution, or control must justify the reduction channel. Merely attaching arbitrary channels to heights yields a representation of an ordering, not an explanation of why the physical system has it.

## 11. Large material memory with a small constitutive description

This is possible exactly. Let a body contain a responsive component with state \(s\) and \(N\) isolated bistable memories \(m_1,\ldots,m_N\). Restrict admissible protocols to loads that do not couple to or read those memories. If

\[
Q_u(y\mid s,m_1,\ldots,m_N)=Q_u(y\mid s),
\]

then \(s\) is response-sufficient while material records may contain \(N\) extra bits. Increase \(N\) without changing the chosen response law.

If probes include reading every memory, those bits become response-relevant. Small constitutive description is relative to the allowed experiments. An operationally complete description under every probe may be as large as the microscopic state.

Similarly, \(N\) identical independent oscillators obey a short equation template but need \(N\) phase values to predict all phases. Simple law is not small predictive state.

Thermodynamic information results add constraints only with a physical model. Still, Sivak, Bell, and Crooks consider a Markovian system coupled to a heat bath and driven by a stochastic signal without feedback to the drive. For their specified work step, in natural-log information units,

\[
\beta\langle W_{\rm diss}[X_t\to X_{t+1}]\rangle
=I(S_t;X_t)-I(S_t;X_{t+1}),
\qquad \beta=(k_BT)^{-1}.
\]

This is a particular dissipation accounting, not a universal maintenance cost for every dormant bit, nor a volume-capacity formula. [Still et al., 2012, problem setup and Eq. 14](https://arxiv.org/html/1203.3271v3). Its identity and metadata were also retrieved through [Emergent Mind](https://www.emergentmind.com/papers/1203.3271).

Minimum sufficient-state entropy, minimum thermodynamic work, minimum physical device count, and shortest law description are different optimization problems. No universal minimum physical memory follows from the cone.

## 12. Factspace, expressionspace, and opposite capacity allocations

The geometry distinguishes two domains and their interface. Persistence requires dynamics, barriers, conservation, or environmental coupling. Expression requires an observable or input–output relation. Both domains can support both.

Suppose independently that a well-mixed interior layer has uniform bulk storage coefficient \(c>0\), and the conical interface has uniform exchange coefficient \(g>0\). In a physical layer of thickness \(L\,dh\),

\[
C_i=c\pi L^3D^2dh,\qquad
G=g\,2\pi\sqrt2L^2Ddh,
\]

so

\[
\boxed{\tau_i=C_i/G=\frac{cL}{2\sqrt2g}D.}
\]

This gives a conditional decrease of storage relative to exchange conductance. Its exponent is **one**, whereas diffusion time scales with **two**.

For a well-mixed whole interior tip cap, lateral exchange and an insulated base instead give

\[
\tau_i^{\rm tip}=\frac{cV_i^{\rm tip}}{gS_\Gamma^{\rm tip}}
=\frac{cL}{3\sqrt2g}D.
\]

The changed constant records a different subsystem. Well-mixed dynamics requires internal equilibration faster than exchange. Here \(c\) may be heat capacity per volume and \(g\) conductance per area; they are not automatically bits and computational operations.

Now store in the exterior layer with the same coefficient, exchanging through the same interface:

\[
\boxed{\tau_e=\frac{cL}{2\sqrt2g}
\frac{1-D^2}{D}\longrightarrow\infty.}
\]

The same geometry and positive coefficients produce increasingly persistent exterior storage relative to exchange. Long-lived bits can likewise be placed outside and rapidly relaxing degrees of freedom inside, or vice versa. No exclusive allocation is entailed.

Absolute interface conductance per height vanishes as \(D\), even where the surface-to-volume ratio diverges. A larger ratio does not imply greater absolute throughput. Interface communication capacity also needs noise, bandwidth, energy, and accessible-mode specifications.

These physical continuum extrapolations cease to be literal below microscopic length scales. Mathematical \(h\to1\) limits require a continuum idealization; they do not establish physical devices of zero volume.

## 13. The apex transport obstruction

### Theorem 7 — finite dissipation excludes nonzero point-tip current

Let a scale-\(L\) cone carry a stationary current density \(j\). Assume no distributed sources, no lateral wall flux, and conductivity \(0<k(x)\le k_{\max}<\infty\). If

\[
\mathcal P=\int_K\frac{|j|^2}{k(x)}\,dV<\infty,
\]

then net cross-sectional flux \(J\) toward the point apex is zero.

**Proof.** Conservation makes axial cross-sectional flux constant. Cauchy–Schwarz gives

\[
\int_{K_h}|j|^2\,dS\ge\frac{J^2}{\pi L^2D^2}.
\]

Integrating with physical height \(L\,dh\),

\[
\mathcal P\ge\frac{J^2}{k_{\max}\pi L}
\int_{h_0}^{1}\frac{dh}{(1-h)^2}.
\]

The integral diverges, so finite power requires \(J=0\). ∎

This assumes neither a uniform current profile nor one-dimensional closure. A finite tip contact, lateral leakage, singular conductivity, or different transport physics can change the result.

It excludes interpreting geometric singularity as automatically unlimited physical influence. A fixed axiom may constrain configurations globally without acting as a current source at its designated point. The theorem concerns the latter interpretation.

## 14. Entropic geometry: another natural intermediate meaning

Consider one classical noninteracting particle at equilibrium, no spatial energy variation inside a reflecting solid cone. Uniform volume probability gives the exact height marginal

\[
\varpi(h)=3(1-h)^2.
\]

Its potential of mean force for the height coordinate, up to a constant, is

\[
F(h)=-2k_BT\log(1-h)+\mathrm{constant}.
\]

The effective entropic force in physical height \(z=Lh\) is

\[
-\frac{dF}{dz}=-\frac{2k_BT}{L(1-h)},
\]

toward the wider base. This is an exact equilibrium marginal calculation. An autonomous height-diffusion model additionally needs equilibration assumptions. The primary entropic-barrier derivation is in [Reguera & Rubí, 2001](https://arxiv.org/html/cond-mat/0110442v1).

Here height means available transverse configurational phase volume, under a declared ensemble. The simple equilibrium model favors the material end; it does not drive matter toward constitutivity. Reversing that preference needs energy, conditioning, or other physics.

## 15. Weakest additional assumptions

There is no single weakest package for every meaning of constitutive. Different conclusions require different additions. For exact response reduction, however, Theorem 5 is necessary and sufficient.

| Desired law | Necessary substantive additions |
|---|---|
| Area probability \(P_i=D^2\) | Uniform area sampling, or another measure giving that value |
| Storage proportional to area/volume | State-counting or entropy density, resolution, correlation assumptions |
| Monotone predictive compression | Specified response experiment and nested reductions/garblings |
| Exact preservation of responses | Kernels constant on each reduction fiber |
| Autonomous dynamics | Closure/lumpability, e.g. \(PL_{\rm dyn}=\bar LP\) |
| Approximate closure near the tip | Uniform relaxation/coercivity, controlled couplings and forcing, fixed time/error norm |
| A power law in height | Justified physical scale \(L(1-h)\), coefficient and readout scaling |
| Operative apex constraint | Explicit coupling or global admissibility law |

An economical substantive theory would declare:

1. **Response:** what can be applied and what future behavior must be predicted, conditional on fixed \(A\).
2. **Reduction:** which material distinctions become inaccessible or are discarded with increasing height.
3. **Sufficiency/error:** why those distinctions are irrelevant, or a bound on their effect.
4. **Calibration:** why the reduction parameter is the actual geometric height rather than an arbitrary relabeling.

An information law also needs preparation and coding/noise; a physical law needs dynamics and interfaces. These determine intermediate meaning.

The Poisson construction supplies an exact \(D^2\) entropy law under homogeneous independent nuisance storage. Homothetic diffusion supplies a \(D^2\) relaxation law. Surface/bulk exchange supplies a \(D\) law. Geometry cannot choose among them.

## 16. Novelty and the precise research frontier

The areas, setpoints, invariants, and scale laws are elementary geometry. Their association with Obelisk's two-setpoint-derived envelope is specific to this setup, but the mathematics is not new. The area-swap involution supplies no independent physical duality.

Apex continuity, Gaussian readout bounds, finite-energy transport restrictions, predictive equivalence, diffusion eigenvalue scaling, and Schur complements are established structures. This report's contribution is their explicit application, with assumptions and incompatible countermodels exposed. No exhaustive novelty or priority claim is made.

A serious next problem can be stated without adding ontology:

> For an independently specified physical generator, intervention family, and response metric on the coupled Obelisk geometry, construct reductions \(T_h\) and decoders \(\widehat Q_{u,h}^A\) such that
> \[
> \sup_{x\in\mathcal X_{\rm adm}}\sup_{u\in\mathcal U_{\rm adm}}
> d\!\left(Q_u^A(\cdot\mid x),
> \widehat Q_{u,h}^A(\cdot\mid T_hx)\right)
> \le C(1-h)^\gamma,\qquad\gamma>0,
> \]
> while retained description complexity decreases and constants remain controlled near the apex.

Admissible preparations and inputs must be bounded in stated norms; arbitrary high-frequency or unbounded inputs generally defeat uniform reduction. Waiting time, horizon, and response metric must be fixed. Mean closure alone is insufficient for full-trajectory closure.

This is an **unresolved specified research target**, not an assertion or conjecture about the current unspecified fields. The section-diffusion theorem establishes a related estimate after positive time for bounded observations. The full coupled 45° cone requires its own proof.

The central answer is therefore conditional but substantive: **geometry fixes intermediate scale and complementarity; response equivalence, physical scale separation, and observation constraints determine intermediate constitutive meaning. Geometry can give those choices quantitative consequences but cannot make the choices.**

## 17. Literature and evidence limits

This was a focused theoretical investigation on 15 November 2026, not an exhaustive systematic review. Searches covered constitutive internal variables, projection memory, diffusion in varying sections, predictive sufficiency, information bottlenecks, experiment comparison, and terminal response reduction. Primary papers were preferred.

The requested arXiv, Semantic Scholar, and Emergent Mind services were used, supplemented by web discovery/extraction of original texts. arXiv and Semantic Scholar metadata succeeded. The initial Emergent Mind search hit an access error; a subsequent direct lookup of the thermodynamics paper succeeded. A legacy slash-form lookup returned 404, not evidence of a missing paper. A guessed publisher address resolved to an unrelated article and was discarded; Coleman–Gurtin was then verified by its correct DOI. Blackwell PDF extraction failed; only abstract/metadata reading is claimed. Search-engine indexing dates were not treated as publication dates.

| Primary source | Reading depth and use |
|---|---|
| [Coleman & Gurtin (1967), *Thermodynamics with Internal State Variables*, JCP 47, 597–613](https://doi.org/10.1063/1.1711937) | Publisher abstract/metadata and Semantic Scholar record. Historical framework; no full-text audit claimed. |
| [Mori (1965), *Transport, Collective Motion, and Brownian Motion*, PTP 33, 423–455](https://academic.oup.com/ptp/article/33/3/423/1925580) | Publisher abstract and displayed equations. |
| [Zwanzig (1961), *Memory Effects in Irreversible Thermodynamics*, Phys. Rev. 124, 983](https://journals.aps.org/pr/abstract/10.1103/PhysRev.124.983) | Original abstract; linear example here independently derived. |
| [Chorin, Hald & Kupferman (2002), *Optimal prediction with memory*, Physica D 166, 239–257](https://math.berkeley.edu/~chorin/CHK02.pdf) | Full text obtained; projection equations and Sections 2, 7 examined. |
| [Shalizi & Crutchfield (2001), *Computational Mechanics: Pattern and Prediction, Structure and Simplicity*, JSP 104, 817–879](https://arxiv.org/html/cond-mat/9907176v2) | Full final arXiv v2 obtained; definitions, minimality/uniqueness and qualifications examined. Publisher pagination used over a minor arXiv metadata discrepancy. |
| [Tishby, Pereira & Bialek (1999; arXiv v1 2000), *The information bottleneck method*](https://arxiv.org/abs/physics/0004057v1) | Full original preprint via author's site; Sections 2–3 examined. |
| [Blackwell (1953), *Equivalent Comparisons of Experiments*, Ann. Math. Statist. 24, 265–272](https://projecteuclid.org/journals/annals-of-mathematical-statistics/volume-24/issue-2/Equivalent-Comparisons-of-Experiments/10.1214/aoms/1177729032.full) | Abstract/metadata only. General-space theorem not assumed. |
| [Reguera & Rubí (2001), *Kinetic Equations for Diffusion in the Presence of Entropic Barriers*, PRE 64, 061106](https://arxiv.org/html/cond-mat/0110442v1) | Full v1 obtained; Sections 3–4 examined for marginal law and equilibration assumptions. |
| [Berezhkovskii, Pustovoit & Bezrukov (2007), JCP 126, 134706](https://pubmed.ncbi.nlm.nih.gov/17430055/) | Abstract only, used for its explicitly numerical conical-tube approximation result. |
| [Dörfler & Bullo (2013; arXiv v1 2011), *Kron Reduction of Graphs With Applications to Electrical Networks*, IEEE TCAS-I 60, 150–163](https://arxiv.org/html/1102.2950v1) | Full v1 obtained; introduction, Schur complement, and iterative reduction examined. |
| [Still, Sivak, Bell & Crooks (2012), *Thermodynamics of Prediction*, PRL 109, 120604](https://arxiv.org/html/1203.3271v3) | Full v3 obtained; setup and Eqs. 11–17 examined. Metadata checked through arXiv and Emergent Mind. |
| [Berezovski (2023), *Constitutive Modeling with Single and Dual Internal Variables*, Entropy 25, 721](https://pmc.ncbi.nlm.nih.gov/articles/PMC10217598/) | Full text obtained; Sections 3–5 examined. Modern constitutive development; historical claim linked to original above. |

The mathematical arguments are provided directly. Accompanying computational checks test geometric identities, distances, complementarity, finite response sufficiency, and scaling signs; they do not establish the physical applicability of assumptions.

## 18. Candidate next canonical document: minimal foundation

**Candidate title: Height orientation and interpretive scope**

For each independently supplied fixed axiom \(A\), Obelisk height is oriented from material at \(h=0\) toward constitutive at \(h=1\). This assigns semantic direction to the fixed geometry. It does not by itself assign a physical or informational quantity to intermediate height.

Writing \(D=1-h\), the interior section has radius \(D\). Within the envelope derived from two-setpoint admissibility, its Euclidean area fraction is \(D^2\), and the complementary exterior fraction is \(1-D^2\). These describe geometric extent. They do not by themselves specify probability, entropy, storage, processing, response capacity, or degree of abstraction.

The apex designates \(A\). Interior sections converge geometrically to it; the admissible exterior does not collapse to it. Physical operativity of \(A\), relationships between fields, and laws of response require separate specification.

Intermediate interpretations may be investigated through independently stated measures, states, observations, constitutive relations, and dynamics. They remain conditional extensions until their assumptions and consequences are established. No exclusive assignment of storage or activity to either field follows from the orientation.

## 19. Candidate next canonical document: conditional stronger interpretation

**Candidate title: Material realization and response-sufficient description**

For a specified physical realization compatible with an independently supplied fixed axiom \(A\), a material-to-constitutive continuum is a height-indexed family of descriptions \(T_h\), evaluated against a declared family of admissible inputs and future responses.

For \(h_2\ge h_1\), \(T_{h_2}\) must be obtainable from \(T_{h_1}\) by a specified reduction. A reduction is exactly constitutively sufficient when states it identifies have identical response laws under every declared input. Approximate sufficiency requires a declared metric and proved error bound.

Height calibration must be supplied by the realization—for example by physical scale \(L(1-h)\), relaxation relative to observation time, or an independently justified resolution rule. Homothetic uniform diffusion with appropriate decoupling or a proved reduction estimate gives unresolved relaxation proportional to \((1-h)^2\). Homogeneous independent nuisance storage can give retained nuisance information proportional to \((1-h)^2\). These are distinct conditional laws, not interchangeable definitions.

The constitutive endpoint refers to a limiting response-sufficient description conditional on \(A\). A nontrivial state retained there is represented separately from the geometric point. \(A\) is not inferred, optimized, or replaced by the reduction.

This interpretation applies only after a realization supplies state and response spaces, inputs, reduction maps, height calibration, and proof of exact or controlled approximate sufficiency. The present investigation supplies examples and criteria; it does not establish these conditions for the unspecified Obelisk fields.


