# Brief: the brief as it reached session 22fdf85b (filed copy)

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory. Everything here is candidate mathematics; nothing is adopted.

Agent-written 2026-11-14 by Ratchet (subagent of the head session `b7231f99`), tracker #217. Filed after the fact: the run had no tracker issue or lead's brief at the time.

The brief is the first user message of the Claude Code session `22fdf85b` (line 8 of its transcript, `/Users/will/.claude/projects/-Users-will-Developer-obelisk/22fdf85b-72a2-48b8-9215-69812d8aba3b.jsonl`, not in the repository; timestamp 2026-11-14T07:53:02.422Z, message uuid `53ce0fd6-ef2d-47d6-8a48-f35fa76dd6bb`). It is one pasted block (the transcript wraps it in `<pasted_content>` marks), not Will's typed wording. Its text is, character for character, part of his Gemini advisor's reply at step 638 (2026-11-14T07:51:09Z) of the thread filed at `research/handoffs/gemini-thread-20261114/`; so it was drafted with that advisor and pasted by Will. The same brief, with a lead-in of his, appears in that thread at step 661 as what he gave another tool ("had grok run the research too"). sha256 of the message text below (UTF-8, as stored): aa02369bc3c2b0de7f7c716bd6829bf8a155c0565f8dd9fa3dfdc22031dc7bf9.

Verbatim, the whole message text:

````text


<pasted_content id="814a">
HARD OPERATING CONSTRAINTS (READ FIRST — ZERO EXCEPTIONS):
1. Another live Claude Code session is currently running in this repository and edits its own `MEMORY.md`.
2. Treat `/Users/will/Developer/obelisk` and `~/.claude/` memory files as 100% READ-ONLY. Do NOT edit, create, stage, or commit any file inside the repository or update `MEMORY.md`.
3. Write all scratch code, symbolic/numerical verifications, and markdown synthesis files ONLY inside `/tmp/obelisk-foundations-onslaught-20261114/`.
4. Follow `AGENTS.md` discipline: never confuse candidate mathematics with adopted theory, never smuggle in hidden assumptions ("vibes"), and prove or numerically verify every mathematical claim you make with independent checker scripts.

---

CONTEXT: WHAT HAPPENED TODAY (2026-11-13 to 2026-11-14) AND WHY YOU ARE HERE

1. **Why prior candidate dynamics failed:**
   - Earlier candidate simulations (`Join 1/2/3`, `Route A/C`) treated the exterior of the 45° `A`-cone as passive heat diffusion ("stuff filling cells") and collapsed the interior of the cone into a 1D Newtonian storage bucket per ring (`storeRate`), or tried to weld that bucket onto a single-qubit Bloch ball (`r <= 1`, which has no exterior `r > 1`).
   - That violated my actual statements in `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl`, and `research/history/decisions.jsonl`:
     - `W-018` / `W-090` / `W-101` (`decisions.jsonl` L186–L187): A cell is a fixed place (`"who ever said fills?"`), and calling cells "fixed" is in the physics sense a **coordinate transformation** where coordinates **fundamentally represent gradients of energy**.
     - `decisions.jsonl` L227, L256, L264, L294: The space is lattice coordinates characterized by **waves of charge/energy**, with **interior (`factspace`) and exterior (`expressionspace`) treated as two coupled field regimes meeting at the cone boundary**, and each cell emitting a **90° conical wave shadow** oriented relative to the `A`-cone.
     - `W-095` & `W-099`: Whatever energy the cone doesn't reflect, it absorbs, and absorbed energy is work that changes the interior structure (`W-095`). Interior compaction/content sets the outer field, while the **sharpness/gradient of the boundary** controls impedance mismatch (reflection vs. absorption). Meanwhile, `A` (`h = 1, r = 0`) is the strict vacuum state nothing lands on (`W-099`).
     - `decisions.jsonl` L435 (`dec-20261112-84cd99e6-msg-547`): The collision between what landing destroys—`(+,-,-,+)` squares and hidden loop circulations (`C-050`)—and the "there-and-back" round trip (`C-052`), and whether the internal field mixes killed internal loops back into the visible wave sector.

2. **Brand-new result just established in the other CC session (take as given):**
   - Swapping the trunk landing from `Two points` (1D horizontal + vertical ray casts, which diverge as `1/\rho` near `A`) to the **90° conical `Shadow` emittance**:
     1. **Eliminates the `Two points` grid-refinement drift** (`3.02 -> 2.86 -> 2.70 -> 2.53 -> 2.41` across grids `6..72`, caused by a spurious faint state clinging to the band next to `A`) and locks the least-gain threshold onto a **single grid-converged number (`2.92 to 3.06` across grids `24` and `48`)**.
     2. **Moves the lit state peak away from `A`** (from `0.89` at the apex band under `Two points` to **one-third to halfway down the cone [`0.82`]** under `Shadow`, dropping toward `A` and rim).
     3. **Leaves `Hidden information` (`Obelisk/HiddenInformation.lean`) open under `Shadow`**, because the old definition relied on two discrete landing points per cell rather than a continuous conical shadow operator.

