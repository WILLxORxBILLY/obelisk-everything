# Lane #234 (Fold-to-Memory): exact statements, extracted

Agent-written extraction, 2026-11-14, for the cross-lane synthesis investigator. Read-only on 00_ through 06_.
Paths below are relative to `05_CLAUDE_FOLD_MEMORY/` unless absolute. `SA` = `workspace/fold-state-audit/`,
`FM` = `workspace/fold-memory/`, `FG` = `workspace/fold-geometry/`, `VR` = `verification_runs/`.
"`FM/REPORT.md:84`" means file and line. Quotes in "…" or > blocks are verbatim.

**Lane status, as the lane itself states it.** Three reports, one session (`783014d6`), not filed, nothing
committed, no tracker issue for the work itself ("No tracker issue, nothing committed, no independent review",
`SA/REPORT.md:3`). `FM` and `FG` each had one adversary pass (Opus subagent); the corrected versions had no second
review: "No second review was run on this corrected version, and the added duration check (MT1–MT3) has not been
reviewed." (`FG/REPORT.md:330`). `VR/AUDIT_MT1_MT3.md` is a later independent numerical re-run (numbers only).

**Backing legend used by the lane** (`FM/REPORT.md:7-10`, `FG/REPORT.md:7-13`): *Lean* (compiled), *checked*
(numbered script line, with planted wrong statements that must fail), *on paper* (not machine checked). Every
continuum statement in `FM` and `FG` is on paper; `FG` used no Lean ("Lean: not used this round", `FG/REPORT.md:13`).
Items marked **[extractor]** below are mine, not the lane's.

---

## 1. The model

### 1.1 State spaces

*Continuum cone* (`FM/REPORT.md:58`, same as `SA/REPORT.md:46`):
> "Ω = {(u, d) : |u| ≤ d ≤ 1}, with u ∈ ℝ² horizontal and d the depth below A. The column over u is c(u) = {(u, d) : |u| ≤ d ≤ 1}, of length w(u) = 1 − |u|. Its upper end lies on the lateral surface L, where d = |u|. Its lower end lies on the base B, where d = 1."

*General fibred domain* (`FG/REPORT.md:96-98`): "Ω = {(u, d) : a(u) ≤ d ≤ b(u)}, with column length w = b − a. The cone has a = |u| and b = 1. The cylinder has a = 0 and b = 1." Also used: the **tilted channel** a′ = b′ = 1 (all columns equal length, both ends slope the same way) and the **double cone** a′ = −b′ (`FG/REPORT.md:179-183`).

*Lattice (all machine checks)* — the 2-D meridian slice only (`FM/REPORT.md:65-68`, `FM/REPORT.md:355`):
> "The cells are (i, j) with |i| ≤ j ≤ M, so column i has N_i = M − |i| + 1 cells. Hops go to horizontal and vertical neighbours. The **side cell** of column i is (i, |i|)."

Counts **[extractor, from the cell set]**: (M+1)² cells, 2M+1 columns, hence M² hidden directions (matches K1: "hidden 1, 4, 9, 16" for M = 1..4, `VR/fold_memory_checks.log`). The lattice "cylinder" is the full rectangle `flat=True`: j from 0 to M in every column (`FM/fold_memory_checks.py:257-258`).

So: a finite graph (continuous-time Markov chain on cells) for every check; a continuum PDE on Ω for the on-paper theorems. No 3-D lattice anywhere.

### 1.2 Generator L (the lane writes G)

Convention: forward generator on densities, `G[y, x]` = rate x → y, columns sum to 0, dρ/dt = Gρ (`FM/fold_memory_checks.py:24-62`; Lean header `FM/FoldMemory.lean:9`: "`L y x` = rate of `x → y`").

Continuum, round 1 (`FM/REPORT.md:62-64`):
> "**Dynamics.** G is a forward generator of a conservative Markov evolution, dρ/dt = Gρ, with no flux through any wall."
> "**In the continuum:** ∂_t ρ = ∇_u·(κ_h ∇_u ρ) + (any conservative motion along each column), with no flux through ∂Ω."

The no-flux condition at the slanted wall, as rederived by the adversary: "the side condition κ_v∂_dρ = κ_h∂_rρ" (`FM/ADVERSARY.md:91`).

Continuum, round 2 (`FG/REPORT.md:101-105`):
> "Motions are reversible diffusions in divergence form, ∂_t ρ = ∇·(K m ∇(ρ/m)), with no flux through the walls: K is any symmetric positive tensor field, with blocks K_hh (sideways), K_vv = κ_v and K_hv; m > 0 is the equilibrium density. **The fixed-depth class** has K_hv = 0, so sideways steps keep their depth. Reflection at a wall is then along K n, where n is the wall's normal."

Lattice: horizontal links (i,j)↔(i+1,j) at fixed depth with rate κ_h (any positive, possibly depth-dependent, in D3), vertical links (i,j)↔(i,j+1) with up/down rates (symmetric κ_v in most checks, random asymmetric in D1/D3) (`FM/fold_memory_checks.py:257-276`). Reversible, symmetric rates ⇒ uniform stationary law in the geometry/MT checks (`FG/geometry_checks.py:39-61`, `FG/memory_time.py:38-47`).

*Diffusive scaling* for refinement (`FG/REPORT.md:193`): "spacing h = 1/M, rates κ/h², κ_h = 1, κ_v = 10."

*Conservation law*: total mass; "every wall here lets nothing through" (`FM/REPORT.md:5`). Fast-mixing split (`FM/REPORT.md:224`): "G = γA + B. A moves content within columns and has spectral gap at least λ within each column; B moves it between columns. Let ε = ‖B‖/(γλ)."

