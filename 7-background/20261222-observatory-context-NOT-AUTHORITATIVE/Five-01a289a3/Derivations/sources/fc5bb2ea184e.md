# Sharp even Clifford entropy on eight modes

[Manuscript](eight-closed.pdf) · [LaTeX source](eight-closed.tex) · [Single-file verifier](standalone.py)

**Result.** The computer-assisted argument proves D(X) ≤ E(X) for even Hermitian X on sixteen Majoranas, with normalized trace, natural logarithms and the length number operator. The coefficient one is optimal. The result includes every real scalar shift and every even length through sixteen.

This is a research proof with self-review and two implementations of the finite calculation. The December 17 referee found no error in the analytic reduction or certificate. The modular and standalone runs use the same model. The audit uses different arithmetic on the same constraints.

Sections 11–12 rederive the sharp squared quartic norm constant for n ≥ 6 modes and the Johnson scheme positive semidefinite certificate of [Hastings and O’Donnell, STOC 2022, Corollary 4.15 and Remarks 4.16 and 4.18](https://arxiv.org/pdf/2110.10701#page=20). Their generator count is 2n. For n = 4, 5 their independent set gives 14 from below, and Section 11 supplies the matching upper bound 14.

The [earlier proof](proof/unrestricted-eight.tex) and [arbitrary-mode argument](../arbitrary-mode-entropy/arbitrary-n.tex) supply the preceding reductions. Run `python3 -B verify.py` in `proof/` for the parent checks. The original document hashes and reviewed files are in `as-reviewed/`. The certificate and original archive refer to that version. The entropy argument is a written proof.

## Quick replay

Run `python3 -I -B standalone.py`. The file contains both data sets. Only the Python standard library is needed. Tested on Python 3.9.6. The results should include 7,720 small-quadratic boxes, 264 interior certificates, 43 geometric skips and 24,831 spectral interval nodes.

For the transparent modular replay run `python3 -B verify.py`. The second implementation runs with `python3 -I -B audit.py`. Run `python3 -B proof_checks.py` to execute all three and compare the two primary outputs.

| Files | Role |
|---|---|
| `model.py` | 23 spectral features, 27 auxiliary coordinates, equality and 303 inequalities |
| `quartic.py`, `quartic.json` | Seven rational comparisons for the quartic exclusion from the earlier package |
| `verify.py`, `cover.json` | Full tree, exact dual arithmetic, logarithm enclosures and Bernstein subdivision |
| `audit.py` | Separate implementation of the lifted coefficients, Taylor test in u, curvature estimates and adaptive small-quadratic check |
| `standalone.py` | Primary proof replay with embedded data, requiring no sibling files |
| `contract.json`, `certificate/` | Scope, input hashes, recorded command, status and captured output |
| `search.py`, `search.log` | Optional adversarial screen using full sign laws, peak spinor triangle, both peak equations and cone cuts |
| `build.py`, `generate.py` | Optional floating-point selection of the rational dual certificate |

## Logic of the closure

1. Sections 2–4 reduce a maximizing violation to a positive stationary point. The seven quartic rows remove q = 0 and the small-quadratic regime. It suffices to cover the larger closed parameter box b in [0,0.92], q in [0.11,1], δ in [0,1.75], β in [1,2.84] and peak in [0,11].
2. Sections 5–7 bound the quadratic support using its actual fourth moment. The mixed test pairs the quartic remainder of U⁴ with U²−I before applying Cauchy. This retains information lost in separate absolute bounds. Every valid coefficient list, including lists with zeros, satisfies the resulting bounds.
3. Sections 8–10 give the exact certificate. The three coefficients in β are tested against inequalities valid independently of β. This point matters because a bound valid only at the true ratio cannot automatically be imposed at each Bernstein control value. The verifier uses E + 2 a₂ ≤ 5.68(1−b²) after D > E.
4. Every surviving box gives a contradiction between the upper bound on a linear combination of moments and the lower bound on the same combination from a pointwise polynomial. The final comparison works in a relaxation that drops the signed peak entries and retains the opposite-sector threshold inequalities. Thus it also excludes every point satisfying both signed peak equations.
5. Sections 11–12 prove the all-dimension quartic norm statement. The antiunitary supplies the symmetry. The sharp bound for n ≥ 6 uses an additional positive semidefinite matrix on four-subsets. The all-dimension result concerns the quartic norm only.

## Search versus verification

The optional numerical code uses NumPy 2.0.2 and SciPy 1.13.1. The seeded search had 240 trials. The first pass returned 157 numerical infeasibility statuses, 29 trace exclusions and 54 unresolved trials. Retrying with an interior-point fallback gave 188 numerical infeasibility statuses, 29 trace exclusions and 23 unresolved trials. No positive candidate was returned. These are diagnostics only. The exact interval proof covers the entire box, including the unresolved trials.

From this directory, `python3 -B generate.py` uses four local processes to attempt a fresh tree and compare it with the supplied one. An optional fresh output filename writes a new tree. Regeneration here matched all 613 nodes and the complete certificate byte for byte. Floating solver versions can select different coefficients. Generating a tree is unnecessary for verifying the supplied one.

## Review priorities

The most sensitive analytical steps are the sign of the mixed fourth-power inner product in Section 7, the powers of β in the moment table, the uniform residual allowance of 32 per auxiliary coordinate, and the treatment of threshold knots in the scalar check. The second checker reads the certificate files directly without importing the first checker or its model.
