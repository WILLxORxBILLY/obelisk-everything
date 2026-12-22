# Hostile Audit Report: `em-p4`, `em-p5`, `em-p6`

**Audit Date:** 2026-12-18  
**Environment:** Lean `leanprover/lean4:v4.36.0` (`-j1 -M 4096 -DwarningAsError=true`), Python 3.12 (`PYTHONDONTWRITEBYTECODE=1`), `lean_vacuity_guard` (`0.1.0`)  
**API Key Check:** `EMERGENT_MIND_API_KEY=SET` (value not inspected or logged)

---

## Summary Verdicts

| Project | Target | Lean 4.36.0 (`-DwarningAsError=true`) | Python / JSON Verification | `lean_vacuity_guard` | Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `em-p4-pauli-quadrics` | `arXiv:2610.26465` | **FAIL** (`PauliQuadricBounds.lean` has ~14 errors; Section 3 missing) | **PASS** (`runA`/`runB` multisets match; 42 SDP certs + 7 witnesses verified) | 0 findings | **NEEDS FIX** |
| `em-p5-fermionic-mre-bound` | `arXiv:2610.02075` | **FAIL** (`FermionicMRETightness.lean` has ~20+ errors; Section 4 missing) | **PASS** (`exact_rational_verify.py`, `check_lean_blueprint.py`, `verify_identities.py`, `check_n10_n12_algebra.py` all pass) | 1 benign (`FixedParityState` uninhabited-carrier lint) | **NEEDS FIX** |
| `em-p6-twisted-gauging-identity` | `arXiv:2501.12514` | **PASS** (`TwistedGaugingIdentity.lean` compiles with 0 errors/warnings; 16 headline theorems use `[propext, Classical.choice, Quot.sound]` only; no `SmokeTest.lean` present) | **PASS** (`verify_lattice_gauging.py`, `audit_paper_mpos.py`, `reproduce_finding.py`, `finding_payload.json` valid) | 1 benign (`LocalUnitaryRep` uninhabited-carrier lint) | **PUBLISH-READY** |

---

## 1. `em-p4-pauli-quadrics` (`arXiv:2610.26465`)

### Problem & Source Comparison
- `sources/problem.json` asks which hyperbolic or elliptic quadrics of multi-qubit Pauli space have minimum violated-context fraction strictly greater than $1/5$ (equivalently noncontextuality ratio $< 3/5$).
- **Subtlety vs `sources/arxiv_src/main.tex`:** `sources/problem.json` quotes an older passage mentioning heuristic upper bounds $5/17$ for $W(7,2)$, $Q^-(7,2)$, and $Q^+(9,2)$, whereas the unpacked `sources/arxiv_src/main.tex` already proves $\operatorname{dg} Q^-(7,2) = 315$ ($5/17$ of $1071$), $\operatorname{dg} W(7,2) = 1575$ ($5/17$ of $5355$), $\operatorname{dg} Q^+(9,2) = 6975$ ($5/17$ of $23715$), and $\operatorname{dg}/L \ge 5/17 > 1/5$ for all $N \ge 5$.

### Python & JSON Verification
- **`census_data_runA.json` vs `census_data_runB.json`:** `runA == runB` is `False` literally because they use different hyperplane/gauge choices (`u_hyp` differs, along with `S_ordered`, `SH_lines`, `S_lines`, `H_lines`, `cocycles_63`, `refl_63`, `stab_H_indices`, `run_name`). However, `orbits_runA.txt` and `orbits_runB.txt` both have 42 $\Gamma$-orbits totaling `17,652,160` classes with **identical** sorted `(n_viol, size)` multisets (`min n_viol = 63`, `max = 92`).
- **`exact_sdp_certs_runA.json`:** Contains 42 exact rational SDP/LP certificates (`denom = 10000`). Running `independent_cert_checker.py` passed all 42 orbits (2 tight at 315, 40 $\ge 316$) via Bareiss exact integer determinant PD checks and passed all 7 mutation tests.
- **`exact_witnesses.json`:** Independently verified all 7 attaining witnesses against the Pauli quadrics:
  - `Q5plus`: `21/105 = 0.200000` ($1/5$)
  - `Q5minus`: `9/45 = 0.200000` ($1/5$)
  - `W5`: `63/315 = 0.200000` ($1/5$)
  - `Q7plus`: `315/1575 = 0.200000` ($1/5$)
  - `Q7minus`: `315/1071 = 0.294118` ($5/17$)
  - `Q9plus`: `6975/23715 = 0.294118` ($5/17$)
  - `W7`: `1575/5355 = 0.294118` ($5/17$)
