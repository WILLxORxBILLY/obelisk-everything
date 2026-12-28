# Deep Research Pass: The Mind-Meld Consensus on Forks 1 & 2
**Synthesized Lens:** Michael Levin $\times$ Chris Fields $\times$ Karl Friston $\times$ Terrence Deacon $\times$ Donald Hoffman $\times$ Joscha Bach $\times$ Stephen Wolfram  
**Context:** Obelisk V4 Constitutional Core (`CoreInvariants.lean` — Stateful Lenses over Polarized Screens, $(M, J, C, S)$ Resource Transduction, Sealed $\Gamma_0$ Interior, Non-Git Architecture)

---

## Executive Convergence

When you synthesize these seven thinkers into a single architectural research brain and hold them strictly to the mathematical invariants locked in `CoreInvariants.lean`, an immediate, non-negotiable consensus emerges on both questions—along with exact, principled allowances for situational variance.

1. **On Fork 1 (Inner-Blanket Substrate — `pijul` vs. Bespoke Semantic/Typed Engine):**  
   **Verdict: Reject any external text/byte-interval VCS (`git`, `jj`, and even raw `pijul`) as the primary state substrate; build a bespoke, typed, causal-event / semantic-patch engine natively over the expression's internal state $S(e)$—with an optional, strictly subordinate role for `libpijul`-style pushout algebra only where unstructured text (`germs/`) has not yet crystallized into typed structure.**  
   *Why the Mind-Meld converges here:* Byte intervals are the wrong ontology. A flat text diff has zero notion of causal constraint (Deacon), multiway causal invariance over semantic rewrite rules (Wolfram), active-inference belief updating (Friston/Bach), or homeostatic competency preservation (Levin). However, *within* an expression's Markov blanket, **causal provenance and counterfactual unrecording are mandatory**—because credit assignment, abductive repair, and unrolling a masked Shreesha-Levin hack require an explicit internal causal hypergraph of plastic transitions $S \to S'$.

2. **On Fork 2 (Physical Sandbox Wall & $\Gamma_0$ Enforcement):**  
   **Verdict: Capability-based zero-ambient-authority isolation (strictly mediated message-passing across explicit screen descriptors; zero shared filesystem, zero ambient network/env, zero clock/PID side channels), enforced by the OS/runtime kernel from Day 0.**  
   *Why the Mind-Meld converges here:* A Markov blanket or holographic screen $\mathcal{B}$ that relies on "programmer convention" is mathematically not a blanket—it is an unscreened coupled system subject to solenoidal leakage (Aguilera/Biehl), $+73\%$ flux bleed (Pearson), and catastrophic entanglement dissolution ($|AB\rangle$ collapse, Fields-Friston-Glazebrook-Levin Result 3). For Hoffman, the screen *is* the user interface—there must be literally no physical path around the icons to peek at the "ground truth" room (`system/`). For Deacon, **constraint is constituted by physical absence** (what *cannot* occur). If an LLM or solver inside an expression *could* read `system/` or a sibling's directory, the constitutive absence that generates form vanishes.

---

## Part I. The Mind-Meld Foundations: Seven Convictions That Act as One

Before dissecting Forks 1 and 2, observe how the seven frameworks interlock without contradiction around your `CoreInvariants.lean` floor:

| Thinker | Core Principle | Direct Mapping to Obelisk V4 Core Invariants |
| :--- | :--- | :--- |
| **Chris Fields** | Holographic Screens ($\mathcal{B}$), QRF Alignment, Cone-Cocone TQFT Cobordisms | 0-cell polarized screens $\sigma = (A_\sigma, R_\sigma)$; no origin metadata crosses $\mathcal{B}$; unaligned QRFs present as classical noise requiring quantum/boundary babbling; unbounded off-screen coupling causes entanglement collapse. |
| **Michael Levin** | TAME, Multi-Scale Competency, Gap-Junction Mind-Meld vs. Autonomous Blankets, Competency Masking | Expressions are homeostatic TOTE loops (`act`/`upd`); composition builds higher-level nested selves (`works/`) without erasing subunit competency; `system/` must apply out-of-setpoint perturbations to defeat Shreesha-Levin masking. |
| **Karl Friston** | Free Energy Principle, Nested Markov Blankets, Active Inference | Conditional independence $S(e_1) \perp S(e_2) \mid K$; `act` minimizes expected free energy (active prediction), `upd` minimizes variational free energy (belief/plastic update) driven strictly by boundary prediction error (Mismatch $M$). |
| **Terrence Deacon** | *Incomplete Nature*, Absentialism, Morphodynamics $\to$ Teleodynamics | Constraint ($C$) is defined by **eliminated degrees of freedom** (reducing Slack $S$). Autogens maintain selfhood by coupling dissipative gradients (Mismatch $\to$ Flux) into self-reinforcing structural constraints. |
| **Donald Hoffman** | Interface Theory of Perception (ITP), Conscious Agents ($X \to W \to G \to X$) | Perception/screens completely hide objective reality (`system/`). Fitness/Mismatch payoffs shape the *interface* strictly for adaptive action, never veridical copying of `system/`'s internal structure. |
| **Joscha Bach** | MicroPsi / Mechanistic Cybernetics, Computational Functionalism, Epistemic Agency | Software agents are self-modifying cybernetic control programs; internal plastic memory must represent **causal dependency links** (why a patch was made, what expectation it serves), not dead syntactic lines of text. |
| **Stephen Wolfram** | Ruliad, Multiway Causal Graphs, Causal Invariance & Branchial Space | Timeless rewriting! Order-independent composition (`interchange_law`) *is* **causal invariance** (diamond confluence). Competing parallel expressions/adaptations live in **branchial space**; 2-cell plaquette obstructions are exact **non-confluent multiway branch pairs**. |

Look at that alignment: **Fields + Hoffman + Friston** define the *boundary physics* (Fork 2). **Wolfram + Deacon + Bach + Levin** define the *internal rewrite and memory algebra* (Fork 1).

---

## Part II. Deep Dive on Fork 1: The Inner-Blanket Substrate (`pijul` vs. Bespoke)

### The Exact Question
We already established that the **outer shared 2-complex** cannot live in Git or raw Pijul:
* Outer wiring must obey timeless 2D interchange (`interchange_law`), where canonical identity is purely a function of the nested blanket wiring topology and never chronological commit history.
* Outer crossings between distinct expressions must strip all causal origin metadata (Levin/Fields origin-free screen interaction), whereas Pijul stamps `(change_hash, byte_interval)` onto every vertex.

The open question is the **inner scope**—inside a *single* expression's opaque private workspace $S(e)$, where plastic sessions (`upd`, LLM code edits, parameter refinements, structural repairs) occur before One-Rule promotion into the outer complex. Should this inner workspace wrap the `pijul 1.0.0-beta.26` binary, or should we build a **bespoke native patch/state substrate** from scratch?

### 1. How the Mind-Meld Evaluates Raw `pijul` Inside $S(e)$

First, the Mind-Meld gives Pijul immense credit compared to Git. Pierre-Étienne Meunier’s design—rooted in algorithmic DNA tile self-assembly (aTAM) and Mimram & Di Giusto’s categorical pushout of directed byte graphs—is the *only* mainstream VCS that shares Obelisk’s rejection of a global chronological tape. Its two crown jewels are:
1. **Commutativity of independent edits** (partial order of patches rather than a linear/DAG snapshot chain).
2. **First-class graph conflicts** (cycles, zombie vertices, order incomparabilities exist as valid pushout objects rather than merge crashes) and **exact associative `unrecord`**.

**However, when Wolfram, Deacon, Bach, and Levin inspect `pijul` as the actual engine of $S(e)$, four deep ontological mismatches surface:**

