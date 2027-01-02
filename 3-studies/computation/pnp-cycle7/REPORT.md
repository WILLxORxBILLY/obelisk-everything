# P vs NP Cycle 7: Pure-Obelisk Breakthroughs, `# governor` Unification, & Super-`n` / Super-Symplectic `PanelCost.J 1` Bounds

**Workspace:** `/Users/will/Developer/obelisk-v6-wt/pnp-cycle7/`
**Toolchain:** Lean 4.36.0 (`-j1 -DwarningAsError=true`, `set_option autoImplicit false`, zero `sorry` / `admit` / `native_decide` / custom axioms; standard axioms `[propext, Classical.choice, Quot.sound]` only) + Python 3.12 + Native `obelisk-core` & `obelisk-local`
**Isolation:** `/Users/will/Developer/obelisk-v7` (`a8768943`, `v7.0-wave8-freeze`), `/Users/will/ArkenOS`, and `pnp-cycle3..6` kept 100% read-only; zero `lake build` invocations.

## 1. Executive Summary & Reproducible Verification

Cycle 7 advances the P vs NP frontier strictly through native Obelisk algorithms (`Obelisk.Recovery`, `Obelisk.recovery_iff_constant_on_fibres`, `ForceDictionary`, `PanelCost`, `SignCircuitCut.Decider`, `SinkTwo.Dag`, `Nine`, `obelisk-core`, and `obelisk-local`), folding in the 219-page `# governor` architectural rulings and resolving three major Cycle-6 / `multi-cut-complexity` barriers in the Lean 4.36.0 kernel:

1. **Unconditional Super-Symplectic & Hybrid `PanelCost.J 1` Bounds (`(2/3)n + 1` & `t + 8r + 1`)**:
   Proves the multiplicative odd-residue group law `resMul` on `Nine.Res`, the universal mod-8 `(pol₂, four₄)` radical-detection inequality $n + k \le 2s$ whenever $2^{n - \lfloor s/2 \rfloor} \mid W_f$, and the constructive `SignCircuitCut.Decider → XorAndDag 0 → SinkTwo.Dag` isomorphism (`xorAndDag0ToSinkTwoDag`), lifting $8r + 1 \le \operatorname{PanelCost.J}_1(\mathrm{HC}_4^{\oplus r})$ ($\frac{2}{3}n + 1$ on $n = 12r$ wires, shattering the $n/2 = 6r$ symplectic rank ceiling and Cycle 6's $3r$ quadratic floor) and $t + 8r + 1 \le \operatorname{PanelCost.J}_1(\mathrm{hc4ConjHybrid}(r, t))$ directly onto native `PanelCost.J 1`.
2. **Constructive Wire-Dependent Exceptional-Block Gate Elimination & Super-`n` `PanelCost.J 1` Bounds**:
   Proves `eliminateOneConjGate` and `xorAndDag_conj_direct_sum_elim` for arbitrary nonlinearly entangled `XorAndDag` circuits computing $g(y) + (\prod_{i=0}^{m-1} x_i)\,h(y)$ over $\mathbb{F}_2$, strips all gate-operand constants (`xorAndDag_strip_gate_constants`) to bit-budget $B(q, k) = k^2 + 2qk + q + 1 < 2^q$, and proves unconditional super-`n` bounds $n + 1 \le J_1(F_n)$ ($n \ge 9$), $n + 7 \le J_1(F_n)$ ($n \ge 11$), and $n + 27 \le J_1(F_n)$ ($n \ge 13$).
3. **First Lean 4.36.0 Proof of the $\lceil 3q/2 \rceil - d$ & $5n/4 - d$ Directional-Disperser Lower Bounds via Native Obelisk Fibre-Collision**:
   Drives the prefix/suffix circuit split directly through `Obelisk.recovery_iff_constant_on_fibres suffixObs id`: when $2s + 2d < 3q$ and $p = q - d < s$, $2r < q$ ($r = s - p$) forces a non-recoverable `suffixObs : \mathbb{F}_2^q \to (\mathbb{F}_2^2)^r$ fibre collision $a \ne b$ ($h = a + b \ne 0$). Our constructive two-point idempotent restriction algorithm (`prefix_idempotent_flat_linearization`) chooses among $\{\alpha_L, \alpha_R, \alpha_L + \alpha_R\}$ via $u(u + \kappa) = (1 + \kappa)u$ over $\mathbb{F}_2$ to linearize all $p$ prefix gates on an affine $(\ge d)$-flat $a + \ker M$ containing $\{a, b\}$, collapsing all $r$ suffix wires to $+h$-invariants and forcing a constant directional derivative $\Delta_h g$ on $a + \ker M$. Combined with `xorAndDag_conj_direct_sum_elim`, this yields $3q \le 2 J_1(g) + 2d$ and $2n + q \le 2 J_1(F_n) + 2d + 2$ ($5n/4 - d - O(1)$ at $q = \lfloor n/2 \rfloor$).
4. **All-$k$ Arbitrary-Precision Spectral Collision & 1-Bit `Obelisk.Recovery` Repair**:
   Generalizes the 5-bit ($k = 1$) `Sink.lean` and 7-bit ($k = 2$) `SinkRankTwo` collision symbolically to **all** $k \in \mathbb{N}$ on $2k + 3$ bits: proves $W_{k, \mu}(\xi) = 2^{k+1}\,\widehat{W}_{k, \mu}(\xi)$, proves $\widehat{W}_{k, \mathrm{false}} \bmod 2^{k+1} = \widehat{W}_{k, \mathrm{true}} \bmod 2^{k+1}$ across all $2^{2k+3}$ frequencies (defeating any fixed $B$-bit spectral residue precision once $k + 1 \ge B$), and repairs recovery with 1 DC bit via `Obelisk.recovery_iff_constant_on_fibres`.
5. **`# governor` Collision-Colouring, Reversible Predictive Synthesis, & Dead-Routes C1–C6**:
   Formalizes shared-tag recovery iff proper coloring of the multi-gate collision graph (`obelisk_shared_tag_chromatic_iff`, 1 bit per single pairwise merge vs. $\lceil \log_2 N \rceil$ bits across $\binom{N}{2}$ simultaneous merges), reversible predictive synthesis iff command transition injectivity on predictive profiles (`governor_reversible_predictive_synthesis_iff`) plus the 6-charge merger unbounded horizon obstruction ($M(0..8) = [1, 2, 3, 5, 9, 15, 26, 43, 73]$), unique-factorization self-calibration iff complement-freeness (`EvenDeg(Fin 4)`, $16/16$ decoded), rival refutations (`B_c(A)`, `Q_s`, `F_cocycle`), and Dead-Routes C4 (`crown_m`), C5 (`triple18`), and C6 ($\lceil d/2 \rceil$ translation-conflict ceiling).

Run the standalone verification suite from `/Users/will/Developer/obelisk-v6-wt/pnp-cycle7/`:

```bash
./verify.sh          # Hygiene + 5-pillar native Obelisk receipts + olean verification + 30-theorem axiom audit
./verify.sh --cold   # Force cold single-core Lean 4.36.0 (-j1 -DwarningAsError=true) rebuild of all 3 modules
```

## 2. Mathematical Formulation of Cycle-7 Pillars

### 2.1 Pillar 1: Universal Mod-8 `(pol₂, four₄)` Radical Detection & Super-Symplectic `HC_4^{\oplus r}`

For odd integers $u \equiv (-1)^p + 4h \pmod{8}$ (`Nine.Res u p h` with $p, h \in \mathbb{Z}_2$), Cycle 7 proves the exact group homomorphism (`resMul`):
$$(-1)^{p_1} (-1)^{p_2} + 4\bigl((-1)^{p_1} h_2 + (-1)^{p_2} h_1 + 4 h_1 h_2\bigr) \equiv (-1)^{p_1 + p_2} + 4(h_1 + h_2) \pmod{8}.$$
For any $s$-AND `SinkTwo.Dag n s` computing $f : \mathbb{F}_2^n \to \mathbb{F}_2$ whose Walsh spectrum satisfies $2^{n - \lfloor s/2 \rfloor} \mid W_f(t)$ with odd normalized quotient $S_1(t) = W_f(t) / 2^{n - \lfloor s/2 \rfloor}$ encoded mod 8 by $(p(t), h(t))$, let $R \subseteq \mathbb{F}_2^n$ be an $\mathbb{F}_2$-subspace of cardinality $|R| = 2^k$ inside the quadratic radical $\operatorname{rad}(\operatorname{pol}_2(p))$ such that every $x \in R \setminus \{0\}$ is detected by the 4th-order cube derivative:
$$\exists\, y, z, w \in \mathbb{F}_2^n,\quad \operatorname{four}_4(h)(x, y, z, w) = \sum_{S \subseteq \{x, y, z, w\}} h\!\left(\sum_{v \in S} v\right) \ne 0.$$
Then `universal_mod8_radical_detection_dag_bound` proves
$$n + k \le 2s,$$
and `universal_two_wire_panel_to_dag_succ` lifts any width-2 panel to an $(m + 1)$-AND DAG. For $\mathrm{HC}_4^{\oplus r}$ on $n = 12r$ wires, $W_{\mathrm{HC}_4^{\oplus r}}(t) = 16^r \prod_{\ell=1}^r S_1(t^{(\ell)})$ has $\operatorname{rank}(\operatorname{pol}_2(p)) = 6r$ and radical dimension $k = 6r$ fully detected by $\operatorname{four}_4(h)$ ($63/63$ nonzero radical vectors per block). At $s = 8r$, $n - \lfloor s/2 \rfloor = 8r = 2 \cdot 4r$ so $16^r = 2^{4r} \cdot 2^{4r}$ divides $W$ at depth $8r$, yet $n + k = 18r > 16r = 2s$ contradicts $s = 8r$, forcing:
$$\operatorname{PanelCost.J}_1(\mathrm{HC}_4^{\oplus r}) \ge 8r + 1 = \frac{2}{3}n + 1, \qquad J_2(\mathrm{HC}_4^{\oplus r}) \ge 8r.$$

### 2.2 Pillar 2: Constructive Exceptional-Block Gate Elimination & Super-`n` Census Bounds

Given any $s$-AND `XorAndDag m q s` ($m \ge 2$) computing
$$F(x, y) = g(y) + \left(\prod_{i=0}^{m-1} x_i\right) h(y)$$
with an anchor $y_0 \in \mathbb{F}_2^q$ satisfying $h(y_0) = 1$, let $i_0 < s$ be the **first** gate index whose left or right affine operand has nonzero $x$-support ($c_x(r) = 1$). Because all gates $j < i_0$ are independent of $x$, evaluating gate $i_0$'s active operand $L_0(x, y, g_{< i_0}) = x_r + L_{\mathrm{rest}}(x', y, g_{< i_0})$ at the anchor $(1^m, y_0)$ gives $b \in \mathbb{F}_2$, and substituting the wire-dependent relation
$$x_r \;\leftarrow\; b + L_{\mathrm{rest}}(x', y, g_{< i_0})$$
clamps $L_0 \equiv b$, collapses gate $i_0$'s output $g_{i_0} = b \cdot R_0$ into a linear combination of $(1, x', y, g_{< i_0})$, preserves $(x_0, \dots, x_{m-1}) = 1^m$ at $y = y_0$ when $x' = 1^{m-1}$, and eliminates gate $i_0$ cleanly (`eliminateOneConjGate`, `xorAndDag_conj_direct_sum_elim`).