3. **Independent zero-context convergence (`COMPLETE_CHAT_FOUNDING_ARCHIVE.zip`):**
   - In a separate cold chat (Nov 12–14) starting only from `"What is gauge field theory"`, I converged independently on the same architecture: a single-axiom portable world unit $\mathcal U = (\mathcal T, \mathcal M, \sigma, \partial\mathcal M)$, refusing Newtonian particles in favor of fields/solitons and Stokes boundary flux ($\int_M d\omega = \int_{\partial M}\omega$), Discrete Exterior Calculus ($d^2 = 0$), gauge connections $U_{ij}$ and loop holonomy $W_\square$, non-invertible interfaces (`SymTFT`), top-down **sociohydrodynamics** (Seara et al., *PNAS* 2025, Model B phase separation + hysteresis), and bottom-up **Wolfram minimal rules + Levin bioelectric target-pattern memory**.
   - Archive path: `/Users/will/Downloads/COMPLETE_CHAT_FOUNDING_ARCHIVE.zip` (fallback copy: `/Users/will/.gemini/antigravity/brain/ef4ca737-cfb2-4b47-bc5f-e711ed6a58af/.user_uploaded/media_1794642042166_2268d344.zip`).

---

PHASE 1: MANDATORY READ-ONLY INGESTION

1. Read `/Users/will/Downloads/COMPLETE_CHAT_FOUNDING_ARCHIVE.zip` (`FOUNDATIONS_RESEARCH_ARCHIVE/`):
   - `README.md`, `01_INTELLECTUAL_HISTORY/`, `02_THEORETICAL_FOUNDATIONS/` (all 9 files), `04_SYNTHESIS/`, and Turns 11–28 of `00_PRIMARY_RECORD/transcript_verbatim.md`.
2. Read the current Obelisk repo state (read-only):
   - `theory/CURRENT-POSITION.md` and `theory/APPROVALS.jsonl` (`W-082` to `W-104`)
   - `research/history/decisions.jsonl` lines 178, 186, 187, 227, 256, 264, 294, 428, 429, 435, 469, 472
   - `theory/proofs/lean/Obelisk/`: `WaveOnLattice.lean`, `FieldWave.lean`, `CheckWavesInsideCone.lean`, `CheckBalancedLoops.lean`, `CheckLoopSwitch.lean`, `CheckRoundTrip.lean`, `HiddenInformation.lean`, `SurfaceLoop.lean`, `Consequences.lean`, `ConeMirror.lean`, `ConeFolds.lean`.

---

PHASE 2: THE 5 BREAKTHROUGH TRACKS (VERIFY EVERY DERIVATION WITH PYTHON SCRIPTS IN `/tmp/obelisk-foundations-onslaught-20261114/`)

### Track 1: Discrete Exterior Calculus (DEC), Hodge Decomposition, and the New `Shadow` Hidden-Information Theorem
- Unify `WaveOnLattice.lean` (`rectInc φ` = `(+,-,-,+)` unit-square exterior derivative), `CheckWavesInsideCone.lean`, `HiddenInformation.lean`, and `CheckBalancedLoops.lean` with Archive Turn 13 (`DEC`, $d^2 = 0$, discrete Hodge decomposition $f = d_0\phi + \delta_2\psi + h$, plaquette holonomy $W_\square$).
- **Solve the open `Shadow` Hidden-Information problem just exposed today:**
  - Characterize the exact mathematical nullspace $\ker(\mathcal S_{\text{shadow}})$ of the 90° conical shadow landing operator $\mathcal S_{\text{shadow}}$ on `(r, h)` (which carries interval/cone shadows $[1-h, r]$ rather than 2 discrete points).
  - Prove how `(+,-,-,+)` plaquette curls / 2-cochain loop circulations (`C-050`) interact with $\mathcal S_{\text{shadow}}$, and construct the minimal interior–exterior round-trip operator (`C-052`) that mixes hidden internal loop circulation back into the visible wave sector over multiple ticks.

### Track 2: Coupled Two-Field Dynamics (`Factspace` $\leftrightarrow_\Sigma$ `Expressionspace`) & Self-Limiting Wave Impedance (`W-095`)
- Replace the 1D boundary bucket (`storeRate`) with a **genuine 2D axisymmetric interior field (`factspace`, $r < 1 - h$)** coupled across the $45^\circ$ cone interface $\Sigma$ ($r = 1 - h$) to the **exterior field ($r > 1 - h$)** using the `Shadow` coupling profile.
- Formulate and test both:
  1. A **2D cylindrical `FieldWave` / Dirac-telegrapher walk** (extending `Obelisk/FieldWave.lean` across the cone interface $\Sigma$).
  2. A **dispersive / phase-field hydrodynamic continuum PDE** (`Navier–Stokes–Korteweg` or `Gross–Pitaevskii / Ginzburg–Landau`) where the boundary is a self-formed $\tanh$ gradient layer of thickness $L(h)$.
