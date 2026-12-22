# Geometry: what the incidence correspondence actually preserves

> **History, not current.** As it stood when last changed, 2026-11-08; the opposition cuts and the apex-relative pairing it builds on were taken out of the theory by W-091 ("the angle test from A has no meaning. it does not belong in the theory."; TC-036), and the pairing stays only as mathematics, with W-103's one self-duality condition. The current statement is [theory/current.md](../../theory/current.md), restating [theory/CURRENT-POSITION.md](../../theory/CURRENT-POSITION.md). *(Note 2026-11-14, agent-written, tracker #228; the page below is not rewritten.)*

Specify and test an exact translation of Obelisk’s existing opposition cuts into Klein/de Sitter geometry, without replacing its pairing, quantities or dynamics. Status: **scoped candidate theorem; finite diagnostics passed, not adopted theory**. Review requested from Optimus.

## Source question and stakes

The current theory §7 (`.arkenos/runs/obelisk-foundations-alpha-20261104/sources/public/theory/THEORY.md#L130-L150`) defines opposition by the **Euclidean** apex-relative pairing and accounts for an interior; §3 of that source (`.arkenos/runs/obelisk-foundations-alpha-20261104/sources/public/theory/THEORY.md#L39-L50`) fixes the bounded cone and exterior cell domain. Historical `.arkenos/runs/obelisk-foundations-alpha-20261104/sources/formalization/lean/Obelisk/Interior.lean#L49-L62` records that pairing; `.arkenos/runs/obelisk-foundations-alpha-20261104/sources/formalization/lean/Obelisk/Interior.lean#L162-L167` records strict opposition. GAPS, G10 (`.arkenos/runs/obelisk-foundations-alpha-20261104/sources/formalization/GAPS.md#L219-L228`) records the 45° geometry and its unresolved meaning, not a curvature claim.

**Question selected:** can the exact opposition/interior structure be transported to hyperbolic incidence, and can its Euclidean volume readout be recovered? This follows from the source’s self-dual cone and pairing, not from the availability of manifold-learning tools. It would make standard geometry usable without silently changing observables. A failed metric/volume identification would be as useful as a successful incidence theorem. This extends the existing derivation (`.arkenos/research/obelisk-method-integration.md#L16-L32`) and math-methods brief §1 (`.arkenos/runs/20261104-method-integration/math-methods.md#L5-L17`), not a competing geometric foundation.

## Candidate statement, assumptions and derivation

Fix one A and its declared common length unit. Write q=(x,s), p=(a,b), with s=1−h_q and b=1−h_p. Define E(q,p)=x·a+sb and β(q,p)=x·a−sb; J(a,b)=(a,−b). Use q strictly inside the forward cone: s>0, ||x||<s. For a strict exterior cell take b>0 and ||a||>b; retain the source height bound separately. Then

    z=x/s ∈ D={||z||<1},       E(q,p)=s(a·z+b),
    H(z)=(z,1)/√(1−||z||²),   n(p)=Jp/√(||a||²−b²),
    β(H(z),n(p))=(a·z+b)/[√(1−||z||²)√(||a||²−b²)].

Thus E<0, =0, >0 correspond exactly to the same signs of β(H,n). H lies on the positive hyperboloid β=−1; n lies on de Sitter β=+1. The equality is a Klein chord; its negative side is the opposed cap. **The reflection J is indispensable.** These cells give oriented normals with negative time coordinate, hence retained halfspaces containing the disk center, not all oriented de Sitter halfspaces. Conversely any unit spacelike normal with negative time coordinate gives such a cell direction via J, up to positive scale; choose scale to meet the height slab. No bijection of full physical places is asserted.

For finitely many cells, let K=D∩⋂p{a_p·z+b_p≥0}. The cone-point interior is its radial lift, apart from separately handled boundaries. In coordinates x=sz, h=1−s the absolute Jacobian is s². Since 0<s≤1,

    IRV = ∫_(D\K) ∫_0^1 s² ds dz = area_E(D\K)/3,
    ι = area_E(D\K)/π.

This is a quantitative consequence to prove, not identification with hyperbolic area. Cone side, base edges and apex have zero three-dimensional volume; the apex itself has E=0 and no projective image. A surface cell ||a||=b>0 has no strict opposed interior (Cauchy–Schwarz); its null normal cannot be de Sitter-normalized. These statements cover the current finite-cell account, not arbitrary infinite measurable configurations.

## Preserved, lost and decisive failures

The translation preserves strict opposition, equality boundaries, incidence and finite intersections; positive rescaling of an individual cell preserves every cut wherever the scaled cell remains admissible. It loses radial cell scale and cone-point depth. Departure ||a||−b, height and pairing magnitudes are not recovered from direction alone. Euclidean angles between apex rays remain recoverable in the fixed chart, but are not thereby hyperbolic angles or Lorentz invariants. Keeping the discarded scales recovers the original vectors. Euclidean volume is recoverable using the specified lift and slab, **not** invariant under arbitrary Lorentz transformations; neither are the semantic axes. No hyperbolic empirical distance, activation, state sufficiency or governing dynamics is inferred.

An admissible sign disagreement refutes the incidence statement. Failure of the Jacobian/area identity changes the proposed readout transport. A change of departure under positive rescaling defeats the stronger claim that all source quantities descend to projective space. A null boundary wrongly classified as a geodesic cut defeats an overbroad domain. For q=(0,0,1), p=(2,0,1), E=1 but β=−1: merely substituting a Lorentz pairing demonstrably changes the theory.

## First discriminating artifact and method

Produce a short proof with the displayed domains, a preserved/lost table, and exact rational fixtures for strict, null, apex and rescaled cases. Then independently check the volume formula on one cell p=((2,0),1): opposed disk cap area is π/3−√3/4, hence ι=1/3−√3/(4π). This fixture distinguishes incidence plus Euclidean readout transport from a metric substitution. Exact algebra and change of variables apply because the original constraints are homogeneous linear inequalities; no optimization, learning package or install is needed.

The initial finite diagnostic and its expected outcomes are recorded in `.arkenos/runs/20261104-workspace-structure/math/config.json`; `.arkenos/runs/20261104-workspace-structure/math/checks.py` and `.arkenos/runs/20261104-workspace-structure/math/verification.json` are the reproducible handoff. Finite fixtures are not a universal proof or formal Lean verification.

## Nearest standard result and prerequisites

Opened background: Hohlweg–Préaux–Ripoll, [*Models of the Hyperbolic Space*, §§2.2.2–2.3.1, pp. 2–3](https://www.i2m.univ-amu.fr/perso/jean-philippe.preaux/PDFenseignement/MODELES.pdf): spacelike normals define hyperbolic hyperplanes; radial projection gives the projective/Klein model. That covers the mathematical backbone, not Obelisk’s interpretation. Still needed before any novelty claim: a focused review of oriented hyperplane/de Sitter polarity and cone-volume/projective integration results, including sign conventions and ideal boundary cases. No novelty claim is made.

Finite fixtures and a one-cell area-integral check passed; the derivation is ready for proof review. Before broader use: review inverse/orientation and the measure argument, and obtain explicit theoretical justification before attaching any new metric or dynamical meaning. Shared project and goal-directedness remain fundamental commitments; this representation result does not explain their realization.
