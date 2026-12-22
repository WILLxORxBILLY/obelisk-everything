# Two results and two standard lemmas offered to the research frontier

| Field | Value |
|---|---|
| Title | "Two results and two standard lemmas offered to the research frontier" (third version) |
| Lane, as this source states it | Worker research session, tracker #245, 16 November 2026. Conditional research, not canon. Agent-written. |
| Location | `/Users/will/Developer/obelisk/.claude/worktrees/obelisk-fundamentals-8e9e73/records/runs/20261115-obelisk-fundamentals/SUBMISSION.md` |
| Foundation inspected | The five files of `canon/` as frozen at `8ffde112`, with `FRONTIER.md` and `SOURCE_MAP.md` at `4f56355a`, read in full on 16 November 2026. Nothing there was written to. |
| Outside sources inspected | `S1` §A5, §D1, §D3 (lines 75 to 106, 390 to 410, 473 to 489); `S2` §1, §2.1, §6, §9 (lines 15 to 48, 73 to 97, 422 to 476, 598 to 610); `S4` §1 and its Theorems 1 and 2 (lines 23 to 143). The hashes of `S1` and `S2` matched `SOURCE_MAP.md` §3. |
| Checks | `checks24.py`, output `checks24.out`: sixteen checks, all held. Its first run is kept as `checks24-run1.out` (all sixteen held); four checks (C4, C9, C12, C13) were then tightened on the second review's notes and the file run again. History, kept on file: `checks23.py` with output `checks23.out`, in which two checks (T1d, T3e) failed because of how the tests were built (floating-point membership of an atom at an exact arc endpoint; a tolerance below rounding error), and `checks23b.py` with output `checks23b.out`, the diagnosed re-run. None of these has been rerun by the register. |
| Review | Two passes by one independent reviewer, both in the same folder. `review-submission.md`, on the first version: hold, 6 blockers, 16 should-fix, 6 notes. `review-submission-2.md`, on the second version: pass with changes, 0 blockers, 3 should-fix, 6 notes. `review-submission-3.md`, on the changes from the second version to the third: pass, 0 blockers, 0 should-fix, 2 notes; it judged that none of the three offered rows would be sent back as written. Section 8 lists every finding of all three and what was done. The only changes since the third pass are the two notes it raised (section 8, last table) and this row. |

**This document proposes no canon amendment** (`FRONTIER.md` §G). It offers two results as research entries (Theorems 1 and 3) and supplies two standard lemmas (Lemmas 2 and 4) that are **not** offered as register rows. Nothing here defines `L2`, `L3`, `S`, `G` or `V_product`, declares `X_A`, a reference measure, a field variable or an observation kernel (reference 4.6), or asserts a property of either field.

## 0. What is not offered, and why

An earlier list from this lane named thirteen items. Most are already stated in the outside reports. They are listed here so that nobody sends them again.

**Held by the register** (sources the register inspected in full, or numbered claims):

| Item | Where |
|---|---|
| Rotating a measure on the circle changes only the phases of its Fourier coefficients | `S1` §D1 |
| A half-circle count has Fourier multiplier zero at every nonzero even frequency and nonzero elsewhere; its null space, with atoms | `S2` §2.1; claim 7 |
| A measure invariant under rotation by `2π/q` gives every half-open arc of length `2π/q` the same mass | `S1` §D3; claim 7 |
| A single fixed orientation can read exactly one half on a first-harmonic measure | follows from the formula `p_φ − 1/2 = (1 − 2η)(2a/π)cos(φ − ψ)` of `S2` §6 Claim B |
| A cut whose orientation is drawn uniformly on the circle and not recorded is a fair coin for every angular law | `S2` §6 Claim B |
| `dV = r² dr du dθ` with `u = d/r` on the cell domain, and its scaling under the apex contraction | `S1` §A5; `SOURCE_MAP.md` §5 row A5 |
| The conditional mutual information of two endpoint variables given those between, and its split by order | claim 1 (`S1` Theorem B) |

**Stated in `S4`, not registered.** `SOURCE_MAP.md` §3 records `S4` as partly inspected and uses no claim from its unread lines. The following are in `S4`; they are not mine, and I do not treat them as registered or rely on them:

| Item | Where in `S4` |
|---|---|
| The volume of cells with departure in `[d, d + dd]` is `π(1 − d²) dd` | §1 F3, line 31 (inside the range `SOURCE_MAP.md` lists as read; not entered as a claim). A proof is Corollary 3.1 below. |
| `J = (1 − h)/r = 1 − d/r = e^{−Δs}` | §1 F5, line 38, and Theorem 1(d) (lines not inspected by the register). Proved from canon in Lemma 3 below. |
| `κ(i, j)` sums to the total correlation; the block identity; "Markov of order `k` exactly when `κ = 0` beyond `k` steps" | Theorem 2(a) to (d) (lines not inspected by the register). Lemma 4 below is proved from the chain rule without them. |

## 1. Symbols

Canonical symbols used in their canonical sense: `r, θ, h` (geometry 1.2); `D = 1 − h` (geometry 2.1); `d` (geometry 4.6); `J_3D = (1 − h)/r` and `Φ` (geometry 6.5); `E°, I°, Γ₀` (geometry 6.5); `a = h, b = 1 − r` (fields 3.1); `s` and `T_c` with factor `c` (reference 3.4, 3.5); `vol` (measurement 3.2); `φ` as the orientation of an observation operation (measurement 7.2). In Theorem 1 and Lemma 2, `θ` denotes a point of a circle `ℝ/2πℤ`; it is the canonical angular coordinate only if a realization declares a measure in that coordinate.

Local symbols. None is a canonical object.

