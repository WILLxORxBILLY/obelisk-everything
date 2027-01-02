# Hostile Referee & Lean 4.36.0 Audit: `em-p3-fermionic-multi-entropy`

**Target:** `/Users/will/Developer/obelisk-v6-wt/em-p3-fermionic-multi-entropy`  
**Open Problem:** `fermionic-gaussian-genuine-multi-entropy-n2-vanishing` (Camargo & Nishida, `arXiv:2609.30754`, Section 6)  
**Verdict:** **PUBLISH-READY**

---

## 1. Lean 4.36.0 Compilation, Axiom Audit, and Vacuity Check

1. **Cold Compilation (`-DwarningAsError=true`):**
   - Command: `lean -j1 -M 4096 -DwarningAsError=true -o tmp_p3/Probe.olean Probe.lean` under `ELAN_TOOLCHAIN="leanprover/lean4:v4.36.0"` with `LEAN_PATH` from `/Users/will/Developer/obelisk-v7/.lake`.
   - Result: **PASS** (exit code `0`, duration `1m16s`, zero warnings/errors).
2. **Scratch Import & `#print axioms` Check (`tmp_p3/check_axioms.lean`):**
   - `FermionicMultiEntropy.koszul_party_swap_invariance`: no axioms (`[]`).
   - `FermionicMultiEntropy.cayley_pure_gaussian`: `[propext, Classical.choice, Quot.sound]`.
   - `FermionicMultiEntropy.cayley_bogoliubov_counterexample`: `[propext, Classical.choice, Quot.sound]`.
   - `FermionicMultiEntropy.cayley_slater_u1_counterexample`: `[propext, Classical.choice, Quot.sound]`.
   - `FermionicMultiEntropy.arbitrary_modes_nonvanishing`: `[propext, Classical.choice, Quot.sound]`.
   - Zero `sorry`, `admit`, `native_decide`, or custom axioms.
3. **Vacuity Guard (`lean_vacuity_guard`):**
   - Command: `PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=/Users/will/ArkenOS/obelisk-v7-ship/vacuity-suite python3.12 -B -m lean_vacuity_guard audit Probe.lean`.
   - Result: **PASS** (exit code `0`, `"findings": []`).

---

## 2. Mathematical & Physical Fidelity vs. `arXiv:2609.30754`

1. **Definition of $\mathrm{GM}_2^{(3)}(A:B:C)$ and Replica Contraction:**
   - `arxiv_2609_30754/src/draftV2.tex` (Eqs. 83, 430–435) defines:
     $$\mathrm{GM}_2^{(3)}(A:B:C) = S_2^{(3)}(A:B:C) - \frac{1}{2}\big(S_2^{(2)}(AB:C) + S_2^{(2)}(BC:A) + S_2^{(2)}(CA:B)\big) = -\frac{1}{2}\log\frac{Z_2^{(3)}}{\mathcal{E}_A\mathcal{E}_B\mathcal{E}_C},$$
     with $Z_2^{(3)} = \rho_{\alpha_1\beta_1\gamma_1}^{\alpha_2\beta_3\gamma_1}\rho_{\alpha_2\beta_2\gamma_2}^{\alpha_1\beta_4\gamma_2}\rho_{\alpha_3\beta_3\gamma_3}^{\alpha_4\beta_1\gamma_3}\rho_{\alpha_4\beta_4\gamma_4}^{\alpha_3\beta_2\gamma_4}$.
   - `Probe.lean` (`fockRhoAB`, `fockEA`, `fockEB`, `fockEC`, `fockZ2_3`) implements these exact contractions over `Fin 2 × Fin 2 × Fin 2`.
