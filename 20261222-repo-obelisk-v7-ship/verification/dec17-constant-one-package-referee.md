# Referee check of the `constant-one` package

17 December. Folder: `obelisk-v6-wt/fourth-moment-all-n/constant-one/`. Read-only; the folder was copied to scratch and hashed, and all code ran on the copy. The referee read `cubic.md` and `entropy.md` and tested both; three independent readers took one item each.

## Verdict

- **`cubic.md`: no error found.** The (2,3) and (3/2,2) bounds hold for all complex even X in every dimension, and Ent(X²) ≤ (3/2)·ln 2·τ(XNX) and the variational C_Q ≤ 3/2 follow.
- **`entropy.md`: error found.** The purification proof establishes its inequality (1) with constant 1, not 2. The sharp constants 2 in (1) and 4 in (2) are therefore unproved. Numerically both appear true.
- **`stationary.md`, `heat.md`, `rate.md`, `bases.md`, `exterior.md`: no error found.** The one open inequality is labelled open and was not violated in a search.

## 1. `cubic.md`

Checked by the referee by hand and by a reader by hand and numerically.

| Claim | What is proved | Status |
|---|---|---|
| ‖2^(−N/4)X‖₃ ≤ ‖X‖₂ | all complex even X, all m. Stages: weighted fourth moment for Hermitian even Y; cube for positive even X (where τY³ = ‖Y‖₃³); 2×2 lift for the rest | correct |
| ‖2^(−N/4)X‖₂ ≤ ‖X‖₃⸝₂ | all complex even X, by duality; the norming element is even | correct |
| Ent(X²) ≤ (3/2)·ln 2·τ(XNX) | Hermitian even X, all m; from the (2,3) endpoint, exponent derivative 2/3 | correct |
| C_Q ≤ 3/2 | the variational definition; identification with the physical coefficient assumed, as stated | correct |
| q < 3 obstruction | the auxiliary inequality (4) is false (2.5 against 1.345 at q = 5/2); the same input satisfies the true inequality; obstruction to the method only | correct, and stronger than stated: (4) fails already at degree 4 for every 2 < q < 3 |

Evidence: all 16 local matrix entries checked by hand; each identity tested separately on explicit matrices for m = 2 to 8 (errors ≤ 10⁻¹⁰); optimization for m = 2 to 10 over Hermitian, positive and complex even X, ratio 1 only at scalars; sharpness confirmed by expansion (3u⁴ ≤ 3/2).

Minor: a printed factor a^(h⊕l) should read z^(h⊕l) (equal at this endpoint); one sentence on joint differentiability at singular X is missing; `cubic_check.py` samples only 6 random inputs per m.

## 2. `entropy.md`

**The error.** Section "Proof by purification", last line: "ln d + S(ρ) ≥ m ln 2 − Σⱼ[S(Eⱼρ) − S(ρ)]. Use m ln 2 = 2 ln d to get (1)." Rearranged this is Σⱼ[S(Eⱼρ) − S(ρ)] ≥ 2 ln d − ln d − S(ρ) = D(ρ). The theorem claims 2D(ρ). Found independently by the referee and by the reader.

- Every earlier step is correct (re-derived by both; run on explicit purifications for m = 2, 4, 6).
- The slack is real: for a pure even state the proof's right side is 0 and its left side is ln d.
- The argument uses evenness in one place only (outcome probabilities 1/2), and for general densities the best constant is exactly 1, so this argument cannot give 2 without a new idea. Two natural repairs tried by the reader return 1.
- Equivalent form of the missing statement: with χⱼ the Holevo information the purifier holds about a measurement of γⱼ, (1) is Σⱼχⱼ ≤ 2S(ρ); the proof gives Σⱼχⱼ ≤ ln d + S(ρ).

| Statement (even ρ, D = ln d − S) | Claimed | Proved |
|---|---|---|
| Σⱼ[S(Eⱼρ) − S(ρ)] ≥ c·D(ρ) | c = 2, sharp | c = 1 |
| Tr(Nρ ln ρ) ≥ c·D(ρ) | c = 4, sharp | c = 2 |
| D(e^(−tN)ρ) ≤ e^(−ct)·D(ρ) | c = 4, sharp | c = 2 |

The proved rate is the non-sharp one, available without evenness from the standard fermionic log-Sobolev inequality.