| Symbol | Local meaning | Note |
|---|---|---|
| `𝕊¹` | `ℝ/2πℤ` | |
| `H_φ` | the half-open arc `[φ, φ + π)` mod `2π` | as in `S2` §1; the `H` here is not a height |
| `ν`, `ν'`, `ν''` | finite positive Borel measures on `𝕊¹` | as in `S2` §2.1 and `S1` §D3, where `ν` may be signed; not the measure on cells that `S4` calls `ν` |
| `ν̂(k)` | `∫ e^{ikθ} dν(θ)`, `k ∈ ℤ` | for a probability measure this is `m_k` of `S1` §D1 |
| `R_ψ ν` | the rotated measure, `(R_ψ ν)(B) = ν(B − ψ)` | as `R_π ν` in `S2` §2.1; the `R` here is not a radius |
| `f_ν(φ)` | `ν(H_φ) − ν(𝕊¹)/2` | |
| `ξ`, `ξ̂(k)` | a Borel probability measure on `𝕊¹` (an orientation design) and `∫ e^{ikφ} dξ(φ)` | as in `S2` §6 Claim B |
| `Z(ν, ξ; ψ)` | `∫ f_{R_ψ ν}(φ)² dξ(φ)` | `S2` §6 uses arcs centred at `φ`; at `η = 0` its `𝒮(ξ)` is the infimum over phase of the same expected squared contrast for its first-harmonic family, for the design shifted by `π/2`. The shift does not change condition (iii) of Theorem 1. |
| `N` | a number of orientations | not the normalizer `n` of measurement 8.4 |
| `β₁, β₂`; `α` | amplitudes of two harmonics; a phase | |
| `F`, `Λ` | a bounded Borel function on `ℝ/πℤ`; a trigonometric polynomial | proofs of Theorem 1 only |
| `i`, `j`, `k` | `i` is the imaginary unit in Theorem 1 and Lemma 2 and an index in Lemma 4; `j`, `k` are integers | |
| `z₁, z₂, ζ`; `δ`; `χ` | complex numbers; the ratio `\|z₂\|/\|z₁\|`; an argument | Lemma 2 only |
| `E` | the cell domain of geometry 4.4, `E = E° ∪ Γ₀` | |
| `τ` | `vol` restricted to `E`, divided by `vol(E) = 2π/3` | a normalized volume; not a declared reference measure or a law of the model (reference 4.4) |
| `Ψ`; `y_⊥, y₃` | a map on `E`; cylindrical coordinates of a point of `ℝ³` (distance from an axis; coordinate along it) | Theorem 3 |
| `r₀, H₀` | base radius and height of a straight cone | generic comparator only; `H₀` is unrelated to `H_φ` and to the sampled heights `h_i` |
| `m` | a number of sampled boundary heights `h_1 < … < h_m` in `[0, 1)` | `h_i` are heights in the canonical sense |
| `U_1, …, U_m`; `p`; `x = (x_1, …, x_m)` | declared variables indexed by those heights; their joint probability mass function; a value | a declared law, which canon does not supply; lower-case `x` is not a complete state |
| `κ(i, j)` | `I(U_i ; U_j \| U_{i+1}, …, U_{j−1})` | equals `Σ_q κ_q` of claim 1 for that interval |
| `ℓ`; `v_j`; `p_ℓ` | a window length, `0 ≤ ℓ ≤ m − 1`; the window `(x_{max(1, j−ℓ)}, …, x_{j−1})`; `p_ℓ(x) = ∏_{j=1}^{m} p(x_j \| v_j)` | where `p(v_j) = 0`, `p(· \| v_j)` is set to any fixed probability mass function |
| `KL(p ‖ p̃)` | Kullback–Leibler divergence, natural logarithm | written `KL`, not `D` |
| `p̃` | a law that is Markov of order `ℓ` in the order of heights | |
| `g` | a function on `{0, 1, …, m − 1}` with `g(0) = 0` | not a gap function |

## 2. Theorem 1: orientation designs beyond the first harmonic

**Class:** Derived (the equivalence and items 1 to 3) and No-go (items 4 and 5).

**Relation to the register.** `S2` §6 Claim B, which the register holds inside claim 17, proves for the first-harmonic family that the worst-phase expected squared contrast is at most its phase average, with equality whenever `ξ̂(2) = 0`, "including uniform rotation and two equally weighted orthogonal orientations", and says that statement does not "cover higher harmonics". Theorem 1 covers every harmonic and every finite positive measure, atoms included. It leaves the class of claim 17 (Disputed) unchanged; item 5 shows that the two-orientation design fails on a measure with a first and a third harmonic.

**Assumptions.** `ν` is a finite positive Borel measure on `𝕊¹`; `ξ` is a Borel probability measure on `𝕊¹`. The quantity is the exact mass `ν(H_φ)` (the "exact population mass" row of `S2` §1): no sampling and no readout error.

**Lemma 1 (known; stated for the proofs, not offered).** For every finite positive Borel `ν`:

1. `f_{R_ψ ν}(φ) = f_ν(φ − ψ)`.
2. `f_ν(φ + π) = −f_ν(φ)`.
3. `f_ν` is bounded, Borel and left-continuous.
4. `(1/2π) ∫₀^{2π} f_ν(φ) e^{ikφ} dφ` equals `ν̂(k)/(iπk)` for odd `k` and `0` for even `k`, `k = 0` included.

*Proof.* (1) `(R_ψ ν)(H_φ) = ν(H_φ − ψ) = ν(H_{φ−ψ})`, and the total mass is unchanged. (2) `H_φ` and `H_{φ+π}` partition `𝕊¹`, so `ν(H_{φ+π}) = ν(𝕊¹) − ν(H_φ)`. (3) `\|f_ν\| ≤ ν(𝕊¹)/2`. Measurability: `{(θ, φ) : θ ∈ H_φ}` is a Borel set, so `φ ↦ ν(H_φ)` is Borel by Fubini. Left-continuity: let `φ_n ↑ φ*`. For each `θ`, `1[θ ∈ H_{φ_n}] → 1[θ ∈ H_{φ*}]`: `θ = φ*` lies in `H_{φ_n}` for all large `n`; `θ = φ* + π` lies in none; a `θ` in the open arc `(φ*, φ* + π)` lies in `H_{φ_n}` once `φ_n + π > θ`; a `θ` in the open arc `(φ* + π, φ* + 2π)` lies in `H_{φ_n}` only while `φ_n ≤ θ`, hence in none for large `n`. Dominated convergence gives `f_ν(φ_n) → f_ν(φ*)`. (4) `θ ∈ H_φ` exactly when `φ ∈ (θ − π, θ]` mod `2π`. By Fubini, `(1/2π) ∫ ν(H_φ) e^{ikφ} dφ = (1/2π) ∫ [∫_{θ−π}^{θ} e^{ikφ} dφ] dν(θ)`. For `k ≠ 0` the inner integral is `e^{ikθ}(1 − (−1)^k)/(ik)`, which is `2e^{ikθ}/(ik)` for odd `k` and `0` for even `k`. For `k = 0` it is `π`, giving `ν(𝕊¹)/2`, which the constant in `f_ν` removes. ∎

**Theorem 1.** For a Borel probability measure `ξ` on `𝕊¹` the following are equivalent.

- (i) For every finite positive Borel measure `ν` on `𝕊¹`, `Z(ν, ξ; ψ)` does not depend on `ψ`.
- (ii) `Z(ν, ξ; ψ)` does not depend on `ψ` when `ν` has density `(1/2π)(1 + ½ cos θ)`, and, for every integer `j ≥ 2`, when `ν` has density `(1/2π)(1 + ¼ cos θ + ¼ cos((2j − 1)θ))`.
- (iii) `ξ̂(k) = 0` for every even `k ≠ 0`.
- (iv) The image of `ξ` under `φ ↦ φ mod π` is the uniform probability measure on `ℝ/πℤ`.