2. **Koszul Grading & Plaquette Spin Structure:**
   - `koszul_party_swap_invariance` formally proves over `Bool` ($\mathbb{F}_2$) that for any definite-parity pure state ($a_r \oplus b_r \oplus c_r = p$), the party-reordering Koszul exponents `phiAB` and `phiBC` vanish identically.
   - `cayley_bogoliubov_counterexample` and `cayley_slater_u1_counterexample` verify both the Fock-space contraction (`fockZ2_3`, `fockEA`, `fockEB`, `fockEC`, and `fockMajoranaCov ρ = Γ`) and the real Majorana covariance determinant formula (`replicaL_11`, `1 + subA`, `1 + subB`, `1 + subAB`) in exact rational arithmetic, ruling out any sign, normalization, or Koszul-grading artifact:
     - Bogoliubov witness: $Z_2^{(3)} = 1/9$, $\mathcal{E}_A = \mathcal{E}_B = \mathcal{E}_C = 5/9$, ratio $81/125 \neq 1$, $\mathrm{GM}_2^{(3)} = \frac{1}{2}\log(125/81) > 0$.
     - $U(1)$ Slater witness: $Z_2^{(3)} = 121/729$, $(\mathcal{E}_A, \mathcal{E}_B, \mathcal{E}_C) = (65/81, 41/81, 41/81)$, ratio $88209/109265 \neq 1$, $\mathrm{GM}_2^{(3)} = \frac{1}{2}\log(109265/88209) > 0$.
   - `arbitrary_modes_nonvanishing` establishes $\mathrm{GM}_2^{(3)} > 0$ for all $(M_A, M_B, M_C) \ge (1,1,1)$ via vacuum block padding.
   - `tripartite_111_upper_bound`, `tripartite_111_zero_iff`, `tripartite_111_lower_bound_ordered`, and `bipartite_purities_no_decoder` establish the sharp $(1,1,1)$ bounds, zero locus, and non-decodability from bipartite purities.
3. **Literature Cross-Checks (`finding_draft.json`):**
   - CFT comparison $\kappa_2^{(3)} = \frac{c}{4}\log 2$ matches `arxiv_2401_04236/src/Final_v2.tex` (line 906) and `arxiv_2506_10396/src/ME.tex` (line 244).

---

## 3. Python Verification Scripts

1. `reproduce_finding.py` (exact `fractions.Fraction`, zero external deps) under `PYTHONDONTWRITEBYTECODE=1 python3.12 -B` from `tmp_p3/`:
   - **PASS** (exit code `0`): all three-way exact rational checks (Fock + $S_3$ Koszul invariance, anti-periodic Grassmann Pfaffian vs. Ramond zero mode, real covariance determinant + Schur complement) passed for `(1,1,1)`, `(2,1,1)`, `(2,2,1)`, `(2,2,2)`.
2. `verify_all_claims.py` and `verify_pfaffian_formula.py`:
   - Under `python3.12 -B`: fail with `ModuleNotFoundError: No module named 'numpy'`.
   - Under `/usr/bin/python3` (`Python 3.9.6`, which has `numpy` installed):
     - `verify_all_claims.py`: **PASS** (exit code `0`), 4-way + CliffordWord errors $\le 2.11\times 10^{-15}$, and 4,000-state random survey confirms $0 < \mathrm{GM}_2^{(3)} \le 0.3116$ across $(1,1,1)$–$(2,2,2)$.
     - `verify_pfaffian_formula.py`: **PASS** (exit code `0`, though note this exploratory script had an early `pfaffian_2m` complex-entry bug on `Z_pf(-+++)` with `MAX |Z_fock - Z_pf| = 0.489` while `MAX |Z_fock - Z_det| <= 2.22e-15`; this was fixed in `verify_all_claims.py` and `reproduce_finding.py`, and `verify_pfaffian_formula.py` is not part of `finding_draft.json`).

---

## 4. Final Verdict

**VERDICT: PUBLISH-READY** — `Probe.lean`, `reproduce_finding.py`, and `finding_draft.json` are mathematically sound, match `arXiv:2609.30754` verbatim, pass Lean 4.36.0 `-DwarningAsError=true` with clean `#print axioms` and zero vacuity findings, and pass all exact rational three-way checks.
