# Results: what the landing keeps and what it destroys (tracker #184)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Owner: alpha-trion. Reviewer: starscream (not yet run). Brief: `brief.md` in this folder.

Deliverables: `theory/proofs/lean/Obelisk/LandingKernel.lean` (new, outside the core build, header "ADDED candidate encoding, adopts nothing"), `theory/proofs/lean/check/LandingKernelAxioms.lean` (new), and in this folder `build.log` and `axioms.log`. No existing file was edited; nothing was committed.

**Standing.** Nothing here is adopted. Every definition in the module is an agent's candidate encoding. Nothing is read as, or measures, activation; no meaning is proposed for any held item. Whether arrivals add is an open item of Will's: sections A and B below state what follows in each case and choose neither. No definition is motivated by Canonicle or any other application.

## The picture first

Lay one flat slice of places out as a staircase: a place is a pair of surface cells, its down cell `i` and its across cell `j`, with `j ≤ i`. For `n = 4`:

```
 across cell j →   0     1     2     3
 down cell i = 0  (0,0)
             1    (1,0) (1,1)
             2    (2,0) (2,1) (2,2)
             3    (3,0) (3,1) (3,2) (3,3)
```

The down reading at cell `k` adds the row `i = k`; the across reading adds the column `j = k`. Take the little square with corners (1,1), (2,1), (2,0), (1,0) and put +1, −1, +1, −1 on them. Row 1 holds +1 and −1, row 2 holds −1 and +1, column 0 holds +1 and −1, column 1 holds +1 and −1: every reading is unchanged. For `n = 4` there are three such squares (corners at rows 1–2 or 2–3).

Before and after, in plain words. **Before** (headings told apart): the surface hears 2n numbers, but they always share one fact (both lists add up to the same total), so it sees 2n − 1 things; everything else the places hold, exactly the span of the little squares, is lost, and that is (n − 1)(n − 2)/2 dimensions (3 for n = 4, of 10 places). **After** (arrivals added, at any share, or smeared evenly along the strip): the surface sees only n things and loses n(n − 1)/2 (6 for n = 4). What survives in the first case is a shape, not a count: the patterns the surface can tell apart are exactly those of the form "a profile of the down cell plus a profile of the across cell", and the lost part is exactly the little-square part.

## Coordinates

- Places: `ConeSwitch.Place n`, pairs `z = (z.1.1, z.1.2)` in `Fin n × Fin n` with `z.1.2 ≤ z.1.1`; `z.1.1` the down cell `i`, `z.1.2` the across cell `j`. The hand-off brief's `(ac, dn)` with `1 ≤ ac ≤ dn ≤ N` is `(j + 1, i + 1)`, `N = n`.
- A unit square is named by a place `w` of the smaller lattice `Place (n − 2)`, `a = w.1.1`, `b = w.1.2`, `0 ≤ b ≤ a ≤ n − 3`. Its corners in loop order are `c0 = (a+1, b+1)`, `c1 = (a+2, b+1)`, `c2 = (a+2, b)`, `c3 = (a+1, b)` (down, across); its pattern `sq w` is +1, −1, +1, −1 on them. This is the brief's `(i, j), (i+1, j), (i+1, j−1), (i, j−1)` with `i = a + 1`, `j = b + 1`, `1 ≤ j ≤ i ≤ n − 2`; in the hand-off brief's coordinates it is the little square `q(ac, dn)` with `ac = b + 2`, `dn = a + 2`, `2 ≤ ac ≤ dn ≤ N − 1`, same corners, same order, same signs.
- Readings: `dnL k e = Σ` over places with down cell `k`; `acL k e = Σ` over places with across cell `k`; `readings e = (Dn e, Ac e)` as a linear map into `(Fin n → ℝ) × (Fin n → ℝ)`. Patterns are real-valued, every place counted once (unit weight).

## Statements, in the brief's priority order

### 1. Every unit-square pattern is unseen. **True.**
`sq_dn`, `sq_ac`, `sq_mem_ker`. For every `n`, every square `w` and every cell `k`, both readings of `sq w` at `k` are 0. No hypotheses.

### 2. The unit-square patterns are independent, and there are (n − 1)(n − 2)/2 of them. **True.**
`sq_linearIndependent` (no hypotheses). `card_squares`: `2 · #squares = (n − 2)(n − 1)` (natural-number subtraction, so it reads 0 at n = 0, 1, 2, which is the true count). Proof route: the partial sum `part (a'+2) (b'+1)` (the sum over places with down cell at most `a'+1` and across cell at least `b'+1`) reads 1 on the square `(a', b')` and 0 on every other square (`part_sq`); such a family of functionals forces every coefficient of a vanishing combination to be zero. `card_place`: `2 · #places = n(n + 1)`.

