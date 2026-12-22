# Referee check: `product-five-and-harper`, `rank-eight-and-polymatroid`, `multi-cut-complexity/full-chain`

17 December. Read-only. Both parent folders (`fourth-moment-all-n`, `multi-cut-complexity`) were copied to scratch so relative manifest paths resolve, and the 154 files of the three studies were hashed before reading. No `lean` or `lake` process ran; only single-threaded Python. Four independent readers took one part each.

## Verdict

- **Quantum Harper for density ≥ 1/8 in every dimension: correct.** The reduction of universal Harper to balanced rank 2^k is also correct. One README sentence overstates "(P)".
- **`Cl₁₀` obstructions: exact and correct.** They defeat the cube-domination proof strategy only, as the note says. No counterexample to (P) was found.
- **Rank-eight study: all ten certificates verify exactly; no error.** "All seven-mode ranks closed" depends on the Harper result above, which this pass found correct, so the closure now stands.
- **`full-chain`: no error.** But most headline items are definitional or standard, and section 5 imports two P-versus-NP statements without proof.

## 1. `product-five-and-harper`: `harper.md`, `ranks.md`

**Conventions.** R is the total rank over both parity sectors and p = R/d. So p ≥ 1/8 means R ≥ 2^(n−3), not 2^(n−2) as in the request. The new range is 2^(n−3) ≤ R < 2^(n−2), the d/8 to d/4 interval that `faces.md` had only for n ≤ 8 or under a condition. The reduction dimension is n = 4^(k−1) + k + 1 (20 at k = 3, 69 at k = 4), not 4(k−1) + k + 1.

| Statement | Status |
|---|---|
| A. For every n and every even projection with R/d ≥ 1/8: τ(P·N(P)) ≥ p·log₂(1/p), i.e. crossing weight ≤ (R/2)·log₂R; equality at subcubes | proved; every step re-derived, including the reversal estimate, the rearrangement bound, both scalar constants of `signs.md` (each tight), and the interpolation |
| B. Corollaries: (P) at constant z; the two-valued edge inequality when the smaller multiplicity is ≥ d/8 | proved |
| C. Finite bound for n = 7, R = 12 to 15 and n = 8, R = 24 to 31 | proved exactly (exhaustive over order ideals; margins thin but exact) |
| E. Stabilization: the maximum at fixed (r, s) is nondecreasing in n and constant from n ≥ rs + 1 + ⌈log₂R⌉ | proved |
| F. Universal Harper holds iff, for every k ≥ 3, a balanced rank-2^k inequality holds at n = 4^(k−1) + k + 1 | proved; an infinite family, every member open, as the note says |

Numerics: alternating exact maximization from Haar starts for n = 3 to 7 always returned the classical cube value, with no excess (largest L − log₂R: −3.6 × 10⁻¹⁵). Just below the boundary (n = 7, R = 15) the margin is −0.17.

**Overstatement.** The README says, of the projection results: "Each positive result gives the uniform-support edge bound, hence (P)". This gives only (P) at constant z on the retained face. Elsewhere the README defines (P) for arbitrary z. This is the same kind of slip as the earlier `neighborhood.md` "(P) holds".

## 2. `product-five-and-harper`: `five.md` (`Cl₁₀`, n = 5)

Recomputed from the note's text alone, with independent rotations and 32×32 matrices in exact fractions:

| Cut | Weight | 5-cube cap | Two-four-cube cap |
|---|---|---|---|
| 5×9 | 17943/845 ≈ 21.234 | 21 | 22, not exceeded |
| 5×8 (alternate bases) | 12577/625 ≈ 20.123 | 20 | not exceeded |
| 3×7 | 12.00678… | 12 | 12 |
| 3×8 | 13.00678… | 13 | 13 |

- **The 5×9 and 5×8 cuts** show that no mixture of 5-cube matrices dominates M. So the step that proved four modes fails at five.
- **Only the 3×7 and 3×8 cuts** also defeat the two-four-cube family. The 5×9 pair lies inside that family. The README's "Four cut sizes exceed cube caps" could be misread as all four defeating both classes.
- **None refutes (P).** The note says so. Over about 6,000 optimization starts on the full 3×7 basis pair, max(ΣMF − H(p)) = 0, attained at point masses, the uniform point and certain products; the worst candidates were re-checked at 50 digits.
- **The uniform point is degenerate.** The second singular value of M is 3 with multiplicity 3, so the curvature is flat there. Along those directions the cubic term vanishes and the quartic is positive.
- **Positive regimes are proofs.** (P) for the 5×9 and 5×8 bases on all supports is proved via a bit-1 split and `four.md`; (P) on the 3×16 face for the 3×7 bases is proved. For the full 16×16 matrix of the 3×7 bases, (P) has search support only, as the note says.
- **Minor:** the note's spectral criterion can never apply when the second singular value is 3, which covers all three obstruction matrices.

