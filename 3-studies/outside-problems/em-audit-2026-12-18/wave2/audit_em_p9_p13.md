# Hostile Referee & Lean 4.36.0 Audit Report: P9–P13

**Date:** 2026-12-19  
**Toolchain:** `leanprover/lean4:v4.36.0` (`lean -j1 -M 8192 -DwarningAsError=true`), `lean_vacuity_guard` (`v0.1.0`), `python3.12 -B`  
**Workspaces audited:**
- `/Users/will/Developer/obelisk-v6-wt/em-p9-p11-bell-udp-selftest` (`p9-quadratic-bell`, `p10-udp-uda`, `p11-four-involutions`)
- `/Users/will/Developer/obelisk-v6-wt/em-p12-p13-css-kms` (`p12-css-permutation-groups`, `p13-kms-lp-regularity`)

---

## Executive Summary & Verdicts

| Problem | arXiv ID | Lean 4.36.0 (`-DwarningAsError=true`) | `#print axioms` | `lean_vacuity_guard` | Python Verifier | Verdict |
|---|---|---|---|---|---|---|
| **P9** (`p9-quadratic-bell`) | `2609.27565` | PASS (`0` errors/warnings) | Clean (`propext`, `Classical.choice`, `Quot.sound` only) | 2 `uninhabited-carrier` (benign; missing `Inhabited`) | `verify_p9_two_way.py`: PASS (all 4 parts) | **LOCAL-VERIFIED** |
| **P10** (`p10-udp-uda`) | `2610.12320` | PASS (`0` errors/warnings) | Clean (`propext`, `Classical.choice`, `Quot.sound` only) | **0 findings** | `verify_p10_two_way.py`: PASS (all 4 parts) | **LOCAL-VERIFIED** |
| **P11** (`p11-four-involutions`) | `2609.10078` | N/A (no `.lean` files) | N/A | N/A | N/A (no `.py` files) | **IN-PROGRESS** |
| **P12** (`p12-css-permutation-groups`) | `2609.19250` | PASS (`CSSPermGroups_base.lean`, `0` errors/warnings) | Clean (`propext`, `Classical.choice`, `Quot.sound` only) | 3 `lookup-wrapper` (false positives on `Bool` splits) | `verify_all_p12.py`: PASS (all 4 codes, 2 methods) | **LOCAL-VERIFIED** *(docstring/packaging gaps noted)* |
| **P13** (`p13-kms-lp-regularity`) | — | N/A (empty directory) | N/A | N/A | N/A | **IN-PROGRESS** |

---

## Detailed Audit by Problem

### 1. P9 — `p9-quadratic-bell` (`arXiv:2609.27565`)
- **Problem & Paper Match:**  
  `em_problem.json` and `sources/arxiv_src/main.tex` (line 433, *"Discussion and future work"*) state the conjecture: *"We conjecture that all quadratic Bell constraints necessarily reduce to stabilizer and subsystem purities (up to affine transformations)."*  
  `finding_draft.json` claims a complete proof for **all $n$-qubit pure states ($n \ge 1$)**, explicitly noting that general mixed states $\rho$ remain an open follow-up item.
- **Lean 4.36.0 Verification (`P9_QuadraticBellRigidity.lean`):**
  - Cold-compiled to `tmp_p913/P9_QuadraticBellRigidity.olean` with `-DwarningAsError=true`: **exit 0**.
  - `#print axioms` on all 8 theorems (`frobenius_pow2_add`, `pigeonhole_fin`, `frobenius_pigeonhole_rigidity`, `pure_state_forces_idempotent`, `idempotent_symplectic_orthogonal`, `idempotent_subspace_commutes`, `n2_polar_form_partition`, `n2_rational_clifford_product_witness`): only `[propext, Classical.choice, Quot.sound]` (or empty). Zero `sorry`, `admit`, `native_decide`, or custom axioms.
  - `lean_vacuity_guard` flagged 2 `uninhabited-carrier` findings (`F2Space` at line 49, `UnitInterval` at line 236) because no `Inhabited` instance was declared in the file. Both structures are mathematically inhabited (e.g., `Fin k → Bool` and `[0, 1] ⊂ ℚ`), so these are non-vacuous.
  - **Scope gap (honestly documented):** Lean formalizes the characteristic-2 Frobenius-pigeonhole rigidity core (`frobenius_pigeonhole_rigidity`), pure-state spanning $\implies T^2 = T$ (`pure_state_forces_idempotent`), symplectic orthogonality (`idempotent_symplectic_orthogonal`), Boolean SBD collapse (`idempotent_subspace_commutes`), and concrete $n=2$ arithmetic/polar-form checks. The quantum-state reduction ($|0\rangle^{\otimes k} \otimes |\phi\rangle$), the two-copy Clifford conjugation law $W_{M,c}(P_u \otimes I)W_{M,c} = \sigma_M(u)(P_{(I+T)u} \otimes P_{Tu})$, and the spanning of $\operatorname{supp}(\mathsf{P}_\phi)$ for stabilizer-free pure states are proved on paper and verified numerically/symbolically in Python.
