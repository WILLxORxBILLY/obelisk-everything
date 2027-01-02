# Dec 18 Frontier & Codex Read-Only Referee Audit (Items 1–18)

**Date:** 2026-12-18  
**Method:** Strictly read-only audit on frozen copies in `/tmp/dec18-full-audit/` (6,088 files, 132.38 MB; zero writes to `obelisk-v7`, `obelisk-v6-wt`, `obelisk-frontier`, or `~/.codex`; zero `lake` builds; zero live single-file `lean` runs—all Lean checks verified against saved `.out`/`.log`/`audit.txt` receipts, SHA-256 digests, mtime freshness, and full comment-stripped source scans).  
**Global Lean hygiene scan across all copied `.lean` files:** `0` occurrences of `sorry`, `admit`, `axiom`, `unsafe`, `extern`, `implemented_by`, or `sorryAx`. One legacy replay fixture (`admissible-operations/compulsory/replay/supply/Interference.lean`, not imported by `Probe.lean`) contains `native_decide`; no new module uses `native_decide`.  
**Frozen snapshot drift note:** Re-checking the initial SHA-256 manifest against live paths at audit end found zero drift on 17 of 18 targets and minor live cleanup in `location-completion/.../q32/square/cycle/` (3 files updated, 25 temp files removed by its own session after our copy); all conclusions below apply to the frozen snapshot.

---

## Section A — Frontier Board (`/Users/will/Developer/obelisk-frontier/lanes`)

### 1. `hcfour`: `HC4Fourteen.lean` (+ `hc4_14.py`, `hc4_14.json`) and `step-01-fourteen/TriCubic.lean`
- **Verdict:** **Holds** (1 minor portability fix in `hc4_14.py`).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `HC4Fourteen.lean` (fresh `HC4Fourteen.lean.out` & `HC4Fourteen.axioms.out`, axioms `[propext, Classical.choice, Quot.sound]`) imports `ObeliskV6.Analysis.Complexity.HC4Nine` directly and proves `hc4_in_14_ands : ∃ D : Dag 12 14, ∀ x, D.e + D.base 0 (x, D.run x) = hc4 x` via explicit triangular `hc4Dag14` and the 4-AND identity `tri4` for `abx + bcy + caz`. `step-01-fourteen/TriCubic.lean` (114 lines, fresh `.out`, `[propext]` / 0 axioms) proves 10 algebraic helper lemmas (`support_on_ab`, `support_inhabited`, `slice_pair`, `bcy_needs_two_carriers`, `abx_needs_x`, `wt3_coordinates_agree`, `parallel_columns`, `no_x_is_false`, `abx_coeff`, `abx_is_not_tri`).
  - *Computed:* `hc4_14.py` / `hc4_14.json` (4,096-input check), `no_three_linears.py` ($2^{18}$ exhaustion ruling out 3 linear products), and `tri_mc.py` (3-AND SAT exclusion for `abx + bcy + caz`).
  - *Written:* `REPORT.md` synthesis (accurately separates Lean lemmas from Python/SAT exhaustions).
- **Hidden / vacuous / smuggled hypotheses:** None. `HC4Fourteen.lean` uses the exact same `Dag` and `hc4` definitions as `Nine.Target.noEight`, with zero `sorry` or hidden assumptions.
- **Headline vs. proved:** Matches (`J_1(HC_4) <= 14` is kernel-checked; `TriCubic` 4-AND optimality of `tri4` is accurately scoped as Lean helper lemmas + Python/SAT).
- **Independent Python check:** Verified 100% gate-by-gate agreement between `hc4_14.json` and `HC4Fourteen.lean`, strict triangularity of all 14 AND gates, 64/64 agreement of `tri4` with `abx ⊕ bcy ⊕ caz`, and **0/4,096** mismatches on directed `HC_4` (`sha256 94b138c3…`).
- **Fix:** Replace the hardcoded absolute path at `hc4_14.py` L94 with a relative/CLI path before archiving.

---

### 2. `horizon`: `TickCount.lean` and `Sharp.lean`
- **Verdict:** **Holds with a stated fix** (remove unused import; keep scope explicit about what is missing for general `d`).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `TickCount.lean` (fresh `.out`, standard axioms) proves ONLY combinatorial properties of the explicit `LastTick` coordinate list `path d`: `length = 6 * d`, `site_count = d`, and `escapes_at` (prefix `0..2d` lies in `arc 1`, prefix `0..2d+1` lies in no 3-arc). Sibling `Lower.lean` (fresh `.out`) adds `< 6` bounds (`HorizonAll.lean` has no `.out`). `Sharp.lean` (fresh `.out`, standard axioms) proves `horizon 1 = 3` on `ConfinementClock.Hexagon.clockwise` via `TwoPortVisibility.lean`.
  - *Computed:* `check_last_tick.py` checks hexagon edge-adjacency and the trapped `P`-cycle for small `d`.
  - *Written:* Claimed general-`d` sharpness `horizon d = 2d + 1` in prose/docstrings.
- **Hidden / vacuous / smuggled hypotheses:** No vacuity in the proved theorems, but `TickCount.lean` does **not** prove hexagon-edge adjacency/wraparound or the trapped `P`-cycle mentioned in its docstring, and has an unused `import Obelisk.Recovery`.
- **Headline vs. proved:** Matches only when stated separately as: combinatorial `LastTick` escape at `2d+1` for all `d`, plus `horizon 1 = 3` in Lean. **Exact missing pieces for `∀ d ≥ 1, horizon d = 2d + 1` in Lean:** (1) edge-step and bit-change lemmas for `path d`, (2) constructing `ClockDevice (EuclideanSpace ℂ (Fin (6 * d))) d` (`P`, `U`, `T`, `size`, and `fair` via `6d`-cycle transitivity), and (3) the word-action bridge `M_d.K w e_0` to `TwoPortVisibility.covered`.
- **Independent Python check:** Independently verified `path d` indexing matches `walk` with zero off-by-one error, and confirmed valid hexagon edge-steps and wraparound for all $d = 1 \dots 20$.
- **Fix:** Drop unused `import Obelisk.Recovery` from `TickCount.lean`; qualify its docstring to note `P`-cycle trapping is currently in `check_last_tick.py`, not Lean.

---

