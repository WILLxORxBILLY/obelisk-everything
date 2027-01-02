"""Writes X5.jsonl.  Every quoted claim is checked to be an exact substring of its line of CROSS-FAMILY.md at c0d0c2d4b."""
import json
lines = open('./paragraph_135_143.txt', encoding='utf-8').read().split('\n')
L = {135 + i: lines[i] for i in range(9)}
PATH = 'c0d0c2d4b:deep-pass-20261222/candidates-20270101/CROSS-FAMILY.md'
S = 'scripts in ./'
F = []
def add(sev, line, claim, problem, fix):
    assert claim in L[line], (line, claim)
    F.append({'id': f'X5-{len(F) + 1:02d}', 'severity': sev, 'section': f'{PATH}:{line}', 'claim': claim, 'problem': problem, 'fix': fix})

add('confirmed', 135,
    'the admissible pairs are exactly P = YᵀY with 0 ⪯ P ⪯ I and W = EΘE, where E = (I − P)^½ and Θ is any antisymmetric contraction',
    'Both inclusions hold. Proof: for real antisymmetric Γ, ‖Γ‖ ≤ 1 iff I + iΓ ⪰ 0; at X = 0 the Schur complement over the A block is I − P + iW ⪰ 0. '
    'If W = EΘE this is E(I + iΘ)E ⪰ 0, true for ‖Θ‖ ≤ 1. Conversely, I − P + iW ⪰ 0 forces Wv = 0 on the eigenvalue-1 eigenspace of P, and Θ = E⁺WE⁺ '
    '(extended by 0) satisfies I + iΘ ⪰ 0, i.e. ‖Θ‖ ≤ 1. Numerics (t01_admissible.log, t01b): 20,000 contractions with X = 0, 8,340 of them with an exact '
    'singular value 1 of Y: ‖E⁺WE⁺‖ ≤ 1 + 3·10⁻¹⁰ and ‖Wv‖ ≤ 10⁻¹³ on the p = 1 eigenspace; 20,000 parametrized pairs (p exactly 0 or 1 included, '
    'non-square Y): ‖Γ_AB‖ ≤ 1 + 2·10⁻¹⁵; ‖Θ‖ = 1.02 gave a non-contraction in 3,000 of 3,000 cases. For a fixed number of A modes, P = YᵀY also forces '
    'rank P ≤ 2n_A; this does not affect the sharp constant, which ranges over all partitions.',
    'None needed for correctness; see X5-02 for the missing proof and source.')
add('low', 135,
    '(the contraction parametrization at X = 0)',
    'No proof and no source is given, and the phrase is not defined elsewhere in the file. It is the X = 0 case of the classical parametrization of '
    'norm-one completions of a 2 × 2 block matrix (Parrott 1978; Davis, Kahan and Weinberger, SIAM J. Numer. Anal. 19 (1982) 445–469, '
    'doi 10.1137/0719029): with Z = −Yᵀ both defect operators equal E, so W = EΘE. It is also equivalent to the Hermitian Schur condition '
    'I − P + iW ⪰ 0 that this file already uses (Theorem M, proof step 2, at X = 0) and that the master lane uses (Marginal.md at b61464d7e: '
    '"The Schur complement of the A block is I−P+iW").',
    'Add the two-line proof of X5-01 and the cross-references: "(the X = 0 case of the classical block-contraction parametrization, Parrott 1978; '
    'Davis–Kahan–Weinberger 1982; equivalently I − P + iW ⪰ 0, as in Theorem M, step 2)".')
