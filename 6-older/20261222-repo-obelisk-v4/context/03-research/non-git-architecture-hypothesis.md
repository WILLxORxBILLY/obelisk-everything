# Non-Git Architecture Hypothesis (`Non-Git Architecture Design` Synthesis)

> **Epistemic Status — Post-Cutoff Architectural Hypothesis (NOT Locked Floor; Forks 1–4 Open):**  
> This document distills the December 8–9, 2026 Gemini session (`Non-Git Architecture Design`) cleanly separated from Tier 1 ([`../01-invariants/`](../01-invariants/00-checkpoint-overview.md)) and Tier 2 ([`../02-software-architecture/operational-principles.md`](../02-software-architecture/operational-principles.md)).
> - **It is a post-cutoff design hypothesis, NOT a settled engineering decision.**
> - **Forks 1 to 4 remain open** ([`../04-ledger/status-and-open-horizon.md`](../04-ledger/status-and-open-horizon.md) Column D).
> - **`Git+jj` is retired** as a resolved spec; **both `Pijul CLI` (`1.0.0-beta.26`) and the zero-Git native two-scope store below stay open as Fork 1 candidates** until the multi-generation evolutionary arc runs.
> - **`FormalGen` is ONLY a test project / Fork 4 seed candidate**, never a domain lock.
> - All citations, security caveats, and thinker bridges below have been purged against Claude's 85-claim citation audit (`EST` / `FCB` / `ANA` tiers explicitly marked).
> - **Companion Post-Cutoff Algebra Hypothesis:** See [`operadic-symtft-capsule-hypothesis.md`](operadic-symtft-capsule-hypothesis.md) for the Dec 9 `Cell4 = 𝔹[ℤ₂]` / `F₂⁴` punctured boundary projector hypothesis and Turn-7 dynamical trap analysis (also Tier 3, Forks 1–4 open).

---

## 1. Zero-Git Native Two-Scope Store Hypothesis (Fork 1 Candidate)

The hypothesis separates outer shared composition from inner within-blanket plasticity into two distinct persistence scopes, avoiding both chronological Git commit tapes and monolithic byte-interval VCS coupling across blankets:

### 1.1 Outer Scope — Timeless, Clock-Free, Origin-Free 2-Complex Store (BLAKE3)
- **0-Cell Two-Sided Screens (A forward, R back):** Immutable content-addressed schemas defining `(A_σ, R_σ, validA, validR)` and explicit abelian comparison charts `z` (`linear` vs. `ratio → ln`, preventing zero-crossing crashes on fields like `BendAngle.theta_A = 0.0`).
- **1-Cell Promoted Expression Snapshots:** Permanent clock-free lineage ID (`RFC 9562 UUIDv4`, zero timestamp bits) mapped to an immutable snapshot digest, strictly separating immutable `LawHash` (code + screen contract) from mutable `StateHash` (`s ∈ S`).
- **Canonical `works/` Wiring Manifests:** Declarative nested-blanket DAGs holding factored product state pointers $S(e_1) \times \dots \times S(e_k)$ (`two_stay_two_factorization`) rather than merged text files. To enforce `interchange_law` without arrival-order or insertion-order dependence, canonical hashing uses **exact canonical port-graph labeling / deterministic monoidal DAG normal form** over `(cell_cid, in_ports, out_ports)` and `(src_port, dst_port)` wires. *(Correction from citation audit: do **not** use Weisfeiler–Lehman graph coloring as a canonical hash; by Cai, Fürer & Immerman 1992, WL refinement collides on non-isomorphic regular graphs.)*
- **First-Class Persistent Obstructions:** Signed 2-cell plaquette defects $(X, Y, x^*, \Omega(P_1, P_2))$ preserving additive cocycle pasting $\Omega(P_1, P_3) = \Omega(P_1, P_2) + \Omega(P_2, P_3)$, alongside `TRACE_OBSTRUCTION` records. Open mismatch reservoirs ($M > 0$) broadcast origin-stripped residual packets $(x^*, \delta)$ across incident screens to wake quiescent neighbors ($J = 0 \to J > 0$).

### 1.2 Inner Scope — `Typed Multiway Causal Capsule` Inside $S(e)$
- **Slot decomposition:** Instead of tracking byte intervals over flat directories, each expression's private state $S(e)$ decomposes into typed semantic slots (`screen`, `law`, `param`, `state_inv`), stored in an embedded transactional engine (e.g., pure-Rust copy-on-write `redb` with 1PC+C ACID commits) keyed by timestamp-free BLAKE3 digests of canonical sorted JSON `{parents, reads, writes}`.
- **Typed-slot causal-cone excision ($J^+(E_1) = \{E_1, E_3\}$, sparing $E_2$):**
  - *Concrete failure mode of byte-interval VCS (`libpijul` / `pijul 1.0.0-beta.26`):* `libpijul` infers dependencies from file inodes and up/down byte-context adjacency, and `pijul unrecord` refuses to remove a change with active dependents (`Cannot unrecord change ... because ... depend on it`). If $E_1$ masks a broken slope via `offset = +4.0` in `config`, $E_2$ improves `damping = 0.05` on an adjacent `config` line, and $E_3$ calibrates `gain = 1.2` in disjoint `law.py` by reading `E_1`'s `offset`, byte-context excision treats `{E₁, E₂}` as dependent (destroying valid $E_2$) while missing epistatically poisoned $E_3$.
  - *Causal-capsule fix:* Tracking static AST symbol reads and runtime-traced calibration reads over typed slots identifies the true forward causal cone $J^+(E_1) = \{E_1, E_3\}$, excising both the hack and its poisoned calibration while preserving spacelike-independent $E_2$.
