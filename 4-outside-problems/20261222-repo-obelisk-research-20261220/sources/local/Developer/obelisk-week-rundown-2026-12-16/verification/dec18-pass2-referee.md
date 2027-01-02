# Dec 18 Pass 2 Read-Only Referee Audit (New Results 04:40–05:57 CST)

**Date:** 2026-12-18 (05:58 CST)  
**Method:** Strictly read-only audit on frozen copies in `/tmp/dec18-pass2/` (**4,069 files**, 97.08 MB, `0` changed / `0` missing on final hash check; zero writes to `obelisk-v7`, `obelisk-v6-wt`, `obelisk-frontier`, `obelisk-v7-ship`, or `~/.codex`; zero `lake` builds; zero live `lean` invocations while system load was `~10.6`). Cross-referenced against Pass 1 ([dec18-frontier-referee.md](dec18-frontier-referee.md)).  
**Global Lean hygiene scan across all 619 copied `.lean` files:** `0` occurrences of `sorry`, `admit`, `axiom`, `unsafe`, `extern`, `implemented_by`, or `sorryAx` in source code. Only one legacy unimported replay fixture (`admissible-operations/blocking/replay/supply/Interference.lean`) contains `native_decide`.  
**Global saved-log error/axiom scan:** Out of **1,516** `#print axioms` lines audited across all Pass 2 logs, **1,514** are strictly within `[propext, Classical.choice, Quot.sound]` (or empty), and **2** flagged `sorryAx` — both inside an active `EXIT:1` build in `lanes/c76fusion/step-02-table/BoundaryProducts.lean.out` (Item 3a below).

---

## Section A — Frontier Board Updates (`/Users/will/Developer/obelisk-frontier/lanes`)

### 1. `lanes/backreaction`: `LinkedTriangle.lean`, `MinimalScalar.lean`, `QuantizedBackreaction.lean`, `REPORT.md`, `step-01-pareto/`
- **Verdict:** **Holds with a stated fix** (refresh stale `.lean.out` receipts after the `05:45` import/docstring edits).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:*
    - `LinkedTriangle.lean` (386 lines): proves `Z + E_ab + E_bc + E_ca = N + 2C` (`identity_nat`, `identity_int`), pairwise-marginal collision witness `{(0,0,0),(0,1,2),(1,0,2),(1,1,0)}` vs. `{(0,0,2),(0,1,0),(1,0,0),(1,1,2)}`, `marginals_plus_C_recovers_Z`, and `pairwise_marginals_not_recovers_Z` via `Obelisk.recovery_iff_constant_on_fibres` and `Forcing.missing_is_cohen`.
    - `MinimalScalar.lean` (565 lines): drops unused `Obelisk.Recovery`; proves `golden_run_formula`, `equalLenFutureInv_characterization`, `rootBalance_characterization`, `nonMarkovWitness_separates`, and `contCount_eq_fib`.
    - `QuantizedBackreaction.lean` (688 lines): proves `mem w ≤ (1/2)^|w|` and `≤ (1/2)^(2^|w|)` for nonempty `w`, mean movement `≥ (η/2) T` under any rational pseudometric keeping one-bit extensions `η`-apart, quantized work `≥ η T` under `η ≤ |mem w - mem (b::w)| ∨ η ≤ 4 * inact w b`, and slot-packing bound `(floor(2R/η)+1)^K`.
  - *Computed & written (`step-01-pareto/`):* GHZ quartic split identity $\sum_{i<j} C_{ij}^2 = 4S + \text{sign-blind}$ checked on all 64 ($n=4$) and 1,024 ($n=5$) patterns; hill-climb / log-weight search for diamond-free dominance.
- **Hidden / vacuous / smuggled hypotheses:** None (`t_6f114511` removed dead imports and fixed the quantized-work docstring to state `η ≤ 4 * inact w b` rather than `inact ≥ η`). **Receipt catch:** all three `.lean` files were modified at `12-18 05:45:37–38`, while `*.lean.out` (`12-17 22:54–23:04`) and `step-01-pareto/*.lean1.out` (`12-18 00:31–00:33`) were not overwritten after the `05:45` recompile.
- **Headline vs. proved:** Matches.
- **Independent Python check:** Verified `LinkedTriangle` identity $Z + E_{ab} + E_{bc} + E_{ca} = N + 2C$ and confirmed the two 4-triple witnesses have identical sorted pairwise marginal multisets on all three pairs, `(E_ab, E_bc, E_ca) = (2, 1, 1)`, and `(C, Z) = (1, 2)` vs. `(0, 0)`.
- **Fix:** Re-save fresh `*.lean.out` files (and reseal `step-01-pareto/` receipts if desired) so receipt mtimes strictly follow the `05:45` source edits.