Further:

1. **Common value.** When (i) to (iv) hold, `Z(ν, ξ; ψ) = (1/2π) ∫₀^{2π} f_ν(φ)² dφ = (2/π²) Σ_{k ≥ 1, k odd} \|ν̂(k)\|²/k²` for every `ν` and `ψ`.
2. **Infimum over rotations.** For every `ν` and every `ξ`, `inf_ψ Z(ν, ξ; ψ) ≤ (1/2π) ∫₀^{2π} f_ν(φ)² dφ`. Equality holds for every `ν` if and only if (iii) holds.
3. **`N` equally spaced orientations, a sufficient condition.** Let `N ≥ 1`, `φ₀ ∈ 𝕊¹`, and `ξ_N` the uniform probability on `{φ₀ + jπ/N : j = 0, …, N − 1}`. If `ν̂(k) = 0` for every odd `k` with `\|k\| ≥ N`, then `Z(ν, ξ_N; ψ) = (1/2π) ∫₀^{2π} f_ν(φ)² dφ` for every `ψ`.
4. **The condition of item 3 cannot be weakened by one odd order.** For every `N ≥ 1` there is a strictly positive smooth density, whose largest odd harmonic is the least odd integer `≥ N`, for which `Z(ν, ξ_N; ψ)` depends on `ψ`: `(1/2π)(1 + ½ cos θ)` for `N = 1`; `(1/2π)(1 + ½ cos Nθ)` for odd `N ≥ 3`; `(1/2π)(1 + ¼ cos((N − 1)θ) + ¼ cos((N + 1)θ))` for even `N`. The condition of item 3 is sufficient and not necessary: for even `N`, a density whose only harmonic is `N + 1` has `Z(ν, ξ_N; ψ)` constant.
5. **Finite support.** If `ξ` has finite support, (i) fails. For `N = 2`, `φ₀ = 0` and every `α`, the density `(1/2π)(1 + ⅕ cos(θ − α) + ⅗ cos(3θ + α))` is strictly positive, has `ν̂(1) ≠ 0` and `ν̂(3) ≠ 0`, and has `ν(H_0) = ν(H_{π/2}) = 1/2`. So for two orthogonal orientations `inf_ψ Z = 0` on a measure for which `(1/2π) ∫ f_ν² > 0`.

*Proof.*

(iii) ⇔ (iv). Let `ξ̃` be the image of `ξ` on `ℝ/πℤ`. Its Fourier coefficients are `∫ e^{2ijx} dξ̃(x) = ξ̂(2j)`, `j ∈ ℤ`. A finite Borel measure on a circle is determined by its Fourier coefficients, and the uniform probability is the one whose coefficients vanish for `j ≠ 0`.

(iv) ⇒ (i), and item 1. By Lemma 1(2), `f_ν²` has period `π`, so `f_ν²(φ) = F(φ mod π)` for a bounded Borel `F` on `ℝ/πℤ`. By Lemma 1(1), `Z(ν, ξ; ψ) = ∫ F((φ − ψ) mod π) dξ(φ) = ∫ F(x − ψ) dξ̃(x) = (1/π) ∫₀^{π} F(x − ψ) dx = (1/π) ∫₀^{π} F(x) dx`, by (iv) and the translation invariance of Lebesgue measure. This equals `(1/2π) ∫₀^{2π} f_ν²`. `f_ν` is bounded, so it is in `L²`, and Parseval with Lemma 1(4) gives `(1/2π) ∫ f_ν² = Σ_{k odd} \|ν̂(k)\|²/(π²k²)`. Since `ν` is real, `\|ν̂(−k)\| = \|ν̂(k)\|`, which gives the stated sum.

(i) ⇒ (ii). The densities in (ii) are at least `(1/2π)·½ > 0`.

(ii) ⇒ (iii). For the density `(1/2π)(1 + β₁ cos θ + β₂ cos kθ)` with `k` odd, integrating over `H_φ` gives `f_ν(φ) = −(β₁/π) sin φ − (β₂/(πk)) sin kφ`. From `sin² x = (1 − cos 2x)/2`, `2 sin x sin kx = cos((k − 1)x) − cos((k + 1)x)`, Lemma 1(1), and `∫ cos(n(φ − ψ)) dξ(φ) = Re(e^{−inψ} ξ̂(n))`,

`Z(ν, ξ; ψ) = const − (β₁²/2π²) Re(e^{−2iψ} ξ̂(2)) − (β₂²/(2π²k²)) Re(e^{−2ikψ} ξ̂(2k)) + (β₁β₂/(π²k)) [Re(e^{−i(k−1)ψ} ξ̂(k − 1)) − Re(e^{−i(k+1)ψ} ξ̂(k + 1))]`.

With `β₂ = 0`, `β₁ = ½`: this is constant in `ψ` only if `ξ̂(2) = 0`. With `β₁ = β₂ = ¼` and `k = 2j − 1`, `j ≥ 2`: `Z` is a trigonometric polynomial in `ψ` with frequencies among `2, 2j − 2, 2j, 4j − 2`, and `2j` differs from the other three because `j ≠ 1`. A trigonometric polynomial is constant only if each coefficient of nonzero frequency vanishes. The terms of frequency `2j` are `−(1/(16π²(2j − 1))) Re(e^{−2ijψ} ξ̂(2j))`, so `ξ̂(2j) = 0`. Hence `ξ̂(2j) = 0` for every `j ≥ 1`, and `ξ̂(−2j)` is its conjugate.

Item 2. By Lemma 1(1) and Tonelli, `(1/2π) ∫₀^{2π} Z(ν, ξ; ψ) dψ = ∫ [(1/2π) ∫₀^{2π} f_ν(φ − ψ)² dψ] dξ(φ) = (1/2π) ∫₀^{2π} f_ν²`, and an infimum is at most a mean. If (iii) holds, item 1 gives equality for every `ν`. If (iii) fails, (ii) fails, so for one of the measures in (ii) the function `ψ ↦ Z` is a non-constant trigonometric polynomial; it is continuous, so its infimum is strictly below its mean.

