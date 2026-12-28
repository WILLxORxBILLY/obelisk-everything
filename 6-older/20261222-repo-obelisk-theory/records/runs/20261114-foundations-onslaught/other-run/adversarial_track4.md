# Adversarial check, track 4

Reviewer: starscream (independent). No tracker number was supplied. This is a /tmp scratch review of uncommitted material, so it carries no tracker #N and cannot go through the tracker protocol as it stands. Nothing under /Users/will/Developer/obelisk was edited. My scratch runs are in `/tmp/adv4/a.py`.

Ran `python3 track4_verify.py`: exit 0, `failures: []`. The script also rewrote `track4_results.json` in place, which is how the script is built.

**Verdict: hold on the spatial-hysteresis section; pass with changes on the rest.** The script passes, but its passing does not establish what the note says in three of the five areas checked.

## Findings, by severity

### 1. High. The Allen-Cahn loop is not spatial memory, and the "interface carries the branch" sentence is false at the tested amplitude

The note says: "The branch is carried by where the interface sits, which is a property of the configuration." I ran the same sweep (`h_amp=0.55`, T=240, cubic) with the spatial structure removed:

| Variant | Loop area |
|---|---|
| Original: step initial condition, κ=0.15 | -1.757 |
| κ=0 (sites decoupled) | -1.754 |
| Uniform φ=-1 initial condition, no interface, κ=0.15 | -1.791 |
| Uniform φ=-1 initial condition, κ=0 | -1.791 |

The loop is the single-site bistable switching of `-φ³+φ+h`, not a property of an interface. The amplitude 0.55 is above the uniform spinodal field 2/(3√3) = 0.385. The whole chain flips together. With a step initial condition, the interface count (periodic sign changes) goes from 2 to **0**, so the interface annihilates. The branch is then carried by the uniform sign of φ. That is a per-site bistable on-site state, which is the "memory taped onto each site" the note says it avoids. The conclusion "the loop survives when each site's rule looks only at the present field" is true, but it was already true for a single site. The check does not discriminate for the claim the note makes.

A really spatial loop does exist below the spinodal. At `h_amp=0.3` the cubic chain has loop -0.263 at κ=0.15, against -0.001 at κ=0, -0.002 for a uniform initial condition, and -0.004 for the convex control. That is a driven-wall effect, and it is 6.7 times smaller than the headline figure. The script never tests it. At `h_amp=0.3` the effect is also non-monotonic in sweep time: T=24 gives -0.018, T=240 gives -0.263, and T=960 gives +0.034. The sign flips, so the "loop" is a rate-dependent transient and not a stable hysteresis branch.

### 2. High. "The interface actually moved" is padded by a sentinel and ignores the wrap-around wall

`uniq = len(set(ifaces))` counts the sentinel `-1` ("no interface found"). The 6 distinct values are `[-1, 15, 16, 17, 18, 19]`, so 5 real sites, and the note's "6 distinct sites" is wrong by one. The detector only scans `i in range(N-1)` and takes the first sign change. The chain is periodic with two walls, so the wall at 31/0 is invisible and the detector reports whichever wall comes first. At κ=0 the script's own metric gives 2 distinct values including the sentinel (15 and -1), so the threshold `uniq >= 3` would be tripped by a few steps of drift and is not evidence of travel. The wall does move 15→19 at κ=0.15, but then annihilates, which the check does not notice.

### 3. Medium. The convex control is not matched

The convex control is linear (`-φ`), so its mean response is bounded near ±0.54 against ±1.21 for the cubic. The thresholds (|area|>0.15, |area|<0.08) are hand-picked. A loop area of -0.0147 against -1.757 shows the cubic is nonlinear. It does not show spatial structure matters (see 1). A matched control would use a saturating convex on-site term, or the cubic at sub-spinodal amplitude with κ=0. The convex control is also not loop-free in general: at T=24 its area is -0.125, which is a plain lag loop.

### 4. Medium. Cross derivatives and holonomy: true, but vacuous, and the "salience" talk goes past the evidence

- Numbers reproduce: ∂meanJ/∂J₁₂ = 1/3, ∂C/∂J₁₂ = 0, ∂meanJ/∂θ₁₂ = 0, ∂C/∂θ₁₂ = sinΦ = -0.1987 (finite difference -0.19867, tolerance 1e-5 holds). C(1.2,1.0,0.9) = 1.9991, as stated.
- The zeros hold by construction. `pack` computes meanJ from J only and C from θ only, so `dC_dJ == 0.0` exactly. Any two functions of disjoint variables pass. The script cannot fail this check, so it is not a test of anything.
- "If salience were defined as 1-C" is a strawman. No source in the note proposes it. The W-082 sentence is about actors' recognition of A. It says nothing about loop mismatch. The note moves from "orthogonal coordinates" to "so salience cannot be 1-C" without a link between C and W-082.
- Large C is not shown to be "opposition". Φ is only a loop phase sum, and its periodicity (Φ=2π, C=0, with phases that are not zero) is not mentioned. Opposition is asserted by the choice of the example.

### 5. Medium. J as a candidate for L2 is kept formally candidate, but the text leans, and one required point is missing

