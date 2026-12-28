# Track 5 Report: Formal Lean 4.36.0 Bridge Uniting `StandardComplexity` (`P`, `NP`, `P/poly`, `P^{⊥_∞}`), `#SAT` Minimum-Probe Repair Duality, `PanelCost`, and `TripleCutRank` / `SQS`

## 1. Executive Summary

We composed and kernel-verified **`UnifiedComplexityDuality.lean`** (2,414 lines of Lean 4.36.0, `set_option autoImplicit false`, `-j1 -DwarningAsError=true`, **0 warnings**, **0 `sorry`**, **0 `native_decide`**, **0 custom axioms**) inside `/Users/will/Developer/obelisk-v6-wt/completeness-pnp-cycle2/p5-standard-complexity-bridge/`.

In a **single unified Lean 4.36.0 kernel environment**, `UnifiedComplexityDuality.lean` imports and bridges the live read-only `.olean` artifacts of:
- `ObeliskStandardComplexity` (`/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/lean/StandardComplexity.lean`),
- `Lane3.ObeliskFrontier` (`/Users/will/Developer/obelisk-v6-wt/lane3-dynamic-ports-noisy-synthesis-and-approval/lean/ObeliskFrontierDualityAndTransvection.lean`),
- `PanelCost` (`/Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean`), and
- `ObeliskV6.Analysis.Information.SignCircuitCut` (`/Users/will/Developer/obelisk-v7/ObeliskV6/Analysis/Information/SignCircuitCut.lean`), alongside the `TripleCutRank` / `SQS` $\mathbb{F}_2$ cut operator $J_{2^r} \oplus I_{2^r}$ (`matJXorI`).

Every exported theorem was audited with `#print axioms` (`UnifiedComplexityDuality.lean.out`) and depends strictly on standard Lean axioms (`[propext, Classical.choice, Quot.sound]` or `[propext, Quot.sound]`).

---

## 2. Summary of Kernel-Proved Theorems

### Bridge 1 — Textbook `ClassP` / `ClassNP` / `ClassPpoly` ↔ `PolySignClass` & `PanelCost` Superpolynomial Multiplicative-Complexity Separation

Rather than assuming a circuit-simulation hypothesis, Section 1 proves the **full Pippenger–Fischer multi-tape `DTM`-with-advice to `(other, change)` circuit compilation theorem** from first principles inside Lean 4.36.0:

| Theorem | Statement & Role | Axioms |
| :--- | :--- | :--- |
| `dtm_advice_to_decider` | Compiles $T$ transitions of any multi-tape `DTM` $M$ with advice string $a$ on $N$-bit inputs into a shared-wire `(other, change)` `Decider N` of gate count $\le K_M (T + 1)^3$ via a 4-sublayer one-hot register rollout (`compileDTMStep`, `compileDTMRollout`). | `[propext, Classical.choice, Quot.sound]` |
| `ClassPpoly_to_PolySignClass` | **Unconditional `P/poly ⊆ PolySignClass`:** Every language $L \in \mathrm{ClassPpoly}$ satisfies $\mathrm{toCoded}\ L \in \mathrm{PolySignClass}$. | `[propext, Classical.choice, Quot.sound]` |
| `ClassPpoly_imp_poly_panelCost_J_one` | Every $L \in \mathrm{ClassPpoly}$ has polynomially bounded slice multiplicative complexity: $\exists k, C_0,\ \forall N,\ \mathrm{PanelCost.J}\ 1\ (L|_N) \le C_0 (N + 1)^k$ (via `PanelCost.one` $J_1(f) = \mathrm{andCost}(f) \le \mathrm{gateCount}$). | `[propext, Classical.choice, Quot.sound]` |
| `bridge1a_superpoly_panelCost_separates_ClassP_ClassNP` | **Bridge 1(a):** `ClassP ⊆ ClassPpoly`, and for any $L \in \mathrm{ClassNP}$, if either $\forall k, C_0,\ \exists N,\ \mathrm{PanelCost.J}\ 1\ (L|_N) > C_0 (N + 1)^k$ or $\mathrm{toCoded}\ L \notin \mathrm{PolySignClass}$, then **$L \notin \mathrm{ClassPpoly}$**, **$\mathrm{ClassP} \neq \mathrm{ClassNP}$**, there exists $d \in \mathrm{Asymptotic.annihilator}\ \mathrm{ClassP}$ with $\forall m,\ L(d_m.1) \neq L(d_m.2)$, and for every exhausting `ClassP`-panel $\mathrm{panel}$, $\forall m,\ \mathrm{Asymptotic.E}(\mathrm{panel}\ m)\ L = 1$. | `[propext, Classical.choice, Quot.sound]` |
| `PolySignClass_not_exhaustible` | Constructive diagonal proof (via `nonuniform_zero_gate_not_exhaustible`) that **no** countable schedule $\mathrm{panel} : \mathbb{N} \to \mathrm{List}(\mathrm{CodedInput} \to \mathrm{Bool})$ can exhaust `PolySignClass`. | `[propext, Classical.choice, Quot.sound]` |
| `bridge1b_uniform_vs_nonuniform_panel_duality` | **Bridge 1(b):** Joint theorem contrasting uniform completeness (`exists_exhausting_P_panel`, `Asymptotic.double ClassP = ClassP`, and `ClassP → PolySignClass`) against non-uniform uncountability (`ClassPpoly_not_exhaustible` and `PolySignClass_not_exhaustible`) alongside `SignCircuitCut.poly_circuit_escape` (`Shannon.ent ![1/2, 1/2] = Real.log 2`). | `[propext, Classical.choice, Quot.sound]` |