add('confirmed', 135,
    "For a pure state, Tr(P − P²) = ‖Γ_ABᵀΓ_AC‖²_F, the quantity of Theorem H's zero-set test, and it is the same for B and for C.",
    'True with X = 0: the AA block of Γ² = −I gives YYᵀ + ZZᵀ = I (Z = Γ_AC), so ‖YᵀZ‖²_F = Tr(YYᵀZZᵀ) = Tr(YYᵀ − (YYᵀ)²) = Tr(P − P²), and the '
    'same computation from ZZᵀ gives Tr(P_C − P_C²). With X = 0 this single product is the whole Theorem H test, by Theorem H(a). 3,000 '
    'purifications: agreement to 1.8·10⁻¹⁵ and 1.2·10⁻¹⁴; G(P_B, W_B) = G(P_C, W_C) to 3·10⁻¹⁵ (t01_admissible.log). The identity needs X = 0 '
    '(in general XXᵀ + YYᵀ + ZZᵀ = I); the sentence is inside the X = 0 setting, so no condition is dropped.',
    'None.')
add('confirmed', 136,
    'GM₂ − ¼ Tr(P − P²) = (ε²/16)(3‖Q‖²_F + ‖W₁‖²_F) + O(ε³)',
    'Exact. Sympy series with generic symmetric Q and antisymmetric W₁ in n = 2 and 3 (the identity needs only W = εW₁): ε¹ coefficient 0, ε² '
    'coefficient equal to the claim; exact rationals in n = 4 and 6: same; 60-digit fits in n = 2 to 10: relative error ≤ 2·10⁻¹⁷ (t02_second_order.log). '
    'The n = 2 ε³ coefficient is −(q₀ + q₂)(5q₀² − 5q₀q₂ + 15q₁² + 5q₂² + 9w²)/48, negative. The O(ε³) is uniform over ‖Q‖_op ≤ 1 and ‖Θ‖ ≤ 1: '
    'G is real-analytic there and all three determinants are ≥ 1 on the admissible set (observed |c₃|/c₂ ≤ 0.85). Not stated in the paragraph '
    'but it follows: the sharp bound holds for every Θ on a neighbourhood ‖I − P‖ ≤ ε₀(n).',
    'Optional: add the local corollary.')
add('confirmed', 137,
    'With P = εQ, GM₂ = (ε/2) Tr[(I + WᵀW)⁻¹Q] + O(ε²). Since WᵀW ⪯ I − P, this is at least the target at first order',
    'True. G(0, W) = 0 for every antisymmetric contraction W, so the ε-dependence of W = EΘE does not matter at first order, and '
    'dG/dε = ½Tr[(I − W)⁻¹Q] = ½Tr[(I + WᵀW)⁻¹Q] (the antisymmetric part of (I − W)⁻¹ drops out against Q). 60-digit slopes agree to 9·10⁻²⁰ '
    '(40 cases, n = 2 to 8); WᵀW ⪯ I − P on 20,000 admissible pairs (largest eigenvalue of WᵀW − (I − P) is 1.2·10⁻¹⁵) (t03_small_p.log). '
    '(‖W‖ ≤ 1 alone already gives the first-order bound.)',
    'None.')
add('low', 137,
    'with equality only when W is orthogonal (B nearly pure)',
    'Equality at first order holds iff WᵀW = I on the range of Q (W isometric where P lives), not only for orthogonal W, and B need not be nearly '
    'pure. Example: P = ε·diag(1, 1, 0, 0), Θ = J ⊕ 0, so W = (1 − ε)J ⊕ 0 with singular values (1 − ε, 1 − ε, 0, 0): ratio 1.000001 at ε = 10⁻⁶ '
    '(60 digits); with Θ = J ⊕ 0.3J the same, while B\'s second mode is far from pure (t03_small_p.log (c)). The commit message repeats '
    '"tight only for orthogonal W".',
    'Write "with equality only when W is isometric on the range of Q (the part of B that A sees is nearly pure)".')