- **Where text pushouts remain scoped:** For unstructured `germs/` prose or raw scratch text before typed slots stabilize, Mimram & Di Giusto (`arXiv:1311.3903`) categorical poset pushouts (`PosetDoc`) can run in-memory over text-typed slots. *(Audit correction: Pijul's lineage is Mimram & Di Giusto 2013, **not** Meunier's `aTAM` tile self-assembly; Pijul metadata lives in `libpijul::change::ChangeHeader` using `jiff::Timestamp` currently and `chrono` earlier.)*

---

## 2. Bidirectional Origin-Free $\Gamma_0$ Symmetry & Stateless Inference Proxy (Forks 2 & 3 Hypotheses)

- **Bidirectional $\Gamma_0$ Symmetry (`SwapFields`):** Just as exterior expressions cannot read `system/` probes or sibling state $S(e')$, `system/` receives *only* port payloads `a_ext` with zero `id(e)` origin attribution.
- **Stateless Host Inference Proxy & CaMeL Data Separation:** When `M > 0` wakes an LLM/solver inside `upd`, the sandbox holds zero API keys and zero internet access; inference calls pass through a stateless host proxy metering token spend into `Flux` ($J$) and `Slack` ($\Delta S$), with **DeepMind CaMeL** control/data separation (`arXiv:2503.18813`: `77%` task solve with verifiable security vs. `84%` undefended on AgentDojo; explicitly assumes trusted operator prompt and puts text-to-text attacks and §7 side channels out of scope).
- **Three Hypothetical Execution Rings (Subject to Open Fork 2 & Audited Caveats):**
  1. *Ring 1 (Compiled lenses):* WebAssembly Component Model (`WASI 0.3` enabled by default in **Wasmtime `46+`**) exporting typed WIT `act`/`upd` worlds. *Audited caveats:* Wasmtime fuel accounting is **imprecise on Wasm traps**, varies with copy-on-write memory init (`PR #15049`) and across versions, Wasm permits non-deterministic float `NaN` bit patterns (reinforcing a zero-float exact integer/rational core), and timing/Spectre side channels plus host visibility remain active hazards (never claim `"zero side channels"`).
  2. *Ring 2 (Plastic `upd` sub-sessions):* Unprivileged OS sandboxes with zero `.git`/`.pijul`/`redb` mounts — **Sandlock** on Linux (`arXiv:2605.26298`, Landlock + seccomp-bpf + CoW `fork()`, `~5 ms` startup overhead reported in paper; `~1 ms` vs `~10 ms` Bubblewrap in Multikernel's vendor blog; noting `vDSO` `clock_gettime` bypasses `seccomp`, so never claim `"zero clock/PID side channels"`) and `/usr/bin/sandbox-exec` on macOS behind a swappable `SandboxDriver` (noting Apple marks `sandbox-exec` **DEPRECATED**; incorporating Codex `#32395` `/tmp` rule ordering and `#45119` numeric `TIOCSTI = 2147578994`; with **`apple/container` 1.0+** `Virtualization.framework` microVMs — `0.935 s` Apple Container vs `0.291 s` Colima in `zot24/macos-container-benchmarks` — as fallback).
  3. *Ring 3 (`system/` $\Gamma_0$ daemon):* Separate OS user ID (`chmod 0700`) communicating strictly over a typed UNIX socket implementing `setpointCoupledTick` (`Lens.comp`), running non-commutative boundary babbling and out-of-setpoint anti-masking probes.

---

## 3. Structural Bends 1A–1C (Post-Cutoff Hypotheses, Not Locked Floor)

These three hypotheses (`gemini_share_full.md`) address `v4`'s un-specced tags and One Rule — **none is locked**, and **`Bend 1B` conflicts with `TAGS.md`**:

1. **Bend 1A — Port-Locality Routing Over Tag-Intersection Gates:** Replace literal `"meet if share ≥ 1 tag"` (which `CellTouching.lean` argues against by analogy under near-universal `heritable` and `v4` arithmetic shows forms cliques up to `97%` at $k=5$) with **0-cell screen/port compatibility plus scale-cone locality**, reserving any future tags strictly for compilation-mode dispatch.
2. **Bend 1B — Parity-Certified $\Phi$-Character Hypothesis *(Clashes with `TAGS.md`)*:** Proposes compiling `chiral` as a $\mathbb{Z}_2$ parity eigencharacter under setpoint swap $\Phi : (x,y) \mapsto (y,x)$ ($\Phi = +1$ achiral, $\Phi = -1$ chiral, or explicit $\frac{1}{2}(I+\Phi) \oplus \frac{1}{2}(I-\Phi)$) so achiral laws like Hooke's law reach `foundational/`. **Explicit Clash:** [`../../TAGS.md`](../../TAGS.md) L97–110 defines `chiral` as *"one of two mirror forms. Nothing inside it shows which, and a system with a hand of its own takes up one form and not the other"* (see [`../04-ledger/errata-root-files.md`](../04-ledger/errata-root-files.md)). Per Dec 8, **zero tags enter the future pure-code repo until formally specified**.
3. **Bend 1C — Dual-Mode One Rule Hypothesis:** Pairs **Online Exogenous Constraint Lock** ($M > 0 \implies \Delta C_s > 0$ in $\ge 1$ sector with zero regression across all protected sectors) with an **Offline Fristonian BMR `"sleep"` compression pass** ($M = 0$, invariant multi-sector $C$, strictly reduced canonical AST/parameter complexity $\Delta K < 0$ while preserving `PreservesScreen` proofs and burned $\Gamma_0$ witnesses — citing `Friston, Parr & Zeidman` `arXiv:1805.07092` `[not re-opened]`, while flagging that unnamed active-inference sleep studies in the transcript were not verified).

---

## 4. Audited Seven-Thinker Mapping Table (`EST` / `FCB` / `ANA` Separation)

Every software/architecture mapping from the Gemini session is classified below (see [`grounding-thinkers.md`](grounding-thinkers.md) for primary-source checks):

| Thinker | Verified Source Principle (`EST`) | Post-Cutoff Architecture Hypothesis Mapping (`FCB` / `ANA`) |
|---|---|---|
| **Chris Fields** | Weak coupling ($H_{AB}$ weak vs $H_A, H_B$ over short times, `arXiv:2112.15242` §2.3); asymptotic entanglement for isolated $AB$ (§4.3); Result 3 (§5.2): FEP $\sim$ Unitarity; QRF not encoded on $B$ (§2.4); nonfungible QRFs (`arXiv:1911.09331` Thms 1–2, 2019); CCCD/TQFT (`arXiv:2205.13184`). | `ANA`: Origin-free screen frames `(A, R)` without `id(e)`; `FCB`: sequential cross-port babbling for QRF alignment. |
| **Michael Levin** | Multi-scale bioelectric homeostasis (`TAME`, `arXiv:2201.10346`); competency masking in computational simulation (`Shreesha & Levin` 2023); stress sharing (2024). | `ANA`: Origin-free crossing (`two_stay_two`) & stress-sharing Mismatch queues; `FCB`: out-of-setpoint unmasking (`CoreInvariants.lean` witness). |
| **Karl Friston & Toby Smithe** | Nested Markov blankets (`Kirchhoff` 2018); BMR (`arXiv:1805.07092`); optical Bayesian update composition up to almost-equality (`Smithe 2109.04461` Thm 3.14). | `ANA`: Module blankets & offline BMR `"sleep"` pass (`Bend 1C`); kernel-checked trajectory decoupling rests on `CoreInvariants.lean`'s `markov_blanket_screen_factorization` (not Smithe). |
| **Terrence Deacon** | Absential constraint (`Incomplete Nature` 2011); autogenesis (`Deacon, Srivastava & Bacigalupi` 2014). | `ANA`: `(M, J, C, S)` resource transduction and OS-enforced absence walls. |
| **Donald Hoffman** | `W -> X -> G -> W` conscious-agent loop (2014); FBT $(|X|-3)/(|X|-1)$ under fixed fitness/prior/map (2021); non-Boolean trace poset & trace-chain formula A17 (`preprints202410.1305` *"Traces of Consciousness"*). | `ANA`: `system/` hidden behind `Screen`; `FCB`: linking trace-chain formula $p_A = a + b(I-c)^{-1}d$ to JSV traces and `classify_trace` regimes. |
| **Joscha Bach** | MicroPsi cybernetic control & virtualism. | `ANA`: Causally closed typed-slot virtual capsules over raw line diffs. *(Purged unverified `"ASCII characters"` quote.)* |
| **Stephen Wolfram** | *The Second Law* (2023, not 2024); multiway causal graphs & confluence (`Physics` §6.3); neutral mutations (2024). | `FCB`: Order-independent `interchange_law` / commuting slot events vs. causal invariance; `ANA`: branchial coexistence of competing `works/` paths. |

*(Note: Invented engineering benchmarks, nonexistent GitHub issue IDs, and unverified audit counts from the Dec 8 Gemini transcript were audited as source-not-found and omitted throughout.)*
