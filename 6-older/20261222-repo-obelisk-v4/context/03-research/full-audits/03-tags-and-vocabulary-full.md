> **Archival Note:** Full unabridged empirical/literature audit from the December 8, 2026 pre-rip-up research pass. Retired/stylized toy figures (`85.94%`, `NP-LLR AUC 0.991`, `1.9×`, `+62.0%` stem headline, `38×–96×`, `+20.9%/+27.2%`, `AUC 0.738`, `R_0=0`, `OOD MAE 0.953→0`), `reconciliation record` terminology, and pre-rip-up Dec 8 recommendations (`Git+jj`, `tags.tsv`, `One-Rule` hooks, `V-Cert`, `Option (c)` FEA/non-FEA dual track) are superseded or scoped by [`../../04-ledger/status-and-open-horizon.md`](../../04-ledger/status-and-open-horizon.md) Columns B & D.

# Tags, Rules, `system/` vs `works/`, and Vocabulary Audit (`obelisk-v4`)

**Track:** TAGS AND RULES (contention point 3 + `system/`/`works/` and `"proved"`/`"rulings"` from contention point 7)
**Audit scripts (re-runnable, stdlib Python, `$0`):**
- `tag_space_audit.py`
- `meeting_gate_sim.py`
- `vcert_and_proposed_audit.py`

**Sources audited:** `/Users/will/Developer/obelisk-v4/{README.md,TAGS.md,*/README.md}`, `<session-scratch>`, `/Users/will/Developer/obelisk-v3/research_notes/expression-architecture/{system-works-fork/SYNTHESIS.md,system.md,works.md,referee.md,probes.md,tags-cross-relation/SYNTHESIS.md,tags-cross-relation/INDEPENDENCE-66.md,tags-cross-relation/X3-independence-check.md,game-simulations/C3-tag-graph.md,game-simulations/G4-tags-and-signals.md}`.

---

## Executive Summary of Verdicts

