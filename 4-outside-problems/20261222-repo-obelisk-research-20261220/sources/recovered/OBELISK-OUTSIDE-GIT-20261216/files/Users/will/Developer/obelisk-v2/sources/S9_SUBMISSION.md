# One target at a time: acquisition cost, pull-back through mediation, and what a coincidence law at Γ reads

| Field | Value |
|---|---|
| Title | "One target at a time: acquisition cost, pull-back through mediation, and what a coincidence law at Γ reads" (second version) |
| Lane, as this source states it | The cross-lane synthesis session, 16 November 2026. Conditional research, not canon. Agent-written. |
| Location | `/Users/will/Developer/OBELISK_SYNTHESIS/07_NEW_INVESTIGATION/work/v2_submission/SUBMISSION.md`. Durable; outside any repository. |
| Foundation inspected | The five files of `canon/` as frozen at `8ffde112`, and `FRONTIER.md`, `SOURCE_MAP.md` and `README.md` at `4f56355a`, all read in full on 16 November 2026. The Stage 3 files under `math/` were committed afterwards, at `12d781ef` and `94253561`; the files read are byte-identical at `94253561`. A final pass (`CONTINUATION.md` §12) read both of Stage 3's research test files in full and `math/lean/Obelisk/Fields.lean` in part. Nothing in the repository was written to. |
| Outside sources inspected | All read in full; SHA-256 match `SOURCE_MAP.md` §3 where it lists them. S8's ancestor `access-continuation/ACQUISITION.md` (15 November; `bf8c9877…`). S8's `finite-acquisition/FINITE-RECOVERY.md` (16 November; `8dfb3289…`). S7 (16 November; `0816f720…`). `DISCOVERY.md` and the note `obelisk-trace-holonomy-2026-11-14.md` (15 November; §6). |
| Builds on | This lane's `../target_selective/RESULT.md` and `../target_selective/MEDIATION.md`. They were written against the earlier repository's text and are **not** offered as sources. What survives is restated here against canon alone. |
| Continuation | `CONTINUATION.md`, in this folder, answers two questions this document leaves open: the window cost of one target and what survives unknown efficiencies, and the join with S7. |
| Checks | `check_v2.py`, output `check_v2.out`: 17 checks, all hold. The first run, which had 8 checks, is kept as `check_v2-run1.out`. The earlier scripts behind `RESULT.md` and `MEDIATION.md` were rerun on 16 November: all hold, and their outputs are unchanged. No offered row now rests on them alone. Every file is hashed in `FILES.sha256`. A Python with `numpy` and `scipy` is needed. None of the checks has been rerun by the register. |
| Review | One independent review of the first version: `review.md`, pass with changes; 1 blocker, 11 should-fix, 9 notes. A second review (`review-continuation.md`) confirmed the dispositions and raised six small points. A third (`review-continuation-2.md`) found five of them landed and one, (e), in part. Everything is applied (§10). A fourth (`review-continuation-3.md`) found (e) landed in §5 and one stale row in §10, now annotated. A fifth (`review-continuation-4.md`) confirmed the annotation and asked for one wording in that row, now changed. A final pass against the register and Stage 3 then changed the foundation line, two sentences on the cross-lane question and one §E citation (`CONTINUATION.md` §12). Neither has been re-reviewed. |

**This document proposes no canon amendment** (`FRONTIER.md` §G). It defines none of `L2`, `L3`, `S`, `G` or `V_product`. It declares no `X_A`, reference measure, field variable or observation kernel of the model (reference 4.6), and asserts no property of either field. Every law in §5 is declared for the investigation. The three are of the kinds that fields 5.1 places outside canon: propagation, attenuation and coincidence.

## 0. What this source is, and what it does not offer

**Offered:**

1. **Theorem A.** Inside S8's model the efficiencies may be unknown and unequal, and the singleton background need not be known. Even so, learning one linear functional `⟨K, R⟩` of the detected association costs between `rank*(R) + 1` and `6·rank*(R)` settings. The register's claim 31 supplies two of the smallest cases.
   - **Corollary.** On one meridian, six masks read `⟨K, D⁽²⁾⟩/⟨K, 11ᵀ⟩`, the second moment of departure under the pair law when the efficiencies are equal. The first moment needs at least `n + 1` masks.
2. **Theorem B.** Take any mediation that acts on each opportunity separately. The downstream empty probability at a mask equals the upstream one at the mask pulled back through the mediation, and `(α, K) ↦ (Mᵀα, MᵀKM)`. A converse holds at the level of the detector. None of it needs a clock.
3. **Theorem C.** Declare three laws on one meridian of `Γ`:
   - passing between neighbouring heights;
   - attenuation, per opportunity;
   - removal at coincidence.

   What is removed is then one linear relation `⟨λJ, Ψ⟩` of the pair law. `Ψ` is fixed by the laws before any data. On `ℤ`, which is an idealisation and not a meridian of `Γ`, `Ψ` is `c_β ρ^{|i−j|}`. On a meridian of `Γ` this holds far from both ends. To first order in `β` the error is the ends' mirror images.
4. **Provenance.** Two files that `SOURCE_MAP.md` names as not supplied sit beside registered files. Paths and hashes are in §6.

**Not offered:**

