# Side-session source, second version: present position on rows 16 to 18, a recomputation, and two results on record width

| Field | Value |
|---|---|
| Title | "Side-session source, second version: present position on rows 16 to 18, a recomputation, and two results on record width" |
| Lane, as this source states it | The session the register calls "side". Read-only research session, 16 November 2026. Conditional research, not canon. Agent-written. |
| Location | A session scratch folder, `side-submission/SIDE-SUBMISSION.md`. **It is not durable and cannot be registered where it sits** (`SOURCE_MAP.md` §2 records a durable path, a hash, a size and a file time). It has to be copied first. |
| Foundation inspected | `canon/` as frozen at `8ffde112`, all five files read in full. `FRONTIER.md` at `4f56355a` read in full. `SOURCE_MAP.md` at `4f56355a`: §1, §2, the S1, S4, S5 and S6 entries of §3, and §5 to §8 read; §4 read with each row cut at 360 characters; the S2, S3, S7 and S8 entries of §3 not read. Nothing there was written to. |
| Other sources read | The fundamentals lane's `SUBMISSION.md` (tracker #245): its first version (`0c9ee4f2`) read in full; of its version at `cb4a99d0` (03:20 on 16 November), the section headings, the relation paragraph of Theorem 1, Theorem 1's statement, Lemma 3, Theorem 3, Corollaries 3.1 and 3.2 and the rows of section 6. That file was still changing; references below are to `cb4a99d0`. `S2` §6 read in full. Of `S1` and `S4`, only single lines found by word search were seen, each cut at about 320 characters. No proof below relies on text of `S1`, `S2` or `S4`: every fact used is proved here. |
| Checks | `checks.py`, `checks.out`: the first run, kept unchanged. `checks2.py`, `checks2.out`, `checks2b.py`, `checks2b.out`: written after the review. Section 6 says, for each cited check, what would make it fail. |
| Review | One independent hostile review of the first version: `review.md` in the same folder (2 blockers, 12 should-fix, 12 notes, no false theorem). Every finding and its disposition is in section 9. **This second version has not been reviewed.** |

**This document proposes no canon amendment** (`FRONTIER.md` §G). It defines none of `L2`, `L3`, `S`, `G`, `V_product`, declares no `X_A`, reference measure, field variable or observation kernel (reference 4.6), and asserts no property of either field.

## 0. What this source is

1. A new source from the lane whose three claims the register holds as rows 16 to 18. **It is not S6.** The notes that `S2` §6 quoted are not supplied and nothing here reconstructs them. Section 1 states the origin's present position on those rows.
2. A numerical recomputation, by a lane that did not write them, of results in the fundamentals lane's `SUBMISSION.md`.
3. Two results. Both are corollaries, by counting, of volume facts that `S1` §A5 and `S4` §1 F3 already state. Section 7 says what each costs to adopt and what it gives.

## 1. The origin's present position on register rows 16 to 18

`S2` §6 assessed three claims on substitute definitions. The origin does not ask for any class to change. It asks that its position be noted against each row.

| Row | The claim as `S2` §6 quotes it | The origin's present position |
|---|---|---|
| 16 | "Under a particular polarity, a zero pair reading certifies an empty cell" | **Withdrawn by origin** as a claim about the model. What it rested on: for a law `p` on a product of finitely many totally ordered sets and a vector of signs, one per coordinate, the condition `p(x ∨ y)·p(x ∧ y) ≥ p(x)·p(y)` for all `x, y`, with the order of a coordinate reversed where its sign is minus. Under that condition, `I(U_i ; U_j) = 0` implies `I(U_i ; U_j \| U_Λ) = 0` for every set `Λ` of other indices (Fallat, Lauritzen, Sadeghi, Uhler, Wermuth, Zwiernik 2017, arXiv:1510.01290, Theorem 5.3, applied after reversing coordinates). Canon declares no variable at a boundary height and no order on its values, and the condition needs both. "Polarity" in the claim was this lane's word for the vector of signs; it is not the founder's polarity. `S2`'s assessment stands. The paper was read in full by this lane's reader on 15 November, which recorded Theorem 5.3 as upward stability needing no positivity of the density; the fundamentals lane's separate reader recorded the setting as variables on finite sets or open intervals with a density against counting or Lebesgue measure. Neither reading was repeated for this document. |
| 17 | "A freely rotating cut has an exact response law and optimal guaranteed sensitivity" | **Nothing to add.** Theorem 1 of the fundamentals `SUBMISSION.md` is the statement beyond the first harmonic, and in its own words it leaves the class of claim 17 unchanged. |
| 18 | "Angular cuts detect imbalance but not height-indexed conditional information" | **Withdrawn by origin** in unconditional form. `S2`'s conditional statements (claims 6 to 8) are the statement. |

