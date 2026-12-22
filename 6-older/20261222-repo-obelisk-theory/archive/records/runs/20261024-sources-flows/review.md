# Review: sources for volume-shrinking flows, the two polar pairings, and two reference entries (tracker #25)

```text
reviewer: starscream     owner: skyfire     reviewed: commit 25bc652 on claude/sources-flows-819212
files: brief.md, RESULTS.md, proposed-references.md, sources.jsonl, check.py, check-output.txt
date: 2026-10-24
```

## Verdict: pass with changes

The citations hold up. I fetched 13 of the 15 external sources myself. Every SHA-256 prefix matches `sources.jsonl`, and every load-bearing passage I checked says what RESULTS.md says it does, at the page given. The faithfulness findings are fair and correctly scoped: the transcript's "3, 6, and 10" line, "mirror image" against half-turn, "naturality" against functor, and the absence of the light cone from Huerta–Schreiber. Nothing is adopted or recommended. The commit touches only the run folder, `theory/` is untouched, and `check.py` reproduces `check-output.txt` byte for byte.

Five things must change first. One own-reading constant is wrong (F1). One theorem's hypotheses are misdescribed (F2). One proposed reference entry gets a sign wrong (F3). One sentence says "both packets" where there is one (F4). One contradiction lacks the source-side quotation the brief requires (F5). None of them changes a conclusion.

## Findings

**F1 (required). RESULTS.md §2.4, first bullet ("Mapping onto W2 [own reading]"): the constant 4/9 is wrong.** In #20, departure is d = tε with R = r/t = 1 + ε. That is the horizontal (radial) offset, not distance along the gradient. #20 W1 gives the closed form g = t·E(R)/3 with ∂g/∂r = √(R² − 1)/(3R), so E(R) = √(R² − 1) − arccos(1/R) and, near the surface, g ≈ (2√2/9)·d^{3/2}/√t ≈ 0.314·d^{3/2}/√t. RESULTS integrated the gradient's full size (2/3)√(d/t) along d. But only the radial component, √(2ε)/3, is the derivative with respect to d. Numerically, at t = 0.5, g/(d^{3/2}/√t) = 0.3115, 0.3140, 0.3142 at d = 10⁻², 10⁻³, 10⁻⁴, against 2√2/9 = 0.3143 and 4/9 = 0.4444. The conclusion survives: ‖∇g‖³/g tends to the constant (4/(3√2))/t, which is 1.885 at t = 0.5, so gradient dominance of order 3/2 stands. Erratum: "Integrating the radial component of W2's gradient, ∂g/∂r ≈ √(2d/t)/3, gives gap ≈ (2√2/9)·d^{3/2}/√t near the surface (d the horizontal departure), so ‖∇gap‖³ is proportional to the gap: gradient dominance of order p = 3/2."

**F2 (required). RESULTS.md §2.4, bullet "What the sources do not prove for Obelisk": "S8's Theorem 3.3 needs a positive definite Hessian".** This misstates S8. Theorem 3.3 (proceedings p. 6378) has two alternative conditions. Condition (ii) asks for a positive semidefinite Hessian, a zero eigenvalue of constant multiplicity, and the gradient orthogonal to the zero eigenspace. That is the case built for critical sets that are not isolated, so "the minimizers form a whole surface" is not by itself why S8 fails to apply. The reasons that do hold are already in the same sentence: S8 requires f to be twice differentiable on a compact strongly invariant set, the gap is not twice differentiable at the surface (its Hessian grows like d^{−1/2}), and the motion is constrained by the cone and the floor. The §2.4 paragraph on S8 does mention "a weaker semidefinite condition", so the text is inconsistent with itself. Erratum: "S9's Theorem 1 needs a strict local minimizer, which the cone's surface of minimizers is not; S8's Theorem 3.3 (either condition) needs f twice differentiable near the critical set, and the gap is not (its Hessian grows like d^{−1/2}); in addition the motion is constrained by the cone and the floor."