Stripping operand constants via $(c_L + \ell_L)(c_R + \ell_R) = \ell_L \ell_R + c_R \ell_L + c_L \ell_R + c_L c_R$ (`xorAndDag_strip_gate_constants`) bounds the exact specification bit count of $k$-AND circuits on $q$ inputs by:
$$B(q, k) = 2 \sum_{i=0}^{k-1} (q + i) + (q + k + 1) = k^2 + 2qk + q + 1.$$
Whenever $B(q, k) < 2^q$, pigeonhole (`exists_leaf_function_exceeding_k_gates`) yields $g_q : \mathbb{F}_2^q \to \mathbb{F}_2$ with $J_1(g_q) \ge k + 1$, and transferring onto $F_n(x, y) = g_q(y) \oplus \bigwedge_{i < n - q} x_i$ (`superlinear_conj_direct_sum_panelCost_bound`) proves:
- $B(8, 9) = 234 < 256 \implies \operatorname{PanelCost.J}_1(F_n) \ge n + 1$ for all $n \ge 9$;
- $B(10, 17) = 640 < 1024 \implies \operatorname{PanelCost.J}_1(F_n) \ge n + 7$ for all $n \ge 11$ (and $B(10, 16) = 587 < 1024 \implies n + 6$);
- $B(12, 39) = 2470 < 4096 \implies \operatorname{PanelCost.J}_1(F_n) \ge n + 27$ for all $n \ge 13$.

### 2.3 Pillar 3: `# governor` Collision-Graph Coloring & Reversible Predictive Synthesis

- **Shared-Tag Collision-Graph Chromatic Equivalence (`obelisk_shared_tag_chromatic_iff`)**: For a family of observations $\{f_i : X \to Y_i\}_{i \in I}$ and target $q : X \to Q$, a single shared auxiliary tag $\tau : X \to T$ enables simultaneous Obelisk recovery across every $i \in I$ iff $\tau$ properly colors the union collision graph:
  $$E_{\mathrm{col}}(x_1, x_2) \;\Longleftrightarrow\; q(x_1) \ne q(x_2) \;\land\; \exists\, i \in I,\; f_i(x_1) = f_i(x_2).$$
  On $|X| = N$ inputs with $q = \mathrm{id}$, any single pairwise merge requires $1$ bit ($2$ tags), whereas all $\binom{N}{2}$ pairwise merges induce $K_N$ and force $|T| \ge N$ ($\lceil \log_2 N \rceil$ bits; `shared_tag_pairwise_merge_exponential_separation`).
- **Reversible Predictive Synthesis & 6-Charge Merger Obstruction (`governor` pp. 73, 218–219)**: A predictive state transition system embeds into a finite reversible machine (`Function.Bijective (step c)`) iff every command $c$ acts **injectively** on predictive profiles (`governor_reversible_predictive_synthesis_iff`). In the rigid 6-charge receiver system, states $4$ and $5$ disagree under probe $B$ yet merge under action $A$ ($A(4) = A(5) = 1$), causing the exact reversible capacity recurrence $M(0..8) = [1, 2, 3, 5, 9, 15, 26, 43, 73]$ to diverge (`governor_six_charge_nonreversible_obstruction`).
- **Unique-Factorization Self-Calibration (`governor` p. 219)**: Zero-bit recovery of `(twist, graph)` under global edge-complement mask holds iff the allowed graph family $\mathcal{F}$ is complement-free (`governor_unique_factorization_calibration_iff`); on $4$ vertices, complementing changes every vertex degree by $3$ (odd), so $\mathrm{EvenDeg}(\mathrm{Fin}\;4)$ ($8$ graphs, $16$ masked states) is $100\%$ self-calibrating (`evenDeg_complement_free_self_calibration`).

### 2.4 Pillar 5: Pure-Obelisk Fibre-Collision Disperser Bound & All-$k$ Spectral Precision