## 2. Numerical recomputation of results in the fundamentals `SUBMISSION.md` (`cb4a99d0`)

Recomputed numerically by a second lane. Not a reading of their proofs, and not rerun by the register. `earlier/falsify.py` and `earlier/seam.py` were written before that submission existed, against that lane's earlier notes (`AXIS-LAW.md`) and against canon; the table says which block bears on which current item.

| Their statement | Offered there? | Route used here | Outcome |
|---|---|---|---|
| Theorem 1 item 3, `N = 1` to `6` | yes | Exact half-circle masses of trigonometric densities with odd harmonics below `N`: `checks2.py:X4` | Agrees. Spread over turning at most 10⁻¹⁷; value equals the stated sum. |
| Theorem 1 item 4, the three stated densities, `N = 1` to `6` | yes | the same check | Agrees. Spread over turning between 3.6×10⁻⁴ and 2.5×10⁻². |
| Theorem 1 item 5 (two orthogonal orientations read one half) | yes | the same check, five values of `α`; also `earlier/falsify.py` block T5.4 for `α = 0` | Agrees to 3×10⁻¹⁷. |
| Theorem 3 item 1 (volume carried to the half ball) | yes | Share of images in three regions against direct uniform sampling of the half ball: `checks.py:V3` | Agrees to 0.002. |
| Corollary 3.2 (density `2·J_3D`, divergence `log 2 − 1/2`) | yes | Swap images of volume-uniform interior points: `checks.py:V4` | Agrees: mean of `J_3D` 0.6671 against 2/3; mean of `log(2·J_3D)` 0.1939 against 0.1931. |
| Lemma 2 item 1 (argument of a sum) | no, standard | 400,000 random pairs of point-mass measures, orders 1 to 5: `earlier/falsify.py` block T2 | Agrees. No violation; the bound is reached. |
| Lemma 3 items 1 and 2 (product form) | no, restates `S1` §A5 | 600,000 volume-uniform points: `earlier/seam.py` blocks E2b, E2d (outside the cone), E2e | Agrees. Kolmogorov distances 0.0019 and 0.0015; chi-square 32.0 on 24 degrees of freedom. |
| Lemma 4 items 1 and 2 (cell numbers beyond a window) | no, standard | The divergence computed directly against the summed cell numbers on 60 random laws; 700 random Markov laws of the stated order: `checks.py:V5` | Agrees to 4×10⁻¹⁵; none closer. |

Not recomputed: Theorem 1's equivalence (i) to (iv) and items 1 and 2 in general; Theorem 3 items 2 and 3; Corollary 3.1; Lemma 2 items 2 and 3; Lemma 3 item 3; Lemma 4 item 3. `earlier/falsify.py` block T5.n also finds, for 2, 3, 4, 5, 6, 8 and 16 equally spaced orientations, a positive density read as one half at every one of them; for even counts those densities are not the ones of item 4.

## 3. Symbols

Canonical symbols keep their canonical sense and no other: `r, θ, h` (geometry 1.2), `D = 1 − h` (geometry 2.1), `C` (geometry 2.2), `P` for a cell (geometry 3.1, 4.4), `d` (geometry 4.6), `J_3D` (geometry 6.5), `a = h, b = 1 − r` (fields 3.1), `s` (reference 3.4), `vol`, `S`, `G` (measurement 3.2, 3.4).

Local symbols, none a canonical object:

| Symbol | Local meaning | Must not be confused with |
|---|---|---|
| `Dom` | the cell domain of geometry 4.4, `{0 ≤ h < 1, 1 − h ≤ r ≤ 1}` | the fundamentals `SUBMISSION.md` writes `E`; not the complete state `X` of measurement 2.1 |
| `τ` | `(3/2π)·vol` restricted to `Dom`, a probability measure | not a declared reference measure of the model (reference 4.4); `S8` uses `τ` for a delay |
| `𝒢` | a sampling: a set of boundary heights in `[0, 1)`, chosen by the observer | canon declares none; not the gap `G` |
| `σ, s₀` | step and offset of a scale-even sampling, `σ > 0`, `0 ≤ s₀ < σ`: `𝒢 = {h : s(h) = s₀ + jσ, j = 0, 1, 2, …}` | |
| `δ, h₀` | step and offset of a height-even sampling, `δ > 0`, `0 ≤ h₀ < δ`: `𝒢 = {h₀ + jδ : j ≥ 0} ∩ [0, 1)` | the error probability `δ` of `S2`; the fundamentals submission uses `δ` and `h₀` otherwise |
| `w(P)` | record width of a cell `P` with pair `(a, b)`: the number of points of `𝒢` in the closed interval `[b, a]` | plays the role of the record width that `FRONTIER.md` D4 writes `m`; not the window `W` of measurement 4.4 |
| `k`, `m`, `m*`, `m₀` | integers used as thresholds on `w` | `m` here is not D4's record width |
| `c(σ, s₀)` | the constant of Theorem A item 1 | not the factor `c` of the contraction `T_c` (reference 3.5) |
| `χ` | `χ(z) = (1 − z)²(2 + z)/2` for `0 ≤ z ≤ 1`, `χ(z) = 0` for `z > 1` | |
| `x₁` | `D/r` on `Dom`; equal to `J_3D` | |
| `e₁`, `v₁` | in the proof of Theorem A item 1: the distance in `s` from `s(b)` up to the next sampled value, and the scale gap `s(a) − s(b)` | `v₁` is not the candidate `V` of measurement 9 |
| `β, β₀, ℓ, y, y′` | in Lemma A1 only: step, offset, a length and two positions in the height coordinate | `ℓ` is not the window length of the fundamentals Lemma 4 |
| `q` | a bound on the number of values of one variable (Theorem B) | `S1` and `S2` use `q` in three other senses |
| `N` | a number of snapshots (Theorem B) | the normalizer `n` of measurement 8.4; the number of inputs in claims 19 and 20; the number of orientations in the fundamentals Theorem 1 |
| `η, ζ` | a total-variation tolerance and a failure probability (Theorem B) | `S2` uses `η` for a cut-bit error |
| `K, K*` | a number of joint values of a block, and a bound on it (Theorem B) | `S1` §B6 writes `D`; not the canonical `D = 1 − h`; not the matrix `K` of `S8` |
| `U_i`, `p` | variables assigned to the sampled heights, and their joint law (Theorem B) | a declared boundary law, which canon does not supply |
| `B(P)`, `p_B`, `p̂_B` | the block of a cell: the variables on `𝒢 ∩ [b, a]`; their joint law; its empirical law from `N` snapshots | |
| `R, H, p₁` | in the comparators only: base radius, height and profile exponent of another solid of revolution | the fundamentals submission's `R_ψ` and `H_φ` |

## 4. Theorem A: the volume of cells by record width

**Class:** Derived. **Relation to the register:** a corollary, by counting, of `S1` §A5 (`dV = r² dr du dθ` with `u = d/r`; restated as Lemma 3 of the fundamentals `SUBMISSION.md`, which is not offered there) and of the departure density `π(1 − d²)` of `S4` §1 F3 (its line 31, inside what the register inspected; proved as Corollary 3.1 of the fundamentals `SUBMISSION.md`). `S4` line 110, which the register lists as not read, already ties lattice steps to departure. What this adds is the law of the count of sampled heights between a cell's setpoints.

**Assumptions.** Geometry 2.1, 4.4, 4.6, 5.1; reference 3.4; fields 3.1, 3.2 item 3; `vol` as in measurement 3.2 item 3. A sampling `𝒢` of one of the two kinds. No law and no variable. Cells are weighted by `τ`, that is by Euclidean volume: the weighting canon uses for the gap, and not a declared measure of the model (reference 4.4).

**Lemma A0 (restates `S1` §A5; proved here for use).** Under `τ` on `Dom`: `s(a) − s(b)`, `s(b)` and `θ` are independent; `s(a) − s(b)` is exponential with rate 1 and `s(b)` is exponential with rate 3. And for `0 ≤ z ≤ 1`: `τ{P : d(P) ≥ z} = χ(z)`.

*Proof.* On `Dom`, `vol = r dr dθ dD` with `0 < D ≤ r ≤ 1` (measurement 3.2 item 3; geometry 2.1, 4.4). Put `x₁ = D/r ∈ (0, 1]`. At fixed `r`, `dD = r dx₁`, so `vol = r² dr dθ dx₁` on `(0, 1] × [0, 2π) × (0, 1]`, a product measure of total mass `2π/3`. Under `τ`, then, `x₁` is uniform on `(0, 1]`, `r` has density `3r²`, `θ` is uniform, and the three are independent. By fields 3.1 and reference 3.4, `s(a) = −log D` and `s(b) = −log r`, so `s(a) − s(b) = −log x₁`, with `τ{−log x₁ ≥ z} = e^{−z}`, and `τ{−log r ≥ z} = τ{r ≤ e^{−z}} = e^{−3z}`. By geometry 4.6, `d = r − D`, so `{d ≥ z} = {0 < D ≤ 1 − z, D + z ≤ r ≤ 1}`, of volume `2π ∫₀^{1−z} [(1 − (D + z)²)/2] dD = π[(1 − z) − (1 − z³)/3] = (π/3)(1 − z)²(2 + z)`. Divide by `2π/3`. ∎

