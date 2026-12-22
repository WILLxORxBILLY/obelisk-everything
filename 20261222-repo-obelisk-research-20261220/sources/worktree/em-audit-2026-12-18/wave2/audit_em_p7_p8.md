# Hostile Audit Report: `em-p7-sibson-chain-rule` & `em-p8-zested-gcrossed`

**Audit Date:** 2026-12-19  
**Lean Toolchain:** `leanprover/lean4:v4.36.0` (`-j1 -M 8192 -DwarningAsError=true`)  
**Python Runtime:** `PYTHONDONTWRITEBYTECODE=1 python3.12 -B` (executed from `tmp_p78/`)  
**Network Calls:** Zero (`0` curl/POST/API calls)

---

## Executive Summary

| Target | Problem | Lean 4.36.0 Cold Compile | Vacuity Guard | Axiom Audit | Python Verification | ArXiv & `problem.json` Match | Verdict |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| `em-p7-sibson-chain-rule` | `arXiv:2405.08352` §6 | **PASS** (3m28s, exit 0, `-DwarningAsError=true`) | **PASS** (0 findings) | **PASS** (29/29 standard axioms only) | **PASS** (`reproduce_finding.py`, `verify_all_exact.py`, `finding_draft.json` code) | **PASS** (verbatim match; v1/v3 typo noted & both refuted) | **`LOCAL-VERIFIED`** |
| `em-p8-zested-gcrossed` | `arXiv:2410.09025` `lem:gcrossedpointed` | **PASS** (24s, exit 0, `-DwarningAsError=true`, 0 external imports) | **PASS** (0 findings) | **PASS** (7/7 standard axioms only) | **PASS** (`independent_verify.py`, `finding_draft.json` code) | **PASS** (verbatim match to `main.tex` L807–820 & `DGPRZ2`) | **`LOCAL-VERIFIED`** |

---

## 1. Audit of `em-p7-sibson-chain-rule`

### 1.1 Lean 4.36.0 Compilation, Vacuity, and Axiom Audit
- **File:** `/Users/will/Developer/obelisk-v6-wt/em-p7-sibson-chain-rule/SibsonChainRule.lean` (3,995 lines)
- **Cold Compilation:** Compiled to `tmp_p78/SibsonChainRule.olean` with `lean -j1 -M 8192 -DwarningAsError=true` in 3m28s, exit code 0, zero warnings.
- **Vacuity Guard:** `python3.12 -B -m lean_vacuity_guard audit` returned `"findings": []`.
- **Source Hygiene:** `rg` for `sorry|admit|native_decide|\baxiom\b|unsafe` returned 0 matches.
- **Axiom Audit:** Verified both inline and via scratch import in `tmp_p78/AxiomAudit.lean`. All 29 theorems (`condYGivenZ_le_renyiDiv`, `cond*_le_markovDiv`, `refute_all_alpha_lt_one`, `refute_all_variants_alpha_lt_one`, `refute_maxCond_alpha_lt_one`, `witness_alpha_half`, `witness_alpha_two`, `witness_alpha_three`, `refute_all_alpha_gt_one`, `witness_maxCond_alpha_two`, `refute_maxCond_all_alpha_gt_one`, `chain_rule_alpha_inf_Y_given_Z`, `chain_rule_alpha_inf_markovDiv`, `chain_rule_alpha_inf_binary_X`, `refute_alpha_inf_*`, `chain_rule_indep_XZ`) depend strictly on `[propext, Classical.choice, Quot.sound]`.

### 1.2 Verbatim Comparison Against `arXiv:2405.08352` §6 & `em_problem.json`
- **Problem Statement:** `paper_src/extracted/main.tex` (L1983–1986) asks whether any conditional Sibson $\alpha$-MI satisfies $I_\alpha(X,(Y,Z)) \le I_\alpha(X,Z) + I_\alpha^?(X,Y|Z)$. (`em_problem.json` carries the `v1` typographical slip $I_\alpha(X,Y)$ in its quote; `finding_draft.json` explicitly documents this `v1`/`v3` discrepancy and refutes both.)
- **Definitions:** `sibsonMI`, `markovDiv`, `condYGivenZ`, `condXGivenZ`, `condZ`, `condZGivenX`, `condX`, `condZGivenY`, `condY`, `condYZJoint`, and `maxCond` in `SibsonChainRule.lean` (L119–213) match the closed-form expressions in `arXiv:2405.08352` §6 (L1905–1978) verbatim, and `cond*_le_markovDiv` (L460–1086) formally prove the variational dominance bounds $I_\alpha^\bullet(X,Y|Z) \le D_\alpha(P_{XYZ} \| M_{XYZ})$.
- **Note on $\alpha = \infty$:** The $\alpha = \infty$ theorems (`expIInf_*`, `expCondInf_*`, L2436–2528) formalize the standard $\alpha \to \infty$ maximal-leakage expressions directly rather than via a `Filter.Tendsto` limit in $\mathbb{R}$, which is mathematically standard on finite alphabets and accurately described in `finding_draft.json`.