1. **Obelisk Fibre-Collision Directional-Disperser Theorem (`obelisk_directional_disperser_xorAndDag_bound`)**:
   Suppose $g : \mathbb{F}_2^q \to \mathbb{F}_2$ is a $d$-dimensional directional affine disperser ($d \le q$): on every affine subspace $a + V$ with $|V| \ge 2^d$ and every $h \in V \setminus \{0\}$, $v \mapsto g((a + v) + h) + g(a + v)$ is nonconstant on $V$. If an $s$-AND DAG $C$ computed $g$ with $2s + 2d < 3q$:
   - When $s > q - d$, split $s = p + r$ with $p = q - d$ and $2r < q$. Define $\mathrm{suffixObs} : \mathbb{F}_2^q \to (\mathbb{F}_2^2)^r$ recording the $2r$ prefix-truncated operands of the $r$ suffix gates. Because $2^{2r} < 2^q$, `Obelisk.recovery_iff_constant_on_fibres suffixObs id` refutes recovery and yields $a \ne b$ ($h = a + b \ne 0$) with $\mathrm{suffixObs}(a) = \mathrm{suffixObs}(b)$.
   - Inductively across the $p$ prefix gates (`prefix_idempotent_flat_linearization`), pull back gate $i$'s operands to $(c_L + \alpha_L \cdot z, c_R + \alpha_R \cdot z)$. Choose $m_i = \alpha_L$ if $\alpha_L \cdot h = 0$, $m_i = \alpha_R$ if $\alpha_R \cdot h = 0$, and $m_i = \alpha_L + \alpha_R$ when $\alpha_L \cdot h = \alpha_R \cdot h = 1$ (where $(c_L + \alpha_L \cdot z)(c_R + \alpha_R \cdot z) = u(u + \kappa) = (1 + \kappa)u$ over $\mathbb{F}_2$).
   - Then $h \in V = \ker M$, $|V| \ge 2^{q - p} = 2^d$, every prefix form has constant $+h$-derivative equal to its difference across $(a, b)$ (`= 0` on all $2r$ suffix prefix-operands!), every suffix wire is $+h$-invariant on $a + V$, and $\Delta_h g$ collapses to a constant on $a + V$ — contradiction! Thus:
     $$3q \le 2\,\operatorname{PanelCost.J}_1(g) + 2d, \qquad 2n + q \le 2\,\operatorname{PanelCost.J}_1(F_n) + 2d + 2.$$
2. **All-$k$ Arbitrary-Precision Spectral Collision (`walshPrec_eq_pow_mul_normWalshPrec`, `obelisk_arbitrary_precision_walsh_collision_and_repair`)**:
   On $(a, b, c) \in \mathbb{F}_2 \times \mathbb{F}_2^{k+1} \times \mathbb{F}_2^{k+1}$ ($2k + 3$ bits), define $f_{k, \mu}(a, b, c) = a \sum_{i=0}^k b_i c_i + (1 + a)\,\mu\,b_0$. Slicing $a \in \{0, 1\}$ and applying $k + 1$ copies of `SinkTwo.PairCase.quadratic` gives for every $k \in \mathbb{N}$ and $\xi = (u, v, w)$:
   $$W_{k, \mu}(u, v, w) = 2^{k+1}\!\left((-1)^{u + v \cdot w} + 2^{k+1}\,\mathbf{1}[v = \mu e_0 \land w = 0]\right).$$
   Modulo $2^{k+1}$, the normalized quotients $\widehat{W}_{k, \mathrm{false}}$ and $\widehat{W}_{k, \mathrm{true}}$ collide identically at $(-1)^{u + v \cdot w} \bmod 2^{k+1}$ across **all** $2^{2k+3}$ frequencies, proving no fixed $B$-bit Walsh residue precision suffices once $k + 1 \ge B$, while adjoining the single next DC bit $\mathbf{1}[\widehat{W}_{k, \mu}(0) = 1 + 2^{k+1}]$ compiles an exact `Obelisk.Recovery` decoder.

## 3. Complete 30-Theorem Lean 4.36.0 Kernel Audit

All 3 modules compile single-core under `/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean -j1 -DwarningAsError=true` with `0` warnings and `0` `sorryAx`.