---

### 2. `lanes/dyadic`: `step-01-imbalance-two` (`RademacherFourth.lean` + SO(14) certs) through `step-05-rank2`
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `step-01-imbalance-two/RademacherFourth.lean` (fresh `.lean.out` `00:28:36` vs `.lean` `00:28:22`, 8 axiom prints, all standard): proves `moment2_eq_normSq`, `hypercube_square_matches_fourth_scale` (linking to `Obelisk.CliffordCube.action_square`), `moment4_eq_three_two` ($3(\sum \lambda^2)^2 - 2\sum \lambda^4$), `fourth_le_nineteen_sevenths` ($\le \frac{19}{7}(\text{moment2})^2$), and sharp witnesses (`equal_weights_attain`, `one_weight_attains_lower`).
  - *Computed & written:*
    - `step-01-imbalance-two`: chirality-extended three-copy dual certificates closing seven-mode imbalance-2 pairs `(4,6) ≤ 32`, `(5,7) ≤ 83/2`, `(6,8) ≤ 52` (0 exact residual), plus closed route showing the `19/7` Rademacher fourth-moment cut does not cut the 6 open SO(14) extremals.
    - `step-02-binding`: exhaustive coordinate excess $\le 8$ on all 635,376 even 4-sets and 7,624,512 even 5-sets of the 7-cube; bilinear Gram eigenvalue bound $\lambda_{\max}(H_A) \le 2\,\mathrm{rank}(A)$.
    - `step-03-mode-pairs` & `step-04-diagonal`: scalar inequality $(\sum \mu_t - 4)_+ \le \frac{1}{6}\sum_{t<s} \mu_t \mu_s$ on $[0,2]^7$ and rank-4 to rank-2 counting identity $\sum_{p<q}\mathrm{cross}(P_{pq}) = \mathrm{cross}(A) + 2D$.
    - `step-05-rank2` (**closed route**): refutes the rank-2 mode-cross cap of `8` via the orthonormal plane $\mathrm{span}\{(|000\rangle+|011\rangle)/\sqrt{2},\,(|101\rangle+|110\rangle)/\sqrt{2}\}$ attaining `cross = 12`.
- **Hidden / vacuous / smuggled hypotheses:** None. Every open step and closed route is recorded cleanly.
- **Headline vs. proved:** Matches completely.
- **Independent Python check:** Built explicit $8 \times 8$ Jordan–Wigner Majoranas for 3 modes and computed $\sum_{t<s,\epsilon,\delta}\|P\gamma_{t\epsilon}\gamma_{s\delta}P\|_{\mathrm{HS}}^2$ on the `step-05-rank2` counterexample plane: exact `cross = 12.000000`, confirming the refutation of cap 8.

---

### 3. Frontier Follow-Ups: `lanes/c76fusion/step-02-table/BoundaryProducts.lean` (3a) & `lanes/horizon/ParityWynerUnique.lean` (3b)
- **Verdict:**
  - **3a (`BoundaryProducts.lean`): Hold — active compile error / `sorryAx` in saved `.out` (live edit in progress).**
  - **3b (`ParityWynerUnique.lean`): Holds cleanly.**
- **Kernel-checked vs. computed vs. written:**
  - *3a (`BoundaryProducts.lean`):* Pass 1 flagged 55 uncompiled lines (L1158–1212). Those 55 lines **did** compile cleanly in the `05:55:02` run (`guarded_q8_four_squares`, `table_splits_transport_does_not`, etc., standard axioms only). **However**, an active session appended lines 1238–1261 (`quaternion_mul_is_gmul`, `dihedral_iso_opD8C2`), which failed with **9 Lean errors (`EXIT:1`) and injected `sorryAx`** on both theorems at `05:55:02`; the file was edited again at `05:56:25` and `05:57:41` with a 0-byte `BoundaryProducts.lean.out` currently mid-compile, and `receipts.sha256` is still from `01:14:14`.
  - *3b (`ParityWynerUnique.lean`, 31 KB, fresh `.lean.out` `00:47:35` vs `.lean` `00:46:34`, 13 axiom lines, all standard):* Imports `ObeliskV6.Analysis.Games.ParityWynerTangent` directly and closes the remaining paper-only uniqueness claims from `parity-wyner.tex`: `unique_tangent`, `wyner_explicit_unique`, `g_eq_kappa_iff`, `wyner_strict_fixed_suboptimal`, `cand_unique_below`, `decomp_unique_below`, `wyner_two_lt`, `wyner_lt_endpoint`, plus concrete witnesses `witness_unique_root` ($n=3$) and `witness_strict_half` ($\lambda = 1/2$).
