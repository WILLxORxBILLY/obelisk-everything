# RESULTS: the foundations run's proof and results in the theory's records (tracker #221)

Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory. Everything here is candidate mathematics; nothing is adopted.

Agent-written 2026-11-14 by alpha-trion for the head session `b7231f99`, **tracker #221**, on branch `claude/head-b7231f99-20261113` from `5cbe6e17`. Nothing in `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl`, the State Law or the formal carriers changed; `theory/formalization/LEAN.md` and `theory/proofs/CLAIM-MAP.md` gained one dated module-list note each. Reviewed by starscream (pass with changes, 11 findings; `review.md` here); the findings are applied forward, see "Corrections after review" below.

## Result

1. **Lean.** `theory/proofs/lean/Obelisk/ShadowKernel.lean`, outside the build root, namespace `Obelisk.ShadowKernel`: the scratch file of session `22fdf85b` (filed under tracker #217) with only the namespace (`T1Scratch` there) and the header docstring new; the two theorem statements and proofs are unchanged (checked by `diff` of the proof bodies: only the `end` line differs). Theorems: `shadow_running` (for every integer-valued pattern on arrows a → b, zero unless a < b, and every band k < N, the flat landing's arrival at band k equals the running total over cut points 0..k of out-flow minus in-flow) and `div_total` (the divergence sums to zero over all cut points). Axiom report `check/ShadowKernelAxioms.lean`, 9 declarations from an environment scan of the built module: 6 on `propext`, `Classical.choice`, `Quot.sound`, 3 auxiliaries on `propext`, `Quot.sound`; none on `sorryAx`; no `sorry`, `admit` or `axiom` in the change. Registered in `check_proofs.py` (`AXIOM_REPORT_MODULES`, `OUT_OF_ROOT_MODULES`, now 53), `claim-map.json` (file list, inventory `{"theorem": 2}`, added-file ruling and note), `reproduce.sh` (one build step, one report; 104 report lines), the LEAN.md and CLAIM-MAP.md notes (thirty-fifth).
2. **Candidate records** in `theory/conjectures/`, index rows and claims-list rows by `make pins`:

| Record | Title (short) | Status | Backing |
|---|---|---|---|
| C-086 | What the flat landing cannot see: running total; blind set = circulations | proved | Lean item 1; by hand + `track1_verify.py` S1 |
| C-087 | Blind sets of the two landings; overlap = the (+,−,−,+) squares | proved (item 6 checked only) | by hand + S2–S6; records' `LandingKernel` |
| C-088 | A round trip forgets what the landing cannot see; rests depend only on what lands | proved (item 3b checked only) | by hand + S8; records' `TheWall` |
| C-089 | The instrument rebuilt under both landings: bound 2 + 4√(λ/(κn)), settling 2.9412 / 2.9819 / 2.9188 | open (bounds proved, limits checked) | `06_…`, `trunk_rebuild_verify.py` |
| C-090 | Two numbers per band are enough at equal paces; the failure at unequal paces | proved | `05_…` P1, `track5_verify.py` |
| C-091 | The reflected share of one model boundary | open (classical formula checked; monotonicity proved from it) | `02_…` E1–E4a, `track2_verify.py` |
| C-092 | One rest unless reflection falls steeply; two routes to two states | proved (route b checked only) | `02_…` E5–E6b |
| C-093 | Winding empties the axis; the cone's shape alone does not empty A | proved (non-exact exponents computed) | `03_…` V3, `track3_verify.py` |
| C-094 | An interior-field scratch study: reflect more settles, reflect less tips | open (numerical only) | `20261114-interior-field-split/RESULTS.md` |
| C-095 | The reading V as a shadow, and what one reading hides | open (parts 2–3 exact, checked; parts 1, 4, 5 clarification and readings) | `v_shadow_check.py` here; C-082's Lean |

The conjecture statuses allowed by `claims_register.py` are open, proved, disproved, withdrawn, adopted; there is no "checked". Records whose headline results are checked numerically only carry `open`, and say so in their header paragraph.

## Assumptions

Each record's header lists its model. In short: C-086 to C-088 are on one flat slice of the records' place lattice with unit weights; C-089 and C-090 are about the storing-surface instrument (the trunk, C-080), not two fields meeting at a boundary; C-091 and C-092 are one wave in one dimension and one stored quantity under a steady drive; C-093 is bare topology plus a wave-and-wall picture; C-094 is one scratch model with its unowned choices listed; C-095 rests on C-082's three-answer encoding, itself not adopted.

## What it does not establish

That any landing, spread profile, store law, medium, inside law, boundary law or reading of V, L2, L3 or A is Will's or nature's. Nothing is adopted, no law is chosen, nothing is empirical. The source run's numbers were not rerun for this filing except `v_shadow_check.py` (new) and the Lean; the source scripts' run is `records/runs/20261114-foundations-onslaught/RUN-LOG.md` (444 of 444 checks). C-095 builds none of tracker #225's derivation and will point to it once merged.

## Left out, and why

- The source's Track 3 Part B (rotational amplification), Track 4 (agents, the density law) and Track 5's disagreement D(t): not in the brief's list (a) to (h). C-090 and C-093 name the failed claims of those tracks only where they touch their own statements.
- The page draft's by-hand line for 2.8 ("the plain squared-contrast rule with the inside entering directly does not") is not in the filed sources; the brief says the page is an index, not a source of new claims, so it is not recorded.
- Part B fixtures of Track 2 (constants freely chosen) are named in C-092's limits, not stated.

## How to check

```
cd theory/proofs/lean && lake build Obelisk.ShadowKernel && lake env lean check/ShadowKernelAxioms.lean
python3 -B records/runs/20261114-baseline-records/v_shadow_check.py
python3 .github/scripts/check_proofs.py
make check
python3 .github/scripts/check_all.py
cd theory/proofs && sh reproduce.sh
```

## Build receipt

- Toolchain: Lean 4.34.0 (commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`, arm64-apple-darwin), Lake 5.0.0-src+293d5d0; Mathlib `5ed2965256430c3649e86755f9576b54eca72435` (the pinned v4.34.0); offline, the worktree's existing `.lake`; no `lake exe cache get`.
- Base commit `5cbe6e17`; the change is in the commit that carries this file.
- `lake build Obelisk.ShadowKernel`: `Build completed successfully (8924 jobs)`, 80 s for the module, no warnings; it printed the two `#print axioms` lines at the end of the module, each `[propext, Classical.choice, Quot.sound]`.
- `lake env lean check/ShadowKernelAxioms.lean`: output in `axioms-ShadowKernel.log` (sha256 `a98e8f331c8a70b4ef4e60b5916f525c408cdb90611b56bc2987c3bc2b45f6c7`).
- File hashes: `Obelisk/ShadowKernel.lean` `c5be506305c59b1019c940c2c85e4cda0adaec0bba9d14c7dd868c05d691492c`; `check/ShadowKernelAxioms.lean` `268c3433e20ab25ba5a5cd3706158cd0f5be89d580f42e62183aff9ac83f6da5`.
- Full reproduction: `cd theory/proofs && sh reproduce.sh` (default, `OBELISK_FETCH_CACHE` unset, no download), run on the base `5cbe6e17` plus this change (the working tree of commit `33261975`), exit 0, 43 min 36 s wall. 101 `Build completed successfully` lines (the root build and every per-module step; the ShadowKernel step: `Replayed Obelisk.ShadowKernel`, 8924 jobs); 104 `lake env lean check/` report runs (103 echo labels). Across the whole log 10,221 `depends on axioms` lines and 306 `does not depend on any axioms` lines; the union of all named axioms is exactly `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`. Lines containing `warning`: 3,848, all from modules other than ShadowKernel (pre-existing linter output; the module's own build printed none). Log `reproduce-221.log`, 1,831,113 bytes, sha256 `09bb1ca07b1d14849495b9a392a2e8105c0338250447f09ebb39be9a9787985a`.
- Checks: `check_proofs.py` PASS; `make check` exit 0 (241 tests OK, 2 skipped; repository, operating-state and governance pass); `check_all.py` exit 0 after `make pins` (a first run failed only on `records/runs/INDEX.md` being out of date, because this folder's `brief.md` was added after `make pins`); `v_shadow_check.py` 8 of 8.

## Corrections after review (2026-11-14, tracker #221)

Agent-written by alpha-trion. starscream's review of commits `33261975` and `4e50d472` (`review.md` in this folder, copied unchanged from the head's scratchpad) passed the work with changes: 2 must-fix, 4 should-fix, 5 notes. The records were already on `main` (`5b0c7141`), so every finding is fixed forward on `claude/head-b7231f99-20261113` as a dated correction inside the record, which keeps the first wording visible ("this first said ..."). No approved text, approval, carrier or Lean file changed; `theory/CLAIMS.jsonl` and the indexes changed only by `make pins`.

| # | Record | What was wrong | What was done |
|---|---|---|---|
| 1 (must) | C-091 item 3 | "at fixed L, sup R = e^(−2πLk_out) < 1" is false: R → 1 as k_in → 0⁺ | Restated from the source's body (02_, line 127): R < 1 always; on k_in < k_out the supremum is 1, not attained; on k_in > k_out it is e^(−2πLk_out), approached as k_in → ∞. Own integration recorded (below). |
| 2 (must) | C-095 picture, 2.2, 3.2 to 3.4 | "the state's own entropy" was the entropy of the normalised 2×2 block, not of C-082's 3×3 table, for which it is false | The block is renamed ω = B/(1 − h), "the conditional block" (the state given the answer is not "neither"), in the assumptions, the picture, 2.2 and 3.2 to 3.4; new 3.5 says the table's own entropy is not treated, that a point does not fix the table (ρ02, ρ12 free), and gives diag(¼, ¼, ½) = 1.5 bits and the same point with ρ02 = ¼ ≈ 1.22 bits (checks V3f, V3g). |
| 3 | C-095 part 5 | The identification ‖s‖ ↔ L2, cos θ ↔ L3, V = L2 × L3 read as Will's | Attributed to the pasted block of row `dec-20261114-b7231f99-msg-9102`, item 2b, not his; his own words named as only "L2 is something like magnitude and L3 like direction" (row `msg-8523`); tension 2 now says the approved V(W) is over a window and the V of part 2 is one configuration's. |
| 4 | C-094 picture | "Will's instruction for the test" was a paste his Gemini advisor drafted | Attributed so, citing the run's `brief.md`. |
| 5 | C-089 "Why it matters"; PAGE-DRAFT 3.1 | "an artefact of the grid next to A" | Replaced: item 1 bounds the drift; the drift is the lattice resolving the unbounded per-unit-of-surface count (1 + ρ²)/(4ρ) at A, which the continuum has too (item 5). PAGE-DRAFT section 3 item 1 has a dated plain-words correction under the line. |
| 6 | C-092 header, item 3, proof status | The sweeps of item 3 were carried as proved | Marked "checked only" in all three places. |
| 7 | C-088 assumptions, items 4 and 5 | Ring-area band weights not named as a hybrid; the +5.6e−4 without the recheck's caveat | Hybrid named (source B12) and noted in the assumptions; item 5 adds that the size comes from τ = 1/16 and that across 300 random media and band weights the shift runs from −2.5% to +1.1%, both signs. |
| 8 | C-090 item 1 | "−τ repeated P − n times" needs K of rank n | Rank condition added; landings of lower rank (C-087 item 5) excluded from the count. |
| 9 | C-086 proof status | The identification of places with arrows not named as by hand | Added, with the bare-pattern form of the Lean statement and the harmless k = N − 1. |
| 10 | `v_shadow_check.py` | V3c and V3d compared constants with themselves | Both now build the block from (z, x, h), compute its eigenvalues and both entropies; V3f (the table diag(¼, ¼, ½) has 1.5 bits, its block 1 bit) and V3g (same point, ρ02 = ¼, a valid table with about 1.2238 bits) added. 10 of 10 pass. |
| 11 | C-094, C-091, C-089 provenance | SPEC.md is the 28% version; C-094's empty register statement; C-091's section list and the source of 3·10⁻¹³; C-089's Richardson wording | C-094 cites RESULTS.md for the setting and SPEC.md as the 28% version, and its findings section is now headed "Statement" with an opening sentence, so its claims-list row has a statement; C-091 cites E1 to E4 (E4a, E4-NEG for item 5) and `00_EXECUTIVE_BREAKTHROUGHS.md` line 90 for 3·10⁻¹³; C-089 says Richardson assuming second order, the estimated order 1.93 to 1.98 as support. |

Each record's line "Not yet independently reviewed under the tracker" now names this review.

### Finding 1: the recomputed value

An integration of ψ'' + k(x)²ψ = 0 written for this correction (scipy 1.18.1, numpy 2.5.4, the package venv; script below, run from the head's scratchpad, sha256 `027b5d8821a5a1475eb92398bc633707bf1f0ba03162b61f1e1de24ba1ce60b6`): a pure transmitted wave e^(ik_in x) is set deep inside and integrated by DOP853 (rtol 1e−12) out to x = −X, where it is split into incoming and reflected parts.

```
0.05 1 1 integration 0.7098717472 formula 0.7098717472 rel 1.1e-12 bound 1.8674e-03
0.2 1 1 integration 0.2518471332 formula 0.2518471332 rel 1.0e-12 bound 1.8674e-03
3 1 1 integration 0.0018604875 formula 0.0018604875 rel 1.7e-12 bound 1.8674e-03
10 1 1 integration 0.0018674427 formula 0.0018674427 rel 1.7e-12 bound 1.8674e-03
```

So at k_in = 0.05, k_out = 1, L = 1, R = 0.70987 (starscream's 0.7099), against the record's first claimed supremum e^(−2π) = 0.0018674. On the side k_in > k_out the values climb toward that bound (0.0018605 at 3, 0.0018674427 at 10).

```python
# Tracker #221, finding 1: own integration of psi'' + k(x)^2 psi = 0 through the Epstein step.
import numpy as np
np.seterr(over="ignore")
from scipy.integrate import solve_ivp
def R_int(kin, kout, L, X=None):
    X = X or 40*L + 40/min(kin,kout)
    k2 = lambda x: kout**2 + (kin**2 - kout**2)/(1+np.exp(-2*x/L))
    # start deep inside (x=+X) with pure transmitted wave e^{i kin x}, integrate to x=-X
    x0 = X; psi0 = np.exp(1j*kin*x0); dpsi0 = 1j*kin*psi0
    f = lambda x, y: [y[1], -k2(x)*y[0]]
    sol = solve_ivp(f, [x0, -X], [psi0, dpsi0], method='DOP853', rtol=1e-12, atol=1e-14)
    x = -X; p, dp = sol.y[0,-1], sol.y[1,-1]
    # outside: psi = A e^{i kout x} + B e^{-i kout x}
    A = (p + dp/(1j*kout))/2*np.exp(-1j*kout*x)
    B = (p - dp/(1j*kout))/2*np.exp(1j*kout*x)
    return abs(B/A)**2
def R_f(kin,kout,L):
    a=np.pi*L/2; return np.sinh(a*(kin-kout))**2/np.sinh(a*(kin+kout))**2
for kin,kout,L in [(0.05,1,1),(0.2,1,1),(3,1,1),(10,1,1)]:
    ri, rf = R_int(kin,kout,L), R_f(kin,kout,L); print(kin,kout,L,"integration %.10f formula %.10f rel %.1e bound %.4e"%(ri,rf,abs(ri-rf)/rf,np.exp(-2*np.pi*L*kout)))
```

### Checks after the corrections

On the head branch with these corrections staged, after `make pins` (which rewrote the rows of C-088, C-090, C-091, C-092 and C-094 in `theory/CLAIMS.jsonl`, C-094's now with a statement, and `records/runs/INDEX.md`): `package/.venv/bin/python3 records/runs/20261114-baseline-records/v_shadow_check.py` exit 0 (10 of 10); `make check` exit 0 (108, 241 with 2 skipped, and 22 tests OK; the State Law formula guard OK); `python3 .github/scripts/check_all.py` exit 0 (the 19 refused register entries are its known state, as before). No Lean file changed, so neither the Lean build nor the axiom reports were rerun.
