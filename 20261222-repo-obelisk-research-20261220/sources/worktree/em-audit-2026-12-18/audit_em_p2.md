# Hostile Audit Report: `em-p2-c4-helix-paulis`

- **Target Directory:** `/Users/will/Developer/obelisk-v6-wt/em-p2-c4-helix-paulis` (kept strictly read-only)
- **Open Problem:** [`determine-residual-paulis-c4-helix-clifford-operations`](https://www.emergentmind.com/open-problems/determine-residual-paulis-c4-helix-clifford-operations) (`arXiv:2609.03194`)
- **Audit Date:** 2026-12-18
- **VERDICT:** **`PUBLISH-READY`**

---

## 1. Lean 4.36.0 Cold-Compilation & Axiom Audit

- **Cold-compile command:**
  ```bash
  lean -j1 -M 4096 -DwarningAsError=true -o /Users/will/Developer/obelisk-v6-wt/em-audit-2026-12-18/tmp_p2/Probe.olean /Users/will/Developer/obelisk-v6-wt/em-p2-c4-helix-paulis/Probe.lean
  ```
  with `ELAN_TOOLCHAIN="leanprover/lean4:v4.36.0"` and `LEAN_PATH` built from `/Users/will/Developer/obelisk-v7/.lake`.
  **Result:** Exited with code `0` (2m30s), zero errors, zero warnings.
- **Independent `#print axioms` check (`tmp_p2/CheckAxioms.lean` importing `Probe.olean`):**
  - `C4HelixStudy.all_gadgets_preserve_stab20`: `[propext, Quot.sound]`
  - `C4HelixStudy.physical_gadget_logical_actions`: `[propext]`
  - `C4HelixStudy.bridge_20q_to_2q`: `[propext]`
  - `C4HelixStudy.no_unsigned_symplectic_decoder`: `[propext, Classical.choice, Quot.sound]`
  - `C4HelixStudy.attaining_4bit_pauli_frame_decoder`: `[propext, Classical.choice, Quot.sound]`
  - `C4HelixStudy.four_bits_strictly_necessary`: `[propext, Classical.choice, Quot.sound]`
  - `C4HelixStudy.all_16_paulis_in_G_aut`: `[propext, Classical.choice, Quot.sound]`
  - `C4HelixStudy.sp720BST_certificates`: `[propext, Quot.sound]`
  - `C4HelixStudy.full_signed_clifford_zero_residual_synthesis`: `[propext, Classical.choice, Quot.sound]`
  - `C4HelixStudy.optimal_ssCount_lower_bound`: `[propext, Classical.choice, Quot.sound]`
  - `C4HelixStudy.exact_G_aut_characterization`: `[propext, Classical.choice, Quot.sound]`
  - **Zero** `sorry`, `admit`, `native_decide`, `unsafe`, or custom axioms anywhere in `Probe.lean`.

---

## 2. Vacuity Guard Audit

Command:
```bash
PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=/Users/will/ArkenOS/obelisk-v7-ship/vacuity-suite python3.12 -B -m lean_vacuity_guard audit /Users/will/Developer/obelisk-v6-wt/em-p2-c4-helix-paulis/Probe.lean
```
`lean-vacuity-guard` exited with code `1` and reported 3 `lookup-wrapper` findings:
1. `Probe.lean:130` — `condMask_xor`
2. `Probe.lean:134` — `dot_condMask_right`
3. `Probe.lean:138` — `dot_condMask_left`

**Referee Assessment:** All three are benign `Bool` (`cases b1 <;> cases b2` / `cases b`) algebraic helper lemmas for `condMask : Bool → Mask n → Mask n` used in the homomorphism proofs (`wordH_mul`, `wordS_mul`, `wordSdg_mul`, `wordCZ_mul`). None of the main theorems are vacuous or lookup-wrapper tautologies.

---

## 3. Verbatim Comparison Against `arXiv:2609.03194` and `raw/problem.json`

- **Table I (`raw/arxiv_2609.03194/src/appendix.tex`, lines 81–106):**
  - `tableISupports` (10 self-dual CSS supports, $\mathbb{F}_2$-rank 9, $2^{18}$ `+1` stabilizers) matches Table I right panel verbatim.
  - `logX0 = [2, 3, 8, 11, 12, 15]`, `logX1 = [0, 3, 6, 7, 18, 19]`, `logZ0 = [0, 3, 6, 7, 18, 19]`, `logZ1 = [2, 3, 8, 11, 12, 15]` match Table I verbatim.
- **Fig. 4 (`raw/arxiv_2609.03194/src/figures/table.png`):**
  - `physSWAP`, `physCXSWAP`, `physHSWAP`, and `physCZ` ($i=0..4$) match Fig. 4 rows 1–4 verbatim.
  - Note: Fig. 4 row 4 literally typesets $\bigotimes_{i=0}^3$ instead of $\bigotimes_{i=0}^4$ (omitting the 5th $C_4$ block $\{16,17,18,19\}$). `Probe.lean` explicitly formalizes both the 5-block `physCZ` (which preserves all stabilizers and implements $\overline{\mathrm{CZ}}_{0,1}\overline{Z}_1$) and the truncated `physCZ_typo3` (proving `physCZ_typo3_breaks_stabilizer`).
- **Fig. 5c (`raw/arxiv_2609.03194/src/figures/ft_phase_gate.png`):**
  - `physSS` (`CZ(0,1), S(2), S(3)`, `CZ(4,5), S(6), S(7)`, `CZ(8,19), CZ(9,17), CZ(10,18), CZ(11,16)`, `CZ(12,14), S(13), S(15)`) matches Fig. 5c wire-for-wire.
- **Heisenberg Conjugation & Gate Order:**
  - `applyCircuit20` uses `foldl` (left-to-right circuit order) and `Word.mul` / `wordH` / `wordS` / `wordSdg` / `wordCZ` / `wordSwap` implement exact $P \mapsto U P U^\dagger$ conjugation.
  - `bridge_20q_to_2q` formally links the 20-qubit physical circuits modulo `Stab20` to the 2-qubit `Cl2` generators `gSWAP`, `gCXSWAP`, `gHSWAP`, `gCZ_Z1`, `gSS_ZZ`, `idealCZ`, `idealSS`.
- **Symplectic Fibre & Completeness Theorems:**
  - `no_unsigned_symplectic_decoder`, `attaining_4bit_pauli_frame_decoder`, and `four_bits_strictly_necessary` (using `Obelisk.recovery_iff_constant_on_fibres`) establish that 4 extra Pauli-frame bits are strictly necessary and sufficient.
  - `all_16_paulis_in_G_aut` proves all 16 logical Paulis lie in $G_{\mathrm{aut}}$ with word length $\le 9$ and zero $g_{\mathrm{SS}}$ gates ($|G_{\mathrm{aut}}| = 576$).
  - `sp720BST_certificates`, `full_signed_clifford_zero_residual_synthesis`, `optimal_ssCount_lower_bound`, and `exact_G_aut_characterization` establish $|G_{\mathrm{native}}| = 11{,}520$ with zero residual Pauli and exact minimal $g_{\mathrm{SS}}$ distribution `{0: 576, 1: 5184, 2: 5184, 3: 576}`.

---

## 4. Python Reproduction & JSON Consistency

Executed from `cwd=/Users/will/Developer/obelisk-v6-wt/em-audit-2026-12-18/tmp_p2/` with `PYTHONDONTWRITEBYTECODE=1 python3.12 -B /Users/will/Developer/obelisk-v6-wt/em-p2-c4-helix-paulis/reproduce_c4_helix_paulis.py`:
- Exited with code `0`.
- Confirmed `673 / 720` (`93.47%`) nontrivial residual Pauli under canonical $\mathrm{Sp}_4(\mathbb{F}_2)$ words, including residual `IZ` ($\overline{Z}_1$) on Fig. 2(d).
- Confirmed two-way independent agreement between Method 1 (20-qubit signed-Pauli normalizer) and Method 2 ($4 \times 4$ symbolic unitary BFS in $U(4)/U(1)$): `|G_aut| = 576`, `|G_native| = 11520`, `hist = {0: 576, 1: 5184, 2: 5184, 3: 576}`, max word length `14` (and `9` for all 16 logical Paulis in $G_{\mathrm{aut}}$).
- Matches `method1_results.json`, `method2_results.json`, and `finding_draft.json` identically.