## 3. `rank-eight-and-polymatroid`

| Certificate | Proves | Exact check |
|---|---|---|
| cert-6, 7, 9, 10, 11 | 7-mode Harper at R = 6, 7, 9, 10, 11 | pass; tightest margin 5 × 10⁻⁴ (R = 9) |
| cert-3+5 | rank 8, 3+5 split | pass |
| cert-n7 to cert-n10 | balanced rank 8, sum ≤ 48, n = 7 to 10 | pass; 48 attained (sharp) |
| halves.json | 63 split caps ≤ 12 < 12.0068 | pass; same 63 by independent enumeration |
| mixture.json | decomposition of the `Cl₁₀` 3×7 matrix | exact on all 127 nonzero entries |

- **Independent rebuild.** The reader rebuilt every matrix from its generating function, independently of the authors' code. The relaxation is genuinely quantum; each test was re-derived by hand.
- **compression.md is correct.** For every n ≥ 19 the balanced rank-8 supremum equals its 19-mode value (16 + 1 + 2 = 19, down from 20). The top-15 eigenvalue bound of 48 holds in every dimension. Open: balanced rank 8 for n = 11 to 19.
- **Seven-mode closure.**
  - R = 6 to 11 is proved here.
  - R ≤ 5 and R = 16 to 32 come from `faces.md`.
  - R = 12 to 15 come from `finite.py` in the sibling study, statement C above, which this pass found correct.
  - So all seven-mode ranks are closed.
- **The 98.61% decomposition does not by itself prove (P) for the 3×7 matrix.** 1.39% of the weight sits on one 32-vertex graph G and its relabeling, and G is not known to satisfy (P). If it does, (P) follows. The authors say this. Probes did not refute G (minimum over 300 searches: 3.7 × 10⁻¹¹).

## 4. `multi-cut-complexity/full-chain`

Everything checked recomputes exactly, but most headline items are definitional or standard.

| Claim | Assessment |
|---|---|
| E(s,w) = 1 ↔ s < J_w(f), J₁ = c_∧ | true by definition: E is 0 exactly when J_w ≤ s; "positive result" overstates it. 0 violations over all 256 three-variable functions |
| broadcast18: 1 AND, 0 ANDs, 18 bits, 152 ANDs | all exact. The first three are trivial (a single product; gradients of a quadratic are affine; 18 = number of inputs). 152 is the standard rank bound plus a matching construction. The "barrier" compares bits with ANDs, and its content is immediate |
| OneOther / "hit" equivalence to c_∧ | correct and standard: the hit gate is not-all-equal, and any gate of multiplicative complexity 1 gives the same measure; searches in both bases agree on all 65,536 four-variable functions |
| HC₃ = abc ⊕ def width curve 4, 4, 3, 2, 1, 0 | correct and the genuinely new content. Each lower bound re-derived; an independent exhaustive search (9,375 spans, 21,841 cases, no hits) confirms c ≥ 4 and J₂ ≥ 4. "651 two-plane coset types" is the number of 2-dimensional subspaces of a 6-dimensional space over the two-element field (357 with 4 types, 294 with 5) |
| even widths cost one extra gate for quadratics | correct, new |

**Section 5 imports P-versus-NP statements without proof.** It says the sequence statement "gives P=NP iff their sequence complements agree" and that a fixed-size truth table "makes the resulting program polynomial time". Both are cited to written arguments in other folders, not proved here, and not checked by anyone. They should be marked as imported and unverified, or removed.

**Missing citations.**
- Multiplicative complexity of a quadratic is half its polar rank (Mirwald and Schnorr 1992).
- The four-variable distribution is a known enumeration.
- The degree bound generalizes Schnorr's.

**Reproducibility.** The four Python scripts regenerate their outputs byte for byte, and every receipt verifies. `replay.sh` is tied to the user's path and a frozen binary.

## Limits

- No Lean was run. The `native/` binary and `replay.sh` were read, not run.
- Optimizations are local searches up to n = 7.
- Not refereed: `flags.md`, `spectral.md`, the interval arithmetic of `fan.py`, `product.md`'s equivalence of B ≥ 0 with (P) (accepted from an earlier pass), and sections 1, 2 and 4 of `full-chain`'s report.
- No validity proof for the graph G exists.