### 3. Seen exactly the two-profile part. **True** (one form needs n ≥ 1).
- `ker_readings`: the kernel of `e ↦ (Dn e, Ac e)` is exactly the span of the unit-square patterns. No hypotheses. Proof: `inversion` writes every pattern as the mixed difference of its partial sums; a pattern with all readings zero has every partial sum zero except possibly those of the squares (`part_j0`, `part_in`, `part_le`, `part_zero`), so subtracting the combination `Σ part_w(e) · sq w` leaves a pattern all of whose partial sums vanish, which is zero (`eq_zero_of_parts`).
- `finrank_ker_readings`, `two_mul_finrank_ker_readings`: the kernel has dimension `#squares`, `2 · dim = (n − 1)(n − 2)`. No hypotheses.
- `finrank_range_readings`: the range has dimension `2n − 1` (natural subtraction; at n = 0 both sides are 0). No hypotheses.
- `reading_relation`: a combination `Σ α_k Dn_k + Σ β_k Ac_k` vanishes on every pattern exactly when all `α_k` equal one number `c` and all `β_k` equal `−c`. No hypotheses (at n = 0 it is vacuous). This is the brief's "only linear relation".
- `range_readings`: for `n ≥ 1` (hypothesis `0 < n`), the range is exactly the pairs of profiles (down, across) with equal totals. `sum_dn_eq_sum_ac`: the two totals always agree.

