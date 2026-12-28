# Golden-indexed agent reaches

Current working construction from the founder conversation of 2026-11-17
(America/Chicago). This note records the requested indexing rule and the
separately chosen display and probability conventions. It specializes the
existing contraction in [reference](../canon/reference.md) §3.5; it does not
replace the definitions of fields or agents in canon.

## Placement decision

On 17 November 2026 (Chicago time), Will said “use fibonacci to fill the space”
at 18:02 in Claude chat `00937221-cc6a-4589-b54a-21aae8e8ad78`. At 19:25
in Codex chat `01a1ec37-0319-7b33-8d42-3591123e8886` he specified the
contraction and turn below. At 19:29 he requested maximum entropy and Fibonacci
together. Those Codex messages are at lines 101 and 147 of the local rollout.

On 19 November Will made cell configuration variable. The [v2 unit model](../entropy-atlas/dist/quantum-state/index.html)
retains the golden construction as a preset and supports dyadic, custom and
seeded-volume configurations. The choice of sites and the prior over reach
indices are separate from the unit cone and equal-arm identities.

## Golden preset

The founder specifies one repeated operation: contract toward the apex using
the golden ratio and turn by the golden angle, so the index fixes an agent's
reach scale and meridian. Agents are to participate in the configuration; they
are not decorative particles placed in a pre-existing cloud. Spherical agent
markers and spherical reach boundaries were explicitly rejected.

Put `D = 1-h`, `φ = (1+√5)/2`, `q = 1/φ`, and `α = 2π/φ²`.
The selected contraction convention is

```
G(r, D, θ) = (q r, q D, θ + α).
Gⁿ(r, D, θ) = (qⁿ r, qⁿ D, θ + n α).
```

Thus the scale is `qⁿ` and the meridian is `θ₀+nα (mod 2π)`.
This is an indexing operation, not a time evolution or particle trajectory.
It imposes no Newtonian mechanics, velocity, force, or mass.

The operation preserves the sign of `r-D`, since `r'-D'=q(r-D)`.
It therefore preserves the interior, interface and exterior classification.
For the meridional reflection `Φ(r,D,θ)=(D,r,θ)`, `GΦ=ΦG`.
The contraction maps the admissible domains into themselves; it is not onto
the full original domain. An infinite sequence approaches the apex, but no
finite index occupies it.

## Current display convention

The [interactive view](../entropy-atlas/dist/golden-reaches/index.html) renders
meridional sections of scaled domains:

```
Ωₙ = {0 ≤ r ≤ qⁿ, 0 < D ≤ qⁿ, θ arbitrary}.
θₙ = θ₀ + nα.
```

The full domains nest: `Ωₙ₊₁ ⊂ Ωₙ`. Their drawn meridional sections have
different angles and should not themselves be described as nested sets.
Blue marks `r<D`, orange marks `r>D`, and the seam is `r=D`.
Triangle edges show closures, including the excluded `D=0` edge; filled
interiors lie strictly below the apex level. The cutoffs in both `r` and `D`
are a display convention, not an inferred spherical radius or a unique
definition of operational reach.

These sections display indexed domains of expression. Per [state](../canon/state.md)
§5.1, an agent is whatever drives expression toward a target pattern and back
when disturbed; it is not a cell or a set of cells. An indexed descriptor in
the visualization is not an implemented agent, and its drawn section is not
the definition of the agent. A footprint, target pattern, return mechanism,
coupling, and observation law remain to be specified for an operational model.

## Maximum entropy: the declared measure matters

The founder requested maximum entropy together with Fibonacci placement. The
current implementation chooses a finite index variable `J ∈ {0,…,N-1}` and
no preference among its allowed values. Under that explicitly selected sample
space and constraint set,

```
p(J=n) = 1/N
H(J) = log₂ N
log₂ N - H(p) = KL(p || Uniform_N) ≥ 0.
```

The current visual uses `1 ≤ N ≤ 13`; 13 is a display budget, not a theorem.
Its equal interior/exterior branch prior is another chosen convention:
`p(J=n, B=b)=1/(2N)`, yielding field masses `1/2` and
`H(J,B)=log₂ N+1`. It does not specify a spatial density inside either field.

This is maximum entropy over indices, not over volume, agent assignments,
quantum states, or complete configurations. Given the index and fixed initial
conventions, the geometric descriptor is deterministic. Equal index weights
do not undo the accumulating scales near the apex. There is no uniform
probability law on infinitely many indices; infinite populations need an
additional constraint or a specified reference measure.

## What is implemented and what is pending

- The contraction-and-turn map, indexed domain sections, finite MaxEnt prior,
  browser controls and geometric checks are implemented in the repo.
- Earlier routing and perturbation displays used chosen synthetic dynamics
  and erasure-channel scores. They were not measured agent performance.
- The requested real stateless-agent versus ordinary-harness benchmark has
  not run. No API key was found in the checked environment and usual repo env
  files, and secure setup was not completed. No calls-skipped or answer-quality
  advantage has been measured.
- A quantum encoding requires its own state space, phases/coherences,
  operations and observation rules. The current field rendering supplies none
  of those by itself.

## Verification

Run from the repository root:

```sh
node --test entropy-atlas/golden-reaches.test.mjs
```

The checks cover repeated-step/closed-form agreement, field classification,
reflection commutation, nested bounds, strict section interiors, finite MaxEnt
normalization and the KL entropy-gap identity, stable indexed descriptors,
invalid-input handling, and removal of spherical agent geometry. The browser
imports the same model module used by these tests.

The [model](../entropy-atlas/dist/golden-reaches/model.mjs) and
[renderer](../entropy-atlas/dist/golden-reaches/app.mjs) are source files,
not generated chat artifacts. No chat path or Codex skill runtime is needed.
