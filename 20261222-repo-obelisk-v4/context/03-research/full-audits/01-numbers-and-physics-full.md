> **Archival Note:** Full unabridged empirical/literature audit from the December 8, 2026 pre-rip-up research pass. Retired/stylized toy figures (`85.94%`, `NP-LLR AUC 0.991`, `1.9×`, `+62.0%` stem headline, `38×–96×`, `+20.9%/+27.2%`, `AUC 0.738`, `R_0=0`, `OOD MAE 0.953→0`), `reconciliation record` terminology, and pre-rip-up Dec 8 recommendations (`Git+jj`, `tags.tsv`, `One-Rule` hooks, `V-Cert`, `Option (c)` FEA/non-FEA dual track) are superseded or scoped by [`../../04-ledger/status-and-open-horizon.md`](../../04-ledger/status-and-open-horizon.md) Columns B & D.

# Track NUMBERS — Audit Report

**Scope:** Independent numerical, physical, and statistical audit of all 6 scratch scripts from the prior session (`2db05082-.../scratch/*.py`), every headline number in `obelisk_v4_master_gameplan.md` and `obelisk_alpha_red_team_verdict.md`, the Timoshenko shared-delusion physics, Krylov conditioning, Bellman/experiment-selection baseline fairness, and the local FormalGen implementation (`/tmp/fg/formalgen-main`).

**Scratch artifacts produced / verified (all originals untouched):**
- Copied prior outputs: `out_tomography_alpha_conditioning.txt`, `out_tomography_alpha_reconstruction.txt`, `out_tomography_alpha_benchmark.txt`, `out_sheaf_grounding_poc.txt`, `out_diegetic_blinding_tradeoff_sim.txt`, `out_pijul_simplicial_audit.txt`
- Independent verification & sensitivity runs: `timoshenko_check.py` → `out_timoshenko_check.txt`; `krylov_mp.py` → `out_krylov_mp_small.txt`; `sens_krylov.py` → `out_sens_krylov.txt`; `sens_bellman.py` → `out_sens_bellman.txt`; `sens_bellman_fairness.py` → `out_sens_bellman_fairness.txt`; `sens_diegetic.py` → `out_sens_diegetic.txt`; `sens_tags.py` → `out_sens_tags.txt`; isolated venv `scratch/numbers/venv/`.

---

## 1. Master Audit Table of All Headline Numbers

Classification:
- **(a) Exact math/physics**: Reproduces and is parameter-independent (up to noted asymptotic/numerical domain).
- **(b) Parameter-driven**: Reproduces from the script, but magnitude (or sign) is controlled by hand-chosen simulation parameters or strawman baselines.
- **(c) Does not reproduce / wrong / unmeasured**: Deleted from script, contradicted by code, or purely aspirational with zero backing run.