add('medium', 137,
    'So the constant 1/4 is approached in exactly two regimes: P → I, and P → 0 with W → orthogonal.',
    '(1) Not implied: the two expansions describe neighbourhoods of P = I and of P = 0 only; they say nothing about intermediate projectors or the '
    'interior. (2) False as stated: near any projector of intermediate rank the ratio also tends to 1, e.g. P = diag(1 − ε, 1 − ε, ε, ε), '
    'Θ = 0 ⊕ J: ratio 1 + 0.875ε (60 digits: 1.0000000875 at ε = 10⁻⁷). My first-order formula near an arbitrary projector, P = diag(1 − εa, εb), '
    'T = Θ₂₂, X = diag(√a)Θ₁₂: G = ε[Tr a/4 + Tr((I + TᵀT)⁻¹diag b)/2 + Tr(X(I + TᵀT)⁻¹Xᵀ)/4] + O(ε²), checked at 60 digits to 2·10⁻¹⁶ '
    'relative on 40 cases of rank 1 to 3 (t03_small_p.log (d)). It gives first-order ratio ≥ 1 near every projector, with equality exactly on '
    'direct sums of the two regimes (T isometric on the support of b, X = 0). At second order, minimizing (G − t)/t² near projectors of every rank '
    '(n ≤ 8, ε = 10⁻² to 10⁻⁴) and on a two-scale family with block mixing ~√ε gave least values 0.40 and 0.74, positive (logs_adv/mixedproj.log).',
    'Replace by: "So near every projector the ratio is at least 1 to first order, and tends to 1 exactly on direct sums of the two regimes: a part '
    'where P → I (any W there) and a part where P → 0 with W isometric on the directions where P grows, with no coupling from the first part. '
    'Whether the ratio approaches 1 anywhere else is not shown here."')
add('confirmed', 137,
    'In the second, the ε² gap was at least (3/16) Tr(Q²) in every sample.',
    'True, and provable for orthogonal Θ rather than only observed: by the duality (line 138, proved in X5-10) and the exact expansion '
    '(line 136), G(εQ, EΘE) − ¼Tr(P − P²) = (ε²/16)(3‖Q‖²_F + ‖Q^½ΘQ^½‖²_F) + O(ε³). 60-digit check on 30 cases, n = 2 to 6: relative '
    'error 4·10⁻¹⁶ (t03_small_p.log (e)). The sample minimum 0.1875 = 3/16 is the n = 2 limit det Q → 0.',
    'Optional: "for orthogonal Θ the ε² gap is exactly (3‖Q‖²_F + ‖Q^½ΘQ^½‖²_F)/16 ≥ (3/16)Tr(Q²), by the duality and the expansion above".')
add('confirmed', 138,
    'G(P, √(I − P) Θ √(I − P)) = G(I − P, √P Θ √P)',
    'True for every P in [0, I], degenerate included. 6,000 cases, n = 2 to 10, with spectra that are projectors, doubly degenerate, mixed exact '
    '0/1 with interior values, or within 10⁻¹² of 0 and 1: largest difference 1.8·10⁻¹⁵. Controls: ‖Θ‖ = 0.6 gives differences up to 0.102; '
    'Θ a rank-2 partial isometry gives up to 0.141 (t04_duality.log). The exchange of the two tight regimes is right.',
    'None (see X5-10 for the argument).')
add('medium', 138,
    "When Θ is orthogonal, the state is minimal: A's partner subspace and its pure complement fill BC exactly, and the symmetry of GM₂ under B ↔ C gives",
    'Not a proof. For every pure state with X = 0, BC splits into A\'s partner and a pure complement, so the sentence does not use orthogonality, '
    'and it never computes C\'s data; the commit message lists the duality under "Proved here". A complete proof, valid for all P in [0, I] '
    'with no inverse: take Y = P^½ and set Γ_AC = E, Γ_BC = EΘᵀP^½, Γ_CC = P^½ΘP^½. If ΘᵀΘ = I the full covariance is antisymmetric with Γ² = −I '
    '(AA: P + E² = I; BB: P + WᵀW + VVᵀ = I since WᵀW = E² − EΘᵀPΘE and VVᵀ = EΘᵀPΘE; the AB, AC, BC and CC blocks follow from ΘΘᵀ = I and '
    'Θᵀ = −Θ). Its C-side data is exactly (Γ_ACᵀΓ_AC, Γ_CC) = (I − P, P^½ΘP^½), and the party symmetry of GM₂ (Theorem G\'s proof) gives the '
    'identity. Checked: purity residual ≤ 10⁻¹⁴ and C data exact to 4·10⁻¹⁵ on the 6,000 cases (t04_duality.log). "Minimal" then has a precise '
    'meaning: I + Γ_AB² = FFᵀ with F = [E; EΘᵀP^½] of rank ≤ n, so C needs only as many Majoranas as B.',
    'Replace the sentence by the explicit purification above, and note that it needs no invertibility, so degenerate P is covered.')