**F3 (required). proposed-references.md, entry 105: "the derivative of the volume of a union or intersection of balls ... is Σ d′ᵢⱼ·vol(Wᵢⱼ)".** In S4 Theorem 2 (p. 228), the intersection formula carries a minus sign and uses the walls between the *farthest*-point Voronoi cells (W^{ij}). The union formula uses the nearest-point walls Wᵢⱼ. The proof says "there is a sign change", and the minus sign is present in the PDF text layer. RESULTS §2.1 states only the union case and is correct. Erratum for 105: "(Csikós's formula: under a smooth motion of distinct centres, the derivative of the volume of the union of balls is Σ d′ᵢⱼ·vol(Wᵢⱼ) over the nearest-point Voronoi walls; for the intersection it is −Σ d′ᵢⱼ·vol(W^{ij}) over the farthest-point walls)".

**F4 (required). RESULTS.md §1, "References" paragraph: "Both packets' quotations of Eilenberg–Mac Lane are verbatim and correctly paged."** Of the packets named in the brief, only #15 (`20261022-schreiber-reading/PACKET.md`) quotes Eilenberg–Mac Lane. #19 and #20 do not cite it. Erratum: "The #15 packet's quotations of Eilenberg–Mac Lane are verbatim and correctly paged."

**F5 (required, brief rule). RESULTS.md §4.1, table row for the transcript's "3, 6, and 10" line.** The brief says "where a source contradicts a packet, quote both". The packet side is quoted, but the paper side is paraphrased ("pair the dimensions 3, 4, 6, 10 with ℝ, ℂ, ℍ, 𝕆"), and §1 says the paper's version is "quoted in §4.1", which it is not. The finding itself is right: S1 p. 14 and S2 §3 give dimension k + 2, so the transcript's pairing of 6 with ℂ and 10 with ℍ is wrong. Erratum: add the S1 text, p. 14: "They have dimensions 1, 2, 4 and 8, respectively. ... For K a normed division algebra of dimension k, we can construct spinors for spacetime of dimension k + 2."

**F6 (optional). RESULTS.md §3.3, third bullet: "discover[s] their relevant Lorentzian metric structure" (S1, p. 7, via Prop. 6).** That wording is on p. 8 of the arXiv v2 PDF ("they consecutively discover their relevant Lorentzian metric structure and spinorial structure"). The p. 7 wording is "their Lorentzian metric structure is being discovered alongside". Erratum: cite p. 8 for the bracketed quote, or quote the p. 7 sentence.

**F7 (optional). RESULTS.md §3.1, "Lorentzian self-duality [theorem]".** S13 Prop. 3.25 (p. 19) has more hypotheses than "in a Lorentzian vector space a cone": F must be "a positively polarizable, finite, proper, hyperbolically normed cone such that the induced inner product on span(F) is Lorentzian". Erratum: "For a positively polarizable, finite, proper, hyperbolically normed cone whose induced inner product is Lorentzian, the cone is a future cone if and only if ..."

**F8 (optional). RESULTS.md §4.2: "The loose label sits in the plan and the brief ('the naturality framing in #15')".** The plan's phrase is not loose. #15 F1 really is a naturality framing (the double dual as natural, the single dual as needing a choice), and that is S3's own use of the word on p. 232. Only the brief's gloss, "naturality as 'coming with its induced mapping'", runs the two notions together. Erratum: "The loose label is the brief's gloss; the plan's 'naturality framing' correctly refers to #15 F1."

**F9 (optional). RESULTS.md §3.3, last bullet: "Obelisk has no boosts, which is the only symmetry that separates them."** This is imprecise. Boosts preserve the Lorentzian pairing but not the Euclidean one. Rotations that tilt the axis preserve the Euclidean pairing but not the Lorentzian one. Obelisk's group contains neither, and both kinds separate the pairings. Erratum: "Obelisk's group contains neither boosts (which preserve only the Lorentzian pairing) nor rotations tilting the axis (which preserve only the Euclidean one), so its symmetries do not decide between the pairings."

**F10 (optional). RESULTS.md §2.4, gradient dominance definition.** S9's eq. (11) is ((p−1)/p)·‖∇f‖^{p/(p−1)} ≥ µ^{1/(p−1)}(f − f⋆). RESULTS drops the factor (p−1)/p. This is harmless, since it rescales µ. Add "up to the constant (p−1)/p", or quote it exactly.

**F11 (optional). check.py (e) and (d).** Check (e) is close to tautological: η(v, s) = ⟨Jv, s⟩ by definition, so 10,000/10,000 confirms the code rather than the mathematics. My adversarial run shows it would reject a wrong map (identity map 7,746/10,000; constant map 8,141/10,000), so it is not vacuous. Check (d) prints a constant. RESULTS already labels these as own reading. Consider saying in §3.2 that (e) is a coding check of a one-line identity.

