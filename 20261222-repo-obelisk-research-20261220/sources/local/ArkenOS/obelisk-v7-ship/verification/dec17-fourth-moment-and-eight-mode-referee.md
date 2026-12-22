# Referee check: the all-dimension fourth-moment proof and the eight-mode entropy proof

17 December, from 08:35. Read-only. Both folders were copied to scratch and hashed before reading; every test ran on the copies. The referee did Part 1 and the literature comparison of Part 2 personally. Four independent readers took the eight-mode papers.

## Part 1. `obelisk-v6-wt/fourth-moment-all-n/` (`even.md`, `odd.md`, `verify.py`, `crosscheck.py`)

**Verdict: no error found.** The theorem ‖3^(−N/4) X‖₄ ≤ ‖X‖₂ for every even X in every dimension is proved, and the two consequences drawn from it follow.

### The two-copy proof (`even.md`)

| Step | Check | Result |
|---|---|---|
| Hermitian word basis and ‖ξ‖² = ‖X‖₂⁴ | by hand; matrices | correct |
| (1) τ((TX)⁴) = ξᵗ M^⊗m ξ, with the sign rules for reordering four copies | explicit matrices, m = 2 to 7, both parities, with M exactly as printed | holds to 3 × 10⁻¹⁶ |
| M = Lᵗ U L, P = L*L, U orthogonal | by hand and numerically | correct (uses s² − r² = r², s² + r² = 1) |
| (2) Cauchy step τ((TX)⁴) = Wᵗ U^⊗m W ≤ ‖W‖² | by hand; matrices | correct |
| (3) ξᵗ P^⊗m ξ = ξᵗ V^⊗m ξ with V a rotation at each site | explicit matrices, m = 2 to 7, both parities | holds to 1.5 × 10⁻¹⁵ |
| (4) the exact identity for ‖X‖₂⁴ − τ((TX)⁴) as a sum of two squares | explicit matrices | holds to 8 × 10⁻¹⁶ |
| Complex even X by the 2×2 completely positive lift | by hand | correct: T is an average of sign automorphisms, \|X\| and \|X*\| are even, Hölder closes it |
| Sharpness of the attenuation | by hand | correct: 1 + t·iγ₁γ₂ needs 6r² ≤ 2 |

Identities (1) and (3) are polynomial identities in the coefficients, so agreement at random points for each m is decisive for that m. The proof itself is site by site, which is what carries it to all m.

Direct search for a counterexample, by optimization over even X for m = 2 to 8: the ratio ‖TX‖₄/‖X‖₂ never exceeded 1 (Hermitian or complex); it reaches 1 only at scalars.

### Interpolation to the entropy inequality

Correct. Both boundary lines are bounded by ‖X‖₂ (the line Re z = 1 is where the complex case is needed). The exponent is q = 4/(2 − θ) with q′(0) = 1. The derivative of ‖X‖_q² in q at 2 is half the entropy, and the derivative of the damping is −(ln 3)·τ(XNX)/2. This gives Ent(X²) ≤ (ln 3)·τ(XNX) on the even algebra, including singular X. Optimization for m = 4, 6, 8 found ratios no larger than 1.0000, well under ln 3 = 1.0986.

### Reduction to C_Q ≤ log₂ 3

Correct as a statement about the variational quantity defined in the note. Checked by hand and on 2,400 random total-parity pure states for n = 1, 2, 3: H = ½ Σ gⱼ ⊗ fⱼ with local Majorana lists; ⟨H⟩ ≤ n − (average of the two τ(ZNZ)); n ln 2 − S(ρ_B) ≤ (ln 3)·E. No violation. The extension to mixed parity-invariant states by concavity is correct. The note itself says that identifying this variational quantity with the physical coding coefficient is taken from the earlier project reduction; that identification was not re-checked here.

### `odd.md`

- Plane proposition (τY⁴ ≤ v(Y)² for Y = gU + hV): algebra correct; optimization for m = 4, 6, 8 reaches 1.0000 and never exceeds it.
- The polynomial D_o(B + t·gA) and the recursion D_o(Y) ≥ D_o(L) + D_o(C) + 8v(C)²: re-derived, correct.
- Weighted bound (6) with site-dependent noise: 240 random inputs, both parities, never violated.
- The failed-monotonicity example: arithmetic correct (G′(1) = 4/27, G(1) = 4/9).
- The section "If the rotation fixes the input" (characterisation of equality) was read and its end formula checked; its exterior-algebra derivation was not re-derived line by line.
- The note states plainly that the general odd question is neither proved nor refuted there. That is accurate.

### Scripts

`verify.py` and `crosscheck.py`, run from the scratch copy, reproduce their recorded outputs exactly.

### Context

This theorem is exactly the 2-to-4 hypercontractive statement that the conjectured constant-one entropy inequality on the even algebra would imply. It is stronger than what the Carlen and Lieb optimal fermion hypercontractivity gives on even elements (their damping is 3^(−N/2)). Whether it is in the literature was not searched in this pass.

## Part 2, Sections 11 and 12 of `eight-closed.tex`: the all-dimension quartic norm theorem

**It matches Hastings and O'Donnell (arXiv:2110.10701), and for six or more modes it is the same theorem with the same certificate.** The paper does not cite them.