- **Hidden / vacuous / smuggled hypotheses:** None in `ParityWynerUnique.lean` (strong, non-vacuous closure). `BoundaryProducts.lean` is currently broken/in-flight at its tail.
- **Headline vs. proved:** `ParityWynerUnique.lean` matches 100%; `BoundaryProducts.lean` cannot be marked proved until the live edit exits `0` with zero `sorryAx` and refreshes `receipts.sha256`.
- **Independent Python check:** Independently solved $H(3, a) = a f_N'(a) - 3 f_N(a) = 0$ on $(0, 1)$, confirming the unique root $a^* \approx 0.9480592069$ ($H(3, a^*) = 0.00$).
- **Fix:** Wait for `BoundaryProducts.lean` to finish compiling with `EXIT:0`, confirm zero `sorryAx`, and regenerate `receipts.sha256`. `ParityWynerUnique.lean` is ready to land immediately.

---

## Section B — New Mathematics Results (`obelisk-v6-wt`, 05:08–05:55 CST)

### 4. `01a2673d` — The Four-Edge Star Theorem (`relationship-quotient/obelisk-lcs-reduction/eight-rows/four-edge-star`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `Probe.lean` (251 lines, 70 decls, fresh `Probe.log` with 58 axiom lines, all standard): proves algebraic involution/commutation lemmas (`forced`, `isolate`, `own`, `relation`), finite recovery collisions (`collision`, `undo`, `repair`, `compiled`, `lostSign`, `restoreSign`).
  - *Written & computed:* `Proof.md` (16 KB) proves $d_{\mathrm{unitary}} = d_{\mathrm{Pauli}} = 8 \min_{L, U} 2^{r(L,U) + \epsilon(L,U)} \le 64$ (possible finite minima `{8, 16, 32, 64}`) for every solvable 8-equation binary LCS in the split exterior regime (5-row odd pentagram, private `a, b`, no private `c`, both `ac`/`bc` exteriors, unmarked holes exactly the 4-edge star `01, 02, 03, 04`). `solve.py` constructs explicit Pauli witnesses; `SHA256SUMS` has `162 ok / 0 bad` on all copied files.
- **Hidden / vacuous / smuggled hypotheses:** None. `README.md` and `Proof.md` explicitly state that the main dimension-equality theorem is a written deduction (not mechanized in Lean), that replacement allows variable reassignment, and that non-star hole placements and unrestricted 8-equation systems remain open.
- **Headline vs. proved:** Matches cleanly.
- **Independent Python check:** Executed `solve.py '[[0],[0,4],[0,4],[0],[2,4],[1,4],[3,4],[2],[3],[3]]'` in `/tmp` — exited `0`, confirming the three-row conflict (`r = 2, extra = 1`) and outputting an explicit `dim = 64` Pauli witness.

---

### 5. `01a2834e` — Sharp $1/e$ Bound for Coherent Superpositions (`public-record-magic-limit/.../extremal/returns/prefix/simultaneous`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `Probe.lean` (322 lines, fresh `audit.txt` + `probe.txt`, 26 axiom lines, all standard): proves the real-analytic support inequalities (`residual`, `potBound` for $x^2/(1+x)$, `posterior`, `overlapBudget`, `clipping`, `thinning`, `replaceFactor`) cited by name in `Proof.md`.
  - *Written & computed:* `Proof.md` (17 KB) proves that for all density matrices on the odd-$r$ component with expected defect $D(\rho) = r\,\mathbb{E}_i \mathrm{Tr}(\rho n_i) \le C(\log r)^\gamma$ ($0 < \gamma < 1/10$), and more generally states supported near $\exp(O(M(\log r)^\gamma/r))$ binary strings with arbitrary entanglement and complex phases, $\limsup \sqrt{r}\,\mathbb{E}_e|\langle P_e\rangle| \le e^{-1/2}$ and $\limsup W(\rho) \le 1/e$ (sharp already for a single reference).
- **Hidden / vacuous / smuggled hypotheses:** None. `README.md` and `Proof.md` clearly state *"The unrestricted constant remains open"* and *"This is a written proof; Probe.lean checks the lemmas identified by name."*
- **Headline vs. proved:** Matches cleanly.
- **Independent Python check:** Verified `pot(x) = x^2/(1+x)` satisfies $0 \le \mathrm{pot}(x) \le x$ and `audit.txt` reports `PASS 24 new theorems and lemmas, 2 imported checks, standard axioms only`.