| # | Module | Kernel-Verified Theorem | Exact Mathematical Statement / Guarantee | Axioms |
| :- | :--- | :--- | :--- | :--- |
| 1 | `GovernorMod8AndCollisionReuse` | `resMul` | Odd mod-8 residue multiplication $(p_1, h_1) \otimes (p_2, h_2) \mapsto (p_1 + p_2, h_1 + h_2)$ | `[propext, Classical.choice, Quot.sound]` |
| 2 | `GovernorMod8AndCollisionReuse` | `universal_symplectic_isotropic_image_bound` | Symplectic rank-nullity isotropic image dimension bound over $\mathbb{F}_2$ | `[propext, Classical.choice, Quot.sound]` |
| 3 | `GovernorMod8AndCollisionReuse` | `universal_mod8_radical_detection_dag_bound` | Universal $n + k \le 2s$ `SinkTwo.Dag` lower bound from $(\operatorname{pol}_2, \operatorname{four}_4)$ radical detection | `[propext, Classical.choice, Quot.sound]` |
| 4 | `GovernorMod8AndCollisionReuse` | `universal_two_wire_panel_to_dag_succ` | Width-2 panel of cost $m$ embeds into `SinkTwo.Dag n (m + 1)` | `[propext, Classical.choice, Quot.sound]` |
| 5 | `GovernorMod8AndCollisionReuse` | `hc4_direct_sum_mod8_bound` | $\mathrm{HC}_4^{\oplus r}$ ($r \ge 1$): $8r + 1 \le s$ on `SinkTwo.Dag` and $8r \le m$ on width-2 panels | `[propext, Classical.choice, Quot.sound]` |
| 6 | `GovernorMod8AndCollisionReuse` | `decider_to_xorAndDag` | Exact translation `SignCircuitCut.Decider (m + n) → XorAndDag m n D.changeCount` | `[propext, Classical.choice, Quot.sound]` |
| 7 | `GovernorMod8AndCollisionReuse` | `eliminateOneConjGate` | Constructive 1-gate wire-dependent elimination on $g(y) + (\prod x_i) h(y)$ ($m \ge 2$) | `[propext, Classical.choice, Quot.sound]` |
| 8 | `GovernorMod8AndCollisionReuse` | `xorAndDag_conj_direct_sum_elim` | Iterated $(t)$-gate conjunction elimination reducing $(t + 1, n, s) \to (0, n, s - t)$ | `[propext, Classical.choice, Quot.sound]` |
| 9 | `GovernorMod8AndCollisionReuse` | `xorAndDag_strip_gate_constants` | Constant-free operand normalization preserving gate count $s$ and all evaluations | `[propext, Classical.choice, Quot.sound]` |
| 10 | `GovernorMod8AndCollisionReuse` | `exists_leaf_function_exceeding_k_gates` | Exact $B(q, k) = k^2 + 2qk + q + 1 < 2^q \implies \exists g_q$ requiring $> k$ AND gates | `[propext, Classical.choice, Quot.sound]` |
| 11 | `GovernorMod8AndCollisionReuse` | `superlinear_conj_direct_sum_panelCost_bound` | Transfers $B(q, k) < 2^q$ onto $n + (k - q) \le \operatorname{PanelCost.J}_1(F_n)$ for all $n \ge q + 1$ | `[propext, Classical.choice, Quot.sound]` |
| 12 | `GovernorMod8AndCollisionReuse` | `superlinear_n_plus_1_7_27_panelCost_corollaries` | Unconditional $n + 1$ ($n \ge 9$), $n + 7$ ($n \ge 11$), and $n + 27$ ($n \ge 13$) bounds on `PanelCost.J 1` | `[propext, Classical.choice, Quot.sound]` |
| 13 | `GovernorMod8AndCollisionReuse` | `obelisk_shared_tag_chromatic_iff` | Shared auxiliary tag recovers across $\{f_i\}_{i \in I}$ iff it properly colors $G_{\mathrm{col}}$ | `[propext, Classical.choice, Quot.sound]` |
| 14 | `GovernorMod8AndCollisionReuse` | `shared_tag_pairwise_merge_exponential_separation` | Single pairwise merge uses 2 tags vs. all pairwise merges on $N$ inputs require $\ge N$ tags | `[propext, Classical.choice, Quot.sound]` |
| 15 | `GovernorMod8AndCollisionReuse` | `governor_reversible_predictive_synthesis_iff` | Finite reversible realization exists iff every command is injective on predictive profiles | `[propext, Classical.choice, Quot.sound]` |
| 16 | `GovernorMod8AndCollisionReuse` | `governor_six_charge_nonreversible_obstruction` | Rigid 6-charge receiver merger refutes every finite reversible predictive realization | `[propext, Classical.choice, Quot.sound]` |
| 17 | `GovernorMod8AndCollisionReuse` | `governor_unique_factorization_calibration_iff` | Zero-bit self-calibration under twist complement iff family is complement-free | `[propext, Classical.choice]` |
| 18 | `GovernorMod8AndCollisionReuse` | `evenDeg_complement_free_self_calibration` | $\mathrm{EvenDeg}(\mathrm{Fin}\;4)$ is complement-free and compiles an exact 0-bit `Obelisk.Recovery` decoder | `[propext, Classical.choice, Quot.sound]` |
| 19 | `GovernorMod8AndCollisionReuse` | `dead_route_C5_two_gate_three_block_cube` | Dead-Route C5 (`triple18`): 2-AND circuit realizes 216 everywhere-odd 8-point 3-cubes | `[propext, Classical.choice, Quot.sound]` |
| 20 | `GovernorMod8AndCollisionReuse` | `dead_route_C6_translation_pair_realization` | Dead-Route C6: $\lceil d/2 \rceil$-AND quadratic/cubic sum has trivial period space $L = \{0\}$ | `[propext, Classical.choice, Quot.sound]` |
| 21 | `GovernorMod8AndCollisionReuse` | `cycle7_governor_obelisk_master_synthesis` | Master synthesis joining Pillars 1–4 with `ObeliskUnifiedComplexityDuality` | `[propext, Classical.choice, Quot.sound]` |
| 22 | `ObeliskBreakthroughs` | `dagEval_xorAndDag0ToSinkTwoDag` | Exact evaluation isomorphism `XorAndDag 0 n s → SinkTwo.Dag n s` | `[propext, Classical.choice, Quot.sound]` |
| 23 | `ObeliskBreakthroughs` | `hc4_direct_sum_panelCost_super_symplectic` | Unconditional $8r + 1 \le \operatorname{PanelCost.J}_1(\mathrm{hc4DirectSumBool}\;r)$ ($\frac{2}{3}n + 1$) | `[propext, Classical.choice, Quot.sound]` |
| 24 | `ObeliskBreakthroughs` | `hc4_conj_hybrid_panelCost_bound` | Explicit zero-search hybrid bound $t + 8r + 1 \le \operatorname{PanelCost.J}_1(\mathrm{hc4ConjHybrid}\;r\;t)$ | `[propext, Classical.choice, Quot.sound]` |
| 25 | `ObeliskBreakthroughs` | `obelisk_directional_disperser_xorAndDag_bound` | Obelisk fibre-collision + two-point prefix restriction: $3q \le 2s + 2d$ on `XorAndDag 0 q s` | `[propext, Classical.choice, Quot.sound]` |
| 26 | `ObeliskBreakthroughs` | `obelisk_directional_disperser_three_halves_bound` | Native `PanelCost.J 1` disperser bound $3q \le 2\,\operatorname{PanelCost.J}_1(g_{\mathrm{Bool}}) + 2d$ | `[propext, Classical.choice, Quot.sound]` |
| 27 | `ObeliskBreakthroughs` | `obelisk_disperser_conj_five_quarters_transfer` | Conjunction transfer $2n + q \le 2\,\operatorname{PanelCost.J}_1(F_n) + 2d + 2$ ($5n/4 - d - O(1)$) | `[propext, Classical.choice, Quot.sound]` |
| 28 | `ObeliskBreakthroughs` | `walshPrec_eq_pow_mul_normWalshPrec` | Symbolic all-$k$ Walsh factorization $W_{k, \mu}(\xi) = 2^{k+1}\,\widehat{W}_{k, \mu}(\xi)$ on $2k + 3$ bits | `[propext, Classical.choice, Quot.sound]` |
| 29 | `ObeliskBreakthroughs` | `obelisk_arbitrary_precision_walsh_collision_and_repair` | All-$k$ mod-$2^{k+1}$ Walsh collision across $2^{2k+3}$ frequencies + 1-bit DC `Obelisk.Recovery` repair | `[propext, Classical.choice, Quot.sound]` |
| 30 | `ObeliskBreakthroughs` | `cycle7_pure_obelisk_breakthrough_master` | End-to-end Cycle-7 Pure-Obelisk master theorem into `ClassP ≠ ClassNP` complexity duality | `[propext, Classical.choice, Quot.sound]` |

