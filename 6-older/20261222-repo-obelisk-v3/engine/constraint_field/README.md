# The persistent constraint field, rebuilt on canon's cone

Written by Claude session `686a5172` on 21 November 2026. Research, not canon.

On 21 November Will gave this session the shared conversation *Quantum Cone Geometry*
(<https://chatgpt.com/share/6b024dc5-6808-83ea-b691-169985537805>) with the words "read this. we
will test it out. you must adopt this top to bottom so that the tests are actual tests of the
entire thing". This folder is the conversation's construction in code, so that a test can import
the whole of it rather than rebuild a piece. Every mathematical claim the conversation makes is
checked here. The conversation's own reference implementation and its two reports are not
reachable from the share link, so this is a rebuild from the text, not a copy.

What each part of the conversation asks of a test is distilled in [`theory/dynamics/constraint-field.md`](../../theory/dynamics/constraint-field.md) (originally `obelisk-v2/lab/specs/constraint-field-adoption.md` and `obelisk-v2/lab/specs/constraint-field.md`, cold archive). This folder shares no code with the earlier Codex prototype.

## Run

```sh
lab/.venv-lab/bin/python lab/constraint_field_reference/verify.py
```

It takes about six seconds, prints one line per check, writes [`results.json`](results.json) and
exits with status 1 if a check fails. On 21 November all **61 of 61 checks passed**. Seed
20261121.

## The files

| File | What it holds |
|---|---|
| [`cone.py`](cone.py) | Canon's cone, cells given by their setpoint heights `(a, b)` and angle (canon `fields.md` 3.2), each cell's partner (canon `geometry.md` 6.5), footprints on Γ with Γ's taper, exact shared areas, the tiling, the write operator `B`, and the interior modes behind the footprints. Two layouts: the conversation's two-patch example, and 24 overlapping footprints. |
| [`field.py`](field.py) | The Gaussian law run as a local loop (each cell reads, compares with its retained evidence, and writes through its own footprint), its closed forms, the reduced return dynamics, sequential inference, the exterior belief and its reconstruction, transfer, information gain, the decision bit, the binary law, and the earlier write-once loop as a comparator. |
| [`verify.py`](verify.py) | The 61 checks, each tagged with the ledger item it covers. |

## Choices this rebuild makes

These are an agent's choices. The construction leaves them open.

- **Footprint.** The patch of Γ between the cell's two setpoint heights `b` and `a`, over a
  declared angular width centred on the cell's angle. The setpoints fix the heights. The width is
  a choice.
- **Depth profile.** A shell behind Γ, relative radius `r / (1 − h)` from 0.8 to 1. Its amplitude
  grows toward the apex, as `√(√2 / ((1 − h) c_g))` with `c_g = 0.18`, so that every unit of
  boundary area carries unit norm behind it at every height. That makes the inner product of two
  modes their shared boundary area over the geometric mean of their areas. A separate quadrature
  over the cone's interior confirms it to 2.2 × 10⁻⁴.
- **Layouts.** The two-patch example has cells A and B at setpoint heights 0.6 and 0.2, widths of
  1 radian side by side, and C with the same heights over both. The 24-footprint layout has three
  cells at each of eight angles. Their setpoint heights are (0.30, 0.05), (0.55, 0.20) and
  (0.85, 0.40), and their widths 1.5, 1 and 1.75 steps of π/4. It cuts Γ into 200 tiles. Its 24
  modes are linearly independent: the smallest eigenvalue of `K` is 0.135. With widths of exactly
  2 steps the top eight modes would sum to zero with alternating signs, and the span would have
  23 dimensions.
- **Inputs.** 96 arrivals, each cell four times in a fixed random order. The noise variance of
  each cell is drawn from 0.5 to 2. The field relaxes for 40 steps between arrivals. The prior
  precision is 1.

The construction has no role for the partner. `cone.Cell.partner` computes it so that a test can
give it one. See the ledger, under "Where the conversation and the repository pull apart".

## What the checks cover

| Ledger item | Checked |
|---|---|
| 3.1 | The two-patch example on actual cone footprints, and the trace of its loop. A writes, C's return rises and C emits negative. B, which holds no evidence and shares no area with A, moves only through C's write: at every recorded moment its rate of change is exactly −x_B + e_C/√2. The settled field is (3/7, −1/7), against (1/2, 0) without the earlier C = 0. The covariance after C = 0 is [[3/4, −1/4], [−1/4, 3/4]]. That observation carries half a bit. Same mean, same input, different correct next state. |
| 3.2 | The earlier write-once loop leaves no trace of C = 0, so B stays at exactly 0. |
| 3.3 | Areas, tiling, `K` three ways (tiles, closed form, interior quadrature), positive semidefiniteness and rank, and the smallest field change `δrᵀ K⁺ δr`. |
| 3.4 | Loop against the exact equilibrium, the exact propagator, sequential Kalman inference (mean and covariance), the gradient-flow identity, energy decrease, contraction at rate `λ`, and the two clocks. One observation settles at 1/2. Blind re-emission would claim 1. |
| 3.5 | The probe response equals Σ. Σ goes negative between disjoint footprints. Corr(A, B) = −n/(n + 2). |
| 3.6 | The transfer rule, the 1/28 reduction (exactly and by Monte Carlo), the expected reduction at every cell, and that every positive gain to B hurts. |
| 3.7 | Reconstruction of the field from returns and of `(m, P)` from `(μ, Σ)`, the information gain against the entropy drop, and the decision bit. |
| 3.8 | The binary loop against Newton, L-BFGS, several starting fields and proximal steps. The MAP (1.178) is not the posterior mean (1.238) for five successes in five. A newest-observation-only update lands elsewhere. |
| 3.9 | Full field against the reduced return recurrence along all 96 arrivals. |
| 1.2, 1.6, 1.7, 1.9, 2.2, 2.4, 2.6, 2.7 | The paired counterexample, minimum change, Bell state against mixture, the earlier loop's exact overlap recurrence, equal pairwise and unequal triple overlaps, the return's residual, reciprocity and cycle products over all 40 three-cell cycles with nonzero overlaps, the fold that commutes, and a better forecast with more entropy. |
| 2.3 | Every umpire figure the second answer cites appears in `lab/umpire_boundary/*/RESULTS.md`. |

**Cross-check with the Codex run.** At t = 0.10 after A = 1 arrives, Codex's
[`../constraint_field/README.md`](../constraint_field/README.md) records C reading +0.061040,
emitting −0.061040, and B reading −0.002191. This code gives the same three numbers to six
places, by its local loop and by the exact propagator.

Some checks confirm a definition or sign convention rather than test a claim. The decision bit's
calibration samples the same Gaussian its formula uses. The Laplace check only confirms that the
Hessian at the MAP is positive definite.

## Not here

- **No experiment on data, so no 3D Hilbert-space model.** The first test's model is archived in `obelisk-v2/lab/constraint_field/disjoint-patch-replay.html`.
- **The conversation's 19 checks.** They were run on its 24-footprint, 192-tile reference, which
  is not available here. These checks cover the same ground on a different layout.
