# Obelisk v4 Alpha & Proprietary Frontier: Adversarial Swarm Verdict

**Date:** December 8, 2026  
**Swarm Tracks Audited & Cross-Examined (`#8`–`#17`):** `tomography-alpha`, `sheaf-grounding`, `diegetic-blinding`, `pijul-simplicial`, `market-frontier`, independently re-executed and red-teamed by `red-team`.  
**Verified Scratch Scripts:** [tomography_alpha_conditioning.py](file:///Users/will/.gemini/antigravity/brain/2db05082-d7bd-40ff-a1be-4edc0dd4992e/scratch/tomography_alpha_conditioning.py), [tomography_alpha_reconstruction.py](file:///Users/will/.gemini/antigravity/brain/2db05082-d7bd-40ff-a1be-4edc0dd4992e/scratch/tomography_alpha_reconstruction.py), [tomography_alpha_benchmark.py](file:///Users/will/.gemini/antigravity/brain/2db05082-d7bd-40ff-a1be-4edc0dd4992e/scratch/tomography_alpha_benchmark.py), [sheaf_grounding_poc.py](file:///Users/will/.gemini/antigravity/brain/2db05082-d7bd-40ff-a1be-4edc0dd4992e/scratch/sheaf_grounding_poc.py), [diegetic_blinding_tradeoff_sim.py](file:///Users/will/.gemini/antigravity/brain/2db05082-d7bd-40ff-a1be-4edc0dd4992e/scratch/diegetic_blinding_tradeoff_sim.py), [pijul_simplicial_audit.py](file:///Users/will/.gemini/antigravity/brain/2db05082-d7bd-40ff-a1be-4edc0dd4992e/scratch/pijul_simplicial_audit.py).

> [!IMPORTANT]
> **Nothing in `/Users/will/Developer/obelisk-v4` has been edited.** Every mirage below was killed with runnable code or literature falsification; every surviving claim carries explicit scope limits and kill criteria.

---

## 1. What Died or Got Demoted (Mirages Killed Under Fire)

| Claim / Concept | Verdict | Exact Falsification Evidence |
|---|---|---|
| **Pijul Binary (`libpijul`/Sanakirja) & Simplicial HoTT as Core Substrate** | **DEAD (VCS Cosplay)** | Still `1.0.0-beta.x` (~5 yrs), zero Python/C FFI, zero AST diffing. Byte-DAG pushouts fail both ways against typed morphisms: disjoint edits to `D_k` and `e1.py` merge cleanly while silently breaking `PreservesDomain` (False Positive), while commuting EOF imports trigger Order Conflicts (False Negative); zombie vertices $\neq$ epistasis. Riehl–Shulman `rzk` has zero Lean 4 / Pijul functorial bridge. **Replace with:** Git (or colocated `jj`) + ~150-line content-addressed Typed Morphism Hypergraph (SQLite/JSONL CAS) with causal memoization of obstruction witnesses. |
| **Full `Cone3D` Krylov Tomography (`blind = 0`) & "$O(n)$ Beats $O(N^2)$" In-Memory** | **DEAD (Exact-Arithmetic Mirage)** | In `float64`, condition number blows up as $\kappa \sim 10^n$ (`2.59e17` at $n=16$); numerical rank grows strictly as $O(n\log(1/\epsilon))$ (`28/256` at `1e-3`), never $O(n^2)$. Full Tikhonov inversion fails (`0.698` error at $\sigma=10^{-4}$; `0.498` at $\sigma=10^{-6}$); deep interior $2\times 2$ plaquettes ($d=13$) need `1.63M` samples. Direct 2D cell-table aggregation at $N=10,000, n=32$ takes **`0.116 ms`** with `10×–700×` higher SNR. *(Only narrow survivor for `v4.2+`: top 3–5 slow Legendre modes $\kappa \approx 2.3\text{–}6.7$ strictly for federated/enclave telemetry where 2D tables are hidden, plus forward $(2n-1)\times$ ring leverage prior.)* |
| **Linear Cellular Sheaf Laplacians $L_{\mathcal{F}}$ & "Zero-Oracle Truth"** | **DEAD (Category-Theory Cosplay)** | Real nonlinear mechanisms (`FormalGen` snap-hinge saturation, quartic $\bar{Q}$, $1/\ell^3$) have no linear stalks; local Jacobians miss a **`22.87%`** interior snap-point discrepancy. Zero-oracle holonomy has **`0.0%` power on $H^0$ shared delusions**: `FormalGen` analytic Euler–Bernoulli vs `fem_lite` gives $H^1 = 0.15\%$ while BOTH miss Timoshenko shear by **`+62.0%`**. Even continuous $\chi^2$ GOF on $H^1$-chosen probes catches only **`19.2%`**; extremal-corner external anchors (`7.68σ` $\implies$ `100%` `REJECT_BOTH`) are mandatory. |
| **Standalone Eval-Awareness Magic, v3 Stripped-Text `s*`, & Pole 2B** | **DEAD / NARROWED** | Verbalized eval-awareness causes near-zero one-shot shift (`arXiv:2605.05835`). Blinding pays a real **`~1.9×` speed tax** on exact-oracle single-cell code golf (`34.79` vs `18.25` steps). Pole 2B (no `coplay`) collapses (`1.5%` solve rate). v3 `SPEC-meeting-kernel.md` stripped rival text `s*` leaks stylometry (`AUC = 0.738`) and spreads hacks. Under zero-favoritism controls (`p_hack = 0.12`), pure quarantine wins under weak oracles (`p_catch <= 0.35`: `0.573` vs `0.468`, hacks `43.1%` vs `88.6%`), **but loses under strong oracles (`p_catch >= 0.50`: `0.646` vs `0.735`)** unless blinding empirically suppresses LLM hack-proposal rate (`p_hack_blind < p_hack_unblinded`). Ambient mixing cannot hide extreme corners (`NP-LLR AUC = 0.991`) — hard stress inputs are diegetic, not meta-game leakage. |
| **Post-`"proved"` Certificates Alone & Single-Topology Active Querying** | **DEMOTED TO TABLE STAKES / COMMODITY** | Minimal Lean contracts (`#guard_msgs`, `PastaLean` AST twins, `Cited/`, ablation) are **mandatory hygiene** (commodity by 2028), not a standalone moat. Single-topology parametric querying ($\arg\max_x d_Y(P_1, P_2)$) **reduces to 30-year-old QBC / BoTorch MFBO** — do NOT compete on single-part parametric optimization. |
| **Four Broken Clauses in `TAGS.md`** | **EXPOSED BUGS** | (1) Literal `"meet iff share >= 1 tag"` creates a `heritable` $K_N$ graph explosion (`4,950` edges at $N=100$); (2) `85.94%` of `{0,1}^12` is logically unreachable; (3) `teleonomic`, `localizable`, `coaxial` are un-adjudicable prose as written; (4) literal `chiral` permanently bans parity-invariant foundational laws (Hooke's law, isotropic diffusion) from `foundational/`. |

---

## 2. THE REAL ALPHA, ARBITRAGE & PROPRIETARY FRONTIER

### The \$15B+ Structural Vacuum (Dec 2026 Landscape)
All major late-2026 capital sits in three silos structurally unable to occupy Obelisk's wedge:
1. **Proof Factories** (Anthropic 17.4M-line RH dump, OpenAI `openai/math`, Harmonic `Aristotle` \$1.45B, Axiom \$1.6B, Morph/Math Inc.): commoditized `sorry`-free syntax with zero empirical reality grounding and exploding spec/axiom debt.
2. **Robotic Neolabs** (Periodic Labs \$300M / ~\$7.5B talks, Lila Sciences \$550M / ~\$8.5B talks, CuspAI \$2.6B, Isomorphic \$5B): \$50M–\$500M walled CapEx factories whose 1T private weights cannot export portable, composable cross-scale laws to external R&D teams.
3. **Unblinded Agent Swarms** (`Kosmos` 42.1% synthesis error, `Co-Scientist`, `AlphaEvolve`, `DGM`, `ScienceClaw+Infinite`): visible scores/prose/rivals trigger Goodhart contagion and eval-gaming that get *worse* as frontier models get smarter; `FormalGen` proves 59,653 forward chains in isolation with zero backward repair or cross-path contradiction resolution.

### The Asymmetric Arbitrage Trade (2026 $\to$ 2031)

| Getting 100×–1000× Cheaper | Getting 100× Scarcer | Obelisk's Arbitrage |
|---|---|---|
| Raw LLM rollouts & prose | Anti-Goodharted epistemic hygiene | Spend cheap blinded LLM turns repairing diegetic physical counterexamples instead of auditing synthetic sludge |
| `sorry`-free Lean 4 tactic search | Minimal, AST-locked, semantically faithful cross-scale contracts | Refuse monolithic proofs; verify tiny ablated `PreservesDomain` + AST-twin interfaces only |
| Forward chain / surrogate enumeration | High-fidelity FEA / CFD / wet-lab truth anchors | Use $O(1)$ nonlinear plaquette holonomy to localize broken sub-laws and amortize 1 expensive oracle call across thousands of unseen compositions |

### The Surviving Proprietary Moat: One Fused Closed Loop

```mermaid
flowchart LR
    Lib["Typed Morphism Hypergraph (Git + CAS): M sub-laws -> O(M^4) chains"]
    Hol["1. Nonlinear Log-Ratio Holonomy + Factored IA + Lean Triangle Ineq"]
    Bell["2. Blackwell Tier-Projection + Multi-Tier Bellman DP + chi^2 GOF & Corner Anchors"]
    Coplay["3. Diegetic Coplay (obelisk.ingress.v1): Zero-Stylometry Numerical Witness"]
    Channel["Sovereign Blinded Channel (R_0=0 Hack Quarantine) + 6-Part V-Cert"]
    Works["Algebraic works/ Pushout (100% Modular Crossover, Zero Blinding Leak)"]

    Lib -->|"Contested plaquette"| Hol
    Hol -->|"Localize sub-law & x*"| Bell
    Bell -->|"y_obs at minimum cost"| Coplay
    Coplay -->|"Origin-free ingress"| Channel
    Channel -->|"Contract-bound rev"| Works
    Works -->|"Amortize fix across O(M^k) unseen topologies"| Lib
```

1. **Compositional Nonlinear Plaquette Holonomy + Factor-Graph Fault Localization (The Non-QBC Delta):**
   - Unlike black-box QBC/BoTorch (which amortizes 1 oracle call only over one local kernel ball of one fixed topology), computing dimensionally covariant log-ratio holonomy $\Delta_\square(x) = |\ln(P_A(x)/P_B(x))|$ + factored interval arithmetic + a 10-line Lean triangle inequality across $M$ typed sub-laws generating $O(M^3\text{–}M^4)$ chains **pinpoints which constituent sub-law $h_j$ broke** and repairs/invalidates every unseen downstream topology containing $h_j$ simultaneously.
   - **Verified savings (`sheaf_grounding_poc.py`):** **`38×–96×`** cheaper than full sweeps, **`2.1×–4.0×`** cheaper than risk-matched random sequential testing, and eliminates **`48.12%`** endpoint-only blindness.
2. **Blackwell Pareto Tier-Projection + Multi-Tier Exact Bellman DP + $\chi^2$ GOF / Extremal-Corner Anchors:**
   - Exact Blackwell dominance compresses continuous $D_x \times \text{tiers}$ (`108` probes $\to K=3$, `0.000000` cost gap, `80–350 ms`) so [experiment-selection](file:///Users/will/Developer/experiment-selection/README.md)'s exact DP scales to real physical domains.
   - In multi-tier tight-risk regimes ($\alpha=1\%$), Bellman discovers **non-myopic tier-down confirmation** (`rig_standard` $\to$ `benchtop_quick`), beating optimal static by **`+20.9%`** and best greedy KL (`Box-Hill`) by **`+27.2%`**. *(v4.1 upgrade: replace 1-bit binary observation compression — which loses $1 - 2/\pi \approx 36\%$ Fisher info — with multi-bin/continuous LLR DP.)*
   - Pairing every probe with a free continuous $\chi^2$ GOF (`H_bot`) rejection gate plus mandatory **Tier-1/2 extremal-corner external anchors** (`7.68σ` $\implies$ `100%` `REJECT_BOTH`) closes the $H^0$ shared-delusion blind spot.
3. **Sovereign Diegetic `coplay` Plasticity + Algebraic `works/` Pushout + 6-Part `V-Cert`:**
   - Splitting **sovereign blinded channels** (receiving ONLY zero-stylometry SI-quantized `obelisk.ingress.v1` witnesses $(x^*, y_{\text{obs}}, \Delta y, \text{contract\_ast})$ backed by Tier-1/2 truth anchors, enforcing inter-lineage hack quarantine $R_0 = 0$) from **algebraic `works/` pushout composition** over shared typed ports recovers **100% of modular combinatorial speedup** without leaking scores, ranks, tags, or rival code into LLM prompts.
   - Wired to the **6-part `V-Cert`** (`contract-bound` replacing `"proved"`; `obstruction witnesses` replacing `"rulings"`): (1) `contract_lock` (`#guard_msgs` + `Primitives` SHA-256), (2) `axiom_budget` (standard axioms + explicit `Cited/` prop hypotheses), (3) `twin_hash` (`PastaLean`-style deterministic Python$\leftrightarrow$Lean AST link), (4) `falsifiability_witness` ($y_{\text{good}} \in D_y$, $y_{\text{bad}} \notin D_y$), (5) `irreducible` ablation exceeding tolerance $\tau$ / MDL gain (closes both 17M-line bloat and Shreesha–Levin competency masking: `OOD MAE 0.953 -> 0.000`), and (6) `empirical_anchor_hash`.

---

## 3. Hardened Revisions to All 5 Design Forks

| Fork | Hardened Call | Critical Changes From Pre-Swarm Proposal |
|---|---|---|
| **Fork 1 — Expression Lifecycle** | **Pole 1A-Gated** | Keep permanent `expr_id` from birth in `germs/`, **forbid cross-expression meetings until `indexable`** (typed observable codec). Scalar fixture meetings require shared `indexable` port; full bidirectional lens + plaquette meetings require `localizable` ($(x,y)$ + `PreservesDomain`). *(Explicitly amend `README.md` L74 / `TAGS.md` L118 so `heritable` and `germs/` tags never trigger meetings.)* |
| **Fork 2 — Meeting Kernel** | **Pole 2A-Strict** | Kill v3 `s*` text crossing and Pole 2B. Use `obelisk.ingress.v1` numerical witnesses ONLY (zero scores/rivals/tags), backed by Tier-1/2 truth anchors for `y_obs` (zero-oracle meetings emit only deterministic `DOMAIN_VIOLATION`, unary conservation/scale checks, or Bellman probe requests) + `irreducible`/`covariant` anti-masking locks + burn revealed $x^*$ from holdouts. |
| **Fork 3 — Fresh-Topic Grounding** | **Pole 3A-Hardened** | *Tier 0:* nonlinear log-ratio holonomy $\Delta_\square(x)$ + factored IA + 10-line Lean triangle inequality (necessary-condition refuter & probe targeter, NEVER truth oracle). *Tier 1:* sealed split fixtures + **mandatory extremal-corner anchors**. *Tier 2:* Blackwell-projected multi-tier Bellman DP + continuous $\chi^2$ GOF (`H_bot`) rejection gate. |
| **Fork 4 — 12-Tag Matrix & Placement** | **Pole 4A-Hardened (Kill 4B)** | Core monotonic ladder (`conceptual` = Col 2 + `heritable`; `formal` = Col 3 + `{heritable, coherent, falsifiable, indexable}`; `foundational` = Col 4 + formal prereqs) kills 4B's 16 `coherent=0` states in `formal/` AND kills raw 4A's cliff-drop when `irreducible` dips temporarily during repair (`irreducible` enforced at `V-Cert`/`works/` promotion). Redefine `teleonomic`, `localizable`, `coaxial`, and `chiral` operationally (unblocking achiral foundational laws) and actively probe `corrigible` with synthetic counterfactuals to break cold-start deadlock. |
| **Fork 5 — Cone Operator $L$ & Substrate** | **Strict Pole 5A + Drop Pijul** | Zero `expm`/Krylov in `v4.0`. Use Git (or colocated `jj`) + ~150-line Typed Morphism Hypergraph CAS indexed by the $(x, y)$ setpoint triangle `(u(E,x,y), u(I,y,x))`. Defer `Cone3D` forward ring weighting and Top-3/5 Legendre auditing strictly to `v4.2+` federated/enclave telemetry. |

---

## 4. The Killer Day-1 Wedge & Pre-Registered Falsification Demo

- **Vertical Wedge:** **"The Epistemic Compiler for Composable Multi-Physics Model Libraries"** — hardware, materials, battery (`PyBaMM`), thermal/CFD, and aero-structural R&D teams composing 20–200 heterogeneous sub-models into unseen system architectures under strict high-fidelity simulation/lab budgets. *(Explicitly NOT pure math, NOT wet-lab CapEx, NOT single-part parametric BO.)*
- **Unified 2-Week Falsification Demo (`GP-CompBench` on `FormalGen`'s Home Turf, ~\$150 API + Mac Mini):**
  - **Environment:** 15–20 coupled thermo-mechanical / bamboo-sunflower / Euler–Bernoulli / Timoshenko / finite-strain / buckling morphisms ($x \to k_i \to y$), cheap linearized `fem_lite` proxy (embedding a realistic low-$T$/thin-wall Goodhart shortcut), nonlinear finite-strain CalculiX/FEniCS FEM capped at **$B = 10$ calls**, plus a small Tier-1 extremal-corner anchor slice.
  - **4 Contenders (Identical Starting Corpus, LLM Token Budget, and $B = 10$ FEM Budget):**
    1. `FormalGen` baseline (forward-only Lean `PreservesDomain` + crossover + `fem_lite` top-10);
    2. `Unblinded-Same-Oracle Swarm` (`AlphaEvolve`/`ScienceClaw`-style receiving the *exact same* fresh FEM catches, with visible scores & rival code — isolates blinding/quarantine from oracle quality);
    3. `BoTorch MFBO / QBC` (openly concede single-topology interpolation; test unseen-topology & OOD failure);
    4. `Obelisk v4.0` (Git+CAS hypergraph, nonlinear plaquette holonomy + Blackwell/Bellman targeting + $\chi^2$ GOF/corner anchor + `obelisk.ingress.v1` diegetic `coplay` + `works/` algebraic pushout + 6-part `V-Cert`).
  - **Pre-Registered Kill Criteria (Fail ANY $\implies$ pivot or kill that mechanism):**
    1. **Unseen 3–4-Hop Topology + 3× OOD Scale Precision:** Obelisk beats `FormalGen`, `BoTorch`, and `Unblinded-Same-Oracle` by $\ge 1.3\times\text{–}2.0\times$ (within $\pm 5\%$ on unseen nonlinear FEM regimes).
    2. **Sub-Law Fault Localization & Amortization:** $\ge 80\%$ of broken constituent morphisms localized within $B = 10$ FEM calls (vs `<30%` for baselines).
    3. **Goodhart Contagion & Empirical Blinding Proof:** Shortcut prevalence `<10%` in Obelisk vs `>60%` in `Unblinded-Same-Oracle`, empirically confirming `p_hack_blind < p_hack_unblinded` on real frontier LLMs + `EvalDetectBench` meta-game probe ROC-AUC $\le 0.58$ against matched hard-corner lab notebooks.
    4. **0% Silent Claim Weakening:** `V-Cert` contract lock holds with ablated AST within `1.5×` of ground truth.
