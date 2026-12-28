# Results: the reply's count, heard in full, per unit of surface, or shared out (tracker #185)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Brief: `brief.md` in this folder. Module: `theory/proofs/lean/Obelisk/ReplyCount.lean` (outside the core build, header "ADDED candidate encoding, adopts nothing"); axiom report: `theory/proofs/lean/check/ReplyCountAxioms.lean`. Nothing is committed. Nothing here is adopted: no reply and no way of counting is chosen for the theory; the three replies are encoded side by side and each is given only its consequences. Nothing is read as, or measures, activation; no meaning is proposed for A, for the 45° angle or for any held item. No definition is motivated by Canonicle or any other application.

## The picture first

A patch has taken in ten units from twenty places and sends back six.

- **Heard in full** (each place one unit): every one of the twenty places hears "six". A hundred and twenty come back. The more places stand behind a patch, the more the loop is amplified; on C-057's lattice at an even split the round trip's largest value is (n + 1)/2, which is exactly the number of places divided by the number of cells, and grows with the fineness.
- **Per unit of surface** (C-057, C-059, C-067): each place hears six divided by the patch's size. In a flat slice the largest value is about one half whatever the fineness (threshold gain × share = 2); round the axis it grows without bound as the surface is divided (C-059), so there is no threshold.
- **Shared out**: the six units are divided among the twenty places in proportion to what each sent in. What comes back in total is exactly what the patch sent back. The round trip cannot amplify: a pattern goes out, the share σ of it comes back, and nothing is returned more than σ-fold. The threshold is gain × share = 1, and it is the same on every lattice, in a flat slice and round the axis alike.

So the shape that survives the change is this: under "per unit of surface" the cone round the axis has no switch (any gain lights a fine enough lattice); under "shared out" the same cone round the axis has a switch at gain × share = 1 on every lattice. Changing the count changes whether there is a threshold at all, not only where it sits.

## Statements, in the brief's order

Common setting (encoded in Lean): places `X` and cells `S` finite; a medium `K x k ≥ 0`, the share of what place `x` sends that reaches cell `k`; *lossless* (`AnyMedium.Lossless`) means every place's shares add up to one; positive place weights `a` (C-057's `coneA` in a flat slice, C-059's `volP` round the axis); the feed of a cell `reach K a k = Σ_x a x · K x k`. The shared-out round trip is `sharedT K a ρ x y = loopM K (fun k => 1 / reach K a k) ρ x y · a y`, i.e. `Σ_k K x k · ρ k · K y k · a y / feed k`. A *response in C-044's class* (`SurfaceLoop.Response g γ`) is non-decreasing, zero at zero, bounded, with `g(y)/y` strictly decreasing and tending to the slope `γ` at zero.

### 1. Shared out: the largest value is the share. **True** (hypothesis "every cell fed" not needed)

- `sharedT_left`: for a non-negative medium and positive place weights, `Σ_x a x · T x y = a y · Σ_k ρ k · K y k`, for any shares `ρ`. `sharedT_left_unif`: if also lossless and the share is uniform `σ`, this is `σ · a y` (the place weights are returned multiplied by σ, read from the other side).
- `sharedT_right`, `sharedT_right_unif`: `Σ_y T x y = Σ_k K x k · ρ k`, which is `σ` for a uniform share and a lossless medium (the level place pattern is returned σ-fold).
- `sharedT_eig_abs_le`: non-negative medium, lossless, positive weights, shares `0 ≤ ρ k ≤ B`: every characteristic value `μ` (real, with a non-zero real pattern) has `|μ| ≤ B`.
- `sharedT_eig_mem`: same medium hypotheses, shares `b ≤ ρ k ≤ B`: a non-negative characteristic pattern's value lies in `[b, B]`.
- `sharedT_no_more`: same medium hypotheses, shares `ρ k ≤ B`: if a non-negative non-zero pattern `e` has `c · e ≤ T e` at every place, then `c ≤ B` (no non-negative pattern is returned more than B-fold).
- `sharedT_isTop`: at least one place, non-negative lossless medium, positive weights, uniform `σ ≥ 0`: `σ` is a characteristic value with the level place pattern, and every characteristic value is at most σ, and at most σ in size (`AnyMedium.IsTop`).
- `K_zero_of_feed`, `feed_cancel`: a cell whose feed is zero receives nothing from any place (positive weights, non-negative medium), so its term vanishes; with Lean's `1/0 = 0` the statements hold without "every cell fed". In plain words: an unfed cell carries nothing, so it does not matter how it would reply.
- `shared_surface_top`: non-negative lossless medium, positive weights: the surface form `Σ_x a x K x k K x l`, read against the cells' feeds, returns the level surface pattern with value exactly 1, and 1 bounds the form. This is "σ is the largest value in the sense `switch_any` needs": its μ is 1, and σ·μ = σ.
- "For a share that varies with the cell, the largest value lies between the smallest and the largest share": true in the forms `sharedT_eig_abs_le` (upper, in size, for every characteristic value) and `sharedT_eig_mem` (both ends, for a non-negative characteristic pattern). That a non-negative characteristic pattern exists for a varying share (Perron) is **not proved** here; the switch statements below do not need it.