- **Python Verification (`verify_p9_two_way.py`):**
  - Ran with `PYTHONDONTWRITEBYTECODE=1 python3.12 -B` from `tmp_p913/`: **exit 0**, all 4 parts passed:
    - Part 1: Two-copy Clifford conjugation law verified on $16 \times 16$ matrices ($n=2$) and all $4^n$ Bell states ($n=3, 4$).
    - Part 2: $T^{16}+S^{16}=I$ on 75 random $\Omega$-self-adjoint operators ($n=2,3,4$) and exact rational witness $|\psi\rangle = \frac{1}{\sqrt{18}}(1,2,2,3i)$ ($\max |\langle P \rangle| = 2/3 < 1$, purity on $\{YI,XY,ZY\} = 1$).
    - Part 3: Exhaustive $n=2$ partition of all 64 alternating polar forms ($1+1+20+15+15+12=64$).
    - Part 4: Exact $\mathbb{Q}$-ideal $\dim I_2(\mathsf{b}_\psi)$ over primes $10^9+7$ and $10^9+9$ ($n=1,2,3$ complex: $\dim I_2 = 0$; $n=1,2$ real: $\dim I_2 = 3, 40$).
- **Verdict:** **LOCAL-VERIFIED**

---

### 2. P10 — `p10-udp-uda` (`arXiv:2610.12320`)
- **Problem & Paper Match:**  
  `em_problem.json` and `sources/arxiv_src/main.tex` ask whether universal UDP implies universal UDA for every $n$-qubit Pauli measurement scheme.  
  `finding_draft.json` does **not** overclaim a full resolution; it presents 4 structural obstruction theorems narrowing any separation ($|T| \ge 2^{n-1}+1$, odd-size zero-sum subset, $T \not\subseteq \mathcal{C}(\mathcal{H})$ for rank-$(n-1)$ stabilizer $\mathcal{H}$, and non-stabilizer pure witness), plus an exhaustive $n=2$ dichotomy.
- **Lean 4.36.0 Verification (`P10_UdpUdaObstruction.lean`):**
  - Cold-compiled to `tmp_p913/P10_UdpUdaObstruction.olean` with `-DwarningAsError=true`: **exit 0**.
  - `#print axioms` on all 16 theorems: only `[propext, Classical.choice, Quot.sound]` (or empty). Zero `sorry`, `admit`, `native_decide`, or custom axioms.
  - `lean_vacuity_guard`: **0 findings**.
  - **Scope gap (honestly documented):** Lean formalizes the algebraic/combinatorial cores (quartic 4-set SOS identity, equality rigidity, budget conservation, pair-only bound, $n=4$ boundary SOS, Walsh $\ell_1$ strict dominance, $\mathbb{R}^3$ Minkowski inequality, centralizer contradiction, parity symmetry, and $n=2$ $e_4$ formulas). The Pauli trace expansion (Eq. (28) of `arXiv:2610.12320`) and block-diagonalization of $\mathcal{C}(\mathcal{H})$ are proved on paper and verified in Python.
- **Python Verification (`verify_p10_two_way.py`):**
  - Ran with `PYTHONDONTWRITEBYTECODE=1 python3.12 -B` from `tmp_p913/`: **exit 0**, all 4 parts passed:
    - Part 1: Exact integer SOS quartic identity across 200 trials ($n=3,4,5,6$) and two-way match on 60 noncommuting 4-qubit supports plus sharp $T_8$ boundary ($e_4 = 0$).
    - Part 2: 80/80 noncommuting subsets of $\mathcal{C}(\mathcal{H}) \cong M_2(\mathbb{C})^{\oplus 8}$ at $n=4$ (35 UDP=UDA=PASS, 45 UDP=UDA=FAIL).
    - Part 3: $P_v A P_v = -A$ on 10 affine-hyperplane supports and stabilizer-state rigidity across 75 patterns.
    - Part 4: Exhaustive classification of all $32,767$ nonempty 2-qubit Pauli supports (191 pairwise-anticommuting PASS, 32,576 FAIL).
