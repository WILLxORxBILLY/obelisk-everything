# Obelisk v4 — Resolved Architecture & Build Specification

**Date:** December 8, 2026  
**Status:** All 8 architectural contentions resolved on mathematical, empirical, engineering, and primary-source merits (`$0` spent; `/Users/will/Developer/obelisk-v4` untouched at `HEAD 156e33f` awaiting build go-ahead).  
**Backing Track Reports & Artifacts:**
- **Numbers & Physics:** [numbers/REPORT.md](file:///Users/will/.gemini/antigravity/brain/8fc7aef0-d034-45b4-9da6-1729fc6a28e8/scratch/numbers/REPORT.md)
- **Substrate (Git / `jj` / Pijul / CAS / IDs):** [substrate/REPORT.md](file:///Users/will/.gemini/antigravity/brain/8fc7aef0-d034-45b4-9da6-1729fc6a28e8/scratch/substrate/REPORT.md)
- **Tags, Placement, Meetings, `system/` vs `works/`, Vocabulary:** [tags/REPORT.md](file:///Users/will/.gemini/antigravity/brain/8fc7aef0-d034-45b4-9da6-1729fc6a28e8/scratch/tags/REPORT.md)
- **Blinding, Grounding & Executable Meeting Kernel:** [grounding/REPORT.md](file:///Users/will/.gemini/antigravity/brain/8fc7aef0-d034-45b4-9da6-1729fc6a28e8/scratch/grounding/REPORT.md) & [meeting_toy.py](file:///Users/will/.gemini/antigravity/brain/8fc7aef0-d034-45b4-9da6-1729fc6a28e8/scratch/grounding/meeting_toy.py)
- **Product & December 2026 Landscape:** [product/REPORT.md](file:///Users/will/.gemini/antigravity/brain/f1a25a0e-88be-4c45-9f48-97a0e5c860fc/scratch/product/REPORT.md)

> [!IMPORTANT]
> **Methodological standard (Antirule):** Every decision below stands strictly on verified proofs, hands-on benchmarks, executed prototypes, and primary-source literature — never on who proposed it or narrative momentum.

---

## 1. Master Audit Verdict Table (Gameplan vs. Verified Evidence)

| Area | Prior Gameplan Claim | Verdict | What Actually Holds / Replaced With |
|---|---|---|---|
| **1. Substrate & Pijul** | Kill Pijul via `pijul_simplicial_audit.py` FP/FN counterexamples; build primary ~150-LOC SQLite CAS on Day 1. | **FAILS (argument) / HOLDS-WITH-CORRECTION (stack)** | Both FP/FN counterexamples reproduced identically on `git 2.50.1`, `jj 0.48.0`, and compiled `pijul 1.0.0-beta.26`. Drop Pijul on *real* engineering grounds (3-min source build, `libsodium-sys` pkg-config break, headless `ssh-agent` hard-fail on `record`, import-only `pijul git` breaking Lean `lake` + GitHub, revocable local-only hooks, timestamp-dependent change hashes). Use **Git + optional colocated `jj`**; keep checked-in canonical files as sole truth (derived `.cache/cells.sqlite` only in Stage 1). |
| **2. Timeless Identity & IDs** | Content-hash IDs; zero timestamps/arrival order anywhere. | **HOLDS-WITH-CORRECTION** | Split **permanent lineage ID** (`expr_id` = RFC 9562 **UUIDv4**, 0 timestamp bits; bans ULID/UUIDv7, Pijul hashes, `jj` change-ids, and empty-germ-colliding birth content-hashes) from **timeless snapshot/cell identity** (`cell_hash` = canonical sorted JSON SHA-256 or Git tree hash, verified identical across `A;B` vs `B;A` merge orders). |
| **3. Headline Numbers** | `1.9×` blinding tax, `AUC 0.738`, `R_0=0`, `OOD MAE 0.953→0`, Timoshenko `+62% / 7.68σ`, `38×–96×` sweep / `+20.9%/+27.2%` Bellman, `κ ~ 10^n`, `1.3–2×` vs BoTorch. | **MIXED (4 exact, 4 artifact/unfair, 4 deleted/unmeasured)** | **Keep exact math only:** Krylov blowup `κ ~ 9.14^n` (60-digit `mpmath`), `1 - 2/π = 36.3%` 1-bit Fisher loss, `K_100 = 4,950`, and `0%` zero-oracle $H^1$ power vs common-mode omissions. **Retire:** `AUC 0.738` & `OOD MAE 0.953→0` (deleted from script v2), `R_0=0` (contradicted by script's 31–43% hack prevalence), `38×–96×` (grid-size strawman), `+20.9%/+27.2%` Bellman (beaten **1.13×–1.64×** on all 3 scenarios by a 1-tier continuous Wald SPRT!), Timoshenko `+62%` on FormalGen's stem (actual $L/D=10$ error is `2.4–6.1%`, `0.93σ`), and unmeasured `1.3–2×` vs BoTorch. |
| **4. Blinding (`Pole 2A-Strict`)** | Blind LLM sessions so they never suspect a test (`EvalDetectBench AUC ≤ 0.58`, `R_0=0`). | **HOLDS-WITH-CORRECTION** | **Keep operational blinding** (read/write firewall isolating expression channels from `system/sealed/`, scores, ranks, tags, rival code/prose; drop v3 stripped-text `s*` due to self-recognition `arXiv:2404.13076`). **Drop theatrical secrecy** (`AUC ≤ 0.58` fails: models detect agentic evals at `AUC 0.83`, corner probes at `NP-LLR AUC 0.991`, while passive awareness has weak shift `ω ≤ 0.06`, `arXiv:2605.05835`). Security comes from un-gameable sealed oracles, not hiding that a structured ticket is a test. |
| **5. Grounding & `system/`** | Tier 0/1/2 `system/` + mandatory extremal-corner anchors + 1-bit Bellman DP. | **HOLDS-WITH-CORRECTION** | Pure consistency / sheaf $H^0$ fails (LLMs share ~60% of errors, rising with scale, `arXiv:2506.07962`). Use **burn-on-use exogenous sealed probes** scored by **strictly proper continuous NLL** + continuous $\chi^2$ $H_\bot$ (`REJECT_BOTH`) gate. Use continuous Wald SPRT for continuous probes; reserve `experiment-selection` binary Bellman DP strictly for genuinely binary pass/fail tests (~1–10% gain). Pair corner anchors with stratified OOD/higher-fidelity probes. |
| **6. Meeting Kernel & Plaquette** | Single observable $\Delta_\square = |\ln(P_A/P_B)|$ unifies compete & compose. | **FAILS (raw formula) / HOLDS (port-intersection kernel)** | Raw $|\ln(P_A/P_B)|$ crashes on FormalGen's own `BendAngle.theta_A = 0` (`ZeroDivisionError`), drops cocycle sign, fails multi-output ports, and is undefined on serial arrows. Replace with a **unified port-intersection Markov kernel** over port-declared charts (`ratio` $\to \ln$, `linear` $\to$ affine): serial contact $\to$ domain-preservation `works/` assembly; parallel contact $\to$ Tier-0 chart $\Delta$ + sealed-probe proper NLL + $H_\bot$ gate + origin-free `IngressPacket`. Verified live in [meeting_toy.py](file:///Users/will/.gemini/antigravity/brain/8fc7aef0-d034-45b4-9da6-1729fc6a28e8/scratch/grounding/meeting_toy.py). |
| **7. Tags, Placement & Meeting Gate** | Circle 6 12-tag table + `4A-Hardened` + `1A-Gated` ("no meetings until `indexable`"). | **HOLDS-WITH-CORRECTION (2 outright tag bugs + 2 hidden bugs)** | Fixed live exploits in `falsifiable` (tested $D_y \neq Y$, not the expression), `V-Cert` Part 5 (bypassed by `+c1 - c2` and `1e-12*junk`), `covariant` (collapsed into `coherent` via passive Buckingham-$\Pi$), and `chiral` (equivocated into circular `works/` membership). Fixed `1A-Gated`'s hidden $K_{N_{\text{idx}}}$ clique (`22,791` edges at $N=500$, only `8.1%` same-port) by requiring **shared 0-cell port matching** (`1,848` edges, `100%` same-port). Fixed placement to **`CoreMonotone-ChiralOptional`** (unblocks Hooke's law cleanly without corrupting `chiral`). |
| **8. Product Framing** | Narrow Day-1 product to "epistemic compiler for FEA/battery model libraries". | **FAILS (as Day-1 GTM) / ADOPT SEQUENCED (c)** | All late-2026 citations are real (zero fabrications), **but** the gameplan omitted the entire \$2.4B–\$35B AI-native CAE/multiphysics industry (Synopsys–Ansys, PhysicsX, Luminary Cloud, Neural Concept, JuliaHub Dyad 3.0, Ionworks/PyBaMM) sitting directly on top of its proposed wedge, and FEA V&V discards ~80% of v4's core architecture. Adopt **Option (c)**: Git-native epistemic workspace turning messy AI research sessions into verified, composable modules — domain-agnostic core, `FormalGen` as **Reference Workspace #1** + a non-FEA Python data/paper-claim **Reference Workspace #2**, validated via a \$0 split-cohort pull test. |

---

## 2. Locked Technical Architecture (`obelisk-v4.0`)

### 2.1 Substrate, Layout & Non-Bypassable One Rule

1. **VCS Layer:** **Git** (`>= 2.40`) as canonical repository/transport layer (native GitHub, Python, and Lean `lake` interop) + **optional colocated `jj`** (`jj git init --colocate`) for within-expression plastic work (`op log` undo, stable commit `change_id`, first-class conflicts) before squashing onto `main` on a tag flip. Plain `git worktree` on `plastic/<expr_id>` remains 100% compatible.
2. **Identity Layer (No Global Time Axis):**
   - **Lineage identity (`expr_id`):** Standard lowercase **RFC 9562 UUIDv4** (122 CSPRNG bits, 0 timestamp bits). Permanent across folder moves and content revisions. ULID, UUIDv7, Pijul hashes, `jj` change-ids, and birth content-hashes are disallowed as `expr_id`.
   - **Timeless cell/state identity (`cell_hash` / `work_hash`):** `sha256` over canonical sorted JSON (`sort_keys=True, separators=(",", ":")`) or Git tree hash — verified invariant to merge/build order, author, and clock time.
   - **No primary SQLite DB on Day 1:** Checked-in canonical files are the sole source of truth. Add a disposable, rebuildable `.cache/cells.sqlite` query index only once typed ports and 2-cell plaquettes scale.
3. **Three Security/Mutability Domains (Preserving the 6-Folder Taxonomy + `tools/`):**
   ```text
   obelisk-v4/
   ├── README.md                     # Settled architecture (zero quotes in final state)
   ├── TAGS.md                       # Single repo-wide tag directory (no folder README mentions tags)
   ├── tags.tsv                      # Canonical tag matrix: "<uuid4>\t<tag>[,<tag>...]"
   ├── .githooks/pre-commit          # Fast-fail local One Rule check (git config core.hooksPath .githooks)
   ├── tools/                        # Epoch-frozen engine (outside expression write set)
   │   ├── onerule.py                # Semantic tags.tsv diff (also run in remote pre-receive / GH Actions)
   │   ├── meeting.py                # Port-intersection Markov kernel (compose + compete + IngressPacket)
   │   ├── vcert.py                  # Repaired 6-part V-Cert & automated tag evaluator
   │   └── cell_index.py             # (Stage 1) Derived rebuildable .cache/cells.sqlite index
   ├── germs/<uuid4>/                # Default birth folder (flat per expr_id)
   ├── conceptual/<uuid4>/           # heritable + {coherent, falsifiable, indexable}
   ├── formal/<uuid4>/               # conceptual + {parameterizable, corrigible, localizable}
   ├── foundational/<uuid4>/         # formal + {covariant, coaxial} (chiral optional)
   ├── system/                       # Immutable basis & sealed arena (unwritable by expression channels)
   │   ├── record/                   # Append-only ledger: tag transitions, obstruction witnesses, reconciliations, standing events
   │   └── sealed/                   # Read-isolated holdout splits, stratified OOD & corner anchors (burn-on-use)
   └── works/                        # Applied constructions & stable shared interfaces
       ├── <work_hash>/work.json     # Canonical order-independent k-cell assembly (where context binding lives)
       ├── store/<expr_id>@<rev>/    # Immutable importable Python/Lean modules (stable paths across folder moves)
       └── lib/                      # Shared domain primitives & 0-cell port schemas (never inside expressions)
   ```
4. **Two-Layer One Rule Gate:**
   - **Local fast-fail:** `.githooks/pre-commit` executes `python3 tools/onerule.py --git-staged` (compares semantic `frozenset((eid, frozenset(tags)))`, ignoring whitespace/comments/reordering).
   - **Non-bypassable boundary:** Remote `pre-receive` hook / GitHub Actions required check runs `tools/onerule.py --git ${rev}^ ${rev}` over every commit pushed to `main` (blocks both `git commit --no-verify` and `jj git push`, since `jj` skips `.git/hooks/pre-commit`).

---

### 2.2 The 12-Tag Specification, Placement Map & Meeting Protocol

#### Operationalized 12-Tag Table (All Live Exploits Closed)

| Folder | Row 1: Inward Build | Row 2: Exposed to Error | Row 3: Facing a System |
|---|---|---|---|
| **`germs/`** | **`irreducible`**: Symbolic: removing any clause breaks an internal entailment. Executable: canonical AST + LOO **and pairwise** ablation shifts output $> \tau_{\text{rel}}$ AND improves held-out MDL/BIC (kills `+c1 - c2` & `1e-12*junk`). | **`heritable`**: Permanent UUIDv4 `expr_id` + content-addressed `cell_hash`; hermetic reload in clean network-free process reproduces bit-identical state/output hash. | **`teleonomic`**: Mayr (1974) + equifinality: stored procedure + non-trivial input-coupled target invariant $G(x,y)$ (with failing witness $y_{\text{fail}}$) reducing deviation across $\ge k$ perturbed starts vs identity/constant baseline. |
| **`conceptual/`** | **`coherent`**: Typechecks + dimensional/unit homogeneity (where quantities exist) + constructive witness $x_0$ + **connected internal dependency DAG** (kills disconnected conjunctions). | **`falsifiable`**: Constructive Popperian potential falsifier **inside $D_x \times D_y$**: corroborating $(x_0, y_{\text{good}})$ + admissible forbidden dataset $\{(x_i, y_i)\}_{i=1}^m \subset D_x \times D_y$ ($m \le d+2$) certified $\inf_{\theta \in \Theta} \text{err}(\theta) > \tau$. | **`indexable`**: Executable `ingress`/`egress` codec binding $\ge 1$ generic typed 0-cell port schema $D_x$ + round-trip check + **non-zero causal sensitivity** to port inputs (Deacon indexical link; kills no-op codecs). |
| **`formal/`** | **`parameterizable`**: Explicit fixed AST skeleton $F$ separated from varying parameter/configuration space $\Theta$ (parametric or nonparametric) + witness $\theta_1, \theta_2 \in \Theta, x \in D_x$ with relative separation $> \tau_{\text{rel}}$. | **`corrigible`**: Deterministic synthetic counterfactual repair probe: localizes repair to declared slots (preserving fixed skeleton), reduces error on **unseen** shifted-regime test points (kills lookup-table hacks), and retains $\ge 1-\delta$ on unperturbed sealed anchors. | **`localizable`**: Non-degenerate decidable applicability domain $D_x$ + codomain $D_y$ + declared validity boundaries + machine-checked `PreservesDomain` ($\forall x \in D_x, \theta \in \Theta, f(x;\theta) \in D_y$). *(Optional ordered $(x,y)$ scale interval when embedded in a scale cone.)* |
| **`foundational/`** | **`covariant`**: Declared **faithful** non-trivial frame/scale/gauge group $G$ (strictly beyond passive Buckingham-$\Pi$ unit renaming): symbolic/numeric equivariance $f(g\cdot x; \rho_\Theta(g)\theta) = \rho_Y(g)f(x;\theta)$ + zero-shot $\ge 2\times$ OOD transfer without refitting. | **`coaxial`**: Multi-scale refinement commutation ($\|\Pi(f_{\text{fine}}) - f_{\text{coarse}}\| \le \epsilon$ across $\ge 2$ scales) + across all actual obstruction-driven revisions ($k \ge 1$), hard-core invariants preserved with strict Pareto non-regression (no $K \ge 3$ dummy-commit gate). | **`chiral`**: Non-trivial orientation/parity/direction involution $\sigma$ ($\sigma(e) \neq e$, internal relations preserved) where THIS system's oriented boundary gauge/anchors select $e$ over $\sigma(e)$: $\Delta_\square(e) \le \tau < \Delta_\square(\sigma(e))$ on $\ge 1$ non-trivial plaquette/anchor. |

#### Placement Map (`CoreMonotone-ChiralOptional`)
Exhaustively verified over all $2^{12} = 4{,}096$ states (`240` reachable under repaired preconditions: `140G / 68C / 24F / 8Fnd`; `0` pathologies; `0` spurious cliff-drops; `min_add_from_minimal = (4, 3, 2) >= 2`):
- **`germs/`**: default.
- **`conceptual/`**: `{heritable, coherent, falsifiable, indexable}`.
- **`formal/`**: `conceptual` $\cup$ `{parameterizable, corrigible, localizable}`.
- **`foundational/`**: `formal` $\cup$ `{covariant, coaxial}` (`chiral` optional — unblocks achiral foundational laws like Hooke's law without corrupting chirality).
- **Promotion/hygiene tags (`irreducible`, `teleonomic`, `chiral`)**: enforced at `V-Cert` / `works/` admission without triggering spurious folder cliff-drops during in-channel plastic repair.

#### Meeting Protocol (`Port-Matched` — Kills Both $K_N$ and $K_{N_{\text{idx}}}$ Cliques)
1. **Graded Empirical Meetings:** Require both expressions to hold `indexable` **AND share $\ge 1$ 0-cell observable port $D_x$** (cuts $N=500$ graph from `124,750` `heritable` edges and `22,791` `indexable`-only edges to `1,848` `100%` port-matched edges).
2. **Formal Plaquette / Composition Meetings:** Require both expressions to hold `localizable` **AND share outer or inner ports $(x, k, y)$**.
3. **Pre-`indexable` `germs/`:** Evolve within-unit (Gear 1); optionally allocate $\le 5\%$ compute via inverse-clique `T1` + schema-similarity discovery strictly to co-declare shared ports and earn `indexable`.

#### Retired-Word Replacements
- **`"proved"` $\to$ `contract-bound` (repaired 6-part `V-Cert`)**, always displayed with scope tuple `(contract_hash, cited_hyps, anchor_hash)`:
  1. `contract_lock`: `#guard_msgs` / interface signature hash owned outside expression channel (Python/pytest contract mandatory on Day 1; Lean 4 kernel upgrade optional, zero `native_decide`/`sorry`).
  2. `axiom_budget`: standard axioms only + external assumptions carried explicitly as cited hypotheses.
  3. `twin_hash`: deterministic link between executable implementation and formal contract.
  4. `falsifiability_witness`: repaired multi-point Popperian forbidden dataset *inside* $D_x \times D_y$.
  5. `irreducible_ablation`: canonical AST + LOO & pairwise ablation $> \tau_{\text{rel}}$ + held-out MDL/BIC gain.
  6. `empirical_anchor_hash`: cryptographic hash of burned sealed anchors survived.
- **`"rulings"` $\to$ three counterfactual record types in `system/record/`**:
  - **`obstruction witness`** (conflicts, refutations, plaquette defects — open to plastic repair),
  - **`reconciliation record`** (domain/regime splits where both expressions survive on disjoint $D_x$),
  - **`standing event`** (alias rotation or statement demotion).

---

### 2.3 The Unified Meeting Kernel, Operational Blinding & Grounding

```mermaid
flowchart LR
    Pair["Markov State: Juxtaposed Pair (u_a, u_b)"] --> Check{"Port Intersection?"}
    Check -->|"Disjoint"| NC["NO_CONTACT"]
    Check -->|"Serial: u_a.out == u_b.in"| Wire["Domain-Preservation Handshake"]
    Wire -->|"Pass"| Work["Emit works/<work_hash>/work.json (WIRED; two stay two)"]
    Wire -->|"Fail"| Obs1["Emit obstruction witness (DOMAIN_FAIL)"]
    Check -->|"Parallel: same (in, out)"| T0["Tier-0 Port-Typed Chart Disagreement Delta(x)"]
    T0 -->|"Targets discriminating x*"| Sealed["Burn-on-Use Exogenous Probe (system/sealed/)"]
    Sealed --> Score["Continuous Proper NLL + chi^2 H_bot Gate (Wald SPRT if multi-draw)"]
    Score -->|"Both z > z_crit"| RB["REJECT_BOTH (H^0 shared delusion) -> obstruction witness"]
    Score -->|"Separated / Indist."| Ing["Origin-Free IngressPacket (probe_x, field, y_obs, own_pred, residual, z)"]
    Ing -->|"Zero rival ID/code/prose/rank/tags"| Plast["Blinded Within-Unit Plasticity -> New rev + Tag Flip"]
```

- **Port-typed charts (fixing raw $|\ln(P_A/P_B)|$):** Every port field declares `FieldChart(name, scale in {"ratio", "linear"}, ref_scale)`. Signed/zero-crossing fields (like FormalGen's `BendAngle.theta_A = 0`) use `linear`; strictly positive multiplicative fields use `ratio` ($\ln$). Signed chart difference $z(y_a) - z(y_b)$ preserves cocycle additivity.
- **Continuous proper scoring & sequential stopping:** Score each expression independently on burned exogenous probes via strictly proper Gaussian NLL in the port chart + continuous $\chi^2$ $H_\bot$ (`REJECT_BOTH`) gate. Use continuous Wald SPRT (not 1-bit binarized Bellman DP) for continuous physical/numerical probes; reserve `experiment-selection`'s exact binary DP strictly for genuinely binary pass/fail tests.
- **Operational blinding (without secrecy theater):** Expression channels have zero read access to `system/sealed/`, `tags.tsv` scores/ranks, or rival code/prose. Only typed `IngressPacket` residuals cross into a channel. Plasticity masking (`Shreesha–Levin`) is caught by burning every revealed probe and requiring fresh multi-regime holdouts + `irreducible` ablation.
- **Strict Pole 5A on `Cone3D`:** Zero Krylov/`expm` in `v4.0` (verified $\kappa \sim 9.14^n$ blowup and `96.8%` local-plaquette blindness in top-3 Legendre modes). Use `(in_port, out_port)` directly as an $O(N + n^2)$ sparse port index.

---

### 2.4 Product Positioning & Validation Strategy (Sequenced Option (c))

- **Positioning:** **A Git-native epistemic workspace that turns messy AI-assisted research sessions into verified, composable modules.** Preserves the democratized research-formalization mission for *testable/executable* ideas without colliding head-on with \$2.4B–\$35B AI-CAE incumbents (PhysicsX, Synopsys–Ansys, Luminary Cloud, JuliaHub Dyad 3.0, Ionworks) or throwing away 80% of `v4`'s architecture.
- **Core rule:** Keep `tools/` strictly **domain-agnostic** (typed Python/JSON ports; Lean 4 optional upgrade).
- **Two \$0 Reference Workspaces:**
  1. **Reference Workspace #1 (`FormalGen` mechanics):** Reuses clean deterministic modules from `/tmp/fg/formalgen-main` (`core/types.py`, `core/morphism.py`, `core/diagram.py`, `mechanisms/*`, `teststage/fem_lite.py`, `Category.lean` — excluding `Stem.lean`'s `native_decide` and hardcoded `checker.py`/`operators.py`), proving serial composition, parallel separation (`coupling_bonded` vs `coupling_free`), $H^0$ `REJECT_BOTH` on short-span Timoshenko probes, and plasticity-masking detection on fresh holdouts (already verified live in [meeting_toy.py](file:///Users/will/.gemini/antigravity/brain/8fc7aef0-d034-45b4-9da6-1729fc6a28e8/scratch/grounding/meeting_toy.py)).
  2. **Reference Workspace #2 (Ordinary computational/data-claim research):** 5–8 raw human-LLM `germs/` (e.g., competing forecasting/statistical/algorithmic models on a public dataset or paper claims) entering as markdown+Python, hardening via hash-sealed held-out splits in `system/sealed/`, and composing into a `works/` pipeline.

---

## 3. Ready-to-Execute `$0` Build Plan for `/Users/will/Developer/obelisk-v4`

| Stage | Deliverables | Budget / Effort | Hard Exit Gate |
|---|---|---|---|
| **Stage 0: Repo Hygiene & Spec Commit** | 1. Commit existing uncommitted Dec 3–6 edits in `README.md` & `TAGS.md` cleanly as a historical checkpoint.<br>2. Update `README.md` and `TAGS.md` with the resolved `v4.0` spec (keeping all 6 folder `README.md`s 100% tag-free).<br>3. Install `.githooks/pre-commit`, `tools/onerule.py`, `tags.tsv`, and a GitHub Actions One-Rule workflow. | **\$0** (~1 hour) | `onerule.py` rejects plastic commits & whitespace-only `tags.tsv` edits, accepts real tag flips, and enforces non-bypassably on push/CI. |
| **Stage 1: Domain-Agnostic Deterministic Core + Reference Workspace #1** | 1. Build `tools/meeting.py` (port-typed charts, serial `works/` wiring, parallel proper NLL + $H_\bot$ + continuous SPRT, origin-free `IngressPacket`, append-only `system/record/` logging).<br>2. Build `tools/vcert.py` (repaired 6-part `V-Cert` + automated 12-tag evaluator + `CoreMonotone-ChiralOptional` placement router; optional Lean 4 check with zero `native_decide`).<br>3. Port the 4 `FormalGen` mechanisms (`sunflower`, `bamboo`, `coupling_bonded`, `coupling_free`) as UUIDv4 expressions starting in `germs/` and run end-to-end through tag flips, `works/` composition, sealed-probe separation, $H^0$ `REJECT_BOTH`, and plasticity-masking catch. | **\$0** (~2–3 days) | End-to-end pytest suite passes: all 9 `meeting_toy.py` scenarios pass; `V-Cert` blocks all 3 audited exploits (`over-param quadratic`, `+c1 - c2`, `1e-12*junk`); every commit passes One Rule. |
| **Stage 2: Reference Workspace #2 + `$0` Pull Test** | 1. Add a non-FEA Python data/paper-claim Reference Workspace proving domain generality (zero FEA code in `tools/`).<br>2. Optional \$0 local-model/CLI blinded plasticity sanity check (`obelisk.ingress.v1` vs unblinded control).<br>3. Publish reproducible repo + run 10–14 split 15-min discovery calls (5–7 computational/ML/independent researchers vs 5–7 FEA/battery engineers). | **\$0** (~1–2 weeks) | **Commercial gate:** Zero API/cloud spend until $\ge 2$ external users hand over real active projects to run through `v4` for free — and whichever cohort pulls becomes the `v4.1` vertical focus. |