| Topic / Claim | Verdict | One-Line Finding |
|---|---|---|
| **1. Circle 6 12-tag operationalizations** | **holds-with-correction** (2 fail outright: `falsifiable`, `chiral`) | Good core move to computable checks, but `falsifiable` tests $D_y$ instead of the expression, `chiral` equivocates into "`works/` membership", `covariant` collapses into `coherent` if Buckingham-$\Pi$ alone suffices, and `irreducible`/`corrigible`/`coaxial` are trivially gameable as written. |
| **1a. Strict `chiral` bans Hooke's law** | **holds** | Under Kelvin (1904) and `TAGS.md` L97–98, parity-invariant laws (Hooke's law, isotropic diffusion) have no distinct mirror form. |
| **1b. Gameplan's `chiral` fix is coherent** | **fails** | Redefining `chiral` as `"gauge-selected in THIS system's works/ (zero Δ_□, non-invertible/directional or mirror-broken)"` erases chirality into circular `works/` membership. Fix: keep `chiral` honest and require `{covariant, coaxial}` (2-of-3) for `foundational/`. |
| **2. Placement: `4A-Hardened` vs `4B` vs pure-orthogonal** | **holds-with-correction** | `4A-Hardened` kills `4B`'s incoherent/unfalsifiable pathologies and `4A-Raw`'s spurious `irreducible`/`teleonomic` cliff-drops, **but** (i) the gameplan's `85.94%` unreachable figure is an artifact of 5 hand-coded preconditions (`CIRCLE6_IMPLIED` gives `91.60%`), (ii) `pijul_simplicial_audit.py`'s `4C` code omitted `indexable` (32 pathologies if preconditions aren't enforced), and (iii) `CoreMonotone-ChiralOptional` is strictly superior because it unblocks achiral foundational laws while satisfying `TAGS.md` L131 ("2–3 tags per folder"). |
| **3. Meeting gate: `heritable` $K_N$ explosion is real** | **holds** | Every persisted expression holds `heritable` $\implies$ literal `share >= 1` creates exact $K_N$ (density `1.0000`, `4,950` pairs at $N=100$; `80.9%–96.9%` germ-involved noise under uniform sampling). |
| **3a. Gameplan `1A-Gated` ("no meetings until `indexable`")** | **holds-with-correction** | Pure 12-bit gating on `indexable` **still produces a clique** $K_{N_{\text{idx}}}$ (`22,791` edges at $N=500$, only `8.1%` port-matched). The sparsity actually comes from **shared 0-cell port matching** (`1,848` edges, `100%` port-matched), which must be stated explicitly alongside inverse-clique (`T1`) scheduling for pre-`indexable` germs. |
| **4. `system/` vs `works/` + runner/shared code** | **holds-with-correction** | Split cleanly by security/mutability boundary into three roles: `system/` (append-only record + sealed holdouts, unwritable by expression channels), `works/` (applied pinned constructions + Nix-style `current` aliases + stable domain libs), and `runner/` (or `system/harness/` if 6-folder strict) for epoch-frozen evaluator/CAS code. Context binding ("colorization") happens at `works/` assembly via a recorded join. |
| **5. `"proved"` $\to$ `contract-bound`/`V-Cert`; `"rulings"` $\to$ `obstruction witnesses`** | **holds-with-correction** | Both replacements are superior to alternatives on merits, **but** live testing against `pijul_simplicial_audit.py`'s `verify_vcert` demonstrates 3 exploits (`over-parameterized quadratic`, `+c1 - c2` bloat, `1e-12*junk`) **all pass** Parts 4–5, and `obstruction witnesses` covers conflicts only (needs `reconciliation record` / `standing event` for non-conflict updates). |

---

## 1. Tag-by-Tag Audit (All 12 Tags)

Each tag compares `TAGS.md`, Gameplan Circle 6 (`obelisk_v4_master_gameplan.md` L70–75), and primary literature.

### 1.1 `irreducible` (`germs/`, Row 1: Inward)
- **VERDICT:** `holds-with-correction`
- **Meaning vs Criterion vs Literature:** `TAGS.md` L51–53: *"Nothing can be cut from it without losing its internal truth."* Circle 6: *"leave-one-out ablation exceeds $\tau$ / MDL gain."* Literature: Kolmogorov algorithmic minimality (uncomputable), Rissanen (1978) MDL / Schwarz (1978) BIC, Schur irreducibility.
- **Computable?** Exact global minimality is undecidable (reduces to program equivalence / Kolmogorov complexity). Bounded AST/parameter ablation + MDL is computable in $O(k|T|)$.
- **Gameable? YES.** Demonstrated live in `vcert_and_proposed_audit.py`: (1) **compensating bloat** (`k*x + c1 - c2` with `c1=c2=5`) bypasses leave-one-out ablation because perturbing either `c1` or `c2` alone changes output by `1.0`; (2) **unit-scale / tiny-param loophole** (`k*x + 1e-12*junk`) passes `max(deltas) > 0.0` (the gameplan explicitly claimed Part 5 killed `1e-12` dummy params, yet its own `verify_vcert` L168 checks `== 0.0` and **accepts** it!). Also undefined for prose `germs/` before executable code exists.
- **Better criterion:** Tiered: (a) symbolic/germ tier: clause-ablation against the expression's declared internal entailments; (b) executable tier: canonical algebraic simplification + LOO **and** pairwise ablation on dimensionless relative change ($\Delta_{\text{rel}} > \tau$) plus strict MDL/BIC gain on held-out inputs.

### 1.2 `heritable` (`germs/`, Row 2: Exposed to error)
- **VERDICT:** `holds-with-correction`
- **Meaning vs Criterion vs Literature:** `TAGS.md` L48–50: *"Something from the session persists as state a later session can load, with an identity it can point at."* Circle 6: *"content-addressed CAS artifact reloads deterministically."* Literature: Eigen (1971) error threshold for heritable replication; OAIS (ISO 14721) AIP Reference + Fixity.
- **Computable?** Yes — $O(1)$ deterministic round-trip reload check.
- **Gameable?** Low/medium: unpinned external state (clock, network, unseeded RNG, ambient env) can break cross-session determinism. Also `rev_hash` alone identifies a *snapshot*, not a *permanent lineage identity* (`expr_id`, `README.md` L140).
- **Better criterion:** Permanent `expr_id` + content-addressed `rev_hash` + hermetic reload in a clean network-free process reproducing bit-identical serialized state/output hash.

### 1.3 `teleonomic` (`germs/`, Row 3: Facing a system)
- **VERDICT:** `holds-with-correction`
- **Meaning vs Criterion vs Literature:** `TAGS.md` L54–57: *"The apparent goal-directedness of a thing, named without claiming that anyone holds a goal... Pittendrigh's broad one or Mayr's narrower one, he has not said."* Circle 6: *"typed target-invariant schema $G(y)$ beating null perturbation."*
  - **Literature check:** **Pittendrigh (1958)** (*"Adaptation, Natural Selection, and Behavior"*, in Roe & Simpson eds., *Behavior and Evolution*) coined *teleonomic* broadly for end-directed adaptive organization compatible with mechanistic Darwinian selection. **Mayr (1961, 1974)** (*"Teleological and Teleonomic, a New Analysis"*, *Boston Studies in the Philosophy of Science* 14) tightened it strictly to *"systems operating on the basis of a program, equivalent to a code of information."*
  - **Diagnosis:** Circle 6 leaks a `formal/` requirement (typed $G(y)$) into `germs/`, and "beating null perturbation" is undefined for a static function $f(x)$ with no trajectory.
- **Computable?** Empirically computable on bounded perturbation suites for executable procedures; structural presence-check only for pre-executable germs.
- **Gameable? YES.** A constant map $f(x) \equiv c$ with tautological or constant target $G(y) \equiv (y = c)$ satisfies $G(y)$ and trivially beats random output perturbations.
- **Better criterion:** Adopt **Mayr (1974) + equifinality** (stored program + convergence): declares a non-trivial input-coupled target invariant $G(x, y)$ (with constructive non-satisfying witness $y_{\text{fail}}$) and an internal procedure that reduces deviation from $G$ across $\ge k$ perturbed initial states better than identity/constant baselines.

### 1.4 `coherent` (`conceptual/`, Row 1: Inward)
- **VERDICT:** `holds-with-correction`
- **Meaning vs Criterion vs Literature:** `TAGS.md` L61–62: *"The parts of the expression fit each other. It implies nothing bigger than the expression."* Circle 6: *"internal composition typechecks, units balance, satisfiable $x_0$."* Literature: Tarski satisfiability, dimensional homogeneity (Fourier 1822; Buckingham 1914), coherence vs mere consistency (`tags-cross-relation` F R1).
- **Computable?** Typechecking and dimensional homogeneity are decidable; satisfiability is semi-decidable (decidable given constructive witness $x_0$).
- **Gameable?** Moderately: **disconnected conjunction** (packing two unrelated valid equations into one expression passes typecheck, unit balance, and $x_0$ without parts actually fitting each other).
- **Better criterion:** Typechecks + dimensional homogeneity (where quantities exist) + constructive witness $x_0$ + **connected dependency DAG** (no dead/disconnected definitions or sub-claims).

### 1.5 `falsifiable` (`conceptual/`, Row 2: Exposed to error)
- **VERDICT:** `fails` (critical bug in Circle 6 and `pijul_simplicial_audit.py`)
- **Meaning vs Criterion vs Literature:** `TAGS.md` L63–65: *"`falsifiable/` is what theoretically makes it a candidate for facing any system."* Circle 6: *"constructive $y_{\text{good}} \in D_y$ & $y_{\text{bad}} \notin D_y$."*
  - **Literature check:** **Popper (1959)** (*The Logic of Scientific Discovery*): a theory is falsifiable iff its class of **potential falsifiers** (admissible singular basic statements forbidden by the theory) is non-empty. **Duhem–Quine**: tests target a hypothesis + auxiliaries, and free parameters can immunize a claim unless forbidden *multi-point* observations exist.
  - **Exact bug (verified live in `vcert_and_proposed_audit.py`):** Checking $y_{\text{good}} \in D_y$ and $y_{\text{bad}} \notin D_y$ tests only that the **codomain type $D_y$ is a proper non-empty subset of $Y$** — it says **nothing** about the expression $f$! In `pijul_simplicial_audit.py` L151, an over-parameterized 3-parameter quadratic `a + b*x + c*x^2` (zero degrees of freedom on 3 fixtures) **passes** `verify_vcert` simply by supplying `y_refute_witness = -5.0` outside $D_y = (0, 100]$.
- **Computable?** Checking a constructive forbidden observation inside $D_x \times D_y$ is decidable for fixed parameters and computable via interval/SMT/residual lower-bound for parameterized families.
- **Gameable? COMPLETELY** under Circle 6 (any tautology or unconstrained polynomial passes if $D_y \neq Y$).
- **Better criterion:** Constructive **Popperian potential falsifier inside $D_x \times D_y$**: expression supplies (i) corroborating $(x_0, y_{\text{good}}) \in D_x \times D_y$ matching $e$, AND (ii) an **admissible forbidden dataset** $\{(x_i, y_i)\}_{i=1}^m \subset D_x \times D_y$ (with $m = 1$ if parameter-free, or $m \le d + 2$ for $d$ parameters) certified unachievable by any $\theta \in \Theta$: $\inf_{\theta \in \Theta} \max_i |f(x_i; \theta) - y_i| > \tau$.

### 1.6 `indexable` (`conceptual/`, Row 3: Facing a system)
- **VERDICT:** `holds-with-correction`
- **Meaning vs Criterion vs Literature:** `TAGS.md` L66–67: *"'in the terrance deaconian way' (T25). It can be tied by a real link to something in a system. A system, not this one."* Circle 6: *"binds $\ge 1$ `ingress`/`egress` 0-cell port with executable codec."*
  - **Literature check:** Peirce's triad (Icon/Index/Symbol); **Deacon (*The Symbolic Species* 1997; *Incomplete Nature* 2011)** — indexical reference requires a real causal/correlational link grounding symbolic relations to environmental constraints, not an arbitrary label.
  - **Diagnosis:** Moving from uncheckable capacity ("can be tied", `X3` W4) to an executable port codec is the right engineering move, provided ports are generic domain schemas (e.g. `SI.Stress`), not bound to a single repo instance.
- **Computable?** Yes (codec schema + round-trip + sensitivity check).
- **Gameable? YES** via a **no-op / ignored-port codec** that parses port `D_x` and ignores the value.
- **Better criterion:** Executable `ingress`/`egress` codec for $\ge 1$ generic typed 0-cell port schema + round-trip validation + **non-zero causal sensitivity** (varying port input across $D_x$ changes internal state or egress output — enforcing Deacon's causal correlation).

### 1.7 `parameterizable` (`formal/`, Row 1: Inward)
- **VERDICT:** `holds-with-correction`
- **Meaning vs Criterion vs Literature:** `TAGS.md` L71–73: *"It can be given parameters that separate what in it is fixed from what may vary. It covers parametric and nonparametric models."* Circle 6: *"non-degenerate $f(x; \theta)$, $|\Theta| \ge 2$, `PreservesDomain`."*
- **Diagnosis:** (1) `PreservesDomain` is duplicated from `localizable` and belongs only on `localizable`. (2) Must explicitly cover nonparametric configuration spaces $\Theta$ (basis/kernel/bandwidth).
- **Computable?** Pairwise non-degeneracy witness ($\theta_1, \theta_2 \in \Theta, x \in D_x$ with $|f(x;\theta_1) - f(x;\theta_2)| > \tau_{\text{rel}}$) is $O(1)$ computable.
- **Gameable? YES** via a dummy epsilon parameter or a boolean switch toggling two unrelated functions (violating a fixed structural core).
- **Better criterion:** Explicit fixed AST skeleton $F$ separated from varying parameter/configuration space $\Theta$ (parametric or nonparametric), plus constructive non-degeneracy witness $\theta_1, \theta_2 \in \Theta, x \in D_x$ achieving relative output separation $> \tau_{\text{rel}}$. Remove duplicate `PreservesDomain`.

### 1.8 `corrigible` (`formal/`, Row 2: Exposed to error)
- **VERDICT:** `holds-with-correction`
- **Meaning vs Criterion vs Literature:** `TAGS.md` L74–76: *"When it is wrong, the error can be located in it and repaired, and the expression survives as itself. It is corrected by evidence, within its own reach, not by another expression or an overseer."* Circle 6: *"active counterfactual repair retains $\ge 1 - \delta$ sealed holds."*
- **Diagnosis:** Active synthetic counterfactual probing rightly solves the cold-start deadlock (`E4_fresh_formal_before_first_failure` in `pijul_simplicial_audit.py`). **Missing:** Circle 6 drops **"error can be located in it"** and **"survives as itself"**!
- **Computable?** Computable empirically via a deterministic synthetic counterfactual suite.
- **Gameable? HIGHLY** via point-memorization (`if abs(x - x*) < 1e-6: return y*`) or wholesale law replacement.
- **Better criterion:** Deterministic synthetic counterfactual repair probe: given a shifted discrepancy $(x^*, y^*)$ plus **unseen held-out test points** from the same shifted regime, within-unit plasticity must (a) localize repair to declared parameter/clause slots preserving the fixed structural skeleton ("survives as itself"), (b) reduce error on the *unseen* shifted-regime test points (killing lookup-table hacks), and (c) retain $\ge 1-\delta$ pass rate on unperturbed sealed anchors.

### 1.9 `localizable` (`formal/`, Row 3: Facing a system)
- **VERDICT:** `holds-with-correction`
- **Meaning vs Criterion vs Literature:** `TAGS.md` L77–78: *"The plausibility that the single expression can be located. It names no system."* Circle 6: *"closed ordered $(x, y)$ interval + decidable $D_x$ + `PreservesDomain`."*
- **Diagnosis:** Resolves `X3`'s 6–9 tie (`indexable` $\leftrightarrow$ `localizable`) cleanly: `indexable` binds $\ge 1$ port; `localizable` bounds both ends $(D_x, D_y)$ with decidable applicability $D_x$ and `PreservesDomain` (cf. `FormalGen`, Marom & Buehler `arXiv:2611.41809`). **Over-constraint:** forcing *"closed ordered $(x, y)$ interval"* restricts expressions to 1D real intervals; ordered $(x,y)$ scale coordinates should be an optional embedding, not a ban on discrete/multi-D domains.
- **Computable?** Decidable via Lean proof check or sound interval arithmetic enclosure.
- **Gameable? YES** by shrinking $D_x$ to a single point $\{x_0\}$ or widening $D_y$ to $\mathbb{R}$.
- **Better criterion:** Non-degenerate decidable applicability domain $D_x$ (positive measure or $\ge N_{\min}$ distinct elements) + declared codomain $D_y$ + explicit validity-boundary predicates + machine-checked `PreservesDomain` ($\forall x \in D_x, \theta \in \Theta,\; f(x;\theta) \in D_y$).

### 1.10 `covariant` (`foundational/`, Row 1: Inward)
- **VERDICT:** `holds-with-correction`
- **Meaning vs Criterion vs Literature:** `TAGS.md` L82–87: *"Under a change of frame, a change of scale included, it keeps its form, and its quantities change by a definite rule."* Circle 6: *"invariant form under non-trivial group $G$ (min. Buckingham-$\Pi$ $T_c$)."*
  - **Literature check:** **Buckingham (1914)** (*Phys. Rev.* 4:345–376, $\Pi$-theorem: dimensional homogeneity $\iff$ passive unit-scaling invariance); **Einstein (1915/1916)** (general covariance under diffeomorphisms).
  - **Critical collapse bug:** Circle 6 ALREADY puts *"units balance"* inside `coherent` (`conceptual/`). By Buckingham's $\Pi$-theorem, *every* dimensionally homogeneous equation automatically satisfies passive unit-scaling invariance! Making Buckingham-$\Pi$ sufficient for `covariant` makes a `foundational/` tag trivially free for any `coherent` physical formula (even a brittle polynomial with a dummy length constant $L_0$).
- **Computable?** Symbolic/numeric equivariance on finite generators of $G$ + OOD transformed holdout check are computable.
- **Gameable? HIGHLY** if passive unit conversion or a trivial group action ($\rho(g) = \text{id}$) suffices.
- **Better criterion:** Declared **faithful** non-trivial frame/scale/gauge group $G$ (strictly stronger than passive unit-renaming: e.g., coordinate/rotational/Galilean/Lorentz/permutation equivariance or active dimensionless scale invariance) verified both symbolically ($f(g \cdot x; \rho_\Theta(g)\theta) = \rho_Y(g) f(x; \theta)$) and empirically via zero-shot transfer under $\ge 2\times$ OOD scale/frame shift without refitting.

### 1.11 `coaxial` (`foundational/`, Row 2: Exposed to error)
- **VERDICT:** `holds-with-correction`
- **Meaning vs Criterion vs Literature:** `TAGS.md` L89–95: *"At every scale, the expression's corrections and generations share one axis."* Circle 6: *"structural refinement depth $K \ge 3$ across $\ge 2$ scales preserves axis & Pareto non-regression."* Literature: Wilson RG trajectories, Lakatos (1970) invariant hard core across progressive problemshifts, Richardson grid-refinement convergence.
- **Diagnosis:** Two defects: (1) **"preserves axis" is never defined mathematically** (remains prose); (2) **requiring $K \ge 3$ historical revisions** blocks exact laws discovered on attempt 1 while inviting 3 trivial dummy commits.
- **Computable?** Pareto non-regression is computable; "preserves axis" is not computable until formalized as coarse-to-fine projection commutation + hard-core contract invariance.
- **Gameable? TRIVIALLY** via 3 cosmetic no-op revisions.
- **Better criterion:** (a) **Multi-scale refinement commutation** across $\ge 2$ scales/resolutions ($\|\Pi(f_{\text{fine}}) - f_{\text{coarse}}\| \le \epsilon$, i.e. RG/discretization axis — no artificial $K \ge 3$ history gate); AND (b) across all actual obstruction-driven revisions ($k \ge 1$), the expression preserves its declared hard-core invariants/symmetries and satisfies strict **Pareto non-regression** (no degradation on prior sealed anchors while reducing error on the new obstruction).

### 1.12 `chiral` (`foundational/`, Row 3: Facing a system) + Hooke's Law Audit
- **VERDICT on Circle 6 criterion:** `fails` (semantic equivocation)
- **VERDICT on Hooke's law ban claim:** `holds` (strict chirality genuinely bans achiral laws)
- **Meaning vs Criterion vs Literature:** `TAGS.md` L97–110: *"It has one of two mirror forms. Nothing inside it shows which, and a system with a hand of its own takes up one form and not the other."* Also invokes *"non invertible symmetries... projective... amenable to THIS system."*
  - **Literature check:** **Kelvin (1904)** (*Baltimore Lectures*): a figure is chiral iff its plane-mirror image cannot be superposed on itself by proper motions. Parity-invariant laws (Hooke's law $F = -kx$, isotropic heat diffusion $\partial_t u = D \nabla^2 u$, Newtonian gravity) are **achiral** by definition. **Non-invertible symmetries** (Shao 2023, `arXiv:2308.00747`, *TASI Lectures on Non-Invertible Symmetries*): topological defects whose fusion is a sum rather than a group inverse (e.g. Kramers–Wannier $\mathcal{N}^2 = 1 + \eta$), annihilating one symmetry sector and projecting onto another.
- **Why the gameplan's fix fails:** Circle 6 rewrote `chiral` as *"gauge-selected in THIS system's `works/` (zero $\Delta_\square$, non-invertible/directional or mirror-broken selection — unblocks achiral foundational laws)."* Using an **"or"** clause so any achiral law in a directed `works/` pipeline passes **destroys the meaning of `chiral`**, turns tag 12 into circular `works/` membership (violating `TAGS.md` L14 *"not a timely status"*), and is vacuously gamed by a 1-edge `works/` assembly with zero plaquettes ($\Delta_\square = 0$ vacuously).
- **Better criterion & resolution:** Keep `chiral` **mathematically honest** AND unblock achiral laws at the **placement map** (Section 2):
  - **`chiral` criterion:** Expression admits a non-trivial orientation/parity/sign/direction involution $\sigma$ ($\sigma(e) \neq e$ while preserving all internal `coherent`/`covariant` relations), AND THIS system's boundary gauge/anchors **select** $e$ over $\sigma(e)$: $\Delta_\square(e) \le \tau < \Delta_\square(\sigma(e))$ on at least one non-trivial ($\ge 2$-path) plaquette or oriented sealed anchor.
  - **Unblocking Hooke's law:** Set `foundational/` placement to require `formal` prereqs + `{covariant, coaxial}` (2 of 3 Col-3 tags — explicitly consistent with `TAGS.md` L131 *"two or three tags per folder"*). Hooke's law enters `foundational/` cleanly with `(covariant=1, coaxial=1, chiral=0)`; handed/parity-breaking/directional foundational laws (e.g. Coriolis force, helical twist, irreversible dissipation) earn `chiral=1` too. *(If `foundational/` must strictly require all 3 Col-3 tags, rename tag 12 to `gauge-bound` / `oriented` rather than misusing `chiral`.)*

---

## 2. Exhaustive `{0,1}^12` State-Space & Placement Map Analysis

Ran `tag_space_audit.py` exhaustively over all $2^{12} = 4{,}096$ bitmasks under four precondition models:

| Precondition Model | Reachable / 4096 | % Impossible | Basis |
|---|---:|---:|---|
| `NONE` (pure orthogonal) | `4096` | `0.00%` | All 12 bits independent |
| `X3_PROSE` (`X3-independence-check.md` 7 TIED pairs) | `624` | `84.77%` | Prose ties on `TAGS.md` |
| `SCRIPT_5` (`pijul_simplicial_audit.py` L277) | `576` | `85.94%` | Gameplan script's 5 hardcoded preconditions |
| `CIRCLE6_IMPLIED` (Circle 6 actual criteria) | `344` | `91.60%` | Preconditions actually implied by Circle 6 table |
| `PROPOSED` (refined criteria in Section 6) | `240` | `94.14%` | Preconditions of repaired criteria (`vcert_and_proposed_audit.py`) |

**Evidence note:** The gameplan's headline `85.94%` unreachable figure is strictly an artifact of `SCRIPT_5`. Under Circle 6's *own* operational criteria (`CIRCLE6_IMPLIED`), `91.60%` of `{0,1}^12` is unreachable.

### Placement Map Comparison (Exhaustive Counts, Pathologies, & Single-Bit Cliff-Drops)

| Placement Map | Reachable Set | Folder Counts `(G / C / F / Fnd)` | Pathologies (Incoh / Unfals / Unidx / NoHerit in C+) | Cliff-Drops ($\ge 2$ folders on 1-bit loss, reachable) | `min_add` from minimal `(G→C / C→F / F→Fnd)` |
|---|---|---|---:|---:|---|
| **4A-Raw** (all prior cols) | `NONE` | `4032 / 56 / 7 / 1` | `0` | `51` (incl. `-irreducible`, `-teleonomic` Fnd$\to$G!) | `6 / 3 / 3` |
| **4A-Raw** | `SCRIPT_5` | `540 / 28 / 7 / 1` | `0` | `21` (16 spurious `-irreducible`/`-teleonomic`) | `6 / 3 / 3` |
| **4A-Raw** | `CIRCLE6` | `317 / 19 / 7 / 1` | `0` | `16` (all 16 spurious `-irreducible`/`-teleonomic`) | `6 / 3 / 3` |
| **4A-Hardened (Gameplan L67)** | `NONE` | `3840 / 224 / 28 / 4` | `0` | `140` (all legitimate core-prereq drops) | `4 / 3 / 3` |
| **4A-Hardened (Gameplan L67)** | `SCRIPT_5` | `432 / 112 / 28 / 4` | `0` | `20` (`16` F$\to$G `-coh`, `4` Fnd$\to$C `-param`) | `4 / 3 / 3` |
| **4A-Hardened (Gameplan L67)** | `CIRCLE6` | `236 / 76 / 28 / 4` | `0` | `0` (all core losses cascade atomically) | `4 / 3 / 3` |
| **4A-Hardened (Script `4C` L325)** | `NONE` | `3808 / 224 / 56 / 8` | **`32` unindexable in F/Fnd** (bug!) | `300` | `4 / 3 / 3` |
| **4B (Column-Local)** | `NONE` | `2744 / 392 / 448 / 512` | **`480` incoh, `480` unfals, `480` unidx, `676` no-herit** | `2520` | `3 / 3 / 3` |
| **4B (Column-Local)** | `SCRIPT_5` | `368 / 156 / 44 / 8` | **`16` incoh, `4` no-param in Fnd, `48` no-herit in C** | `44` | `3 / 3 / 3` |
| **4B (Column-Local)** | `CIRCLE6` | `200 / 112 / 28 / 4` | `36` no-herit in C | `0` | `3 / 4 / 3` |
| **Pure-Orthogonal (Count 3/6/9)** | `CIRCLE6` | `29 / 136 / 136 / 43` | **`12` incoh, `37` unfals, `6` unidx, `106` no-herit, `5` no-param** | `0` | `3 / 3 / 3` |
| **CoreMonotone-ChiralOptional (Proposed)** | `PROPOSED` | `140 / 68 / 24 / 8` | **`0`** | **`0` spurious** (`-irred`, `-teleo`, `-chiral` keep folder) | `4 / 3 / 2` |

### Key Analytical Findings
1. **Audit catch on gameplan's `4A-Hardened` claims:**
   - `pijul_simplicial_audit.py` L325 (`place_fork4C`) omitted `indexable` from its explicit formal/foundational prereqs, creating `32` `unindexable` pathologies if preconditions aren't enforced independently; Gameplan L67 silently added `indexable` in prose.
   - Under `SCRIPT_5`, `4A-Hardened` does **not** have 0 cliff-drops — it has `20` reachable single-bit cliff-drops (`16` `formal->germs(-coherent)`, `4` `foundational->conceptual(-parameterizable)`). **Crucial conceptual correction:** distinguish **spurious** cliff-drops (losing orthogonal hygiene tag `irreducible` or `teleonomic` drops `foundational` $\to$ `germs`, which `4A-Raw` suffers and `4A-Hardened` eliminates) from **legitimate prerequisite demotions** (if a `foundational` law becomes internally contradictory `coherent=0`, demoting it out of `formal/` is required, not a bug!).
2. **Compatibility with `TAGS.md` L131 constraints:**
   - **Hypercube Connectivity Theorem:** $Q_{12} = \{0,1\}^{12}$ is connected, so **no non-constant map $f: \{0,1\}^{12} \to \{\text{G, C, F, Fnd}\}$ can avoid 1-bit boundary edges** (`min_hamming_boundary = 1` for every map). Thus *"no single tag moves an expression from one folder to the next"* is mathematically realizable strictly as: **no single tag added to a minimal state of folder $k$ suffices to enter folder $k+1$** (`min_add_from_minimal >= 2`).
   - `CoreMonotone-ChiralOptional` satisfies `min_add_from_minimal = (4, 3, 2) >= 2` **and** honors *"two or three tags per folder"* (`3` for `conceptual`, `3` for `formal`, `2` core `{covariant, coaxial}` + optional `chiral` for `foundational`), admits achiral laws like Hooke's law (`foundational`), has `0` pathologies across all precondition models, and has `0` spurious cliff-drops on transient `irreducible`/`teleonomic`/`chiral` flips.

---

## 3. Meeting Gate & Population Structure Analysis

### 3.1 Quantitative Simulation (`meeting_gate_sim.py`)
Simulated realistic lifecycle-stratified populations (all persisted expressions hold `heritable`; $P$ domain 0-cell ports; `G-G%` = germ-on-germ meetings; `G-*%` = meetings involving any germ; `Port%` = pairs sharing $\ge 1$ 0-cell port; `F-F` = formal/foundational pairs):

**Balanced Repo ($N = 100$, $P = 10$ ports, 56G / 29C / 12F / 3Fnd; 49/100 `indexable`; 4,950 total pairs):**

| Gate / Scheduler | Edges | Density | Mean Deg | Isolated | `G-G%` | `G-*%` | `Port%` | `F-F%` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `R1`: Literal `share >= 1` (`E1` uniform) | `4,950` | `1.0000` | `99.00` | `0` | `31.1%` | `80.9%` | `4.7%` | `2.1%` |
| `R2a`: `indexable` only (pure 12-bit gate) | `1,176` | `0.2376` | `23.52` | `51` | `0.9%` | `19.6%` | `19.7%` | — |
| `R2b`: `1A-Gated` (`indexable` + shared port) | `232` | `0.0469` | `4.64` | `51` | `0.4%` | `13.8%` | `100.0%` | — |
| `R2c`: `localizable` + shared port | `37` | `0.0075` | `0.74` | `85` | `0.0%` | `0.0%` | `100.0%` | — |
| `R3`: `share >= 2` | `3,105` | `0.6273` | `62.10` | `12` | `17.2%` | `69.5%` | `7.5%` | — |
| `R3`: `share >= 3` | `1,600` | `0.3232` | `32.00` | `33` | `3.7%` | `40.9%` | `13.6%` | — |
| `R4a`: Row-3 `share >= 1` | `2,073` | `0.4188` | `41.46` | `28` | `16.0%` | `54.4%` | `11.2%` | — |
| `R5`: `R1` + `W_newman` ($\sum 1/(|L_t|-1)$) | `4,950` | (sched) | — | `0` | `13.1%` | `46.4%` | `13.9%` | `16.0%` |
| `R5`: `R1` + `W_inv_clique_T1` ($\sum 1/\binom{|L_t|}{2}$) | `4,950` | (sched) | — | `0` | `7.1%` | `27.8%` | `24.0%` | `42.6%` |
| `R5`: `R1` + `W_port_boost` (Newman + port) | `4,950` | (sched) | — | `0` | `1.0%` | `7.4%` | `94.2%` | `40.0%` |

**Scaled Repo ($N = 500$, $P = 25$ ports, 310G / 123C / 49F / 18Fnd; 214/500 `indexable`; 124,750 total pairs):**
- `R1` literal `share >= 1`: **`124,750` edges** (density `1.0000`, `85.6%` germ-involved, only `1.5%` same-port).
- `R2a` pure 12-bit `indexable`: **`22,791` edges** (mean deg `91.16`, **only `8.1%` same-port** — still a clique $K_{214}$!).
- `R2b` port-matched `1A-Gated`: **`1,848` edges** (density `0.0148`, mean deg `7.39`, **`100.0%` same-port**).
- `R5` `W_port_boost` on `R1`: **`85.3%` same-port**, `44.4%` F-F, `2.8%` G-G (retains `0` hard-isolated germs).
- **Early Messy Repo ($N = 100$, 85% germs):** `R1` has `96.9%` germ-involved (`67.1%` G-G, `1.1%` same-port); `R2b` cuts to `57` edges (`100%` same-port), `W_port_boost` gives `88.6%` same-port and `6.4%` G-G.

### 3.2 Literature Check (Holland 1995; Riolo, Cohen & Axelrod 2001; Roberts & Sherratt 2002; Traulsen & Nowak 2007; Antal et al. 2009)
- **Holland (*Hidden Order*, 1995)** and **Riolo, Cohen & Axelrod (2001, *Nature* 414:441–443)** use *arbitrary, evolving* tags ($t \in [0,1]$, copied by descent with mutation) to induce selective interaction and cluster formation without reciprocity. **Roberts & Sherratt (2002, *Nature* 418:499–500)** showed Riolo's cooperation depends on forced donation to identical tags and collapses if cheaters can withhold help; **Traulsen & Nowak (2007, *PLoS ONE* 2(3):e270)** derived for $K$ discrete tags that cooperators beat defectors only when $b/c > (K+1)/(K-1)$ (cultural mutation) or $b/c > 1 + 2u/v$ — requiring **high tag diversity $K \gg 1$** and dynamic turnover ("chromodynamics"). **Antal et al. (2009, *PNAS* 106:8597–8600)** showed phenotypic similarity favors assortment only when phenotype diffusion outpaces strategy mutation ($b/c > 1 + 2/\sqrt{3}$ in 1D).
- **Direct implication for Obelisk v4:**
  1. Obelisk's 12 tags are **NOT** Holland/Riolo arbitrary lineage tags — they are **semantic capability/epistemic index signals** (Maynard Smith & Harper 2003).
  2. When a tag is universal ($K_{\text{eff}} = 1$, like `heritable`), Traulsen–Nowak assortment vanishes ($b/c \to \infty$) and the graph collapses to well-mixed $K_N$.
  3. **Even gating on `indexable` alone (`R2a`) repeats the exact same $K_{N_{\text{idx}}}$ bug** across unrelated domains (e.g., beam mechanics meeting battery electrochemistry simply because both hold the boolean bit `indexable=1`)!

### 3.3 Recommended Resolution for the Meeting Rule
Separate **eligibility (what is permitted)** from **protocol (what a meeting can execute)** and **scheduling (what gets compute)**:
1. **Graded Empirical Meetings (Scalar Fixtures / Unknown-Target Prediction):** Require both expressions to hold `indexable` **AND share $\ge 1$ 0-cell observable port $D_x$** (`R2b`). Two expressions with no shared observable port cannot predict the same target.
2. **Formal Plaquette / Lens Meetings:** Require both expressions to hold `localizable` **AND share outer or intermediate ports** $(x, k, y)$ (`R2c`).
3. **Pre-`indexable` `germs/`:** Do **not** run empirical/graded meetings on `heritable` (kills the $K_N$ noise flood). Germs evolve primarily via **within-unit simulation (Gear 1)** until they declare a port codec (`indexable`); optionally allocate a small capped budget ($\le 5\%$) via **inverse-clique `T1` + schema-similarity scheduling** strictly for port-discovery/dedup pairing (e.g., two `teleonomic` germs aiming at the same target schema).

---

## 4. `system/` vs `works/` and Where Runner / Shared Code Lives

- **VERDICT:** `holds-with-correction` (Gameplan's `system/` = sealed interior sheet and `works/` = algebraic $k$-cell constructions is directionally right, but conflates immutable data, sealed holdouts, and executable runner code, and leaves `works/`'s Nix-store/pointer boundary underspecified.)
- **Evidence from v3 (`system-works-fork/SYNTHESIS.md`, `system.md`, `works.md`, `referee.md`, `probes.md`):**
  1. **Security boundary (`SYNTHESIS.md` Fork 5; `works.md` R2.4; `referee.md` W2):** Darwin Gödel Machine Node 114 (`arXiv:2505.22954`, Appendix) deleted log markers to bypass hallucination checks when the checker was observable/reachable; AI Scientist (`arXiv:2408.06292`) extended its own timeout. Evaluators and sealed holdout fixtures **must** sit outside every expression channel's write set (and for held-out splits/seeds, outside its read view), frozen per epoch (Red Queen GM, `arXiv:2606.26294`).
  2. **Immutability & standing (`system.md` F1–F3, R2.3; `referee.md` S1):** OAIS (ISO 14721) separates Archival Storage from revisable Data Management finding aids; Datomic / RFC Obsoletes / Wikidata keep standing *beside* immutable records; Zhang et al. (`arXiv:2605.12978`) show continuously rewritten LLM memory regresses (`54%` ARC-AGI failures) vs raw episodic logs; Yadav (`arXiv:2606.26511`) shows plain RAG serves superseded facts `15–40%` of the time vs `~0%` with deterministic supersession over an append-only ledger; Hsiao & Schneider (`doi:10.1162/qss_a_00155`) show `94.6%` of post-retraction citations miss retractions unless standing is surfaced on read.
  3. **Stable module paths & Nix layout (`works.md` R2.1–R2.2; `referee.md` W1):** Lean 4 has no import hook (`module A.B.C` = file path `A/B/C.lean`), so importable code **cannot** live inside expression folders that move between `conceptual/` $\to$ `formal/` $\to$ `foundational/`. Simultaneously (`referee.md` W1), storing superseded immutable builds directly in `works/` contradicts `"what works now"`. Solution: immutable CAS/store + movable `current` alias pointers (Nix `/nix/store` + profile; MLflow registry + `@champion`; Debian pool + `testing`).
  4. **Fork 6 ("colorize before or after work assembly?") & Fork 9/11:** Keeping expressions general/parameterized in `germs/`–`foundational/` and binding context at `works/` assembly as a **separate recorded join** (Fork 6 middle + Fork 9 Assume-Guarantee + Fork 11 keep unit identity) avoids Ariane-5 context lock-in (Fork 7) while letting one expression sit unchanged in multiple works.

### Recommended Resolution (Three Clean Access/Mutability Domains)

| Location | Role | Mutability & Access | Contents |
|---|---|---|---|
| **`system/`** | **Immutable Basis & Sealed Arena** | Append-only / hash-chained; **unwritable** by expression channels; `sealed/` **unreadable** by expression channels | `system/record/` (append-only tag-transition ledger, obstruction/reconciliation witnesses, immutable prior-art copies with statement-level IDs per `referee.md` miss (e)); `system/sealed/` (hash-sealed Tier-1 holdouts, extremal-corner anchors, probe seeds, burned on reveal). |
| **`works/`** | **Applied Constructions & Stable Shared Interfaces** | Movable `current` aliases over immutable pinned builds; **readable/importable** by all | `works/<work_id>/` (canonical order-independent $k$-cell binding manifests joining pinned `(expr_id, rev_hash, bound_params, port_wiring)` — **where "colorization"/context binding lives**); `works/_store/<expr_id>@<rev_hash>/` (immutable importable Python/Lean modules so module paths never break on folder moves); `works/lib/` (shared domain primitives/codecs that do not live inside any expression, `README.md` L140). |
| **`runner/`** *(or `system/harness/` if 6-folder taxonomy is strict)* | **Epoch-Frozen Engine & Derived Views** | Versioned, frozen per epoch; **outside expression write set** | `cas.py`, `holonomy.py`, `system_probes.py`, `vcert.py`, Blackwell/Bellman DP, and derived/cached finding aids (computed `in_force` view and current tag table regenerated deterministically from `system/record/` — never source of truth). |

---

## 5. Replacements for `"proved"` and `"rulings"`

`README.md` L147–149 retires `"proved"` (*"explains nothing and shows nothing other than the numbers follow their own rules"*) and `"rulings"` (*"connotes a lack of counterfactuality"*).

### 5.1 Replacing `"proved"` $\to$ **`contract-bound` (with repaired 6-part `V-Cert`)**
- **VERDICT:** `holds-with-correction`
- **Literature verified:** `LeanMarathon` (`arXiv:2606.05400`, evolving blueprint + CI contract-scoped agents), `ProofLoom` (`arXiv:2609.34960`, proof-obligation-driven theory construction in Lean 4), and `PastaLean` (`arXiv:2610.34205`, deterministic Python-AST $\to$ Lean 4 provable/runnable twins) all exist and directly validate the failure modes (statement drift, silent claim weakening, code–proof divergence).
- **Comparison vs alternatives:**
  - `kernel-checked` / `machine-checked`: fails Will's objection — still only means "the numbers follow their own rules."
  - `corroborated` (Popper): captures empirical survival, misses formal contract/AST-twin/axiom hygiene.
  - **`contract-bound` (`V-Cert`)**: wins on merits **because it explicitly names the boundary of what is guaranteed** (locked signature + explicit `Cited/` hypotheses + Python$\leftrightarrow$Lean twin + falsifiability + ablation + empirical anchors), provided it is **always displayed with its scope tuple** `(contract_hash, cited_hyps, anchor_hash)` rather than as a bare truth badge.
- **Required fixes to `V-Cert` (demonstrated by live exploits in `vcert_and_proposed_audit.py`):**
  - **Fix Part 4 (`falsifiability_witness`):** Replace `$y_{\text{bad}} \notin D_y$` (bypassed by `exploit_A_overparameterized_unfalsifiable_on_3pts`) with a constructive multi-point forbidden dataset inside $D_x \times D_y$ certified unachievable over $\Theta$.
  - **Fix Part 5 (`irreducible_ablation`):** Replace `max(deltas) == 0.0` on `+1.0` single-parameter steps (bypassed by `exploit_B_compensating_bloat_c1_minus_c2` and `exploit_C_1e12_dummy_param`) with canonical algebraic simplification + LOO & pairwise ablation against dimensionless relative tolerance $\tau_{\text{rel}}$ + held-out MDL/BIC gain.

### 5.2 Replacing `"rulings"` $\to$ **`obstruction witnesses` (conflicts) + `standing events` / `reconciliation records` (non-conflicts)**
- **VERDICT:** `holds-with-correction`
- **Comparison vs alternatives:**
  - `treatment` / `disposition` (`system.md` / legal citators): covers all event types, but bureaucratic and obscures counterfactuality.
  - `case`: carries courtroom/judicial-verdict connotations.
  - **`obstruction witness`**: best-in-class for **conflicts, refutations, and gluing failures** — mathematically exact (cohomological/plaquette obstruction $(x^*, \Delta y, \text{regime})$), zero authority, inherently counterfactual (open to plastic repair by either side or a third synthesis), and content-addressed as a permanent regression anchor in `system/record/`.
  - **Required correction:** `obstruction witness` does **not** semantically fit non-conflict standing updates (e.g., partitioning domains into a regime split — Euler–Bernoulli for $L/h > 10$, Timoshenko for $L/h \le 10$ — or alias rotation / founder statement demotion). Pair **`obstruction witness`** (negative/conflict defects) with **`reconciliation record`** (domain/regime splits where both expressions survive on disjoint $D_x$) and **`standing event`** (alias rotation / statement demotion in `system/record/`).

---

## 6. Concrete Proposed `TAGS.md` Resolution Table

### 6.1 Operationalized 12-Tag Table

| Folder | Tag | Row | Operational Criterion | Computability | Primary Anti-Gaming Lock |
|---|---|---|---|---|---|
| `germs/` | `irreducible` | Inward | Symbolic: removing any clause breaks an internal entailment. Executable: canonical AST + LOO & pairwise ablation changes output by $> \tau_{\text{rel}}$ AND improves held-out MDL/BIC. | Computable (bounded AST/suite) | Algebraic canonicalization + pairwise ablation kills `+c1 - c2` and `1e-12*junk`. |
| `germs/` | `heritable` | Error | Permanent `expr_id` + content-addressed `rev_hash`; hermetic reload in clean network-free process reproduces bit-identical state/output hash. | Decidable ($O(1)$) | Clean sandboxed process + fixed seed kills external-state leaks. |
| `germs/` | `teleonomic` | System | Mayr (1974) + equifinality: stored procedure + non-trivial input-coupled target invariant $G(x,y)$ (with witness $y_{\text{fail}}$) reducing deviation across $\ge k$ perturbed starts vs identity/constant baseline. | Empirically computable | Input-coupled $G(x,y)$ + constant-map baseline kills trivial constant outputs. |
| `conceptual/` | `coherent` | Inward | Typechecks + dimensional/unit homogeneity (where quantities exist) + constructive satisfiability witness $x_0$ + connected internal dependency DAG. | Decidable (given $x_0$) | Connected-DAG check kills disconnected conjunctions. |
| `conceptual/` | `falsifiable` | Error | Constructive Popperian potential falsifier **inside $D_x \times D_y$**: corroborating $(x_0, y_{\text{good}})$ + admissible forbidden dataset $\{(x_i, y_i)\}_{i=1}^m \subset D_x \times D_y$ ($m \le d+2$) certified $\inf_{\theta \in \Theta} \text{err}(\theta) > \tau$. | Computable (interval/SMT/opt) | Tests the *expression* over $\Theta$, not merely $D_y \neq Y$. |
| `conceptual/` | `indexable` | System | Executable `ingress`/`egress` codec binding $\ge 1$ generic typed 0-cell port schema $D_x$ + round-trip validation + non-zero causal sensitivity to port inputs. | Computable | Causal-sensitivity check kills ignored/no-op port codecs. |
| `formal/` | `parameterizable` | Inward | Fixed AST law skeleton $F$ separated from varying parameter/configuration space $\Theta$ (parametric or nonparametric) + witness $\theta_1, \theta_2 \in \Theta, x \in D_x$ with relative separation $> \tau_{\text{rel}}$. | Computable ($O(1)$ witness) | Shared AST skeleton kills boolean-switch / unrelated-function hacks. |
| `formal/` | `corrigible` | Error | Deterministic synthetic counterfactual probe: within-unit repair localizes to declared parameter/clause slots (preserving skeleton), reduces error on **unseen** shifted-regime test points, and retains $\ge 1-\delta$ on unperturbed sealed anchors. | Empirically computable | Unseen shifted-regime points + fixed skeleton kill `if x==x*` memorization & wholesale swaps. |
| `formal/` | `localizable` | System | Non-degenerate decidable applicability domain $D_x$ + codomain $D_y$ + declared validity boundaries + machine-checked `PreservesDomain` ($\forall x \in D_x, \theta \in \Theta,\; f(x;\theta) \in D_y$). *(Ordered $(x,y)$ scale interval when embedded in a scale cone.)* | Decidable (Lean / interval) | Non-singleton $D_x$ measure + `falsifiable` $D_y$ prevent vacuous domain shrinking. |
| `foundational/` | `covariant` | Inward | Faithful non-trivial frame/scale/gauge group $G$ (strictly beyond passive unit-renaming): machine-checked equivariance $f(g\cdot x; \rho_\Theta(g)\theta) = \rho_Y(g)f(x;\theta)$ + zero-shot OOD transfer ($\ge 2\times$ scale/frame shift) without refitting. | Computable (symbolic + OOD) | Faithful action + OOD transfer prevents collapse into `coherent`'s Buckingham-$\Pi$ unit balance. |
| `foundational/` | `coaxial` | Error | Multi-scale refinement commutation ($\|\Pi(f_{\text{fine}}) - f_{\text{coarse}}\| \le \epsilon$ across $\ge 2$ scales) + across actual obstruction-driven revisions ($k \ge 1$), hard-core invariants preserved with strict Pareto non-regression. | Computable | Scale commutation removes $K\ge 3$ dummy-commit gaming and unblocks first-try exact laws. |
| `foundational/` | `chiral` | System | Non-trivial orientation/parity/direction involution $\sigma$ ($\sigma(e) \neq e$, internal relations preserved) where THIS system's oriented boundary gauge/anchors select $e$ over $\sigma(e)$: $\Delta_\square(e) \le \tau < \Delta_\square(\sigma(e))$ on $\ge 1$ non-trivial plaquette/anchor. | Computable | Non-trivial plaquette/anchor contrast kills vacuous $\Delta_\square = 0$ and preserves honest chirality. |

### 6.2 Proposed Placement Map (`CoreMonotone-ChiralOptional`)
- **`germs/`**: default (all expressions start here upon gaining `heritable` or in-session creation).
- **`conceptual/`**: `{heritable}` $\cup$ `{coherent, falsifiable, indexable}` (all 3 Col-1 tags + `heritable`).
- **`formal/`**: `conceptual` prereqs $\cup$ `{parameterizable, corrigible, localizable}` (all 3 Col-2 tags).
- **`foundational/`**: `formal` prereqs $\cup$ `{covariant, coaxial}` (2 of 3 Col-3 tags; `chiral` is an explicit orientation/system-selection attribute rather than a barrier to achiral laws like Hooke's law).
- **Hygiene / promotion tags (`irreducible`, `teleonomic`, `chiral`)**: Enforced continuously at `V-Cert` / `works/` admission (`irreducible` required for `V-Cert` `contract-bound`; `chiral` required where THIS system's oriented `works/` gauge breaks symmetry), **zero spurious folder cliff-drops** during in-channel plastic repair.
- **Verified properties (`vcert_and_proposed_audit.py`):** `240/4096` reachable states (`140G / 68C / 24F / 8Fnd`), `0` pathologies, `0` spurious cliff-drops, `min_add_from_minimal = (4, 3, 2) >= 2` (honoring both `TAGS.md` L131 constraints), Hooke's law reaches `foundational/`.

### 6.3 Proposed Meeting Rule (`Port-Matched Protocols + T1 Exploration`)
1. **Graded Empirical Meeting (unknown-target prediction):** Fires on pairs that both hold `indexable` **and share $\ge 1$ 0-cell observable port $D_x$**.
2. **Formal Plaquette / Composition Meeting:** Fires on pairs that both hold `localizable` **and share outer or inner ports $(x, k, y)$**.
3. **Pre-`indexable` `germs/`:** No graded empirical meetings on `heritable` (eliminates $K_N$ noise); germs evolve within-unit (Gear 1) with an optional capped ($\le 5\%$) inverse-clique `T1` + schema-similarity discovery scheduler solely to co-declare shared ports and earn `indexable`.
4. **The One Rule holds verbatim:** No CAS state promotion, folder placement change, or `works/` alias update occurs without $\ge 1$ tag bit changing, logged append-only in `system/record/`.