---

### 6. `01a26738` — The Four Prefix Theorem (`lowrank-three-reduction/field-membership`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `Probe.lean` (70 lines, fresh `lean.txt`, 7 axiom lines, all standard): proves ONLY finite recovery / integer summation helper lemmas (`irredundant`, `decision_future`, `bit_iff`, `shift_bound`, `four_prefix`).
  - *Written & computed:* `README.md`, `pair.md`, `budget.md`, `audit.md`, `replay.py`, `checks.txt` (`481 ok / 0 bad` in `SHA256SUMS` on copied files): closes the `.36717` failed tetrahedron gap at its prescribed normalized logarithmic reservoir field uniformly over arbitrary complex relative eigenvectors, extending certified $F \le 0$ into a region of unequal parity spectra.
- **Hidden / vacuous / smuggled hypotheses:** None. `audit.md` explicitly guards against reversing mixture/prefix quantifiers and states *"The Lean file only covers the discrete port, integer prefix summation, and integer robustness implications... The unrestricted three-mode constant remains open."*
- **Headline vs. proved:** Matches cleanly.
- **Independent Python check:** Verified `checks.txt` (`interval audit and render checks passed`) and `lean.txt` (0 non-standard axioms).

---

### 7. `01a26807` — The Forty Product Gap Theorem (`cut-recovery/.../five-walk/own-hull`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `Probe.lean` (89 lines, fresh `lean.log`, 10 axiom lines, all standard): proves finite algebraic/recovery helpers (`parity_obstruction`, `support_floor`, `jump`, `no_plane`, `fifteen`, `odd_cube`, `future`, `two_terms`).
  - *Written & computed:* `Results.md` (25 KB), `example.json`, `verify.log`, `audit.log` (`entries, subspaces 957 14310`), `SHA256SUMS` (`81 ok / 0 bad`): eliminates the preselected affine-parent assumption from the universal spectral obstruction on $K_{11}$ (retaining verified interval $2^{30} \le N(11) \le 3 \cdot 2^{29}$) and constructs an explicit partial-$K_{11}$ example where nonlinear menus beat affine competitors inside their own affine hull by a factor of 4.
- **Hidden / vacuous / smuggled hypotheses:** None; `Results.md` states *"The unrestricted decision remains open."*
- **Headline vs. proved:** Matches cleanly.
- **Independent Python check:** Checked `SHA256SUMS` (`81 ok, 0 bad`, only the skipped `.glb` binary absent from our filtered copy) and `Probe.lean` axiom list.

---

### 8. `01a283f2` — `fourth-moment-all-n/nine-ten` (Spectral Gaps at $S \ge 79$)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:*
    - `Probe.lean` (236 lines, fresh `lean.txt` `05:54:18`, 20 axiom lines, all standard): proves directional exchange equivalences (`directional_iff`, `transfer`, `charged`, `noDecoder`, `oneBit`, `exampleBound`, `continuation`, `mixture`, `lineExchange`).
    - `Charges.lean` (138 lines, fresh `charges.txt` `05:56:24`, 16 axiom lines, all standard): proves `eliminate` and the concrete charged-contradiction exclusions `test100_false`, `test101_false`, `test102_false`, `test103_false`, etc.
  - *Computed:* `checks.txt` (`05:55:21`) & `audit.txt` (`05:56:00`): 9+10 Walsh exchange + strict exchange + 84 determinant blocks pass on both controls; neighboring certificates force both spectral gaps at $S \ge 79$ (`gap1 ≥ 59419/1000000 = 0.059419` around `28/5`, and rank-10 `gap2 ≥ 549/500000 = 0.001098` around `616/125`).
- **Hidden / vacuous / smuggled hypotheses:** None (as with `directional-exchange-lift`, Clifford matrix reductions remain Python/written while the exchange identities and charged contradictions are in Lean; note session is still actively testing below `79`).
- **Headline vs. proved:** Matches cleanly.
- **Independent Python check:** Verified both exact rational gap intervals in `Fraction` arithmetic: `557811/100000 < 28/5 < 5637529/1000000` (gap `59419/1000000`) and `4927613/1000000 < 616/125 < 4928711/1000000` (gap `549/500000`).

---