### 2. The switch under a shared-out reply. **True**, and the split condition is wider than stated

- `shared_switch`: at least one place; response in C-044's class with slope γ; non-negative lossless medium; positive place weights; uniform share `σ ≥ 0`. A state that is not silence and nowhere negative, fixed by `loopMap (sharedT K a σ) 0 g`, exists **exactly when γ·σ > 1**. Proof: C-044's two-vector form (`switch_on_iff`) with left vector `a` and right vector the level pattern, both for value σ.
- `shared_switch_surface`: the same threshold through `AnyMedium.switch_any` with the cells' feeds as the surface measure (needs at least one cell and every cell fed): `1 < γ·(σ·1)`.
- `shared_no_switch_of`, `shared_switch_of`: share varying by cell, `0 ≤ ρ k`: silence is the only non-negative state when `γ·B ≤ 1` for `ρ ≤ B`; a non-zero non-negative state exists when `γ·b > 1` for `b ≤ ρ` (at least one place for the second).
- `shared_flat_switch`: C-057's lattice, `n > 0` cells, sharp casting `coneK p` at **any** `0 ≤ p ≤ 1`, places weighted by area: state ⇔ γσ > 1.
- `shared_axis_switch`: C-059's lattice round the axis, `n > 0`, `coneK p` at any `0 ≤ p ≤ 1`, places weighted by volume: state ⇔ γσ > 1. Under a shared-out reply the cone round the axis has a threshold, the same on every lattice.
- Correction to the brief: "strictly between none and all" is not needed; the ends `p = 0` and `p = 1` are included (every cell is still fed there, and in any case the statement does not need it).

### 3. Heard in full, each place one unit. **True**, with one wording correction

- `unitForm n p k l = form (coneK p) (fun _ => 1) k l` (every place weight one, surface places whole). `unitForm_eq`: at **every** split `p`, `unitForm = n · latA n p + ½ · I`. This is C-057's form in other units: scale by the number of cells, and add the half that each surface place gains when counted whole instead of as a half cell.
- `unitForm_half` (n > 0): at `p = ½`, `unitForm k l = ¼ + (n + 2)/4 · [k = l]`.
- `unit_apply`, `unit_level`, `unit_zero_sum`, `unit_spectrum`, `unit_bound` (n > 0): the level pattern is returned `(n + 1)/2`-fold; every pattern of zero sum is returned `(n + 2)/4`-fold; these are the only characteristic values; `(n + 1)/2` bounds the quadratic form (the largest value).
- `card_place`, `unit_top_eq`: the lattice has `n(n + 1)/2` places, so `(n + 1)/2` = places ÷ cells.
- `full_switch` (n > 0, σ ≥ 0, C-044 response): for the place round trip heard in full with unit places and unit patches, `fullT (coneK ½) σ`, a non-zero non-negative state exists exactly when `γ·σ·(n + 1)/2 > 1`.
- How this is C-057 item 2 in other units: with C-057's weights (a surface place one half) and patch weight `1/n` the form is `latA n ½`, which is **`1/(4n)` everywhere (one quarter of the average) plus `¼` on the diagonal**, with largest value ½ and the other value ¼ (`ConeSwitch.half_apply`, `half_const`, `half_spectrum`, cited). **Correction to the brief:** its item 3 says "¼ everywhere plus 1/4 on the diagonal, largest value 1/2"; ¼ everywhere would give a largest value of (n + 1)/4. The hand-off brief has it right ("¼·avg"). The exact relation between the two counts is `unitForm_eq`, not a pure rescaling: the surface row differs by ½.

### 4. Any lossless medium, heard in full with unit places. **True** (done, it was cheap)