Toy generators used as exact cases: four-cell cone M = 1 (`FM/REPORT.md:140-152`), two-layer ring (`:154-160`), compass ring (non-reversible, `:210-220`), two-column and branched/unbranched columns (`:284-294`). The lane is explicit that these are test generators: "The dynamics used are test generators chosen to probe the fold. They are not proposed physics." (`FM/REPORT.md:5`).

### 1.3 Observation map P, kernel, lift, projections

> "**The fold.** P = p_* pushes a density on Ω onto the disc 𝔻 by integrating along each column: p(u) = ∫_{|u|}^{1} ρ(u, d) dd." (`FM/REPORT.md:59`)

Hidden = the depth profile within each column. ker P = signed densities with zero integral on every column ("N is the set of signed densities with zero total in every column", `SA/REPORT.md:178`; on measures "{ν : p_*ν = 0}, infinite-dimensional", `SA/REPORT.md:73`). On the lattice, P is the 0/1 column-indicator matrix (`foldOf`, `FM/FoldMemory.lean:176`), rank 2M+1, dim ker P = M².

The hemisphere is a relabelling and is dropped: "A laying 𝔻 → H is a fixed one-to-one relabelling of the folded value. It changes none of the following: whether the folded process is Markov, the conditional mutual informations, and the memory kernels (which change only by the change of coordinates). Everything is therefore stated on the disc." (`FM/REPORT.md:60`)

Bookkeeping (`FM/REPORT.md:73-78`), verbatim:
> "A **lift** R spreads a folded density back over the columns by fixed profiles, with PR = I. The natural one for a chain with stationary law π is the stationary column profile, R_π = D_π Pᵀ D_π̄⁻¹. Q = I − RP projects onto the hidden directions. Its range is exactly ker P. The **folded drift** is Ḡ = PGR. The **in-coupling** (hidden → visible) is N = PGQ. The **out-coupling** (visible → hidden) is M = QGR. The **hidden generator** is H = QGQ."

**Notation collision to watch:** in `SA` §6, "N" is ker P; in `FM`/`FG`, N = PGQ is the in-coupling; `FG` §6 also uses N for a column cell count.

### 1.4 How transport is held fixed or varied across geometries

* `FM` D3 control: same κ_h, κ_v on the cone lattice and on the flat rectangle; cylinder closes for any vertical rates iff horizontal rate is depth-independent (`FM/REPORT.md:130-132`).
* `FG` T1 ("same cells, same column lengths, same folded drift"): keep the cone's cells and total column-to-column conductance; only the link pairing changes. Fixed-depth links vs **fibre-following** links "that pair the fractional-depth intervals of the two columns. Each such link carries rate (κ_h/N_long) × N_long N_short × (overlap of the intervals)" (`FG/REPORT.md:127`); Ḡ identical to 10⁻¹² (`FG/REPORT.md:131`). Code: `sheared=True` in `FG/geometry_checks.py:39-61`.
* `FG` Theorem 1, **straightening (equalised columns)**: Φ(u, d) = (u, s), s = (d − a(u))/w(u), maps Ω onto U × [0,1] column by column; transport law is transformed, K̃ = DΦ K DΦᵀ, m′ = m w (`FG/REPORT.md:109-113`). So the law is *not* held fixed under the change of geometry; the fold is.
* `FG` T3/MT: cone (fixed-depth) vs flat cylinder with uniform / smooth depth-varying / random-depth-pattern / 30%-missing horizontal links, all at κ_h = 1, κ_v = 10 in diffusive scaling (`FG/REPORT.md:193-202`).

### 1.5 The other folds (state audit only)

`SA/REPORT.md:48-57` defines three constructions: (1) two-sheet fold p|Σ of the closed surface Σ = L ∪ B (2-to-1); (2) the density pushforward P = p_* (the one used by `FM`/`FG`); (3) on the Hermitian cone J(S0;S1,S2,S3) = ½(S0·1 + S1σ1 + S2σ2 + S3σ3), the ray fold J ↦ J/Tr J and the phase fold J ↦ Re J = ½(J + Jᵀ) (drops S2). Only (2) has dynamics in `FM`/`FG`.

---

## 2. Closure criterion

### 2.1 Verbatim statements

`SA/REPORT.md:176`:
> "For a linear law with generator L and a fold with kernel N, the folded picture has a law of its own exactly when L(N) ⊆ N (lumpability; proved for linear maps and families in tracker #225's `FoldClosure.closure_iff`, on its branch)."