### 9. `01a2847e` — `multi-cut-complexity/.../s4-compose/joint54`
- **Verdict:** **Holds with a stated fix** (working computation without a written report or Lean proof yet; session still active).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* None (0 `.lean` files).
  - *Computed:* `sieve.log`, `direct.log` (3.0 MB), `res.out` (128 KB), `native.log` (`native unions 34953 through four 1409`), `controls.log` (`675 452`). Session message reports all six marked patterns fail via moments through order 4 (296,624 of 296,832 branches rejected symbolically; remaining 208 from 8 charts of pattern 32).
  - *Written:* No `README.md` or `REPORT.md` written yet in `joint54/`.
- **Hidden / vacuous / smuggled hypotheses:** Cannot independently audit the exact symbolic rejection predicates until a `REPORT.md` and replay manifest are written.
- **Headline vs. proved:** Plausible working computational milestone (consistent with `joint83/{five,six}`), but not yet packaged as a self-contained reproducible artifact.
- **Fix:** Wait for `01a2847e` to write `REPORT.md`, `replay.sh`, and `receipts.sha256` before freezing or citing the `296,624 / 296,832` count.

---

## Section C — New Core Program Results (`obelisk-v6-wt` & `obelisk-v7-wt`, 05:41–05:55 CST)

### 10. `01a266e7` — The Common Reference Theorem (`SignArrow-3e80/.../reference`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* Combined `SharedReference.lean` (exact SHA-256 `5e6a72fdf7dab5b9…` matches `Audit.md` byte-for-byte; `BoundaryLaw` 727 frozen proofs + `Reference` 120 new proofs = **847 proofs, 858 axiom reports**, all standard or empty; `Probe.log`, `Reference.log`, `recheck.log`: *"Standalone proof reproduced. Full replay passed."*). Proves on $P = \mathbb{Q} \cup \{\infty\}$ with harmonic exchange $s_{ab}(x)$ and frame group $G$ that two disjoint unlabelled port sets (6 ports vs. 7 ports) can each reconstruct the entire shared reference frame, while adding one more relative placement destroys universal common access (loss from 1 bit to infinitely many frames) even though the pair together still determines everything.
  - *Computed:* `audit.log` verifies 108 paired finite cases across both Obelisk engines (`obelisk-core` and `obelisk-local`) with matching finite minima; `SHA256SUMS` has `78 ok / 0 bad` on copied files.
- **Hidden / vacuous / smuggled hypotheses:** None. `Audit.md` cleanly documents the split between `SharedReference.lean` and the native finite checks.
- **Headline vs. proved:** Matches completely.
- **Independent Python check:** Confirmed live `SharedReference.lean` SHA-256 matches `Audit.md` (`5e6a72fdf7dab5b988a42858963191efcf71291cfd8eb2e8117bee6aa59402c3`) and audited `recheck.log`, `audit.log`, and `Probe.log`.

---

### 11. `01a2823d` — Exact Recognition Theorem (`obelisk-v7-wt/topological-twist/research/v7/topological-twist`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `RefResult.lean` (10.9 KB) plus the `Axis*.lean` suite (`AxisAlign`, `AxisAny`, `AxisBands`, `AxisContact`, `AxisFreedom`, `AxisMotion`, `AxisProbe`, `AxisResult`, `AxisRun`, `AxisSharp`, `AxisSignal`, `AxisWitness`, etc.) — `verify.txt` (135 KB, fresh `05:50:54` vs `RefResult.lean` `05:48:35`) contains **1,196 `#print axioms` lines with `0` non-standard axioms**. Proves on the 16-state return (`FacePoint.lean`) that the radial and vertical setpoints coincide iff every reference compatible with two preparations on either arm accepts the history, and that the exact recognition data equals the continuation-determination data (while a single compatible reference can give a false positive).
  - *Computed:* `references.py` + `obelisk.binary-sign/1.0.0` (21 receipts, 92 finite decisions, 12 band cases).
- **Hidden / vacuous / smuggled hypotheses:** None; fixed chart and 16-state return model are explicitly declared in `References.md`.
- **Headline vs. proved:** Matches cleanly.
- **Independent Python check:** Audited all 1,196 axiom lines in `verify.txt` (`bad = 0`) and verified fresh timestamps.

---