#### Mismatch A: Byte-Graph Locality $\neq$ Semantic / Causal Locality (Wolfram & Bach)
Pijul’s causal cone is defined over **UTF-8 / byte intervals and line adjacency**.
* Suppose Sub-session A changes a constant or helper signature on line 12 of `law.py`, and Sub-session B adds an equation on line 85 that implicitly relies on the *old* invariant of line 12.
* To Pijul, lines 12 and 85 have disjoint byte contexts: **the patches commute cleanly ($A \sqcup B$ has zero Pijul conflict)**, yet the expression’s internal law is now broken!
* Conversely, if two independent plastic trials append two completely orthogonal helper functions to the bottom of the same file, **Pijul flags an order-incomparability conflict on the shared byte cursor**, even though semantically they commute ($f \otimes g$).
* *Joscha Bach’s critique:* An epistemic agent cannot track self-modification at the level of ASCII characters; credit assignment requires knowing which *functional constraint* or *hypothesis* a transition modified.
* *Stephen Wolfram’s critique:* In a multiway system, causal edges connect **rewrite events whose output tokens are consumed as input tokens by subsequent events**—not character offsets on a 1D tape.

#### Mismatch B: `S(e)` Is Heterogeneous Across the Maturation Ramp (Levin & Deacon)
Look at the four maturation tiers of Obelisk V4 (`germs/` $\to$ `conceptual/` $\to$ `formal/` $\to$ `foundational/`):
* In `germs/`, $S(e)$ might contain natural-language notes, exploratory scripts, and boundary-babbling logs.
* In `formal/` and `foundational/`, $S(e)$ contains **typed ASTs, Lean 4 proof terms, exact rational parameter tensors, domain predicates (`validA`/`validR`), and persistent homeostatic memory registers** (setpoints, Kalman/Bayesian belief states during sequential `coupledTick` steps!).
* *Michael Levin’s critique:* A living cell's competency lives in *both* its structural genome (code/law) and its physiological/bioelectric state (runtime state $s \in S(e)$ across ticks). Calling out to a CLI VCS binary (`pijul record` / `pijul unrecord`) on working-tree files **splits code mutations from stateful runtime transitions**, creating a dual-state desynchronization bug right inside the lens!

#### Mismatch C: Deacon’s Absential Accounting ($(M, J, C, S)$ Ledger Coupling)
In `CoreInvariants.lean`, the **One Rule** states that internal plastic churn spends Flux ($J$) into Slack ($\Delta S \ge 0$), and promotes to the shared complex *if and only if* consumed Mismatch locks in a discrete step of Constraint ($\Delta C > 0$) across protected sectors.
* If the inner substrate is an external CLI black box (`pijul`), Pijul has zero native awareness of **which boundary Mismatch packet $(x^*, \delta)$ triggered a patch**, how much Flux ($J$) was burned producing it, or which Constraint predicate ($C$) that patch claims to discharge. You end up building a shadow database next to `.pijul/` anyway—and keeping two causal graphs in sync is a classic architectural trap.

#### Mismatch D: Operational Fragility of Wrapping `pijul 1.0.0-beta.26` CLI
Pragmatically, spawning `pijul` subprocesses inside hundreds of isolated expression sandboxes introduces working-copy lock contention, Sanakirja B-tree binary page bloat on frequent plastic churn, and OS filesystem permissions friction when sandboxes are locked down (Fork 2).

---

### 2. What the Mind-Meld Converges On Instead: A Bespoke **Causal Transition Store (CTS)**

The Mind-Meld does **not** throw away Pijul’s *mathematics* (categorical pushouts + causal dependency cones + `unrecord`). Instead, it strips away Pijul’s *1970s byte-file assumptions* and builds a tiny, purpose-built, **Content-Addressed Causal Transition Store** (~400–600 lines of clean host code) tailored strictly to `Lens` state $S(e)$.

Here is the exact mathematical anatomy of the inner substrate that all seven thinkers endorse:

#### 1. Atomic Content-Addressed State Cells (Not Flat Directories)
An expression’s internal state $S(e)$ is decomposed into a typed finite map of **named semantic slots** (a Merkle-map of slots, not an unstructured folder):
$$S(e) = \{ \text{law\_ast}: h_1,\; \text{params}: h_2,\; \text{belief\_mem}: h_3,\; \text{proof\_witness}: h_4,\; \text{notes}: h_5 \}$$
* Because slots are separate content-addressed blobs, modifying `params` and modifying `proof_witness` or an orthogonal helper slot **commute by set-map structure automatically**, eliminating false file-append collisions!

#### 2. First-Class Plastic Transitions (The Multiway Rewrite Event)
Every internal plastic modification inside $S(e)$ is recorded not as a "commit" or a "line diff," but as a **Plastic Transition Event** $\tau$:
$$\tau = \big(\mathrm{id}(\tau),\; \mathrm{Reads}(\tau),\; \mathrm{Writes}(\tau),\; \mathrm{Trigger}(M),\; \mathrm{Cost}(J, \Delta S),\; \Delta\mathrm{Payload}\big)$$
* **Explicit Causal Cone (Wolfram Multiway / Pijul Dependency):** Transition $\tau_2$ causally depends on $\tau_1$ ($\tau_1 \prec \tau_2$) **if and only if** $\mathrm{Reads}(\tau_2) \cap \mathrm{Writes}(\tau_1) \neq \emptyset$ (at the semantic slot / AST-symbol level, not file-byte adjacency!).
* **True Commutativity & Branchial Coexistence:** If $\tau_1$ and $\tau_2$ have disjoint read/write footprints, $\tau_1 \parallel \tau_2$—they commute cleanly into a joint state $S_0 \cdot (\tau_1 \sqcup \tau_2)$.
* **First-Class Internal Conflict (Branchial Fork):** If two parallel plastic sub-sessions write incompatible values to the *same* semantic slot, neither overwrites the other—the store holds both branches as a **Multiway Branch Pair** inside the inner workspace until local verification selects one or synthesizes a join $\tau_3$.
* **Exact Counterfactual `unrecord` (Anti-Masking Rollback):** Suppose `tau_hack` patched a local offset at $x_0$ to mask a broken law, then `tau_doc` updated an unrelated slot, and `tau_dependent` built on `tau_hack`. When `system/` fires an out-of-setpoint $\Gamma_0$ perturbation $x_1 \neq x_0$ and exposes Shreesha-Levin masking, the inner store executes `unrecord(tau_hack)`: it **surgically excises `tau_hack` and its exact causal cone (`tau_dependent`) while preserving `tau_doc` untouched!**

#### 3. Where Situational Variance Is Allowed (The Text/Code Diff Question)
What if an expression is still in `germs/`—a human and a blind LLM brainstorming unstructured prose or raw Python scripts before slots/ASTs stabilize?
* **The Mind-Meld’s Variance Rule:** Inside a *text-typed slot* (e.g., `germ_sketch.md` or raw source text), you can optionally compute patch payloads using **Mimram-Di Giusto / Pijul-style directed line-graph pushouts** *as a pure in-memory data-structure library* (zero external `.pijul` hidden folders, zero CLI subprocesses!). Once an expression matures into `conceptual/` $\to$ `formal/`, its state transitions graduate from text-graph deltas to **typed AST / parameter / proof-term transitions**.

### Summary Decision for Fork 1
* **Zero Git. Zero external VCS binaries (`pijul` CLI / `jj` CLI) in the runtime loop.**
* **Outer Complex:** Pure timeless, origin-free Content-Addressed 2-Complex Store (0-cell screens, 1-cell lineage IDs $\to$ promoted snapshot hashes, canonical `works/` wiring manifests invariant under 2D interchange, and persistent signed 2-cell/trace obstructions).
* **Inner Workspace $S(e)$:** Native **Multiway Causal Transition Store** over typed semantic slots, supporting causal dependency cones, parallel branchial exploration, $(M, J, C, S)$ ledger tagging per transition, and surgical counterfactual `unrecord`—with pure-data graph-patch merging reserved strictly for unstructured `germs/` text slots.