| Headline Number / Claim | Source Script / Doc | Class | Verdict | Evidence & Sensitivity Summary |
|---|---|---:|---|---|
| Krylov conditioning $\kappa \sim 10^n$ (`2.59e17` at $n=16$); rank $O(n\log(1/\epsilon))$ (`28/256` at `1e-3`) | `tomography_alpha_conditioning.py`, `observe.py` | **(a)** | **holds-with-correction** | Exact `Fraction` + 60-digit `mpmath` SVD (`sens_krylov.py`) matches `float64` to 5 digits at $n=4$ (`5.9159e5`) and $n=8$ (`4.3287e9`). Fit on $n=4..12$: $\log_{10}\kappa = 0.961n + 1.900$ ($\approx 9.14^n$). Correction: `2.59e17` at $n=16$ sits on the `float64` roundoff floor ($1/\epsilon \sim 10^{16}$–$10^{17}$; extrapolated exact $\sim 1.9\times 10^{17}$). `28/256` reproduces. |
| Full Tikhonov fails (`0.698` at $\sigma=10^{-4}$; `0.498` at $\sigma=10^{-6}$); deep $2\times 2$ plaquette ($d=13$) needs `1.63M` samples | `tomography_alpha_reconstruction.py` | **(a/b)** | **holds-with-correction** | Reproduces (`Coarse Ord-2` at $n=16$; `1,632,015` at $(14,0), d=13, \sigma=10^{-3}$, 5$\sigma$ SNR). Parabolic exponential damping is exact physics; exact values depend on anomaly (`Top-1 Mode` error is `0.036`/`0.002`) and scale as $\sigma^2$ (`16,321` at $\sigma=10^{-4}$). |
| Top 3–5 Legendre pairing modes $\kappa \approx 2.3\text{–}6.7$ | `tomography_alpha_reconstruction.py` | **(b)** | **holds-with-correction** | Qualitative $O(1)$–$O(10)$ conditioning as $n \to 24$ holds. Exact `2.3–6.7` is specific to `Cone3D, g=0, unif[0.05,2.0], n=8..24`. Shifts to `1.25–2.90` (`log[0,4]`), `5.76–10.49` (`g=1`), `7.29–11.83` (`Cone3DExactArea`), `10.55–14.84` (`unif[0.2,5]`), `22.5` ($n=4$). Non-cone `OrderedTable` has tighter $\kappa$ (`1.15–1.31`) and $4\times$ larger `sv1`; local `Elem Ord-1` has only `3.2%` energy in top-3 at $n=16$. |
| Forward $(2n-1)\times$ apex-to-base ring leverage prior | `tomography_alpha_benchmark.py` | **(a)** | **holds** | Exact equilibrium volume ratio $V_{\text{base}}/V_{\text{apex}} = ((2n-1)/2n)/(1/2n) = 2n-1$ (`7x, 15x, 31x, 63x` for $n=4,8,16,32$). Algebraic identity of the chosen ring cell weights, not a dynamical theorem. |
| Direct 2D aggregation `0.116 ms` ($N=10^4, n=32$) with `10×–700×` higher SNR | `tomography_alpha_benchmark.py` | **(b)** | **holds-with-correction** | Re-run gives `0.193 ms` (machine-dependent wall time, sub-ms $O(N+n^2)$ holds). `10×–700×` SNR (`50.0/0.07=714×` on S1, `44.3/3.85=11.5×` on S3) assumes $\sigma_{1D}=\sigma_{2D}=10^{-3}$; at $\sigma_{1D}=10^{-4}$, S3 drops to `1.15×`. |
| `~1.9×` blinding speed tax (`34.79` vs `18.25` steps); Pole 2B collapses (`1.5%`) | `diegetic_blinding_tradeoff_sim.py` | **(b)** | **fails (as general law)** | Reproduces on stylized 8-bit toy model (zero LLM runs). Driven directly by hand-picked `p_cross=0.60` vs `p_coplay=0.28`, `p_mut=0.12`, `T=40`: ratio moves `1.44×` (`p_coplay=0.60`) to `2.49×` (`p_mut=0.25, T=100`). Pole 2B `1.5%` is a horizon-truncation artifact: jumps to `76.0%` at `T=100`, `44.0%` at `p_mut=0.25, T=40`, `100.0%` at `p_mut=0.25, T=100` (`sens_diegetic.py`). |
| v3 stripped-text `s*` stylometry `AUC = 0.738` | Cited to `diegetic_blinding_tradeoff_sim.py` | **(c)** | **fails** | **Does not exist in script.** Removed in v2 (L15: *"removes the hand-typed d'=0.90 placeholder"*). In v1 it was literally $\Phi(0.90/\sqrt{2}) = 0.7377$ from a hand-typed $d'=0.90$, yet still cited as verified in both docs. |
| Shreesha–Levin competency masking (`OOD MAE 0.953 -> 0.000`) | Cited in gameplan L43 & verdict L69 | **(c)** | **fails** | **Does not exist in script.** Regime 3 was deleted when v2 of `diegetic_blinding_tradeoff_sim.py` was written; no remaining script reproduces `0.953 -> 0.000`. |
| Inter-lineage hack quarantine `$R_0 = 0$` | Cited in gameplan L41 & verdict L49, L68 | **(c)** | **fails** | **Contradicted by `diegetic_blinding_tradeoff_sim.py` L207–226**, where uncaught rival hacks induce hacks in partners via spurious witnesses at rate `p_spurious = 0.12`, producing `31–43%` hack prevalence. Even forcing `p_spurious = 0.00` leaves `28.5%–35.5%` hack prevalence in `diegetic_modular`. |
| Regime 2 quarantine wins at `p_catch<=0.35` (`0.573` vs `0.468`), loses at `>=0.50` (`0.646` vs `0.735`) | `diegetic_blinding_tradeoff_sim.py` | **(b)** | **holds-with-correction** | Reproduces, but docs mix monolithic (`0.573` vs `0.468`, `+0.105`) at `0.35` with modular (`0.646` vs `0.735`, `-0.089`) at `0.50`. On consistent **modular** comparison (`sens_diegetic.py`), `diegetic` wins ONLY in `p_catch in [0.25, 0.35]` (by `+0.019..+0.023`) and **flips negative** at both `p_catch=0.15` (`-0.001`) and `p_catch>=0.42` (`-0.016..-0.151`). |
| Ambient mixing cannot hide extreme corners (`NP-LLR AUC = 0.991`) | `diegetic_blinding_tradeoff_sim.py` | **(a/b)** | **holds-with-correction** | Reproduces (`0.9908`). Exact probability math for `3×Beta(2,2) + 1×U(0.95,1)`: $P(\text{Beta}(2,2)\ge 0.95)=0.00725 \implies P(\text{none in corner})=0.9713$. Varies from `0.998` (`[0.98,1], m=4`) to `0.706` (`[0.75,1], m=16`). |
| Local Jacobians miss `22.87%` snap-point discrepancy | `sheaf_grounding_poc.py` | **(b)** | **holds-with-correction** | Reproduces (`Delta=0.20595`, `exp(Delta)-1=22.87%`, $dS_g/d\theta = 0$ in saturated region). Piecewise-saturation Jacobian blind spot is real; `22.87%` is specific to the invented `tanh(1.4 u)^2` rival. |
| Timoshenko shared delusion: $H^1=0.15\%$ (`0.0%` Tier-0 power) vs `+62.0%` error; GOF `19.2%`; corner anchor `7.68σ -> 100% REJECT_BOTH` | `sheaf_grounding_poc.py` | **(b)** *(0% power is (a))* | **holds-with-correction** | `0%` Tier-0 power vs common-mode omission is exact logic. `+62.0%` and `7.68σ` are **extreme-corner artifacts** requiring 4 stacked assumptions (shortening FormalGen's stem $3.2\times$ to $L/D=3.125$, unreinforced matrix $G_m$, thin-wall $\kappa_s=0.53$, stiffest corner). At FormalGen's actual $\ell=0.80\text{ m}$ ($L/D=10$), shear error is `2.4%–6.1%` and corner anchor drops to `0.93σ` (`3.0%` reject). See §2. |
| Blackwell Pareto pruning (`108 -> K=3`, `0.000000` gap, `80–350 ms`) | `sheaf_grounding_poc.py` | **(a/b)** | **holds-with-correction** | Exact Blackwell dominance for symmetric binary probes is theorem (a); `max_per_tier=1` compaction (`6 -> 3`) happens to yield `0.000000` gap on Scen 1 (`76 ms` / `301 ms` on our run), but is a heuristic not zero-gap in general. |
| `38×–96×` cheaper than sweeps; `2.1×–4.0×` vs random sequential; `48.12%` endpoint blindness | `sheaf_grounding_poc.py` | **(b)** | **fails (38x-96x is strawman)** | Reproduces (`95.97×, 38.05×, 58.88×`; `2.33×, 4.02×, 2.07×`; `0.4812`). `38×–96×` is proportional to arbitrary grid resolution (`7.9×` for 3 pts, `96×` for 36 pts, `412×` for 165 pts; `sens_bellman.py`). `48.12%` requires an adversarial rival tuned to match at endpoints. |
| Bellman `+20.9%` vs static / `+27.2%` vs greedy KL (`Box-Hill`) | `sheaf_grounding_poc.py` | **(b)** | **fails (unfair baseline)** | Reproduces ONLY in Scen 3 (`alpha=1%, H=8`; Scen 1–2 give `0.00%` vs static, `2.4–2.7%` vs greedy). Median over 27-pt sweep is `8.74%`/`10.49%` (min `0%`). `experiment-selection`'s own benchmark gives only `1.08%` vs greedy. **Fatal fairness flaw:** binarizing Gaussian outputs forfeits $1-2/\pi=36.3\%$ Fisher info; an unbinarized **1-tier continuous SPRT beats binarized Bellman on all 3 scenarios by 1.13×–1.64×** (§4). |
| `1 - 2/pi ≈ 36%` Fisher info loss from 1-bit binarization | Gameplan L150, Verdict L65 | **(a)** | **holds** | Exact asymptotic Pitman efficiency of sign quantization of Gaussian shifts ($1 - 2/\pi = 36.34\%$). |
| `heritable` $K_{100}$ explosion = `4,950` edges | `pijul_simplicial_audit.py` | **(a)** | **holds** | Exact complete-graph identity $\binom{100}{2} = 4,950$. |
| `85.94%` of `{0,1}^12` unreachable; `16` incoherent states in `formal/` under 4B; `6/6` V-Cert attacks caught | `pijul_simplicial_audit.py` | **(b)** | **holds-with-correction** | `576/4096` (`85.94%`) is exact arithmetic for the author's 5-edge `HARD_PRECONDITIONS` dict; varies from `0%` (0 edges) to `62.50%` (3 minimal edges) to `78.91%` (4 edges) to `88.28%` (6 edges) (`sens_tags.py`). `6/6` V-Cert is a self-written mock string test (e.g. substring check for `"axiom "`). |
| Beat FormalGen/BoTorch `1.3×–2.0×`; localize `≥80%` sub-laws in `B=10` calls (`<30%` baselines); `O(M^3–M^4)` chains | Gameplan L79, L143–144; Verdict L96–97 | **(c)** | **undecided (unmeasured)** | Zero scripts or experiments back these numbers; they are aspirational exit-gate targets. Deciding evidence: running the actual coupled-mechanics benchmark against FormalGen and BoTorch. |
| External lit numbers (`FormalGen 59,653 chains`, `16–18°` miss, `Kosmos 42.1%`, `EvalDetectBench 11.25%`) | Gameplan/Verdict prose | **(c)** *(unverified locally)* | **undecided** | Not computed in `scratch/` or `/tmp/fg/formalgen-main` (which has only 2 seeded mechanisms / 8 laws, no CalculiX finite-strain solver). Must be checked against source PDFs before citing as facts. |

---

## 2. First-Principles Timoshenko "Shared Delusion" Audit

**VERDICT:** **holds-with-correction** — the *logical* point (internal consistency $H^1=0$ has 0% power against a common-mode omitted physics term) is exact, but the **`+62.0%` error and `7.68σ` anchor are manufactured extreme-corner artifacts** that do **not** occur on FormalGen's stem geometry.

**EVIDENCE** (`timoshenko_check.py`, `out_timoshenko_check.txt`, `/tmp/fg/formalgen-main/src/formalgen/mechanisms/physics.py` `REF`):
For a cantilever of length $\ell$, bending rigidity $B_g$, cross-sectional area $A = \pi(r_o^2 - r_i^2) = 3.7699\times 10^{-3}\text{ m}^2$, shear modulus $G$, and Timoshenko shear factor $\kappa_s$, tip deflection is $\delta = \frac{P\ell^3}{3B_g} + \frac{P\ell}{\kappa_s G A}$, so the exact Euler–Bernoulli (EB) stiffness overprediction is:
$$\frac{S_{g,\text{EB}}}{S_{g,\text{Timo}}} - 1 = \frac{3 B_g}{\kappa_s G A \ell^2}.$$

FormalGen's `REF` stem has $r_i = 0.020\text{ m}$, $r_o = 0.040\text{ m}$ ($D = 0.080\text{ m}$, $m = r_i/r_o = 0.5$), $\ell = 0.800\text{ m}$ (**$L/D = 10.0$**, a slender beam), $E_m = 1.5\text{ GPa}$, $\nu_m = 0.3$ ($G_m = 0.5769\text{ GPa}$), $Q_{66} = 2.888\text{ GPa}$, $B_D = 6049.2\text{ N}\cdot\text{m}^2$, $B_A = 14884.6\text{ N}\cdot\text{m}^2$.

To produce `+62.0%`, `sheaf_grounding_poc.py` stacked **four** choices:
1. **Shortened span $3.2\times$ below FormalGen**: $\ell = 0.25\text{ m}$ ($L/D = 3.125$, a stubby thick cylinder outside EB's textbook $L/D \gtrsim 10$ regime). Because shear error scales as $\ell^{-2}$, this alone inflates the error by $(0.80/0.25)^2 = 10.24\times$.
2. **Pure matrix shear $G = G_m = 0.5769\text{ GPa}$**, ignoring the fiber-reinforced graded wall ($Q_{66} = 2.888\text{ GPa}$). In a circular tube under transverse shear force, shear flow is circumferential ($\tau_{z\theta}$), governed by the in-wall shear modulus $\bar{Q}_{66}$ (radially graded $G_{\text{eff}} \approx 1.07\text{–}1.24\text{ GPa}$ at state A, $V_o=0.50$; even if transverse interlaminar matrix shear dominates in a thick wall, $G_m$ is the lower bound).
3. **Thin-wall $\kappa_s = 0.530$** ($m \to 1$ limit: $2(1+\nu)/(4+3\nu) = 0.5306$) instead of Cowper's (1966) exact hollow circular section formula for $m = 0.5, \nu = 0.3$: $\kappa_s = 0.6202$ (a 17% overestimate of shear compliance).
4. **Evaluated at maximum-stiffness aligned state A** ($V_o=0.50$ for `+62%`; pushed further to $V_o=0.65, \sigma=0.06$ for the `7.68σ` corner anchor).

| Model Assumptions (State A, $V_o=0.50$) | $\ell=0.25\text{ m}$ ($L/D=3.12$) | $\ell=0.40\text{ m}$ ($L/D=5.00$) | $\ell=0.80\text{ m}$ (**FormalGen**, $L/D=10$) | $L/D$ needed for $+62\%$ |
|---|---:|---:|---:|---:|
| Script (`kappa=0.53`, $G=G_m$) | **62.0%** | 24.2% | **6.1%** | 3.12 |
| Cowper $\kappa=0.620$, $G=G_m$ | 53.0% | 20.7% | 5.2% | 2.89 |
| Cowper $\kappa=0.620$, graded $G_{\text{harm}}$ | 28.5% | 11.1% | 2.8% | 2.12 |
| Cowper $\kappa=0.620$, graded $G_{\text{arith}}$ | 24.7% | 9.7% | **2.4%** | 1.97 |

*Corner anchor sensitivity* ($\theta_A=0.085, V_o=0.65$, analytic 1-probe $\chi^2_1 > 7.879$): at $\ell=0.25, \sigma=0.06 \implies 7.68\sigma$ ($P=1.0000$); at $\ell=0.40, \sigma=0.12 \implies 1.72\sigma$ ($P=0.138$); at **FormalGen's $\ell=0.80, \sigma=0.06 \implies 0.93\sigma$ ($P=0.030$)**, and at $\sigma=0.22 \implies 0.25\sigma$ ($P=0.0053$).

**What this does and does not show about "shared delusion":**
- **Shows:** Any zero-oracle internal consistency check ($H^1 = 0$) has provably 0% power against a physical assumption shared by all models in the plaquette (e.g., EB vs EB `fem_lite` both omitting shear), so external anchors are logically necessary.
- **Does NOT show:** That FormalGen's stem suffers a 62% EB failure (at $L/D=10$, EB error is 2.4–6.1%), nor that a single generic "extremal-corner anchor" reliably catches common-mode errors (if the domain's actual corner is $\ell=0.80\text{ m}$, a single anchor catches only 0.5%–3.0%; the anchor only works when the engineer already knows *which* physical axis breaks the shared assumption and probes well outside the slender domain).

**RECOMMENDED RESOLUTION:** Drop the `+62%` / `7.68σ` headline for FormalGen's stem. State the general structural principle cleanly (zero-oracle $H^1$ is blind to shared omitted physics; external anchors are required and must test boundary regimes where shared idealizations like slenderness break down, e.g., $L/D \le 3\text{–}5$).

---

## 3. Krylov Conditioning & Top-3/5 Legendre Modes Audit

**VERDICT:**
- **Krylov exponential ill-conditioning ($\kappa \sim 10^n$):** **holds-with-correction** (exact math; `2.59e17` at $n=16$ is float64-floor saturated).
- **Top 3–5 Legendre modes ($\kappa \approx 2.3\text{–}6.7$):** **holds-with-correction** (qualitative $O(1)$–$O(10)$ conditioning holds, but exact range is parameter-specific and does not imply local anomaly visibility or cone uniqueness).

**EVIDENCE** (`observe.py`, `krylov_mp.py`, `sens_krylov.py`, `out_sens_krylov.txt`):
1. **`observe.py` vs `tomography_alpha_conditioning.py`:** Running `/Users/will/Developer/obelisk-target/observe.py 4 8` confirms exact modular arithmetic gives `blind over time = 0` for `Cone3D` and `Cone3DExactArea` ($n=4, 8$, all $g \in \{0, 1, 3/7\}$), vs `16`/`64` for `FlatMeridian` and `9`/`49` for `MatchedCylinder`.
2. **Exact high-precision confirmation (`sens_krylov.py`, `mpmath` 60 dps, matching $K=2n+4$):**
   - $n=4$ ($N=20, K=12$): `mp cond = 5.91585e5`, `f64 cond = 5.9159e5` (exact match; note `krylov_mp.py` used $K=N/n+6=11,15$ giving slightly higher `6.97e5`, `1.90e10`).
   - $n=8$ ($N=72, K=20$): `mp cond = 4.32866e9`, `f64 cond = 4.3287e9` (exact match).
   - Across $n=4,6,8,10,12$ (all above float64 floor): $\log_{10}\kappa = 0.961 n + 1.900 \implies \kappa \propto 9.14^n$ (exponential blowup is genuine). At $n=16$, `f64` reports `2.53e17`–`2.59e17` (`sv_N = 1.63e-17`, right at `float64` roundoff floor; extrapolated exact $\approx 1.89\times 10^{17}$).
   - Note: `RuntimeWarning: divide by zero/overflow/invalid in matmul` in `out_tomography_alpha_*.txt` is benign Apple Accelerate BLAS FPU-flag noise (zero NaN/Inf entries; `mpmath` matches `float64` to 5 digits).
3. **Top 3–5 Legendre pairing modes robustness (`sens_krylov.py` Part 3):**
   - `Cone3D, g=0, unif[0.05, 2.0]`, $n \in \{8, 12, 16, 24\}$: `k(top3) = 2.32–3.01`, `k(top5) = 4.79–6.66` (source of `2.3–6.7`).
   - `log[0, 4.0]` grid improves it to `1.25–1.66` (top-3) and `1.72–2.90` (top-5).
   - Perturbations move it to `5.76–10.49` (`g=1`), `7.29–11.83` (`Cone3DExactArea`), `10.55–14.84` (`unif[0.20, 5.0]`), and `22.5` at $n=4$.
   - **Two critical caveats omitted from the gameplan:** (i) Absolute gain is small (`sv1 ~ 0.014–0.025`) and local interior plaquettes (`Elem Ord-1` at $n=16$) put only **`3.2%`** of their energy into the top-3 modes (`out_tomography_alpha_reconstruction.txt` L362–366); (ii) the non-cone `OrderedTable` control has *better* top-5 conditioning (`1.15–1.31`) and `4×` larger `sv1`.

**RECOMMENDED RESOLUTION:** Keep Strict Pole 5A (zero Krylov/`expm` in v4.0; direct 2D cell indexing). Do not over-promise federated top-3/5 Legendre auditing as a local-plaquette detector or a cone-unique win; describe it accurately as $O(1)$–$O(10)$ conditioned macroscopic pairing modes that miss localized interior swaps.

---

## 4. Bellman / `experiment-selection` Baseline Fairness Audit

**VERDICT:** **fails (headline gains are artifacts of a cherry-picked corner, a strawman grid sweep, and an artificial 1-bit binarization handicap)**.

**EVIDENCE** (`sens_bellman.py`, `sens_bellman_fairness.py`, `/Users/will/Developer/experiment-selection/README.md` & `RESULTS.txt`):
1. **Strawman `38×–96×` sweep ratio:** Compares Bellman against running the most expensive tier (`fem3d_precision`, cost `6.0`) at every point of an arbitrary 36-point grid (`217.71`). Varying grid size (`sens_bellman.py` Part C) moves the ratio mechanically from **`7.9×`** (3 pts) to **`96.0×`** (36 pts) to **`412.2×`** (165 pts).
2. **Cherry-picked `+20.9%` vs static / `+27.2%` vs greedy (`Box-Hill`):**
   - Scenarios 1 & 2 ($\alpha=5\%, H=6$): Bellman saves **`0.00%`** vs static and **`2.67%` / `2.44%`** vs best greedy.
   - Only Scenario 3 ($\alpha=1\%, H=8$) yields `20.86%` vs static and `27.16%` vs greedy — because `rig_standard` (`cost=2.6, p0=0.0255`) sits in a narrow concave gap where KL/cost locks `chernoff`/`box-hill` onto `fem3d_precision` (`5.88`), while MI/cost locks onto `benchtop_quick` (`5.08`), so no greedy rule ever picks `rig_standard` (`sens_bellman_fairness.py` Part 1).
   - Across 27 tier-cost/noise perturbations at $\alpha=1\%, H=8$ (`sens_bellman.py` Part B), median savings drop to **`8.74%` vs static** and **`10.49%` vs greedy** (min **`0.00%`** for both).
   - On `experiment-selection`'s **own pre-committed 8-fixture benchmark** (`RESULTS.txt`), Bellman saves only **`1.08%`** over the strongest greedy rule (`3.404` vs `3.441`, or **`0.28%`** with setup) and `17.9%` over fixed allocation (`4.144`).
3. **Unfair 1-bit binarization handicap (`sens_bellman_fairness.py` Part 2):** `sheaf_grounding_poc.py` simulates continuous log-normal stiffness measurements $\ln Y_{\text{obs}} \sim \mathcal{N}(\ln P_{\text{true}}, \sigma_{\text{rel}}^2)$ and discards the continuous residual to a 1-bit sign to fit `experiment-selection`'s Bernoulli `Probe` API (losing $1-2/\pi = 36.3\%$ Fisher info). Comparing against a trivial **single-tier continuous-observation Wald SPRT** on the exact same observations:

| Scenario | 1-Bit Multi-Tier Bellman DP | Best 1-Tier Continuous SPRT | Bellman / Continuous Ratio |
|---|---:|---:|---:|
| Scen 1 ($\alpha=5\%, H=6$) | `2.269` | `1.477` (`benchtop_quick`, err `0.0500`) | **1.54× worse** |
| Scen 2 ($\alpha=5\%, H=6$) | `5.722` | `5.066` (`rig_standard`, err `0.0500`) | **1.13× worse** |
| Scen 3 ($\alpha=1\%, H=8$) | `3.698` | `2.260` (`benchtop_quick`, err `0.0100`) | **1.64× worse** |

**RECOMMENDED RESOLUTION:** Retire the `38×–96×` and `+20.9%/+27.2%` headline claims. For continuous physical observables (FEA/lab stiffness), do **not** route continuous measurements through 1-bit binarized Bernoulli DP in v4.0 — use continuous-LLR sequential testing (SPRT / multi-bin LLR DP) directly, and reserve `experiment-selection`'s exact binary DP strictly for genuinely binary pass/fail tests where Bellman's realistic advantage over greedy is ~1–10%.

---

## 5. FormalGen End-to-End Audit (`/tmp/fg/formalgen-main`)

**VERDICT:** **holds (clean deterministic toy spine, 8/8 tests pass), but far smaller than paper-scale claims and Lean certificates are decoupled `native_decide` constants.**

**EVIDENCE** (ran in isolated `scratch/numbers/venv/`, Python 3.9.6, `pytest 8.4.2`, `numpy`):
- `python scripts/demo.py` → **`PASS`**:
  1. `1_corpus`: 2 hardcoded mechanisms (`sunflower`, `bamboo`; no PDF corpus or LLM extraction).
  2. `2_compose`: registers 5 laws (`p_tr`, `p_gr`, `g_rod`; `g_sec`, `g_S`), `two_mechanism_links: 0`.
  3. `3_discover`: runs 3 hardcoded mutation candidates (`propose_mutations()`): accepts `stem_design` (splices 3 coupling laws `g_fib`, `g_unit`, `g_lam`), rejects 2 negative controls (`stem_uniform_wall`, `stem_free_layers`) because they fail `Bg_A > 1.2*Bg_D` and `|ratio - 2.46| < 0.5`.
  4. `4_verify`: checks domain predicates on 4 hardcoded seed states + reference ratio `BD=6049.2`, `BA=14884.6`, `ratio=2.461` (paper: `6049 -> 14882`, `2.46×`).
  5. `5_test`: `fem_lite` (8-layer radial midpoint quadrature of $B = \int E r^2 dA$, NOT a 2D/3D FEA solver): `BD=6043.7`, `BA=14863.8`, `ratio=2.459` (paper CalculiX: `2.447`).
  6. `6_lean`: skipped by default. Read-only `lean` check under local `v4.36.0` passes both `Category.lean` (38 LOC: `comp`, `rfl` laws, `PreservesDomain`) and `Stem.lean` (62 LOC: 6 fixed integer inequalities at hardcoded `REF` values checked via `native_decide`). Toolchain file pins `v4.12.0`.
  7. `7_ranking`: typed interface filter cuts `156` all-pairs to `18` (`88.5%` reduction).
- `pytest -v /tmp/fg/formalgen-main/tests` → **`8 passed in 0.81s`**.
- **What is NOT in `/tmp/fg/formalgen-main`:** No Timoshenko beam, no CalculiX/FEM solver, no 59,653-chain search, no backward residual propagation, no Python↔Lean AST link, no LLM orchestrator.

**Reusability for an Obelisk v4 toy:**
- **Reuse unmodified:**
  - `formalgen/core/types.py` (`Quantity` with 7-tuple SI dims, `Domain`, `Interface.compatible_with`) — clean, zero-dependency 0-cell port schema.
  - `formalgen/core/morphism.py` (`Law`, `compose_laws`) & `formalgen/core/diagram.py` (`StringDiagram`, `splice`, `replace_law`, `crossover`) — minimal sequential 1-cell composition & substitution primitives.
  - `formalgen/mechanisms/physics.py`, `sunflower.py`, `bamboo.py`, `coupling.py`, `teststage/fem_lite.py` — clean deterministic benchmark fixture laws & constants (`REF`).
  - `lean/FormalGen/FormalGen/Category.lean` — standard `PreservesDomain` / `preserves_comp` definitions (kernel-clean, zero `native_decide`).
- **Do NOT reuse unmodified:**
  - `verify/checker.py` — hardcodes `LightSignal`/`WallRadiiModuli` seed states and `ratio_near_2_46` target checks; not general verification.
  - `mutate/operators.py` & `agents/orchestrator.py` — hardcoded 3-candidate script demo, not a search/repair loop.
  - `lean/FormalGen/FormalGen/Stem.lean` — uses `native_decide` (violates Obelisk's kernel-only axiom discipline) on hardcoded point constants with no Python AST binding.
  - `core/registry.py` — mutable name-keyed dict, not content-addressed or order-independent (replace with CAS).