- **Derive and verify numerically:**
  - Using exact Epstein $\tanh$-layer wave reflection $R(k_{\text{in}}, k_{\text{out}}, L)$ and Stokes flux conservation ($R + T + A = 1$), prove how absorbed energy $A$ doing structural work on the interior field shifts $(k_{\text{in}}, L)$.
  - Prove the exact feedback sign ($\partial R / \partial E_{\text{in}} > 0$) that produces **intrinsic self-throttling saturation, multistability, and hysteresis** from wave reflection alone—with zero hand-coded `storeRate` caps.
  - Connect the cone interface $\Sigma$ to Archive Turn 14’s **non-invertible symmetry / defect algebra** ($\mathcal D \otimes \mathcal D = \mathbf 1 \oplus \eta$), proving why the exterior field is a non-invertible projection/reflection of interior `factspace`.

### Track 3: Rotational Tension, Vortex Vacuum at `A` (`W-099`), and Open-Exterior Confinement ($\mu = 0$)
- By Derrick’s theorem and Rellich’s theorem, static scalars and plain free waves cannot self-trap in open space without walls or artificial bulk loss $\mu > 0$.
- **Prove and simulate in cylindrical `(r, h, \phi)` coordinates:**
  1. Show how **azimuthal phase winding ($e^{im\phi - i\omega t}$) / vorticity** stabilizes a self-bound core + exponentially decaying $K_m(\kappa r)$ exterior tail at **strictly conserved norm ($\mu = 0$)**.
  2. Show how the centrifugal/vortex barrier $m^2/r^2$ + `Shadow` geometry forces field density to vanish identically at the apex $A$ ($r \to 0, h \to 1$), deriving `W-099` (`A` as strict vacuum) and matching the `Shadow` mid-cone peak (`1/3 to 1/2` down the cone) from first principles.
  3. Derive the **Zel'dovich rotational superradiance** ($\omega < m\Omega$) threshold across the absorbing (`W-095`) cone boundary and test whether it governs the macroscopic switch.

### Track 4: Sociohydrodynamics (`Top-Down`) $\times$ Levin Bioelectric Target Memory (`Bottom-Up`) $\to$ Formalizing Agents (`W-054`), `L2` (`W-082`), and `L3`
- Bridge Archive Turns 2, 18–19 (`Seara et al., PNAS 2025` Model B utility closure + hysteresis from memoryless cells), and Turn 24 (`Levin` gap-junction bioelectric network holding a target pattern attractor) directly to Obelisk’s approved primitives:
  1. Formalize an **Obelisk agent (`W-054`: attractor moving cells toward a target pattern $\sigma_*$ and back when disturbed, not itself a cell)** as the **non-equilibrium target potential / gauge connection $U_{ij}$**.
  2. Formalize **`L2` (`W-082`: existential salience / friction toward `A`, high even under opposition)** as the **coupling scale $J_{ij}$ / active mobility**, strictly orthogonal to **alignment (`L3` / gauge holonomy $\mathcal C_{ijk} = 1 - \frac{1}{d}\operatorname{Re}\operatorname{Tr}(U_{ij}U_{jk}U_{ki})$ or residual departure)**.
  3. Build a runnable simulation demonstrating how **memoryless fixed-place cells (`W-090`)** store collective history/trace (`S47/S54`) purely in the **phase-boundary configuration and loop holonomy** (hysteresis loop).

### Track 5: Predictive Sufficiency (`S54` / Archive Turn 25) & Cross-Model Disagreement $D(t)$
- Connect `S47/S54` (*"requires predictive sufficiency"*) to Archive Turn 25 ($P(Y_{t+\tau}\mid Z_t) \approx P(Y_{t+\tau}\mid \mathcal H_t)$) and Turn 19–20 (cross-model disagreement $D(t)$).
- Prove and numerically test on the coupled cone-field model whether the boundary/interior summary state $Z_t$ is a predictive-sufficiency bottleneck for the macro-switch, and whether disagreement $D(t)$ across distinct coarse-grainings (density vs. loop-vorticity vs. boundary flux) spikes as an invariant early-warning signal right at the `~2.95` `Shadow` threshold.

---

DELIVERABLES (ALL IN `/tmp/obelisk-foundations-onslaught-20261114/`):
1. `00_EXECUTIVE_BREAKTHROUGHS.md` — Direct synthesis of exact theorems, equations, and numerical results across Tracks 1–5.
2. `01_DEC_HODGE_SHADOW_KERNEL.md` + `track1_verify.py`
3. `02_COUPLED_CONE_INTERFACE.md` + `track2_verify.py`
4. `03_VORTEX_VACUUM_SUPERRADIANCE.md` + `track3_verify.py`
5. `04_SOCIOHYDRO_LEVIN_AGENTS_L2.md` + `track4_verify.py`
6. `05_PREDICTIVE_SUFFICIENCY_DT.md` + `track5_verify.py`
7. Run independent adversarial checker subagents on all 5 verification scripts before reporting back.
</pasted_content id="814a">

````