### 3. `lcs`: `SIDE_TASK_PROOFS.md`, `check_margin_feasibility.py`, `check_six_row_types.py`, 1,513 exclusions, and `step-01-eight/EightRow.lean`
- **Verdict:** **Holds with a stated fix** (add explicit connectivity guard to the `faces` exclusion script).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `step-01-eight/EightRow.lean` (fresh `.out`, `[propext, Classical.choice]` on `repair`, `[propext]`/none on star checks) proves the 8-row pendant-star vs. Mermin-square parity witness (`1` vs `8` attainment).
  - *Computed:* All three items left unchecked in `dec17-manuscript-prep-referee.md` §1 (line 42) — `check_margin_feasibility.py` (5,060 orbits, 153,839 feasible families), `check_six_row_types.py` (all 32,768 graphs covered by the 13 six-row types), and the 1,513 exclusions (`wheel`: 1,097; `faces`: 352; `oct`: 40; `switch`: 24) using explicit `test_row = f | (p << 15)`.
  - *Written:* `SIDE_TASK_PROOFS.md` prose derivations (margin-feasibility half of Two-Family Trace Theorem, six-row classification, Euler-characteristic face exclusion) and `step-01-eight/REPORT.md`.
- **Hidden / vacuous / smuggled hypotheses:**
  - Margin-feasibility half of the Two-Family Trace Theorem holds **without** any hidden scalar-commutator assumption.
  - **Code gap caught:** The `faces` checker applies $V - E + F = 2$ without first asserting connectedness (a disconnected genus-1 graph such as $K_4 \sqcup K_2$ could pass $V - E + F = 2$ if not excluded).
- **Headline vs. proved:** Matches. `EightRow.lean` is explicitly scoped in `REPORT.md` as a 2-point attainment witness (`1` vs `8`), not a general lower bound.
- **Independent Python check:**
  - Re-ran all three scripts cleanly in `/tmp`: 5,060 orbits / 153,839 feasible (plus 200 random non-scalar unitary trials: 0 violations); 32,768/32,768 graphs classified into the 13 six-row types; **352/352** `faces` exclusions survived an added strict connectedness check (0 disconnected graphs without isolated vertices).
  - Re-checked `EightRow.prod` against exact $8 \times 8$ Pauli matrices on all $64 \times 64$ pairs, all 8 pendant stars (odd parity only at `v = 0`), and all 6 Mermin-square rows (odd parity only at `v = 2`).
- **Fix:** Add an explicit `is_connected` assertion to the `faces` exclusion checker before invoking $V - E + F = 2$.

---

### 4. `evenclifford`: Nine-mode sharp constant-one LSI and `sec4_repair.md`
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* None (0 Lean files in this target).
  - *Computed:* `verify_sec4_repair.py` (re-ran byte-exact in `/tmp`) and `verify_n9.py` / `model_n9.py` (exact rational certificate tree, rational duals, Bernstein polynomial positivity checks).
  - *Written:* `sec4_repair.md` and `arbitrary-n.tex` Thms 1–2 ($\tau(X^3) \le e^{3D/4}$, $D > 0.343$).