- **Covering identities (`verify_witnesses_and_lifts.py`):** Verified 120 copies of $Q^-(7,2)$ cover $W(7,2)$ uniformly 24 times, and 19,840 copies of $Q^-(7,2)$ cover $Q^+(9,2)$ uniformly 896 times.

### Lean 4.36.0 Verification & Gaps
- **`PauliQuadricBounds.lean` FAILS to compile** (`lean -j1 -M 4096 -DwarningAsError=true`) with ~14 errors (including `simp` made no progress, unused `<;>`/`ring` tactics, failed `rw`, unknown constant `Finsupp.finset_sum_apply`, type mismatch at line 623, `unnecessarySimpa`).
- **Incomplete formalization:** The module docstring advertises Section 3 ("Universal Spectral Bounds for All Quadrics `Q^±(2N-1,2)` and `W(2N-1,2)` (`N ≥ 3`)..."), but the file ends at line 891 (`kramers_trace_powers`, Section 2) with Section 3 completely absent.
- **No `finding_draft.md` or `finding_payload.json`** exists in `em-p4-pauli-quadrics`.

**VERDICT (`em-p4`):** `NEEDS FIX`

---

## 2. `em-p5-fermionic-mre-bound` (`arXiv:2610.02075`)

### Problem & Source Comparison
- `refs/problem.json` matches `refs/arxiv_src/main.tex` Eq. `(eq:mre-upper-bound)` (lines 202–211): for even $N \ge 2$ Majorana modes ($N = 2n$ where $n$ is the number of complex fermionic modes), every normalized fixed-parity pure state $\ket{\psi} \in \mathcal{H}_+$ satisfies $M_2(\psi) \le N\ln(4/3) - \ln(16/9)$, with finite-$N$ tightness left open.

### Python Verification & Current Findings
- **`exact_rational_verify.py`** (passes): Two-way exact rational verification of $\nu_2(\psi) = e^{-M_2(\psi)}$ against the bound $(3/4)^{N-2}$ for $N = 2, 4, \dots, 16$:
  - $N=2$ ($n=1$): $\nu_2 = 1$, $M_2 = 0$, **tightly** attaining $2\ln(4/3) - \ln(16/9) = 0$.
  - $N=4, 6$ ($n=2,3$): all fixed-parity pure states are Gaussian, $\nu_2 = 1$, $M_2 = 0 < N\ln(4/3) - \ln(16/9)$ (strictly not tight).
  - $N=8$ ($\mathrm{cat}_4$) and $N=10$ ($\mathrm{cat}_4 \otimes |0\rangle$): exact $\nu_2 = 11/32$ ($M_2 \approx 1.06784$), strictly above $(3/4)^6 = 0.177979$ and $(3/4)^8 = 0.100113$.
  - $N=12$ ($\mathrm{cat}_6$ and `[6,2,4]` code): $\nu_2 = 23/128$ ($M_2 \approx 1.71654$), strictly above $(3/4)^{10}$.
  - $N=14$ (`[7,3,4]` Fano code): $\nu_2 = 121/1024$ ($M_2 \approx 2.13568$), strictly above $(3/4)^{12}$.
  - $N=16$ (`RM(1,3)` `[8,4,4]` with 4 sign flips): $\nu_2 = 1237/16384$ ($M_2 \approx 2.58362$), strictly above $(3/4)^{14}$.
- **`check_lean_blueprint.py`**, **`verify_identities.py`**, and **`check_n10_n12_algebra.py`** all pass, verifying the Spin(8)/Spin(10) normal forms $\nu_2 = 1 - \frac{3}{4}u + \frac{3}{32}u^2$ ($u \in [0,1]$), odd-parity isomorphism, and 4-copy operator identities.

