# Geometric dynamics: investigation against the mathematics and 2031

2026-11-16. Research outside canon. Derivations and conditional constructions,
not adopted field laws. No novelty claim. External theorem claims and proof
coverage are recorded separately in [the external audit](geometric-dynamics-external-audit.md).

## 1. Results of this investigation

The session contains useful mathematics, but several proposed conclusions need
repair. The main results of the present investigation are:

1. The cone-to-half-ball map preserves unsigned bulk volume off its collapsed
   boundary fibers. It does not preserve arbitrary boundary information, and its
   Cartesian orientation is reversed. The two fields do not become two quantum
   sectors through this map.
2. The radial Feller calculation survives: all Petz Laplace–Beltrami radial
   diffusions have an accessible outer endpoint; the stated Lebesgue-reversible
   version has an entrance endpoint. These are different generators. Neither
   result settles the missing equator or a field coupling law.
3. Under a smoothing, irreducible reflecting diffusion, singular invariant
   probabilities cannot rescue the free-exterior stationary-density no-go.
   Contracting feedback changes the dynamics, which is why it can have a
   stationary probability.
4. Exact overlaps can lose symbolic history while leaving an absolutely
   continuous, full-dimensional stationary law. An explicit three-map example
   below proves this without a recent dimension theorem.
5. For finite-rate Poisson resets combined with positive-time smoothing,
   every invariant probability is absolutely continuous. There is no positive
   noise threshold for absolute continuity in that class: any positive elliptic
   diffusion suffices. Existence, density regularity and small-noise asymptotics
   remain separate questions.
6. An explicit closed-loop model joins writable memory, pooled acquisition and
   predictive relevance. Four masks recover its association parameter, with a
   finite-window guarantee. It also exposes the extra assumptions and the
   difference between a release forecast and control under new writes.
7. The useful 2031 target is a stable predictive reduction that can actually be
   acquired. Exact observability alone is inadequate; a quantitative conditioning
   bound is needed. Geometry-specific advantage is a separate question.

## 2. Evidence and coverage