**Numerical status of the claimed constants.** Minimum of the first ratio over even densities, m = 2 to 10: 2.000000000, equality at pure even states, at I/d and at (I + a·iγ₁γ₂)/d. Minimum of Tr(Nρ ln ρ)/D: 4 to within roundoff. e^(−4t) decay: held on 160 densities at 9 times. For general densities the first ratio's minimum is 1.000000000, so evenness is essential.

**Correct parts.** "Keeping the logarithm" (S(Eⱼρ) − S(ρ) ≤ Tr[(ρ − Eⱼρ) ln ρ]/2 for faithful even ρ); sharpness if the statements hold; "The remaining distinction"; both pinching obstructions (4 letters: 0.0980 > 0.0784; 64 letters: each gain 0.0460 > 0.0312, closed forms confirmed on explicit matrices at smaller sizes).

`verify.py` checks only the two obstruction inequalities for this note; it does not test the proof of (1).

## 3. `stationary.md`, `heat.md`, `rate.md`, `bases.md`, `exterior.md`, scripts

Checked by one reader; no false statement, constant slip or special-case-used-in-general error found.

| Statement | File | Note's status | Referee status |
|---|---|---|---|
| G ≥ 4E on the locus [X, NX] = 0 (the logarithm-free reduction; H = K(X), not a free H) | stationary | OPEN ("an open sufficient inequality"; "unresolved"; "has not been established") | open, correctly labelled; not violated in search (n ≤ 4 general locus; 57 commuting-word algebras; 1 + homogeneous quartic or sextic, n = 4 to 6) |
| The reduction implies constant one (one direction only) | stationary | proved | proved |
| L² ≤ GE and L ≥ 2E on positive occupation polynomials, hence (1) there | stationary | proved, diagonal only | proved |
| d(E − D)/dt = −2Q along heat; Q ≥ 0 when c = ln(u²/(l‖X‖₂)) ≤ 1; so D ≤ E when the eigenvalue ratio is at most √e | heat | proved | proved; at the threshold min (E − D)/E = 0.0013 |
| D ≤ E when ‖X‖∞ ≤ e·‖B‖₂ (B the diagonal pinching) | rate | proved | proved; implies D ≤ E for condition number ≤ e |
| Two disjoint bases: Ent ≤ E and the full curve | bases | proved, using Ball, Carlen and Lieb | proved, given that theorem |
| Identity (1) and expansions | exterior | from a parent formula not in the package | confirmed numerically |

Gaps, none an error: `crosscheck.py` tests the heat estimate only on inputs with condition number ≤ 1.53, far from the √e threshold (the reader tested at the threshold; it holds); `exterior.md` and one step of `rate.md` rely on parent notes not in the package; Ball, Carlen and Lieb was not checked against its source; existence of a maximizer in `stationary.md` is not argued. In `verify.py` the messages "Two-basis test verified" and "Divided-difference projection identity verified" cover combinatorics and trivial algebra only, not the inequalities.

## What the package establishes, after this check

- Best proved entropy constant on the even algebra, all dimensions: (3/2)·ln 2 ≈ 1.0397 (from ln 3 ≈ 1.0986).
- Best proved bound on the variational C_Q: 3/2.
- Constant one is proved on three classes: eigenvalue ratio at most √e (and condition number at most e via the pinching bound); two disjoint bases; occupation polynomials.
- Constant one in general: open. The stationary reduction is a sufficient condition, itself open.
- Sharp modified log-Sobolev rate for even densities: not proved; supported by numerics.

## Limits

- Optimizations are multi-start local searches. Sizes: m ≤ 10 for the cubic and entropy tests; n ≤ 4 for the open stationary inequality on the general locus.
- `curvature.md`, `deletion.md` and their scripts were not refereed (not in the request).
- No literature search was made for any of these statements. No proof assistant was used.

## Version checked

Three notes in the live folder differ from the copies checked: `cubic.md`, `stationary.md`, `exterior.md`. The differences are added definitions and an expanded description of the compression step in `cubic.md` (the same construction as in `even.md`, already checked). No formula, constant or claim changed. `entropy.md`, `heat.md`, `rate.md`, `bases.md`, `verify.py` and `crosscheck.py` are identical to the copies checked.