add('confirmed', 139,
    'GM₂ is not monotone in W',
    'True, and the consequence drawn (Proposition H′\'s W = 0 proof does not transfer) is right.',
    'None (see X5-12 for the size).')
add('low', 139,
    'it can fall below its value at W = 0 by up to 0.065',
    '0.065 is the least value of G(P, W) − G(P, 0) in one random sample (sharp_mono_test.log), not a bound. Optimization finds drops of 0.141 '
    'at six Majorana dimensions, and the drop adds over direct sums: the 2 × 2 maximum is 0.0487 (p ≈ 0.220, q ≈ 0.2195, |θ| = 1), so three '
    'copies drop by 0.146 and five copies (n = 10) by 0.243; it is unbounded in the dimension (t05_delta_mono.log (e), t13_misc.log (b)). '
    'Line 138\'s "by up to 0.077" is the same kind of sample maximum (0.102 in my sample).',
    'Write "it can fall below its value at W = 0 (by 0.146 already at six Majorana dimensions; the drop adds over direct sums)".')
add('low', 139,
    'The ratio is not quasiconvex either (above).',
    'The referent ("A failed route, recorded", line 220) is below, not above, and it concerns the Schur ratio R on segments of the full contraction '
    'ball with general X, not the ratio GM₂ / (¼ Tr(P − P²)) at X = 0 that this bullet is about.',
    'Write "The Schur ratio R is not quasiconvex either (section 2, \'A failed route\')", or test quasiconvexity of the X = 0 ratio directly.')
add('confirmed', 140,
    'The dropped term is exactly Δ = P^½ R (I − P − WᵀW) Rᵀ P^½ with R = (I − W)⁻¹. It equals P − P² at W = 0',
    'True. 2 sym N = 2P^½RRᵀP^½ because (I − W)⁻¹ + (I + W)⁻¹ = 2(I − W²)⁻¹, and P = P^½R(I − W²)RᵀP^½, so 2 sym N − P − NNᵀ = Δ; Δ ⪰ 0 on the '
    'admissible set. 20,000 cases (singular P included): identity to 3·10⁻¹⁵, least eigenvalue of Δ −2·10⁻¹⁵, Δ = P − P² at W = 0 to 2·10⁻¹⁵ '
    '(t05_delta_mono.log). Dropping Δ loses exactly a quarter of the target as P → I (the 3/16) and nothing as P → 0 with orthogonal Θ '
    '(measured loss / target 0.250 and 0.000 at ε = 10⁻⁴).',
    'None (see X5-15 to X5-17).')
add('low', 140,
    'The coordinating lane\'s chain (Proposition H′\'s peer bullet above) replaces 2 sym N by P + NNᵀ, with N = P^½(I − W)⁻¹P^½. The dropped term is exactly',
    'Credit: Δ is the slack of a step the coordinating lane displays in stability I (1e1c96d48:new/joint-acquisition-frontier/'
    'FERMIONIC-DEFECT-STABILITY-20270102.md): "K ≼ P^(1/2) R(I+W²)Rᵀ P^(1/2) = 2S−P", which uses P ≼ I + W². Subtracting the two sides gives '
    'Δ = P^½R(I + W² − P)RᵀP^½ at once. The commit message lists it under "Found".',
    'Add: "Δ is the gap in the coordinating lane\'s step K ⪯ P^½R(I + W²)RᵀP^½ (stability I)".')