The supplied archive is preserved as `history/GEOMETRIC_DYNAMICS.zip` in the
[cold snapshot](archive/README.md#source-keys), source G1, SHA256
`0ab3ddc95e184742463c147ae5979a824ac0bd600876e1328226df4d6b24a5b4`.
All 23 entries in its internal checksum manifest matched. Its seven user turns
and visible replies were read; historical instructions were treated as data.

The archive omits research-tool reports and uploaded attachment bytes. A search
of the historical repository recovered a pasted report and the earlier
external-results screen in
`/Users/will/Developer/obelisk/research/handoffs/external-math-passes-20261113/20261113-external-math-passes.md`:
step 468, lines 3346–3545 (Cone–Bloch report), and step 484, lines 3732–4102
(external-mathematics report). Its adjacent `PROVENANCE.md` records the paste
history and identifies surface-store assumptions introduced by the earlier
advisor. Those assumptions are not current canon.

The referenced SSEP audit is also preserved in the cold snapshot as source P1,
`history/INVESTIGATOR_ARCHIVE/record/turns/turn_011.md`.
The 16,081-byte attachment behind turn 6's “1+1=3” request was not recovered.
Its missing contents have not been reconstructed from the last summary.

| Session material | Investigation here |
|---|---|
| Turn 1: geometry, metrics, folding, modes, thermodynamics | §§3–7 |
| Turn 2: corrections and general Petz claim | §§4, 6–7 |
| Turn 3: exact overlaps and quasi-Riemann | §8 and external audit |
| Turn 4: external mathematics, recovered earlier report | External audit; §8 constructs and tests its proposed bridge |
| Turn 5: Min, Acq, SSEP and finite acquisition | §§9–11; external audit |
| Turn 6: research request and unavailable attachment | Visible request covered by §§9–11; attachment remains unavailable |
| Turn 7: logarithmic scale and order-dependent memory | §§3, 9, 11 |

Current authorities are [geometry](../canon/geometry.md),
[reference](../canon/reference.md), [fields](../canon/fields.md),
[state](../canon/state.md), and [measurement](../canon/measurement.md).
The archive's `C` denotes an exterior shell; canon's `C` denotes the cone.
Below write `E_cell` for the shell and `Γ` for the interface. Write `Ψ` for the
half-ball map, reserving `Φ` for the canonical meridional swap.

## 3. Geometry: exact identities and actual losses

Put `D=1-h`, `ρ=sqrt(r²-D²)` and

`Ψ(r,θ,h)=(ρ cos θ,ρ sin θ,D)`, on `0<D≤r≤1`.

Then `|Ψ|=r`. The matrix `ρ_Q=(I+Ψ·σ)/2` has eigenvalues `(1±r)/2`,
determinant `(1-r²)/4`, and entropy `H₂((1+r)/2)`. These are matrix identities
for this assigned representation. They introduce no quantum dynamics or
measurement protocol, and the same matrix is not a state for `r>1`.

Off `Γ`, `∂ρ/∂r=r/ρ`, `∂ρ/∂h=D/ρ`, `∂D/∂h=-1`. Consequently

`det ∂(R_x,R_y,R_z)/∂(r,θ,h)=-r`.

The input Cartesian-to-cylindrical determinant is `r`, so the Cartesian
determinant is **−1**, not +1. Its absolute value is one. This preserves
unsigned volume and, where defined, differential entropy for absolutely
continuous densities under the almost-everywhere bijection. It says nothing
about densities relative to a different metric volume.

Every circle `r=D` maps to the single axis point `(0,0,D)`. A measure with mass
on `Γ`, or an angular boundary readout, can lose information there. This is
exactly the degenerate set identified in [S10, Theorem 3](../sources/S10_fundamentals_SUBMISSION.md).
An almost-everywhere statement for bulk Lebesgue measure cannot remove it from
an acquisition problem concentrated on the boundary.

The upper hemisphere has `D>0`; its equatorial disk is omitted. On `r=1`, the
angular-height map preserves the area form up to orientation and conventional
symplectic normalization. That tangential fact supplies no normal dynamics.
The full unit cylinder has area `4π`, but it is not the shell domain of `Ψ`:
the shell closure has outer cylinder, top disk and conical boundary, of total
area `π(3+sqrt(2))`. The original whole-cylinder/sphere area equality does not
prove a boundary-area-preserving map. Fubini–Study area also depends on its
normalization and is not automatically the unit sphere's Euclidean area.

The canonical swap `Φ:(r,D,θ)↦(D,r,θ)` is an involution on its declared
off-axis domains, preserves meridional area and has three-dimensional unsigned
volume factor `D/r`. It is not a 3D Euclidean isometry or a bulk-volume symmetry.

Finally, the proposed relational coordinate is already expressible through
canonical scale coordinates:

`ℓ=log(r/D)=s(a)-s(b)`, with `a=h`, `b=1-r`.

It is nonnegative, zero on `Γ`, and invariant under apex-centered contraction
because both numerator and denominator scale by the same factor. Meanwhile
each endpoint's `s` shifts by `−log c`. Thus `ℓ` is a logarithmic endpoint
separation, not an intrinsic chronological clock. Under normalized *Euclidean
volume*, `D/r` is uniform and `ℓ` has an exponential law; S10 derives this
coordinate fact and expressly does not adopt it as a law of the fields.

## 4. Diffusion: the full generator determines the endpoint

Use generator `L=Δ_g`; using `Δ_g/2` changes time scale, not endpoint type.
For a rotational metric `g=A(r)dr²+B(r)dΩ²`,

`L_rad f = [1/(sqrt(A) B)] d_r[(B/sqrt(A)) f']`.

Thus a scale density and speed density are

`s'=sqrt(A)/B`, `m'=sqrt(A) B`.

For a normalized symmetric operator-monotone function `f`, choose the common
Bures normalization

`A=1/[4(1-r²)]`,

`B_f=r²/{4(1+r)f[(1-r)/(1+r)]}`.

All the metric examples below use this same radial normalization. This avoids
the recovered report's harmless but potentially confusing factor-four switch
between Bures and BKM conventions.

### 4.1 Every Petz Laplace–Beltrami radial endpoint is accessible

Metric monotonicity under the depolarizing channel implies `B_f(r)` is
nondecreasing: apply the channel scaling radius `r₂` to `r₁` to an angular
tangent vector, for `0<r₁<r₂<1`. Near `1`, `B` is bounded below by a positive
constant, so the scale tail is finite. More precisely,

`m'(x) ∫_x^1 s'(y)dy ≤ sqrt(A(x)) ∫_x^1 sqrt(A(y))dy = O(1)`.

The Feller accessibility integral is therefore finite. The endpoint is regular
when `∫^1 sqrt(A)B dr` is finite, and exit otherwise. The complementary entrance
test is finite in the first case and infinite in the second. No endpoint
asymptotic for a particular operator-monotone function is needed for the
accessibility assertion.

| Metric | `B(r)` in the common normalization | Type of `r=1` for radial LB diffusion |
|---|---|---|
| Bures | `r²/4` | Regular |
| BKM | `r atanh(r)/4` | Regular |
| Wigner–Yanase | `(1-sqrt(1-r²))/2` | Regular |
| Maximal Petz | `r²/[4(1-r²)]` | Exit |

For Bures, distance from the center to the pure boundary is
`∫₀¹ dr/[2sqrt(1-r²)]=π/4`. Reachability does not specify how to continue a
regular diffusion after it reaches the endpoint: reflection, killing and other
extensions are extra choices.

### 4.2 Lebesgue-reversible mobility gives a different answer

Declare instead the diffusion reversible relative to Euclidean Bloch volume,

`L f = div_R(g⁻¹ grad_R f)`.

Its radial generator is

`L_rad f = (1/r²)d_r[4r²(1-r²)f']`
`          =4(1-r²)f''+(8/r-16r)f'`.

Here `s'=1/[4r²(1-r²)]` and `m'=r²`. For `ε=1-r`, scale diverges
logarithmically, while the entrance integral has integrand of order
`ε·ε⁻¹=1`. Hence the endpoint is **entrance**: it cannot be hit from the
interior in finite time. This computation is independent of `B_f`.

It is a valid candidate mobility law, not confinement derived from geometry.
It also need not survive an added drift. If a smooth extra radial drift tends
to `β` at the endpoint, the asymptotic scale density becomes
`ε^(−1+β/8)`. A positive outward endpoint drift changes it to an accessible
endpoint: regular for `0<β<8`, exit for `β≥8`. For `β≤0` it remains entrance.
This statement assumes regular lower-order remainders consistent with that
smooth drift, rather than arbitrary oscillatory perturbations.

For Poincaré normalization `g=4(dr²+r²dΩ²)/(1-r²)²`, scale and speed behave
as `ε` and `ε⁻³`. The accessibility integrand behaves as `ε⁻¹`; the entrance
test also diverges. The endpoint is natural.

### 4.3 The other boundaries and other flows remain separate

At `0<D<1`, away from endpoints, the Bloch axis is a codimension-two polar
set for these smooth elliptic Cartesian diffusions. A trajectory starting off
the axis does not hit it. Original flat cylindrical diffusion can hit the
codimension-one cone surface. These cannot be combined into one arriving-flux
engine without changing the generator or introducing a jump/coupling law.
Starting a lifted process on a collapsed fiber also needs a rule for its angle.

At interior radii the omitted plane `D=0` is accessible. A radial classification
does not complete a half-ball process. Pure x-dephasing sends `D` to zero;
it need not make it negative. A π rotation around the x-axis sends `D` to
`−D`. Thus a generic CPTP map does not preserve the open upper half-ball.

For a deterministic metric gradient flow, `r_dot=−A⁻¹∂_r F`. If the force
is bounded near `1`, `|r_dot|≤C(1-r)`, and a Grönwall bound prevents finite-time
arrival. A singular force can change this. Brownian reachability and gradient
flow reachability are different questions. The Wasserstein flow of entropy
also depends on its reference measure and on the selected mobility.

## 5. Projection, dephasing and symmetry

A many-to-one map `q` defines autonomous Markov dynamics for all preparations
only if `P_u(x,q⁻¹(B))` depends on `x` through `q(x)` for every allowed action
and measurable target set. In a well-posed diffusion formulation this is
`L_u(f∘q)=(L̄_u f)∘q`, with compatible domains/boundary conditions. This is
lumpability, proved in finite form in [predictive-state.md](predictive-state.md).

Idempotence alone is insufficient. For a linear quantum reduction `E`,
`E L=E L E` is the condition that the reduced derivative depends only on `Eρ`.
The stronger `E L=L E` respects the projection in both directions, including
invariance of its range. The earlier report's commutation condition is
sufficient but should not be presented as necessary for every autonomous
reduction. A topological non-invertible defect requires additional fusion and
deformation structure. No such structure is obtained from a geometric fold.

For finite classical variables `Z=q(X)`, the information lost for a specified
future target is exactly `I(Y;X)-I(Y;Z)=I(Y;X|Z)`. This differs from loss of
all state information, `H(X|Z)`. Neither is determined by two arms being added.
For general measures, use relative-entropy disintegration with the necessary
absolute-continuity/regular-conditional-probability hypotheses, rather than
subtracting differential entropies across dimensions.

For qubit dephasing `Δ`,

`D(ρ || Δρ)=S(Δρ)-S(ρ)`.

Indeed `log Δρ` is diagonal, so `tr(ρ log Δρ)=tr(Δρ log Δρ)`; the identity
follows directly, with the support convention at zero eigenvalues. Here the
increase is `H₂((1+D)/2)-H₂((1+r)/2)≥0`.

No fixed recovery channel acting only on `Δρ` recovers all input states:
the distinct pure ±x states both dephase to `I/2`. A retained environment or
restricted preparation family can change recoverability, but is extra access.
Entropy increase under dephasing alone is not a heat or work balance.

## 6. Exterior confinement, rotation and stationary measures

For a stationary nonnegative `u` in the region `r>1`, suppose the dynamics is
source-free constant-coefficient diffusion, periodic in angle, with no normal
flux at both height endpoints. Purely azimuthal conservative advection may
also be present. Integrating the equation in angle and height gives

`ū''+(1/r)ū'=0`, hence `ū=A+B log r`.

Nonnegativity for all large `r` and integrability of `∫₁∞ ū(r)r dr` force
`A=B=0`. Nonnegative `u` is then zero almost everywhere there. This proof
controls all modes at once, since `|u_m|≤u_0`.

The qualifier on the vertical boundary is essential. With absorbing height
ends, `u(r,h)=K₀(πr)sin(πh)` is a positive decaying stationary exterior
solution with supplied inner-boundary data. The modified Bessel equation
makes `Δu=0`, and its large-radius exponential tail is integrable. It is a
driven stationary exterior, not a source-free equilibrium of the entire
absorbing system: flux enters at the inner boundary and leaves through the ends.

For a reflecting conservative diffusion on the connected full exterior with
positive-time absolutely continuous, strictly positive transition kernels,
there is **no singular invariant probability escape**. If `μ` were invariant,
`μ=μP_t` would have a density for every `t>0`, positive in the outer region;
the preceding stationary argument excludes that density. The heat-kernel
assumptions must be checked for the chosen process and boundary completion.

For the flat Laplacian, an angular mode sees `−m²/r²`, not `−m²/ρ²`.
Smooth fields extending to a regular axis have modes vanishing to order
`|m|` there. The canonical exterior has no axis below the apex, and an apex
corner need not have such a smooth extension. The centrifugal term neither
creates a singular barrier at generic points of `Γ` nor selects `r=1`.

Harmonic exterior tails `r^{−|m|}` are amplitude-L¹ integrable only for
`|m|>2`, and amplitude-L² integrable for `|m|>1`. A nonnegative scalar density
still faces the mean-mode obstruction. A signed or complex exterior mode
requires a compatible interior/boundary problem before it is a global bound
state. Angular momentum is not itself an attractive potential.

Pure tangential advection or conservative angular diffusion integrates out of
the radial mass balance. Tangential drag can confine only through an additional
normal force, sink, potential or coupled field response. Damped waves and
complex Ginzburg–Landau models can alter the tail equation through frequency,
dispersion, gain/loss and nonlinear terms; no existence or stability theorem for
a conical dissipative soliton follows until those coefficients and conditions
are given. This branch remains an explicit model-selection problem.

## 7. A consistent thermodynamic calculation

The report asks for an exact balance without specifying enough response laws and
parameters to determine a unique one. Here is a conditional balance showing what is
needed. On a bounded bulk domain Ω with coupled surface Γ, declare

`F[u,σ]=∫Ω [u(log(u/u_ref)-1)+α u s_Q] dx + ∫Γ f(σ)dS`,

with fixed positive `u_ref`, prescribed `s_Q`, and sufficient regularity for
the operations below. For the qubit interpretation `s_Q` is defined only in
the positive-state domain. This functional is a chosen free energy; no
temperature, energy units or sign of `α` is supplied by geometry.

Let `μ_b=log(u/u_ref)+αs_Q`, `μ_s=f'(σ)`,
`J=−u M grad μ_b`, `J_s=−m_s grad_Γ μ_s`, and let the outward bulk flux
into Γ be `j=κ(μ_b−μ_s)`, with positive-semidefinite `M` and nonnegative
`m_s,κ`. Impose `u_t=−div J`, `J·n=j`,
`σ_t=j−div_Γ J_s`, and no other fluxes. Integration by parts gives

`dF/dt = −∫Ω u grad μ_b·M grad μ_b`
`        −∫Γ m_s |grad_Γ μ_s|² −∫Γ κ(μ_b−μ_s)² ≤0`.

External driving, other boundary fluxes and reservoirs add their explicit work
or chemical-potential terms. Adding `−λσ` to the surface equation contributes
`−λσ f'(σ)`; it is not automatically nonpositive for an arbitrary free energy.
A reservoir reaction specified by a chemical-potential difference gives a
consistent alternative. A reflection fraction `R(σ)` alone specifies none of
these response relations.

There is no positive geometry-only minimum steady power: rescaling every
kinetic rate and driving flux by `c>0` preserves a stationary profile while
rescaling its maintenance power by `c`. A fixed rate, throughput, deadline or
other operational constraint is needed to obtain a nonzero lower bound.

An integrable reference probability can be chosen on an unbounded domain,
e.g. a normalized decaying function. It is not an invariant equilibrium for
free diffusion merely because it is normalized. A confining potential or
different dynamics is required for that claim. The surface-store construction
here is a conditional example answering the old prompt, not a model adopted
for either canonical field.

## 8. Contracting feedback: a legitimate construction and two repairs

### 8.1 An explicit CPTP realization of a scalar Cantor subsystem

Fix `0<δ<1/2`, and let `τ_i` be diagonal qubit states with Bloch z coordinates
`z_0=δ`, `z_1=1−δ`. Define

`E_i(ρ)=(1/3)ρ+(2/3)τ_i`.

Each map is CPTP: it is a convex combination of the identity and a replacement
channel. Independent fair choices give the scalar recursion

`z'=(1/3)z+(2/3)z_i`.

Both maps preserve `J=[δ,1−δ]`. After an affine change of variable this is
the middle-thirds Cantor system, with its classical stationary law of dimension
`log 2/log 3`. Contractivity proves uniqueness of the invariant law. This example
needs neither the general exact-overlaps theorem nor a new quantum-capacity
theorem. It demonstrates that the proposed scalar bridge can be made explicit.

There is a consequential limitation: transverse Bloch components multiply by
`1/3` on every update. Any stationary law has zero transverse component. Its
inverse image under Ψ lies on the collapsed cone boundary; its angle is not
determined. An independent uniform angular lift is a separate classical
construction, not a consequence of these quantum channels.

For a classical lift, choose fixed `r₀>1−δ` with `r₀≤1`, and send
`(z,θ)` to `(r₀ cos θ,r₀ sin θ,1−z)`. This product embedding has no collapsed
circles and is bi-Lipschitz using the circle's usual metric up to constants.
The Cantor law times uniform angle has dimension `1+log 2/log 3`, and is
stationary if the *separately declared lifted dynamics* preserves uniform
angle and applies the IFS to z. It does not describe the preceding CPTP maps,
which do not preserve that fixed radial cylinder.

### 8.2 Exact overlaps do not force a dimension drop below one

Consider three distinct maps and weights

`T_i(x)=x/2+i/4`, `i=0,1,2`, `p=(1/4,1/2,1/4)`.

They preserve `[0,1]`, and `T_0∘T_2=T_1∘T_0`. Let independent fair binary
digits be `B_k,C_k`, and use digits `D_k=B_k+C_k`. The stationary random series is

`X=Σ_{k≥1} D_k/2^(k+1)=(U+V)/2`,

where `U,V` are independent uniform variables on `[0,1]`. Thus its density is
`4x` on `[0,1/2]` and `4(1−x)` on `[1/2,1]`: an ordinary triangular density.
Its Hausdorff dimension is one.

At word length n, the random translation is the sum of two independent uniform
integers in `{0,…,2^n−1}`, divided by `2^(n+1)`. Its largest atom is `2^−n`
and its support has fewer than `2^(n+1)` points. Therefore

`n log 2 ≤ H(G_n) ≤ (n+1)log 2`, so `h_RW=log 2`.

Meanwhile `H(p)=(3/2)log 2` and `χ=log 2`. There is positive symbolic
overlap-loss rate `(1/2)log 2` and no dimension deficit. This checks the
distinction the original report blurred when suggesting an observed dimension
drop simply from adding an exact word identity. The general dimension formula
contains an ambient-dimension minimum for a reason.

The identity `H(I^n)−H(G_n)=H(I^n|G_n)` is exact when `G_n` is the composed
map, a deterministic function of the iid control word. It measures loss in
that representation. A controller retaining the word has not erased it, and a
single observed endpoint `G_n(x₀)` may lose still more than the composed map.
No heat cost follows without a physical erasure protocol.

### 8.3 Positive-time smoothing removes singular stationarity at any noise level

Let `P_t` be a conservative diffusion semigroup on a declared domain and
reference measure m, such that `νP_t≪m` for every finite measure ν and every
`t>0`. Add state-independent resets at finite rate `λ>0`, with any Markov reset
kernel R, and suppose an invariant probability μ exists. Decomposing an interval
of length t by the last reset gives

`μ = e^(−λt) μP_t + ∫₀ᵗ λe^(−λs) (μR)P_s ds`.

Every term on the right is absolutely continuous; the age-zero endpoint has
zero Lebesgue measure in the integral. Thus μ is absolutely continuous. One
can alternatively bound its singular mass by `e^(−λt)` and let `t→∞`.
With no resets, invariance under a smoothing diffusion yields the same result.

For elliptic diffusion with coefficient ε>0 and suitable boundary conditions,
the smoothing hypothesis holds however small ε is. The proposed positive
noise threshold for the singular/absolutely-continuous transition therefore
does not occur in this class. The zero-noise limit can still be singular;
density smoothness, concentration at finite resolution, spectral gaps and
convergence rates are more informative quantities to study. Degenerate noise,
boundary-sticking mass, explosion, or infinite-rate resets fall outside this
argument. Observing only immediately *after* resets is a different sampled
chain and can retain atoms; the theorem concerns the stationary continuous-time law.

## 9. A complete conditional write–acquire–predict construction

This is an existence construction joining the session's ingredients, not a
derivation of the canonical boundary law. It is intentionally explicit enough
to reveal which assumptions make the result work.

### 9.1 A closed loop writes hidden state

Let expressed controls/configuration be `(u,v)`, with hidden state `(z,ξ)`.
Initially `(u,v,z)=(0,0,0)` and `ξ∈{−1,+1}` is an unknown, retained coupling.
Declare allowed drives with `dz=ξ u dv`. The rectangle

`u:0→a; v:0→b; u:a→0; v:b→0`

returns the entire configuration and leaves `z=ξab`. The opposite orientation
leaves `z=−ξab`. This follows by integrating the two vertical segments; no
small-loop approximation is used. Declare persistence of z while clamped at
the returned configuration. Put `θ=tanh z`.

With known initial state and known coupling, the recorded controls determine
z, so a readout may add no information. Here ξ is deliberately uncertain,
and its prior and accessibility must be recorded. The example's additional
information comes from that unresolved response, not from withholding known
controller history.

### 9.2 A source law derives the association and four-mask contrast

In each window let source episodes form a Poisson process of known rate Λ.
Each episode selects one bin `i∈{0,1}` in one boundary group and one bin
`j∈{0,1}` in another, with

`p_ij(θ)=[1+θ(−1)^(i+j)]/4`.

Each group has fixed uniform one-bin marginals for every θ. Add independent
singleton Poisson backgrounds `b_0,…,b_3`, unknown but constant across a
four-setting acquisition block. Retain a detected opportunity independently
with a known attenuation `g_k∈[0,1]`. The only observation per window is
empty/nonempty. From the episode law, not by postulating a bridge matrix,

`log p_empty(g)=−b·g−Λ Σ_ij p_ij(g_i+g_{j+2}−g_i g_{j+2})`.

There are exactly two opportunities per episode, so this is exactly quadratic;
the higher-order burst corrections of Experiment 01 are absent in this model.
Its symmetric association matrix has cross-group entries `K_{i,j+2}=Λp_ij/2`.

Assume `Λ>0` and `0<h≤1`. Use four masks `g=h(e_i+e_{j+2})`, for
`i,j∈{0,1}`. Let their log-empty
probabilities be `v_ij`. Their balanced contrast is

`C=v_00−v_01−v_10+v_11=Λh²θ`.

All singleton backgrounds and marginal source terms cancel. This is an
explicit realization of acquisition access, with no pair labels exposed to
the observer. It requires common-episode paired emission, calibrated thinning,
stable source rate and within-block background stability. The cone alone
does not give any of those properties.

### 9.3 Finite windows and a deadline

Assume a certified lower bound `p_*≤min p_empty(g)` and independent windows.
For n windows per setting, Hoeffding plus a union bound gives all four
empirical probabilities within η with probability at least
`1−8exp(−2nη²)`. Choose `η≤p_*/2`. On that event the log error per setting
is at most `2η/p_*`, hence

`|θ_hat−θ|≤8η/(p_*Λh²)`.

For requested parameter error `e>0` and failure probability `0<δ<1`, it suffices to set

`η=min(p_*/2,p_*Λh²e/8)`,
`n≥log(8/δ)/(2η²)`.

Total acquisition is four settings and `4n` windows, not n windows. Define
the estimator on zero-count outcomes by clipping empirical probabilities to
`[p_*/2,1]`; this does not worsen its error on the good event. Clip θ_hat to
`[−1,1]` as well. This is a conservative sufficient budget, not an optimal one.
The reading must finish before the forecast deadline and before assumed drift
or hidden relaxation invalidates the frozen-state acquisition law.

Unknown efficiencies or arbitrary within-block drift need separate nuisance
analysis; they do not disappear because the ideal contrast cancels b. Unknown
Λ leaves a scale ambiguity for θ. A configuration-only source law gives the
matching no-go: identical returned configurations then produce identical
readings unless some other state-dependent channel is supplied.

### 9.4 Predictive relevance, including the recorded actions

Declare the future response `Y∈{−1,+1}` with `E[Y|z,ξ]=θ`, conditionally
independent of acquisition given hidden state. Once the four masks estimate θ,
the corresponding Bernoulli forecast has TV error at most `e/2` on the good
event, and expected bounded-loss error at most `e/2+δ` under the plug-in model.

To show joint information explicitly, take a fair prior on ξ and fixed known
loop orientation and area. Then θ is equally likely `±θ₀` conditional on all
recorded controls and configuration H. One ideal retained source pair has
signs `S_1,S_2` with `E[S_1S_2|θ]=θ`. Each sign alone is independent of Y
given H, but their parity V has

`Pr(V=Y|H)=(1+θ₀²)/2`,
`I(Y;V|H)=log 2−H₂((1+θ₀²)/2)>0` for `θ₀≠0`.

For `θ₀=1/2`, this is about `0.045566` bits. This ideal pair calculation
illustrates the shared-episode information; the actual four-mask instrument
above estimates the same parameter without returning either sign. The two
observation protocols should not be conflated in a cost comparison.

The conditional model has therefore supplied a complete positive chain:
configuration-returning write → retained hidden difference → finite pooled
readout → specified predictive improvement. Removing the write coupling,
state-dependence of emission, episode pairing, or future dependence breaks a
different link. This explains the effect more precisely than noncommutation alone.

### 9.5 What the construction still does not establish

θ suffices for the declared frozen-state release forecast. It is not necessarily
sufficient for new interventions: states with the same z and different ξ
respond differently to a later rectangle. A reusable controlled summary must
retain ξ or a suitable belief over it as well. The example shows both why
memory can help prediction and why task-specific sufficiency is weaker than
autonomous multiscale dynamics.

It is not yet a learning agent under canon's target-pattern definition. It has
no theorem of adaptation toward a target, generalization, or work efficiency.
It is generic: assign the same two groups and source law to a non-conical
network and every calculation is unchanged. That does not erase its value as
a transferable mechanism, but excludes a claim of cone-specific advantage.

## 10. The recovered SSEP result: what can actually be used

The historical audit concerns a cycle with exclusion swap rate
`κ_N=N²/(4π²)`, finitely many slow Fourier modes, finitely many forecast times,
and smooth tests with three bounded derivatives. Its claimed averaged
conditional prediction bound is

`C_{J,L,T}[N^−1/2+log(2+N)/N+b+exp(−cK²τ)/K²+1/(NK)]`,

with spectral separation such as `4J≤K≤N/8`. Its final wording does not claim
TV convergence, exact lumpability, minimax optimality or a cone realization.

The central algebra rechecks. For deterministic initial occupations, with
`p_i=Eη_i` and connected covariance `c_ij`,

`p_dot=κ_N Δ_discrete p`,
`c_dot=L^(2)c−κ_N 1_{i~j}(p_i−p_j)²`, `c(0)=0`.

The negative source is obtained by subtracting the independent product-mean
equation from the exact two-particle equation. The checker verifies it for
every deterministic configuration on N=4,6 and an additional nonproduct
preparation in each size: 1,077 exact covariance identities.

The reported heat-gradient and reflected-separation estimates have the right
scaling: integrating their product yields `O(log N/N)` for the cumulative
covariance contribution. The concentration step requires preservation of
strong Rayleigh structure from a deterministic fixed-particle start and the
full Hamming-Lipschitz concentration result, not merely negative covariance.
The original arbitrary-initial-law extension averages uniform deterministic-
start estimates; it does not assert that correlated mixtures are strong Rayleigh.

An exact obstruction survives: at a deterministic configuration,
`η_i(1−η_i)=0`, so the instantaneous heat-mobility replacement is zero.
An alternating state has nonzero microscopic quadratic variation equal to
the first-mode eigenvalue in the audit's normalization. Thus instantaneous
replacement is false; the argument needs its integrated initial-layer bound.

At finite N the exact slow-mode law has finite support, while a nondegenerate
Gaussian law assigns that support zero mass. Their TV distance is one. A
smooth-test theorem cannot be converted to a TV forecast guarantee without
additional observation smoothing or a different target. Fourier aliasing,
PSD projection of reconstructed covariances and quantization remain essential.

This investigation re-derived the covariance identity, checked the key
counterexample and reviewed the proof dependencies. It did not independently
certify all uniform heat-kernel constants, the entire multitime Gaussian
comparison and the quantized decoder estimates. The complete historical
bound remains a candidate theorem package for those remaining obligations.
Its useful structural lesson is controlled influence of discarded modes on
the chosen future observable, rather than loss of all microscopic memory.

## 11. A more exact 2031 synthesis

### 11.1 Acquisition must preserve predictive distinctions stably

Let W be a finite-dimensional space of admissible hidden differences. Let
`O:W→R^p` be the population observation map and `P:W→R^q` a linear future
response map. A predictor factoring through O exists exactly when

`ker(O|W) ⊆ ker(P|W)`.

**Proof.** Necessity follows from two differences with the same observation.
For sufficiency define `D(Ow)=Pw`. The kernel condition makes this well-defined
and linear on `O(W)`; extend it linearly to the observation space. ∎

This is the linear principle already present in S9's declared-bridge result.
Using Euclidean norms, it becomes operational only with its condition number:

`γ=sup_{w: Ow≠0} ||Pw||/||Ow||`.

Set `γ=0` in the trivial case `O=P=0`. Otherwise, under the kernel condition
in finite dimension, γ is finite: restrict to the
orthogonal complement of ker O, where O is injective with positive smallest
singular value. Observation error η then gives predictive error at most γη
when the decoder uses projection onto `O(W)`. Near an unobservable direction,
γ can be enormous even though exact identifiability holds. This is where
noise, window budgets and deadlines enter the theorem.

In general nonlinear form, the future-response law must be constant on each
observation fiber. If two states have identical acquisition law but future laws
separated by TV distance d, any one forecast based on that common information
has worst-state TV error at least `d/2`, by the triangle inequality.

### 11.2 Scale composition must involve dynamics, not just coordinates

The canonical contraction is an injective coordinate transformation into a
proper subregion; it is not by itself a lossy coarse-graining. A predictive
scale reduction needs a state map q, transformed action meanings and a reduced
kernel satisfying `q_*P_u ≈ P̄_u q`, with target preservation and an error norm.
The finite-state [predictive-state note](predictive-state.md) proves the exact
criterion and the `Tε` path bound under a uniform per-step TV defect.

If acquisition decodes the correct initial summary with probability at least
`1−δ`, the same coupling gives a target-path error at most
`min(1,δ+Tε)`. This combines an actual acquisition guarantee with closure.
It assumes the same allowed summary-based policy in both models; a hidden-
state-dependent action is additional information and needs its own accounting.

Coordinate stability can also fail when transferring an external theorem.
For fixed `D>0`, Bloch points `(±ε,0,D)` are only `2ε` apart, but their
inverse images under Ψ have transverse coordinates
`(±sqrt(D²+ε²),0)` and remain nearly `2D` apart. The inverse is not uniformly
Lipschitz near the collapsed axis. An optimal-transport stability estimate in
Bloch coordinates therefore does not automatically control original angular
configuration error. An excluded neighborhood or a suitable quotient loss
must be declared.

### 11.3 Concrete direction after the investigation

The immediate mathematics is to combine a *derived observation law* and a
*specified future target* in one model, quantify γ or its nonlinear analogue,
and then test whether discarded state stays irrelevant under further allowed
actions. Section 9 is a complete elementary existence example; it is not yet
the canonical field mechanism. Experiment 01 supplies a different declared
burst source whose higher-order saturation, drift and calibrated access must
be retained when attempting this extension.

The IFS branch is mathematically viable, but its next useful quantities are
finite-resolution predictive error, acquisition cost and small-noise behavior,
not Hausdorff dimension alone. The metric branch is viable as a declared
mobility choice, but needs an equator rule and a legitimate two-field boundary
operation before it can support the proposed memory experiment.

For the 2031 vision, a transferable generic predictive structure is a success
in its own right. A 45° or cone-specific improvement must separately name the
geometric property used and survive an access-matched generic comparator,
as required by [FRONTIER §E](../FRONTIER.md).

## 12. Reproduction and remaining limits

Run `python3 2031/check_geometric_dynamics.py`. It uses only the standard
library and no downloaded code. It checks 18 coordinate cases, 16 metric
scale/speed identities, 18 exact four-mask constructions, the rectangular
writes and conditional joint-information example, eight exact IFS word-law
levels and the triangular invariant density, 1,380 small-cube noise bounds,
a correlated-input counterexample, and 1,077 exact SSEP covariance identities.
Float calculations have explicit tolerances; the loop, source-law, IFS word-law
and covariance identities use rational arithmetic.

The general proofs above do not follow merely from these finite checks.
No cited external paper has been fully independently proved or Lean-built in
this investigation. The missing turn-6 attachment remains unavailable. No
empirical system, canonical coupling, universal forecast engine, optimal
budget or geometry-specific acquisition advantage has been established.

## 13. A quantum operational completion of the cell chart

2026-11-17. This section derives consequences of the assigned Bloch
representation in §3 and supplies an explicit operational completion. It does
not adopt a law for the canonical interior or exterior field. The question is
mathematical; no claim here depends on experimental realization.

### 13.1 What is inherited and what is chosen

Write `Q(P)=(I+R(P)·σ)/2`, with

`R(P)=(sqrt(r²-D²) cos θ, sqrt(r²-D²) sin θ, D)`, `0<D≤r≤1`.

The image is exactly

`S_+={ρ≥0: tr ρ=1, tr(ρ Z)>0}`.

Off the conical boundary the inverse is `r=|R|`, `D=R_z`,
`θ=arg(R_x+iR_y)`. On the boundary, all angles at a fixed `D=r` have
the same image. Thus the quotient cell chart is a bijection with `S_+`;
the unquotiented boundary is not. This is an upper half of the qubit state
ball, with its equatorial disk omitted, not the whole state space.

Three operational conventions complete this representation:

1. Use the ambient algebra `M₂(C)`, its usual positive effects, and the Born
   pairing `tr(ρ E)`. This imports the standard quantum meaning of the matrix.
2. Use linear completely positive trace-preserving (CPTP) maps for deterministic
   processes; a process retaining a cell-chart output must preserve `S_+`.
3. For *separately declared subsystems*, use tensor products of their matrix
   algebras and allow joint density matrices subject to the stated local-domain
   constraint below. Independence is a property of a preparation, not of every
   joint state.

These conventions are a coherent choice, not a uniqueness theorem from the
geometry. In particular, one-point matrices do not select a tensor-product
factorization, a joint state, a Hamiltonian, or field coupling. Two overlapping
interval cells might instead describe observables of one underlying system.
Geometric adjacency and the two projections of one cell do not create two
independent quantum subsystems.

Canonical cells are fixed sites. An evolving matrix at a site is described by
an abstract copy of this parameter chart; changing its chart coordinates is
not motion of the canonical site. Assigning such a matrix-valued state space
to each selected fixed site is another part of this completion. If a matrix
is permanently fixed to `Q(site)`, there is only a static assignment.

The standard background for these conventions is the Born-rule description
of [measurements](https://quantum.cloud.ibm.com/learning/en/courses/general-formulation-of-quantum-information/general-measurements/formulations-of-measurements),
[Kraus and Choi channel representations](https://quantum.cloud.ibm.com/learning/en/courses/general-formulation-of-quantum-information/quantum-channels/representations-of-channels),
and [tensor products and reduced states](https://quantum.cloud.ibm.com/learning/en/courses/general-formulation-of-quantum-information/density-matrices/multiple-systems).
The chart-specific identities and domain conditions below are derived here.

### 13.2 Observables, effects and reconstruction

Every Hermitian qubit observable has the unique form

`O=a₀ I+a_x X+a_y Y+a_z Z`, with real coefficients.

Substituting the chart gives

`<O>_P=a₀+sqrt(r²-D²)(a_x cos θ+a_y sin θ)+a_z D`.

In particular,

`<X>=sqrt(r²-D²) cos θ`, `<Y>=sqrt(r²-D²) sin θ`, `<Z>=D`.

For a unit vector n, the two effects `(I±n·σ)/2` give probabilities
`p_±=(1±n·R)/2`. More generally, `E=e₀ I+e·σ` is an ambient quantum
effect exactly when `|e|≤e₀≤1-|e|`; a POVM is a collection of such positive
effects summing to I. The positivity requirement is on the full ambient qubit,
not merely the restricted preparations `S_+`.

The algebra is noncommutative: `[X,Y]=2iZ`, and cyclically. The three Pauli
expectations reconstruct the state and its cell chart (modulo boundary angle).
This is population-level tomography, requiring repeat preparations for
estimation; three single outcomes do not identify an arbitrary state.

Radius, departure, entropy and coherence are generally nonlinear statistics
of the state, not expectations of one fixed single-copy observable:

`r=sqrt(<X>²+<Y>²+<Z>²)`, `d=r-D`,
`tr ρ²=(1+r²)/2`, `4|ρ₀₁|²=(r-D)(r+D)`.

For example, the pure states with Bloch vectors `(±4/5,0,3/5)` each have
radius one, while their equal mixture has radius `3/5`. No fixed observable
can have expectation equal to r on this family, since expectations are affine.
With independently prepared copies, the swap observable W instead gives
`tr[W(ρ⊗ρ)]=tr ρ²`; radius can be inferred nonlinearly from that expectation.

### 13.3 Exact operations already present in the geometry

Let `Δ_z(ρ)=diag(ρ₀₀,ρ₁₁)`.

**Radial projection.** Canonical `P_r=(D,θ,h)` gives

`Q(P_r)=Δ_z(Q(P))`.

This is a CPTP map with Kraus operators `|0><0|` and `|1><1|`, equivalently
`Δ_z(ρ)=(ρ+ZρZ)/2`. The output retains `D>0`, so it is in `S_+`.
An equal mixture of the states at θ and θ+π implements the same channel.

**Vertical projection.** Canonical `P_v=(r,θ,1-r)` gives

`Q(P_v)=diag((1+r)/2,(1-r)/2)`.

This preserves spectrum, purity and entropy, but is not affine: both pure
states in §13.2 map to `|0><0|`, whereas their mixture maps to
`diag(4/5,1/5)`. It is a state-dependent diagonalization, not an allowed
deterministic channel on unknown inputs. A rotation selected using a supplied
classical description of the input is a different, controlled protocol.

The endpoints satisfy the exact coherence identity

`S(Q(P_r))-S(Q(P_v))=S(Δ_zρ)-S(ρ)=D_rel(ρ||Δ_zρ)`.

**Angle shifts.** For `θ↦θ+α`,

`Q(r,D,θ+α)=U_α Q(r,D,θ) U_α†`, `U_α=exp(-iαZ/2)`.

**Apex-centered contraction.** The canonical `T_c`, `0<c≤1`, sends
`(r,D,θ)↦(cr,cD,θ)`, so `R↦cR` and

`Q(T_c P)=c Q(P)+(1-c)I/2`.

This is precisely a depolarizing channel, with Kraus coefficients
`sqrt((1+3c)/4) I` and `sqrt((1-c)/4) X,Y,Z`. Its composition law is
`D_c D_b=D_(cb)`, matching the geometric contractions. At `c=0` its
limit is I/2, outside the open chart. Writing `c=exp(-s)` makes an additive
channel parameter; this does not identify s with canonical chronological time.

**Partial dephasing.** The channel

`E_η(ρ)=((1+η)/2)ρ+((1-η)/2)ZρZ`, `0≤η≤1`,

has the exact chart action

`D'=D`, `r'=sqrt(D²+η²(r²-D²))`, `θ'=θ`.

It interpolates from identity to the radial projection and stays in the cell
domain. At η=0 the angle becomes irrelevant.

The branch quotient `q(r,D,θ)=(max(r,D),min(r,D),θ)` from Shannon seams
is a different operation. It is identity on the exterior chart, and hence
cannot equal dephasing there. The matrix formula Q is not defined on interior
`r<D`; applying q before Q is a quotient encoding, not a channel acting on a
previously specified interior qubit. None of the quantum results identifies
branch-density contrast with off-diagonal coherence automatically.

### 13.4 Which channels preserve the cell domain?

A trace-preserving Hermiticity-preserving qubit map has affine Bloch form
`R↦TR+t`. It is a channel precisely when its Choi matrix

`J(E)=Σ_(i,j=0,1) |i><j| ⊗ E(|i><j|)`

is positive semidefinite and its output partial trace is I. Impose these
quantum conditions first; preservation of a half-ball alone is insufficient.
For example, angular reflection `θ↦-θ` is matrix transposition: it preserves
the whole cell chart, but its Choi matrix is the swap operator, with eigenvalue
−1 on the antisymmetric vector. It is not completely positive.

There is then an exact scalar test for staying in the cell chart. Set

`a=(T_zx,T_zy,T_zz)`, `b=t_z`,
`m=sqrt(a_x²+a_y²+min(a_z,0)²)`.

**Theorem.** A CPTP map preserves the closed upper half-ball iff `b≥m`.
It preserves the actual chart `S_+` iff

`b>m`, or `b=m` with `a_z≥0` and `a≠0`.

**Proof.** Only output z needs checking, since CPTP already preserves the
whole ball. It is `a·R+b`. On `|R|≤1, R_z≥0`, the minimum of `a·R`
is `-m`: if `a_z<0`, use `R=-a/|a|`; otherwise the infimum is attained
on the equatorial disk in the direction opposite `(a_x,a_y)`. The open
half-ball is dense in the closed one. If `b=m` and `a_z<0`, the zero
is attained at positive z, which fails. If `a_z≥0` and `a≠0`, all
positive-z inputs give strictly positive output at equality. If `a=0=b`,
the output lies on the omitted equator. These cases exhaust equality. ∎

In particular, the globally admissible single-qubit unitaries are exactly
the rotations around z (up to a global phase). For a unitary, T is a proper
rotation and t=0; the test forces its z row to be `(0,0,1)`. A different
unitary may be valid for a particular input without preserving all `S_+`.

Another admissible example is amplitude damping toward `|0>`:
`R'=(sqrt(1-λ)R_x,sqrt(1-λ)R_y,(1-λ)D+λ)`, `0≤λ≤1`.
This is allowed by the completion but not selected by the canonical geometry.

The preserving channels are closed under composition and probabilistic
mixtures. Selecting a particular generator or available control set remains
a model choice within this mathematically characterized class.

**Conditional measurements need a separate domain check.** Born probabilities
for every POVM are well-defined. But a retained post-measurement qubit need
not remain in `S_+`: the negative Z outcome is the south pole, and either X
outcome is on the omitted equator. Unconditioned Z measurement is nevertheless
the allowed radial projection. One may use measurements with classical output,
restrict retained outcome branches, or enlarge the state chart. Allowing all
unitaries and all mixtures would force the full Bloch ball, an explicit
extension of the current geometry. These are different operational choices.

### 13.5 Composition and the information absent from local cells

For n separately declared subsystem labels, take

`H_n=(C²)^{⊗n}`, `A_n=M₂(C)^{⊗n}=M_(2^n)(C)`,

`S_(n,+)={Ω≥0: tr Ω=1, tr(Ω Z_i)>0 for every i}`.

The last condition is exactly that every one-cell marginal belongs to `S_+`.
It is a convex, nonclosed restriction on joint states. Product preparation
and partial trace preserve this family. Local chart-preserving CPTP maps
preserve it: the acted-on marginal stays in `S_+`, and trace preservation
leaves other marginals unchanged. More general permitted deterministic
processes are joint CPTP maps preserving `S_(n,+)`.

For two cells every joint state has the expansion

`Ω=(I⊗I+Σ_i R_i σ_i⊗I+Σ_j S_j I⊗σ_j`
`                 +Σ_(i,j) C_ij σ_i⊗σ_j)/4`.

The two cell charts determine R and S. They do not determine the nine real
correlation coefficients `C_ij=<σ_i⊗σ_j>`, which must make Ω positive.
At pure marginal states positivity may fix the joint state uniquely; there
are nine additional ambient parameters, not nine freely variable parameters
for every choice of marginals. Independence is `C_ij=R_i S_j`.
Local Pauli measurement pairs determine these correlations at the population
level, giving ordinary joint tomography under the chosen Born rule.

A probability measure over product chart states gives

`Ω_μ=∫ Q(P₁)⊗...⊗Q(P_n) dμ(P₁,...,P_n)`.

This is separable by construction, even when μ has classical correlations.
Thus applying Q pointwise to a joint classical law does not manufacture
entanglement. The canonical `μ∈P(X_A)` leaves X_A unspecified and does not
select either this separable encoding or a general quantum joint state.

**Same local cells, different joint states.** Put `τ=diag(4/5,1/5)`,
represented by the conical-boundary cell `r=D=3/5`. All three of

`τ⊗τ`,
`Ω_class=(4/5)|00><00|+(1/5)|11><11|`,
`Ω_ent=|ψ><ψ|`, `|ψ>=(2|00>+|11>)/sqrt(5)`,

have the same local matrices τ. Their ZZ correlations are respectively
`9/25,1,1`; their XX correlations are `0,0,4/5`. The partial transpose
of Ω_ent has eigenvalues `4/5,1/5,2/5,-2/5`, proving entanglement:
the partial transpose of every separable state is positive. Both local cells
have zero basis coherence. Local endpoint separation therefore does not
measure entanglement between cells. The pair of local projections cannot
recover joint correlations.

### 13.6 An entangling operation that respects every local cell domain

There is an explicit nontrivial joint dynamics within this completion:

`U_CZ=diag(1,1,1,-1)`.

It commutes with `Z⊗I` and `I⊗Z`, so it preserves each local D exactly
for every joint input and maps `S_(2,+)` into itself. It is unitary and can
entangle initially independent cells. More generally every unitary diagonal
in the joint Z basis preserves all local D_i; products of `exp(-it J_ij Z_i Z_j)`
give a family of such couplings with freely chosen coefficients.

For a rational example, each input is the pure cell `r=1,D=3/5,θ=0`, with
state vector `(2|0>+|1>)/sqrt(5)`. The product vector and its CZ output are

`v_in=(4,2,2,1)/5`, `v_out=(4,2,2,-1)/5`.

The output coefficient matrix has determinant `-8/25`, so it has Schmidt
rank two and is entangled. Each output marginal is

`τ_out=[[4/5,6/25],[6/25,1/5]]`,

with `R_out=(12/25,0,3/5)` and `r_out=sqrt(369)/25`.
Both remain strictly within the cell chart. Their radial endpoints are
unchanged, their vertical endpoints change, and each local purity decreases
from one to `497/625`. The joint state remains pure. This demonstrates how
an allowed coupling can convert local purity/coherence into correlations.

This construction establishes the *possibility* of entangling cell registers.
Neither the choice of subsystem factors nor the CZ/ZZ coupling is forced by
shared setpoints or canonical fields. Retaining conditional measurement
outputs requires checking all remaining marginal domains as well; steering
can leave `S_(n,+)` even when unconditional evolution stays inside it.

### 13.7 Verification and result

Run `python3 2031/check_cell_quantum_structure.py`. The standalone stdlib
check verifies Pauli/Born reconstruction, the two projection identities,
nonaffinity of vertical projection, geometric channel identities and Kraus
completeness, the hemisphere test on extremal/equality cases, three distinct
joint states with identical marginals, a negative partial-transpose witness,
and CZ entanglement with both output charts valid. Matrix examples with real
rational entries use exact fractions; trigonometric cases have explicit
tolerances. Finite checks supplement the proofs and do not prove the general
channel classification by sampling.

The result is an explicit quantum operational model built on the existing
cell chart: observables, measurement probabilities, a characterized class of
domain-preserving channels, and a consistent entangling composition. The
geometry-to-channel identities are deductions. The ambient quantum rules,
subsystem assignment, selected interactions and general joint preparations
are declared completion choices. No unique quantum field theory or canonical
quantization follows from the chart alone.

## 14. Many small mass folds with exact Shannon accounting

2026-11-17. Explicit candidate encoding of a supplied probability law, using
the same Q map as §§3 and 13. It implements local binary folds before any
global reduction. This is not a diffusion equation or a claim that entropy
alone supplies a quantum phase.

The inputs are an admitted law P and a specified finite partition of its
configuration space. For a spatial-density realization, use masses integrated
against its declared reference measure; a density value is not itself a mass.
For an interval realization, bins and nested splits can be indexed by the
canonical boundary intervals. Fixed source addresses and the state-chart
coordinates assigned below are distinct, as in §13.1.

This builds on the weighted pair-split identity in
[Four-channel symmetry §4](four-channel-symmetry-decomposition.md#4-density-moments-and-four-amount-entropy-split),
the branch weights in [Shannon seams §8](shannon-seams.md#8-reflection-makes-logarithmic-length-a-calibrated-odds-term),
and the conditional-KL remainder in
[Information-map transforms §4](information-map-transforms.md#4-lossy-reduction-is-a-conditional-exponential-average).
The choice to encode mass and imbalance as r and D is made here, not asserted
to have been a prior canonical probability-coordinate identification.

### 14.1 An elementary small fold

At a node v, two child regions have masses `a_v,b_v≥0`, with
`0<m_v=a_v+b_v≤1`. Record which child is larger, and set

`r_v=m_v`, `D_v=|a_v-b_v|`, `h_v=1-D_v`.

Choose a phase θ_v; the source meridian supplies a possible geometric
convention, or θ_v=0 is an explicit fixed-phase preparation. Substitution in
the existing Q map gives, in the majority-first branch basis,

```
ρ_v = 1/2 [[1+D_v, 2 sqrt(a_v b_v) exp(-iθ_v)],
           [2 sqrt(a_v b_v) exp(iθ_v), 1-D_v]].             (14.1)
```

Indeed `r_v²-D_v²=4a_vb_v`. Its trace is one, determinant
`(1-m_v²)/4≥0`, and eigenvalues `(1±m_v)/2`. Thus (14.1) is an actual
qubit state. With `ε_v=+1` when the first child is at least as heavy and
`ε_v=-1` otherwise, both original masses are recovered exactly:

`a_v=(r_v+ε_v D_v)/2`, `b_v=(r_v-ε_v D_v)/2`.

The two projections now have a concrete mass interpretation: the vertical
endpoint retains the sum `m_v`; the radial endpoint retains the magnitude of
the imbalance. The retained orientation bit ε_v restores its sign. Erasing
ε_v would reproduce the original fold's loss of branch identity.

This operation is a definition on known or estimated classical probabilities.
Its square-root entries make it nonlinear in those probabilities; it is not
a fixed quantum channel taking an unknown diagonal input to a coherent state.
One prepares the state from the supplied parameters. Phases are assigned or
separately supplied, not estimated from Shannon entropy.

**Boundary cases.** Equal child masses give `D_v=0`, the equator excluded
by the strict canonical chart. Exact encoding therefore uses its closure
`0≤D≤r≤1`; this is an explicit boundary extension, not an epsilon perturbation.
A zero-mass node is omitted. If one child is zero, `D_v=r_v`, with no
off-diagonal coherence and no conditional Shannon entropy. Majority ties can
use either fixed orientation convention without affecting the recovered masses.

### 14.2 The Shannon quantity is determined by the endpoint ratio

The conditional majority probability and its minority complement are

`p_v=(1+D_v/r_v)/2`, `1-p_v=(1-D_v/r_v)/2≤1/2`.

The fold's conditional Shannon entropy and its contribution to the whole law
are respectively

`H_v=h₂(p_v)`, `I_v=m_v h₂(p_v)`.                           (14.2)

These are different from the encoded state's von Neumann entropy:

`S(ρ_v)=h₂((1+m_v)/2)`.

The difference is explicit. Let

`|ψ_v>=sqrt(p_v)|0>+exp(iθ_v)sqrt(1-p_v)|1>`.

Then `ρ_v=m_v |ψ_v><ψ_v|+(1-m_v)I/2`, precisely the canonical contraction
channel of §13.3 applied to a normalized conditional pure state. The term I/2
is the matrix representation's depolarizing component, not an assertion that
unobserved source probability is uniform. If mass is stored separately, one
can prepare `|ψ_v>` directly instead. Its branch measurement has Shannon
entropy H_v; its von Neumann entropy is zero. Recovering that pure state from
an unknown ρ_v is not accomplished by a universal inverse channel.

In the logarithmic coordinates already used in the repo, for D_v>0,

`ell_v=ln(r_v/D_v)`, `H_v=h₂((1+exp(-ell_v))/2)`.

Thus the local Shannon number has an exact relative-coordinate formula.
At a balanced split, `ell_v→∞` and H_v→1; at a deterministic split,
`ell_v=0` and H_v=0. Here these are *probability-calibrated chart coordinates*,
not an identification of every pre-existing cell's geometric span with entropy.

### 14.3 A tree of small folds reconstructs the finite law

Let a binary partition tree terminate in the disjoint grains G_i, with
`P(G_i)=w_i` and `Σ_i w_i=1`. Store one fold state and orientation per
positive-mass internal node, together with the tree and source addresses.
Then

`H(w_1,...,w_N)=Σ_(internal v) m_v h₂(p_v)`.              (14.3)

**Proof.** For any child masses a,b with m=a+b,

`-a log₂ a-b log₂ b=-m log₂ m+m h₂(a/m)`.

Apply this at every node. Internal `-m log₂ m` terms cancel; the root
term is zero because m_root=1. Only the leaf entropy remains. The orientation
does not affect h₂, but it does affect reconstruction of labeled leaves.

There is no independence assumption: a sampled leaf corresponds to a path,
and its probability is the product of *conditional* branch probabilities
along that path. Probabilities at mutually exclusive nodes are not independent
events. Masses sum to one at a complete tree level, not across all internal
nodes at all depths. The right side of (14.3) is a chain-rule sum, not a sum
of independent-qubit entropies. Exact state descriptions reconstruct w;
one finite register copy cannot reveal arbitrary real-valued weights exactly.

For a second positive law Q on the same tree, use original branch ordering
and put `α_v=P(v0|v)`, `β_v=Q(v0|v)`. Telescoping path likelihood ratios gives

`KL₂(P||Q)=Σ_v P(v) KL₂(Ber(α_v)||Ber(β_v))`.             (14.4)

This retains signed likelihood ratios in addition to entropy: h₂(p)=h₂(1-p)
alone cannot recover the direction of a probability contrast.

For any pruning whose retained terminal blocks are K, the exact losses are

`H(X)-H(K)=Σ_k P(k) H(X|K=k)`,

`KL₂(P||Q)-KL₂(P_K||Q_K)`
`    =Σ_k P(k) KL₂(P(.|k)||Q(.|k))`.                      (14.5)

The lost terms are precisely the fold contributions below that cut. This is
an explicit refinement criterion: retain or refine subtrees contributing to
the specified entropy or likelihood-comparison budget. It does not recover
within-grain structure that was absent from the initial partition.

Example: leaf masses `(0.4,0.2,0.3,0.1)`, paired consecutively, give

| Fold | Child masses | (r,D) | Weighted Shannon contribution, bits |
|---|---|---|---|
| First small pair | (0.4,0.2) | (0.6,0.2) | `0.6 h₂(2/3)=0.5509775004` |
| Second small pair | (0.3,0.1) | (0.4,0.2) | `0.4 h₂(3/4)=0.3245112498` |
| Root | (0.6,0.4) | (1,0.2) | `h₂(3/5)=0.9709505945` |

The sum is `1.8464393447` bits, exactly the four-grain entropy. Keeping only
the root loses `0.8754887502` bits of branch detail. The three radial endpoints
coincide but their vertical endpoints differ; the two endpoints together are
needed to recover the three relative split probabilities. Relative to uniform
leaf masses, (14.4) gives `KL₂(P||uniform)=2-H(P)=0.1535606553` bits.

### 14.4 Folding extended grains of the actual mirror field

The preceding binary-tree construction needs only masses. There is also a
direct field realization using the repo's half-density (`s=1/2`) representation
in [Four-channel symmetry §3](four-channel-symmetry-decomposition.md#3-volume-jacobian-mirrormeasure-and-power-s-field-mirrors).
Assume a normalized density f with respect to cylindrical volume and no mass
on the fixed seam or excluded axis. On the quotient y=(u,v,θ), u>v>0, define

`a(y)=u f(u,v,θ)`, `b(y)=v f(v,u,θ)`.

These Jacobian-weighted branch amounts are exactly Shannon seams' weights;
integrate against `dy=du dv dθ`. Choose the relative amplitude phase χ(y)
explicitly (for example χ(y)=θ). Partition the quotient into grains G_j and set

`A_j=∫_(G_j) a dy`, `B_j=∫_(G_j) b dy`, `m_j=A_j+B_j`,
`C_j=∫_(G_j) sqrt(ab) exp(-iχ) dy`.

The normalized local fold is

`τ_j=(1/m_j)[[A_j,C_j],[conj(C_j),B_j]]`.                 (14.6)

Cauchy–Schwarz gives `|C_j|²≤A_jB_j`, proving positivity and trace one.
It is the reduced branch state obtained by tracing the within-grain coordinate
of the amplitude vector `(sqrt(a),exp(iχ)sqrt(b))`. The half-density weighting
ensures preservation of total norm/mass. Preparing that amplitude vector from
a classical density is a chosen lift; after it is supplied, recording the
grain and tracing the unresolved coordinate is a legitimate quantum channel.

The corresponding chart parameters are

`D_j=|A_j-B_j|/m_j`,
`r_j=sqrt((A_j-B_j)²+4|C_j|²)/m_j≤1`,

with phase from the off-diagonal entry after the recorded branch ordering.
Use the same equator closure for A_j=B_j, including the center when C_j=0.
An extended grain generally gives a mixed τ_j: replacing C_j by
`sqrt(A_jB_j) exp(-iθ_j)` would discard phase/ratio variation and falsely
purify it. The elementary pure conditional fold is the equality case, where
the two branch amplitudes are proportional almost everywhere within the grain.

Keep the grains in the labeled state

`Ω=Σ_j m_j |j><j|⊗τ_j`.

Then, with p_j=A_j/m_j and branch variable B,

`H(J,B)=H(m)+Σ_j m_j h₂(p_j)`,
`S(Ω)=H(m)+Σ_j m_j S(τ_j)`,
`S((id⊗Δ_z)Ω)-S(Ω)=Σ_j m_j[h₂(p_j)-S(τ_j)]`.            (14.7)

Thus each small fold has a separate Shannon and coherence account. No
independence between grains or entanglement among separate registers is
asserted by this classical-label construction.

Merging a chosen set of grains K obeys the exact local rule

`m_K=Σ_(j∈K)m_j`, `τ_K=Σ_(j∈K)m_j τ_j/m_K`.

The global average is obtained only if one intentionally merges all labels.
For two equal-weight grains in states `[[.8,±.4],[±.4,.2]]`, each grain is
pure, but their global average is `diag(.8,.2)`. The lost label carries
`h₂(.8)=0.7219280949` bits of quantum mutual information with the branch
qubit. This is why local folds must remain separately indexed.

### 14.5 Statistical conditioning and checks

Given n_v independent source visits to a node, its conditional branch estimate
satisfies `Pr(|α_hat-α|≥η)≤2 exp(-2 n_v η²)` by the bounded Bernoulli
sample-mean inequality. Rare nodes receive fewer visits. Unknown gains or an
unidentified source law remain the calibration issues of the existing
[density-contrast note](cell-density-contrasts-and-acquisition.md); adding
qubit notation does not correct them.

Reading mass from the *scaled* state (14.1) has a second conditioning cost.
If its Bloch vector is estimated to Euclidean error ε and projected onto the
closed upper ball, its r and D each have error at most ε; the conditional
majority probability has error at most `ε/r` when the estimated r is nonzero.
For N independent measurements per Pauli axis, a union bound gives
`Pr(|R_hat-R|>ε)≤6 exp(-N ε²/6)` before the nonexpansive projection.
Thus `N≥6 ln(6/δ)/(r²η²)` per axis is sufficient for conditional-probability
accuracy η at confidence 1-δ (with ε=rη, η<1). This is a sufficient bound,
not an optimality claim. Keeping m classically and preparing the normalized
conditional qubit avoids encoding rare-node weight solely as a tiny radius.

Run `python3 2031/check_small_mass_folds.py`. It checks mass recovery,
positivity, orientation, fair/zero boundaries, Shannon and KL telescoping,
pruning loss, and coherence cancellation in extended grains. The tree law
and field lift are explicit constructions; neither supplies an unspecified
source law, a unique phase, a diffusion dynamics, or a free compression of
an arbitrary distribution into one qubit.

## 15. Density-weighted optimal folding depends on the retained information

2026-11-17. This section distinguishes entropy evaluations, proves optimal
representatives for declared fold losses, and gives a globally optimal finite
meridian partition for each of those additive losses. Population laws and
phase conventions are inputs. No observed dataset is being fitted here.

### 15.1 There is no unique entropy binding

An information evaluation requires a law, variables or observables, a
conditioning choice, and sometimes a comparison law or basis. Different
choices produce different legitimate bindings. The following are relevant
here, not an exhaustive finite classification:

| Evaluation | Quantity | What it measures |
|---|---|---|
| Grain mass | `H(J)` | Uncertainty in the grain address |
| Local branch | `H(B|J)=Σ_j m_j h₂(p_j)` | Residual branch uncertainty at retained resolution |
| Relations | `I(B;J)`, or the repo's `I(L;R|M)` | Dependence visible with specified context |
| Comparison with a reference | `KL(P||Q)` | Distinguishability from a declared reference law; not itself an entropy |
| Quantum state | `S(τ)` | Entropy of eigenvalues, independent of basis |
| Basis coherence | `S(Δτ)-S(τ)` | Relative entropy of coherence in the chosen basis |

Even the entropy functional is not unique: Rényi entropies supply a continuous
family of alternatives. Their choice changes the optimization problem; the
ordinary Shannon chain identities in §14 cannot simply be assumed for every
alternative. None of the scalar evaluations alone recovers signed gradients,
phases or general joint correlations.

For the existing gradient-resolution question, the target used below is the
loss of branch probabilities, or of the full declared conditional qubit state.
Minimizing the von Neumann entropy of the *mass-scaled* states (14.1) would be
a different objective: that entropy depends on m alone and cannot score loss
of local imbalance. Keep mass as a separate weight and use normalized local
states for the distortion objectives below.

### 15.2 Exact density-weighted loss for branch probabilities

Let Y be a fine address with mass weights `w_i=P(Y=i)>0`, `Σ_i w_i=1`,
and let `p_i=P(B=1|Y=i)`. A partition Π replaces i by its grain label J.
For a grain G, set

`m_G=Σ_(i∈G)w_i`, `pbar_G=Σ_(i∈G)w_i p_i/m_G`.

The optimal constant branch model on that grain, for forward KL loss, is
exactly `Ber(pbar_G)`. Its cost in bits is

`C_B(G)=Σ_(i∈G) w_i KL₂(Ber(p_i)||Ber(pbar_G))`
`      =m_G h₂(pbar_G)-Σ_(i∈G) w_i h₂(p_i)`.             (15.1)

**Proof and optimality.** For any candidate q,

`Σ_(i∈G) w_i KL₂(Ber(p_i)||Ber(q))`
`    =C_B(G)+m_G KL₂(Ber(pbar_G)||Ber(q))`.

Expand the logarithms and use `Σ w_i p_i=m_G pbar_G`. The last term is
nonnegative and vanishes only at q=pbar_G, with the usual support conventions.

The full loss is

`L_B(Π)=Σ_G C_B(G)=H(B|J)-H(B|Y)=I(B;Y|J)`.             (15.2)

It is precisely the branch information erased by merging fine addresses.
Mass is preserved. Nested refinement never increases this population loss;
loss is zero iff p_i is constant within every positive-mass grain. A uniformly
fair region has high branch entropy but zero such folding loss. Conversely,
p=.1 and p=.9 have identical entropy but materially different branch laws.

Splitting G into G₀,G₁ gains exactly

`gain_B=m_G h₂(pbar_G)-m_0 h₂(pbar_0)-m_1 h₂(pbar_1)≥0`. (15.3)

This is a mass-weighted Jensen–Shannon separation of the child branch laws.
High density alone is not a split criterion, nor is high local entropy alone.
Gain per added storage/acquisition cost is a useful greedy score, but greedily
maximizing that score is not a general proof of global optimality.

**The spatial density itself is a different target.** Choose positive reference
address masses q_i (for example normalized bin volumes in the declared
reference geometry). Within G, reconstruct the source mass as
`w_tilde_i=m_G q_i/q_G`, where `q_G=Σ_(i∈G)q_i`. Its exact cost is

`C_ref(G)=Σ_(i∈G)w_i log₂(w_i/q_i)-m_G log₂(m_G/q_G)`
`        =m_G KL₂(w(.|G)||q(.|G))`.                       (15.3a)

Summing gives `KL₂(w||w_tilde)=KL₂(w||q)-KL₂(w_Π||q_Π)`.
This preserves spatial density relative to q; C_B preserves the branch law.
For a joint reconstruction
`P_tilde(i,b)=m_G(q_i/q_G) Ber(pbar_G)(b)`, the chain rule gives exactly

`KL₂(P_(Y,B)||P_tilde)=Σ_G [C_ref(G)+C_B(G)]`.             (15.3b)

Thus both types of resolution can be optimized together without inventing an
arbitrary tradeoff coefficient. The reference reconstruction has been stated,
so the combined loss has a precise statistical meaning.

### 15.3 Exact loss when coherence must also survive

For fine conditional qubit states τ_i, including a specified phase structure,
the optimal representative under forward quantum relative entropy is

`taubar_G=Σ_(i∈G)w_i τ_i/m_G`.

Its cost is

`C_Q(G)=Σ_(i∈G)w_i D₂(τ_i||taubar_G)`
`      =m_G S(taubar_G)-Σ_(i∈G)w_i S(τ_i)`.              (15.4)

For another density matrix σ, direct trace algebra gives

`Σ_(i∈G)w_i D₂(τ_i||σ)=C_Q(G)+m_G D₂(taubar_G||σ)`.

This proves optimality without commutativity. The support of every positively
weighted τ_i lies inside that of taubar_G, so the costs at the mean are finite.
The sum `L_Q=Σ_G C_Q(G)` is `I(Y;Q|J)` in the classical-address/quantum-state
description. Its split gain is `m_G S(taubar_G)-m_0 S(taubar_0)-m_1 S(taubar_1)`.

If p_i are the diagonal branch probabilities of τ_i, write
`C_rel(τ)=S(Δτ)-S(τ)`. Then exactly

`L_Q=L_B+Σ_i w_i C_rel(τ_i)-Σ_G m_G C_rel(taubar_G)`.     (15.5)

The last difference is nonnegative (equivalently, apply data processing for
dephasing to each relative-entropy term). Thus the quantum loss includes the
classical branch loss plus the average coherence lost under mixing. A phase
change can require a split even when every p_i is identical. Using only an
entropy scatterplot cannot identify that change.

If source-address density is also part of the target, reconstruct each fine
classical/quantum block as `m_G(q_i/q_G) taubar_G`. The relative entropy of
the fine state `Σ_i w_i |i><i|⊗τ_i` against this reconstructed state is
exactly `Σ_G [C_ref(G)+C_Q(G)]`. This scores both spatial density and quantum
conditional-state information lost by a small fold.

### 15.4 Exact optimal partitions on an ordered meridian

For n ordered fine sites and a budget of K nonempty contiguous grains, use
C_ref, C_B, C_Q, or one of the joint sums above. Let C(i,j) be the cost of
pooling sites i through j.
Define

`F(0,0)=0`, `F(0,j>0)=+∞`,

`F(k,j)=min_(k-1≤t<j) [F(k-1,t)+C(t+1,j)]`.             (15.6)

Backtracking gives a global minimizer over **all contiguous partitions of
these n sites into K grains**. Proof: the final grain of any feasible optimum
starts after some t; the preceding k−1 grains must themselves be optimal,
or replacing them would improve the partition. The recurrence enumerates
every possible last boundary. Prefix sums of mass, mass times probability
(or Bloch vector), and weighted entropy give each cost in constant time;
the computation is O(K n²). Choosing the smallest K with F(K,n)≤ε gives
the minimum grain count meeting that population-loss tolerance within this
class. Alternatively minimize F(K,n)+λK over K.

If a binary candidate tree is fixed instead, the exact pruning recurrence is
`V_v(1)=C(v)` and
`V_v(k)=min_(k₀+k₁=k)[V_(v0)(k₀)+V_(v1)(k₁)]` for k>1.
This is optimal among prunings of that tree, a smaller feasible class.

Unconstrained grouping can pool distant sites with similar probabilities;
that may preserve branch predictions while destroying spatial organization.
Keep spatial adjacency when it is part of the target. In multidimensional
geometry, alternating nearest-KL assignments and weighted-mean updates is a
descent method, not generally a globally optimal partition algorithm.

Example: 12 ordered sites with weights proportional to
`(10,10,10,10,1,1,1,1,1,1,1,1)` and branch probabilities
`(.1,.1,.1,.1,.1,.1,.1,.1,.9,.9,.9,.9)`.
With K=2, the exact optimum cuts after site 8 and has zero branch loss.
Equal-width cutting after site 6 loses information; a nearest equal-mass cut
after site 2 also loses information. Neither allocation sees the location of
the branch change. The pointwise binary entropies are identical at all sites.

For the same weights with uniform reference q, the density-only optimum with
K=2 instead cuts after site 4 and has zero C_ref loss. With K=3, boundaries
after sites 4 and 8 preserve both density and branch law exactly. This is a
concrete example of why one must name which structure the fold preserves.

### 15.5 The high-resolution density-weighted grain size

For a one-dimensional declared coordinate x, let w(x) be the probability
density of Y and p(x) its conditional branch probability. Assume smooth w,p,
w>0, and p bounded away from 0 and 1. On a short interval of width Δ,
Taylor expansion of Bernoulli KL and the within-interval variance Δ²/12 give

`C_B(G)= [w(x) p'(x)²/(24 ln(2) p(x)(1-p(x)))] Δ³ + o(Δ³)`. (15.7)

Let `A_B=w p'²/[24 ln(2) p(1-p)]` and let ν(x) be the number of grains
per unit x, so Δ≈1/ν. The leading integrated loss is `∫ A_B/ν² dx`.
With a fixed grain count `∫ν dx=K`, variation yields

`ν*(x)=K A_B(x)^(1/3) / ∫ A_B(t)^(1/3)dt`.               (15.8)

The leading minimum is `(∫ A_B^(1/3))³/K²`. Thus finer grains belong where
probability mass times squared **Fisher-weighted probability slope** is large,
not merely where the source is dense. Equivalently, if `g=log[p/(1-p)]`,
then `p'²/[p(1-p)]=p(1-p) g'²`.

For preserving the density itself relative to a declared reference density q,
set `W=ln(f/q)` and compare P with its within-grain reference reconstruction
`P_tilde(dx)=P(G) Q(dx|G)` on each G. The exact loss is

`KL₂(P||P_tilde)=KL₂(P||Q)-KL₂(P_Π||Q_Π)`.

The corresponding short-interval coefficient is

`A_ref(x)=f(x) W'(x)²/[24 ln(2)]`,
`ν*(x)∝[f(x)(∂_x ln(f/q))²]^(1/3)`.                     (15.9)

For uniform q this becomes `ν*∝(f'²/f)^(1/3)`. The proof uses the
same conditional-KL second-order expansion: half the within-bin variance of
W in nats, multiplied by bin mass. A fixed reference, coordinate, and bin
shape are essential to the stated density formula.

For isotropic fixed-shape small grains in a d-dimensional coordinate/metric,
the corresponding leading law has `ν*∝A^(d/(d+2))`, where A contains the
density and squared slope in that metric. This follows by minimizing
`∫A ν^(-2/d)` with `∫ν=K`. It is an isotropic high-resolution approximation,
not an unrestricted optimum over anisotropic cone partitions. Constant
regions, discontinuities, probability zeros and finite sample limits require
separate treatment. These classical expansions do not automatically apply
to quantum relative entropy at a pure-state boundary.

### 15.6 What refinement guarantees, and what it does not

These remain folds: each grain replaces many fine addresses by one local
summary, while retaining the grain label and mass. Nested refinement reduces
the exact contrast loss. At the finest supplied finite partition, the loss
against those supplied data can vanish. No finite partition resolves all
possible structure inside its finest cells.

If “gradient” means a spatial derivative, small KL or value error alone does
not control it. The repo's
[derivative counterexample](meridian-shannon-binding-2026-11-17/RESULTS.md#r8-density-and-gradient-require-a-reference-and-a-metric)
has `f_n=1+sin(2πnx)/n`: its values approach the uniform density while its
derivative amplitude stays 2π. With a common curvature bound, a finite
difference at spacing Δ instead has derivative error of order
`MΔ+ε/Δ`, where ε bounds the estimated values. Refining below the noise
scale can therefore worsen derivative estimates. Population-optimal partitions
must be distinguished from data-selected partitions with estimation error.

### 15.7 Verification and established background

Run `python3 2031/check_optimal_small_folds.py`. It checks the KL centroid
identity, entropy-difference cost, split gains, dynamic-programming optima
against exhaustive contiguous partitions, a phase-only quantum loss, and the
small-bin coefficients for smooth branch and density examples. The illustrative
12-site data are synthetic; there is no empirical optimum claim.

These derivations specialize established information quantization ideas.
[Banerjee, Merugu, Dhillon and Ghosh (2005), Proposition 1](https://jmlr.org/papers/volume6/banerjee05b/banerjee05b.pdf)
gives the mean as the forward-Bregman representative; its clustering descent
result does not establish a global optimum for arbitrary partitions.
[Misra, Goyal and Varshney, arXiv:0811.3617v3, §III](https://arxiv.org/html/0811.3617v3)
develop density-and-sensitivity-weighted high-resolution scalar quantization.
The KL coefficients in (15.7) and (15.9) are derived here for the specified
losses, not attributed wholesale to their functional-MSE theorem. Relevant
paper sections were inspected; no full literature review or novelty claim.