(That Lean theorem is in lane #225, not here.) Applied cases, `SA/REPORT.md:178-187`: for fold (2), laws moving content only along columns, and "Horizontal transport that does not depend on depth also keeps N. Horizontal transport that depends on depth breaks it." For the phase fold: "For a Bloch-form law ṡ = Gs + c, the drawn (x, z) has a law of its own exactly when G_xy = G_zy = 0." (`SA/REPORT.md:184`).

`FM/REPORT.md:94-95` (the two exact closures):
> "**N = 0** (Dynkin's criterion, strong lumpability; Kemeny and Snell 1960). The law is self-contained for every starting density, with no memory and no initial term. Equivalently, PG = Ḡ'P for some Ḡ' (Lean: `lumpable_iff_intertwines`). This holds for every lift (checked A2)."
> "**M = 0** (Rogers and Pitman 1981, intertwining). The lifted profiles are carried into lifted profiles. The memory is then zero, and the initial term vanishes whenever the start is a lifted profile."

(N = PGQ = 0 ⇔ G(ker P) ⊆ ker P because range Q = ker P; i.e. the same criterion as `SA`.)

Lattice form (`FG/REPORT.md:154`): "The lattice counterpart is Dynkin's criterion. Every cell of a column must have the same total rate to each other column. It holds on any graph, regular or not."

**Theorem 2 of `FM` (reversible case), `FM/REPORT.md:185-191`:**
> "Take a finite chain in detailed balance with its stationary law π > 0, folded by a partition into columns, with the stationary lift R = R_π. The following are equivalent: **(a)** the equilibrium folded process is Markov; **(a′)** at some sampling step h > 0, the equilibrium one-step conditional mutual information I(Z₂ ; Z₀ | Z₁) is zero; **(b)** the folded law is self-contained for every starting density: N = PGQ = 0, equivalently PG = Ḡ'P; **(c)** the out-coupling vanishes: M = QGR = 0; **(d)** the second moment closes: PG²R = (PGR)²."

Backing split: (b)⇔(c)⇔(d) is Lean; (b)⇒(a) is Dynkin (known); (a′)⇒(b) is on paper, applying the Lean core to P_h = e^{hG} and interpolating G = poly(P_h) (`FM/REPORT.md:204-206`). Continuum extension on paper: "reversible diffusion on the cone (no-flux walls, uniform equilibrium) has an equilibrium folded process that is never Markov, by Theorem 1.1" (`FM/REPORT.md:208`). Reversibility is necessary: compass ring has M = 0, CMI = 0, but N ≠ 0 (`FM/REPORT.md:216-220`; log C1–C4: |M| 5.4e-16, |N| 0.95, CMI 1.6e-32, gap 0.045).

**`FG` Theorem 2, the three fold-intrinsic channels (continuum, on paper), `FG/REPORT.md:142-145`:**
> "For a reversible diffusion, the fold is self-contained for every starting density (equivalently, by the memory report's Theorem 2, the stationary lift is preserved) **if and only if** three conditions hold: **(D1)** K_hh does not depend on depth along any column; **(D2)** b_h does not depend on depth; **(D3)** ν_h = 0 at both ends of every column: the conormal K n there points along the column."

"Theorem 2's 'if' direction needs a routine domain argument that is not written out." (`FG/REPORT.md:303`). Adversary: "'Only if' is complete … 'If' needs a routine domain argument (minor GAP)" (`FG/ADVERSARY.md:75-77`). In the fixed-depth class "ν_h = K_hh ∇(end depth). So (D3) fails exactly at slanted ends." (`FG/REPORT.md:156`).

### 2.2 Lean: `FM/FoldMemory.lean` (algebraic core only)

Compiled with plain `lean` against the main checkout's prebuilt Mathlib (`FM/leanc.sh`). `VR/fold_memory_lean.log` and `FM/lean.out`: all eight `#print axioms` lines read `[propext, Classical.choice, Quot.sound]`, "exit 0". **[extractor]** `grep -E "sorry|axiom |native_decide|admit"` on both `.lean` files: no matches. Not part of any repository Lake build (standalone).

Definitions (`FM/FoldMemory.lean:25-30`): `lift F w wb = diagonal w * Fᵀ * diagonal (fun z => (wb z)⁻¹)`, `hid F w wb = 1 - lift F w wb * F`. `F : Matrix m n ℝ`, `L : Matrix n n ℝ`. Header: "only detailed balance `L * diagonal w = diagonal w * Lᵀ` is used, never the sign or column-sum conditions" (`:9-10`).

Exact statements:
```lean
theorem second_moment (hFR : F * lift F w wb = 1) :
    F * L * L * lift F w wb - (F * L * lift F w wb) * (F * L * lift F w wb)
      = (F * L * hid F w wb) * (hid F w wb * L * lift F w wb)                    -- :58-60
theorem in_eq_adjoint_out (hw : ∀ x, w x ≠ 0) (hwb : ∀ z, wb z ≠ 0)
    (hDB : L * diagonal w = diagonal w * Lᵀ) :
    F * L * hid F w wb
      = diagonal wb * (hid F w wb * L * lift F w wb)ᵀ * diagonal (fun x => (w x)⁻¹)   -- :68-71
theorem gram_zero (hw : ∀ x, 0 < w x) (M : Matrix n m ℝ)
    (h : Mᵀ * diagonal (fun x => (w x)⁻¹) * M = 0) : M = 0                        -- :89-90
theorem lumpable_iff_intertwines (hFR : F * lift F w wb = 1) :
    F * L * hid F w wb = 0 ↔ ∃ Lb : Matrix m m ℝ, F * L = Lb * F                  -- :108-109
theorem reversible_second_moment_iff (hw : ∀ x, 0 < w x) (hwb : ∀ z, 0 < wb z)
    (hF : F * diagonal w * Fᵀ = diagonal wb) (hDB : L * diagonal w = diagonal w * Lᵀ) :
    F * L * L * lift F w wb = (F * L * lift F w wb) * (F * L * lift F w wb) ↔
      F * L * hid F w wb = 0                                                    -- :125-128
theorem reversible_second_moment_iff_out (…same hypotheses…) :
    … ↔ hid F w wb * L * lift F w wb = 0                                        -- :152-155
theorem partition_gram (f : n → m) (w : n → ℝ) :
    foldOf f * diagonal w * (foldOf f)ᵀ = diagonal (colWeight f w)              -- :183-184
theorem partition_reversible_closure (f : n → m) (hf : ∀ z, ∃ x, f x = z) (L : Matrix n n ℝ)
    (w : n → ℝ) (hw : ∀ x, 0 < w x) (hDB : L * diagonal w = diagonal w * Lᵀ) :
    (foldOf f * L * L * lift (foldOf f) w (colWeight f w)
        = (foldOf f * L * lift (foldOf f) w (colWeight f w))
          * (foldOf f * L * lift (foldOf f) w (colWeight f w))) ↔
      ∃ Lb : Matrix m m ℝ, foldOf f * L = Lb * foldOf f                         -- :209-214
```
In report notation: `second_moment` is PG²R − (PGR)² = NM = K(0); `in_eq_adjoint_out` is N = D_π̄ Mᵀ D_π⁻¹ (needs no `hF`, as the adversary notes, `FM/ADVERSARY.md:89`). Nothing about the cone, the continuum, Markovianity of the process, CMI, or kernels is in Lean: it is finite-dimensional linear algebra on any w-self-adjoint real matrix.

### 2.3 Lean: `SA/FoldStateAudit.lean` (not about closure)

Only Theorem C (phase fold positive, trace-preserving, not CP). `fold J = (1/2 : ℂ) • (J + Jᵀ)` on `Matrix (Fin 2) (Fin 2) ℂ` (`:24-25`). Summary theorem (`:71-74`):
```lean
theorem fold_positive_not_completely_positive :
    (∀ J : Matrix (Fin 2) (Fin 2) ℂ, (fold J).trace = J.trace) ∧
    (∀ J : Matrix (Fin 2) (Fin 2) ℂ, J.PosSemidef → (fold J).PosSemidef) ∧
    corr.PosSemidef ∧ ¬ (foldFirst corr).PosSemidef
```
`VR/fold_state_audit_lean.log`: six axiom lines, all `[propext, Classical.choice, Quot.sound]`, exit 0.

---

## 3. The memory kernel

`FM/REPORT.md:82-88`, verbatim:
> "For every starting density ρ₀, the folded density obeys exactly
>   dp/dt = Ḡ p + ∫₀ᵗ K(s) p(t − s) ds + f(t),  with K(s) = N e^{Hs} M and f(t) = N e^{Ht} Q ρ₀."

i.e. $K(s) = PGQ\,e^{sQGQ}\,QGR$, $f(t)=PGQ\,e^{tQGQ}Q\rho_0$, drift $\bar G = PGR$. Hypotheses: any generator, any fold, any lift with PR = I (check A1, Laplace domain, 100 cases, worst 5.6e-17; planted "drop f" rejected, `VR/fold_memory_checks.log`; code `FM/fold_memory_checks.py:114-137`). Known result (Zwanzig 1961, Mori 1965), not claimed new. `f` is a deterministic unresolved-initial-condition term, not noise.

Properties under reversibility (`FM/REPORT.md:195-201`): N = D_π̄ Mᵀ D_π⁻¹ (Lean); "PG²R − (PGR)² = NM = K(0)" (Lean); "The memory kernel is completely monotone. It is a sum of decaying exponentials whose weights are non-negative matrices in the weighted inner product (checked B3, B4). Its total satisfies K(0)/(fastest hidden rate) ≤ ∫₀^∞ K ≤ K(0)/(slowest hidden rate) in the weighted order (checked B5)."

**Where it comes from on the cone (`FM` §3.1, on paper; lattice D1 checked to 2.2e-15):**
> "J̄ = −κ_h (∇p + ρ(u, |u|) û), û = u/|u|, which splits as J̄ = −κ_h w ∇(p/w) − κ_h θ û." (`FM/REPORT.md:103`)
> "θ(u) = ρ(u, |u|) − p(u)/w(u) is the side excess. It is the only channel by which hidden structure reaches the folded density." (`FM/REPORT.md:107`)

Lattice identity: "The flux from column i to column i + 1 (for i ≥ 0) equals κ_h(p_i − p_{i+1} − s_i), where s_i is the content of the side cell of the longer column" (`FM/REPORT.md:109`). Correction after review: the side-excess channel is only *instantaneous*; other hidden directions are seen later (K1, R2: "now 4.4e-16; later up to 1.23e-02").

**Exact small cases.**
* Four-cell cone (M = 1; apex (0,0) and base cells (±1,1),(0,1); apex has no horizontal link), `FM/REPORT.md:147-151`: "drift: Ḡ = κ_h [[−1, ½, 0], [1, −1, 1], [0, ½, −1]] … kernel: K(s) = c dᵀ e^{−(2κ_v + κ_h)s}, with c = κ_h(−1, 2, −1) and d = −(κ_h/2)(1, −1, 1) … unresolved start: f(t) = c θ₀ e^{−(2κ_v + κ_h)t}, where θ₀ is the apex excess." Rank one; one hidden mode, rate 2κ_v + κ_h (E2, E3 to 1.5e-15).
* Two-layer ring (`FM/REPORT.md:156-160`): "drift: −λ_k D̄, with D̄ = π₁D₁ + π₂D₂; kernel: K_k(s) = λ_k² π₁π₂ (D₁ − D₂)² e^{−(α + β + λ_k D̃)s}, with D̃ = π₂D₁ + π₁D₂." Memory iff D₁ ≠ D₂; exchange rates alone give none (F2).

**Relaxation / decay rates (continuum column, on paper; lattice checks J1–J4):**
* "the slowest hidden rate is π²κ_v/w² (checked J4), so the memory time is w²/(π²κ_v)" (`FM/REPORT.md:227`); ladder n²π²κ_v/w² (`:296`).
* Onset: "the column's own kernel at the side starts as (πκ_v s)^{-1/2} − 1/w (checked J3, to 0.6%). This half-order onset at short lags means no finite sum of exponentials represents the continuum memory." (`FM/REPORT.md:228`)
* Moments: endpoint spectral measure inverse moments N/3 and N³/45, i.e. continuum w/(3κ_v) and w³/(45κ_v²) (J2; `FM/REPORT.md:247`); one-pole fit rate 15κ_v/w² (J4). **[extractor]** Hence the per-column mean memory time (first moment / integral) is w²/(15κ_v).
* Fast mixing: hidden modes decay at rates "of at least γλ − O(‖B‖)" (`FM/REPORT.md:226`).

**Fast-mixing slow law (`FM` Theorem 3, on paper; lattice M = 3 checks G2–G6), `FM/REPORT.md:230-232`:**
> "L_s = Ḡ + γ⁻¹ PBQ(−QAQ)⁻¹QBR + O(γ⁻²)."
Hypothesis added after review: "**The lift R must be the lift by A's column equilibria (AR = 0).**" (`FM/REPORT.md:224`). Continuum first order (on paper, `FM/REPORT.md:172-174`):
$$\partial_t p = \kappa_h \nabla\cdot\Big(w\big(I - \tfrac{\kappa_h}{3\kappa_v}\hat u\hat u^\top\big)\nabla(p/w)\Big) + O\big((\kappa_h/\kappa_v)^2\big),\qquad \theta \approx -\tfrac{\kappa_h w}{3\kappa_v}\,\hat u\cdot\nabla(p/w).$$
Lattice: per-link factor $1-(\kappa_h/\kappa_v)(2N-1)/(6N)$ off the axis (J1: endpoint Green value (N−1)(2N−1)/(6N) exactly); apex column corrected to −1/2 (symmetric step) and 0 (antisymmetric) (G1b, R4a).

**Information (`FM` Theorem 4).** Product bound (`FM/REPORT.md:255`): "I(Z_future ; Z_past | Z₀) ≤ Σ_b π̄(b) · I_χ²(Z_past ; X₀ | Z₀ = b) · I_χ²(X₀ ; Z_future | Z₀ = b)." Reversible equal windows: sharp to factor ½ asymptotically (H2: ratio 0.50). Fast mixing: CMI = O(ε⁴), slopes −4.05 (M = 1), −4.04 (M = 2) over κ_v = 64..256; adversary in 60-digit arithmetic: local slopes → −4.00 (`FM/ADVERSARY.md:99-103`). Sizes 4.4e-8 nats (M = 1, κ_v = 8), 5.4e-7 (M = 2).

---

## 4. Geometry dependence: every claim, with status

### 4.1 Proved on paper (continuum), with lattice check where stated

**(G1) `FM` Theorem 1.1, obstruction (`FM/REPORT.md:115`):**
> "Take horizontal diffusion whose rate does not depend on depth, with any conservative motion along the columns and no-flux walls. The fold has a self-contained law for every starting density **if and only if both ends of every column are flat**. Equivalently, the depths a(u) and b(u) of the two ends satisfy κ_h∇a = κ_h∇b = 0."
Adversary: OK (`FM/ADVERSARY.md:90-93`).

**(G2) `FM` Theorem 1.2, lattice (on paper; checked D3, D4), `FM/REPORT.md:118-121`:** nearest-neighbour fixed-depth horizontal hops "with any positive rates, including rates that depend on depth": "the fold is **never** strongly lumpable (Dynkin)"; "**no strictly positive column profile is preserved**"; and if column motion can carry every cell to the side cell, "**no column profile at all is preserved**". (Restricted after review; D4: base-cell lift preserved with motion only toward the base.)

**(G3) `FG` Theorem 1, straightening (on paper; lattice T1 checked M = 1, 2, 4, 7), `FG/REPORT.md:109-115`:** Φ(u,d) = (u,(d−a)/w); "σ(u, s) = w(u) ρ(u, a + s w), so ∫σ ds = ∫ρ dd. Φ preserves the fold exactly." "G̃ = Φ_* G Φ_*⁻¹ is a generator on the cylinder whose folded process equals that of G in every law, from every starting density." "K̃ = DΦ K DΦᵀ and m′ = m w … K̃_hv = K_hh ∇_u s + K_hv/w, with ∇_u s = −(∇a + s∇w)/w." Conclusion: "**No property of the fold separates "cone" from "cylinder" until the class of motion is fixed.**" Qualification after review (`FG/REPORT.md:118-123`): the cylinder copy of the cone is not uniformly elliptic ("K̃_ss m′ grows like 1/w"); the cone itself has a uniformly elliptic memory-free diffusion K = κ_h[[I, v],[vᵀ, |v|²]] + diag(0, κ_v), v = (1 − F)∇a + F∇b. T1: fixed-depth in-coupling 1.00/1.33/1.60/1.75 vs fibre-following ≤ 1.5e-15, identical Ḡ.

**(G4) `FG` Theorem 3, the geometric memory law (fixed-depth class; on paper), `FG/REPORT.md:160-164`:**
> "*Assumptions:* K_hv = 0, K_hh = κ_h(u) independent of depth, m = m(u) independent of depth (so D1 and D2 hold), any κ_v(u, d) > 0, and fast mixing along the columns. Let F = (d − a)/w and v = (1 − F)∇a + F∇b … Then, at first order in κ_h/κ_v: ∂_t p = ∇·( κ_h m w (I − (κ_h/w) Γ) ∇(p/(m w)) ),  Γ = ∫_a^b v vᵀ / κ_v dd."
Γ ⪰ 0, Γ = 0 iff ∇a = ∇b = 0. Uniform κ_v: Γ/w = (a′² + a′b′ + b′²)/(3κ_v) (`FG/REPORT.md:178`); reproduces Zwanzig w′²/12 and Bradley y₀′² + w′²/12. Lattice: per-link factor "exactly −κ_h Σ_l (1 − l/N)²/c_l /(N − 1), with any vertical rates c_l (checked T2a, to 10⁻¹⁵)" (`FG/REPORT.md:175`). Effective slope: "Γ/w depends on slopes and anisotropy only through slope × √(κ_h/κ_v)" (`FG/REPORT.md:184`, exact for uniform κ_v per adversary).

**(G5) Slanted ends, not unequal lengths** (`FG/REPORT.md:35-38`, T2d/T2e): tilted channel (equal lengths) factor −κ_h/κ_v = 3× the cone; double cone −κ_h/(3κ_v) (closed-form sum 0.3325 at N = 400; generators checked to N = 20).

**(G6) Onset fingerprint (`FG/REPORT.md:187`, T4a):** "K(s) ≈ κ_h²|∇a|² (1/√(πκ_v,end s) − 1/w), where κ_v,end is the vertical diffusivity *at the slanted end*." Ratio to prediction 0.993, 0.990, 0.984 at the three shortest lags; column-average diffusivity version off by 14–15% (planted, rejected). Smooth bulk variation: finite K(0) (T4b).

**(G7) The decisive statement (`FG/REPORT.md:251-263`):**
> "**Theorem (cone against cylinder).** The fold's memory does not depend on the domain's shape as such. It depends on the motion's three fold-intrinsic channels (Theorem 2), and every fold-preserving straightening carries one shape onto the other (Theorem 1). Within the fixed-depth class, where the motion's reflection is along the walls' own conormal, the shape does decide: 1. **Slanted ends force memory.** … 2. **Its first-order law is κ_h Γ.** … 3. **Its form identifies it.** It has a half-order onset whose coefficient is local to the slanted end, and a finite duration set by the column-crossing time. Order in the wavenumber alone does not identify it … 4. **The generic irregularities do not reproduce it.** … 5. **It is not invariant under every change of motion.**"
> "So the cone's distinctive memory is a property of **slanted ends met by fixed-depth motion**, not of the cone."

### 4.2 Numerical (lattice, diffusive scaling κ_h = 1, κ_v = 10), `FG/REPORT.md:195-202`, T3
| Domain and motion | memory/drift as wave shortens | under refinement |
|---|---|---|
| flat cylinder, uniform rates | 0 | 0 (2e-32) |
| flat cylinder, smooth depth-varying sideways rate | ∝ q² (memory ∝ q⁴) | −0.0481, −0.0495, −0.0499, −0.0500 |
| flat cylinder, random depth pattern, same every column pair | same form | fades ~1/M (slope −1.12) |
| flat cylinder, 30% links missing independently | — | first-order estimate grows ~M (slope +0.95); exact memory finite 6–8% |
| cone, fixed-depth | constant (second order) | first-order −0.0300, −0.0315, −0.0324, −0.0328 → −1/30 |
| cone, fibre-following | 0 | 0 |

(The cone column entries are values of the first-order lattice formula at the column halfway to the rim, `FG/geometry_checks.py:257-262`, not exact memory.)

### 4.3 Retracted or restricted (quoted)
* `FG/ADVERSARY.md:15`: random missing links giving "no continuum memory law at all" — "Verdict: ERROR as a conclusion." Exact zero-frequency memory/drift −0.075, −0.076, −0.080, −0.080 at M = 24..144 vs first-order −0.37..−1.59 (`FG/ADVERSARY.md:20-23`). Lane: "(An earlier draft said random links have "no continuum memory law"; the adversarial check showed that is wrong.)" (`FG/REPORT.md:63`).
* `FG/ADVERSARY.md:41-43`: "cannot be produced" / "survives every change of diffusivity": OVERSTATED — a sideways rate varying with position and depth (D2) gives a flat cylinder diffusive-order memory (on paper only, `FG/REPORT.md:221`); cylinder memory-free only for depth-independent K_hh.
* `FG/ADVERSARY.md:37-39`: Theorem 3 law "ERROR unless m is constant"; corrected to the m w form above.
* `FG/ADVERSARY.md:56-60`: tilted channel "exact at every N" only for locally linear profiles; step profile gives κ_v×factor −0.583, −0.639, −0.658 at N = 4, 12, 40.
* `FG/ADVERSARY.md:46-50`: cylinder copy of cone not uniformly elliptic (see G3).
* `FM/ADVERSARY.md:43-53`: "exact link by link" fails on the apex column (−0.500/−0.556/−0.583 symmetric, 0 antisymmetric, vs report's −0.250/−0.278/−0.292).

---

## 5. Continuum numerics and convergence

**Discretisation.** 2-D meridian lattice cone, cells |i| ≤ j ≤ M, h = 1/M, horizontal rate κ_h/h², vertical κ_v/h²; uniform stationary law; uniform lift R = Pᵀ D⁻¹; wave cos(πu/2) on columns u = ih (`FG/memory_time.py:38-70`). Random-link comparison: ring of Lc = M columns × M cells, horizontal link (i,j)→(i+1,j) kept with prob. 0.7, 3 draws, wave cos(2πi/M) (`:50-77`). Measures (`:24-35`, docstring `:4`): "Mean memory time tau = <v, N (-H)^-2 M v> / <v, N (-H)^-1 M v> (first moment of the kernel over its integral)"; memory/drift = ⟨v, N(−H)⁻¹M v⟩/⟨v, Ḡ v⟩ (zero-frequency, all orders).

**MT1–MT3 (lane, M = 8..40), `VR/memory_time.log`:** cone memory/drift −0.0280 → −0.0302; τ = 3.634e-3, 2.467e-3, 2.134e-3, 1.978e-3, 1.887e-3; random links memory/drift −0.061..−0.078, τ 3.13e-3 → 3.41e-4, fitted slope −1.42. Pass criteria are weak by design: MT2 = "successive changes shrink and the last is under 5%" (`FG/memory_time.py:88-90`), which alone does not exclude a slow power-law decay to 0.

**Audit, `VR/AUDIT_MT1_MT3.md`** (M = 8..48, and κ_v/κ_h = 10 and 1): reproduces MT exactly; M = 48: cone τ = 1.8281e-3 (κ_v/κ_h = 10), 1.9539e-2 (= 1); random τ 2.898e-4, 8.019e-4; "cone slope=-0.380, last M40->48 rel step=3.2392%, diluted slope=-1.377" and for isotropic "-0.317 … 2.6509% … -1.509". Conclusion (`:24`): "Numerically confirmed beyond `M = 40` through `M = 48` … Proof of the continuum limit for random defects remains open".

**Internal inconsistency in `FG/REPORT.md` [extractor]:** the summary says "The cone's duration converges near 1.9 × 10⁻³" (`:60`), §5 says "points to a limit near 1.5 × 10⁻³" (`:216`). 1.9e-3 is the M = 40 value; the evidence below supports ≈1.55e-3.

**[extractor] my checks (own code in my scratchpad, not the lane's; reproduces the logged M = 8..48 numbers to every printed digit):**
* Local log–log slopes of the audit's τ(M): cone (κ_v/κ_h = 10) −0.56, −0.36, −0.26, −0.21, −0.17 (decaying toward 0: a positive limit, not a power law); fit τ_∞ + c/M on M = 32..48: 1.528e-3; free-exponent fit on 24..48: 1.568e-3, exponent 1.12. Random links: −1.29, −1.58, −1.75, −0.79, −0.90 (noisy at 3 draws; last two steps slow down).
* Extension to M = 192 (sparse solver; random links with 12 draws: the lane's 3 seeds plus 9 more), κ_v/κ_h = 10: cone τ = 1.978e-3 (32), 1.828e-3 (48), 1.755e-3 (64), 1.684e-3 (96), 1.649e-3 (128), 1.6145e-3 (192); c/M extrapolation from 128/192 ≈ 1.545e-3; cone memory/drift −0.0300 → −0.0310. Random links τ (12-draw mean) 4.34e-4, 2.52e-4, 1.61e-4, 8.28e-5, 4.88e-5, 2.57e-5 (local slopes −1.34, −1.57, −1.64, −1.84, −1.59); memory/drift stays −0.076..−0.081. Isotropic (κ_v/κ_h = 1): cone τ 2.085e-2 → 1.766e-2 (M = 192), extrapolated ≈1.70e-2, memory/drift −0.2105 → −0.2153; random τ 1.13e-3 → 6.43e-5 (slopes −1.2 to −1.8), memory/drift −0.27..−0.28. So the M = 40–48 slow-down in random-link τ was draw noise; MT3's qualitative claim holds to M = 192.
* Independent analytic cross-check: per-column mean time w²/(15κ_v) (from J2/J4) weighted by the first-order coupling weight w·sin²(πu/2) gives τ ≈ (1/15κ_v)∫₀¹(1−u)³sin²(πu/2)du / ∫₀¹(1−u)sin²(πu/2)du = **1.552e-3** at κ_v = 10 — matches the extrapolated lattice limit; 1.55e-2 at κ_v = 1 vs ≈1.70e-2 extrapolated (κ_h/κ_v = 1 is not small).
* Scripts (session scratchpad, may be cleared): `/private/tmp/claude-501/-Users-will--claude-spares-spare-ih0qTk/a3d4baf4-51f3-4032-b3de-0dd894a7cb6a/scratchpad/ext_mt.py` (args: κ_v/κ_h, M list, extra draws), `…/est.py`, `…/slopes.py`.

Other continuum numbers: T2c (closed-form lattice sum, not generator runs) −0.26406..−0.27415 → −0.27430 for κ_v = 1 + 3x²; T5d continuum counts 12, 39, 82 by quadrature (adversary, `FG/ADVERSARY.md:31`). No continuum PDE solver is used anywhere; "continuum" = lattice refinement or closed-form sums.

---

## 6. Stochastic or deterministic; linear; positivity

* **Linear throughout.** "All laws here are linear and their hidden modes decay. Under a periodic drive, any response loop closes up as the drive slows: the memory is lag, not hysteresis." (`FM/REPORT.md:329`). No nonlinear generator anywhere.
* **Deterministic object vs stochastic object.** Ḡ, K, f, L_s, the transfer function P(z − G)⁻¹R and the Zolotarev counts concern the deterministic linear forward (master/Fokker–Planck) equation for the density. The only stochastic content is the folded *path process* Z_t = F(X_t) of the underlying Markov chain at stationarity, sampled every h: multi-time joint laws (`joint3`, `FM/fold_memory_checks.py:79-88`) and I(Z₂; Z₀ | Z₁). There is no external noise, no Langevin/fluctuating term, no density-fluctuation covariance, no fluctuation–dissipation relation [extractor: grep for noise/fluctuat/covarian/Langevin over the reports and scripts finds nothing].
* **Positivity used:** π > 0 and Gram positivity (`gram_zero`, the core of the reversible equivalence); non-negativity of lift profiles in the Rogers–Pitman obstruction (`FM/REPORT.md:125`); positive rates in Theorem 1.2; detailed balance for Theorem 2 and the kernel's complete monotonicity. Lean uses only w-self-adjointness and w > 0, not generator sign conditions (`FM/FoldMemory.lean:9-10`).
* `SA` Theorem B (GKSL on the "cone-as-states" reading, h(t) = h₀e^{−γt}) is also a linear deterministic evolution of density matrices; it depends on the non-adopted C-082 reading (`SA/REPORT.md:214`).

---

## 7. How many hidden variables: exact closure vs approximate prediction

`FM/REPORT.md:304-310` (the "least completion" table), verbatim rows:
| What must be predicted | Extra information needed | Backing |
|---|---|---|
| Every starting density, at all times | every hidden direction that is seen: all M² hidden numbers on the lattice cone (none is invisible); infinitely many in the continuum | checked K1, at one pair of rates; continuum on paper |
| Column-equilibrated starts, at all times | the stirred-and-seen hidden dimension: M², equal to the seen dimension by reversibility | checked K1, at one pair of rates |
| After the transient, fast mixing | none: an exactly self-contained slow law, plus a one-time slip of one number per column | checked G3–G6 |
| Leading order in κ_h/κ_v | the side excess θ, one number per column | on paper, checked G1 |
| Four-cell cone / two-layer ring | the apex excess / N − 1 layer imbalances | checked E, F3 |

General minimal realisation (`FM/REPORT.md:282`): "The least number of extra variables that gives such starts a self-contained law is the rank of the Hankel matrix [K^{(i+j)}(0)]." K1 (κ_h = 1, κ_v = 2.5, M = 1..4): observable = reachable = hidden = M². "after the transient" is "exact up to that exponentially fading remainder" (R6, `FG/REPORT.md:90`).

**Approximate, finite-horizon (`FG` Theorem 5), `FG/REPORT.md:225-231`:** k(ε, T) = number of singular values of q₀ ↦ f(t) = N e^{Ht} q₀ on [0, T] above ε × the largest (linear functionals of the hidden start only, `:302`). For reversible motion with hidden rates in [λ, Λ], via Beckermann–Townsend 2017:
$$k(\varepsilon,\infty) \le r\Big(1 + \Big\lceil \tfrac{\log(4\Lambda/\lambda)\,\log(4/\varepsilon^2)}{\pi^2}\Big\rceil\Big),\quad r=\operatorname{rank}N,$$
doubled for finite T. r = 0 for the cylinder and the fibre-following cone; r = 2M − 1 for the fixed-depth cone lattice. Counts (κ_h = 1, κ_v = 10): M = 4: 15, 16, 16 at ε = 1e-2, 1e-4, 1e-6 (of 16); M = 8: 40, 58, 64 (of 64); M = 12: 72, 111, 132 (of 144). Bound vacuous at these sizes (adversary: "the check cannot fail", `FG/ADVERSARY.md:33-35`). One end-coupled column: 9, 19, 27 at N = 400, still growing (N = 3200: 11, 24, 36), continuum 12, 39, 82; "The log² growth the values suggest is not proved here." (`FG/REPORT.md:247`). Horizon monotonicity holds only for a fixed absolute threshold (retraction below).

---

## 8. Retractions and restrictions, both adversary passes

`FM/ADVERSARY.md` (all incorporated; `FM/REPORT.md:367-374`):
1. ERROR: "the memory therefore determines the unbranched representative" (old §8.3). Two-column counterexample: identical Ḡ, K̂, transfer function (3e-15) and two-time laws; three-time laws differ 1.7e-3..3.5e-3; CMI 1.95e-3 vs 1.45e-3 (`:9-29`). Now: density law sees only the sum of visible-cell resolvents; whether the stationary process law fixes each column's Jacobi data is open.
2. ERROR: hidden rearrangements away from the side "never seen" → only not seen instantaneously (`:33-35`).
3. OVERSTATED: "no column profile is preserved" needs reachability of the side cell (`:37-41`).
4. OVERSTATED: link-by-link coefficient wrong on apex column (`:43-53`).
5. GAP: Theorem 3 needs AR = 0; with R_π on a non-reversible G the residual scales γ^−1.04 instead of γ^−2.0 (`:55-57`).
6. OVERSTATED: "Genuine memory is of order ε² … uniformly in time" — "The O(ε²) gap in G5 is entirely the initial slip" (`:59-68`); persistent memory is only in multi-time statistics (O(ε⁴) CMI).
7–8. Minor (H4 adds nothing; drift sign; w²/κ_v not w; window lengths; K1 at one rate pair).
Survived: Theorem 2 incl. (a′)⇒(b) and Lean correspondence; continuum Theorem 1.1; Dynkin part of 1.2; product bound and ½; ε⁴ (60-digit); 1/3, 1/45, 15, onset; compass ring; branched/unbranched indistinguishability (`:80-111`).

`FG/ADVERSARY.md` (all incorporated; `FG/REPORT.md:309-319`):
1. ERROR: relative count k(ε, T) "never falls" with horizon (counterexample 2, 2, 2, 1, 1, 1; and on a cone lattice with spread rates 3, 3, 3, 3, 1, 1).
2. ERROR as a conclusion: random links have "no continuum memory law" (exact memory finite ≈ 7.5–8%).
3. ERROR: "settled at 9" (counts keep growing; continuum 12, 39, 82).
4. Vacuous check T5a. 5. Theorem 3 wrong unless m constant. 6. Overstated distinctness (D2 channel; depth-dependent K_hh). 7. Rim degeneracy of the cylinder copy. 8. GAP: log² not proved. 9. Tilted channel exactness only for locally linear profiles. 10–11. Minor recheck items; fragile rank tolerance (`info_rank` returns r = 0 at κ_v = 10⁶ for a rank-3 coupling).
Survived: Theorem 1 algebra and T1; Theorem 2 "only if" and invariance; Theorem 3 derivation (with the m fix), Zwanzig/Bradley agreement, effective slope; T2a, T3a–d, T4a, T4c; Beckermann–Townsend hypotheses and r = 2M − 1.
Not reviewed by any adversary: MT1–MT3 (only the numerical audit above and my extension).

---

## 9. For the synthesis: what is solid and what is not

* **Solid and general (Lean core + known theory):** exact MZ decomposition for any linear generator/fold/lift; Dynkin closure G(ker P) ⊆ ker P ⇔ PG = ḠP; for reversible chains, closure ⇔ M = 0 ⇔ second-moment closure PG²R = (PGR)² ⇔ zero one-step CMI at equilibrium.
* **Solid on the lattice, on paper in the continuum:** the cone fold with fixed-depth horizontal motion is never closed; the unique instantaneous channel is the side excess; first-order coefficient 1/3 (lattice (2N−1)/(6N)); memory time w²/(π²κ_v); half-order onset.
* **Geometry is not intrinsic:** straightening conjugates the cone to a (degenerate) cylinder motion, and the fibre-following cone lattice has zero memory with identical drift. The surviving geometric statement is conditional on the fixed-depth class: slanted ends (D3) ⇒ memory with first-order law κ_hΓ, a half-order onset local to the slanted end, and a refinement-stable finite duration (MT; my extension to M = 192 gives a limit ≈1.55e-3 for κ_h = 1, κ_v = 10, matching a first-order estimate), while 30% random missing links give finite size but vanishing duration (homogenisation; reading not proved).
* **Open per the lane:** whether path statistics identify each column; continuum proof of the random-defect limit; log² hidden-count growth; Theorem 2 (`FG`) "if" domain argument; full 3-D cone.