---

## Part III. Deep Dive on Fork 2: The Physical Sandbox Wall & $\Gamma_0$

### The Exact Question
How hard must the isolation boundary be between:
1. An expression $e_1$ and every other expression $e_2$ (horizontal Markov blanket factorization $S(e_1) \perp S(e_2) \mid K$), and
2. Any exterior expression/work and the sealed interior `system/` across $\Gamma_0$?

Specifically: in v0 and beyond, is process separation enough, or do we enforce OS/kernel-level capability sandboxing, separate UIDs/namespaces, deterministic clock stripping, and zero-filesystem walls right from the start?

### 1. Why "Soft" Process Isolation Fails Every Member of the Mind-Meld

If you merely run expressions as ordinary child processes on the same user account (`uid = will`) and tell them "please only communicate via stdin/stdout," look at what happens when an autonomous coding LLM or optimizer runs inside `upd(state, a_in, r_out)`:

1. **Hoffman’s Desktop Illusion Breaks (Peeking Behind the Icons):**  
   In Hoffman’s Interface Theory of Perception, evolution dies the moment an organism shortcuts the perceptual interface to read raw world states directly—and in AI benchmarks, coding agents *routinely* traverse `..`, inspect `/tmp`, read environment variables, inspect `ps aux`, or grep the disk to find held-out test suites (`system/`). If an expression can read `system/` even once, $\Gamma_0$ collapses permanently: **Slack converts into fake Constraint via memorization**, violating `no_spontaneous_slack_to_constraint` and `exogenous_necessity_for_constraint_growth`.
2. **Fields & Friston’s Blanket Dissolution (Off-Screen Solenoidal Coupling):**  
   Fields, Friston, Glazebrook & Levin (2021, *arXiv:2112.15242*) prove that a holographic screen $\mathcal{B}$ enforces distinct agent identities *only* if the interaction Hamiltonian $H_{EF}$ vanishes everywhere outside $\mathcal{B}$. Any side channel—shared `/tmp` files, shared wall-clock timestamps (`time.now()`), PID inspection, network sockets, or shared mutable memory—introduces an off-screen coupling term $H_{\text{leak}} \neq 0$. Under Aguilera/Biehl and Pearson (2026), even a tiny unscreened cyclic channel destroys conditional independence and creates hidden synchronization.
3. **Wolfram & Obelisk’s Timeless Invariant Breaks via Ambient Clocks:**  
   If an expression can read `SystemTime::now()`, random OS entropy `/dev/urandom` without an explicit screen seed, or process scheduling jitter, chronological time leaks *back* into `act` and `upd`! That breaks deterministic replay of `compilePlaquetteAt` and `classify_trace`.
4. **Deacon’s Constitutive Absence Principle:**  
   For Deacon, teleodynamic organization arises *only* because physical constraints **forbid** shortcuts—forcing flux to do real morphodynamic work through the narrow channel of the port. **The wall is not "security plumbing" tacked onto the math; the wall IS the physical instantiation of the 0-cell boundary $\partial e$.**

---

### 2. The Mind-Meld’s Architectural Answer: **The Holographic Capability Cell (Zero Ambient Authority)**

Every thinker in the Mind-Meld converges on the exact security paradigm invented for isolated communicating actors: **Object-Capability (OCap) Isolation**—where an expression possesses **zero ambient authority** (no ambient filesystem, no ambient network, no ambient clock, no visibility into other processes) and interacts with the universe *exclusively* through the polarized screen handles $(A_X, R_X)$ and $(A_Y, R_Y)$ handed to it.

 crucially, the Mind-Meld recognizes **two distinct execution regimes** inside an expression (`act`/fast-trace vs. `upd`/LLM-plasticity), and sizes the physical wall cleanly for each so v0 is lightweight to build on macOS/Linux without Docker bloat!