add('low', 140,
    'is close to P − P² near P = I when Θ is orthogonal',
    'The qualifier is not needed and misleads: near P = I, Δ = εQ + O(ε²) = (P − P²) + O(ε²) for every Θ, with Δ − (P − P²) = '
    'ε²(W₁Q − QW₁ − W₁ᵀW₁) + O(ε³). Largest relative deviation at ε = 10⁻³: 8.9·10⁻⁴ for orthogonal Θ, 2.8·10⁻⁴ for ‖Θ‖ = 0.5, 2·10⁻¹³ for '
    'Θ = 0 (t05_delta_mono.log (c)); orthogonal Θ is the worst case, not a special one. Near P = 0 with orthogonal Θ, Δ is negligible '
    '(‖Δ‖/‖P − P²‖ = O(ε)).',
    'Write "and Δ = (P − P²) + O(ε²) near P = I for every Θ".')
add('low', 140,
    'So a sharp proof has to keep Δ; with it, the chain is exact at both tight regimes.',
    'With Δ kept, the chain\'s first line is an identity, exact everywhere, so "exact at both tight regimes" says nothing; and the chain without Δ '
    'is already exact to first order at P → 0 with orthogonal W (X5-14). The sentence does not address the chain\'s later steps (the eigenvalue '
    'rearrangement and the comparison of k_i with p_i²), which would have to be redone with P + Δ in place of P.',
    'Write "Dropping Δ costs exactly a quarter of the target as P → I and nothing as P → 0 with W orthogonal, so a sharp proof must keep Δ at least '
    'near P = I; how the chain\'s later steps change with Δ kept is open."')
add('confirmed', 141,
    'The least ratio GM₂ / (¼ Tr(P − P²)) was 1.0012 on 40,000 random admissible pairs up to six Majorana dimensions.',
    'Reproduced from sharp_mono_test.log. My own search found no violation of the sharp bound (logs_adv/search_s1.log, t11, t12, logs_pairing/): '
    '(a) 2,000,000 random admissible pairs, n = 2, 4, 6, 8, 10, with boundary, near-singular, mixed (entries near 0, near 1 and in between, '
    'scales 10⁻¹ to 10⁻⁷), degenerate and projector-with-perturbation spectra, and Θ complex structures, scaled, near-orthogonal (1 − 10⁻⁸), '
    'partial isometries and random non-orthogonal: least ratio 1.000000⁺ for t > 10⁻⁶; all 447 double-precision values below 1 had t between '
    '1.1·10⁻¹² and 1.3·10⁻⁸, and every one is ≥ 1 at 50 digits with consistent inputs (diagonal P, exactly antisymmetric Θ renormalized in '
    'high precision; least 1 + 2.5·10⁻¹²; t06b_sub1_recheck.log). (b) Projected-gradient descents on the ratio run to the P → I boundary; restricted to p ∈ [δ, 1 − δ] they end at P = (1 − δ)I, '
    'W = 0 (1.1636, 1.0383, 1.0075, 1.00075 for δ = 0.2, 0.05, 0.01, 10⁻³). (c) Minimizing (G − t)/t², which is negative exactly at a violation: '
    'least 0.30 (n = 10, near P = I); near mixed projectors 0.40; two-scale family 0.74. (d) At 757 fixed spectra (n = 4 to 12) the least '
    'ratio over Θ was 1.0029.',
    'Optional: cite the stronger search.')
add('low', 141,
    'At fixed interior spectra the least ratio over Θ was above 1.19, with minimizers at ‖Θ‖ = 1.',
    'Contradicted by the session\'s own log (sharp_pairing_test.log: 1.18837 at p = (0.263, 0.199, 0.197, 0.129)), and not a general fact: at '
    'the interior spectrum p = (0.9, 0.85, 0.8, 0.75) the least ratio over Θ is 1.1552, attained at Θ = 0 (‖Θ‖ = 0); at (0.99, 0.98, 0.97, 0.96) '
    'it is 1.0228, also at Θ = 0 (t09b_interior_examples.log). In 2 × 2 the minimizer is θ = 0 whenever both eigenvalues exceed about 0.71 '
    '(41,466 of 90,000 points of a uniform grid; never interior) (t07_2x2_theorem.log (d), t09_2x2_minimizer_map.log).',
    'Write "On spectra drawn uniformly from [0.05, 0.95], the least ratio over Θ was above 1.18; in all tests the minimizer was paired, with each '
    'block at θ = 0 or |θ| = 1".')