Item 3. For even `k`, `ξ̂_N(k) = e^{ikφ₀}·(1/N) Σ_{j=0}^{N−1} e^{iπkj/N}`, which is `e^{ikφ₀}` if `2N` divides `k` and `0` otherwise (a geometric sum with ratio `e^{iπk/N}`, whose `N`-th power is `1` for even `k`). Under the hypothesis, by Lemma 1(4) `f_ν` has the same Fourier coefficients as the trigonometric polynomial `Λ(φ) = Σ_{k odd, \|k\| < N} (ν̂(k)/(iπk)) e^{−ikφ}`, so `f_ν = Λ` almost everywhere. `Λ` is continuous and `f_ν` is left-continuous (Lemma 1(3)). For any `φ*`, take `φ_n ↑ φ*` in the set of full measure where `f_ν = Λ`; then `f_ν(φ*) = lim f_ν(φ_n) = lim Λ(φ_n) = Λ(φ*)`. So `f_ν = Λ` everywhere. `Λ²` is a trigonometric polynomial with even frequencies of absolute value at most `2N − 2`, none a nonzero multiple of `2N`. Integrating `Λ²(φ − ψ)` against `ξ_N` therefore keeps only the constant term, which is `(1/2π) ∫ Λ² = (1/2π) ∫ f_ν²`.

Item 4. Use the display of "(ii) ⇒ (iii)", and for two harmonics `k₁, k₂` its analogue from `2 sin k₁x sin k₂x = cos((k₁ − k₂)x) − cos((k₁ + k₂)x)`. For `N = 1` the only nonzero frequency of `Z` is `2`. For odd `N ≥ 3` and the density with harmonic `N`, it is `2N`. For even `N` and harmonics `N − 1, N + 1`, the frequencies are `2N − 2`, `2N + 2`, `2` and `2N`; the coefficient at `2N` is nonzero, and `2N` divides none of the other three when `N ≥ 2`. In each case `ξ̂_N` at that frequency is `e^{2iNφ₀} ≠ 0`, so `Z` is not constant. The densities are at least `(1/2π)·½`. The least odd integer `≥ N` is `N` for odd `N` and `N + 1` for even `N`, and it is the largest odd harmonic of each example. For even `N` and the single harmonic `N + 1`, the only nonzero frequency of `Z` is `2N + 2`, which `2N` does not divide, so `Z` is constant although the hypothesis of item 3 fails.

Item 5. A finitely supported `ξ` has a finitely supported image on `ℝ/πℤ`, which is not uniform, so (iv) fails. For the stated density, `f_ν(φ) = −(1/5π)[sin(φ − α) + sin(3φ + α)] = −(2/5π) sin 2φ · cos(φ + α)`, which is `0` at `φ = 0` and at `φ = π/2`. The density is at least `(1/2π)(1 − ⅕ − ⅗) > 0`. `ν̂(1) = e^{iα}/10` and `ν̂(3) = 3e^{−iα}/10`. So `Z(ν, ξ₂; 0) = 0`, while `(1/2π) ∫ f_ν² = (2/π²)(1/100 + 9/900) > 0`. ∎

**Scope and limits.**

- The statement concerns exact masses. If `ν` is a probability measure and each cut bit is flipped independently with probability `η < 1/2`, every contrast is multiplied by `1 − 2η` (`S2` §6) and the equivalences are unchanged. Nothing else about noise is claimed.
- "Worst-phase expected squared contrast" is the criterion `S2` declared. No other loss is claimed to be optimized, and the equivalence (i) to (iv) does not depend on a criterion.
- As a design statement, `ξ` is to be read as chosen without knowledge of `ν`.
- A half-circle count is blind to the part of `ν` invariant under rotation by `π` (claim 7). Theorem 1 does not change that: `Z` depends on the odd coefficients only.
- The orientation must be recorded with each reading (`S2` §6).
- Canon declares no angular measure and introduces no rotating-polarity instrument (measurement 7.7; reference 5.3). If a realization declares a measure `ν` in the canonical angle and an observation operation `M_φ(ν) = ν(H_φ)` in the sense of measurement 7.2, the theorem applies to that pair. No such declaration is made here.
- Angular harmonic order is not statistical interaction order (measurement 7.6).

**`FRONTIER.md` §E.** Property of canon used: none. The proof uses a circle `ℝ/2πℤ` and half-open half-arcs. Generic comparator: any circle with a half-circle count reproduces every statement. **Not uniquely Obelisk-specific.**

## 3. Lemma 2 (standard; not offered as a register row): the argument of a sum

This is the elementary bound `\|arg(1 + ζ)\| ≤ arcsin\|ζ\|` for `\|ζ\| < 1`. It is supplied because Corollary 2.1 answers a question that arose in this lane (how far the phase of a Fourier coefficient of a sum of two measures can lie from that of the larger part), and so that nobody re-derives it. No registered source states it.

**Lemma 2.** Let `z₁, z₂ ∈ ℂ` with `z₁ ≠ 0`, and `δ = \|z₂\|/\|z₁\|`. Let `χ ∈ (−π, π]` be the argument of `(z₁ + z₂)/z₁` when `z₁ + z₂ ≠ 0`.

1. If `δ < 1` then `z₁ + z₂ ≠ 0` and `\|χ\| ≤ arcsin δ`, with equality exactly when `z₂/z₁ = δ·e^{±i(π/2 + arcsin δ)}`.
2. If `δ = 1` then either `z₁ + z₂ = 0` or `\|χ\| < π/2`; every value in `(−π/2, π/2)` occurs.
3. If `δ > 1` every value in `(−π, π]` occurs.

*Proof.* Put `ζ = (z₁ + z₂)/z₁ = 1 + z₂/z₁`, a point of the circle of centre `1` and radius `δ`. (1) `Re ζ ≥ 1 − δ > 0`, so `ζ ≠ 0` and `χ ∈ (−π/2, π/2)`. The line through `0` and `ζ` is at distance `\|sin χ\|` from the point `1`. That line contains `ζ`, which is at distance `δ` from `1`, so `\|sin χ\| ≤ δ` and `\|χ\| ≤ arcsin δ`. Equality holds exactly when the line is tangent to the circle at `ζ`, that is `ζ = cos(arcsin δ)·e^{±i arcsin δ}`, which is `z₂/z₁ = δ·e^{±i(π/2 + arcsin δ)}`. (2) The circle passes through `0`; its other points have `Re ζ > 0`, and the ray at angle `χ` meets it at `2 cos χ·e^{iχ}`. (3) The circle encloses `0`. ∎

**Corollary 2.1.** Let `ν'` and `ν''` be finite positive Borel measures on `𝕊¹`, `k ≥ 1`, `ν̂'(k) ≠ 0`, and `δ = \|ν̂''(k)\|/\|ν̂'(k)\| < 1`. Then the `k`-th coefficient of `ν' + ν''` is nonzero and its argument differs from that of `ν̂'(k)`, mod `2π`, by at most `arcsin δ`. For fixed `ν'` and fixed `δ ∈ [0, 1)`, the bound is attained by a positive `ν''`: the point mass of weight `δ\|ν̂'(k)\|` at an angle `θ₀` with `kθ₀ = arg ν̂'(k) + π/2 + arcsin δ`.

