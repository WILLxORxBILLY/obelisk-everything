# The Obelisk meridian and persistence diagrams

Research note · 2026-11-17 · candidate adapters above canon.

**The meridian is exactly a bounded birth/death parameter domain.** This gives
Obelisk a useful interface to persistence tools. A field on that domain is not
automatically persistent homology, and an angular family is not automatically
the Persistent Homology Transform (PHT). The missing choice is the observation
and filtration that produce the bars.

This note develops the coordinate bridge, proves its measure and contraction
identities, and implements an actual persistence observer for the existing
[quantum simulator](../lab/specs/quantum-state-model.md). The observer obeys a
trace-distance stability bound, but loses a distinguishable quantum phase pair.
It therefore supports structural diagnostics, not an information-preservation
certificate for routing.

## 1. Exact coordinate correspondence

At fixed angle, [canon/fields.md §3](../canon/fields.md) gives

\[
 a=h,\qquad b=1-r,\qquad 0\le b\le a<1.
\]

In conventional persistence-diagram order the point is **(birth, death) =
(b,a)**, not `(a,b)`. The inverse is `(r,h)=(1-b,a)`.

| Obelisk quantity | Persistence-coordinate reading | Qualification |
|---|---|---|
| A cell at fixed θ | A possible point `(b,a)` | A coordinate, not yet a detected topological feature |
| Departure / arm `d=r+h−1` | Lifetime `a−b` | Exact equality |
| Cone surface Γ | Diagonal `a=b` | Standard diagrams discard diagonal features |
| Two setpoint heights | Endpoints of a bar | Use `[b,a)` for the implemented sublevel convention |
| Cell-domain meridian | Triangle `0≤birth≤death<1` | General diagrams also allow negative and infinite endpoints |
| Angle θ | An index retained alongside a diagram | Not automatically a height-sweep direction |

The transformation `(r,h) -> (b,a)` is a reflection and translation, so it
preserves Euclidean distances in the meridional plane. Three different lengths
must remain distinct:

\[
 \text{arm}=d,\qquad
 \operatorname{dist}_2((b,a),\Delta)=d/\sqrt2,\qquad
 \operatorname{dist}_\infty((b,a),\Delta)=d/2.
\]

The last quantity is the cost of deleting one point in bottleneck matching:
minimize `max(|b-t|,|a-t|)` over diagonal points `(t,t)`; the minimum is attained
at `t=(a+b)/2`. Confusing the three lengths changes thresholds.

**What is lost by using ordinary diagrams?** The chart itself is invertible,
including diagonal coordinates. The diagram quotient discards all diagonal
points, so distinct surface cells then become indistinguishable. θ, field
identity, amplitudes, phases and feature labels require additional storage.
Multiplicity must be retained: two equal bars differ from one bar. Essential
bars `(b,∞)` cannot be silently clipped to fit the cone.

## 2. What turns coordinates into persistence?

For a chosen field of coefficients, any finite collection of nonzero bars can
define an abstract persistence module: take a direct sum of interval modules
`k_[b,a)`. A summand is `k` at thresholds `b≤t<a`, zero elsewhere, with identity
maps while it survives. The direct-sum maps satisfy the required composition
law. This constructs a legitimate algebraic barcode, without claiming that
the original probability field generated it through homology.

Its rank invariant is explicitly

\[
 \operatorname{rank}(V_s\to V_t)
   =\#\{(b,a): b\le s\le t<a\}.
\]

To claim **persistent homology of data**, specify a fixed complex or a complex
construction, a nested filtration, a homology degree and coefficient field.
This implementation uses H0 on a fixed graph: vertex `v` enters at `f(v)`;
edge `(u,v)` enters at `max(f(u),f(v))`. Connected components merge by the elder
rule. Infinite survivors are retained separately. H0 is independent of the
coefficient field here. The threshold is an analysis parameter, not a new
physical time or a redefinition of the vertical axis.

## 3. The cone contributes a reference measure

For the **admissible cell region inside the unit cylinder**, cylindrical
volume is `dV=r dr dh dθ`. The absolute Jacobian of the meridian chart is one:

\[
 dV=(1-b)\,db\,da\,d\theta
    =(1-b)\,db\,dd\,d\theta,\qquad d=a-b.
\]