**Lemma A1 (counting, height coordinate).** For a height-even sampling and every cell `P`: `⌊d/δ⌋ ≤ w(P) ≤ ⌊d/δ⌋ + 1`.

*Proof.* Write `β = δ`, `β₀ = h₀`, and let the stretch be `[y, y + ℓ]` with `y = b ≥ 0` and `ℓ = a − b = d` (fields 3.2 item 3). *Upper bound:* if the stretch contains `k` sampled heights, the first and last are `(k − 1)β` apart, so `(k − 1)β ≤ ℓ` and `k ≤ ⌊ℓ/β⌋ + 1`. *Lower bound:* every half-open interval `[y′, y′ + β)` with `y′ ≥ 0` and `y′ + β ≤ a` contains a sampled height. If `y′ ≤ β₀` it is `β₀`, and `β₀ < β ≤ y′ + β`. If `y′ > β₀` it is the least `β₀ + jβ ≥ y′`, which is below `y′ + β`. In both cases it is below `a < 1`, so it is a point of `𝒢`. The stretch contains the `⌊ℓ/β⌋` disjoint intervals `[y + iβ, y + (i + 1)β)`, `i = 0, …, ⌊ℓ/β⌋ − 1`. ∎

**Theorem A.**

1. **Scale-even sampling, step `σ`, offset `s₀`.** For every integer `k ≥ 1`:
   `τ{w ≥ k} = c(σ, s₀)·e^{−(k−1)σ}`, with `c(σ, s₀) = (3/2)·[e^{−s₀} − e^{−3s₀} + e^{−3s₀}·(e^{2σ} − 1)/(e^{3σ} − 1)]`, and `e^{−σ} < c(σ, s₀) < 1`.
   So `w` is geometric from 1 upward: `τ{w = 0} = 1 − c` and `τ{w = k} = c·(1 − e^{−σ})·e^{−(k−1)σ}`. For `s₀ = 0` and `σ = log 2`, `c = 9/14`.
2. **Height-even sampling, step `δ`, any offset.** For every integer `m ≥ 0`: `χ((m + 1)δ) ≤ τ{w ≥ m + 1} ≤ χ(mδ)`.

*Proof.* (1) For a cell put `x = s(b) ≥ 0` and `v₁ = s(a) − s(b) ≥ 0`, so its stretch in the `s` coordinate is `[x, x + v₁]`. Let `e₁(x)` be the distance from `x` up to the least sampled value that is `≥ x`: `e₁ = s₀ − x` if `x ≤ s₀`, and `e₁ = s₀ + jσ − x` if `s₀ + (j − 1)σ < x ≤ s₀ + jσ`, `j ≥ 1`. Then `0 ≤ e₁ < σ`. The sampled values in the stretch are at `x + e₁, x + e₁ + σ, …`, so `w ≥ k` exactly when `v₁ ≥ e₁ + (k − 1)σ`. By Lemma A0, `v₁` is independent of `x` and `τ{v₁ ≥ z} = e^{−z}`, so `τ{w ≥ k} = E[e^{−e₁(x)}]·e^{−(k−1)σ}`, the mean taken over `x` with density `3e^{−3x}`. That mean is

`∫₀^{s₀} e^{−(s₀ − x)}·3e^{−3x} dx + Σ_{j≥1} ∫_{s₀+(j−1)σ}^{s₀+jσ} e^{−(s₀ + jσ − x)}·3e^{−3x} dx = (3/2)(e^{−s₀} − e^{−3s₀}) + (3/2)e^{−3s₀}(e^{2σ} − 1)·Σ_{j≥1} e^{−3jσ}`,