*(Plus `StandaloneComplexityBridge.lean`, providing the standalone connected-folder complexity foundation `ClassP`, `ClassNP`, `ClassPpoly`, `PolySignClass`, and `ObeliskUnifiedComplexityDuality` with 45 verified declarations and 0 `sorry`.)*

## 4. Native Obelisk Engine Receipts (`obelisk-core` & `obelisk-local`)

All computational audits in `audit_cycle7_governor_pnp.py` completed in `0.612s` with two-pass `expected` SHA-256 locking against `/Users/will/Developer/obelisk-v6-wt/obelisk-core/bin/obelisk-core` (`sha256 = 257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e`):

- `obelisk_receipts/cycle7_governor_unification.receipt.json`
  - **SHA-256:** `5c2c0041612565905d584f257a63c19b4e2a2e5d0cfa818f4174f94d38924328`
  - **Verified steps:** Single-merge 1-bit shared tag `decoder` (`4/4`); simultaneous $K_4$ 1-bit SAT `UNSAT`, `force_graph` 3-coloring `feasible = false`, 2-bit SAT `SAT`; `EvenDeg(Fin 4)` unique-factorization `16/16` `decoder` + `apply` (`0` ambiguous records, cross-checked by `local_cycle7_evendeg_factorization_recovery.result.json`); non-complement-free `{T_012, comp(T_012)}` collision `[1, 2]`; reversible 4-state permutation memory `states = 4` vs. 6-charge merger horizon divergence $M(0..8) = [1, 2, 3, 5, 9, 15, 26, 43, 73]$.
- `obelisk_receipts/cycle7_rivals_bc_qs_fcocycle.receipt.json`
  - **SHA-256:** `269634b14cd41616246161229391c608fdb6b14e65284dfa217f3f6c77db9151`
  - **Verified steps:** Refutes rivals against `subsetIncidence(D=3)` with explicit collisions `B_c = [0, 1]`, `Q_s = [0, 3]`, `F_cocycle = [0, 1]`.
- `obelisk_receipts/cycle7_pure_obelisk_breakthroughs.receipt.json`
  - **SHA-256:** `f2b5033f1091d807aeb3246b8ffd5fdfcac45f6058eb35f92b8556552078a70c`
  - **Verified steps:** Interleaved 17-AND `hc4ConjHybrid(1, 2)` $\to$ 15-AND `HC_4` reduction verified on all `4,096` truth-table rows; native `obelisk-core` `finite` suffix collision `[0, 2]` (`|\ker M| = 4`) + `25/25` random `XorAndDag(0, 7, 6)` flat-derivative collapses + `3,906/3,906` `(5-flat, direction)` pairs on explicit `IsDirectionalDisperser(6, 5)`; all-$k$ arbitrary-precision Walsh collisions (`[0, 1]`) and 1-bit DC `apply` repairs across $k \in \{1, 2, 3, 4\}$ (`32, 128, 512, 2048` frequencies; moduli `4, 8, 16, 32`), cross-checked by `local_cycle7_walsh_prec_k4_{collision,repair}.result.json`.