At one angle, integrating the triangle gives
`∫₀¹(1−b)² db=1/3`; over all angles the volume is `2π/3`.
If, additionally, a point is sampled uniformly in that volume, its conditional
birth/death density at an angle is `3(1−b)`. Its lifetime density and mean are

\[
 p_d(t)=3\int_0^{1-t}(1-b)\,db=\tfrac32(1-t^2),
 \quad 0\le t<1,\qquad \mathbb E[d]=\tfrac38.
\]

These are reference-volume statements, not consequences of equal field
probabilities. They do not specify either field law, and do not normalize the
unbounded exterior outside the admissible cell region. A continuous density
on the triangle is a measure; it is not a finite multiset of bars.

## 4. Apex contraction transports diagram metrics exactly

Canonical `T_c`, for `0<c≤1`, induces

\[
 (b,a)\mapsto(1-c+cb,\;1-c+ca),\qquad d\mapsto cd.
\]

Every matched-point L∞ cost and every diagonal-deletion cost is multiplied
by `c`. Any partial matching before contraction has the same multiplicities
afterwards, and conversely. Minimizing the largest cost therefore proves

\[
 d_B(T_c B,T_c B')=c\,d_B(B,B').
\]

The same proof works for finite-diagram p-Wasserstein costs using the same
ground norm. This is a coordinate transport result. It does not say that a
physical quantum channel, field dynamics or learned ontology map implements
`T_c`, or that information loss scales with `c`.

## 5. Which established results transfer?

### Bottleneck stability: conditional on a filtration

