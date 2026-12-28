# External mathematics in the geometric-dynamics session

2026-11-16. Companion to the [mathematical investigation](geometric-dynamics-investigation.md).
Research outside canon; no novelty or independent certification claim.

## Evidence standard

The investigation recovered the session's two earlier reports, followed their
external-result leads, and compared the proposed uses with actual hypotheses.
The OpenAI collection itself distinguishes manuscripts from available formal
proofs and warns that unformalized results can have issues. A catalogue entry
is evidence about the stated verification scope, not a build performed here.
See the [repository description](https://github.com/openai/math/blob/main/README.md).

Six PDFs were downloaded from commit
`4eaee87548250b2682affda7d05d947c05554bae`: families 119 (29 pages), 140 (42),
372 (24), 148 (22), 153 (36), and 229 (60). Their definitions, main statements
and selected proof sections were read directly. The most detailed inspection
was of 119's local optimizer/semigroup argument, 140's learner model/backward
argument, and 372's transfer/CGO comparison. This is not a complete audit of
every lemma or analytic estimate. Other families received a primary-source
statement/scope screen and research-assisted proof-architecture review.

Parallel research records: `resp_ba09a396-a329-4ec3-a953-ee2097135f50` and its
follow-up `resp_972a4eba-8022-49d4-98d9-439fec6bf0ce`. Both completed; requested
effort was high, reported effort medium. Their conclusions were checked against
available primary statements and the local constructions, rather than adopted
as mathematical authority. No external Lean library, numerical certificate or
downloaded executable was built or run.

One easily misread artifact matters: a theorem ending in `sorry` in
`ComparatorChallenges` is a **challenge specification**, not the solution proof.
For example, the [Courtade–Kumar configuration](https://github.com/openai/math/blob/main/lean/ComparatorChallenges/CourtadeKumar.json)
points separately to `OAI.InformationTheory.BooleanNoise.Main`, permits
`propext`, `Quot.sound`, and `Classical.choice`, and sets `enable_nanoda=false`.
The repository's [verification instructions](https://github.com/openai/math/blob/main/lean/ComparatorChallenges/README.md)
require the comparator workflow. Reading the challenge neither verifies the
solution nor demonstrates a proof hole. The descriptions below say “documented
scope” deliberately.

## 1. The five main proposed imports

### 119: binary information contraction

For uniform product-cube input, independent symmetric bit noise of correlation
ρ, and a soft binary channel u, the paper claims a sharp contraction profile
`I(Tρu) ≤ ψ(|ρ| ψ⁻¹(I(u)))`. Boolean specialization gives
`I(f(X);Y) ≤ 1−h₂(ε)` in bits. Its proof uses a three-point local optimizer,
entropy-capacity comparisons, induction over dimension, and integration along
the noise semigroup. These are substantive intermediate obligations, not a
consequence of data processing alone. [Primary paper](https://github.com/openai/math/blob/4eaee87548250b2682affda7d05d947c05554bae/preprints/Sharp-binary-information-contraction-on-the-discrete-cube-September-24-2026/main.pdf).

The [documented scope](https://github.com/openai/math/blob/main/lean/docs/119.md)
includes selected Boolean and soft-channel statements. The
[Boolean challenge](https://github.com/openai/math/blob/main/lean/ComparatorChallenges/CourtadeKumar.lean)
explicitly uses uniform cube averaging and a product bit-flip kernel.

**Our check and implication.** All Boolean functions in dimensions 1–3 passed
the bound at five noise levels: 1,380 finite cases. This is not a proof in
general dimension. More importantly, the uniform-product hypothesis cannot be
discarded: let `X=(B,B,B)` for one fair bit B and flip each coordinate with
probability 1/4. Then `I(B;Y)≈0.446406` bits, exceeding the single-bit value
`1−h₂(1/4)≈0.188722`. The checker verifies this counterexample. Correlated
paired boundary events therefore do not inherit the cube theorem. Useful
future work would establish an information-contraction law for the actual
source kernel, including its correlations and available controls.

### 140: finite memory and Gaussian regression

The primary model observes fresh independent `x_t∼N(0,I_d)` and exact labels
`〈x_t,s〉` for an unknown unit vector s. With at most `A d²` persistent bits,
average success at least 2/3 under the uniform spherical prior requires
`Ω_A(d log(1/ε))` samples for angular precision ε. Rows cannot be selected or
revisited; terminal output uses retained state, stopping index and independent
randomness. A bound in bits is not a bound on real registers. The proof controls
backward success mass using spherical caps, Gaussian projection/Gram estimates
and blocks of observations. [Primary paper](https://github.com/openai/math/blob/4eaee87548250b2682affda7d05d947c05554bae/preprints/Memory-and-precision-in-noiseless-Gaussian-regression-September-27-2026/paper.pdf).

The [scope note](https://github.com/openai/math/blob/main/lean/docs/140.md)
records selected lower bounds and supporting results, with their finite-state,
stopping and independence hypotheses. A guarantee for every signal implies
the prior-average premise; it does not make every particular signal hard for
every learner.

**2031 use.** Retain its discipline of charging persistent memory, sample access
and output access separately. Do not import the numerical lower bound into a
controlled field model. That requires a simulation/reduction preserving the
observation law, budget and success criterion. The four-mask construction in
the companion report instead gives a direct sufficient sample budget for its
own declared source; it makes no matching lower-bound claim.

### 372: inverse elasticity

The paper claims global recovery of smooth Lamé coefficients on a bounded,
connected, smooth 3D domain from the complete static displacement-to-traction
map, under `μ>0` and `3λ+2μ>0`. Its chain runs through boundary jets, common
extensions, physical solution transfer, an augmented Laplacian system,
high-order complex geometrical optics and transport/holomorphic rigidity.
The selected transfer and transport estimates were inspected, but their full
analytic dependency chain has not been independently certified here.
[Primary paper](https://github.com/openai/math/blob/4eaee87548250b2682affda7d05d947c05554bae/preprints/Global-Uniqueness-for-the-Smooth-Isotropic-Elasticity-Inverse-Problem-September-24-2026/article.pdf).

The [scope note](https://github.com/openai/math/blob/main/lean/docs/372.md)
and [challenge definitions](https://github.com/openai/math/blob/main/lean/ComparatorChallenges/ElasticityUniqueness.lean)
concern this smooth-domain boundary operator; the selected statement supplies
no reconstruction algorithm.

**2031 use.** A full boundary operator is an infinite collection of controlled
experiments, unlike a few pooled bits. Uniqueness also supplies neither a
conditioning bound nor a finite observation budget. A cone with an apex does
not satisfy the stated smooth-boundary premise. The useful local replacement
is the proved observation/future factorization criterion plus its stability
constant γ in §11 of the companion report. No elasticity-based acquisition
theorem for the two fields has been established.

### 229: three-state tree reconstruction

The manuscript claims an exact reconstruction threshold `bλ²>1` on regular
trees and the corresponding Poisson-tree threshold, including negative
channel parameters and non-reconstruction at equality. It develops moment
and entropy comparisons and includes computer-assisted polynomial/interval
arguments. Those certificates were not rerun. [Primary paper](https://github.com/openai/math/blob/4eaee87548250b2682affda7d05d947c05554bae/preprints/The-exact-reconstruction-threshold-for-the-three-state-symmetric-channel-September-25-2026/paper.pdf).

The [documented Lean scope](https://github.com/openai/math/blob/main/lean/docs/229.md)
is **supercritical reconstruction only**, for the regular and stated Poisson
models. It does not establish the advertised converse, equality case or
stochastic-block-model corollary. The
[challenge](https://github.com/openai/math/blob/main/lean/ComparatorChallenges/ThreeStateSupercritical.lean)
specifies the three-state channel and tree observation recursively.

**2031 use.** A branching-versus-contraction competition could guide a new
multiscale model. Calling geometric scales “branches” does not produce the
required conditional independence, root variable or channel. A controlled
two-field system with loops needs its own theorem. Do not report the exact
threshold as independently formally checked by this investigation.

### 148: entropy rate and self-similar dimension

For a finite real affine IFS with nonzero contractions and positive weights,
the paper claims `dim_H μ=min(1,h_RW/χ)`, permitting unequal signed ratios and
exact overlaps. Entropy counts composed **maps**, including slope and offset,
not control words or observed endpoints. Its proof combines exact dimensionality,
entropy between scales, pair mass, block-type conditioning and disjoint windows
of entropy gain. Both numerator and denominator use the same logarithm base.
There is no absolute-continuity conclusion. [Primary paper](https://github.com/openai/math/blob/4eaee87548250b2682affda7d05d947c05554bae/preprints/The-entropy-rate-dimension-formula-for-self-similar-measures-on-the-line-September-24-2026/main.pdf).

The [scope note](https://github.com/openai/math/blob/main/lean/docs/148.md)
and [challenge](https://github.com/openai/math/blob/main/lean/ComparatorChallenges/SelfSimilar.lean)
use the lower Hausdorff dimension of a measure and affine-map entropy.
Kittle–Kogler's independent manuscript states the same formula and supplies
an entropy-loss/variance-energy route; its proof was not independently rebuilt
here. [Independent primary preprint](https://arxiv.org/abs/2610.10511).

**Actual bridge constructed.** §8 supplies affine CPTP replacement mixtures
realizing a scalar Cantor process. Their stationary Bloch law collapses onto
the axis, so an original angular boundary lift is additional structure. The
same section proves an elementary exact-overlap example with a triangular
density and dimension one. Thus overlap-induced symbolic information loss
alone cannot justify a singular-law or dimension-drop claim. The productive
next quantities are finite-resolution forecast error and acquisition cost.

## 2. Other avenues in the recovered reports

### 153: Bernoulli convolutions

The manuscript claims a measure-type criterion through an infinite one-sided
algebraic approximation condition, plus non-Pisot singular examples. This is
not a finite decision algorithm for an arbitrary parameter. Its arithmetic
certificates and analytic singularity argument are separate obligations;
neither was independently certified here. No formalization scope was located
for this family. [Primary paper](https://github.com/openai/math/blob/4eaee87548250b2682affda7d05d947c05554bae/preprints/Arithmetic-classification-and-non-Pisot-singularity-for-Bernoulli-convolutions-October-3-2026/paper.pdf).

**Disposition:** relevant only after specifying that particular scalar random
series and parameter. It supplies no general history-loss criterion. The
explicit counterexample in §8 already resolves the overstrong implication in
the session without relying on this manuscript.

### 093: logarithmic Sobolev inequality

The claimed dimension-free inequality assumes a centered log-concave density
and a uniform subgaussian bound on every linear marginal. Its proof architecture
uses regularization, entropy calculus and tensorial obstruction estimates.
Covariance control alone is not the stated premise. No Lean scope was located.
[Primary paper](https://github.com/openai/math/blob/main/preprints/A-dimension-free-logarithmic-Sobolev-inequality-for-subgaussian-log-concave-measures-September-23-2026/paper.pdf).

**Disposition:** potentially useful for quantitative relaxation after proving
the actual stationary law satisfies the hypotheses. A Cantor law, an arbitrary
mixture or a geometrically mapped density does not automatically qualify. The
smoothing result in §8 proves absolute continuity, not log-concavity or this
functional inequality.

### 360: weak MTW geometry and transport

The selected statements concern a fixed smooth compact connected Riemannian
manifold, squared-distance transport, convex injectivity domains and density
classes with fixed positive upper/lower bounds. Uniformity over densities is
not uniformity over metrics. The documented finite-family local-injectivity
statement does not cover the arbitrary-potential headline.
[Primary scope note](https://github.com/openai/math/blob/main/lean/docs/360.md).

**Disposition:** needs an identified metric, cost and admissible density family.
The collapsed half-ball boundary and conical apex obstruct an automatic import.
No predictive acquisition bound follows from transport regularity alone.

### 374: one-third Brenier stability

For a uniform source on a compact convex body with interior in dimension at
least two and targets in one fixed compact set, the statement bounds the L²
distance of optimal maps by `C W₂(μ,ν)^(1/3)`. Targets may be singular; a
three-atom construction makes the exponent sharp. The proof uses convex
potentials, integrated convexity and optimization of an auxiliary scale.
[Primary paper](https://github.com/openai/math/blob/main/preprints/Sharp-One-Third-Stability-of-Brenier-Maps-September-25-2026/article.pdf),
[scope note](https://github.com/openai/math/blob/main/lean/docs/374.md).

**Disposition:** a concrete candidate if the state estimator really is that
optimal transport map. It does not control an arbitrary inverse observation.
§11 exhibits an inverse half-ball-map instability: arbitrarily close Bloch
points can retain an order-one original angular separation.

### 356: distributional curvature and Alexandrov geometry

The headline claims a characterization using exact Hausdorff measure, an RCD
condition and a global distributional sectional-curvature inequality. The
documented formalized component is a weak-Hessian implication along prescribed
minimizing geodesics, a narrower result than the complete equivalence.
[Primary scope note](https://github.com/openai/math/blob/main/lean/docs/356.md).

**Disposition:** identifying a cone or using curvature language does not supply
the metric-measure and distributional hypotheses. This is a possible geometry
classification tool after those choices, not an observation or memory theorem.

### 276: generalized amplitude damping

The documented scope gives repeated-use Holevo additivity, a scalar capacity
optimization and attaining phase-pair ensembles for the specified qubit
channels. It does not cover arbitrary partner-channel additivity or impose
separate-measurement decoding. [Primary scope note](https://github.com/openai/math/blob/main/lean/docs/276.md).

**Disposition:** relevant to a physical communication problem with that channel
and capacity criterion. The affine CPTP construction in §8 follows directly
from identity/replacement mixtures and does not need this strong capacity
claim. A qubit representation of coordinates supplies no physical channel.

### 152: obstruction to smooth positive-volume models

The manuscript headline specifies a zero-entropy system with no smooth
positive-density realization. The documented formalization instead selects a
finite-entropy obstruction. Excluding a smooth positive invariant density does
not exclude a smooth system carrying a singular invariant measure.
[Primary scope note](https://github.com/openai/math/blob/main/lean/docs/152.md).

**Disposition:** prevents a universal smooth-realization assertion only under
the appropriate model definition. It does not make zero entropy itself an
obstruction, nor prove that this field system lacks a smooth realization.

### 211: random planar maps

The documented scope selects a Brownian continuum-random-tree scaling limit
for critical finite FK maps with fixed `q>4`, using normalized degree measure
and Gromov–Hausdorff–Prokhorov convergence. The family's diffusion, heat-trace,
eigenvalue and broader spectral claims are outside that selected statement.
[Primary scope note](https://github.com/openai/math/blob/main/lean/docs/211.md).

**Disposition:** no canonical random-map ensemble or matching scaling limit has
been specified. A limit of metric-measure spaces is also not automatically a
limit of controlled observation processes. Companion diffusion proofs were
not audited in full here.

### 273: entropy photon-number inequality

The selected inequality concerns two independent finite-energy inputs to a
bosonic beam splitter, with finitely many modes and allowed entanglement within
each input. It compares entropy photon numbers of input and output states.
Separate minimum-output and broadcast-capacity consequences are outside the
selected formalization. [Primary paper](https://github.com/openai/math/blob/main/preprints/The-entropy-photon-number-inequality-September-24-2026/paper.pdf),
[scope note](https://github.com/openai/math/blob/main/lean/docs/273.md).

**Disposition:** bosonic ports, energy, independence and the beam-splitter map
must actually be present. Neither two adjacent fields nor two correlated
emission groups supplies those premises. It is not a generic “1+1” law.

### 122: deletion traces

The claim concerns complete independent deletion traces of a binary word and
worst-case reconstruction. In the stated regime `q³ log n→∞`, its lower bound
is `n^[c log(q³ log n)]`, for fixed `c<1/(4 log 2)`; fixed deletion probability
gives a superpolynomial requirement. The hard-pair proof controls entire trace
laws, not only their means. [Primary paper](https://github.com/openai/math/blob/main/preprints/quantitative-lower-bounds-for-trace-reconstruction-September-24-2026/paper.pdf),
[scope note](https://github.com/openai/math/blob/main/lean/docs/122.md).

**Disposition:** useful as an example of observable-law indistinguishability.
Pooled empty/nonempty readings are not deletion traces. The relevant direct
obstruction here is identical acquisition laws with distinct future laws;
§11 derives the resulting worst-state forecast-error lower bound `d/2`.

### Prefix instructions and incompressible flows

The construction retains history to make apparent erasures injective, then
realizes instructions using smooth motions and transverse compensation for
volume changes. Full-domain source/image checks matter, beyond initialized
trajectories. The exact manuscript's complete formal scope and proof were not
audited here. [Primary manuscript](https://github.com/openai/math/blob/main/preprints/Prefix-Instructions-and-Incompressible-Flows-September-27-2026/manuscript.pdf).

**Disposition:** supports the distinction between configuration return and
complete-state return. It supplies neither a readout law nor an energy bound
for the two fields. In §9 the retained state and controller history are both
explicit, so apparent memory is not manufactured by forgetting known actions.

### Quasi-Riemann hypothesis

The located manuscripts claim distinct zero-free regions, `Re(s)>7/8` and a
weaker companion `Re(s)>11/12`. These are different statements, not conflicting
values for one theorem. The documented selected scope includes specified
zeta, Dirichlet and Hecke nonvanishing statements, with principal poles
excluded. No build or complete analytic proof check was performed here.
[Primary scope note](https://github.com/openai/math/blob/main/lean/docs/003.md).

**Disposition:** no arithmetic spectral identification, Euler product or
character family connects this claim to the proposed dynamics. Keep it out of
the 2031 argument unless such a connection is supplied. Merely sharing the
words spectrum, scale or entropy is insufficient.

## 3. What the external audit changes

The strongest imports are **problem formulations and proof obligations**:
charge the real acquisition/memory budget (140), prove contraction for the
actual channel (119), distinguish uniqueness from stable finite access (372),
prove a real branching law before invoking a threshold (229), and distinguish
map entropy, dimension and absolute continuity (148).

The companion investigation does more than defer these issues: it gives an
explicit write/read/forecast construction, an exact-overlap counterexample,
a smoothing argument, the radial boundary calculation, a thermodynamic balance
under declared laws and finite checks of the recovered SSEP identities.
Those results stand on their displayed assumptions; they do not require the
strong recent external claims to be correct. The external manuscripts remain
conditional tools until a theorem with matching hypotheses is actually needed
and its proof dependency is verified to the required standard.