*Proof.* Coefficients add. Apply Lemma 2(1) with `z₁ = ν̂'(k)`, `z₂ = ν̂''(k)`. The stated point mass has `k`-th coefficient `δ\|ν̂'(k)\| e^{ikθ₀} = ν̂'(k)·δ·e^{i(π/2 + arcsin δ)}`. ∎

**Scope.** An inequality between Fourier coefficients of two measures and of their sum; it holds equally for signed measures. Canon declares no measure on either field's domain (reference 4.6; fields 4.2), so no decomposition of a canonical object is asserted and no field property is implied (fields 2.5). Property of canon used: none.

## 4. Theorem 3: a volume-preserving map of the cell domain onto a half ball

**Class:** Derived.

**Relation to the register.** `S1` §A5 (registered; `SOURCE_MAP.md` §5 row A5) has `dV = r² dr du dθ` with `u = d/r` on the cell domain and its scaling under the apex contraction. Lemma 3 below restates that in the coordinate `J_3D = 1 − u` and is **not offered**. What is offered: items 1 to 3 (the map `Ψ`, its image, and the set where it fails to be injective) and the constant of Corollary 3.2. Item 1 is equivalent to reading `S1`'s `r² dr du dθ` as the volume element of spherical coordinates with polar cosine `1 − u`; `S1` states neither the map nor its image. What is new is the explicit map, its image and its degenerate set. Reference 5.3 names "the sphere fold" as belonging to investigations. This theorem does not claim to be that object; it gives one exactly stated map.

**Assumptions.** Geometry 1.2, 1.3, 2.1, 3.2, 4.4, 4.6, 5.1, 6.5; reference 3.4, 3.5; fields 3.1; and `vol` of measurement 3.2 item 3. No measure of the model is declared.

**Lemma 3 (restates `S1` §A5 in other coordinates; not offered).** On the cell domain `E`:

1. `vol = r dr dθ dh` (geometry 6.5 item 6), which as an unsigned measure is `r dr dθ dD = r² dr dθ dJ_3D`. The map `(r, θ, h) ↦ (J_3D, r³, θ/2π)` is a bijection of `E` onto `(0, 1] × (0, 1] × [0, 1)` and carries `τ` to Lebesgue measure.
2. For a cell with pair `(a, b)`: `J_3D = e^{−(s(a) − s(b))}` and `r³ = e^{−3s(b)}`. Hence the image of `τ` under `(s(a) − s(b), 3·s(b), θ/2π)` is the product of two standard exponential laws and the uniform law on `[0, 1)`. `τ` is a normalized volume, not a law of the model, and `s` forces no density law (reference 3.8).
3. `T_c` leaves `J_3D` and `θ` unchanged and multiplies `r³` by `c³`.

*Proof.* (1) On `E`, `0 < D ≤ r ≤ 1` (geometry 4.4), so `J_3D = D/r ∈ (0, 1]` and `r³ ∈ (0, 1]`, and `θ` is unique (geometry 3.2). Conversely, given a point of the product whose first coordinate is `J` and whose second is the cube of some `r ∈ (0, 1]`, the value `D = Jr ∈ (0, r]` gives `h = 1 − D` with `1 − r ≤ h < 1`, a unique point of `E`. At fixed `r`, `D = rJ_3D` gives `dD = r dJ_3D`; `r² dr = d(r³)/3`; `dθ = 2π d(θ/2π)`. So `vol = (2π/3) dJ_3D d(r³) d(θ/2π)`, and `vol(E) = 2π/3`. (2) By fields 3.1, `1 − a = D` and `1 − b = r`; by reference 3.4, `s(a) = −log D` and `s(b) = −log r`. Under Lebesgue measure on the product the coordinates are independent and uniform, and `−log` of a uniform variable on `(0, 1]` is standard exponential. (3) `T_c` multiplies `r` and `D` by `c` and fixes `θ` (reference 3.5). ∎

**Theorem 3.** Let `Ψ` send the cell `(r, θ, h)` to the point of `ℝ³` with cylindrical coordinates (distance from the axis, azimuth, coordinate along the axis) `(y_⊥, θ, y₃) = (√(r² − D²), θ, D)`.

1. **Volume.** `Ψ` restricted to `E°` is a bijection onto `{0 < y_⊥, 0 < y₃, y_⊥² + y₃² ≤ 1}`, the half unit ball without its axis and without its flat face, and it carries `vol` on `E°` to Lebesgue measure on that set. The closure of the image is the closed half ball, of volume `2π/3`.
2. **What the image coordinates are.** The Euclidean norm of `Ψ(r, θ, h)` is `r`, its coordinate along the axis `y₃` is the apex depth `D` of the cell, and the ratio of the two is `J_3D`.
3. **Degenerate set.** `Ψ` maps `Γ₀` onto the segment of the axis with `0 < y₃ ≤ 1`, sending the whole circle of `Γ₀` at apex depth `D` to the one point `y_⊥ = 0, y₃ = D`. `Ψ` is not injective on `Γ₀`, and `Γ₀` has zero volume.

*Proof.* (2) `y_⊥² + y₃² = (r² − D²) + D² = r²`, and `D/r = J_3D` (geometry 6.5 item 6). (1) On `E°`, `0 < D < r ≤ 1` (geometry 6.5), so `y_⊥ > 0`, `y₃ > 0` and `y_⊥² + y₃² = r² ≤ 1`. Conversely, a point with `y_⊥ > 0`, `y₃ > 0`, `y_⊥² + y₃² ≤ 1` is the image of exactly one point of `E°`: `D = y₃`, `r = √(y_⊥² + y₃²) ∈ (D, 1]`, `h = 1 − D ∈ [0, 1)`, and the same `θ`. At fixed `D`, `y_⊥ dy_⊥ = r dr`, so `y_⊥ dy_⊥ dθ dy₃ = r dr dθ dD`, which is `vol` as an unsigned measure; the left side is Lebesgue measure in cylindrical coordinates. The closure adds the axis, the face `y₃ = 0` and the origin; the half unit ball has volume `2π/3`. (3) On `Γ₀`, `r = D`, so `y_⊥ = 0` for every `θ`; `Γ₀` is a surface. ∎

**Corollary 3.1 (departure density; stated in `S4` §1 F3, proof supplied).** The image of `vol` restricted to `E` under `d` has density `π(1 − d²)` on `[0, 1)`.