### 12. `01a288f0` & `01a26830` — `participation-trace/regrowth` (+ `loose/`, `distinct/`, `middle/`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* Six Lean modules audited in fresh `audit.log` (`05:56:04`, **87 theorems total**, all standard axioms): `Probe.lean` (34, fresh `lean.log`), `Halves.lean` (11, fresh `halves.log`), `Relay.lean` (10, fresh `relay.log`), `Boundary.lean` (8, fresh `boundary.log`), `Clone.lean` (7 — proves copying a participant preserves every yes/no walk answer at every length, explaining why the minimum-size assumption is needed for headcount recovery), and `Cells.lean` (17, fresh `cells.log`).
  - *Computed (`loose/`, `distinct/`, `middle/`):* **The Distinct Endpoints Theorem** (even with empty/repeated newborn neighborhoods and diagonal observations removed, Boolean walks of lengths 2–4 between distinct survivors uniquely recover the minimum simple graph completion in all 4 supplied phases; 175,498 link patterns checked by two independent searches) and **The Incompatible Walks Theorem** (phase 3: all 10 pairwise mergers of the 5 anchors force a forbidden walk).
- **Hidden / vacuous / smuggled hypotheses:** None. `Clone.lean` directly formalizes the exact boundary of the minimum-population assumption.
- **Headline vs. proved:** Matches cleanly.
- **Independent Python check:** Verified all 6 individual `.log` files match fresh timestamps and standard axioms only, plus `audit.log` summary (`87` theorems).

---

### 13. `01a281f5` — `odd-routing/extension` (`Choice`, `Encounter`, `Mirror`, `Handoff`, `Probe.lean`)
- **Verdict:** **Holds with a stated fix** (remove stale intermediate error log `hand.log`; keep operational continuation assumption explicit in headline).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `Cell.lean`, `Move.lean`, `Opening.lean`, `Parity.lean`, `Choice.lean`, `Circuit.lean`, `General.lean`, `Sensors.lean`, `Encounter.lean`, `Mirror.lean`, `Handoff.lean`, collected in `Probe.lean` (`05:39:29`) with fresh `proof.log` (`05:39:30`, **52 axiom lines, `bad = 0`**). Proves that under operational continuation (a stored contribution has the same effect whether delivered together or in parts), one crossed encounter on two vacancies forces the relative order of composition without introducing an independent orientation, visible through which participant retires (`Encounter.order`, `Handoff.oldOrNew`, `Mirror.reverseProduct`).
  - *Computed:* `checks.log`, `fresh.log`, `replay.log`, `search-replay.log` (all 384 admissible regroupings separate the two relative orders).
- **Hidden / vacuous / smuggled hypotheses:** None hidden; `README.md` states the operational continuation condition upfront. **Log hygiene catch:** `hand.log` (`05:38:59`) is a leftover intermediate Lean error log from 6 seconds before `Handoff.lean` was fixed (`05:39:05`) and compiled cleanly into `proof.log` (`05:39:30`).
- **Headline vs. proved:** Matches when conditioned on the operational continuation law.
- **Fix:** Delete stale `hand.log` before archiving.

---

### 14. `01a26d94` — `admissible-operations/blocking` (`Probe.lean`, `RESULT.md`, `check.log`)
- **Verdict:** **Holds** (exclude legacy `replay/supply/Interference.lean` which uses `native_decide`).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `Probe.lean` (551 lines, 38 theorems, fresh `check.log` `05:48:17` vs `.lean` `05:48:15`, **39 axiom lines, `bad = 0`**): proves `Blocking.realizes`, `Blocking.self`, `Blocking.restore`, `Blocking.rigidity`, `Blocking.equivalence` — showing that under symmetric alternating compatibility `B`, XOR exchange makes an actor's distinct-rival blocking capacity equal its own charge, with the explicit converse proved in Lean.
  - *Computed:* `audit.log` & `extension.log` (finite enumeration across `1,475,789,056` laws / `2,151` profiles / `119` represented laws / `1` self law; all 14 rival contacts essential).
- **Hidden / vacuous / smuggled hypotheses:** None in `Probe.lean`. (Legacy `replay/supply/Interference.lean` has `native_decide` and is not imported by `Probe.lean`.)
- **Headline vs. proved:** Matches cleanly.
- **Independent Python check:** Audited all 39 axiom lines in `check.log` (`bad = 0`) and confirmed fresh timestamp.

---

### 15. `01a288e6` (`wave-function-01a288e6/agreement`) & `01a288f9` (`wave-function-01a288f9`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *`01a288e6/agreement`:* `Probe.lean` (727 lines, 48 theorems, fresh `lean.log` `05:48:33`, **50 axiom lines, `bad = 0`**): proves the agreement law cannot be forced from static Obelisk primitives alone via explicit monotone calibration countermodel $u$ vs. $(169u + 20u^3)/189$ on the same setpoint depth $(2 + \cos t)/4$, and reduces agreement to a continuation admissibility condition (`ExchangeReduction.coordinates`, `reduction`, `comp`, `circle`, `future`). `rival.log` checks exact rational gaps (`230/3969`, `460/3969`, `920/3969`) and both native engines (`SHA256SUMS` clean).
  - *`01a288f9`:* `Probe.lean` (746 lines, 85 decls, fresh `lean.log` `05:54:48`, **48 axiom lines, `bad = 0`**): extends the same Lean spine to prove two exact readings recover the curve while every single reading admits a collision counterexample (`exact.log` verified by both engines).