| Item | Why not |
|---|---|
| Recovery of all of `K` from mixed masks; setting counts; the efficiency and background fiber | The register holds them (claims 31, 35, 42) |
| Departure readings put forward as `L3` | Measurement 6.3 leaves the realization of `L3` open, and nothing here selects one |
| A resemblance between Theorem C's product and `V_product` | Form only; it would need numerical realizations of `L2` and `L3` (measurement 9.2, 9.4) |
| Removal at coincidence over a chronological duration: the contact reach of order `t^{2d+1}`, a first-order protocol, a bound by contact occupation (`RESULT.md` §5) | Its standing: the exponent is derived only to leading order, full rank is only computed, and its ε-cost is a conjecture. Kept on file |
| Numerical examples of laws that tie a pair, from `RESULT.md` §5 and its reviews | They were built in that document's coordinates, several over a chosen horizon, and are not restated against canon here. Kept on file. §4, Remark B.2, keeps only the qualitative statement |
| A one-dimensional wave model of the gap reading under binary expression (this lane's `../second_pass/ENDPOINT.md`) | Written against the earlier repository's candidate, on an unbounded ray that it does not tie back to the cell domain. It would need full restatement, and its value is low |
| Support-based readings: a mediation with positive kernel makes every location expressed, so a reading of the expressed set is constant | It needs "expressed" read as non-zero weight, which canon does not fix. Kept on file |
| Exact emulation with block hardware (strong lumpability) and a misspecification bound | Classical (Kemeny and Snell; `\|Πaᵢ − Πbᵢ\| ≤ Σ\|aᵢ − bᵢ\|`). Kept on file |
| This lane's synthesis across sessions of the earlier repository | About that repository; `README.md`: "Nothing from it is imported automatically" |

## 1. Symbols

Canonical symbols keep their canonical sense: `r, θ, h` (geometry 1.2), `D` (geometry 2.1), `C` (geometry 2.2), `Γ` (fields 2.1), `d` (geometry 4.6; always a length `≥ 0`), `a = h, b = 1 − r` (fields 3.1), `vol` (measurement 3.2).

Local symbols, none a canonical object:

| Symbol | Local meaning | Must not be confused with |
|---|---|---|
| `g` | S8's attenuation vector: per-bin detection probability in `[0, 1]ⁿ` | S7's gap function `g` |
| `ℓ` | S8's attenuation strength, which S8 writes `h` | the height `h` |
| `v(g)` | `log Pr(empty \| g)`, S8's log-empty probability | |
| `α` | S8's linear coefficient vector, which S8 writes `a` | the pairing height `a` (fields 3.1) |
| `K` | S8's detected association `λD_ηJD_η`: symmetric, non-negative, efficiencies included | S7's transition kernels; S8's matrix `K` is this one. Not a realization of the relational kernel `K_A(a, b, φ)` that fields 5.2 and state 7.3 place outside canon |
| `λ, J` | expected paired sources per window; their pair law, symmetric, non-negative, total mass 1, with `J_ij` the weight of bins `{i, j}` split equally over `(i, j)` and `(j, i)` | `J_3D` (geometry 6.5) |
| `η, t` | S8's efficiencies and `t = 1/η` | |
| `ν` | `α − 2K1 ≥ 0`. In S8's terms, `2K(t − 1) + D_ηβ_s`: singletons and losses together | the pairing height `b`; S8's own `β`, written `β_s` here |
| `𝓗, 𝓗₊, 𝓗^⊥` | span of admissible tables; its non-negative cone; the symmetric matrices orthogonal to it | |
| `R`, `rank*(R)` | a symmetric representer, target `⟨K, R⟩`; `min{rank(R + Z) : Z ∈ 𝓗^⊥}` | `R_G` (measurement 8.4); S8's `R_c` |
| `w_a` | weights of a linear combination of data | the window `W` (measurement 4.4) |
| `M` | a mediation: sub-stochastic matrix, `M(i, x)` the probability that an opportunity at bin `i` is at bin `x` afterwards | the observation operation `M_φ` (measurement 7.2); S7's system matrix `M`; S8's mask count `M` |
| `n, N` | number of bins; number of masks | the normalizer `n` (measurement 8.4); S7's `N`, S8's windows `N` |
| `x_i, δ` | height of bin `i` on one meridian; spacing of heights | S2's failure probability `δ` (claims 12, 20); S8's `δ_K` (claim 36) |
| `q, γ, β` | weights of passage (per direction, per opportunity), loss (per opportunity `γ/2`, so `γ` per pair), removal at coincidence (per pair) | `q` in S1 and S2 (three senses); S1's margin `γ` (claim 15); claim 21's miss rate `β`; S8's singleton count `β` |
| `ρ, κ, c_β` | `ρ ∈ (0, 1)` with `2q(ρ + ρ⁻¹ − 2) = γ`; `κ = γ + 4q(1 − ρ)`; `c_β = β/(β + κ)` | S2's `ρ` (claims 13, 20); S8's mark rates `ρ_b` (claim 39); S7's relaxation rate `κ`; S1's `κ_q` |
| `m` | a signed difference of bins, `i − j` | S7's hidden mode `m` and dimension `m` |
| `g_Σ` | `Σ_a w_a g_a` | the gap `G` (measurement 3.4) |
| `υ` | a distance, in bins, to the nearer end of a meridian | |
| `ζ` | the rectangle's weight parameter | S8's log error `e` |
| `ψ(i, j)`, `Ψ` | probability that the pair at bins `i, j` is eventually removed; the matrix of these | |
| `P_ρ` | the matrix `(ρ^{\|i−j\|})` | |
| `D⁽¹⁾, D⁽²⁾` | the matrices `(\|x_i − x_j\|)` and `((x_i − x_j)²)` | the apex depth `D` |

## 2. The model, as inherited from S8

**Assumptions, S8's (register row 30):**
- independent Poisson paired sources, with both opportunities in one window;
- an independent Poisson singleton background;
- independent thinning after fixed unknown efficiencies;
- one pooled empty-or-not bit per window.

**The data.** S8's eq. (1) gives `v(g) = −αᵀg + gᵀKg`, with `K = λD_ηJD_η` and `α = 2λD_ηJ1 + D_ηβ_s`.
- Since `t ≥ 1`, `α = 2K1 + ν` with `ν ≥ 0` (S8: "a≥2K1 componentwise").
- `K` is what S8 calls "association after unknown fixed losses". Targets of `K` need no efficiencies.
- Reading `K` as `λJ` needs them known. Ratios of `J` need them known, or known to be equal.
- Each `v(g)` is the long-run value of one setting. Windows are counted in `CONTINUATION.md`, Theorem E.

**Bins on one meridian.** S8's bins are boundary bins. Take them as heights `x_1 < … < x_n` on one meridian of `Γ`, at one `θ`.
- A pair of bins is then the pair of setpoint heights of exactly one cell (fields 3.2 items 1 and 2). So every symmetric table is admissible, and `𝓗^⊥ = {0}`. S8 §7 makes the same observation for its radial bins.
- With bins in several sectors, tables across sectors are not those of any cell (fields 3.2 item 2: both setpoints share `θ`). `𝓗^⊥` is then the off-sector block, as in S8 §7 (row 42).

That a detector registers a cell's expression at its two setpoints is S8's assumption. It is not canon (fields 3.4; measurement 7.6).

## 3. Theorem A: one target costs a rank

**Class:** Conditional and No-go, inside the model of §2. **Relation to the register:**
- S8 §7, eq. (30), states when all of `K` is identifiable under unrestricted linear nuisance. Theorem A's case 1 is the single-target form of that criterion, with the rank bounds added.
- It extends claim 31, which recovers each entry of `K`, and claim 42, which counts settings for all of `K`.
- It is an analogue, in S8's instrument, of claim 22 ("targeted detection can cost far less than reconstructing").
- It answers part of `FRONTIER.md` Priority 1 for this instrument.

**Theorem A.** Let `𝓗₊` have non-empty interior in `𝓗`, and let the target be `⟨K, R⟩`. The efficiencies are arbitrary and need not be known.

1. **Unknown nuisance.** Let `ν` range over an open set, as it does whenever some singleton background or loss is unknown. The values `v(g_1), …, v(g_N)` determine `⟨K, R⟩` for all admissible `(K, ν)` if and only if some weights `w` satisfy both
   - `Σ_a w_a g_a = 0`, and
   - `R − Σ_a w_a g_ag_aᵀ ∈ 𝓗^⊥`.
2. **Nuisance known to be absent** (`ν = 0`: unit efficiencies and no singletons). They determine it if and only if `R ∈ span{g_ag_aᵀ − 1g_aᵀ − g_a1ᵀ} + 𝓗^⊥`. When full detection (`g = 1`) is among the masks, this is, with `f_a = 1 − g_a`, `R ∈ span{11ᵀ, f_af_aᵀ} + 𝓗^⊥`.
3. **Cost**, for a target that is not identically zero on `𝓗`.
   - In case 1, `N ≥ rank*(R) + 1`, and `6·rank*(R)` masks suffice.
   - In case 2, `N ≥ rank*(R) − 1`, and `3·rank*(R)` masks plus full detection suffice.
   - The lower bounds hold for every run at an interior point of the admissible set, and so in the worst case. Choosing masks adaptively does not lower the worst-case cost.
   - Runs at boundary points of `𝓗₊` can stop earlier. For example, a protocol that first reads `⟨K, D⁽²⁾⟩` and finds zero knows `K` is diagonal (`review.md`, finding 2).

*Proof.*
- **The criterion, case 1.**
  - Each `v(g)` is linear in `(K, ν)`, since `−(2K1)ᵀg = −⟨K, 1gᵀ + g1ᵀ⟩`.
  - On a set with non-empty interior, a linear functional is determined by linear data exactly when it is a combination of them. If it is not, some non-zero `Δ` leaves every datum unchanged and moves the target, and `(K, ν) ± εΔ` are two admissible points with equal data.
  - With `g_Σ = Σ_a w_a g_a`, the combination is

    `Σ_a w_a v(g_a) = −νᵀg_Σ + ⟨K, Σ_a w_a g_ag_aᵀ − 1g_Σᵀ − g_Σ1ᵀ⟩`.

    This equals `⟨K, R⟩` for all `ν` in an open set and all `K ∈ 𝓗` exactly when `g_Σ = 0` and `R − Σ w_a g_ag_aᵀ ∈ 𝓗^⊥`.
- **The criterion, case 2.** The same computation with `ν = 0` gives the span condition. Since `(1 − g)(1 − g)ᵀ − 11ᵀ = ggᵀ − 1gᵀ − g1ᵀ`, and full detection contributes `−11ᵀ`, the two forms agree when full detection is used.
- **Lower bounds.**
  - In case 1, `R + Z = Σ w_a g_ag_aᵀ` has range inside `span{g_a}`. That span has dimension at most `N − 1`, since the `g_a` with non-zero weight satisfy `Σ w_a g_a = 0`.
  - In case 2, `R + Z` is a combination of at most `N + 1` rank-one terms.
  - Both use the perturbation argument, which needs an interior point.
- **Upper bounds.**
  - Take `Z` attaining `rank*`, and write `R + Z = Σ_k σ_k u_ku_kᵀ`. Split each `u = u⁺ − u⁻` into its non-negative parts. Then

    `uuᵀ = 2u⁺u⁺ᵀ + 2u⁻u⁻ᵀ − (u⁺ + u⁻)(u⁺ + u⁻)ᵀ`,

    three outer products of non-negative vectors `p`.
  - In case 1, put `p̃ = p/(2‖p‖_∞)`. Then `v(2p̃) − 2v(p̃) = 2p̃ᵀKp̃`, and the weights sum the masks to zero: two masks per `p`.
  - In case 2, one mask `f = p/‖p‖_∞` per `p` serves, with full detection supplying `11ᵀ`. ∎

*Checks.*
- V1: 20 random targets of rank 1 to 8, two backgrounds each. Relative error at most 4·10⁻¹⁴, with at most `6·rank` masks.
- V7, case 1: under S8's own form, with unknown unequal efficiencies in `[0.2, 1]` and singleton background, the error is 4·10⁻¹⁴. The review found the same independently (its X1, 3·10⁻¹⁴).
- V7, case 2: with `3·rank` masks plus full detection, the error is 5·10⁻¹⁴.
- V3: a protocol with `g_Σ ≠ 0` moves by 6.6 when only the background changes.

**Corollary A.1 (two of claim 31's formulas are the smallest cases).** S8's eq. (2) has three formulas.
- `K_ij = (v_ij − v_i − v_j)/(2ℓ²)` is case 1 with `R = e_ie_jᵀ + e_je_iᵀ`. It uses the masks `ℓ(e_i + e_j)`, `ℓe_i`, `ℓe_j` and the weights `ℓ⁻²(1, −1, −1)`: three masks at rank 2.
- `K_ii = 2(v_i − 2w_i)/ℓ²` is case 1 with `R = e_ie_iᵀ`. It uses the masks `ℓe_i` and `(ℓ/2)e_i`: two masks at rank 1. This is the two-mask construction of the proof.
- Both attain the lower bound `rank + 1`.
- The third formula, `a_i = (v_i − 4w_i)/ℓ`, is not a target `⟨K, R⟩` and lies outside Theorem A.
- *Check:* V2, all 15 pairs on 6 bins, error 7·10⁻¹⁶.

**Corollary A.2 (one target against reconstruction).**
- Full reconstruction determines every target. With loops, which one meridian has (cells on `Γ`), it takes `n(n + 3)/2` settings (S8 eqs. 2 and 29). So one target costs between `rank*(R) + 1` and `min(6·rank*(R), n(n + 3)/2)`.
- The advantage is real at low rank. At rank 1 it is at most 6 settings against `n(n + 3)/2`.
- It is lost for full-rank targets on `n ≤ 9` bins, where `6n ≥ n(n + 3)/2`. V1 shows a rank-8 target on 8 bins read with 48 masks; reconstruction takes 44.

**Corollary A.3 (departure moments on one meridian).** Take the bins of §2. The cell with setpoints in bins `i` and `j` has departure `|x_i − x_j|` (fields 3.2 item 3).

1. **Second moment.** `⟨K, D⁽²⁾⟩/⟨K, 11ᵀ⟩` is identified whatever the efficiencies, with `D⁽²⁾ = x²1ᵀ + 1x²ᵀ − 2xxᵀ` of rank 3. Six masks read it under any nuisance:
   - `⟨K, x²1ᵀ + 1x²ᵀ⟩ = 4[v((x² + 1)/2) − v(x²/2) − v(½1)]`;
   - `⟨K, xxᵀ⟩ = 2[v(x) − 2v(x/2)]`;
   - `⟨K, 11ᵀ⟩ = 2[v(1) − 2v(½1)]`.

   It equals `𝔼_J[d²]` when the efficiencies are equal, known or not. With unequal unknown efficiencies, `𝔼_J[d²]` is known only as an interval (`CONTINUATION.md`, Proposition F). *Check:* V4, 10 random models with background, error 2·10⁻¹⁵.
2. **First moment.** `⟨K, D⁽¹⁾⟩/⟨K, 11ᵀ⟩`.
   - The distance matrix of distinct points on a line is non-singular, which is classical. So `rank*(D⁽¹⁾) = n`, and at interior points every protocol needs at least `n + 1` masks. *Check:* V4, rank 10 of 10.
   - The ratio is determined only if numerator and denominator both are. The data map is linear, so its kernel does not depend on the point. Take a kernel direction `Δ`. The ratio is constant along it only if `⟨Δ, D⁽¹⁾⟩·⟨K, 11ᵀ⟩ = ⟨K, D⁽¹⁾⟩·⟨Δ, 11ᵀ⟩`, and this must hold at every `K` of an open set. So `⟨Δ, D⁽¹⁾⟩·11ᵀ − ⟨Δ, 11ᵀ⟩·D⁽¹⁾ ∈ 𝓗^⊥ = {0}`. `D⁽¹⁾` has a zero diagonal and is not a multiple of `11ᵀ`, so both coefficients vanish.
3. **The profile does not settle either moment.**
   - Take `DISCOVERY.md` §5's four cells. Its radii 0.2, 0.4, 0.6, 0.8 are heights 0.8, 0.6, 0.4, 0.2 on `Γ`. Moved down the meridian by 0.1, they sit at heights 0.1, 0.3, 0.5, 0.7. The moments depend only on differences.
   - The weights are `(1 ± ζ)/4`, and the one-point profile is `(¼, ¼, ¼, ¼)` for every `ζ`.
   - `𝔼[d] = 0.4` throughout, while `𝔼[d²]` is 0.19, 0.18 and 0.17 at `ζ = −0.5, 0, 0.5` (V5). This is an instance of reference 4.2. On another support with the same profile the first moment moves too (`RESULT.md` §7: 0.30 against 0.40).

These moments weight each cell by S8's pair law: expression in degrees, which canon does not fix. Canon fixes `d` as a length and designates only an ordering of compatibility (geometry 4.6). Reading these moments as compatibility would be an interpretation. By measurement 7.4 they are not `L3`, and nothing here makes them so.

**`FRONTIER.md` §E.**
- *Property used:* only fields 3.2 items 1 to 3, to make `𝓗^⊥ = {0}` and to read a pair of bins as a departure.
- *Generic comparator:* any system of pairs on `n` labelled bins with S8's instrument gives Theorem A unchanged, and A.3 with any labels `x_i` in place of heights.
- Not specific to the cone.

## 4. Theorem B: reading downstream quantities upstream

**Class:** Conditional; classical in substance. **Relation to the register:**
- It generalizes how S8's observation law transforms. Claim 38's delays and actuator errors are a different object, window timing, and are not covered.
- On its own it does not touch the cross-lane question of `FRONTIER.md` §F. `CONTINUATION.md` §5 joins it with S7, under a declared bridge (items 1 to 8) and with none (item 9).

**Setting.** A mediation `M` acts on each opportunity separately:
- an opportunity at bin `i` is afterwards at readout bin `x` with probability `M(i, x)`, and lost with probability `1 − Σ_x M(i, x)`;
- this happens independently of every other opportunity, its partner included, with a law that depends only on its own bin.

The efficiencies are known, or known to be equal. With unequal efficiencies on one detector the pulled-back mask is `D_η⁻¹MD_ηg`, which needs `η`.

**Theorem B.**
1. **Pull-back.** For every law of the source configuration (Poisson or not) and every downstream mask `g`, `Pr_after(empty | g) = Pr_before(empty | Mg)`.
   - In S8's model, `(α, K) ↦ (Mᵀα, MᵀKM)`. An opportunity whose partner is lost becomes a singleton and enters `α`. Downstream singletons stay independent Poisson by the marking theorem.
   - Mediations compose, and the pulled-back masks compose in reverse order: `M₁` then `M₂` pulls `g` back to `M₁M₂g`.
2. **Converse, at the level of the detector.** Suppose that for every downstream `g` some upstream `g′` gives `Pr_after(empty | g) = Pr_before(empty | g′)` for every source law. Then, from each source configuration, the downstream empty probability is a product of one factor per opportunity, each depending only on that opportunity's bin.
3. **Cost and sensitivity, before data.** A downstream target `⟨K_after, R⟩` equals `⟨K, MRMᵀ⟩`.
   - It costs no more upstream than downstream. Every downstream protocol `(g_a, w_a)` pulls back to `(Mg_a, w_a)`, and `Σ_a w_a Mg_a = 0` whenever `Σ_a w_a g_a = 0`.
   - Its sensitivity to the pair weight of bins `i, j` is `(MRMᵀ)_ij`, computed from `M` and `R` alone.

*Proof.*
- **Item 1.** Condition on the source configuration. An opportunity at bin `i` escapes detection downstream with probability `1 − (Mg)_i`. By independence, the conditional empty probability is the product of these factors; now average. This is the displacement theorem for generating functionals of independently moved points (Daley and Vere-Jones, *An Introduction to the Theory of Point Processes*, vol. II).
- **Item 2.** Apply the hypothesis to point-mass source laws.
- **Item 3.** `⟨MᵀKM, R⟩ = ⟨K, MRMᵀ⟩`, and the pull-back of protocols. ∎

*Checks.*
- V8: 10 lossy mediations and a correlated, non-Poisson mixture of three configurations, with every fate of every opportunity enumerated. Error 3·10⁻¹⁵.
- V6 confirms the bookkeeping into `(Mᵀα, MᵀKM)`. That reduces to the one-line identity `2MᵀKM1 + 2MᵀK(1 − M1) = 2MᵀK1`, so it is not an independent check.

**Mediations it covers; none of them needs a clock:**
- a geometric number of passages between neighbouring bins (the resolvent `γ(γ − Q)⁻¹` of the passage generator `Q`);
- merging bins into coarser bins;
- a fixed common rotation of `θ` applied to each opportunity (a deterministic map is a product kernel);
- a Markov motion over a chronological duration (state 1.1), as one case among these.

**Remark B.1 (the converse is not "if and only if independent").** A one-step law that sends both opportunities of every pair to one random bin is emulated exactly by an upstream mask, though it does not act on opportunities separately (`RESULT.md` review, R3). That holds for source laws of pairs only. A singleton moved by the same law contributes a different factor.

**Remark B.2 (what a mediation must depend on to escape item 1).**
- By item 1, a downstream reading can depend on the pairing beyond its pulled-back upstream reading only if the mediation does not act on opportunities separately.
- Canon's pairing gives a pair's two opportunities two things in common: one `θ` (fields 3.2 item 2), and one location when `d = 0` (fields 3.2 item 4). A law that acts differently at coincidence, moves `θ` jointly, removes or loses the pair as a whole, or depends on `d` does not act separately.
- V10 shows one instance in canon's terms. Read where the opportunities are when lost:
  - under loss per opportunity, solved on the pair chain itself, the representer equals Theorem B's product `(Mf)(Mf)ᵀ` to 2·10⁻¹⁶ and has rank 1, as item 1 requires;
  - under loss of the whole pair, it does not: its singular values are 1, 1.2·10⁻², 8.6·10⁻⁴ and 6.5·10⁻⁵ on 6 bins.
- The other numerical instances are kept on file (§0).

**`FRONTIER.md` §E.**
- *Property used:* none in items 1 to 3. Remark B.2 names fields 3.2 items 2 and 4.
- *Generic comparator:* any system of pairs whose members share a coordinate and can coincide.
- Not specific to the cone.

## 5. Theorem C: what a coincidence law at `Γ` reads

**Class:** Conditional and No-go (item 4); Open (strong coincidence on a finite meridian). **Relation to the register:**
- It bears on `FRONTIER.md` §C item 2 and on Priority 0, in a one-field form: a declared pair-level law at `Γ` gives a relational observation whose kernel is derived.
- It declares no interior-field assumption and no interior-side quantity. It is therefore not rung D6, and it does not answer Priority 0's two-field question.
- It agrees with `FRONTIER.md` §C that the ingredient that gives access is a same-episode event of the pair. Here a declared law supplies it, not canon (fields 2.5).

**Declared laws.** None is canon. All are of the kinds fields 5.1 excludes from canon.
- **(C1) Source.** S8's paired source (§2). The bins are the heights `x_i = x_0 + iδ`, `i = 0, …, n − 1`, of one meridian of `Γ`, so the pair at bins `i, j` has departure `|i − j|δ` (fields 3.2 items 1 to 3).
- **(C2) Passing.** At each event of a pair, one of its opportunities passes to a neighbouring bin, up or down, with weight `q` for each opportunity and direction, so `4q` in all.
- **(C2′) Ends.** At an end bin, an outward passage leaves the opportunity in place and still counts as an event. Removal probabilities are the same as when the outward passage is simply absent, since an event that changes nothing only repeats the draw.
- **(C3) Attenuation, per opportunity.** Each opportunity is lost with weight `γ/2`. A pair whose opportunity is lost can no longer be removed, so for removal the pair is lost with weight `γ`.
- **(C4) Coincidence.** While both opportunities occupy one bin (`d = 0`: the cell is on `Γ`, fields 3.2 item 4), the pair is removed with weight `β`.

Each event's probability is its weight over the total, so only the ratios `q : γ : β` enter. No duration and no clock is used, though the chain does order its events.

**Theorem C.**
1. **On `ℤ`** (bins without ends: an idealisation, not a meridian of `Γ`), `ψ(i, j) = c_β · ρ^{|i−j|}`.
2. **On a meridian of `Γ`.** The expected number of pairs removed is `⟨λJ, Ψ⟩`: one linear relation of the pair law. `Ψ` is fixed by `q, γ, β` and `n` before any data. It is not determined by the one-point profile.
3. **Far from both ends**, `Ψ ≈ c_β P_ρ`.
   - To first order in `β`, item 5 gives the error exactly: the mirror terms. For bins at distance at least `υ` from the nearer end, they are of order `ρ^{2υ+1}`.
   - Beyond first order the error is not bounded here. On 10 bins the formula of item 1 is off by up to 181% at `β = 0.05` and 155% at `β = 5`. The shape of `Ψ` relative to its corner entry changes by up to 40.5% between those two values of `β`.
4. **Its cost upstream.**
   - On `ℤ`, `P_ρ` is positive definite (it is the Kac–Murdock–Szegő matrix). On 10 bins the exact `Ψ` is positive definite at `β = 0.05, 0.5, 5`: its smallest eigenvalue is at least 0.117 of its largest entry.
   - As an S8 target on `n` bins it therefore costs at least `n + 1` masks under an unknown nuisance, and `n − 1` without one (Theorem A): one number that depends on every pair.
   - Reading `⟨λJ, Ψ⟩` from `K` needs the efficiencies. With equal unknown efficiencies only the removal per pair, `⟨K, Ψ⟩/⟨K, 11ᵀ⟩`, is read.
5. **First order on a finite meridian.**

   `ψ(i, j) = (β/κ) · Σ_{k∈ℤ} [ρ^{|i−j+2nk|} + ρ^{|i+j+1+2nk|}] + O(β²)`.

   This is the departure term and its mirror images in the two ends. The end terms span `{ρ^i, ρ^{−i}}`, rank 2. Once `β` is not small, the exact end correction has full numerical rank.
6. **What (C4) is needed for.** Within the class "S8's source, a mediation that acts on each opportunity separately, and one pair-level law at `Γ`", the laws (C2), (C2′) and (C3) are of the first kind.
   - Read with the detector at the opportunities' loss locations, they give exactly the upstream reading at a pulled-back mask (Theorem B; V10).
   - So access to pairing beyond the upstream reading needs a pair-level law, here (C4).
   - This is not shown minimal among all model classes.

*Proof.*
- **Item 1.**
  - The two opportunities move independently, so `m = i − j` moves by ±1 with weight `2q` each way.
  - For `m ≠ 0`: `2q(ψ(m + 1) + ψ(m − 1) − 2ψ(m)) = γψ(m)`. The bounded solution is `ψ(0)ρ^{|m|}`.
  - At `m = 0`: `2q(ψ(1) + ψ(−1) − 2ψ(0)) − γψ(0) + β(1 − ψ(0)) = 0`, which gives `ψ(0) = c_β`.
- **Items 2 and 4** follow by linearity in `λJ` and from Theorem A.
- **Item 5.**
  - To first order in `β`, `ψ` is `β/(4q + γ)` times the expected number of events the pair spends at coincidence when there is no removal. On `ℤ` that number is `(4q + γ)ρ^{|m|}/κ`, which recovers `(β/κ)ρ^{|m|}`.
  - A walk reflected at both ends of a segment is a walk on `ℤ` folded at the ends. Let `Y₁, Y₂` be the two unfolded opportunities.
  - Coincidence on the segment happens when `Y₁ − Y₂ ∈ 2nℤ` or `Y₁ + Y₂ + 1 ∈ 2nℤ`.
  - `Y₁ + Y₂` also moves by ±1 with weight `2q` each way, so its visits have the same counts as those of the difference.
  - The two families never fall on the same event. When `Y₁ − Y₂ ∈ 2nℤ` it is even, while `Y₁ + Y₂ + 1 ∈ 2nℤ` makes `Y₁ + Y₂` odd. The two cannot hold together, because `(Y₁ − Y₂) + (Y₁ + Y₂) = 2Y₁` is even. ∎

*Checks.* All are in `check_v2.py` V9, in the declared event form (C1) to (C4) with (C2′), solved as a sparse linear system.
- **Item 1.** In the middle of 160 bins, at `β = 0.05, 0.5, 5`, the error is at most 3.5·10⁻¹⁵.
- **Item 2.** Three configurations with the same profile: pairs `{70,71},{73,74}`, `{70,74},{71,73}` and `{70,73},{71,74}`, at `γ = 0.3, q = 1, β = 0.5`. Their removals per pair are 0.164, 0.082 and 0.076, equal to `c_β𝔼[ρ^{|m|}]`.
- **Item 5.** On 10 bins, the relative deviation from the image sum is 9.76·10⁻⁵, 9.76·10⁻⁴ and 9.77·10⁻³ at `β = 10⁻⁴, 10⁻³, 10⁻²`, proportional to `β`.
- **Limits.** 0.405, 181% and 155%.
- **Positive definiteness** on 10 bins.
- **Independent confirmation.** The review solved the same chain independently (`review_scripts/review_v2.py`, X4). The first run of V9 failed one check, because it measured the largest absolute change of `ψ/ψ(0,0)` (0.256) instead of the largest relative change (0.405) used for the 40% figure. The corner entry is the largest entry here, so the choice of entry was not the difference. That run's output was not kept. The value 0.256 is not in `check_v2.out`; the third review reproduced it (`review3_scripts/r3_v9_other_measure.out`) (§10).

**`FRONTIER.md` §E.**
- *Properties used:*
  - fields 3.2 items 1 to 4: both setpoints lie on one meridian at one `θ`; a pair of bins is a departure; coincidence happens exactly at `d = 0`. Stage 3 proves the last two in Lean (`math/lean/Obelisk/Fields.lean`: `departure_eq_a_sub_b`, `pairA_eq_pairB_iff`, `pair_diagonal`); not rebuilt here;
  - for items 2 to 5, the finite extent of a meridian between the base rim and the apex (geometry 2.4, 6.1, 6.2). The reflecting ends (C2′) are declared, not canon.
- *Generic comparator:* any system of pairs on a path graph with (C2) to (C4) gives item 1 on `ℤ`, and items 2 to 5 on a segment.
- No advantage specific to the cone or to 45°.

## 6. Provenance supplied to the register

| What `SOURCE_MAP.md` §3 says | What is on disk |
|---|---|
| S8's ancestor "says it continues a `DISCOVERY.md` that was not supplied" | `DISCOVERY.md`, in the parent folder of S8's two subfolders (`finite-acquisition/`, `access-continuation/`): `/Users/will/.codex/.chatgpt-projects/g-p-6af8abed1278819187e3357ebe9eb70a/research/independent-discovery-2026-11-14/DISCOVERY.md`. SHA-256 `59bff7fa1ba847eff7fb8dcf9c479eabad543ec3279f929396c1f147a6309e59`; 27,566 bytes, 503 lines; file time 2026-11-14 22:20:11 −0600. Its title is "What a boundary hides, its response can reveal". The ancestor's line 4 reads "This continues DISCOVERY.md." <br><br>The folder's `README.md` lists among the sources it consulted the earlier repository's conjecture files C-069, C-074, C-075, C-087 and C-088, and a creative brief. Its `REVIEW-STATUS.md` records a preliminary independent review that was interrupted before a report was written. <br><br>An identical copy, same hash, is in this lane's `../target_selective/inputs/`. Read in full by this lane on 15 November. |
| S7's "section on an earlier smooth holonomy result rests on earlier notes that were not supplied here" | `obelisk-trace-holonomy-2026-11-14.md`, in S7's own folder: `/Users/will/.codex/.chatgpt-projects/g-p-6af8abed1278819187e3357ebe9eb70a/notes/obelisk-trace-holonomy-2026-11-14.md`. SHA-256 `65612edec7db2b8a825008089bcddfdf66c94e93fed0f2fb1a34ac71c8ba194a`; 15,048 bytes, 310 lines; file time 2026-11-14 21:58:10 −0600. Its title is "Obelisk: making closed-loop trace visible through gap response". <br><br>Three things identify it:<br>• It derives the loop displacement `2εηF_ij` that S7 quotes at its line 100.<br>• S7's line 13 says "The trace-holonomy coefficient survives … The original note remains a record of the derivation under the former brief".<br>• The Codex share below lists this note as the only file of Min's session.<br><br>Its reference line points to an outside brief, `OBELISK_INVENTOR_BRIEF/CANONICAL_INVARIANTS.md`. Read in full by this lane on 15 November. |
| — | The two Codex session records behind those files and S8's ancestor (the discovery thread and Min's), with diffs, turns and transcripts: `/Users/will/Developer/OBELISK_SYNTHESIS/07_NEW_INVESTIGATION/work/target_selective/inputs/CODEX_SHARES/`. Its `SHA256SUMS.txt` has SHA-256 `8e0600ddee372c08a4012c4218232947822aa7f42c5784c6e9666c5506bb78f9` and 5,098 bytes, and all 39 of its entries verify (`review.md`). |

These are pointers only. Whether to inspect or register them is the register's decision. The register's `README.md` says nothing from the earlier repository is imported automatically.

## 7. Rows offered for the claims register

The verification column describes this source only. The register has not read the proofs or rerun the checks. Hashes of every file named are in `FILES.sha256`.

| Claim | Class | Source | Assumptions and scope | Verification |
|---|---|---|---|---|
| In S8's model with any efficiencies and an unknown nuisance `ν = α − 2K1`, masks `g_1..g_N` determine `⟨K, R⟩` iff weights with `Σ w_a g_a = 0` give `R − Σ w_a g_ag_aᵀ ∈ 𝓗^⊥`. At interior points every such protocol uses at least `rank*(R) + 1` masks, and `6·rank*(R)` suffice. With the nuisance known to be absent the bounds are `rank*(R) − 1` and `3·rank*(R)` plus full detection. Claim 31's `K_ij` and `K_ii` formulas are cases attaining the lower bound. One target therefore costs at most `min(6·rank*, dim 𝓗 + n)` settings (S8 eq. 29; `n(n + 3)/2` on one dense meridian) | Conditional and No-go | this source, Theorem A, Corollaries A.1 and A.2 | S8's model (row 30); exact long-run values per setting; windows in `CONTINUATION.md`; boundary runs can stop earlier; single-target form of S8 eq. (30); generic | Proof given here. Checks V1 to V3, V7 |
| On one meridian, `⟨K, D⁽²⁾⟩/⟨K, 11ᵀ⟩` is read from six masks under any nuisance, and equals `𝔼_J[d²]` when the efficiencies are equal; `𝔼[d]` needs at least `n + 1` masks on `n` bins at interior points; the one-point profile determines neither (rectangle: `𝔼[d²]` = 0.19, 0.18, 0.17 at equal profile) | Conditional and No-go | this source, Corollary A.3 | As above; bins at heights of one meridian (fields 3.2 items 1 to 3); cells weighted by S8's pair law; not `L3` (measurement 6.3, 7.4) | Proof given here. Checks V4, V5 |
| If a mediation moves or loses each opportunity independently, by a law that depends only on its own bin, the downstream empty probability at `g` equals the upstream one at `Mg` for every source law; in S8's model `(α, K) ↦ (Mᵀα, MᵀKM)`; a downstream target costs no more upstream; conversely, exact emulation for every source law forces the detector record to factor per opportunity | Conditional | this source, Theorem B | Efficiencies known or equal; per-opportunity mediation; classical (displacement theorem); no clock needed; no trace; generic | Proof given here. Checks V6, V8 |
| Under (C1) to (C4) with (C2′) on a meridian of `Γ`, the expected removal is one linear relation `⟨λJ, Ψ⟩` of the pair law, with `Ψ` fixed by `q, γ, β, n` before data, not determined by the profile, and positive definite on 10 bins; on `ℤ` (an idealisation) `Ψ = [β/(β + κ)]·ρ^{\|i−j\|}`; far from the ends `Ψ ≈ c_β P_ρ`, with error, to first order in `β`, the mirror terms of order `ρ^{2L+1}`; with per-opportunity mediation alone (read at the loss locations), no access to pairing beyond the upstream reading | Conditional and No-go | this source, Theorem C items 1 to 4 and 6 | Three declared laws of the kinds fields 5.1 excludes (passing, per-opportunity attenuation, coincidence); S8's source; one meridian; only ratios of weights enter; one-field form: no interior-side quantity, so not D6 and not Priority 0's two-field question; generic | Proof given here. Checks V9, V10 |
| On a finite meridian with reflecting ends, to first order in `β`, the removal probability is the departure term plus its mirror images in both ends; the end terms have rank 2. At strong coincidence the shape changes, by 40.5% on 10 bins, and this is not worked out | Conditional (first order); Open (strong coincidence) | this source, Theorem C items 3 and 5 | As above, with reflecting ends declared | Derived to first order here. Check V9 |

## 8. What each row costs and gives

| Row | Costs the register | Gives |
|---|---|---|
| Theorem A | No assumption beyond S8's; about eight local symbols | The cost of learning one number, as a rank, for every linear target of `K`, whatever the efficiencies; claim 31's formulas seen as its smallest cases. The advantage over reconstruction needs low rank or many bins |
| Corollary A.3 | Bins read as heights on one meridian | Two readings of departure with very different setting counts: 6 masks against at least `n + 1` |
| Theorem B | A per-opportunity mediation law; classical | The rule for reading a downstream quantity upstream through any mediation, with no clock |
| Theorem C | Three declared laws, of the kinds canon excludes | A relational observation at `Γ` with its kernel derived and fixed before any data, in a one-field form; exact only on `ℤ`, first-order exact on a meridian |
| §6 | Nothing | Two gaps that `SOURCE_MAP.md` names, closed by pointers with hashes |

## 9. What this source does not claim

- No canon amendment, no new canonical symbol, and no realization of `L2`, `L3`, `S`, `G` or `V_product`.
- That any law of §5 is a law of either field, or that S8's source, thinning or detector is canon.
- A geometry-specific advantage. Each section applies the two rules of `FRONTIER.md` §E, and each result has a generic analogue.
- A finite-window cost. That is `CONTINUATION.md`, Theorem E. Its finding is that rank sets the number of settings, while the number of windows is bounded below by an exposure-weighted norm, and is of that order only when the background is high enough. The fewest settings are not the fewest windows. Corollary A.3's six masks are stated at a fixed scale; at high background they need a common rescaling, and even then they cost far more windows than claim 31's design (`CONTINUATION.md` §3, examples).
- Anything about trace or holonomy. The cross-lane question of `FRONTIER.md` §F is treated in `CONTINUATION.md` §5: under a declared bridge to first order, and with no bridge, exactly, when S8's pair law is a function of configuration. Beyond that it stays open.
- No legacy term: nothing depends on a "State Law", on `L3 = n(ΔG)`, or on `V = L2·L3`.
- Novelty only relative to the registered sources and canon. Linear estimability, the displacement theorem, the Kac–Murdock–Szegő matrix, absorption of walks and the method of images are classical. This lane's literature search was bounded (`RESULT.md` §10).

## 10. Review dispositions

From `review.md` (pass with changes; 1 blocker, 11 should-fix, 9 notes), and from this lane's own reading of S8 in full after the review was sent.

| # | Finding | Disposition |
|---|---|---|
| 1 | Blocker: Theorem C stated on an unbounded meridian, which canon does not have | Applied: item 1 is stated on `ℤ` as an idealisation; items 2 to 4 say what carries over to a meridian of `Γ` (one linear relation `⟨λJ, Ψ⟩` fixed before data; error of the `ℤ` kernel given to first order by the images; beyond first order not bounded); "exactly" dropped from §0 |
| 2 | "Lower bounds hold for every run" false at boundary runs | Applied: interior points and worst case; the boundary example cited |
| 3 | Case 1 does not need known efficiencies; claim 31 inconsistent as written | Applied: Theorem A stated for S8's detected `K` with any efficiencies, `ν = α − 2K1`; known or equal efficiencies kept only for case 2, readings of `J` and Theorem B. Check V7 added. The same correction followed independently from reading S8 §1 |
| 4 | Corollary A.1 not the smallest case; weights | Applied: `K_ij` and `K_ii` as the two cases, weights `ℓ⁻²(1, −1, −1)`, `a_i` outside |
| 5 | Corollary A.2 overstates the advantage | Applied: `min(6·rank*, n(n + 3)/2)`; advantage at low rank; lost for full rank on `n ≤ 9` |
| 6 | (C3) is pair-level; minimality argument fails | Applied: (C3) declared per opportunity; the reading at loss locations declared (item 6); check V10 shows rank 1 against higher rank under whole-pair loss |
| 7 | Not Priority 0, not D6 | Applied: one-field form stated; not D6; not the two-field question |
| 8 | Symbol collisions | Applied: `ℓ`, `m`, `ν`, `β_s`, `ρ`, `γ`, `δ`, `n`/`N`, `M_φ`, `K_A` declared; `b` renamed `nu` in `check_v2.py` |
| 9 | Rows 1 and 2 contain lower bounds | Applied: rows 1, 2 and 4 classed "Conditional and No-go" |
| 10 | Remark B.2's table not restated against canon | Applied: table kept on file (§0); V10 added as an instance in canon's terms |
| 11 | Verification rests on older, unhashed files; no Theorem C check | Applied: V7 to V10 added (Theorem C in the declared event form, case 2, enumerated lossy after-state, loss-location reading); every file hashed in `FILES.sha256`; no offered row rests on the older scripts alone |
| 12 | "Departure is graded" misstates canon | Applied: the wording of the review's fix |
| 13 | Rectangle heights misattributed | Applied: radii, heights and the translation stated |
| 14 | Theorem B item 3's reasoning | Applied: the direct pull-back argument |
| 15 | Remark B.1 needs pairs only | Applied |
| 16 | V6 not independent | Applied: said so; V8 is the independent check |
| 17 | Reason for not offering the contact-reach result | Applied: its standing given as the reason; "none of them needs a clock" |
| 18 | Provenance additions; stale header | Applied: parent folder; absolute path and hash of `SHA256SUMS.txt`; the two further identifications; the README and review status; Stage 3 commit noted |
| 19 | "Case of claim 22" | Applied: "analogue" |
| 20 | Item 5's proof skips two steps | Applied: both added |
| 21 | Two wordings | Applied: empty probabilities, not bits; item 4's dependence on `β` and `n` off `ℤ` (now items 2 and 3) |
| — | From reading S8 in full: S8 §7 eq. (30) is the all-coefficient criterion | Applied: cited as the relation of Theorem A |
| — | From reading S8 in full: S8's `β` collides with Theorem C's `β` | Applied: written `β_s` |
| — | V9's first run failed one check; the published 40% is the largest relative change of `ψ/ψ(0,0)`, the measure the mediation review's V5 also uses | Corrected in the script; both measures are honest, and the one used is now stated. The reason first given here (largest entry against corner entry) was wrong; see (e) below and §5 |

A second independent review (`review-continuation.md`) confirmed that 20 of these 21 findings landed, and that finding 8 landed in part. It raised six small new points. All are applied:

| Point | Disposition |
|---|---|
| Finding 8, leftovers: `G`, `L`, `e`, `m`; `h` printed by V2 | `g_Σ`, `υ`, `ζ` used; `m` declared against S7's `m`; V2 prints `l` |
| (a) `λJ` needs known efficiencies | Applied in §2 |
| (b) §0's corollary needs equal efficiencies | Applied |
| (c) Row 1's count should be `dim 𝓗 + n` | Applied |
| (d) V10's per-opportunity half was rank 1 by construction | V10 now solves per-opportunity loss on the pair chain itself and compares with Theorem B's product: 2·10⁻¹⁶ |
| (e) The failed first run of V9 was not kept | Said so; the value under the other measure, 0.256, is given. The third review found the stated reason wrong: 0.256 is the largest absolute change of `ψ/ψ(0,0)`, 0.405 the largest relative change, and the corner entry is the largest entry. Corrected in §5 |
| (f) §9's window claim needs the exposure condition; A.3's six masks need rescaling at high background | Applied in §9 |

A third review (`review-continuation-2.md`) confirmed points (a) to (d) and (f), and point (e) in part; (e) is corrected as above. A fourth (`review-continuation-3.md`) confirmed the correction in §5 and found the stale reason in the V9 row of the first table, now annotated. A fifth (`review-continuation-4.md`) confirmed the annotation and asked that the row call the 40% the largest relative change of `ψ/ψ(0,0)`; changed, not re-reviewed.