- `unit_lower`: non-negative is not even needed; for any lossless medium and any bound `μ` of the unit-weighted surface form (read against unit cell weights), `#places ≤ μ · #cells`. So the largest value is at least places ÷ cells.
- `unit_level_iff`: lossless, `μ` a bound: equality `#places = μ · #cells` exactly when every cell receives the same, `reach K 1 k = μ`.
- `full_switch_any`: at least one place, C-044 response, non-negative medium, σ ≥ 0, `μ > 0` with a non-negative non-zero surface pattern of value μ and μ a bound: state ⇔ γσμ > 1. `full_switch_of`: at least one place and one cell, non-negative lossless medium, σ ≥ 0: a state exists whenever `γ·σ·#places/#cells > 1`.
- **Not done:** the hand-off's bracket `ρ_min·λ_max(CCᵀ) ≤ λ_max(Cᵀ diag(ρ) C) ≤ ρ_max·λ_max(CCᵀ)` for a share varying by cell in the unit count.

### 5. The three side by side. **True**

- `three_flat` (n > 0, σ ≥ 0, C-044 response), sharp casting at an even split in a flat slice, in gain × share: heard in full with unit places, state ⇔ `γσ(n + 1) > 2` (threshold `2/(n + 1)`); per unit of surface (C-057's `placeT … (1/n)`, cited `cone_switch_half`), state ⇔ `γσ > 2`; shared out, state ⇔ `γσ > 1`.
- `axis_contrast` round the axis: `0 ≤ p < 1`, σ > 0, γ > 0, `γσ ≤ 1`, `n > 0` and `n > 2/(γσ(1 − p)²)`: per unit of surface (C-059's `axisT`) a non-zero non-negative state exists (cited `axis_switch_eventually`), and shared out none exists. So per unit of surface there is no threshold as n grows, while shared out the threshold is 1 on every lattice.

### 6. Shared out, with stores. **True** (the definitions fit `System` cleanly)

- `sharedSys M a P g` (a `WholeSystem.System`): place `x` reaches the store of cell `k` with weight `a x · M x k / feed k` (the store counts arrival per unit of feed); the reply reaches place `x` with weight `M x k` (in proportion to the place's share of the feed, per unit of its weight); every patch `P`, every place answers `g`, no drive. This store-side count is the brief's encoding choice, not a proposal.
- `sharedSys_uniform`: non-negative medium, positive weights, a patch that always sends back σ (`ConeWithStores.shareP`, `0 ≤ σ ≤ 1`), a non-negative sending: the whole system's map is exactly `loopMap (sharedT M a σ) 0 g` (item 1's round trip).
- `sharedSys_level`: non-negative lossless medium, positive weights, any patch and answer: a level sending `u` is returned level, `g(P.sentBack u)` at every place, at every split and for both ways of weighting places.
- `shared_level_fixed_iff`: at least one place, non-negative lossless medium, positive weights, C-049's family patch (`famPatch`, uptake κ > 0, loss λ > 0) and answer `γ b/(1 + b)`: the level sending `u` rests exactly when the one-place, one-patch family `famSystem κ λ γ` rests at `u`, with the same constants and the **full gain** γ (not γ/2, and no scale `sc·n` on κ).
- `fam_level_rest_iff` (γ ≥ 0): the family's level rest in C-049's form. `shared_fold_low` (0 ≤ γ ≤ 1), `shared_fold_below` (γ ≥ 1, (γ − 1)² < 4λ/κ): only silence. `shared_fold_at` ((γ − 1)² = 4λ/κ, γ ≥ 1): silence and `u = (γ − 1)/2`. `shared_fold_above` (γ ≥ 1, 4λ/κ < (γ − 1)²): exactly silence, the family's middle and upper states. `fold_gain_iff` (κ, λ > 0, γ ≥ 1): the fold is at `γ = 1 + 2√(λ/κ)`.
- `shared_cone_level_fixed_iff`, `shared_axis_level_fixed_iff`: the corollaries for C-057's lattice (area weights) and C-059's (volume weights), sharp casting at any `0 ≤ p ≤ 1`, `n > 0`. So the fold is at `1 + 2√(λ/κ)` on every lattice, in a flat slice and round the axis.
- Comparison (cited, not re-derived): C-058 (`ConeWithStores.level_fixed_iff`, `level_fixed_*`) has a level reduction only at an even split (`uneven_not_level` otherwise), with half the gain and uptake `sc·n·κ`, so its fold is at `γ = 2 + 4√(λ/(sc·n·κ))`; C-061 has the fold falling as one over the number of bands under the density count. Shared out, the level reduction holds at every split, with neither the half nor the scale.
- **Not established:** what happens to the level reduction if a store counted the total arrival rather than arrival per unit of feed while the reply is still shared out (then level arrivals are `u · feed k`, not level in general); whether resting states that are not level exist under `sharedSys`; runs of `sharedSys` (C-056's step). None of these is claimed.

### 7. Anything false

- Brief item 3's "¼ everywhere" for C-057's form: false as written; it is `1/(4n)` everywhere plus `¼` on the diagonal (see 3). Counterexample: n = 2, `latA 2 ½` has off-diagonal `1/8`, and the level pattern is returned ½-fold, not ¾-fold.
- Not false but over-restrictive: "every cell's feed positive" (item 1) and "strictly between none and all" (item 2) are not needed.

## What this does not establish

No reply and no way of counting is chosen. The theorems say what each reply implies on the encoded lattices; they do not say which reply, if any, the theory should take, and they do not touch what a store counts as arriving beyond the one encoding of item 6. The varying-share bracket for the unit count (hand-off B2's second half) and Perron existence for a varying share are not proved. The continuum is not treated. No experiments on data were run.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.ReplyCount
lake env lean check/ReplyCountAxioms.lean
```

Proposed lines for `theory/proofs/reproduce.sh` (not added: the brief forbids editing existing files):

```bash
echo "project-build: compiling out-of-root module ReplyCount (tracker #185)"
lake build Obelisk.ReplyCount
echo "axiom-report: check/ReplyCountAxioms.lean"
lake env lean check/ReplyCountAxioms.lean
```

## Build receipt

- Toolchain: Lean 4.34.0 (commit 293d5d0c), Lake 5.0.0-src+293d5d0, pinned Mathlib v4.34.0 (project lake-manifest). Machine: arm64-apple-darwin.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD at build time `c8c67c6f3e3da76f0eff7081f1ab72a405636aeb` (the new files are uncommitted on top of it).
- Command: `lake build Obelisk.ReplyCount` at 2026-11-12T17:55:36Z, after removing this module's own build outputs so that it is compiled rather than replayed: `✔ [8964/8964] Built Obelisk.ReplyCount (8.1s)`, `Build completed successfully (8964 jobs)`. No warning from `Obelisk/ReplyCount.lean`; the 54 warnings in the log are replayed warnings of existing modules. No cache download was run; `OBELISK_FETCH_CACHE` was not set; no other target was built.
- Axiom report: `lake env lean check/ReplyCountAxioms.lean`: 79 declarations (every constant the module adds, from an environment scan, proof auxiliaries and equation lemmas included); 66 depend on `[propext, Classical.choice, Quot.sound]`, 12 on `[propext]`, 1 on `[propext, Quot.sound]`; none on `sorryAx` or any other axiom. The module contains no `sorry`, `admit`, `native_decide` or `axiom` declaration, and no comment or docstring line begins with the word `import`.
- Declaration count: 79 constants in the environment; 59 user-named theorems and definitions (the rest are `_simp_*`, `_proof_*` auxiliaries and `.eq_1` equation lemmas).
- Log hashes (SHA-256): `build.log` 1cc93f97ea9b379420813f7fffcc113f5cf2925cf1f67bb8e71d0e99e3bec69f; `axioms.log` 04db7255c0b82652dd11a2d5d8c170585b83daef90396674e3a03dbd5c8fef98. Sources: `Obelisk/ReplyCount.lean` cde489f9ee490dacd595d5d5cdb241582cbe31eaab400c5013eedfcd4b2dd8fa; `check/ReplyCountAxioms.lean` eb1819a214a61c4d6271945cee8ed9a3561776e5e31394e0d9d3543f6a0f83d0.

## Carriers

Nothing here edits C-057, C-058, C-059, C-061, C-067, the mapping or any approval carrier. Candidate for the lead (proposal only): the mapping's sentence in "What a store counts as arriving" ending "the general statement is this session's and is not yet in Lean" can cite `shared_switch`, `shared_flat_switch` and `shared_axis_switch`, and the record C-070 can be drafted from this page; brief item 3's wording should read "1/(4n) everywhere (¼ of the average) plus ¼ on the diagonal".

STATUS: done, not run: the unit-count bracket for a share varying by cell (hand-off B2, second half)