**F12 (optional). proposed-references.md, entry 103.** The entry's URL is the AMS DOI, which the owner did not read (bot check). `theory/REFERENCES.md` preserves the URL of the copy used. Consider making the OSU-hosted JSTOR scan the entry URL and giving the DOI in the text. The text already names the scan.

**F13 (optional). RESULTS.md §1 ("the Euclidean choice stands as Will's ruling") and §3.3.** This is acceptable, because `theory/APPROVALS.jsonl` holds the INTERIOR approval (2026-10-12) and the research-packet review F2 on #19 calls it the adopted interior result. But "approved, not ratified" is the house wording. Suggest "the adopted interior result (APPROVALS key INTERIOR) uses the Euclidean pairing".

## Own-reading mathematics, rechecked

- **Trace pairing equals the Euclidean pairing:** ½ tr(M_c M_p) = t_c t_p + x_c x_p + y_c y_p. Correct; I expanded it by hand.
- **η as the adjugate trace:** η = ½ tr(M_c adj M_p) = t_c t_p − x_c x_p − y_c y_p, which is also the polarization of det. Correct by hand. For 2×2 matrices, adj B = (tr B)·1 − B (Cayley–Hamilton), so −B̃ = adj B, consistent with S2 Prop. 5 with the sign flipped.
- **The adjugate as a rotation:** adj M(x, y, t) = M(−x, −y, t), and diag(−1, −1, 1) has det +1, so it is the half-turn about the axis. Correct. The scoping "coincides with a mirror image only for configurations symmetric in a plane through the axis" is also correct: the half-turn is the product of two perpendicular plane reflections through the axis. So for #19's one-cell R4 check, the carved region really is a mirror image.
- **Dual cones under an indefinite form:** S*_B = B⁻¹S*_E for nondegenerate symmetric B (y ∈ S*_B ⇔ By ∈ S*_E). The double dual is independent of the pairing, by (AT)*_E = A^{−T}T*_E. Both correct.
- **Gradient dominance order:** gap ∝ d^{3/2}/√t gives order 3/2, which is correct. The constant is wrong (F1).
- **"Speed × departure":** d′ = −c·d^{3/2} gives d ≈ 4/(c²T²), so d falls like 1/time² and never reaches zero. Correct; a numerical integration gives d·T² → 4 (3.76 at T = 200, approaching 4).
- **Csikós gradient:** ∂V/∂pᵢ = Σⱼ vol(Wᵢⱼ)(pᵢ − pⱼ)/dᵢⱼ. Correct from the formula.
- **Cone from spinor brackets:** the solid cone is generated by the self-brackets ψψᵀ. Correct (PSD matrices are sums of rank-one ones), and labelled as a pointer.
- **check.py:** rerun under `python3 -I`; output identical to `check-output.txt`.

## Citations fetched (into /private/tmp/claude-503/starscream-25/, `pdftotext -layout`)

All SHA-256 prefixes match `sources.jsonl`. No bot check was met: arXiv served PDFs to versioned URLs.