## 5. Dead-Routes Ledger (A1–C6) & Honest Cycle-8 Frontier ($\Omega(n) \to \omega(\operatorname{poly}(n))$)

- **Killed Routes Enforced & Certified**:
  - **A1, A2, B1, B2, C0**: Degree/rank-1/monotone/communication shortcuts remain strictly barred.
  - **C1 (`linear_subspace_indicator_decider` / `F_cocycle`), `B_c(A)`, `Q_s`**: Refuted via native `obelisk-core` fibre collisions (`[0, 1]`, `[0, 3]`, `[0, 1]`).
  - **C2 (Single-cut rank saturation at $\lceil \log_2 D \rceil$) & C3 (1-AND broadcast crossing $922/924$ balanced cuts with $\operatorname{rank}(X) \le 1$)**: Preserved from Cycles 4–6.
  - **C4 (`crown_m` signed cut-rank sum)**: $f_m(x, y) = \bigoplus_{i \ne j} x_i y_j$ on $2m$ inputs costs $m$ AND gates yet has exponential alternating cut-rank sum $A(f_m) = 2^{m-1} - 2$ (`(8: 4 vs 6)`, `(12: 6 vs 30)`, `(16: 8 vs 126)`).
  - **C5 (`triple18` 8-point 3-cube false positive)**: Kernel-proved in `dead_route_C5_two_gate_three_block_cube` (2 AND gates yield $6^3 = 216$ everywhere-odd coordinate triples).
  - **C6 (Translation-only full-conflict ceiling)**: Kernel-proved in `dead_route_C6_translation_pair_realization` ($\lceil d/2 \rceil$ AND gates yield $L = \{0\}$, distinguishing all $2^d$ inputs under shift derivatives).
- **Honest P vs NP Status & Cycle-8 Attack Vector**:
  Cycle 7 breaks both the $n/2$ symplectic ceiling ($\frac{2}{3}n + 1$ on explicit `HC_4^{\oplus r}`) and the $1 \cdot n$ primary-wire barrier ($n + 27$ unconditionally; $\frac{3}{2}q - d$ and $\frac{5}{4}n - d - O(1)$ conditionally on directional affine dispersers), and proves that any fixed-bit Walsh residue tower collides at $k + 1 \ge B$. However, all proved unrestricted circuit lower bounds remain linear ($\Omega(n)$), whereas `cycle7_pure_obelisk_breakthrough_master` requires superpolynomial growth $\forall k, C_0,\, \exists N,\, C_0 (N + 1)^k < \operatorname{PanelCost.J}_1(\operatorname{sliceAt}\;L\;N)$ for $L \in \mathrm{NP}$ to detach `ClassP ≠ ClassNP`. Two concrete Cycle-8 frontiers remain open:
  1. **Closing the $48 / 199$ Open $S_4$ First-Three-Gate Patterns (`s4-compose/joint48` & `joint54`)**: $151/199$ normalized patterns are excluded; the remaining $48$ ($38$ rank-5, $10$ rank-6) fail inside the intrinsic 16-space $A$ and require multi-direction mod-$A$ quotient invariants to reach the 32-AND target.
  2. **Multi-Output Shared-Prefix Chromatic Forcing Beyond Single-Suffix Collision**: Combining `obelisk_shared_tag_chromatic_iff` with `obelisk_directional_disperser_xorAndDag_bound` across $m$ coupled output/intermediate blocks so that simultaneous suffix recovery induces a high-chromatic union collision graph $G_{\mathrm{col}}$ rather than a single 2-point fibre collision $\{a, b\}$.

## 6. Vigilant Disposition Conservation Ledger