*Proof.* Use coordinates `(d, θ, h)` on `E`: `r = d + 1 − h` at fixed `h` has unit Jacobian, and by geometry 5.1 the range is `0 ≤ d ≤ h < 1`. So `vol = (d + 1 − h) dd dθ dh`, and `∫₀^{2π} dθ ∫_d^1 (d + 1 − h) dh = 2π[(d + 1)(1 − d) − (1 − d²)/2] = π(1 − d²)`. Its integral over `[0, 1)` is `2π/3`. ∎

**Corollary 3.2 (the swap in normalized form).** By geometry 6.5 item 6, `Φ` carries `vol` restricted to `I°` to the measure `J_3D · vol` on `E°`, and `vol(I°) = π/3`, `vol(E°) = 2π/3`. New here: after normalizing both to total mass `1`, the image has density `2·J_3D` with respect to `τ`, and its Kullback–Leibler divergence from `τ` is `log 2 − 1/2` (natural logarithm), about `0.2787` bits. In the coordinates of Theorem 3 the density is twice the cosine of the angle from the axis.

*Proof.* The normalized density is `J_3D·(2π/3)/(π/3) = 2J_3D`. Under `τ`, `J_3D` is uniform on `(0, 1]` (Lemma 3 item 1), so the divergence is `∫₀¹ 2x log(2x) dx = log 2 + 2∫₀¹ x log x dx = log 2 − 1/2`. By Theorem 3 item 2, `J_3D` is the ratio of the axial coordinate to the norm. ∎

**Scope and limits.**

- These are statements about Euclidean volume, which canon uses to define `G` (measurement 3.2, 3.4). Canon declares no reference measure and no density of the model (reference 4.4). `τ` is not proposed as either.
- The constant in Corollary 3.2 is a divergence between two normalized volumes. It is not an entropy of any field, state or distribution of the model (measurement 7.4). No "conservation of information" or "probability preservation" under `Φ` is claimed (geometry 6.5, closing paragraph).
- `Ψ` is a map of coordinates. It is not movement of cells (fields 1.4) and not an observation mechanism.
- `E` and `C` have volumes `2π/3` and `π/3` (geometry 6.5 item 6), so no volume-preserving bijection between them exists. Corollary 3.2 measures how far `Φ` is from one and adds nothing to that fact.

**`FRONTIER.md` §E.** Properties of canon used: the bounds of the cell domain (geometry 4.4), the volume element and the factor `J_3D` (geometry 6.5 item 6). Generic comparator, run: for a straight cone of base radius `r₀` and height `H₀`, with profile radius `r₀(1 − h/H₀)` in place of `D`, the map `(r, θ, h) ↦ (y_⊥, θ, y₃) = (√(r² − r₀²(1 − h/H₀)²), θ, H₀ − h)` carries volume on `{r₀(1 − h/H₀) ≤ r ≤ r₀}` to Lebesgue measure on half of the ellipsoid of revolution with semi-axes `r₀, r₀, H₀`, by the same one-line computation. The exchange `(r, h) ↦ (r₀(1 − h/H₀), H₀(1 − r/r₀))` preserves meridional area and has three-dimensional volume factor `r₀(1 − h/H₀)/r`, which is uniformly distributed under normalized volume, so Lemma 3 and Corollary 3.2, constant included, also carry over. **Not uniquely Obelisk-specific.** A round image is also available at every slope: following the generic map by the linear map `diag(λ, λ, λ⁻²)` with `λ³ = H₀/r₀`, which has determinant `1`, gives a volume-preserving map onto a half ball of radius `(r₀²H₀)^{1/3}`. The one feature that needs height equal to base radius (geometry 1.3, 2.4) is item 2 in its stated form: with the axial coordinate equal to apex depth, the squared norm of the generic image is `r² + (H₀ − h)²(1 − r₀²/H₀²)`, which equals `r²` only when `H₀ = r₀`.

## 5. Lemma 4 (standard; not offered as a register row): the cell numbers beyond a window, as a divergence

This is the standard expression of the divergence of a law from its Markov approximation of a given order, written with `κ(i, j)`. It is supplied because it answers a question put in this lane (what the `κ(i, j)` beyond a given separation add up to), and so that nobody re-derives it. `S4` Theorem 2 (lines the register has not inspected) contains the per-`j` identity used in the proof and the case in which the sum is zero; the proof below is from the chain rule and does not rely on `S4`.

**Assumptions.** A declared joint law on `m ≥ 2` sampled heights `h_1 < … < h_m` in `[0, 1)`: variables `U_1, …, U_m` on finite alphabets with joint probability mass function `p`. The `U_i` are declared variables indexed by height. They are not asserted to be values of either field on `Γ` (fields 2.3, 2.4), and canon declares no boundary variable and no law (reference 4.6; fields 4.2). Each cell determines one ordered pair of heights at its own `θ` (fields 3.2); that pair is an address and not an observation law (fields 3.4).

**Lemma 4.** For `0 ≤ ℓ ≤ m − 1`:

1. `p_ℓ` is a probability mass function, `p(x) > 0` implies `p_ℓ(x) > 0`, and
   `KL(p ‖ p_ℓ) = Σ_{j=1}^{m} I(U_j ; U_1, …, U_{j−ℓ−1} \| U_{j−ℓ}, …, U_{j−1}) = Σ_{i<j, j−i>ℓ} κ(i, j)`,
   where a term with `j − ℓ − 1 < 1` is zero. The value does not depend on the convention chosen for windows of probability zero.
2. `KL(p ‖ p_ℓ) = min KL(p ‖ p̃)` over all `p̃` of the form `p̃(x) = ∏_{j=1}^{m} p̃_j(x_j \| v_j)`.
3. For every `g` on `{0, …, m − 1}` with `g(0) = 0`: `Σ_{i<j} g(j − i)·κ(i, j) = Σ_{ℓ=0}^{m−2} (g(ℓ + 1) − g(ℓ))·KL(p ‖ p_ℓ)`. If `g` is nondecreasing, every coefficient on the right is nonnegative.

*Proof.* Write `x_{<j} = (x_1, …, x_{j−1})`.

(1) Each factor `p(· \| v_j)` is a probability mass function in `x_j` for every `v_j` (by the convention where `p(v_j) = 0`), so summing `p_ℓ` over `x_m`, then `x_{m−1}`, and so on gives `1`. If `p(x) > 0`, every marginal of `p` at `x` is positive, so no convention is invoked and every factor of `p_ℓ(x)` is positive; the divergence therefore does not depend on the convention. By the chain rule `p(x) = ∏_j p(x_j \| x_{<j})`, so

`KL(p ‖ p_ℓ) = Σ_x p(x) Σ_j log [p(x_j \| x_{<j}) / p(x_j \| v_j)] = Σ_j I(U_j ; U_1, …, U_{j−ℓ−1} \| U_{j−ℓ}, …, U_{j−1})`,