Cohen-Steiner, Edelsbrunner and Harer's theorem bounds
`d_B(D(f),D(g))` by `||f−g||∞` for continuous tame functions on a triangulable
space. Fixed finite graphs with piecewise-linear vertex functions fit this
setting. A coordinate identification alone does not supply those functions.
[Primary text, Main Theorem and PL interpolation proof](https://pub.ista.ac.at/~edels/Papers/2007-01-StabilityPersistenceDiagrams.pdf).

For a finite complex, lower-star persistence agrees with the PL sublevel
description. A different graph per frame or a new normalization requires a
new comparison argument; the fixed-graph bound cannot simply be reused.

### Persistence images: a shear, with a diagonal weight condition

Adams et al. use `T(b,a)=(b,a−b)`, a **shear**, not a 45° orthogonal rotation.
Their construction smooths weighted points and integrates pixels. The weight
vanishes at zero persistence; their stability bounds use 1-Wasserstein
distance and bounded kernel/weight quantities. The cone's factor `1−b` alone
does not vanish on the diagonal. A bounded extension of `d(1−b)` could satisfy
the weight requirement. Choosing that feature weight is separate from the
volume identity. [Published paper, §§4–5](https://jmlr.org/papers/volume18/16-337/16-337.pdf).

For example, a unit-mass Gaussian at `(b,d)` with weight `1−b` retains total
mass `1−b` as `d→0`, while the diagram's deletion cost tends to zero. That
choice cannot give continuity in full-surface L1 distance to the empty
diagram. A disappearing weight resolves this particular failure, not all
information loss from vectorization.

The paper's [erratum](https://jmlr.org/papers/volume18/16-337/pi_erratum.pdf)
corrects the written linked-twist-map equations in its application, not the
coordinate map or the stability theorems. It says the study's implementation
already used the intended map.

### PHT: a stronger consistency condition than one diagram per angle

Turner, Mukherjee and Boyer build directional filtrations `x·v≤t` of a
**single fixed shape**. Their injectivity result concerns finite PL shapes
in R³; the 2D case follows. Corollary 3.3 assumes densities supported on shapes
with a bounded vertex count. The full 3D transform uses directions on S²,
not only the azimuthal S¹. These assumptions do not follow from indexing
Obelisk cells by θ. [Primary text, §2.2, Theorem 3.1, Corollary 3.3](https://arxiv.org/pdf/1310.1030v2).

Here is an explicit obstruction. Let an angular family jump from the single
bar `(.2,.4)` to `(.6,.8)` at θ=π. Both diagrams fit the cone; their bottleneck
distance is `.1`. A fixed bounded shape's directional height functions satisfy
`||h_v−h_w||∞≤R||v−w||₂`; stability makes their diagrams continuous in direction.
Our jumping family therefore cannot be that PHT. Continuity alone would still
not be a complete realizability test.

Applying height persistence to the solid convex cone itself gives contractible
nonempty sublevels: H0 has one essential class, and there are no positive-degree
classes. Across directions its essential birth records the support function.
Holding the cone fixed while changing fields leaves those shape diagrams
unchanged. Observing field dynamics requires a field-dependent filtration.

## 6. A tested observer of the quantum configuration

The workbench already defines the six Pauli effects
`E_(α,±)=(I±σ_α)/6`. Use their 36 product outcomes as vertices, with scalar
values

\[
 f_\rho(j,k)=\operatorname{Tr}[\rho(E_j\otimes E_k)].
\]

The declared graph is the Cartesian product of two octahedral graphs: on
each register, perpendicular Pauli axes are adjacent; opposite outcomes are
not. It has 36 vertices and 144 edges. This graph is an **added observer
choice**, not the cone's canonical geometry or a QFT lattice. H0 of its
lower-star filtration measures the merging of low-probability regions.
There is no frame-dependent scaling. These new bars may be placed in the cone
chart, but their endpoints are measurement thresholds, not the original
spatial coordinates of display particles.

For two density matrices, let `Δ=ρ−σ=Δ₊−Δ₋` and
`T=½||Δ||₁=Tr Δ₊=Tr Δ₋`. Each product effect satisfies
`0≤E_j⊗E_k≤I/9`. Consequently each expectation difference lies in `[-T/9,T/9]`.
Applying the fixed-graph stability theorem gives the conditional result

\[
 \boxed{d_B(D_0(f_\rho),D_0(f_\sigma))
 \le \|f_\rho-f_\sigma\|_\infty
 \le \tfrac19\,T(\rho,\sigma).}
\]

Essential births are included in this distance. The proof uses exact Born
probabilities; finite measurement samples would add acquisition error. For
estimated functions, add both sup-norm estimation errors to the bound.

The [audit](../lab/persistence_quantum_audit.py) runs the existing four presets,
two prepared states each, over 60 transitions. It checks both inequalities on
all **480 transitions**, with floating tolerance `2e−12`:

| Scenario | Comparisons | Maximum step bottleneck distance | Excess over trace bound |
|---|---:|---:|---:|
| Dissipative recovery | 120 | 0.00272996 | 0 |
| Damped routing | 120 | 0.00284548 | 0 |
| Reversible oscillation | 120 | 0.00574996 | 0 |
| Lossy routing | 120 | 0.00361562 | 0 |

Full barcodes, essential births, step comparisons and implementation hashes
are saved in [quantum-audit.json](../lab/results/persistence-bridge/quantum-audit.json).
These are numerical checks of a proved conditional bound, not physical
experiments or evidence of better LLM answers.

### A collision inside this very observer

Consider the existing preparations

\[
 |\psi_\pm\rangle=\sqrt{4/5}|00\rangle\pm\sqrt{1/5}|11\rangle.
\]

Their overlap is `3/5`, so their trace distance is `4/5`. The equal-prior
ensemble has Holevo information `H₂(1/5)=0.7219280949` bits. Local Z on one
register interchanges the signs of its X and Y outcomes. This permutation is
an automorphism of the chosen graph. Thus the two probability functions have
**identical H0 barcodes**, including essential births. The script confirms
distance zero; the standalone checks also establish equality with rational
Born probabilities, avoiding a floating-point equality assumption.

The full labeled product POVM distinguishes the states. The barcode discards
labels and cannot distinguish this pair. This directly shows why the reverse
bound `trace distance ≤ constant × barcode distance` fails for this observer.
The Holevo number is an ensemble information bound, not an LLM answer score.

## 7. Where Shannon enters—and why small bars can matter

Even apart from the quantum collision, there is no universal bound of lost
task information by bottleneck distance. Let a fair bit `Y` choose either the
empty diagram or one bar `[1/4,1/4+2ε)`, with `0<ε<3/8`. The source diagram
reveals `Y` perfectly. A rule deleting bars of lifetime at most `2ε` maps both
cases to the empty diagram. It loses **one full bit**, although each diagram
moves at most `ε` in bottleneck distance, for arbitrarily small `ε`.

For a genuine Markov chain of retained representations
`Y -> Z₀ -> Z₁ -> ... -> Zₙ`, information loss does compose:

\[
 I(Y;Z_0)-I(Y;Z_n)
 =\sum_{i=0}^{n-1}\bigl[I(Y;Z_i)-I(Y;Z_{i+1})\bigr]
 =\sum_{i=0}^{n-1}I(Y;Z_i\mid Z_{i+1}).
\]

The first equality telescopes; the second uses the Markov condition in the
mutual-information chain rule. Topological stability supplies none of these
mutual-information values. Fresh context or side information at a stage also
changes the Markov claim and must be represented explicitly.

For routing, a declared score that is K-Lipschitz in bottleneck distance and
has threshold margin larger than `Kε` keeps its decision under an ε
perturbation. That is a conditional decision guarantee. Calling an agent
unnecessary still requires a result-equivalence or task-quality criterion.
The current collision rules out using barcode proximity alone as that test.

## 8. Reproduce and scope

```sh
python3 -B 2031/check_persistence_bridge.py
python3 -B lab/persistence_quantum_audit.py
```

The [reusable adapter](../math/py/obelisk_fold/persistence.py) implements the
point chart, contraction, finite bottleneck matching and lower-star H0 with
essential bars. [Twelve checks](check_persistence_bridge.py) include exhaustive
matching comparisons, independent graph-component counts, random finite
stability examples, exact quantum collision and the one-bit counterexample.
They support the written arguments; they are not formal proof certificates.
No persistence-image implementation or PHT reconstruction is claimed here.

The next empirical comparison is a fixed-observer ablation: labeled 36-outcome
probabilities, marginal probabilities, barcodes, and any vectorized barcodes,
with matched acquisition costs and a declared target. The phase-pair example
must remain in the evaluation set. Preserve θ, field identifiers, labels,
filtration version and essential bars wherever the downstream question needs
them. A geometry-only nearest-neighbor key cannot certify their redundancy.

## 9. Source and search record

Focused verification, retrieved 2026-11-17; not an exhaustive novelty search.
The screenshot supplied hypotheses, not verified theorem statements.

| Source | Version and inspection | Used for |
|---|---|---|
| [Cohen-Steiner, Edelsbrunner, Harer](https://pub.ista.ac.at/~edels/Papers/2007-01-StabilityPersistenceDiagrams.pdf) | PDF inspected at definition/main theorem and PL proof sections. Despite the filename, its title page identifies the SoCG 2005 conference version; the journal article is 2007. | Conditional bottleneck stability |
| [Adams et al.](https://jmlr.org/papers/v18/16-337.html) | Published JMLR 18(8), 2017, §§4–5 inspected; [arXiv v3](https://arxiv.org/abs/1507.06217v3) version record inspected (first posted 2015). | Shear, vanishing weight, W1 stability |
| [PI erratum](https://jmlr.org/papers/volume18/16-337/pi_erratum.pdf) | Full three-page notice inspected | Application equation correction |
| [Turner, Mukherjee, Boyer](https://arxiv.org/abs/1310.1030v2) | v2 dated 15 July 2014; first posted 2013. §2.2, Theorem 3.1 and Corollary 3.3 inspected, not an independent audit of the complete reconstruction proof. | PHT assumptions, angular consistency, sufficiency scope |

Discovery queries: `Turner Mukherjee Boyer persistent homology transform injectivity sufficient statistic 2014`;
`Adams persistence images stable vector representation persistent homology 2017 1507.06217`;
`Cohen Steiner Edelsbrunner Harer stability persistence diagrams theorem tame functions 2007 pdf`.
Primary full texts were then opened. The arXiv helper request with
`id_list=1310.1030,1507.06217` failed at transport; this is not a negative search
result. Versions were resolved through the primary arXiv pages. No citation
count from the screenshot is used as evidence.

Before this addition, the root source map and frontier contained no persistence
diagram entry. The broader research tree already mentioned
[kinematic space](minimum-viable-boundary.md), so absence from the root register
did not establish absence from the project. The cone-specific constructions
above are derived here; absence of them in these few papers does not establish
novelty. No canonical geometry, field definition, L2/L3 law or routing contract
is amended by this note.
