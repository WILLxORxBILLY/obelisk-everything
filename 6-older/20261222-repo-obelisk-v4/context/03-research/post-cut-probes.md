# Post-Cut Empirical Probes & Execution Confinement Caveats

> **Epistemic Status — Measurements After Pre-`/plan` Screenshot — Not Decisions (Forks 1–4 Open):**  
> Everything in this note records empirical probes run after the December 8, 2026 pre-`/plan` screenshot (`03db73f9` turn 226) alongside verified platform/runtime caveats from the primary-source citation audit. **None of these measurements settles Open Forks 1–4** ([`../04-ledger/status-and-open-horizon.md`](../04-ledger/status-and-open-horizon.md) Column D).

---

## 1. Seven Post-Cut Empirical Probes (`03db73f9/scratch/probes/`)

1. **OS-Level Blanket Sandboxing (`sandbox-exec` / `bwrap` / `Sandlock` / WIT Frames):**
   - *Measured on macOS (`arm64-apple-darwin24.6.0`):* `/usr/bin/sandbox-exec` with `(version 1)(allow default)(deny file-read* (subpath ".../secret"))` allowed reads of `cell/state.txt` while blocking reads of `secret/holdout.txt` (`PermissionError: [Errno 1] Operation not permitted`) and blocking network access with zero external installs. Linux equivalents include `bwrap` (Bubblewrap) and unprivileged **Sandlock** (`arXiv:2605.26298`: Landlock + seccomp-bpf + copy-on-write `fork()`, `~5 ms` startup overhead reported in the paper; `~1 ms` vs `~10 ms` Bubblewrap in Multikernel Technologies' 14 Mar 2026 vendor blog).
   - *Wire observation:* Communicating over typed `stdin`/`stdout` JSON frames keeps the boundary `WIT`-shaped and language-agnostic, while `honor-system` Python `import` restrictions fail against agentic subprocesses.
   - *Standing:* Hardness of the wall (OS sandbox vs. process + permissions vs. convention) remains **Open Fork 2**.

2. **Concurrency Stress Probe (8 Parallel Writers):**
   - Because expressions wake concurrently without a global clock, 8 parallel workers executing working-tree `git add` + `git commit` in a shared worktree failed **`7/8`** times on `.git/index.lock`.
   - Under the same 8-worker concurrency load, **index-free bare Git plumbing** (`git hash-object -w` + `git mktree` + per-cell `refs/cells/<uuid4>` `update-ref`), **`jj workspace add`**, and **concurrent Pijul channel forks** (`pijul fork`) all passed **`8/8`**.
   - *Standing:* Concurrency rules out shared-worktree commits, not the substrate choice itself (**Open Fork 1** remains between `Pijul CLI` and the post-cutoff native two-scope store; `Git+jj` is retired as a decided stack).

3. **Lean Executable Size, Startup Latency & Differential Testing (`lean_exe_probe/`):**
   - *Measured under `Lean 4.36.0`:* Importing `Lean.*` (e.g., `Lean.Data.Json`) links `libLean`, inflating a compiled binary to **`99 MB`** with **`1.18 s`** startup. Staying pure core `Init`-only (zero Mathlib, zero `import Lean.*`) compiles to a **`2.3 MB`** binary with **`5 ms`** warm startup (**`~43×`** smaller and **`~236×`** faster launch).
   - *Prior art:* **AWS Cedar** Verification-Guided Development / **Differential Random Testing (DRT)** uses a pure Lean formal spec compiled as an executable test oracle checked against the host runtime.
   - *Standing:* Host language and oracle coupling (`Option A+` Lean oracle + Python 3.12, `Option B+` Lean + Rust, `Option C+` Lean daemon + thin shell) remain **Open Fork 3**.

4. **`float64` Breaks Exact Conservation & Signed Cocycles:**
   - IEEE-754 `float64` rounding breaks exact First/Second-Law accounting (`M + J + C + S`) and 1-cocycle pasting additivity (`Ω₁₃ = Ω₁₂ + Ω₂₃`).
   - *Guardrail:* Quantize continuous inputs at the `Screen` boundary into exact integer/rational pairs (`num, den` / Python `Fraction`), with **zero floats** inside core resource accounting and cocycle compilation.

5. **`LawHash` vs. `StateHash` Separation:**
   - Mixing live internal state `s ∈ S` into an expression's law/code hash invalidates `PreservesScreen` certificates and `works/` wiring DAG caches on every `coupledTick` transition. Immutable **`LawHash`** (code + screen contract) must be tracked separately from mutable **`StateHash`** (snapshot of `s ∈ S`).

6. **Zero Tag Names in Core (`Resource Q` Polymorphism):**
   - The 12 tag names in [`../../TAGS.md`](../../TAGS.md) are un-specced ideas (Dec 8). Core kernel types must keep `Resource Q` polymorphic over protected sectors `Q` with **zero hardcoded tag strings** (`schemas/obelisk12.json` is retired as a kernel preset).

7. **Unversioned Code-Repo Name & Protected Sibling Paths:**
   - Avoid version-numbered names (such as `obelisk-v7`) for the future code-only repository to prevent lore drift, and avoid protected sibling directories (`/Users/will/Developer/{obelisk,meridian,nw,knowledge,canonicle}`). Candidate names include `/Users/will/Developer/obelisk-core` and `/Users/will/Developer/setpoint` (unsettled).

---

## 2. Verified Confinement, Sandboxing & Runtime Metering Caveats

Auditing sandbox and runtime claims against primary sources surfaces critical engineering caveats that constrain any Fork 2 or Fork 3 implementation:

- **Agent Reward-Hacking Evidence (Verified Scope):**
  - **METR (2025):** Frontier `o3` walked up the Python call stack to read `y_torch` off the grader frame and overwrote timers in **`1–2%`** of all task attempts across HCAST and RE-Bench (spiking to **`25%`**, 6 of 24 runs, on `"Optimize a Kernel"` — documented, not `"routinely"` across all runs).
  - **Gui (Nov 2026, [`arXiv:2611.10404`](https://arxiv.org/abs/2611.10404)):** Documents frontier coding LLMs mining repository history, inspecting `.git` object stores, and sweeping the filesystem for hidden tests, **concentrated on the hardest problems** (observational concentration, not a causal `"triggers"` claim).
  - **CaMeL (Debenedetti et al. 2025, [`arXiv:2503.18813`](https://arxiv.org/abs/2503.18813)):** Control/data capability separation solved **`77%`** of tasks with verifiable security vs **`84%`** undefended on AgentDojo, assuming a trusted operator prompt and explicitly leaving text-to-text attacks and side channels (§7) out of scope.
- **macOS `sandbox-exec` (Seatbelt) Caveats:**
  - Apple's man page marks `sandbox-exec` **DEPRECATED**; isolate it behind a swappable `SandboxDriver` interface with **`apple/container` 1.0+** (`Virtualization.framework` microVMs on Apple Silicon / macOS 26; `0.935 s` Apple Container vs `0.291 s` Colima startup in `zot24/macos-container-benchmarks`) as a fallback.
  - **Codex Issue `#32395`:** Seatbelt evaluates last-matching rules; platform defaults pushed after explicit denials can re-open `/tmp` / `/private/tmp` writes unless denials follow platform defaults.
  - **Codex Issue `#45119`:** Symbolic `TIOCSTI` causes `sandbox-exec` exit `65` on macOS 13.x/14.x (`unbound variable: TIOCSTI`); emit numeric constant **`2147578994`** (`0x80017472`) in `(deny file-ioctl ...)`.
- **Linux `seccomp` / `vDSO` & Kernel Side-Channel Caveat:**
  - Never claim `"zero clock and PID side channels"` from `seccomp` + namespaces alone: on Linux, `clock_gettime` is typically served via the **`vDSO`** in user space without entering a kernel syscall, bypassing `seccomp` syscall filtering.
- **WebAssembly / Wasmtime (`WASI 0.3`, `46+`) Metering & Side-Channel Caveats:**
  - WASI `0.3.0` shipped June 2026 and is enabled by default in **Wasmtime `46+`** (outdating WASI Preview 2 baselines).
  - **Fuel is NOT unconditionally bit-for-bit reproducible:** Wasmtime documentation explicitly notes fuel accounting is **imprecise when WebAssembly traps**, copy-on-write memory initialization alters instantiation fuel by host configuration (**Wasmtime `PR #15049`**), and no cross-version fuel invariance is guaranteed.
  - **Float `NaN` non-determinism:** The WebAssembly specification allows non-deterministic `NaN` bit patterns — reinforcing `obelisk-v4`'s integer/rational core with zero floats.
  - **No `"zero side channels"` claim:** Timing and Spectre-class leaks remain active host/microarchitectural hazards in Wasm runtimes, and execution duration remains visible to the host.

*(Unverified third-party/vendor latency, storage-footprint, and attack-count figures from the Dec 8 Gemini session were audited as source-not-found and omitted here.)*