because `x_{<j}` is `v_j` together with `x_1, …, x_{j−ℓ−1}`. For fixed `j`, the chain rule for mutual information, adding `U_{j−ℓ−1}`, then `U_{j−ℓ−2}`, down to `U_1`, gives

`I(U_j ; U_1, …, U_{j−ℓ−1} \| U_{j−ℓ}, …, U_{j−1}) = Σ_{i=1}^{j−ℓ−1} I(U_j ; U_i \| U_{i+1}, …, U_{j−1}) = Σ_{i : j−i>ℓ} κ(i, j)`.

(2) If `KL(p ‖ p̃) = ∞` there is nothing to prove. Otherwise

`KL(p ‖ p̃) − KL(p ‖ p_ℓ) = Σ_x p(x) Σ_j log [p(x_j \| v_j) / p̃_j(x_j \| v_j)] = Σ_j Σ_{v_j : p(v_j) > 0} p(v_j)·KL(p(· \| v_j) ‖ p̃_j(· \| v_j)) ≥ 0`,

since each summand depends on `x` only through `(v_j, x_j)`. `p_ℓ` is itself of the stated form.

(3) By (1), `Σ_{ℓ=0}^{m−2} (g(ℓ + 1) − g(ℓ)) KL(p ‖ p_ℓ) = Σ_{i<j} κ(i, j) Σ_{ℓ=0}^{j−i−1} (g(ℓ + 1) − g(ℓ)) = Σ_{i<j} κ(i, j)·g(j − i)`. ∎

**Scope and limits.**

- A statement about a law, not an estimator (claim 5). Nothing about cost is claimed.
- `ℓ` and `j − i` count sampled heights, so every statement is relative to the sampling. Dropping a sampled height changes `κ(i, j)`, and the allocation of each `κ(i, j)` across orders is sampling-dependent (claim 4). No resolution-invariant reading is claimed.
- Conditional mutual information is not automatically `L3`, and no functional here is proposed as `L3` (measurement 6.3, 7.4). No relation to `G`, `L2` or `V_product` is claimed.
- Property of canon used: the order of heights. Generic comparator: any finite totally ordered family of variables reproduces every statement. Not uniquely Obelisk-specific.

## 6. Rows offered for the claims register

Two results are offered, as three rows. The verification column describes this source only: the proofs have not been read by the register and the checks have not been rerun by it.

| Claim | Class | Source | Assumptions and scope | Verification |
|---|---|---|---|---|
| `Z(ν, ξ; ψ)` is independent of `ψ` for every finite positive `ν` exactly when `ξ̂(k) = 0` for all even `k ≠ 0`, equivalently when the image of `ξ` mod `π` is uniform; the common value is `(2/π²) Σ_{odd k ≥ 1} \|ν̂(k)\|²/k²`; for every `ξ`, `inf_ψ Z` is at most that value, with equality for all `ν` exactly under the same condition; `N` equally spaced orientations give the common value for every `ν` whose odd coefficients vanish for `\|k\| ≥ N` | Derived | this source, Theorem 1 and items 1 to 3 | Exact half-circle masses of a finite positive measure on a circle; the criterion in the second part is the worst-phase expected squared contrast of `S2` §6; extends `S2` §6 Claim B past the first harmonic and leaves the class of claim 17 unchanged; generic to any circle | Proof given in this source. Numerical checks C1 to C5 and C8 in `checks24.py`, not rerun by the register. |
| For each `N` a positive smooth density whose largest odd harmonic is the least odd integer `≥ N` makes `Z(ν, ξ_N; ψ)` depend on `ψ`; no finitely supported design satisfies the condition above; two orthogonal orientations read exactly `1/2` on an explicit positive density with first and third harmonics | No-go | this source, Theorem 1 items 4 and 5 | As above | Proof given in this source. Numerical checks C6 and C7, not rerun by the register. |
| `Ψ(r, θ, h) = (√(r² − D²), θ, D)` in cylindrical form maps `E°` bijectively and volume-preservingly onto the half unit ball without its axis and flat face, with norm `r`, axial coordinate `D` and their ratio `J_3D`; it sends each circle of `Γ₀` to a point of the axis; after normalization the image of interior volume under `Φ` has density `2·J_3D` with respect to normalized cell volume, with divergence `log 2 − 1/2` | Derived | this source, Theorem 3 and Corollary 3.2; builds on `S1` §A5 and geometry 6.5 item 6 | Euclidean volume only; no measure of the model declared; not identified with the "sphere fold" of reference 5.3; a generic analogue holds for every straight cone, with a half ellipsoid as image | Proof given in this source. Numerical checks C10 to C13, not rerun by the register. |

Lemma 2 is checked by C9 and Lemma 4 by C14 to C16; they are standard and are not offered as rows.

## 7. What this source does not claim

- No canon amendment, no new canonical symbol, no candidate realization of `L2`, `L3`, `S` or `V_product`.
- No observation law, synchronization mechanism or field coupling. Theorem 1 is harmonic analysis on a circle; Theorem 3 is geometry of `vol`; Lemma 2 is a fact about complex numbers; Lemma 4 is information theory of a declared law.
- No geometry-specific advantage. By the two rules of `FRONTIER.md` §E every statement here has a generic analogue. The only feature tied to height equal to base radius is item 2 of Theorem 3 (norm equal to `r` with axial coordinate equal to apex depth).
- No cost, sample-size or reliability statement.
- No legacy term: nothing depends on a "State Law", on `L3 = n(ΔG)`, or on `V = L2·L3`.
- Novelty is claimed only relative to the registered sources and canon. Prior literature outside those sources was not searched; Theorem 1 and Theorem 3 are elementary and may be known.

## 8. Review findings and their disposition

Findings of `review-submission.md` on the first version, in its numbering.