and `Σ_{j≥1} e^{−3jσ} = 1/(e^{3σ} − 1)`. Since `0 ≤ e₁ < σ` and `e₁` is not almost surely `0`, `e^{−σ} < c < 1`. (2) By Lemma A1, `w ≥ m + 1` forces `⌊d/δ⌋ ≥ m`, that is `d ≥ mδ`; and `d ≥ (m + 1)δ` forces `w ≥ m + 1`. So `{d ≥ (m + 1)δ} ⊆ {w ≥ m + 1} ⊆ {d ≥ mδ}`, and Lemma A0 gives the measures (`d < 1` by geometry 5.1, so `χ = 0` beyond `1`). ∎

**Remark A.2 (the same in units of volume).** `vol = (2π/3)·τ` on `Dom`, so the cells with `w ≥ k` have Euclidean volume `(2π/3)·c·e^{−(k−1)σ}`, and no region contains more volume of such cells than that. This is Theorem A rescaled. It says nothing about any drawing rule for `S`.

**Scope and limits.**

- `w` counts sampled heights. It depends on the sampling. Nothing here is invariant under refinement (claim 4).
- A volume is not a dependence. For pure parity on finitely many sampled heights (claim 3), the whole dependence sits in the one pair of extreme heights, the block of greatest record width. The cells of large `w` can be small in volume and hold everything.
- No observation law is implied. That a record of `w` heights can be taken in one episode is rung D4 of `FRONTIER.md`, which is unproved.

**`FRONTIER.md` §E.** Properties the proof uses. Item 1: the bounds of the cell domain (geometry 4.4), the volume element (measurement 3.2 item 3), `D` (geometry 2.1), the scale coordinate (reference 3.4), the pair `(a, b)` (fields 3.1). Item 2: those, and `d = r − D` (geometry 4.6), `d = a − b` (fields 3.2 item 3), `d < 1` (geometry 5.1). Not used: the equality of the arms; the swap (`s(a) − s(b) = −log J_3D` relates item 1 to the volume factor of geometry 6.5 item 6, but no step uses the swap); either field. Generic comparators, worked (`checks2.py:X3`):

- A generic totally ordered family of sampled variables has record widths and no volume. It has no counterpart of either item.
- A straight cone of base radius `R` and height `H`, with scale `−log(1 − h/H)` and cell domain between the cone and `r = R`: item 1 holds unchanged, with the same `c`; item 2 holds with `δ/H` in place of `δ`.
- A solid whose profile radius is `R(1 − h/H)^{1/p₁}`, with scale `−log(profile radius / R)`: the scale gap between a cell's setpoints is exponential with rate `p₁`. Item 1 then holds with ratio `e^{−p₁σ}` and another constant.

**Not specific to 45°, and not specific in form to a straight cone. The straight cone fixes the rate 1.**

## 5. Theorem B: the share of cell volume beyond a snapshot budget

**Class:** Conditional. **Relation to the register:** claim 5 (`S1` §B6) holds the sufficient count for reconstructing a law on a given number of symbols and classes the hierarchy as "a law-level result, not an efficient estimator"; `FRONTIER.md` B1 words the cost as "can need exponentially many cells". Claim 22 (`S2` §7) compares reconstruction with targeted detection. What this adds: if cells are weighted by Euclidean volume and heights are sampled evenly in `s`, the exponential growth of that count in record width and the geometric law of Theorem A combine into a power of the budget.

**Assumptions.** Those of Theorem A item 1, including the weighting of cells by `τ`. Variables `U_i` on the points of `𝒢`, on one meridian or declared per height, each with at most `q ≥ 2` values, with a joint law `p` (a declared boundary law; canon supplies none: reference 4.6, fields 4.2). `N` independent snapshots, each of all the variables of the blocks concerned. `0 < η < 1`, `0 < ζ < 1`. `TV` is total-variation distance; `log` is the natural logarithm; `c = c(σ, s₀)`.

**Theorem B.**

1. **Every law.** Let `K* = ⌊(2η²N − log(1/ζ))/log 2⌋ − 1` and suppose `K* ≥ q`. Put `m* = ⌊log_q K*⌋ ≥ 1`. For every cell with `w(P) ≤ m*`: `Pr[TV(p̂_B, p_B) ≤ η] ≥ 1 − ζ`. The cells for which this is not shown are those with `w ≥ m* + 1`, and `τ{w ≥ m* + 1} = c·e^{−m*σ} < c·e^{σ}·(K*)^{−σ/log q}`.
2. **A law for which the power is attained.** If the `U_i` are independent and each uniform on exactly `q` values, then for every cell with `q^{w(P)} > N/(1 − η)`, `TV(p̂_B, p_B) > η` in every sample. With `m₀ ≥ 1` the least integer such that `q^{m₀} > N/(1 − η)`, these cells have `τ`-measure `c·e^{−(m₀−1)σ} ≥ c·(N/(1 − η))^{−σ/log q}`.
3. **Height-even sampling.** Items 1 and 2 hold with `c·e^{−m*σ}` replaced by the upper bound `χ(m*δ)` and `c·e^{−(m₀−1)σ}` by the lower bound `χ(m₀δ)`, and without the two power-law inequalities.