- **Hidden / vacuous / smuggled hypotheses:** None; `01a288f9` explicitly notes why finite-sample lab estimates do not certify exact equality.
- **Headline vs. proved:** Matches cleanly on both.
- **Independent Python check:**
  - Verified $(169u + 20u^3)/189$ is strictly increasing on $[-1, 1]$ (derivative $(169 + 60u^2)/189 > 0$) and fixes $\{-1, 0, 1\}$.
  - Recomputed both convex-mixture collisions from `01a288f9/exact.log` in exact `Fraction` arithmetic: $\frac{5}{14} h_3 + \frac{9}{14} h_5 = (2/3,\, 5849/6561)$ collides with $h_1 = (2/3,\, 1/9)$ on column 1; $\frac{34}{115} h_1 + \frac{81}{115} h_5 = (62/69,\, 529/729)$ collides with $h_3 = (2/27,\, 529/729)$ on column 2.

---

### Active / Still-Running Sessions (Not Yet Frozen for Final Audit)
Five additional sessions were actively writing files at `05:53–05:55 CST` and should be audited once idle:
- `repair-lattice` (`FinalEdges.lean`, `Edge30.lean`, `Edge31.lean`, `SixteenRules.lean`, `Sixteen.lean`, `Thirteen.lean`, `UsefulSlots.lean`),
- `01a2826c` (commuting rival matching quaternion visible order signal; adding double-coupling test),
- `01a2677b` (`rank6-twentynine/kernel-cover/minus18` uniqueness search),
- `01a2820c` (erasing projections/boundary on dense meridian) & `01a26755` (`exchange-visibility/ruler-calibration` shared-control overlapping pairs),
- `01a28816` (`nist-recovery/.../repairs` NIST quadratic polynomial repairs — classical controls matched minimum at lower cost).

---

## Summary Table (Pass 2 — Items 1–15)

| # | Item | Verdict | Scope (Kernel vs. Computed/Written) | Fix Required |
|---|---|---|---|---|
| 1 | `lanes/backreaction` (`LinkedTriangle`, `MinimalScalar`, `QuantizedBackreaction`) | **Holds with a stated fix** | All 3 Lean files sound (standard axioms); GHZ quartic in Python/written | Refresh `*.lean.out` mtimes after `05:45` edits |
| 2 | `lanes/dyadic` (`RademacherFourth.lean`, SO(14) certs, `step-05-rank2`) | **Holds** | `RademacherFourth.lean` (8 thms, fresh) in Lean; imbalance-2 certs & rank-2 `cross=12` refutation in Python/written | None |
| 3a | `lanes/c76fusion/step-02-table/BoundaryProducts.lean` | **Hold (broken tail / live compile)** | L1–1212 compiled cleanly; L1238–1261 failed (`EXIT:1`, `sorryAx`), mid-recompile at `05:57` | Wait for `EXIT:0` with zero `sorryAx`; refresh `receipts.sha256` |
| 3b | `lanes/horizon/ParityWynerUnique.lean` | **Holds** | 13 theorems fresh & sound (closes all `parity-wyner.tex` uniqueness claims in Lean) | None |
| 4 | `01a2673d` Four-Edge Star Theorem (`four-edge-star`) | **Holds** | Main $d_{\mathrm{unitary}} = d_{\mathrm{Pauli}} \le 64$ proof written + `solve.py`; `Probe.lean` checks 58 algebraic/recovery lemmas | None |
| 5 | `01a2834e` Sharp $1/e$ Bound (`extremal/returns/prefix/simultaneous`) | **Holds** | Written asymptotic $1/e$ obstruction + 24 Lean support inequalities (`Probe.lean`, fresh `audit.txt`) | None |
| 6 | `01a26738` Four Prefix Theorem (`lowrank-three-reduction/field-membership`) | **Holds** | `.36717` gap closed via written/interval proof; `Probe.lean` checks 7 discrete/integer lemmas | None |
| 7 | `01a26807` Forty Product Gap Theorem (`own-hull`) | **Holds** | Written/computed $K_{11}$ parent-free obstruction & 4× nonlinear gap; `Probe.lean` checks 10 helper lemmas | None |
| 8 | `01a283f2` `fourth-moment-all-n/nine-ten` ($S \ge 79$ gaps) | **Holds** | `Probe.lean` (20) & `Charges.lean` (16) fresh & sound; Clifford reductions & gaps (`0.059419`, `0.001098`) in Python | None (session still pushing `< 79`) |
| 9 | `01a2847e` `s4-compose/joint54` | **Holds with a stated fix** | Pure C++/Python computation (0 Lean); no `REPORT.md` or replay manifest yet | Write `REPORT.md`, `replay.sh`, `receipts.sha256` |
| 10 | `01a266e7` Common Reference Theorem (`SharedReference.lean`) | **Holds** | 120 new Lean proofs (847 total, 858 axiom reports, SHA-256 verified) + 108 native finite cases | None |
| 11 | `01a2823d` Exact Recognition Theorem (`topological-twist`) | **Holds** | `RefResult.lean` + `Axis*.lean`: 1,196 fresh axiom prints (`bad=0`) + 21 native receipts | None |
| 12 | `01a288f0`/`01a26830` `participation-trace/regrowth` | **Holds** | 87 fresh Lean theorems across 6 files (incl. `Clone.lean`); Distinct Endpoints & Incompatible Walks in Python | None |
| 13 | `01a281f5` `odd-routing/extension` | **Holds with a stated fix** | 52 fresh axiom prints (`bad=0`) in `proof.log` across 11 modules | Delete stale intermediate error log `hand.log` |
| 14 | `01a26d94` `admissible-operations/blocking` | **Holds** | 38 fresh Lean theorems (`check.log`, `bad=0`) + finite enumeration | Exclude legacy `replay/supply/Interference.lean` (`native_decide`) |
| 15 | `01a288e6/agreement` & `01a288f9` | **Holds** | 50 + 48 fresh axiom prints (`bad=0`) + exact rational/native replays | None |

