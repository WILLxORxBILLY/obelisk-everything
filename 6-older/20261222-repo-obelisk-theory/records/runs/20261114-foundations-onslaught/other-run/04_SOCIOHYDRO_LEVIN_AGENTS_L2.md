# Track 4. Fixed places, a target potential, and two independent numbers

Candidate readings of W-054 and W-082. No formula for activation is selected. Checker: `track4_verify.py`.

Archive turn 18–19 treats sociohydrodynamics as a closure: a short constitutive law for a flux, able to be hysteretic, fitted as compression rather than adopted as a social law. Turn 24 treats Levin's gap-junction picture as evidence that a collective can hold a target the parts do not store as a plan. The approved text already has the corresponding sentences, and they do not say the same thing as those papers.

W-054, Will's answer "3": an agent is whatever moves cells toward a target pattern and back when disturbed, and is not itself a cell. W-090: a cell is a fixed place. W-082: activation is how strongly actors recognize the reference as existential, including when they oppose it; the opposite is apathy. W-055: that value is given from outside. No measurement method is approved.

## Coupling and holonomy are separate coordinates

On a triangle let `J₁₂, J₂₃, J₃₁` be coupling strengths and let the link phases sum to `Φ`. The holonomy scalar from the archive is `C = 1 - cos Φ` (the `d = 1` case of `1 - (1/d) Re Tr`). Mean coupling is the average of the three `J`'s.

Finite differences at `J = (0.2, 0.5, 1.1)` and phases `(0.3, -0.7, 0.2)`:

- `∂(mean J)/∂J₁₂ = 1/3`
- `∂C/∂J₁₂ = 0`
- `∂(mean J)/∂θ₁₂ = 0`
- `∂C/∂θ₁₂ = sin Φ ≈ -0.199`

A state with all couplings equal to `3` and phases `(1.2, 1.0, 0.9)` has `C ≈ 1.999`. The same couplings with all phases `0` have `C = 0`. The cross derivatives are zero because mean `J` is a function of the couplings alone and `C` is a function of the phases alone. Any two functions of disjoint variables pass that check. It shows that these two scalars can be varied separately. It does not show that either scalar is activation.

W-082 says the opposite of activation is apathy, and that effort, resources, and capacity are not activation by themselves. A coupling strength is a capacity-like number. Independence from `C` does not clear it. W-055 says the value is given from outside and is not computed from cells. `J` and `C` are both defined on a triangle of cells, so taking either one as activation would be that forbidden computation. `C = 0` also at phase sum `2π`, so a large phase sum is not by itself opposition.

L3, in the held wording, is a reading of charged expression against the cone surface, and Will said on 2026-11-10 that he does not know what it measures yet. Holonomy `C` is a loop phase sum. It is not that reading.

## The agent as a potential on fixed sites

The field obeys `φ' = -(φ - σ*)`, the downward gradient of `(1/2)|φ - σ*|²`. The exact solution is `φ(t) - σ* = (φ(0) - σ*) e^{-t}`. An Euler step of `0.01` to `t = 1.4` sits within `L²` distance `0.004` of that curve. Squared distance to the target falls from `5.24` to `0.314`. The `L²` distance falls from `2.29` to `0.56`. A second run that starts at the target plus `0.8` on every component has squared distance `3.20` and finishes at `0.192`. Positions are not variables of this state, so there is nothing to check about sites moving.

`σ*` is an argument of the potential. In this encoding the potential is the agent, and the pattern is not a delayed register inside a cell. The pattern is still written componentwise, one number per site, so this is not Levin's report that the parts do not store the target. It is the gradient flow of a supplied pattern.

W-054 says an agent moves cells toward a target and back when disturbed, and is not itself a cell. W-090 says a cell is a fixed place. Both sentences stand. The reconciliation of what "moves cells" means is still open. This flow is one reading, the field changing at fixed coordinates. It does not decide that reading, and the coordinate remark that coordinates represent gradients of energy is a separate statement. It is not a warrant for this ODE.

## Memory in the interface, with a memoryless update

An Allen–Cahn chain of `32` sites, periodic, `κ = 0.15`, `Δt = 0.02`, each site updated from the current field only:

`φ_i ← φ_i + Δt (κ Δφ_i - φ_i³ + φ_i + h(t))`.

The uniform spinodal of `m - m³ + h = 0` is `2/(3√3) ≈ 0.385`. A triangle sweep of amplitude `0.55`, above that spinodal, duration `240`, gives loop area `-1.757` with `κ = 0.15` and a step initial field. The same sweep with `κ = 0` gives `-1.754`. A uniform initial field and `κ = 0` gives `-1.791`. The periodic wall count at the end is `0`: the interface annihilates, and the loop is the whole chain flipping together. It is the bistability of one site. An earlier draft of this note said the branch was carried by the interface and that the zero-crossing visited six sites. That count included a missing-wall sentinel. The claim is withdrawn.

Below the spinodal, amplitude `0.3` and duration `240`, the step initial field with `κ = 0.15` has area `-0.263` and two walls still present at the end. The same sweep with `κ = 0` has area `-0.0015`. A uniform initial field has area `-0.0019`. At this rate the area needs the coupling and the wall. Duration `960` on the same coupled step changes the area to `+0.034`. The sign flips when the sweep is slowed, so this is a rate-dependent transient of a driven wall, not a stable hysteresis branch.

The archive's Model B point, that a hysteretic closure can live in the configuration, is not established by either sweep. The chain is Allen–Cahn, not conserved Model B, and it is not a county or a planarian.

## What stays given from outside

Nothing in the three checks computes activation. The two scalars can be varied separately because they depend on different arguments. Using either as activation would compute it from cells, which W-055 excludes, and a coupling strength is among the capacity-like quantities W-082 sets aside.