*Proof.* (1) A block of `w ≤ m*` variables has at most `K = q^w ≤ q^{m*} ≤ K*` joint values. `TV(p̂_B, p_B)` is the largest, over the `2^K` sets of joint values, of the absolute difference between the masses the two laws give the set. By Hoeffding's inequality each such difference exceeds `η` with probability at most `2e^{−2Nη²}`, so by a union bound `Pr[TV > η] ≤ 2^{K+1} e^{−2Nη²}`. This is at most `ζ` exactly when `K ≤ (2η²N − log(1/ζ))/log 2 − 1`, which holds for `K ≤ K*`. The remaining cells have `w ≥ m* + 1`; Theorem A item 1 gives their measure; and `m* > log_q K* − 1` gives `e^{−m*σ} < e^{σ}·e^{−σ log_q K*} = e^{σ}(K*)^{−σ/log q}`. (2) The block is uniform on `q^w` joint values, and `N` snapshots show at most `N` of them. The set of joint values not shown has mass at least `1 − N/q^w > η` under `p_B` and mass `0` under `p̂_B`. The cells concerned are those with `w ≥ m₀`; Theorem A item 1 gives `c·e^{−(m₀−1)σ}`; and `q^{m₀−1} ≤ N/(1 − η)` gives `(m₀ − 1) ≤ log_q(N/(1 − η))`. (3) The same with Theorem A item 2. ∎

**Corollary B.1.** Fix `q`, `σ`, `s₀`, `η`, `ζ`, and take `N` large enough that `K* ≥ q`. The `τ`-share of cells whose block law is not shown, per cell and with probability `1 − ζ`, to be within `η` of its empirical law is below `c·e^{σ}(K*)^{−σ/log q}`. For independent uniform variables the `τ`-share of cells whose block law is certainly not within `η` is at least `c·(N/(1 − η))^{−σ/log q}`. Both are constants times `N^{−σ/log q}`. For two-valued variables sampled at each halving of `D` (`q = 2`, `σ = log 2`) the exponent is `1`.

**Worked numbers** (`checks2.py:X2`; `q = 2`, `σ = log 2`, `s₀ = 0`, `η = 0.1`, independent fair variables): the widest block whose empirical law is within `η` in at least 90% of samples has 5, 9 and 12 heights at `N = 10³, 10⁴, 10⁵`. The share of cell volume beyond it is `(9/14)·2^{−5} = 0.02009`, `(9/14)·2^{−9} = 0.001256`, `(9/14)·2^{−12} = 0.000157`: a fall by `2⁷ = 128` over two decades, a staircase about the exponent `1`.

**Scope and limits.**

- What the geometry contributes is the rate-1 exponential law of `s(a) − s(b)` under volume weighting. `σ` and `q` are the observer's choices, and `τ` is not a declared measure of the model. The cost per block, `q^w` joint values with a Hoeffding count, is claim 5 and is generic.
- The task is reconstruction of a block's law by its empirical law, in total variation. A test of one declared pattern can cost far less (claims 10 to 12 and 22). Other estimators and other losses are not addressed.
- Item 1 is per cell. A statement holding for all blocks at once needs `ζ` divided by the number of distinct blocks.
- A share of volume, not of dependence: the second scope note of Theorem A applies unchanged.
- Snapshots are assumed independent and of a whole block in one episode (`FRONTIER.md` D4). Neither is established for any instrument.
- Under a height-even sampling there is no power law. The share not shown is at most `χ(m*δ)`, and the share reaches `0` only when the full table of all sampled heights is affordable.

**`FRONTIER.md` §E.** As for Theorem A item 1, with Hoeffding's inequality added. Generic comparators: a generic ordered family with the same snapshots reproduces the per-block bound, which is claim 5, and has no volume to take a share of; a straight cone reproduces the statement; a power profile of exponent `p₁` reproduces it with exponent `p₁σ/log q`. **Not specific to 45°, and not specific in form to a straight cone.**

## 6. Rows offered for the claims register

The verification column describes this source only: the proofs have not been read by the register and the checks have not been rerun by it.