| ID | Finding | Disposition |
|---|---|---|
| B1 | Verification cited two checks that failed; the re-run was not cited | Fixed. `checks24.py` replaces both earlier files and all sixteen checks held; the header gives the history and why the two failed; rows cite `checks24.py`. |
| B2 | Theorem 3 claimed as new although its items 1 and 3 restate `S1` §A5 and item 2 is in `S4` | Fixed. Those are now Lemma 3, marked "restates `S1` §A5; not offered". The claim "not in any registered source" is removed. Only the map `Ψ`, its degenerate set and the constant of Corollary 3.2 are offered. |
| B3 | The 45° claim failed the generic comparator | Fixed. The comparator is run (check C13) and Theorem 3 is recorded as not uniquely Obelisk-specific; the one remaining feature (a round image needs height equal to base radius) is stated. §7 matches. |
| B4 | `D`, `X`, `c` reused beside their canonical meanings | Fixed. Divergence is `KL`; the cell domain is `E = E° ∪ Γ₀`; sampled heights are `h_1 < … < h_m`. The sentence in §1 now lists exactly which canonical symbols are used. |
| B5 | Unread parts of `S4` treated as registered and used as support | Fixed. §0 separates what the register holds from what `S4` states in lines the register has not inspected. No argument rests on `S4`: the volumes come from geometry 6.5 item 6, the comparator is computed here, and Lemma 4 is proved from the chain rule. |
| B6 | Section 8 empty | Fixed (this table). |
| S1 | Withdrawn row misquoted `S2` on unrecorded orientation | Fixed: "drawn uniformly on the circle and not recorded". |
| S2 | `S4` Theorem 2(e) miscited for blocking | Fixed. The scope of Lemma 4 now makes no claim about blocking and cites claim 4 only. |
| S3 | No convention for windows of probability zero | Fixed. Convention stated in §1 and in Lemma 4 item 1, with the proof that the value does not depend on it; checked under two conventions (C14). |
| S4 | "A cell is a pair of boundary heights" contradicts canon | Fixed: "Each cell determines one ordered pair of heights at its own `θ` (fields 3.2)". |
| S5 | A positive item inside a No-go row | Fixed. Item 3 moved to the Derived row. |
| S6 | "Proved in source" is the register's wording | Fixed: "Proof given in this source … not rerun by the register". |
| S7 | First sentence of the swap corollary is canon restated | Fixed. Corollary 3.2 begins "By geometry 6.5 item 6" and offers only the normalized density and the constant. |
| S8 | §E named properties the proofs do not use | Fixed. Theorem 1 and Lemma 2: "Property of canon used: none". |
| S9 | Theorem 2 is textbook; "attained" unquantified; positivity unstated | Fixed. Now Lemma 2, labelled standard, with its purpose stated and not offered as a row; Corollary 2.1 states what is held fixed and gives a positive `ν''` attaining the bound (check C9). |
| S10 | Probability language about `τ` | Fixed. Lemma 3 item 2 is worded as the image of `τ`, with "not a law of the model". |
| S11 | Relation to claim 17 misstated; the gloss on `Z` wrong | Fixed. The relation paragraph cites `S2` §6 Claim B within claim 17 and says the class is unchanged; the gloss states the shift by `π/2`. |
| S12 | Letters used in two senses or colliding with registered usage | Fixed. Amplitudes `β₁, β₂`; Borel function `F`; trigonometric polynomial `Λ`; complex numbers `z₁, z₂, ζ`, ratio `δ`, argument `χ` (first `ω`, renamed after the second review); cone dimensions `r₀, H₀` (first `r₀, h₀`, likewise); window `v_j`; Markov law `p̃`; the two uses of `i` and the status of `θ`, `H`, `R`, `ν` are noted in §1. |
| S13 | Theorem 4 is a known identity | Fixed. Now Lemma 4, labelled standard, not offered as a row. |
| S14 | Not said that the `U_i` are not field values on `Γ`; heights not placed in `[0, 1)` | Fixed, in the assumptions of Lemma 4. |
| S15 | Half of check T1c could not fail | Fixed. C4 tests a strict gap on designs that violate (iii), against a closed form. |
| S16 | Statements untested | Fixed. Added: (ii) ⇒ (iii) for `j` up to 6 (C3); the common value with unequal atoms (C2); Corollary 2.1's attainment (C9); surjectivity of `Ψ` (C11); the generic comparator (C13); `p_ℓ` at zero windows (C14); independence on a grid, not by correlation only (C10). |
| N1 | `r dr dθ dD` cited as canon's wording | Fixed: canon's `r dr dθ dh` is quoted and the unsigned equality stated. |
| N2 | `S2` does not say "reads exactly one half" in words | Fixed: "follows from the formula of `S2` §6 Claim B". |
| N3 | "Chosen without reference to `ν`" vacuous in the assumptions; noise sentence needs a probability measure | Fixed. Moved to scope; "probability measure" added. |
| N4 | `Ψ` is simpler in cylindrical form | Adopted. Theorem 3 is stated and proved in that form. |
| N5 | Keep a non-dyadic value with a tolerance | Adopted (C11). |
| N6 | Informal item headings | Fixed: "Common value", "Infimum over rotations", "a sufficient condition", "cannot be weakened by one odd order", "Finite support". |

Findings of `review-submission-2.md` on the second version, in its numbering. That review also confirmed 26 of the 28 findings above closed in the text, B3 partly closed, and B2 closed with a residual overlap; S-c and S-b below close them.

| ID | Finding | Disposition |
|---|---|---|
| S-a | The relation paragraph of Theorem 1 said the two-orientation design "fails once a third harmonic is present"; a third harmonic alone gives a constant `Z` | Fixed: "fails on a measure with a first and a third harmonic". |
| S-c | "A round image needs height equal to base radius" is false: a unimodular linear map makes the generic image round | Fixed in Theorem 3 §E and in §7. The round image at every slope is stated; what needs `H₀ = r₀` is item 2 in its stated form, with the formula. Checked in C13. |
| S-b | Item 1 of Theorem 3 is a one-line reading of `S1` §A5, not said | Fixed: the relation paragraph says so and says what is new. |
| N-a | `t`, `ω`, `h₀` and `D` reused | Fixed: `t` removed; `ω` was renamed (now `χ`); the cone height is `H₀`; the image coordinates are `y_⊥, y₃`. |
| N-b | C4 exercised only the first density of (ii) | Fixed: C4 now tests every `j ≤ 6` with `ξ̂(2j) ≠ 0` and adds designs with `ξ̂(2) = 0`. |
| N-c | C12, C13 and C9 loose | Fixed: the constant `log 2 − 1/2` is now checked by quadrature to `1e-3` for the canonical cone and for two other cones; uniformity of the volume factor is checked by deciles; C9 computes the coefficient from the point mass. |
| N-d | "No novelty beyond …" read as disclaiming the offered results | Fixed: "Novelty is claimed only relative to the registered sources and canon." |
| N-e | Lemma 4 named the pair address as a property used | Fixed: "the order of heights". |
| N-f | The gloss on `Z` needed "at `η = 0`" | Fixed. |

Findings of `review-submission-3.md` on the changes from the second version to the third. It confirmed all nine findings of the second review closed and found no new error.

| ID | Finding | Disposition |
|---|---|---|
| Note 1 | Row S12 of the first table had been altered by a blanket rename, and the second table misreported the second review's verdict on B2 | Fixed: row S12 now gives both the first and the final names; the sentence on B2 and B3 is corrected. |
| Note 2 | The argument in Lemma 2 was written with a variant glyph of the canonical `θ` | Fixed: the argument is now `χ`. |