- **Verdict:** **LOCAL-VERIFIED**

---

### 3. P11 — `p11-four-involutions` (`arXiv:2609.10078`)
- **Status:** Only `sources/` exists (`2609.10078.eprint`, `arxiv_src/`, `em_problem.json`, empty `em_findings.json`). No `.lean` files, no Python scripts, and no `finding_draft.json` are present.
- **Verdict:** **IN-PROGRESS** (not yet attempted)

---

### 4. P12 — `p12-css-permutation-groups` (`arXiv:2609.19250`)
- **Problem & Paper Match:**  
  `em_problem.json` and `source/main.tex` (line 488) ask whether permutationally self-dual (PSD) or strictly self-dual (SSD) CSS codes can attain the full symplectic branch $Sp(k, \mathbb{F}_2)$ for $k=6$ or the full orthogonal branch $O(k, \mathbb{F}_2)$ for $6 \le k \le 8$.
- **Lean 4.36.0 Verification (`CSSPermGroups_base.lean`):**
  - Cold-compiled to `tmp_p913/CSSPermGroups_base.olean` with `-DwarningAsError=true`: **exit 0**.
  - `#print axioms` checked via `tmp_p913/CheckP12Axioms.lean` on 10 headline theorems (`subgroup_realized`, `orthElim_ok_6..8`, `orth6..8_generated_by_transvections`, `sp6Elim_ok`, `sp6_generated_by_transvections`, `inducesLogicalAction_comp`): only `[propext, Classical.choice, Quot.sound]` (or empty; `decide +kernel` uses kernel reduction, not `ofReduceBool`).
  - `lean_vacuity_guard` reported 3 `lookup-wrapper` warnings (`xorFold_and_left`, `xorFold_and_right`, `inducesLogicalAction_comp`), all false positives on `Bool` case splits.
  - **Referees' Caveats on P12:**
    1. **Docstring vs. Content Mismatch:** `CSSPermGroups_base.lean`'s header docstring lists `ssd_sp_to_orth_odd`, `ssd_diagonal_glue`, and `orth7_iso_sp6_generated`, which are **not** defined in `CSSPermGroups_base.lean`.
    2. **No Lean Instantiation of Concrete Codes:** `CSSPermGroups_base.lean` proves the general subgroup-realization and transvection-generation theorems for $O(6,2), O(7,2), O(8,2), Sp(6,2)$, but does not instantiate the concrete `[[66, 6]]`, `[[318, 6]]`, `[[319, 7]]`, `[[2478, 8]]` codes in Lean (those are in `cert_*.json` / `*_code*.json`).
    3. **Missing `finding_draft.json`:** No `finding_draft.json` is present in `p12-css-permutation-groups/`.
    4. **Script Side-Effect:** `verify_all_p12.py` rewrites `cert_o6_66.json`, `cert_sp6_318.json`, `cert_o7_319.json` in the source directory on each run.
- **Python Verification (`verify_all_p12.py`):**
  - Ran with `PYTHONDONTWRITEBYTECODE=1 python3.12 -B` from `tmp_p913/`: **exit 0**, all 4 codes (plus `[[325, 7]]` with Steane distance $\ge 2$) passed both independent verification methods:
    - `[[66, 6]]` $\to O(6, \mathbb{F}_2)$: Gram $I_6$, Schreier-Sims & BFS order $= 23,040$.
    - `[[318, 6]]` $\to Sp(6, \mathbb{F}_2)$: Gram $\Omega_3$, Schreier-Sims & BFS order $= 1,451,520$.
    - `[[319, 7]]` & `[[325, 7]]` $\to O(7, \mathbb{F}_2)$: Gram $I_7$, Schreier-Sims & BFS order $= 1,451,520$.
    - `[[2478, 8]]` $\to O(8, \mathbb{F}_2)$: Gram $I_8$, Schreier-Sims order $= 185,794,560$, quotient-kernel BFS $|\mathrm{Im}(G \to Sp(6,2))| \times |\ker \cap G| = 1,451,520 \times 128 = 185,794,560$.
- **Verdict:** **LOCAL-VERIFIED** *(ready mathematically; fix docstring mismatch, add `finding_draft.json`, and remove `cert_*.json` write side-effect before publication)*

---

### 5. P13 — `p13-kms-lp-regularity`
- **Status:** Directory `/Users/will/Developer/obelisk-v6-wt/em-p12-p13-css-kms/p13-kms-lp-regularity` is completely empty.
- **Verdict:** **IN-PROGRESS** (not yet started)