### 5. If arrivals add. **True, and holds for every real share p**, not only 0 ≤ p ≤ 1.
- Encoding: `addArr p e k = p · Dn e k + (1 − p) · Ac e k`; `addArr_eq` shows it is the landing with unit weights and C-057's sharp cast `coneK p`. `landing a K` is the general landing: place `z` with weight `a z` sends the share `K z k` of its amount to cell `k`.
- General lemma (`landing_surjective`, `landing_functionals_independent`, `landing_finrank`). Hypotheses, in words: every surface place (down cell = across cell = k, `dg k`) has non-zero weight, and sends everything to its own cell (`K (dg k) l` is 1 at `l = k`, 0 elsewhere). Then the landing reaches every profile on the n cells, its n functionals are linearly independent, its range has dimension n and its kernel `2 · dim = n(n − 1)`.
- Instances: `addArr_finrank`, `addArr_independent` (unit weights, any real p); `addArr_area_finrank`, `addArr_area_independent` (C-057's area weights `coneA`, a surface place counting half, any real p). The weights need only be non-zero on the surface places; positivity (`coneA_pos`) gives it.

### 4. The orthogonal complement of the kernel is the two-profile patterns. **True.**
`perp_ker_iff`: a weighting `g` on the places reads zero (`Σ_z g z · e z = 0`) on every pattern of the kernel exactly when `g z = F(down cell) + G(across cell)` for some profiles `F`, `G`. No hypotheses. The forward direction goes through C-055 item 23 (`TheoristCheck.T5.slice_rule_iff_split`). Its region `InSlice n i j` (`i ≤ n`, `j < n`, `n ≤ i + j`) matches ours under `toSlice`: slice point `(i, j)` is the place with down cell `j` and across cell `n − i`; a unit square of the slice with lower corner `(i, j)` is our square `w = (j − 1, n − i − 1)`, and the slice's unit-square rule at `(i, j)` is exactly "g reads zero on that square's pattern". The split it returns, `F'(i) + G'(j)`, becomes `G'(down) + F'(n − across)` (`toSlice_place`). The backward direction is `lin_two_profile`: a two-profile weighting read on a pattern is the same profiles read on its readings.

### 8. A circulation round one unit square. **True.**
`circ w c e`: each corner of square `w` passes `c` times its amount to the next corner in loop order `c0 → c1 → c2 → c3 → c0`; nothing else moves. `circ_level`: every level pattern is unchanged (rate zero). `circ_sq`: `circ w c (sq w) = −2c · sq w`. `circ_total`: the total amount never changes. No hypotheses (any real `c`). Only level patterns are claimed; C-050 item 1's general statement about settled patterns is not re-proved here.

### 6. Even smearing. **True.**
`smear_finrank`, `smear_independent`, with unit weights and with area weights: `AnyMedium.smearK` sends a surface place wholly to its own cell (`smearK_dg`), so the general lemma of statement 5 applies: n independent arrival functionals, range of dimension n.

### 7. The loop count. **True with the hypothesis n ≥ 1; the "if cheap" part is not done.**
- Links (`links n`): ordered pairs of places one step apart in one cell, each link once: a down link `(i, j) → (i + 1, j)` (`DownLink`) or an across link `(i, j) → (i, j + 1)` (`AcLink`).
- `card_links`: there are `n(n − 1)` links (no hypotheses; half of each kind, `card_downLinks`, `card_acLinks`, each equal to `#Place (n − 1)`).
- `loop_count`: for `n ≥ 1` (hypothesis `0 < n`), `#links + 1 = #places + #squares`, i.e. links − places + 1 = (n − 1)(n − 2)/2. **Correction:** at `n = 0` it fails (0 + 1 ≠ 0 + 0): the empty lattice has no component, so the hypothesis is needed.
- **Not done:** that the circulations round the unit squares are independent and span the link flows that leave every place's amount unchanged (the cycle space). Not attempted; it needs the incidence map's rank (connectivity of the staircase) and is left open.

### 9. Anything false above.
Nothing in statements 1 to 8 is false as stated in the brief. Two places need a hypothesis the brief left implicit: statement 7's identity needs `n ≥ 1`; the range-as-equal-totals form of statement 3 is stated for `n ≥ 1` (rank 2n − 1 holds in natural-number form at every n). Statement 5 is stronger than asked: no condition on `p` at all.

## Whether arrivals add: what follows in each case (neither chosen)

- If the surface tells down-arrivals from across-arrivals: it registers 2n − 1 things, exactly the two-profile part, and destroys exactly the little-square part, (n − 1)(n − 2)/2 dimensions (statements 1 to 4).
- If arrivals add, at any share p, with unit or area weights, or if each place smears evenly over its strip: it registers n things, independent, and destroys n(n − 1)/2 dimensions (statements 5, 6). In this encoding the surface place over cell k lands whole on cell k, and that alone carries the result.

## What this does not establish

- Nothing about recovery over time (hand-off A5, A6), the round-trip spectrum (B), the plain product (C) or the wall (D).
- Not the cycle-space half of statement 7.
- Not C-050 item 1's general settled-pattern statement; only level patterns under one square's circulation.
- No statement about which landing the theory has; whether arrivals add stays open.
- No statement for other cast laws than the three encoded (sharp with share p, its area-weighted form, even smearing), beyond the general lemma's two hypotheses.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.LandingKernel
lake env lean check/LandingKernelAxioms.lean
```

`theory/proofs/reproduce.sh` was not edited (the brief forbids editing existing files). Proposed step for the lead, in the form of the ConeFolds step:

```bash
echo "project-build: compiling out-of-root module LandingKernel (tracker #184)"
lake build Obelisk.LandingKernel
echo "axiom-report: check/LandingKernelAxioms.lean"
lake env lean check/LandingKernelAxioms.lean
```

## Build receipt

- Toolchain: Lean 4.34.0 (commit 293d5d0c), Lake 5.0.0-src+293d5d0, pinned Mathlib v4.34.0 (project lake-manifest). Machine: arm64-apple-darwin.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD at build time `c8c67c6f3e3da76f0eff7081f1ab72a405636aeb` (the new files are uncommitted on top of it).
- Command: `lake build Obelisk.LandingKernel` (2026-11-12 17:57 UTC): `Build completed successfully (8986 jobs)`, exit 0; only `Obelisk.LandingKernel` was compiled (6.1 s), every other job replayed. No warning from `Obelisk/LandingKernel.lean`; the log carries replayed warnings of existing modules only. No cache download was run; `OBELISK_FETCH_CACHE` was not set.
- Axiom report: `lake env lean check/LandingKernelAxioms.lean`, exit 0: 234 declarations (every constant the module adds, from an environment scan of the built module, proof auxiliaries and equation lemmas included, among them three equation lemmas `smearF.eq_1`, `smearK.eq_1`, `coneK.eq_1` that this module's proofs generate for existing definitions); 122 depend on `[propext, Classical.choice, Quot.sound]`, 85 on `[propext, Quot.sound]`, 17 on `[propext]`, 10 on none; none on `sorryAx` or any other axiom. The module contains no `sorry`, `admit`, `native_decide` or `axiom` declaration, and no comment or docstring line begins with the word `import`.
- Declaration count: 234 constants in the environment; 89 source declarations (87 named theorems and definitions and 2 decidability instances).
- Log hashes (SHA-256): `build.log` 255058a8ece3157034ed1b3d8ff581e1df0e4cf3dcf58356c7e7e24da75b0bda; `axioms.log` 40982ccf4904490a85d6b0e50c2851f70fc18caed884a9b16908ab87770fb6b7. Sources: `Obelisk/LandingKernel.lean` 42584d1fde4d8fd2d3f6572ef62f5b774cbde0c0ed64b8ec03e8fd54083f32ff; `check/LandingKernelAxioms.lean` e5fef88bb63f9c1cf95cc42b8c201f39ee096c1782fedf5799399dc4d7c8723a.

## Corrections to the brief

1. Statement 7's identity needs `n ≥ 1` (fails at `n = 0`).
2. Statement 5 needs no condition on `p`: the result holds for every real share, and for any weights non-zero on the surface places.
3. Statement 3's range-as-equal-totals form is stated for `n ≥ 1`; rank `2n − 1` holds at every `n` in natural-number form.
4. The hand-off brief's question "whole cell or half cell": statements 5 and 6 hold with surface places counted whole (unit weights) and counted half (C-057's `coneA`) alike. Statements 1 to 4 are stated for unit-weight readings (each place counted once in Dn and Ac); readings with the surface place counted half are not encoded there and not claimed.

STATUS: done, not run: the cycle-space part of statement 7 (circulations independent and spanning the conserving link flows); the independent review (starscream)

*Added 2026-11-12 by the session `e13cf057`:* the build receipt above is from before commit `f91c8dd5`, which gave the module's two decidability instances explicit names (the proof-structure check failed on a clean copy without them). The module was rebuilt after that change; the axiom report's output is identical before and after, as the session and the reviewer each confirmed.