### Lean 4.36.0 Verification & Gaps
- **`FermionicMRETightness.lean` FAILS to compile** (`lean -j1 -M 4096 -DwarningAsError=true`) with ~20+ errors (failed `rw`, unused `simp` args, unsolved goals, `subst` / `linarith` / `omega` failures).
- **Incomplete formalization:** The module docstring advertises Section 4 (complete resolution of finite-$N$ tightness for all $n \ge 2$ via an explicit quantitative gap `ν₂(ψ) ≥ (3/4)^(2*n - 2) * (1 + δ_star n)`), but the file ends at line 2169 inside Section 3 (`ν_erase_eq_three_fourths`) with Section 4 completely absent.
- **`lean_vacuity_guard`:** Flags `FixedParityState` as `uninhabited-carrier` (benign lint: `FixedParityState n` is inhabited by e.g. $|0\dots 0\rangle$, just lacks an explicit `Inhabited` instance).
- **No `finding_draft.md` or `finding_payload.json`** exists in `em-p5-fermionic-mre-bound`.

**VERDICT (`em-p5`):** `NEEDS FIX`

---

## 3. `em-p6-twisted-gauging-identity` (`arXiv:2501.12514`)

### Problem & Source Comparison
- `problem.json` matches `arxiv_src/revised_version.tex` Section 3.1 Eq. `(eq:DDdagger)` (and the companion sector-isomorphism conjecture).
- Note: `SmokeTest.lean` does not exist in `em-p6-twisted-gauging-identity`; the Lean development is `TwistedGaugingIdentity.lean`.

### Lean 4.36.0 Verification
- **`TwistedGaugingIdentity.lean` COMPILES CLEANLY** under `lean -j1 -M 4096 -DwarningAsError=true` with zero errors, zero warnings, zero `sorry`, zero `admit`, and zero `native_decide`.
- **`#print axioms`** verified on all 16 headline theorems (`exists_wedderburnSystem`, `schur_first_orthogonality`, `schur_second_orthogonality`, `dualityOp_intertwines`, `dualityOp_conjTranspose_mul_self`, `dualityOp_mul_conjTranspose_eq_sum_wilsonFwd`, `dualityOp_mul_conjTranspose_eq_sum_wilsonBwd`, `unconjugated_fwd_eq_iff_isConj_inv`, `unconjugated_fwd_orthogonal_of_not_real`, `sum_dualityOp_mul_conjTranspose`, `dualityExt_conjTranspose_mul_self`, `dualityExt_mul_conjTranspose_eq_sum_wilsonFwd`, `dualityExt_mul_conjTranspose_eq_sum_wilsonBwd`, `projector_eq_iff_trace_eq`, `zmod3_unconjugated_fwd_ne`, `zmod4_unconjugated_fwd_ne`): all depend exclusively on `[propext, Classical.choice, Quot.sound]`.
- **`lean_vacuity_guard`:** Reports 1 benign `uninhabited-carrier` lint on `LocalUnitaryRep` (line 1294 `gaussOp_mul`); `LocalUnitaryRep` is trivially inhabited by any unitary representation of $G^{m+1}$ (e.g. `U k := 1`).

### Python & Payload Verification
- **`verify_lattice_gauging.py`:** All tests pass across $\mathbb{Z}_2, \mathbb{Z}_3, \mathbb{Z}_4, S_3, D_8, Q_8, A_4$ ($L=1,2,3$ regular chains and general non-regular on-site irreps), verifying both forward ($\overline{\chi_{\hat{g}}(g)}\,\tilde{\mathcal{O}}_{\hat{g}}^{(+)}$) and backward ($\chi_{\hat{g}}(g)\,\tilde{\mathcal{O}}_{\hat{g}}^{(-)}$) orientations, exact centralizer scaling $|C_G(g)|$, orthogonal failure of unconjugated forward sums when $[g] \neq [g^{-1}]$, and the Section 4.1 $\mathbb{Z}_3$ / Section 3.2 audits.
- **`audit_paper_mpos.py`** and **`reproduce_finding.py`:** Both pass cleanly.
- **`finding_draft.md`** and **`finding_payload.json`:** Present, valid JSON (`summary` 1095 chars, `body` 17017 chars), and faithful to the verified Lean and Python results.

**VERDICT (`em-p6`):** `PUBLISH-READY`