| Src | Locator checked | Finding |
|---|---|---|
| S4 Bezdek–Connelly | §4 p. 226 walls; Theorem 2 pp. 227–228 | Union formula and hypotheses (n ≥ 2, smooth motion, distinct points, Csikós [10] Thm 4.1) as stated. The intersection formula has a minus sign and farthest-point walls (F3). Label [theorem] right. |
| S7 Cortés–Martínez–Bullo | Theorem 2.2 p. 700; area problem pp. 703–704; Prop. A.1 pp. 715–716 | As stated, including "does not depend on pᵢ" and "not affected by an infinitesimal displacement" (p. 704), and the polar-form proof about a star centre in ℝ². RESULTS omits the density φ in the gradient sentence but names it in the scope note. Fine. |
| S9 Romero–Benosman | eq. (11) PDF p. 5; eq. (19); Theorem 1 PDF p. 6; abstract | As stated: strict local minimizer, p ∈ (1, ∞), q ∈ (p, ∞]; q = ∞ is Cortés's NGF. Constant omitted (F10). |
| S8 Cortés CDC 2005 | eqs. (6a)–(6b), Prop. 3.2, Theorem 3.3, p. 6378 | Equations as stated; Theorem 3.3 condition (ii) misdescribed in the §2.4 bullet (F2). |
| S2 Baez–Huerta | §3 pp. 4–5, Prop. 5, "trace reversal is really time reversal", "We insert a minus sign", Spin(n+1,1) determinant-preserving | All verbatim, all on p. 5. |
| S1 Huerta–Schreiber | Prop. 9 p. 13; p. 14 division-algebra summary; Theorem 14 p. 18; §4 p. 18 ("only exhibits some"; super-line ℝ^{1\|1}); p. 7 "discovered stagewise"; Prop. 32 p. 24 (−det) | All as stated. "Cone" appears only in a bibliography title; no PSD, future cone or slab, so RESULTS's caveat is fair. One locator off (F6). |
| S3 Eilenberg–Mac Lane | pp. 232–236, footnote 2 p. 234, p. 237 | All quotations verbatim at the stated pages. "Component parts of what we call a 'functor'" is on p. 233, and so is the naturality square. The functor/naturality distinction is correctly drawn. |
| S11 Boyd–Vandenberghe | eq. (2.19) p. 51; Example 2.24 p. 52 (with proof); Example 2.25 pp. 52–53; K** property p. 53 (exercise 2.31) | As stated. |
| S12 Gouveia–Lourenço | §2.1 eq. (2.4), Definition 2.1, p. 3 | As stated, for positive definite A; the indefinite extension is correctly marked own reading. |
| S13 Kharitonov–Ohanyan | Def. 3.23, Remark 3.24, Prop. 3.25 p. 19 | As stated, but hypotheses abbreviated (F7). |
| S14 Gibbons | §2.1 pp. 3–4 | Quotations verbatim. The Equivalence Principle sentence is about de Broglie's ray/wave identification through the unique light cone; RESULTS's reading is fair and labelled informal. |
| S5 Gorbovickis | §1.1 p. 1 | "remains wide open for n ≥ 3" verbatim. |
| S6 Bezdek–Lángi–Naszódi | Theorem 2.3 | Continuous contraction in E^d, d > 1, as stated. |
| S15 Wikipedia | revision metadata only (API) | Revision 1376494432 exists, timestamp 2026-09-24T13:51:31Z as pinned. Content not read. |
| R1 transcript | lines 1505–1525 | The "3, 6, and 10" and "two independent, non-trivial, two co-cycles" lines are as quoted in #19 and RESULTS. |

Packet sides quoted by RESULTS were checked in place: #19 PACKET lines 23, 45, 63, 77 ("exact mirror image, through the axis"; transcript quotes); #20 PACKET W1 and W2 (lines 31, 47); #15 PACKET lines 18, 32, 38, 42; research-packet review F2 on #19 (line 125) and F7 on #20 (line 159); PLAN.md line 76.

## Rules of the brief

- **Pinned source or own reading:** met. Every claim cites a pinned source or is marked own reading.
- **Labels:** theorem, standard, informal and own reading are kept apart. F7 and F2 are precision issues, not mislabels.
- **Nothing adopted or recommended:** met. The status line says so, and §3.3 explicitly does not propose changing the pairing.
- **"Not found":** scoped to the listed searches (§2.1, §5).
- **proposed-references.md:** follows the `theory/REFERENCES.md` entry format (anchor, numbered heading, URL, **Passage and scope**), marks substantive source against bibliographic route, and adopts nothing. The numbering 102–116 is provisional on #14.
- **sources.jsonl:** one line per external source, with URL, passages, date and version; plus R1 for the repository transcript.
- **Quote both sides:** met except F5.

## What I did not check

- **Sources not fetched:** S10 (Crane slides) and the S15 article text.
- **Sources only spot-checked:** S5 and S6, one line each. The S7 arXiv record page.
- **Original papers behind restated results:** Csikós's 1998 and 2001 papers, and Cortés's Automatica version.
- **Searches:** the §5 search queries were not rerun, so "not found" is unverified beyond plausibility.
- **How I read the PDFs:** text layers only; no page images. The S4 minus sign is read from a control character in the text layer, consistent with the proof's "sign change".
- **#19 numbers:** R4's 0.1955 and its side counts were not recomputed.
- **#14 numbering:** the nLab provisional numbering 86–101 on `claude/nlab-prior-art` was not checked.
- **Tracker:** the issue's state was not checked.
- **Plain-words follow-through:** whether the lead's eventual question to Will about pairings will need rewording under the plain-words rule.