What is clean: the markdown opens with "Candidate readings... No formula for activation is selected." It says W-055 forbids treating J as the measurement. It ends with "Nothing in the three checks computes activation." The script writes `"adopts": false` and `"status": "candidate"`. W-055 is named and its content (given from outside) is in the final section. So there is no explicit adoption.

Where it leans or misses:

- "Identifying salience with the coupling scale does not collide with that sentence" is the note's one positive statement about J. It is written as a clearance of the candidate. It was tested only against the strawman in 4.
- W-082 lists "effort or resources" and "capacity" as not activation by themselves. A coupling strength is exactly a capacity or effort-like quantity. The note does not test J against that exclusion. J is also not tested against apathy (J=0 should be the low-activation limit, but then C has no meaning, since a zero coupling leaves the holonomy scalar undefined).
- The note and script call J a "candidate coordinate for salience", and the note says "a future formula would have to respect" the orthogonality. This sets a constraint on a formula the theory is not allowed to compute. W-055 says L2 is "never computed from cells or agents inside the theory". J and C are both defined on cell triangles. The note should say plainly that if J were L2, L2 would be computed from the cells, which W-055 rules out. Only an application may do that (W-077).
- The note says "salience", and W-082 says "activation" and recognition of A. Contribution to the salience of A is one of two routes to high activation. The note uses the two words as one.

### 6. Medium. The W-054 "moves cells" treatment: the note says both wordings stand, but the encoding quietly reads one as the other

Checked against `theory/APPROVALS.jsonl`: W-054 is not rewritten. W-090's own binding lists "the agent as what moves cells (W-054)" among rows "not withdrawn, and listed for reconciliation (REGISTER.md R-13)". W-101 says "what moves or changes under the transformation" and "the agent as what moves cells (W-054)" are not decided. `CURRENT-POSITION.md` line 37 still carries "moves cells toward a target pattern", with the clause "Nothing here says how cells move (W-050)". The note's sentence "Both wordings stand" is therefore correct.

Where it slips:

- "The encoding chooses the fixed-site reading and does not rewrite either sentence" is a reconciliation of R-13 by choice. The encoding reads W-054's "cells" as "the field value at a site". That is a rewrite of what "cells" means in W-054, unless the note labels it as one of several readings that stay open. W-093 says a cell is a fixed spot, and what is moved under W-054 is the open question.
- The script's `limits` string says "The flow moves the field at fixed sites." This carries the same reading into the machine-readable output.
- The note ties "fixing is a coordinate transformation whose coordinates represent gradients of energy" to the gradient-flow encoding. W-101 says his gradients-of-energy statement "stays his statement" and that which coordinates are transformed into which is not decided. The text implies his statement supports a gradient flow. It does not say so, and the two should be kept apart.

### 7. Medium. Agent flow: e^{-t} is correct, but the check is tautological and the "back when disturbed" part is never run

- The Euler solution of `φ' = -(φ-σ)` at dt=0.01, t=1.4 stays within 0.00396 of the exact `σ + (φ0-σ)e^{-t}`. That is a check of Euler on a linear ODE, and it passes. The note's "within L² distance 0.004" matches.
- `sites_unmoved = list(range(len(sigma)))` is a constant list, not a check. No site can move in this code, because positions are never stored.
- "Distance to the target falls from 5.24 to 0.314" is the **squared** distance `sum((a-b)**2)`. The L² distance is 2.289 to 0.560. The note puts the squared figure beside a true L² figure in the same paragraph.
- "Back to it when disturbed" (W-054) is not run. There is no perturbation step. The only assertion is `dist(cur) < dist(phi0)`, an endpoint comparison, which does not test the attractor.
- Each site has its own `σ_i`, so the target is stored per site. The note's header says "Levin" and its second paragraph says a collective can hold a target "the parts do not store as a plan". This model stores the target in every part. It is the reverse of the Levin point cited and should not appear under that heading without saying so.

## Adversarial case that passes when it should not

Replace the spatial test's initial condition by uniform `φ=-1` and set κ=0. Every `FAIL` condition in `check_spatial_hysteresis` that is about the loop area still holds (area -1.791). Only the interface-travel check fails, and by changing the interface detector's sentinel handling it can pass too. So a wholly non-spatial system passes the loop criterion.

## Not checked

- Lean, claims register, and `make check`: not run. They are outside this track's scope.
- The archive sources (turns 18, 19, 24) are not read, so I did not check that the note's description of sociohydrodynamics or Levin matches them.
- I did not check tracks 1–3 and 5, or the shared `common_num.py`.
- Convergence in dt or N for the Allen-Cahn chain is not tested beyond the variants above.

## What would make this pass

Redo the hysteresis check at sub-spinodal amplitude with κ=0 and uniform-initial-condition controls, with a matched convex control, and with the interface detector made periodic and the sentinel excluded. Replace "branch carried by where the interface sits" unless that holds. State plainly that J as L2 would be a computation from cells that W-055 excludes, and test J against the W-082 exclusions. Label "fixed-site reading of W-054" as an open reading under R-13. Remove the constant-list "sites unmoved" check, add a disturbance run, and fix "distance" to "squared distance".

REVIEW: hold: the spatial-hysteresis loop persists with no space (κ=0, uniform start), so the interface claim is unsupported; the rest pass with changes (6 findings). /tmp/obelisk-foundations-onslaught-20261114/adversarial_track4.md