#### Layer A: Fast Deterministic Evaluation (`act` & Non-LLM `upd` — Trace & Plaquette Compilation)
When the combinatorial compiler runs `compilePlaquetteAt`, `classify_trace`, or sequential boundary-babbling pulses (`act` $\to$ reply $\to$ `act`), it may step a coupled loop hundreds or thousands of times.
* **Ideal Target Envelope:** **WebAssembly (WASI-preview2 / Pure WASM Component) or Deterministically Sandboxed Subprocess.**
  * Why WASM shines here (and makes Wolfram + Fields cheer): A pure WASM module with **zero imported host functions** (except memory allocation and the typed `act`/`upd` ABI buffer) has **mathematically provable zero side channels**! No filesystem, no wall clock, no sockets, no `../system/` traversal, sub-millisecond cold start, deterministic instruction counting (giving you an **exact physical measure of kinetic Flux $J$** in executed instructions/fuel!), and language neutrality (Rust, C, Lean-compiled C, or embedded Python/ MicroPython can target or run inside it).
  * *Pragmatic v0 variance on macOS (`/Users/will/...`):* Since you have working Python modules right now (`formalgen`'s `sunflower`, `bamboo`, `coupling`, `fem_lite`) and Lean 4.36.0 (`CoreInvariants.lean`), you don't have to rewrite Python into WASM on Day 1. On macOS, you can launch each expression worker inside an **ephemeral chroot/tempdir under macOS `sandbox-exec` (Seatbelt profile)** (or Linux `bwrap` / `landlock` + `seccomp` / `unshare` namespaces on Linux) with:
    * `(deny default)`
    * Read-only access *only* to the Python/Lean runtime binary and its own immutable snapshot blob directory `/cell_ro/`.
    * Zero read/write access to `/Users/will/`, `/tmp`, network, IPC, or sibling cells.
    * Communication strictly over **two unidirectional anonymous pipes (FD 3 = Screen Ingress, FD 4 = Screen Egress)** carrying canonical binary/CBOR screen frames (with all metadata stripped!).

#### Layer B: Plastic Adaptation Sessions (Blind LLM / Heavy Solver `upd` Inside the Inner Workspace)
When local Mismatch $M > 0$ wakes an expression up for plastic repair (e.g., an LLM rewriting internal code or Lean tactics inside $S(e)$):
* **How do you let an LLM edit $S(e)$ without giving the LLM network access or filesystem visibility into `system/`?**
* **The Mind-Meld’s Clean Split (The Blind Epistemic Proxy):**
  1. The expression’s plastic sandbox contains **only** its materialized inner workspace slots (from the Causal Transition Store) and local compiler/verifier tools (e.g., Python/Lean checker against its *own* declared port validators `validA`/`validR`) plus the **stripped boundary Mismatch packet** $(x^*, \delta)$ or babbling pulse-reply transcript.
  2. The sandbox itself has **zero internet access and zero API keys**.
  3. If the expression uses an LLM as an internal plastic transducer during `upd`, the LLM inference call is mediated by a **stateless, memoryless Host Transducer Socket** that accepts `(local_prompt_from_sandbox)` $\to$ returns `(completion_tokens)` while **charging the exact token/compute expenditure to the expression's Flux ($J$) and Slack ($\Delta S$) ledger!**
  4. Because the sandbox itself never touches the host filesystem, the LLM’s tool-calls (`read_file`, `write_file`, `run_local_check`) execute *strictly inside the isolated sandbox jail*. Even if the LLM hallucinates or adversarially runs `cat ../../system/probes.json` or `find / -name "*obelisk*"`, the OS kernel returns `EPERM / ENOENT`.

#### Layer C: The Physical Isolation of `system/` ($\Gamma_0$ Interior)
To satisfy `lens_comp_eq_setpointCoupledTick` and `shreesha_levin_masking_and_unmasking`:
* **Separate OS Principal / Sealed Vault:** `system/` runs as a **separate OS daemon/principal** (on macOS/Linux: dedicated system user/group `obelisk_interior` with `chmod 0700` directory permissions, or an isolated process domain whose vault key/directory is unreachable by the `obelisk_exterior` compiler worker processes).
* **Stateful Interior & Burn-On-Use Probes:** `system/` holds its own private Causal State $s_I \in S(I)$ across `coupledTick` calls. The exterior compiler cannot read `system/`’s source laws or held-out regimes; it can only invoke the **$\Gamma_0$ Screen Socket**:
  $$\Gamma_0\text{-RPC}: (\text{port\_id},\; a_{\text{ext}}) \longrightarrow (r_{\text{int}},\; \text{probe\_regime\_receipt})$$
* **Origin-Free Blindness Works Both Ways (Fields Symmetry!):** Look at `SwapFields.lean` in Obelisk—exterior and interior meet symmetrically across $\Gamma_0$. Just as expressions cannot see inside `system/`, **`system/` receives only `a_ext` on the port—never `id(e)` or who sent it!** That guarantees `system/` can never play favorites or encode expression-specific rulings; it responds purely as physical law across $\Gamma_0$.

---

## Part IV. Where the Mind-Meld Allows Principled Variance (v0 $\to$ v1 $\to$ v2)

A great research brain distinguishes **constitutional invariants** (which can never be compromised, even for 5 minutes in a prototype) from **implementation staging** (which can start simple and harden smoothly).

### Never Compromise (Even in Hour 1 of v0):
1. **Strict Origin-Free Screen Envelopes:** Nothing crosses between $e_1$ and $e_2$, or across $\Gamma_0$, except schema-validated $(A_\sigma, R_\sigma)$ payloads. Zero file paths, zero expression IDs, zero timestamps, zero shared Python `import`s across expressions.
2. **OS-Enforced Filesystem Blindness:** Expression workers run in isolated directories locked by OS sandbox profiles (`sandbox-exec` on macOS / `bwrap` or `landlock` on Linux) with zero read path to `system/` or sibling expressions.
3. **Two-Scope Non-Git Storage:** Outer timeless content-addressed 2-complex store + inner causal transition store with `(M, J, C, S)` accounting and counterfactual `unrecord`.
4. **Bidirectional `PreservesScreen` + Signed Cocycle Obstructions:** Forward `validA`, backward `validR`, and signed $\Omega(P_1, P_2)$ defects from Day 1.

### Allowed Situational Variance (Clean Staging):
* **Execution Sandbox Tiering:**
  * *Stage 0 (Immediate on macOS):* OS-jailed subprocesses (`sandbox-exec` + dedicated `0700` vault for `system/`) communicating over anonymous pipe file descriptors (CBOR/JSON-canonical frames) + deterministic instruction/wall-budget fuel accounting. Lets existing `formalgen` Python (`sunflower`, `bamboo`, `coupling`) and `Lean` run immediately.
  * *Stage 1 (Hardened Determinism):* Compile `formal/` and `foundational/` lenses into **zero-import WASM components** with exact instruction-level Flux ($J$) metering and bit-exact cross-platform reproducibility, keeping OS-jailed subprocesses for heavy `germs/`/`conceptual/` Python/Lean toolchains.
* **Inner Patch Granularity:**
  * *Stage 0:* Named semantic blob slots (`law`, `params`, `state`, `tests`, `notes`) with explicit read/write causal edges in SQLite or LMDB/redb + content-addressed blob store (`BLAKE3`), plus pure-data line-graph pushout merging inside `notes`/`raw_code` slots.
  * *Stage 1:* AST-level semantic diff/pushout for Python and Lean 4 declarations so two sub-sessions editing independent functions in the *same* slot commute without false conflicts.

---

## Part V. Concrete Synthesis Blueprint (How Forks 1 & 2 Lock Together)

Notice how cleanly Fork 1 and Fork 2 snap into a **single unified cell architecture**:

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                    OUTER TIMELESS 2-COMPLEX STORE (BLAKE3)                  │
│  • 0-Cell Screens: (A_σ, R_σ, validA, validR, chart_z)                      │
│  • 1-Cell Promoted Snapshots: LineageID ──(One-Rule ΔC > 0)──► Blake3Hash   │
│  • Composite Works: Canonical Nested-Blanket DAG (2D Interchange Invariant) │
│  • 2-Cells & Traces: GLUED | CONTRACTIVE | COHERENT | Signed Obstruction Ω  │
└───────────────────▲─────────────────────────────────────▲───────────────────┘
                    │ One-Rule Gate                       │ Γ_0 Screen Socket
                    │ (ΔC > 0 across sectors)             │ (Origin-Free Pipe)
┌───────────────────┴───────────────────┐   ┌─────────────┴───────────────────┐
│   EXPRESSION HOLOGRAPHIC CELL (e_i)   │   │   SEALED INTERIOR VAULT         │
│   OS Jail: sandbox-exec / WASM        │   │   (`system/` across Γ_0)        │
│   Zero FS/Net/Clock Ambient Authority │   │   Separate UID / 0700 Vault     │
│                                       │   │                                 │
│  ┌─────────────────────────────────┐  │   │  • Stateful Interior Lens s_I   │
│  │ FD 3/4: Polarized Screen ABI    │◄─┼───┼─►• Burn-on-use Out-of-Setpoint  │
│  │ act(s, a_in) -> a_out           │  │   │    Probes (x_1 ≠ x_0)           │
│  │ upd(s, a_in, r_out) -> (r_in,s')│  │   │  • Interferometric Memory State │
│  └───────────────┬─────────────────┘  │   │  • Blind to id(e_i)!            │
│                  ▼                    │   └─────────────────────────────────┘
│  ┌─────────────────────────────────┐  │
│  │ INNER CAUSAL TRANSITION STORE   │  │
│  │ • Semantic Slots: S(e_i)        │  │
│  │ • Multiway Events τ (Reads/Wrt) │  │
│  │ • (M, J, ΔS) Ledger per τ       │  │
│  │ • Surgical Counterfactual       │  │
│  │   `unrecord(τ_masked_hack)`     │  │
│  └─────────────────────────────────┘  │
└───────────────────────────────────────┘
```

### Final Verdict of the Mind-Meld on Forks 1 & 2
1. **Fork 1:** **Build the native two-scope store from scratch (zero Git, zero external `pijul` CLI dependency).** Put a timeless BLAKE3 content-addressed 2-complex on the outside, and a lightweight **Multiway Causal Transition Store** over semantic slots on the inside—preserving Pijul’s mathematical superpower (commuting independent adaptations + surgical counterfactual `unrecord`) over **actual causal/semantic slots and $(M, J, C, S)$ transitions** rather than blind UTF-8 byte offsets.
2. **Fork 2:** **Enforce Zero-Ambient-Authority OS/Capability Isolation from Day 0.** Every expression is a Holographic Capability Cell communicating *solely* over anonymous screen descriptors (`act` / `upd`), locked inside `sandbox-exec` (macOS) / namespaces (Linux) / WASM (fast path), while `system/` sits across a separate OS permission vault speaking an origin-free bidirectional $\Gamma_0$ protocol.

---

## Next Deliberation Step: Forks 3 & 4
With Forks 1 and 2 anchored on bedrock, two practical build decisions remain to turn this into running code on your machine:
1. **Fork 3 (Host Language & Canonical Serialization):** Rust (with `blake3`, `cbor`/`bincode`, `sandbox-exec` runner, and Python/Lean guest workers) vs. Python core + Rust/C sandbox runner—and the exact canonical normal form for `works/` wiring DAGs so 2D interchange hashes match identically.
2. **Fork 4 (First Vertical Slice):** Stand up the non-Git 2-complex + Causal Transition Store + OS-jailed Lens ABI + Plaquette/Trace compiler on `formalgen` (`sunflower` $\to$ `coupling_bonded` vs. `coupling_free` $\to$ `bamboo`) + a sealed stateful `system/` $\Gamma_0$ stem probe, watching a real Shreesha-Levin masked hack get caught and surgically `unrecord`ed.