---

### Bridge 2 — `#SAT` Minimum-Probe Repair Duality (`ObeliskFrontierDualityAndTransvection`) ↔ `ClassP` / `ClassNP` / `SharpP` & Annihilator Collisions

Section 2 connects `Lane3.ObeliskFrontier.obelisk_probe_sat_cnf_minimum_repair_duality` directly to `ObeliskStandardComplexity`:

| Theorem | Statement & Role | Axioms |
| :--- | :--- | :--- |
| `cnf_probe_repair_sat_vs_unsat` | For every $n$-variable CNF $\Phi$: `optProbeRepairCount Φ = sharpSat Φ`; $\Phi$ is SAT iff `minProbeRepairCost Φ = n` (with $\ge 1$ cost-$n$ resolving mask); $\Phi$ is UNSAT iff `optProbeRepairCount Φ = 0` and every resolving probe mask costs $\ge n + 1$ (attaining $n + 1 \le \mathrm{minProbeRepairCost}\ \Phi \le 2n$ whenever $\Phi$ has no syntactic empty clause `[]`, via `allTrue_resolves_of_nonempty_clauses`). | `[propext, Classical.choice, Quot.sound]` |
| `decodePackedCNF_encodePackedCNF` & `encodePackedCNF_injective` | Constructive self-delimiting binary codec `encodePackedCNF : PackedCNF → BitString` and total decoder `decodePackedCNF : BitString → PackedCNF` satisfying `decodePackedCNF (encodePackedCNF P) = P`. | `[propext, Quot.sound]` |
| `bridge2a_orthogonal_cnf_probe_repair_jump` | **Bridge 2(a):** Any `ClassP`-orthogonal sequence of opposite-SAT CNF pairs $(\Phi_k^+, \Phi_k^-) \in \mathrm{CNF}(n_k)^2$ translates identically into Obelisk Use-Synthesis tables whose minimum probe-repair threshold jumps at every stage ($\mathrm{minCost}(\Phi_k^+) = n_k$ with $\#\mathrm{opt} = \#\mathrm{SAT} \ge 1$ vs all resolving costs $\ge n_k + 1$ and $\#\mathrm{opt} = \#\mathrm{SAT} = 0$ on $\Phi_k^-$) while every fixed polynomial-time `DTM` $q \in \mathrm{ClassP}$ eventually agrees on their encodings, locking `Asymptotic.E (panel m) L_sat = 1` for all $m$ and certifying `ClassP ≠ ClassNP` whenever $L_{\mathrm{sat}} \in \mathrm{ClassNP}$. | `[propext, Classical.choice, Quot.sound]` |
| `bridge2b_np_complete_sat_iff_probe_repair_annihilator_and_sharpP` | **Bridge 2(b):** For any total CNF decoder `dec : BitString → PackedCNF`: (1) `#SAT` witness counts (including any `SharpP` verifier realization) equal `optProbeRepairCount (dec x).2` identically on every `x : BitString`; and (2) when `NPComplete L_sat`, `ClassP ≠ ClassNP` holds **iff** there exists $d \in \mathrm{Asymptotic.annihilator}\ \mathrm{ClassP}$ whose decoded Obelisk Use-Synthesis pairs jump across the $n$ vs $\ge n + 1$ probe-repair threshold at every stage. | `[propext, Classical.choice, Quot.sound]` |

---

### Bridge 3 — Multi-Block & `TripleCutRank` / `SQS` Entropy-Cost Bridge

Section 3 unites `PanelCost.threshold`, `PanelCost.decoder`, `SignCircuitCut.cut_wires_card_le`, `SignCircuitCut.blockSwitch_changeCount_ge`, and `TripleCutRank` ($J_{2^r} \oplus I_{2^r}$ over $\mathbb{F}_2$):

| Theorem | Statement & Role | Axioms |
| :--- | :--- | :--- |
| `universal_decider_changeCount_le` & `panelCost_J_one_le_J_add_pow` | Every $w$-bit decoder `g : Input w → Bool` compiles into an `(other, change)` `Decider w` with $\le 2^w - 1$ `.change` gates, proving the universal width-$w$ trade-off $\mathrm{PanelCost.J}\ 1\ f \le \mathrm{PanelCost.J}\ w\ f + (2^w - 1)$ for all $w > 0$. | `[propext, Classical.choice, Quot.sound]` |
| `multiblock_switch_panelCost_E_eq_one` | Joins `PanelCost.threshold` with `SignCircuitCut.blockSwitch_changeCount_ge`: on any $K$-block coupled odd-cube switch ($K d_0 \ge 1$), $\mathrm{PanelCost.E}\ s\ w\ f = 1$ whenever $0 < w$ and $s + 2^w < K d_0$. | `[propext, Classical.choice, Quot.sound]` |
| `cut_encoder_width_lt_forces_entropy_one` & `cutE_eq_one_of_width_lt` | Across any cut $(n_L, n_R)$ embedding $J_{2^r} \oplus I_{2^r}$ ($r \ge 1$, as realized by `SQS` / $K_k$ across the balanced triple-cut $\mathcal{T}_A \sqcup \mathcal{T}_B$ at $r = (m-4)/2$), **every** shared-program cut-encoder $Q_L : \mathrm{PanelCost.Encoder}\ n_L\ w$ of width $w < r$ collides on two distinct left states (via `SignCircuitCut.cut_wires_card_le`), producing an explicit same-right-half opposite-answer pair $(x^+, x^-)$ with `Asymptotic.conditional (crossCutPanel Q_L) f x^+ x^- = 1`, forcing `Asymptotic.E (crossCutPanel Q_L) f = 1` (even when all $n_R$ right-side wires are exposed for free!), `Asymptotic.E (PanelCost.panel (liftLeftEncoder nR Q_L)) f = 1`, `cutE s w f = 1` **for all internal AND budgets $s \in \mathbb{N}$**, and an explicit right-cut fiber $x_R$ with `Asymptotic.E (PanelCost.panel Q_L) f_{x_R} = 1`. | `[propext, Classical.choice, Quot.sound]` |
| `bridge3_triple_cut_and_multiblock_panelCost_entropy` | **Bridge 3 Master Theorem:** Combines `PanelCost.threshold`, the width-$w$ trade-off, budget-independent $w < r$ cross-cut entropy $E = 1$, `(matJXorI (2^r))^2 = 1` with full $\mathbb{F}_2$-rank $2^r$ and quadratic cross-gate bound $2^r \le s_{\mathrm{quad}} + 2$, and the $K$-block switch entropy threshold in one joint statement. | `[propext, Classical.choice, Quot.sound]` |

---

## 3. Reproducible Verification

Run inside `/Users/will/Developer/obelisk-v6-wt/completeness-pnp-cycle2/p5-standard-complexity-bridge` (zero `lake build`, read-only `.olean` caches only):

```bash
bash /Users/will/Developer/obelisk-v6-wt/completeness-pnp-cycle2/p5-standard-complexity-bridge/verify.sh
```