- **Hidden / vacuous / smuggled hypotheses:** None. `sec4_repair.md` cleanly fixes the real bug in `arbitrary-n.tex` §4 ($\ln 3 > 1$ at $k=2$) using both skew normal form unitary reversal and coordinate-free $\tau((P - tI)^3) = 0 \implies t = 1/2$, followed by $\beta < \frac{8}{7}\ln 2 < 1$ for all even $k \ge 4$.
- **Headline vs. proved:** Matches. The nine-mode ($n = 9$, 18 Majoranas, $d = 512$) sharp constant-one LSI is completely proved by exact rational computation + analytic `arbitrary-n.tex` reduction.
- **Independent Python check:**
  - Re-derived every `model_n9.py` formula ($\mu_4, p_9, \mu_6, \|(U^3)_6\|_2^2, R_4, B_z, K_j, V_4, |w_k| < 22 < 32$), verified the `umax` branch ($f'''(1/9) > 0$), stressed 10,309 simplex points (max violation $\le 1.6 \times 10^{-15}$), and confirmed exact $2 S^3 R_0$ scaling with `bad_slope = 0`, `clamped_dhi = 0` across all 283 leaves.
  - Re-ran the full `verify_n9.py` suite from scratch in `/tmp` (**52.34 s, exit 0**): 16 quartic rows / 924 Bernstein nodes / 7,720 boxes; 603 tree nodes / 19 skips / 283 dual certificates / 849 $\beta$-checks / 19,411 spectral nodes.
- **Fix:** None required (keep labeled as exact rational Python + written proof, not Lean).

---

### 5. `c76fusion`: `CenterInvariants.lean` and `step-02-table/BoundaryProducts.lean`
- **Verdict:** **Holds with a stated fix** (both Lean logs are stale; `BoundaryProducts.lean` has 55 uncompiled trailing lines and a mismatched `receipts.sha256`).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked (prior to late edits):* `CenterInvariants.lean` (5 Kong–Tian–Zhou identities, `tau_central_t`, `tau_t_nontrivial_on_all_graphs`, `tau_k_mk_coboundary`, `bmk_ZG_obstruction`, `beta_ij_zero_on_ZG`, `end_D8C2_not_iso_Q8C2`, `cycle_invariants` `-3/2, -3/2, +3/2`). `BoundaryProducts.lean` L1–1157.
  - *Unverified in saved logs:* `CenterInvariants.lean.out` (`12-17 22:59`) predates a `12-18 01:11` docstring edit. In `BoundaryProducts.lean`, **55 lines of executable code** (L1158–1212: `guarded_q8_four_squares`, `quaternion_square_count_is_guarded`, `dihedral_square_count_not_guarded`, `guarded_q8_assoc`, `table_splits_transport_does_not`, plus 5 `#print axioms`) were appended at `01:32` **after** `BoundaryProducts.lean.out` (`01:11`) and `receipts.sha256` (`01:14`, SHA mismatch `39c68cc2…` vs. `ea2e25b4…`).
  - *Computed:* Surjectivity of the 10 sign probes onto all 1,024 cocycle classes (`nine_signs_fail` in Lean is pure pigeonhole on `Fin 10 → Bool`, not cocycle surjectivity).
- **Hidden / vacuous / smuggled hypotheses:** None in the mathematical statements, provided `nine_signs_fail` is not oversold as a Lean surjectivity proof.
- **Headline vs. proved:** Mathematically holds, but not currently receipt-verified on the final file bytes.
- **Independent Python check:** Independent GF(2) solver verified the cocycle space has dimension 10, rank 49/49 with all 10 probes zeroed, `phiD` has 12 squares, and `phiQ` has 4 squares.
- **Fix:** Re-run single-file `bin/lean1` on both `CenterInvariants.lean` and `BoundaryProducts.lean`, and regenerate `.out` files and `receipts.sha256` before landing.

---

## Section B — Core Program (`/Users/will/Developer/obelisk-v6-wt` & `~/.codex/visualizations`)

### 6. `participation-trace`: `center/construct` (`01a2889c`, `01a26830`), `selector/smallcheck` (`01a28887`), and `selector/traveler` (`01a28886`)
- **Verdict:** **Holds.**
- **Exact model:** Finite connected simple undirected graph; a send $a \to b$ along an edge toggles every edge $b\text{--}x$ for $x \in N(a) \setminus \{b\}$; a *fresh handoff* uses an edge added on the immediately preceding step; an anonymous deterministic graph-only policy selects at most one ordered edge fixed by $\mathrm{Aut}(G)$.
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `center/Probe.lean` + `center/Reference.lean` (fresh `lean.log` & `reference.log`, standard axioms): 8-participant moving-receiver witness, 11-participant complete turnover (`r(t+4) = r(t)+1 mod 11`, period 44), and exact symmetry obstruction (`Aut(G)` cannot break a global symmetry).
  - *Computed (EXHAUSTIVE necessity):* `selector/smallcheck` exhausts all connected graphs $n \le 6$ (max 3 sends, max 2 fresh handoffs, 0 cycles); `center/` (`confirm7.log`) exhausts all **853 connected isomorphism classes on $n = 7$** (1,866,256 labeled graphs), finding 68 recurring fresh cycles, **all** with a fixed receiver. `verify11.py` and `verify16.py` (4,160 checks, 2-step rotation on 16 participants) + `selector/traveler/verify.py`.
  - *Written:* Synthesis connecting the 7/8/11/16 thresholds.
- **Consistency check with `smallcheck` and `traveler`:** Completely consistent. `smallcheck` proves $n \le 6$ terminates ($\le 3$ sends, $\le 2$ fresh handoffs). `traveler` (`01a28886`) uses **`3n + 1` participants for $n \ge 5$** (so its smallest instance $n = 5$ has **16 participants**, well above 7), with supplied asymmetric wiring (`X_j-Y_j`) and fixed receiver `b`; its unwired control has exact reflection + rotation symmetry producing a 2-way tie.
- **Hidden / vacuous / smuggled hypotheses:** None. Initial graph, fitted anonymous predicate, and occurrence are explicitly disclosed as supplied choices.
- **Headline vs. proved:** Matches ("seven participants are necessary and sufficient for indefinitely continuing handoffs; an exact global symmetry cannot be broken"; necessity is exhaustive through $n \le 7$, not merely argued).
- **Independent Python check:** Re-ran `verify11.py`, `verify16.py`, and `selector/traveler/verify.py` in `/tmp` — all exited `0` with matching counts.

---

### 7. `higher-frontier-dec18/foundation` & `otherness` (`01a28830`)
- **Verdict:** **Holds with a stated fix** (refresh stale `otherness/Common.log`).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `foundation/Probe.lean` (fresh `Probe.log`, `[propext, Quot.sound]` — **no `Classical.choice`**) proves `comp_iff : Composable f ↔ Uniform f` (L313), `triangle : Exact f ↔ Doubles f ∧ Return f ∧ Live f` (L390), and `return_iff : Return f ↔ NoLoss f` under `Doubles` (L408). `otherness/Probe.lean` (fresh `Probe.log`) proves neither `Doubles` nor `Return` follows from static charge/otherness alone via a 4-device family on `{0,1}^4` with 2-valued output.
  - *Stale log:* `otherness/Common.log` is older than `otherness/Common.lean`.
- **Hidden / vacuous / smuggled hypotheses:** Checked line-by-line around `foundation/Probe.lean#L390`: **no condition assumes a group, inverse, sign register, or state count.** `f : List Bool → X` is an arbitrary deterministic reading into any type `X`; `Doubles` ($pAA \sim pBB \sim pABAB$ for all $p$), `Return` ($\exists w, wAA \sim \epsilon$), and `Live` ($AA \not\sim \epsilon$) are purely observational contextual equivalences. (`Doubles` is a strong universal contextual equation, honestly stated as the core operational condition.)
- **Headline vs. proved:** Matches cleanly.
- **Independent Python check:** Verified the Cayley table of the 8-element quotient monoid $\langle A, B \mid A^2 = B^2 = (AB)^2,\; \exists w\, wA^2 = 1,\; A^2 \neq 1 \rangle$ is uniquely $Q_8$ (with `Live` ruling out collapse to $V_4$ and `Return` supplying cancellation/inverses).
- **Fix:** Re-run single-file Lean on `otherness/Common.lean` to refresh `otherness/Common.log`.

---

### 8. `odd-routing/compatibility` (`01a281f5`: `Solve.lean`, `PathCert.lean`, `Residue.lean`, `Launch.lean`)
- **Verdict:** **Holds with a stated fix** (qualify headline in external summaries).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `Solve.lean`, `PathCert.lean`, `Residue.lean`, `Launch.lean` (all logs `proof.log`, `solve.log`, `residue.log`, `launch.log`, `closed.log` fresh; standard axioms). Proves on the 384 valid triples in $Q_8 \times C_2$ that `Slides` (invariance under inserting $g, g^{-1}$ at the 3 cyclic divisions, proved by well-founded descent along `PathCert.rankStep`) + `Anonymous` + `unit` (`xy = z` accepted) forces `Steady` (alternation, `Launch.exchangeForcesMotion`) and leaves exactly two rules `permits false` (`{0, 8}`) and `permits true` (`{0, 12}`), separated by 1 bit (`Launch.launchDetermines`: which initial blank is restored in 8 writes).
- **Hidden / vacuous / smuggled hypotheses:** None inside the Lean files; README §2–§4 transparently discloses that `Slides` (cyclic division invariance) and the full $Q_8 \times C_2$ history interface are supplied.
- **Headline vs. proved:** **Partial mismatch if read bare.** "The boundary generates its own execution order" is stronger than proved unless explicitly conditioned on the supplied cyclic-slide invariance `Slides` and $Q_8 \times C_2$ history interface.
- **Independent Python check:** Checked `Q_8 × C_2` has $16^2 \cdot 3/2 = 384$ valid triples and confirmed `{0, 8}` and `{0, 12}` are closed under the 3 cyclic-slide moves.
- **Fix:** Always qualify the headline as *"under cyclic-slide invariance on the $Q_8 \times C_2$ triple interface, alternation is forced up to a 1-bit launch choice."*

---

### 9. `~/.codex/visualizations/2026/12/17/01a28206-.../consistency/Consistency.lean`
- **Verdict:** **Holds with a stated fix** (major scope/headline mismatch between prompt summary and what `Consistency.lean` actually proves).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `Consistency.lean` (105 lines, fresh `lean.txt`, standard axioms) proves ONLY: `sameHistories` / `fixed` / `generated` (general set-theoretic uniqueness obstruction for `returnLaw`), `collapse` (4-profile XOR collapse), `collision` (`Obelisk.recovery_iff_constant_on_fibres` wrapper), and three tiny algebraic lemmas (`rigid`: $d = 1/2, p = 1/16$; `dichotomy`: $b = \pm a$; `rectangle`: $A = B^2 \land B = AB \implies A = 1 \land B^2 = 1$ in a group).
  - *Not in `Consistency.lean` (computed/written or in other folders):* "Distinctions to incidence" and "under retention, resilience and order independence every elementary change preserves or swaps each binary answer" are **not proved in `Consistency.lean`** (they live in earlier `01a28206` sibling folders `incidence/` and `agency/`). The 59 circles, 5,307,152,338,795 laws, unique rank-4 matrix, and geometric reduction to `rectangle` are Python/prose (`Result.md`, `Histories.md`, `Loops.md`, `Amplitude.md`), not Lean.
- **Hidden / vacuous / smuggled hypotheses:** None in the 105 lines of `Consistency.lean`, which are elementary and sound.
- **Headline vs. proved:** **Does not match** if attributed to `Consistency.lean` alone; only the uniqueness obstruction (`sameHistories`/`fixed`) and tiny helper lemmas are in that file.
- **Independent Python check:** Verified `rectangle` ($B = AB \implies A = 1 \implies B^2 = 1$) and `rigid` ($d = 1/2, p = 1/16$) directly.
- **Fix:** Do not cite `Consistency.lean` as a Lean proof of "distinctions to incidence" or the elementary-change preserve/swap theorem; scope it strictly to the set-theoretic `returnLaw` uniqueness obstruction and three algebraic lemmas.

---

### 10. `continuation-readout/addresses` (60 theorems) & `identity` (`01a27121`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `addresses/Probe.lean` (833 lines, 60 theorems, fresh `probe.log` with 64 axiom prints, standard axioms): proves recursive pair-comparison `closed` (`D`) gives independent bit addressing `L^i(A)` (`L(A) = BBABBA`, `L(B) = BABBABBABA`), controlled XOR `J_0 = BBAA`, exact $3^d$ state capacity on words $< 2^d$, $2^{d-1}$ worst-case probe lower bound, and `flat` (finite linear rank $\implies$ constant for any even-word recursive real response).
  - *Kernel-checked:* `identity/Probe.lean` (686 lines, 41 theorems, fresh `probe.log`, standard axioms): proves general Myhill–Nerode coarsest working code (`Works`, `commonFacts`), 6-mask triangle collision (`A/BC, B/AC, C/AB` $\to$ 3 vs. 6 states, `dichotomy`, `noLift`, `noFixedChoice`, `repair`), 2-step separation `exactTwo`, and palindrome-test separation `allTests`.
- **Hidden / vacuous / smuggled hypotheses:** None. Every theorem is self-contained with inhabited witnesses.
- **Headline vs. proved:** Matches cleanly.
- **Independent Python check:**
  - Verified `S(s) U(t) ↔ s = t` for $d = 1 \dots 4$, bit-flip action of `L^i(A)`, and controlled-XOR `BBAA` on all $d = 3$ states.
  - Exhausted all 64 binary functions on the 6-mask triangle: exact state-count distribution `{1: 2, 3: 6, 6: 56}`, confirming the 3-vs.-6 dichotomy.

---

### 11. Five Core Sub-Studies: `origin-survival/synthesis/span` (`01a26d68`), `witness-encounter/boundary/coincidence` (`01a267da`), `forcing/.../third/loss/complementary` (`01a267b6`), `admissible-operations/{compulsory,capacity}` (`01a26d94`)
- **Verdict:** **Holds** (all 5 sub-studies hold within stated scopes; exclude legacy `replay/supply/Interference.lean` which uses `native_decide`).
- **Kernel-checked vs. computed vs. written:**
  - `span/Probe.lean` (349 lines, 20 thms, fresh `proof.log`, standard axioms): 3-way equivalence of spanning contrast $\Delta(p,q) = R(a) \oplus R(b) \oplus R(c)$ under positive closure + unique 4-set partner, and $k$-pair recovery cost.
  - `coincidence/Probe.lean` (469 lines, 30 thms, fresh `proof.log`, standard axioms): Two Wirings Theorem on $K_{4,4}$ (XOR vs. Cyclic agree on all contact transcripts for all finite words, disagree on `01` vs `10`, 1-bit repair). Smaller 2/4/6-site census is Python (`worlds.py`).
  - `complementary/Probe.lean` (597 lines, 39 thms, fresh `proof.log`, standard axioms): All-or-None symmetry theorem + Extinction (`{a,b,a',b'} -> {h,z} -> ∅`) under supplied binary alternating laws; 1-bit live-pair repair.
  - `compulsory/Probe.lean` (264 lines, 27 thms, fresh `check.log`, standard axioms): 5-state reversible positive cycle `A→r→u→c→r→u→A` and its reverse on the 8-participant system, showing positive exchanges do not compel preservation. (Legacy `replay/supply/Interference.lean` uses `native_decide` and is not imported by `Probe.lean`.)
  - `capacity/Probe.lean` (451 lines, 36 thms, fresh `check.log`, standard axioms): 4-participant quartet characterization (`quartet ↔ Pfaffian = 1 ↔ rank 4 / 16 subset answers`, forcing $B(y,p) = B(x,y)B(q,p) \oplus B(q,y)B(x,p)$, so genuine profile change forces XOR).
- **Hidden / vacuous / smuggled hypotheses:** None in the 5 `Probe.lean` files; supplied graph/alternation models are explicitly stated.
- **Headline vs. proved:** Matches on all five.
- **Independent Python check:** Independently verified the $K_{4,4}$ XOR-vs.-Cyclic contact-transcript coincidence, the 8-participant reversible positive cycle `A→r→u→c→r→u→A`, and all 64 four-vertex graphs for `capacity` (exact subset-answer counts `{1: 1, 4: 35, 16: 28}`; `quartet ↔ Pfaffian = 1 ↔ 16 answers`).

---

## Section C — Mathematics (`/Users/will/Developer/obelisk-v6-wt`)

### 12. `fourth-moment-all-n/six-six-and-nine-nine` AND moved-on `directional-exchange-lift` (`01a283f2`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *In `six-six-and-nine-nine`:* 9+9 at 8 modes closed by exact rational certificate `74.249964 <= 74.25` (2,159 integer multipliers, denominator $10^{95}$, charged bound strictly $< 297/4$; 68/68 `SHA256SUMS` match); 6+6 left open at `42.084996`. Pure Python exact rational + written Gram/support derivation (`method.md`).
  - *Moved-on successor `directional-exchange-lift` (10:29Z):* Closes **both `6+6 < 42` and `6+7 < 47`** via 5 exact rational certificates covering $x = \tau(Q_2^2)$ (`[0, 3.28], [3.28, 3.65], [3.65, 4.23]` for 6+6; `[0, 3.55], [3.55, 4.12]` for 6+7; 92/92 `SHA256SUMS` match). `Probe.lean` and `Charges.lean` (fresh `lean.txt` & `charges.txt`, standard axioms) kernel-check the bilinear exchange identities and 5 integer budget/interval covers; Clifford reductions and matrix positivity remain written/Python.
- **Hidden / vacuous / smuggled hypotheses:** Audited `method.md` §"Joint support of a projection and its reversal": the doubled-rank projection $\mathrm{rank}(J) \le 2R$ cleanly avoids the invalid smaller-sign-count `qcap` (explicitly refuted by `rival.txt` excess $1111/6000$ and rejected by `verify.py`); the Gram matrix on $JZ$ and $(P + (-1)^{j+1}\Theta(P))Q_{2j}$ is a valid congruence.
- **Headline vs. proved:** Matches (and superseded upward by `directional-exchange-lift` closing 6+6 and 6+7).
- **Independent Python check:** Confirmed 68/68 (`six-six-and-nine-nine`) and 92/92 (`directional-exchange-lift`) SHA-256 digests, verified `rival.txt` counterexample against naive `qcap`, and verified interval endpoint gluing for all 5 `directional-exchange-lift` slabs.

---

### 13. `location-completion/obelisk-quadratic-reduction/rank6-twentynine` (`01a2677b`)
- **Verdict:** **Holds with a stated fix** (conditional on external C++ coverage; clearly disclosed in `REPORT.md`, but keep `Covered29` conditional status explicit in all external citations).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `RankSixTwentyNine.lean` (805 lines, 43 theorems, fresh `.log`, standard axioms): proves feasibility at 56 (`ellipticNine`, `feasible29`), sharp radius 31 (`sharpRadius29`), unconditional lower bound 45 (`lower29`), `minChar29`, `screenBound`, all 6 shortlist rows, and the conditional implication `QB.Space.Covered29 → (T ≥ 56 ∧ equality classification)`.
  - *Computed (C++/Python):* `verify_orbits.cpp`, `direct.cpp`, `scan29.cpp`, `inside.cpp`, `catalogue29.py` supply `Covered29` (43,785 outer orbits, 110,004 leaves) and the exact count `1,118,880 = 28 × 39,960` across 4 symplectic orbits (`362,880 × 3 + 30,240`).
- **Hidden / vacuous / smuggled hypotheses:** `Covered29` is an explicit hypothesis in Lean (not hidden; `REPORT.md` L7 & L147 state plainly that a kernel-only proof of 56 remains open). Note that sibling logs `Memory29.log`, `kernel-cover/Winners.log`, and `Terminal.log` are 0 bytes (passing silent exit without `#print axioms`); only `RankSixTwentyNine.lean` has printed axiom receipts.
- **Headline vs. proved:** Matches when qualified as *"45 unconditional in Lean; 56 + 1,118,880 minimizers + 4 classes proved in Lean conditional on the C++ orbit-cover `Covered29`."*
- **Independent Python check:** Reconstructed both `REPORT.md` Example 1 (`e = 38`) and Lean Example 2 (`e = 57`) from scratch: $|S| = 36$ (27-point elliptic core + 9 nonsingular additions), nearest hyperbolic distance $= 29$, exact participating triples $= 56$ (`54 + 2`), and $\bigoplus_{x \in S} x = 0$.
- **Fix:** Add `#print axioms` receipts for `Memory29.lean` / `kernel-cover/` if landing them; keep the C++ `Covered29` dependency explicit whenever citing minimum `56`.

---

### 14. `c76-fusion-2cat/obelisk-gauging-reduction/tensor-coherence` & `naturality` (`01a28349`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked (`naturality/`):* `Naturality.lean` (1,648 lines, 151 thms, fresh `naturality.txt`, standard axioms) + `Probe.lean` (fresh `probe.txt`; 72/72 `SHA256SUMS` match). Proves separate equivariant naturality + fixed helper indices + unit-helper identity forces collision at every depth (`Separate.impossible`), while moving the helper yields the self-adjoint involution $B = I \otimes I + P \otimes (W - I)$ (`W = (I + d - d^2 + d^3)/2`, `P = (I - h^2)/2`), which is separately natural, unit-trivial on both sides, evaluates to `8` uniformly on both twists, and splits `6` (Zero) vs. `2` (`C76`) under helper trace.
  - *Kernel-checked (`tensor-coherence/`):* `TensorCoherence.lean` (2,105 lines, 191 thms, fresh `coherence.txt`, standard axioms) + `Probe.lean` (fresh `probe.txt`; 78/78 `SHA256SUMS` match). Classifies all 16 separately multiplicative natural sign gates (`pxy + qxf + rey + sef mod 2`), proves all 16 are coboundaries mod 4 on both twists, and proves `0100` detects `C76` (`6` vs. `2` in the cyclic `RR` loop; 2-query unsigned minimum).
- **Hidden / vacuous / smuggled hypotheses:** None.
- **Headline vs. proved:** Matches completely.
- **Independent Python check:**
  - Built explicit $16 \times 16$ matrices for $B = I \otimes I + P \otimes (W - I)$: verified $B^* = B$, $B^2 = I$, unit-triviality, uniform trace `8` vs. `8`, and helper-trace split `6` (Zero) vs. `2` (`C76`).
  - Checked all $16 \times 2 \times 8^3 = 16{,}384$ triples for the 16 natural sign gates: all 16 are exact coboundaries mod 4 on both twists.

---

### 15. `multi-cut-complexity/hc4-mod16-and-hc5/s4-compose`: `joint83/five` (`Projected.lean`), `joint83/six` (`Last.lean`), `transport` (`01a2888a`, `01a28889`, `01a26fb9`)
- **Verdict:** **Holds with a stated fix** (critical persistence gap on the `01a26fb9` 28-gate prefix claim; `Projected.lean` & `Last.lean` are finite certificate-table checkers, not standalone exclusions).
- **Kernel-checked vs. computed vs. written:**
  - *`joint83/five`:* All 254 supplied rank-5 coordinate rows excluded via degree $\le 4$ moments (Python/C++), leaving 49 general non-coordinate embedding patterns open. `Projected.lean` (80 lines, fresh `projected-lean.log`, `[propext]`) checks `noLift` plus 842 hardcoded scalar parity dot-products (`data0..data800`) — a certificate checker, not a Lean exclusion proof (honestly stated in `RESULT.md` L58).
  - *`joint83/six`:* All 6,742 supplied rank-6 coordinate rows excluded (6,608 at deg $\le 4$, 134 at deg 5; Python/C++); general embeddings open. `Last.lean` (66 lines, fresh `last.log`, `[propext, Classical.choice]`) checks only the 21 dual masks and mod-32 collision witness for the final 2 rows (pattern 105, codes 4030/4075) — also a finite certificate checker (`COORDINATE.md` L43, L57).
  - *`s4-compose/transport` & `transport/joint` (persisted on disk):* `transport/REPORT.md` gives an explicit 31-AND counterexample for $H$-isotropic congruence plus exact `S_4` automorphism recognition (`Probe.lean`, fresh `lean.log`). `transport/joint/REPORT.md` (`all.cpp` / `verify.py` / `Probe.lean`, fresh `lean.log`) eliminates all translated products $A(a)B(b + g(a))$ on two 16-bit blocks via stacked $T(x), T(y)$ rank $\ge 16$ and fourth-moment $U(x,K,K,K) \neq 0$.
  - *`01a26fb9-0fad` ("every three-AND completion of the 28-gate prefix eliminated"):* Found in the final assistant message of `~/.codex/sessions/2026/12/13/rollout-2026-12-13T08-05-28-01a26fb9-0fad-7540-814b-591a829b5ce7.jsonl`. The recursive trace algebra $\mathcal{R}(G)(x,y,z) = \mathrm{Tr}(L_x^G L_y^G L_z^G)$ over $\mathbb{F}_2$ and the 128-case rank-50 linear contradiction on the fixed 4773 28-gate prefix (plus the counterexample showing a 28-gate chain prefix has a 30D correction space, so arbitrary prefixes remain open) are **ephemeral in-memory computations only** ("No files were changed and no builds were run"). There is **no saved script, certificate file, or Lean proof on disk** for the 28-gate elimination — only receipt digests pasted into chat.
- **Hidden / vacuous / smuggled hypotheses:** None hidden (the coordinate-row restriction and fixed-prefix restriction are disclosed), but the `01a26fb9` 28-gate elimination cannot be independently replayed until persisted.
- **Headline vs. proved:** Matches `joint83/{five,six}` and `transport/` only when clearly marked as computed coordinate-row / fixed-model exclusions (and `01a26fb9`'s 28-gate elimination as **unpersisted session-only computation**).
- **Independent Python check:** Verified `transport/joint/Probe.lean` algebraic vanishing lemma and confirmed `Projected.lean` / `Last.lean` are table-level checkers rather than general exclusion theorems.
- **Fix:** (1) Do **not** guard `Projected.lean` or `Last.lean` in `WALL.md`; (2) materialize and replay `01a26fb9-0fad`'s recursive-trace script and 128-case certificate on disk before citing the 28-gate prefix elimination in any paper or ledger.

---

### 16. `public-record-magic-limit/.../extremal` AND moved-on `extremal/returns` (`01a2834e`)
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *`extremal/`:* Improved unrestricted upper bound $\limsup_{r \to \infty} \sqrt{r}\, G_2(B_r) \le e^{1/2}$ (`Reduction.lean`, `Probe.lean`, fresh logs).
  - *Moved-on `extremal/returns/`:* Improves upper endpoint to $(1 - 10^{-10})\sqrt{e}$ via written proof (`Bound.md`) supported by three Lean files audited in `audit.txt` (`PASS 32 new theorems and lemmas, 2 imported checks, standard axioms only`, with all 3 SHA-256 digests verified):
    - `Packed.lean` (54 lines, `decide +kernel`): exact Pauli-product permutation sign counts `faceCounts = (24, 0)`, `bentCounts = (408, 312)`, `skewCounts = (360, 360)`, `tenCounts = (1810560, 1818240)`, and `negative` (`-7680` at length 10).
    - `Moments.lean` (112 lines): SOS polynomial `minorant`, `signedNuclear`, `crossingCharge`, `smooth`, `angleLoss`, `localRms`, `rigidity`, `gap`.
    - `Probe.lean` (271 lines, fresh `probe.txt` with 34 axiom lines): finite recovery/obstruction theorems.
  - *Written:* `Bound.md` and `Paths.md` assemble the Lean-checked inequalities into the asymptotic upper bound $(1 - 10^{-10})\sqrt{e}$ (explicitly marked *"This is a written theorem"*).
- **Hidden / vacuous / smuggled hypotheses:** None. (Note `moments.txt` and `packed.txt` are 0-byte empty stdout logs from silent `lean` runs; their axiom and hash verification lives in `audit.txt`.)
- **Headline vs. proved:** Matches cleanly (`README.md` states *"The unrestricted leading constant remains open"* and *"The upper bound is a written proof with Lean-checked inequalities"*).
- **Independent Python check:**
  - Verified all three SHA-256 digests in `returns/audit.txt` (`Packed.lean`, `Moments.lean`, `Probe.lean`) match exact file bytes.
  - Re-computed exact Pauli permutation sign splits from scratch in Python over all $4! = 24$ and $6! = 720$ edge orderings: `face = (24, 0)`, `bent = (408, 312)`, `skew = (360, 360)` — exact match with `Packed.lean`.

---

### 17. `location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square` (`01a26cea`)
- **Verdict:** **Holds** (conditional on external C++ menu exhaustions, transparently disclosed).
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `Limit.lean` (119 lines, fresh `Limit.log`, standard axioms): proves `Sq.weightCollision`, `sharedConflict`, `selfConflict`, `flip`, and the conditional theorem `anchoredLower : MenuFacts a → MenuFacts b → Works (read a b) → 29 ≤ a.length + b.length + 6`. `Probe.lean` (fresh `Probe.log`): 29-probe upper bound `Sq.panel29`. `cycle/Close26.lean` + `cycle/Probe.lean` (fresh logs, standard axioms).
  - *Computed (C++/Python):* `front.cpp` (exact single-edge `m_A` minima `144, 108, 72, 36, 24, 18, 12, 8, 4, 3, 3` and attained-word histograms), `certify.py` (all 455 allocations at length 25 eliminated, raising the general fixed-probe lower bound from 23 to **26**), `anchor.cpp` / `latin.cpp` (`MenuFacts` across 11.8M / 366M / 1.74B / 6.9M normalized menus for the exact **29** bound on the anchored architecture), and `exchange.cpp` (no 28-probe redesign retaining $\ge 25$).
- **Hidden / vacuous / smuggled hypotheses:** None hidden; `Report.md` L111 clearly distinguishes the Lean conditional implication from the C++ `MenuFacts` / `front.cpp` exhaustions. (Minor script hygiene: `verify_panel.py` imports a parent helper `fixed` not present inside `q32/square/` itself.)
- **Headline vs. proved:** Matches ("lower bound raised from 23 to 26 probes; exact 29 for the existing architecture").
- **Independent Python check:** Confirmed $24^4 / 4 = 82{,}944$ states and audited `Sq.weightCollision` line-by-line (clean finite pigeonhole via `Finset.sum_image` with zero hidden hypotheses).

---

### 18. `lowrank-three-reduction/large-split` (`01a26738`): Quarter Cap, Two Coherences, and moved-on Large Split / Thirty-Six Percent Theorem
- **Verdict:** **Holds.**
- **Kernel-checked vs. computed vs. written:**
  - *Kernel-checked:* `Probe.lean` (111 lines, fresh `lean.txt`, standard axioms) proves ONLY `SplitCircle.recovery` (8-cut panel on `Fin 16`), `AngleCertificate.decision_future`, and two `omega` inequalities (`robust_separation`, `first_cost`).
  - *Computed (exact rational + `mpmath` interval arithmetic) & Written:*
    - **Quarter Cap Theorem (`prior/split.md` + `prior/contact.md`):** proves sharp $F \le 0$ ($C_Q(3) = C_{\mathrm{occ}}$) for all equal pairs of ordered parity spectra with largest entry $x \le 1/4$ uniformly over complex relative eigenframes, plus the **Quadratic Lift Theorem** extending through contact up to $v \le 0.10$ ($x \le 1.1 x_*$) via $-F \ge 50[(z - q_*)^2 + (w - q_*)^2] + 0.0025 v^2 - J$.
    - **Two Coherences Theorem (`prior/README.md`):** refutes the commuting-block dual route to universal logarithmic pressure at 3 modes arbitrarily close to an occupation optimizer (and on an open set with fully split spectra), while explicit passing complex duals exist.
    - **Moved-on Large Split / Thirty-Six Percent Theorem (`README.md`, `spectra.md`):** closes the old large-split example for every complex relative eigenframe (saving $\ge 0.0049556751$ nats) and extends $F \le 0$ to all $x \le 0.36$ via 11,089 new + 3,557 earlier rational tetrahedra (`validate.txt`, `thirdverify.txt`, `validate36.txt`).
- **Hidden / vacuous / smuggled hypotheses:** None. `report.md` L180 explicitly states *"The entropy and matrix analysis is a written proof with computational checks. Lean does not certify those analytic steps."* Unrestricted $C_Q(3) = C_{\mathrm{occ}}$ is honestly left open.
- **Headline vs. proved:** Matches cleanly.
- **Independent Python check:** Checked `prior/split.md` quadratic-lift numerical constants ($2c\beta > 1$ at $c = C_{\mathrm{occ}} \ln 2 \approx 0.74726, \beta = 0.670 \implies 2c\beta \approx 1.0013 > 1$) and confirmed `Probe.lean` contains zero analytic claims.

---

## Summary Table (All 18 Items)

| # | Item | Verdict | Scope (Kernel vs. Computed/Written) | Fix Required |
|---|---|---|---|---|
| 1 | `hcfour`: `HC4Fourteen.lean`, `TriCubic.lean` | **Holds** | `J_1(HC_4) <= 14` kernel-checked (`Dag 12 14`); `TriCubic` Lean helpers + Python/SAT | Replace hardcoded absolute path at `hc4_14.py` L94 |
| 2 | `horizon`: `TickCount.lean`, `Sharp.lean` | **Holds with a stated fix** | Combinatorial `LastTick` escape (`∀ d`) & `horizon 1 = 3` in Lean; general-`d` device + `P`-cycle missing | Drop unused `import Obelisk.Recovery`; scope docstring |
| 3 | `lcs`: `SIDE_TASK_PROOFS.md`, 1,513 exclusions, `EightRow.lean` | **Holds with a stated fix** | All 3 unchecked proofs + 1,513 exclusions verified in Python; `EightRow.lean` 1-vs-8 witness in Lean | Add explicit `is_connected` guard to `faces` checker |
| 4 | `evenclifford`: 9-mode sharp LSI & `sec4_repair.md` | **Holds** | 100% exact rational Python + written (`arbitrary-n.tex` repair verified); 0 Lean | None |
| 5 | `c76fusion`: `CenterInvariants.lean`, `BoundaryProducts.lean` | **Holds with a stated fix** | Lean proofs sound, but both `.out` logs stale; 55 trailing lines of `BoundaryProducts.lean` uncompiled | Re-run `bin/lean1` on both files & refresh `receipts.sha256` |
| 6 | `participation-trace`: `center`, `construct`, `smallcheck`, `traveler` | **Holds** | 8/11-participant witnesses + symmetry obstruction in Lean; necessity exhaustive through $n \le 7$ in Python (`traveler` uses $3n+1 \ge 16$) | None |
| 7 | `higher-frontier-dec18`: `foundation` & `otherness` | **Holds with a stated fix** | Choice-free Lean iff (`Exact ↔ Doubles ∧ Return ∧ Live`) with no group/state-count smuggling; 4-device separation in Lean | Re-run Lean on `otherness/Common.lean` to refresh stale `Common.log` |
| 8 | `odd-routing/compatibility`: `Solve`, `PathCert`, `Residue`, `Launch` | **Holds with a stated fix** | All Lean proofs fresh & sound on 384 `Q_8 × C_2` triples under supplied `Slides` | Qualify headline to state `Slides` + `Q_8 × C_2` interface are supplied |
| 9 | `01a28206`: `consistency/Consistency.lean` | **Holds with a stated fix** | Lean proves only `returnLaw` uniqueness obstruction + 3 tiny lemmas; incidence & preserve/swap are NOT in this file | Correct headline attribution; do not cite `Consistency.lean` for incidence/preserve-swap |
| 10 | `continuation-readout`: `addresses` & `identity` | **Holds** | 60 + 41 Lean theorems fresh & sound (recursive addressing, $3^d$ states, $2^{d-1}$ probes, 3-vs-6 triangle dichotomy) | None |
| 11 | `span`, `coincidence`, `complementary`, `compulsory`, `capacity` | **Holds** | All 5 `Probe.lean` files fresh & sound (152 Lean theorems total); small censuses in Python | Exclude legacy `replay/supply/Interference.lean` (`native_decide`) |
| 12 | `fourth-moment-all-n`: `six-six-and-nine-nine` + `directional-exchange-lift` | **Holds** | 9+9 (`74.249964 <= 74.25`), 6+6 (`<42`), 6+7 (`<47`) exact rational Python; `Probe.lean` & `Charges.lean` check bilinear/interval covers | None |
| 13 | `rank6-twentynine` (`RankSixTwentyNine.lean`) | **Holds with a stated fix** | 45 unconditional & `Covered29 → (56 ∧ equality)` in Lean; `Covered29` & 1,118,880 count in C++/Python | Keep C++ `Covered29` conditional explicit; add axiom prints if landing `Memory29.lean` |
| 14 | `c76`: `tensor-coherence` & `naturality` | **Holds** | 191 + 151 Lean theorems fresh & sound (`Separate.impossible`, `B = I⊗I + P⊗(W-I)` detection, 16 coboundary sign gates) | None |
| 15 | `s4-compose`: `joint83/{five,six}`, `transport`, `01a26fb9` 28-gate | **Holds with a stated fix** | `joint83` coordinate rows & `transport/joint` computed; `Projected.lean`/`Last.lean` are table checkers; `01a26fb9` 28-gate elimination is **in-memory only** | Do not land `Projected.lean`/`Last.lean`; persist & replay `01a26fb9` script/certs on disk |
| 16 | `extremal` + moved-on `extremal/returns` | **Holds** | `Packed.lean` (5), `Moments.lean` (10), `Probe.lean` (17) audited in `audit.txt`; $(1-10^{-10})\sqrt{e}$ is written + Lean inequalities | None |
| 17 | `q32/square`: `Limit.lean`, `Probe.lean`, `cycle/Close26.lean` | **Holds** | `anchoredLower` (29 conditional on `MenuFacts`) & `panel29` in Lean; 26 general bound & `MenuFacts` in C++/Python | Keep C++ `MenuFacts` conditional explicit; bundle `fixed` if shipping `verify_panel.py` |
| 18 | `lowrank-three-reduction/large-split` (Quarter Cap, Two Coherences, 36%) | **Holds** | Quarter Cap, Two Coherences & $x \le 0.36$ are written + rational/`mpmath` interval proofs; `Probe.lean` checks finite recovery/panel only | Keep analytic/entropy bounds clearly scoped as non-Lean |

---

## Lean Files Clean to Land (vs. Hold / Exclude)

### Clean to Land Now (fresh logs, standard axioms, non-vacuous, self-contained theorems)
- **Frontier (`obelisk-frontier/lanes/`):**
  - `hcfour/HC4Fourteen.lean` (direct `Dag 12 14` theorem importing `HC4Nine`)
  - `hcfour/step-01-fourteen/TriCubic.lean` (helper lemmas; keep clearly labeled as helpers)
  - `horizon/Sharp.lean` (`horizon 1 = 3` on `ConfinementClock.Hexagon.clockwise`)
  - `lcs/step-01-eight/EightRow.lean` (8-row 1-vs-8 attainment witness; label as attainment, not lower bound)
- **Core Program (`obelisk-v6-wt/`):**
  - `participation-trace/center/Probe.lean` and `Reference.lean`
  - `higher-frontier-dec18/foundation/Probe.lean` and `otherness/Probe.lean` (choice-free `Q_8` operational iff + 4-device separation)
  - `odd-routing/compatibility/PathCert.lean`, `Residue.lean`, `Solve.lean`, `Launch.lean` (with scoped header)
  - `continuation-readout/addresses/Probe.lean` (60 theorems) and `continuation-readout/identity/Probe.lean` (41 theorems)
  - `origin-survival/synthesis/span/Probe.lean` (20 theorems)
  - `witness-encounter/boundary/coincidence/Probe.lean` (30 theorems)
  - `forcing/.../third/loss/complementary/Probe.lean` (39 theorems)
  - `admissible-operations/compulsory/Probe.lean` (27 theorems) and `admissible-operations/capacity/Probe.lean` (36 theorems)
- **Mathematics (`obelisk-v6-wt/`):**
  - `c76-fusion-2cat/obelisk-gauging-reduction/naturality/Naturality.lean` (151 theorems)
  - `c76-fusion-2cat/obelisk-gauging-reduction/tensor-coherence/TensorCoherence.lean` (191 theorems)
  - `public-record-magic-limit/.../extremal/returns/Packed.lean`, `Moments.lean`, `Probe.lean` (and `extremal/Reduction.lean`)
  - `location-completion/obelisk-quadratic-reduction/rank6-twentynine/RankSixTwentyNine.lean` (43 theorems; keep `Covered29` conditional explicit)
  - `location-completion/obelisk-quadratic-reduction/nine-edit/pairwise/q32/square/Limit.lean`, `Probe.lean`, `cycle/Close26.lean` (keep `MenuFacts` conditional explicit)
  - `fourth-moment-all-n/directional-exchange-lift/Probe.lean` and `Charges.lean` (exchange identities + 5-slab integer budget covers)

### Hold Until Quick Fix / Recompile
- `c76fusion/CenterInvariants.lean` — re-run `bin/lean1` to clear stale `.out` after `01:11` docstring edit.
- `c76fusion/step-02-table/BoundaryProducts.lean` — re-run `bin/lean1` to compile the 55 trailing lines (L1158–1212) and refresh `receipts.sha256`.
- `horizon/TickCount.lean` (+ `Lower.lean`) — strip unused `import Obelisk.Recovery` and tighten docstring.
- `higher-frontier-dec18/otherness/Common.lean` — refresh stale `Common.log`.

### Do NOT Land in `WALL.md` (Keep as Research / Certificate Artifacts Only)
- `multi-cut-complexity/.../joint83/five/Projected.lean` — 842 hardcoded scalar dot-product certificate checker, not a general exclusion theorem.
- `multi-cut-complexity/.../joint83/six/Last.lean` — 2-row dual-mask certificate checker, not a general exclusion theorem.
- `admissible-operations/compulsory/replay/supply/Interference.lean` — legacy replay fixture containing `native_decide`.
- `01a28206/consistency/Consistency.lean` — 105-line helper/wrapper file (if desired, fold its `returnLaw` uniqueness lemma cleanly; do not land under the incidence/preserve-swap headline).
- `lowrank-three-reduction/large-split/Probe.lean` — narrow finite recovery/panel wrapper (`omega` inequalities only; real results are Python/written).
- `s4-compose/transport/Probe.lean` & `transport/joint/Probe.lean` — thin Obelisk-wrapper probes accompanying C++/Python studies.
