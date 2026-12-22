# Obelisk Foundational Unification & 6-Axis Irreducibility Attack (2026-12-19)

**Directory:** `/Users/will/Developer/obelisk-v6-wt/obelisk-foundational-attack-2026-12-19/`  
**Lean Verification:** `lean -j1 -M 8192 -DwarningAsError=true -o Probe.olean Probe.lean` (**29 / 29 theorems PASS**, `0` errors, `0` warnings, `0` `sorryAx`, standard axioms `[propext, Classical.choice, Quot.sound]` only).  
**Vacuity Guard:** `lean_vacuity_guard audit Probe.lean` → **`0` findings**.

---

## 1. The Five-Way Foundational Bridge (Proved Cold in `Probe.lean`)

Using `Obelisk.BinarySign`, `Obelisk.Recovery.recovery_iff_constant_on_fibres`, and `Obelisk.One.Axiom` directly, `Probe.lean` unites five previously separate structures into a single Lean 4.36.0 theorem chain:

1. **Symplectic–Arf–Transvection Geometry on `Obelisk.BinarySign.Word n` (Pillar I)**:
   - `word_commutator_symplectic`: $ab = ba \cdot (0, 0, \mathrm{phase}(\omega(a, b)))$ where $\omega(a, b) = \langle a_z, b_x \rangle \oplus \langle b_z, a_x \rangle$.
   - `word_square_arf_dichotomy`: $w^2 = (0, 0, 2 w_p + \mathrm{phase}(q(w_x, w_z)))$ where $q(x, z) = \langle x, z \rangle$ is the Arf quadratic form.
   - `arf_polarization_eq_symp`: $q(u \oplus v) = q(u) \oplus q(v) \oplus \omega(u, v)$.
   - `transvection_involutive`, `transvection_preserves_symp`, `symp_nondegenerate`: transvections $T_v(u) = u \oplus \omega(u, v) v$ are involutive symplectic automorphisms for every $n \in \mathbb{N}$.

2. **Exact Bent `2`-Adic Walsh–Quadric–Complexity Identity (Pillar II)**:
   - `walsh_dot_exact`: For all $n \in \mathbb{N}$ and all $a, b \in \mathbb{F}_2^n$,
     $$\sum_{x, z \in \mathbb{F}_2^n} (-1)^{\langle x, z \rangle \oplus \langle a, x \rangle \oplus \langle b, z \rangle} = (-1)^{\langle a, b \rangle} 2^n.$$
   - `quadric_counts_from_walsh_all_n`: Directly deduces exact hyperbolic and elliptic quadric cardinalities $2|Q^+(2n-1, 2)| = 2^{2n} + 2^n$ and $2|Q^-(2n-1, 2)| = 2^{2n} - 2^n$ for every $n \in \mathbb{N}$.
   - `dag_walsh_two_adic_div` & `mc_binary_sign_dot_exact`: Every $s$-AND $\{\oplus, \wedge, 1\}$ DAG on $m$ bits satisfies $2^{m-s} \mid W_f(t)$, forcing $n \le s$ for `dot_n`, paired with an explicit `n`-AND construction (`mc_binary_sign_dot_attains`), proving **$\mathrm{MC}(\mathrm{Obelisk.BinarySign.dot}_n) = n$** for all $n \in \mathbb{N}$.
   - `multi_output_two_adic_tail_lb`: Tail elimination across $m$ outputs yields $(N - v) + p \le s$ (e.g. $2k - 1 \le s$ for $\mathrm{GF}(2^k)$ multiplication).

3. **Global–Local `2`-Adic Fibre Conservation & Obelisk Minimum Repair (Pillar III)**:
   - `walsh_fibre_conservation` & `two_adic_fibre_witness_existence`: Global $2$-adic obstructions $d \nmid W_f(t)$ survive on at least one nonlinear execution fibre $\beta$.
   - `obelisk_repair_iff_separates_fibres`, `obelisk_fibre_cardinality_lb`, `reusable_future_repair_iff`: Exact fibre separation and pigeonhole lower bounds via `Obelisk.recovery_iff_constant_on_fibres`.

---

## 2. The 6-Axis Assumption-Stripping Irreducibility Lattice (Pillar IV)

Every hypothesis in the unified bridge is proved strictly **irreducible** by an explicit colliding Lean countermodel:

| Axis Stripped | Lean Witness Theorem | Exact Colliding Pair / Countermodel | What Breaks |
|---|---|---|---|
| **1. Degree $\le 2$** | `strip1_degree_two_cubic_and_exact` | `cubic3(x) = x₀ ∧ x₁ ∧ x₂` | $W(0) = 6$, $4 \nmid 6 \implies \mathrm{MC} = 2$ (leaves quadratic symplectic rank) |
| **2. Global non-divisibility** | `strip2_global_cancellation_local_survives` | $f(x_0,x_1)=x_0$ on $\mathrm{pref}(x)=x_0 \wedge x_1$ | Global $W(0)=0$ ($4 \mid 0$) cancels while every fibre has $\pm 1$ ($4 \nmid \pm 1$) |
| **3. Symplectic nondegeneracy** | `strip3_radical_collision_no_decoder` | $x=(0,0)$ vs $x'=(0,1)$ on `read x = x₀` | Radical collision kills decoder (`¬ ∃ decode`) |
| **4. Central phase bit** | `strip4_central_phase_stripped_collision` | $X \cdot Z$ vs $Z \cdot X$ mod $p \bmod 2$ | Commutator phase $2 \bmod 4$ collapses, destroying order recovery |
| **5. Future-action closure** | `strip5_static_repair_fails_under_action` | $0$ vs $1 \in \mathrm{Fin}\,3$ under cyclic shift | Static recovery holds at $t=0$, fails after 1 step |
| **6. Multi-output rank spread** | `strip6_rank_spread_failure_drops_cost` | $G(x)=(x_0\wedge x_1, x_0\wedge x_1)$, $\mu=(1,1)$ | Mask $(1,1)$ collapses to $0$, dropping cost from $2$ to $1$ |

---

## 3. Native `obelisk-core` & `obelisk-local` Cryptographic Receipts

All three `obelisk-core` programs passed execution AND `expected` SHA-256 replay verification:
- `01_binary_sign_bridge`: `sha256 = 702873d36bd8d0239afa153616c6e0ed46097e4f97a6a3cd98c97b6fa8fdc9a9` (`replay_verified = true`)
- `02_group_curvature_dichotomy`: `sha256 = a86911235c5d0973d256bad042025d1443c91588e00d06e3f41740ccf255d3fc` (`replay_verified = true`) — Hall–Paige curvature dichotomy: `C₄, C₆, C₈` obstructed (`flat=False, entropy=0, hessian=0`) vs `V₄, Q₈, D₈` flat (`flat=True, entropy=1, hessian=1/4`), plus `V₄` deletion threshold (`d=3` flat vs `d=4` `applicable=False`).
- `03_force_switch_irreducibility`: `sha256 = d7a54cf4dc36e2779989a2efa93d0a99244618d11fda60361404ac32b22b28e1` (`replay_verified = true`) — Force-switch UNSAT forced equality vs 1-clause-stripped SAT separating witness.