- Their Corollary 4.15: for a degree-4 Majorana polynomial with unit coefficient norm on n ≥ 12 Majoranas, the largest eigenvalue is at most √C(n/2, 2). Their Remark 4.16: this is exactly attained for even n. With n = 2·(modes) this is the boxed statement here for six or more modes.
- The positive semidefinite matrix B of Section 11 is their dual certificate: B = κΣ − J with κ = C(v/2, 2) and their coefficients c₃ = 1/(2(v − 8)), c₁ = 1/4 − c₃. The referee built both matrices for v = 12, 14, 16 and they are equal entry for entry. The eigenvalues in Section 12 are κ times their p(1), p(3).
- Their Remark 4.18 says the bound fails for 8 and 10 Majoranas because an independent set of size 14 exists. That is the lower bound 14 for four and five modes here. The matching upper bound 14 for four and five modes is not stated there; it is this paper's own small addition.
- Checked numerically: the antiunitary identities (C² = (−1)^(n(n+1)/2), CΓC⁻¹ = (−1)ⁿΓ, C H_S C⁻¹ = (−1)^(|S|/2) H_S) for n = 2 to 7; the maximum of W₂ over parity spinors is 1, 3, 14, 14, 15 for n = 2 to 6, as claimed; B is positive semidefinite with the stated eigenvalues for v = 12, 14, 16.

So Sections 11 and 12 are correct, and should be presented as a re-derivation of a published result with a citation, not as new.

## Part 2. The eight-mode entropy proof (`eight-closed.tex` with `unrestricted-eight.tex` and `arbitrary-n.tex`)

**Verdict: no error found.** The claim is D(X) ≤ E(X) for every even Hermitian X on sixteen Majoranas, constant one sharp. The referee read Sections 2 to 9 and re-derived the analytic steps; four independent readers checked the two cited papers, the analytic lemmas numerically, and the certificate and verifier code. The four source files were unchanged between freezing and the end of the check.

### Who checked what

| Piece | Checked by | Result |
|---|---|---|
| `eight-closed.tex` Sections 2 to 7 (reduction, exclusion near scalars, spinor bound, quartic rows, quadratic sign law, support lemma, raising constants, mixed fourth-power inequality) | referee by hand; reader C by hand and on 256×256 matrices | every step re-derives; no inequality broken; no squaring or factor-of-two slip |
| Sections 8 to 10 and `model.py`, `verify.py`, `audit.py`, `standalone.py`, `quartic.py` | referee (logic); reader D (code and data) | logic sound; model rebuilt from the paper matches the code row for row; exact arithmetic with safe rounding; all runs reproduce recorded counts |
| `unrestricted-eight.tex` (spinor triangle, small-quadratic exclusion, J bound) | reader B | no error; triangle is the exact attainable set; √28 sharp |
| `arbitrary-n.tex` (Theorems 1 and 2 as used) | reader A; referee re-derived the same argument where Section 3 restates it | both theorems correct for every n; scalar fraction below 0.91780 |
| Sections 11 and 12 | referee | correct; equals Hastings and O'Donnell (see above) |
| Direct counterexample search on eight modes | referee | at nine fixed scalar fractions from 0 to 0.99, largest D/E = 0.99916, rising monotonically toward 1 |

### Findings

1. **One gap in `arbitrary-n.tex`, not used by the eight-mode proof.** Section 4, proof of Theorem 3 ("at least three distinct eigenvalues"): the displayed bound is said to be below 1 "at k = 2 using ln 3 < 3/2", but at k = 2 it equals ln 3 ≈ 1.0986. The conclusion stands by a one-line argument (a pure degree-2 element with two eigenvalues has a symmetric spectrum, forcing a scalar), which the paper should supply. `eight-closed.tex` does not use Theorem 3.
2. **The three verifiers share one model.** `standalone.py` concatenates the other files; `audit.py` re-types the same 303 inequalities and reads the same data. They differ in arithmetic only. The risk that a wrong constant passes all three is covered by reader D's rebuild of the model from the paper's text and by its test on 107 real matrices (all 301 non-stationary rows hold; 208 come within 10⁻⁶ of equality).
3. **Three inputs hold only at a hypothetical maximizer and cannot be tested numerically:** E + 2a₂ ≤ (142/25)(1 − b²), the hinge inequality, and the root box (b < 0.92, peak < 11, β < 71/25). The referee and readers B, C and D each re-derived them by hand and found no error. The scalar inequality is false for a general matrix (a diagonal example with peak 15.8 exceeds it by 3 per cent), so it must never be quoted without its hypotheses.
4. **Missing citation.** Sections 11 and 12 re-derive Hastings and O'Donnell, Corollary 4.15 and Remarks 4.16 and 4.18, without citing them.
5. **Minor.** Notation collisions (D, P, A, C, T, p, V each used twice); an unneeded hypothesis in the hinge; "an eigenbasis of X" where parity eigenvectors are meant (`unrestricted-eight.tex` Section 3); one unstated condition and one unproved block constant in `arbitrary-n.tex` (the block constant is derived in `eight-closed.tex` Section 6 and confirmed numerically); `eight-closed.zip` is not in `SHA256SUMS`.

### Thin margins

- The seam in the scalar fraction: the quartic cover works up to b = 0.92 and fails by 0.93; the proved bound is 0.91779. Margin 0.0022.
- The smallest pointwise margin among the 264 leaves is 0.00035ν, at the top of one peak interval. The exact check covers it; the overall contradiction gap is at least 0.20ν in every leaf.
- Each of the seven quartic rows has a pointwise minimum near 0.0020, certified exactly.

### Limits

- The exact certificates were replayed with the authors' code. The independent re-checks are floating point (all 264 leaves, a linear programme for each of the 792 β checks, grids for the pointwise inequalities). Nobody has re-implemented the exact interval arithmetic independently.
- Optimizations are multi-start local searches, not proofs of optimality.
- No proof assistant has checked the analytic steps. TeX was checked, not the PDFs.
- `witness.py` was checked by its outputs, not line by line. `build.py`, `generate.py`, `search.py` are not part of the proof and were not checked.
- Part 1: the equality-case section of `odd.md` was not re-derived line by line; the link from the variational C_Q to the physical coding coefficient was not re-checked; no literature search was made for the fourth-moment theorem.