add('low', 141,
    'An adversarial descent in dimensions 2, 4 and 6 reported ratios down to 0.99974, but every one was a rounding artifact',
    'The committed scripts and log cover dimensions 2 and 4 only (sharp_verify_min.py and sharp_verify_min2.py loop over n in (2, 4)), and only the '
    'four lowest per dimension (eight in all) were re-evaluated. The conclusion is right: in my run all 447 double-precision ratios below 1 had '
    't ≤ 1.3·10⁻⁸ and every one is ≥ 1 at 50 digits (X5-18).',
    'Write "in dimensions 2 and 4 … each of the eight lowest, re-evaluated at 60 digits …", or commit the dimension-6 run.')
add('confirmed', 142,
    "Then (P, W) splits into 2 × 2 blocks, where the coordinating lane's sharp two-dimensional theorem applies (Proposition H′'s peer bullet). So the sharp bound follows from the **pairing conjecture**",
    'The reduction is valid and its peer input, marked "not rechecked here" in the peer bullet, is now rechecked. A paired Θ in P\'s eigenbasis '
    'makes (P, W) block diagonal with blocks (diag(p_a, p_b), √((1 − p_a)(1 − p_b)) θ J); G and the target add over blocks. The 2 × 2 theorem '
    '(1aa2273bc: FERMIONIC-DEFECT-STABILITY-II, section 2) assumes P ⪰ 0, W skew, P + WᵀW ⪯ I, which contains our set (w² ≤ (1 − p)(1 − q) ≤ '
    '1 − max(p, q)). I re-derived num and den symbolically, the concavity of F in a (a² coefficient −Tr(P − P²)), and reproduced both Bernstein '
    'tables exactly (F(1) in bidegree (4,3) times 36, F(2 − p) in bidegree (5,3) times 30), all entries ≥ 0; an exact rational 41³ grid gives '
    'least F = 0 (at p = q = 0); 200,000 samples on their larger domain give least G/(δ/4) = 1.00006 (t07_2x2_theorem.log, t07b_note_tables.log).',
    'Change the peer bullet\'s "not rechecked here" for the 2 × 2 theorem, if this audit is accepted.')
add('medium', 142,
    'In 13 cases (spectra of size 4 and 6, all pairings enumerated against a gradient search with 60 starts), the best paired Θ matched or beat the general search, whose best was never lower by more than 2·10⁻⁶, the optimizer\'s tolerance',
    'Weak test. (1) In 10 of the 13 cases the general search ended above the paired value, in 5 of them by more than 10⁻⁵ (up to 5.9·10⁻⁴; '
    'sharp_pairing_exact.log), so it was often not finding the global minimum, and its failure to beat the paired value is weak evidence. (2) The paired search was itself inexact: its tanh '
    'parametrization cannot reach |θ| = 1, and its corner enumeration sets θ = ±1 on all pairs at once, never the mixed corners with some θ = 0, '
    'although each 2 × 2 minimum sits at θ = 0 or |θ| = 1 (closed-form minimization; never interior on a 300 × 300 grid, t07_2x2_theorem.log). That plausibly explains the general search\'s small '
    'advantage. (3) That advantage was 2.19·10⁻⁶, above the stated 2·10⁻⁶, and "the optimizer\'s tolerance" names no tolerance set in the script '
    '(L-BFGS-B defaults are ftol ≈ 2.2·10⁻⁹ relative and gtol 10⁻⁵).',
    'Replace by the stronger test of X5-23: exact paired minimum (closed-form 1-D minimum per pair, all matchings) against projected-gradient '
    'descent with the exact projection onto the ball.')