| Claim | Class | Source | Assumptions and scope | Verification |
|---|---|---|---|---|
| With `w` the number of sampled heights between a cell's setpoints and `τ` normalized Euclidean volume on the cell domain: for heights sampled evenly in `s` with step `σ` and offset `s₀`, `τ{w ≥ k} = c·e^{−(k−1)σ}` for `k ≥ 1`, `c = (3/2)[e^{−s₀} − e^{−3s₀} + e^{−3s₀}(e^{2σ} − 1)/(e^{3σ} − 1)]`; for heights sampled evenly in `h` with step `δ`, `χ((m+1)δ) ≤ τ{w ≥ m + 1} ≤ χ(mδ)`, `χ(z) = (1 − z)²(2 + z)/2` | Derived | this source, Theorem A; a corollary by counting of `S1` §A5 and `S4` §1 F3 | Euclidean-volume weighting of cells, which is not a declared measure of the model; a sampling chosen by the observer; no law; a volume, not a dependence; same law on every straight cone, rate `p₁` on a power profile | Proof given in this source. Numerical checks `checks2.py:X1` and `checks2b.out` (formula against the share of volume-uniform cells, nine samplings; fails on a wrong rate, offset term or exponent; largest difference 0.00027 on 2,000,000 cells), `checks.py:S2` (the height-even bounds), `checks2.py:X3` (the comparators) |
| Under the assumptions of the row above for sampling in `s`, with variables of at most `q` values on the sampled heights and `N` independent whole-block snapshots, and `K* = ⌊(2η²N − log(1/ζ))/log 2⌋ − 1 ≥ q`: the `τ`-share of cells whose block law is not shown, per cell and with probability `1 − ζ`, to be within total variation `η` of its empirical law is below `c·e^{σ}(K*)^{−σ/log q}`; for independent uniform variables the share certainly not within `η` is at least `c·(N/(1 − η))^{−σ/log q}` | Conditional | this source, Theorem B and Corollary B.1; uses the count of claim 5, re-proved | A declared boundary law; independent whole-block snapshots; empirical-law reconstruction in total variation only; per cell; volume weighting as above | Proof given in this source. Numerical checks `checks.py:S3` (the lower side at the claimed threshold; it cannot detect a threshold set too low) and `checks2.py:X2` (widest reconstructed blocks 5, 9, 12 at `N = 10³, 10⁴, 10⁵`; exact shares 0.02009, 0.001256, 0.000157, inside the two bounds) |

## 7. What each item costs to adopt and what it gives

| Item | New local symbols | Assumptions beyond canon | Depends on | Gives |
|---|---|---|---|---|
| Position on rows 16 to 18 | none | none | nothing | The origin's position on record against three Disputed rows. No class changes. |
| Recomputation | none | none | the fundamentals `SUBMISSION.md` at `cb4a99d0` | A second numerical computation of that source's two offered results (Theorem 1 items 3 to 5 for up to six orientations; Theorem 3 item 1; Corollary 3.2) and of three lemmas it does not offer |
| Theorem A | `𝒢`, `w`, `c`, `χ` | a sampling of heights chosen by the observer; cells weighted by Euclidean volume | `S1` §A5, `S4` §1 F3 | The law of the record width of `FRONTIER.md` D4 under volume weighting: geometric in `s`, with an exact constant |
| Theorem B | `q`, `N`, `η`, `ζ`, `K*`, `m*`, `m₀` | a declared boundary law with bounded alphabets; independent whole-block snapshots | Theorem A; the count of claim 5 | If cells are weighted by volume, the share beyond a budget `N` falls as `N^{−σ/log q}`. For `FRONTIER.md` Priority 1 this is one worked cost law; its scope notes say what in it is geometry and what is the observer's |

What these do not give: nothing here bears on the drawing rule for `S`, on where dependence lies, or on any advantage of the canonical cone over another solid.

Held back, with the reason:

- A bound for an unknown response on a block, and the upward bias of count-based block information. Both are generic, both need a declared response, and neither uses the cone. They stay in this lane's scratch record.
- Every statement under the sign-and-order condition of row 16.
- Comparisons of a cut set from one part's direction with a turned cut. They need a decomposition of a canonical object into two measures, which canon does not supply.
- Everything this lane derived from a law of motion. Canon leaves dynamics and coupling unspecified (fields 1.1, 2.5).

What would make Theorems A and B of no use: a realization in which cells are never weighted by Euclidean volume, or in which heights are never sampled evenly in `s` or in `h`.

## 8. What this source does not claim