### 1.3 Python Reproduction
- `reproduce_finding.py`: Exited 0 (`ALL REPRODUCTION CHECKS PASSED.`).
- `verify_all_exact.py`: Exited 0 (`ALL EXACT TWO-WAY VERIFICATIONS PASSED!`).
- `finding_draft.json` embedded `code`: Extracted to `tmp_p78/verify_p7_draft.py` and executed; exited 0 (`ALL REPRODUCTION CHECKS PASSED.`).

**Verdict for `em-p7-sibson-chain-rule`:** **`LOCAL-VERIFIED`**

---

## 2. Audit of `em-p8-zested-gcrossed`

### 2.1 Lean 4.36.0 Compilation, Vacuity, and Axiom Audit
- **File:** `/Users/will/Developer/obelisk-v6-wt/em-p8-zested-gcrossed/ZestedGCrossed.lean` (2,047 lines, standalone, zero external imports)
- **Cold Compilation:** Compiled to `tmp_p78/ZestedGCrossed.olean` with `lean -j1 -M 8192 -DwarningAsError=true` in 24s, exit code 0, zero warnings.
- **Vacuity Guard:** `python3.12 -B -m lean_vacuity_guard audit` returned `"findings": []`.
- **Source Hygiene:** `rg` for `sorry|admit|native_decide|\baxiom\b|unsafe` returned only docstring comments at L4–5.
- **Axiom Audit:** Verified both inline and via scratch import in `tmp_p78/AxiomAudit.lean`. All 7 headline theorems (`zestedCategory`, `pointed_gcrossed_equiv_zesting`, `zesting_equiv_of_cohomologous`, `zesting_cohomologous_of_equiv`, `z2x2_strict_J_impossible`, `invZ4_unnormalized_cancel`, `z4_d0_not_gcrossed_equiv_pasym_psym_d1`) depend strictly on `[propext, Classical.choice, Quot.sound]`.

### 2.2 Verbatim Comparison Against `arXiv:2410.09025` & `problem.json`
- **Problem Statement:** `arxiv_src/main.tex` (L807–820) states Lemma `lem:gcrossedpointed` and its footnote: *"We do not know, and suspect it is false, if this holds at the level of $G$-crossed fusion categories."* This matches `problem.json` verbatim.
- **Definitions:**
  - `PointedGCrossed` (L319–358) encodes all 7 skeletal $G$-crossed braided axioms of `DGPRZ2` §2.1 (`pentagon`, `ax1_monoidal_Tg`, `ax2_assoc_gamma`, `ax3_monoidal_gamma`, `ax4_equiv_c`, `ax5_septagon`, `ax6_septagon`) with full normalization.
  - `GCrossedZestingDatum` (L364–369) encodes $\delta\nu = c_A(\alpha, \alpha)$, and `zestedCategory` (L626) proves all 7 axioms for $(\mathrm{Vec}_G \boxtimes \mathcal{C}(A, c_A))^{(\alpha, \nu)}$.
  - `GCrossedBraidedEquiv` (L375–387) encodes all 4 equivalence equations (`eq_assoc`, `eq_braid`, `eq_mu`, `eq_gamma`).
  - `pointed_gcrossed_equiv_zesting` (L1159) constructively proves the equivalence for arbitrary $G, A, K, c_A, \alpha, \mathcal{P}$ via $(J_{\mathrm{under}}, \nu_{\mathrm{under}}, \eta_{\mathrm{under}})$.
  - `z4_d0_not_gcrossed_equiv_pasym_psym_d1` (L1913) proves the unconditional impossibility of any $(F, J, \eta)$ equivalence $\mathcal{D}_0 \simeq \mathcal{Q}$ for $\mathcal{Q} \in \{\mathcal{P}_{\mathrm{asym}}, \mathcal{P}_{\mathrm{sym}}, \mathcal{D}_1\}$ (even with unnormalized $J$).

### 2.3 Python Reproduction
- `independent_verify.py`: Exited 0 (all $\mathbb{Z}/4$ unnormalized impossibility checks, non-symmetric $S_3$ 7-axiom verification, and $\ker(\pi^*)$ census across $\mathbb{Z}/2, \mathbb{Z}/4, \mathbb{Z}/2\times\mathbb{Z}/2, S_3, D_8$ passed).
- `finding_draft.json` embedded `code`: Extracted to `tmp_p78/verify_p8_draft.py` and executed; exited 0 (`ALL VERIFICATIONS PASSED.`).

**Verdict for `em-p8-zested-gcrossed`:** **`LOCAL-VERIFIED`**