| Item | Disposition | Authoritative Target | Provenance |
| :--- | :--- | :--- | :--- |
| Odd mod-8 residue multiplication group law `resMul` | **Promoted (Authoritative)** | `pnp-cycle7/GovernorMod8AndCollisionReuse.lean` (`resMul`) | `audit_cycle7_governor_pnp.py` Pillar 1 (`256/256` pairs) |
| Universal mod-8 $(\operatorname{pol}_2, \operatorname{four}_4)$ radical bound $n + k \le 2s$ | **Promoted (Authoritative)** | `pnp-cycle7/GovernorMod8AndCollisionReuse.lean` (`universal_mod8_radical_detection_dag_bound`) | Generalized from `hc4-kernel-and-scaling/HC4Nine.lean` |
| Constructive `Decider → XorAndDag 0 → SinkTwo.Dag` bridge & $\frac{2}{3}n + 1$ `PanelCost.J 1` bound | **Promoted (Authoritative)** | `pnp-cycle7/ObeliskBreakthroughs.lean` (`dagEval_xorAndDag0ToSinkTwoDag`, `hc4_direct_sum_panelCost_super_symplectic`) | Supersedes `SinkTwo.Dag`-only bound onto native `PanelCost.J 1` |
|Cycle-6 quadratic $\min\operatorname{rank}(X)$ bound ($3r$ on $\mathrm{HC}_4^{\oplus r}$) as `HC_4` frontier | **Superseded** | `pnp-cycle7/ObeliskBreakthroughs.lean` (`hc4_direct_sum_panelCost_super_symplectic`: $8r + 1 > 6r > 3r$) | `pnp-cycle6/SharedLiftDimensionAndReuse.lean` retained read-only |
| Wire-dependent conjunction gate elimination $C(g + (\prod x_i)h) \ge C(g) + m - 1$ | **Promoted (Authoritative)** | `pnp-cycle7/GovernorMod8AndCollisionReuse.lean` (`eliminateOneConjGate`, `xorAndDag_conj_direct_sum_elim`) | Formalizes prose note in `multi-cut-complexity/REPORT.md` + entangled `17→15` `HC_4` audit |
| Zero-search hybrid bound $t + 8r + 1 \le \operatorname{PanelCost.J}_1(\mathrm{hc4ConjHybrid}\;r\;t)$ | **Promoted (Authoritative)** | `pnp-cycle7/ObeliskBreakthroughs.lean` (`hc4_conj_hybrid_panelCost_bound`) | Composes `xorAndDag_conj_direct_sum_elim` + `hc4_direct_sum_mod8_bound` |
| Constant-free bit-budget $B(q, k) = k^2 + 2qk + q + 1 < 2^q$ & $n + 1, n + 7, n + 27$ `PanelCost.J 1` bounds | **Promoted (Authoritative)** | `pnp-cycle7/GovernorMod8AndCollisionReuse.lean` (`xorAndDag_strip_gate_constants`, `superlinear_n_plus_1_7_27_panelCost_corollaries`) | `audit_cycle7_governor_pnp.py` Pillar 2 (`500/500` trials; $B(12,39)=2470<4096$) |
| Obelisk fibre-collision + two-point idempotent prefix restriction ($3q \le 2J_1 + 2d$, $5n/4 - d$) | **Promoted (Authoritative)** | `pnp-cycle7/ObeliskBreakthroughs.lean` (`obelisk_directional_disperser_xorAndDag_bound`, `obelisk_disperser_conj_five_quarters_transfer`) | Formalizes unproved prose argument in `multi-cut-complexity/REPORT.md` via `Obelisk.recovery_iff_constant_on_fibres` + receipt `f2b5033f1091d807...` |
| All-$k$ arbitrary-precision Walsh collision $\bmod 2^{k+1}$ & 1-bit DC `Obelisk.Recovery` repair | **Promoted (Authoritative)** | `pnp-cycle7/ObeliskBreakthroughs.lean` (`walshPrec_eq_pow_mul_normWalshPrec`, `obelisk_arbitrary_precision_walsh_collision_and_repair`) | Supersedes fixed $k=1$ (`Sink.lean`) and $k=2$ (`SinkRankTwo`) `decide` cases to all $k \in \mathbb{N}$ |
| `# governor` shared-tag collision-graph chromatic equivalence & $1$-bit vs. $\lceil \log_2 N \rceil$-bit gap | **Promoted (Authoritative)** | `pnp-cycle7/GovernorMod8AndCollisionReuse.lean` (`obelisk_shared_tag_chromatic_iff`, `shared_tag_pairwise_merge_exponential_separation`) | `# governor` (`Untitled 10.pdf` pp. 51–52) + receipt `5c2c004161256590...` |
| `# governor` reversible predictive synthesis iff + 6-charge merger obstruction + `EvenDeg(Fin 4)` self-calibration | **Promoted (Authoritative)** | `pnp-cycle7/GovernorMod8AndCollisionReuse.lean` (`governor_reversible_predictive_synthesis_iff`, `governor_six_charge_nonreversible_obstruction`, `evenDeg_complement_free_self_calibration`) | `# governor` (`Untitled 10.pdf` pp. 73, 218–219) + receipt `5c2c004161256590...` |
| Rivals `B_c(A)`, `Q_s`, `F_cocycle` (C1) & Dead-Routes A1, A2, B1, B2, C0, C2, C3 | **Rejected (Killed)** | `pnp-cycle7/obelisk_receipts/cycle7_rivals_bc_qs_fcocycle.receipt.json` & Section 5 above | Native `obelisk-core` receipt `269634b14cd41616...` (`[0,1]`, `[0,3]`, `[0,1]`) |
| Dead-Routes C4 (`crown_m`), C5 (`triple18`), & C6 ($\lceil d/2 \rceil$ translation-conflict ceiling) | **Rejected (Killed)** | `pnp-cycle7/GovernorMod8AndCollisionReuse.lean` (`dead_route_C5_two_gate_three_block_cube`, `dead_route_C6_translation_pair_realization`) & `cycle7_audit_summary.json` | Kernel proofs + `audit_cycle7_governor_pnp.py` Pillar 4 |
| Explicit construction of low-$d$ ($d = O(\log q)$) directional affine dispersers in $\mathrm{NP}$ | **Deferred (Open)** | `pnp-cycle7/REPORT.md` Section 5 (Cycle-8 Frontier) | Conditional hypothesis `IsDirectionalDisperser q d g` isolated cleanly in `ObeliskBreakthroughs.lean` |
| $48 / 199$ open first-three-gate patterns of $S_4$ ($38$ rank-5, $10$ rank-6) & superlinear $\omega(n)$ multi-output chromatic forcing | **Deferred (Open)** | `pnp-cycle7/REPORT.md` Section 5 (Cycle-8 Frontier) | `multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/REPORT54.md` |