---

## Lean Files Clean to Land (Pass 2)

### Clean to Land Immediately (fresh logs, standard axioms, non-vacuous, high-value theorems)
- **Frontier (`obelisk-frontier/lanes/`):**
  - `horizon/ParityWynerUnique.lean` (**top priority** — closes every paper-only uniqueness claim in `parity-wyner.tex`)
  - `dyadic/step-01-imbalance-two/RademacherFourth.lean` (links directly to `Obelisk.CliffordCube.action_square`)
- **Core Program (`obelisk-v6-wt/` & `obelisk-v7-wt/`):**
  - `SignArrow-3e80/.../reference/SharedReference.lean` (or modular `Reference.lean` + `Orbit.lean`, 120 new proofs)
  - `obelisk-v7-wt/topological-twist/research/v7/topological-twist/RefResult.lean` (+ `Axis*.lean`)
  - `participation-trace/regrowth/{Probe,Halves,Relay,Boundary,Clone,Cells}.lean` (87 theorems)
  - `odd-routing/extension/{Cell,Move,Opening,Parity,Choice,Circuit,General,Sensors,Encounter,Mirror,Handoff}.lean` (after deleting `hand.log`)
  - `admissible-operations/blocking/Probe.lean` (38 theorems; excluding `replay/supply/Interference.lean`)
  - `wave-function-01a288e6/agreement/Probe.lean` & `wave-function-01a288f9/Probe.lean`
- **Mathematics (`obelisk-v6-wt/`):**
  - `fourth-moment-all-n/nine-ten/{Probe,Charges}.lean`
  - `public-record-magic-limit/.../simultaneous/Probe.lean` (24 real-analytic inequalities)

### Hold Until Quick Fix / Recompile
- `lanes/c76fusion/step-02-table/BoundaryProducts.lean` — **BLOCKED** until live compile exits `0` with zero `sorryAx` on lines 1238–1261 and `receipts.sha256` is regenerated.
- `lanes/backreaction/{LinkedTriangle,MinimalScalar,QuantizedBackreaction}.lean` — clean mathematically; refresh `*.lean.out` after the `05:45` edits.

### Keep as Research / Companion Probes (Do NOT Land Alone as Main-Theorem Claims in `WALL.md`)
- `four-edge-star/Probe.lean`, `lowrank-three-reduction/field-membership/Probe.lean`, `own-hull/Probe.lean` — sound algebraic/discrete helper probes, but the headline theorems in those three folders are written/computed proofs outside Lean.
- `admissible-operations/blocking/replay/supply/Interference.lean` — legacy `native_decide` fixture.