- No canon amendment, no new canonical symbol, no candidate realization of `L2`, `L3`, `S` or `V_product`, no drawing rule.
- No observation law, synchronization mechanism or field coupling.
- No statement about where dependence lies, and no advantage of 45° or of a straight cone.
- No sample-count statement for targeted tests, for estimators other than the empirical law, or for losses other than total variation.
- Nothing about a response, a prediction or a later moment.

## 9. Review findings and their disposition

Review of the first version: `review.md`. Verdict there: hold; no false theorem.

| ID | Finding | Disposition |
|---|---|---|
| B1 | Sections 1 to 4 cited a version of the fundamentals submission replaced minutes later | Fixed. Re-keyed to `cb4a99d0`, named in the header; section 2 rebuilt on its numbering, with a column saying which statements are offered there. |
| B2 | Section 9 empty | Fixed: this table. |
| S1 | "Checked here" is the register's own wording | Fixed. Section 2 now says "recomputed numerically by a second lane … not rerun by the register". |
| S2 | `earlier/falsify.py` was written against another note; it covered item 3 only for two orientations | Fixed. Section 2 says so; items 3 to 5 are now recomputed directly in `checks2.py:X4` for one to six orientations. |
| S3 | A check that could not fail on its own; a check blind to a threshold set too low | Fixed. The first is no longer cited. The second is cited with that limit stated. |
| S4 | "A fall by a factor 100" was sampling noise; the exact fall is 128 | Fixed. Theorem A item 1 is now the exact law (the reviewer's closed form at offset 0, extended here to any offset and checked on 2,000,000 cells); shares are computed from it. |
| S5 | Corollary A.1 was Theorem A times `2π/3`; "for every drawing rule" was vacuous and pointed at an open question it does not touch | Accepted. The corollary is now Remark A.2 and says so. The pointer to `FRONTIER.md` §F is removed; section 7 says the results do not bear on the drawing rule. |
| S6 | "The geometry constrains cost" overstated a volume-weighting fact times an observer's step | Accepted. Theorem B's relation, assumptions, first scope note and "Gives" entry now state what is geometry and what is the observer's. |
| S7 | "Specific to a straight cone" false as to form; comparator not worked for item 2 | Fixed. Comparators worked for both items and for a power profile (`checks2.py:X3`); the classification now reads "not specific in form to a straight cone". |
| S8 | This file is not S6 | Accepted. Section 0 says so; "S6 becomes inspectable" is removed; `S2`'s wording of each claim is quoted. |
| S9 | "Superseded" contradicted the other lane's own relation paragraph; an unverifiable priority aside | Fixed. Row 17 now reads "nothing to add" and quotes that lane; the aside is removed. |
| S10 | A quotation attributed to the wrong source | Fixed. It is attributed to `FRONTIER.md` B1, and claim 5's own wording is quoted. |
| S11 | `V` used against the canonical `V`; `m` in two senses; check labels read as source identifiers | Fixed. The proof of Theorem B names no set; the symbol table separates `w` from D4's `m`; checks are cited as `checks.py:…` and `checks2.py:…`. |
| S12 | Row 2 omitted `K* ≥ q` and "per cell" | Fixed in the row and in Corollary B.1. |
| N1 | Theorem 5.3 of the cited paper could not be checked by the reviewer | Row 16 now says who read the paper, when, what each reading recorded, and that neither was repeated. |
| N2 | The §E list omitted three canon items and mixed the two items | Fixed; split by item. |
| N3 | A hypothesis placed on the wrong clause in Corollary A.1 | Moot: the corollary is removed. |
| N4 | The exact law was one line away | Adopted as Theorem A item 1. |
| N5 | The new content is thin | Accepted. The relation paragraph calls Theorem A a corollary by counting. |
| N6 | An ambiguous pair of figures | Fixed: blocks E2b and E2d, outside the cone. |
| N7 | `checks.py`'s header says 600 where the code tests 700, says five heights where three-valued laws use four, and names an old path | `checks.py` is kept unchanged as the first run. The three mismatches are as the reviewer states. That its expectations preceded its first run rests on this lane's word. |
| N8 | Corollary B.1 omitted two conditions | Fixed. |
| N9 | Further letter collisions | Fixed by renaming (`χ`, `ζ`, `ℓ`, `p₁`) or by a note in the symbol table. |
| N10 | A scratch path cannot be registered | Stated in the header. This session is read-only and cannot place the file. |
| N11 | "Withdrawn by origin" and "superseded" are not register classes | Fixed. Section 1 asks for no class change, only that the position be noted. |
| N12 | An ambiguous "it" | Fixed. |