add('confirmed', 142,
    'for every P, the minimum of G(P, EΘE) over antisymmetric contractions Θ is attained at a paired Θ',
    'Still a conjecture, but it survived much stronger tests; no counterexample. Exact paired minimum versus projected-gradient descent with exact '
    'projection (antisymmetrize, clip singular values at 1) from 41 starts (perturbed paired, 30 random complex structures, 10 interior, zero): '
    '757 spectra, n = 4, 6, 8, 10, 12, in nine families (uniform, interior, mixed near 0/1, degenerate, exactly doubly degenerate, clustered, '
    'equally spaced, exact zeros and ones, a few interior values among a projector): largest (paired − general) = +1.5·10⁻¹⁵. Exhaustive '
    'n = 4: every antisymmetric 4 × 4 Θ is a·J⁺ + b·J⁻ with ball |a| + |b| ≤ 1; a grid of 9.45 million points per spectrum on 60 spectra '
    '(20 random, 20 with two matchings tied, 20 degenerate) plus refinement: +6.7·10⁻¹⁶. Bilevel ascent of (paired − general) over spectra from '
    'tie points (n = 4: 16, n = 6: 10, n = 8: 12 ascents): +8.9·10⁻¹⁶. Great circles of complex structures between tied paired minimizers '
    '(200 spectra): +4.4·10⁻¹⁶. Asymptotic support (my sketch, not written in full): as P = εQ → 0 with Q ≻ 0, first order forces Θ onto '
    'complex structures and the ε² term is (ε²/16)qᵀ(Θ∘Θ)q + const, linear in the doubly stochastic Θ∘Θ, so by Birkhoff and the rearrangement '
    'inequality it is minimized by the anti-sorted perfect matching, which a paired Θ realizes; as P → I the ε² term (ε²/16)‖W₁‖²_F is minimized '
    'at Θ = 0.',
    'Report the stronger evidence; keep the conjecture label.')
add('confirmed', 142,
    'G is invariant under Θ → DΘD for diagonal sign matrices D, but it is not convex in Θ (the monotonicity failure above), so averaging does not prove the conjecture.',
    'Right. The invariance is exact (D commutes with P and E); G is also even in Θ. Since averaging DΘD over all D gives 0, convexity would force '
    'G(P, EΘE) ≥ G(P, 0), which fails (X5-12), so G is not convex in Θ (t13_misc.log (a)).',
    'None.')
add('medium', 142,
    "call Θ *paired* if it is a direct sum of 2 × 2 blocks θ_k J on pairs of eigenvectors. Then (P, W) splits into 2 × 2 blocks",
    'Credit: the pairing reduction is the concrete form of the next step that the coordinating lane proposed in the note this bullet cites '
    '(1aa2273bc, committed 02:05 UTC, before this commit at 03:48 UTC; FERMIONIC-DEFECT-STABILITY-II, section 3): "test whether every admissible '
    'real pair can be reduced to a direct sum of extremal 1–2 dimensional blocks **at the level of this determinant inequality**, not by falsely '
    'asserting simultaneous block diagonalization." The paragraph and the commit message present the reduction as new here.',
    'Add: "This makes precise the coordinating lane\'s proposed next step (stability II, section 3)."')
add('confirmed', 143,
    'Open. The sharp constant lies in [3/16, 1/4], and everything here points to 1/4; it would follow from the pairing conjecture.',
    'Right. The lower end rests on the coordinating lane\'s 3/16 chain; I checked its five steps numerically on 20,000 admissible pairs (2S ⪰ P + K, '
    'K ⪯ P, 4G ≥ Σf(p_i, k_i), Σf(p_i, k_i) ≥ Σf(p_i, p_i²), Σf(p_i, p_i²) ≥ (3/4)Tr(P − P²); all hold to rounding, t14_chain316.log). The '
    'implication from the pairing conjecture holds (X5-21). The heading\'s "conjectured, not proved" is accurate.',
    'None.')

out = '../X5.jsonl'
with open(out, 'w', encoding='utf-8') as fh:
    for f in F:
        fh.write(json.dumps(f, ensure_ascii=False) + '\n')
from collections import Counter
print(len(F), 'findings:', dict(Counter(f['severity'] for f in F)))
