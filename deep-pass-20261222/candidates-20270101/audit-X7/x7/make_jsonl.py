"""Writes X7.jsonl; every quoted claim is checked against the saved lines of cedbde653."""
import json
D = './'
L = {138: open(D + 'lines_138_144.txt', encoding='utf-8').read().split('\n')[0],
     144: open(D + 'lines_138_144.txt', encoding='utf-8').read().split('\n')[1],
     137: open(D + 'line_137.txt', encoding='utf-8').read().rstrip('\n')}
ST = open(D + 'state_174.txt', encoding='utf-8').read()
WU = open(D + 'writeup_692.txt', encoding='utf-8').read()
CF = 'cedbde653:deep-pass-20261222/candidates-20270101/CROSS-FAMILY.md'
F = []
def add(sev, section, claim, problem, fix, src=None):
    text = src if src is not None else L[int(section.split(':')[-1])]
    assert claim in text, (section, claim[:60])
    F.append({'id': f'X7-{len(F) + 1:02d}', 'severity': sev, 'section': section, 'claim': claim, 'problem': problem, 'fix': fix})

add('high', f'{CF}:138',
    'what is left is P with every eigenvalue in [δ, 1 − δ], where the ratio stays above 1 by a margin that shrinks with δ (numerically, descents restricted there end at P = (1 − δ)I, W = 0, with ratio 1.0383 at δ = 0.05 and 1.0075 at δ = 0.01; X5-18). So, for each small dimension, an explicit δ and a finite computation with rigorous error bounds would settle the sharp bound.',
    'Wrong complement. The theorem covers P with ALL eigenvalues within δ of {0, 1}; what it leaves is P with AT LEAST ONE eigenvalue in (δ, 1 − δ), not P with every eigenvalue there. A spectrum such as (0.999, 0.5) is neither covered nor in the box [δ, 1 − δ]ⁿ. '
    'So a finite computation on the box, as described, would not settle the sharp bound, and the cited evidence (box-restricted descents, X5-18) is about the wrong region. '
    'On the true remaining region the least ratio is lower than the quoted box values and falls with the dimension. It sits at mixed spectra, with one eigenvalue at 1 − δ and the rest closer to 1, where W ≈ 0 is optimal. '
    'At δ = 0.05 it is 1.0316, 1.0252, 1.0219, 1.0197 and 1.0181 for n = 2, 4, 6, 8, 10, against 1.0383 on the box. At δ = 0.01 it is 1.0062 down to 1.0036, against 1.0075. '
    'These figures are closed form for W = 0, and projected-gradient descents over all Θ in n ≤ 8 agree to 4 digits (t05_open_region.log). '
    'The same misstatement appears in the Status line (line 144), STATE.md line 174, WRITE-UP version 120 and the commit message.',
    'Write: "what is left is P with at least one eigenvalue in (δ, 1 − δ). There t ≥ δ(1 − δ)/4 > 0, so the ratio is continuous on a compact set, and an explicit δ together with a finite computation with rigorous error bounds on that whole set (mixed spectra included) would settle the sharp bound. '
    'Numerically the least ratio there is about 1 + 0.36δ at n = 10 (1.018 at δ = 0.05), attained at mixed spectra." Make the same change in the Status line, STATE.md and WRITE-UP.')
add('high', f'{CF}:144', 'Open: P with all eigenvalues in [δ, 1 − δ].',
    'Same error as X7-01, in the Status line: the open set is P with at least one eigenvalue in (δ, 1 − δ).',
    'Write "Open: P with at least one eigenvalue in (δ, 1 − δ) (for instance spectra like (0.999, 0.5))".')
add('high', 'cedbde653:deep-pass-20261222/STATE.md:174', 'so only P with eigenvalues in [δ, 1 − δ] is open',
    'Same error as X7-01, in the project\'s short map: the open set is P with at least one eigenvalue in (δ, 1 − δ).',
    'Write "so what is open is P with at least one eigenvalue in (δ, 1 − δ)".', src=ST)
add('high', 'cedbde653:deep-pass-20261222/WRITE-UP.md:692', 'what is open is P with every eigenvalue in [δ, 1 − δ]',
    'Same error as X7-01, in the version-120 correction note (the commit message says the same and cannot be changed).',
    'Write "what is open is P with at least one eigenvalue in (δ, 1 − δ)".', src=WU)
add('medium', f'{CF}:138',
    'this is the expansion of the previous bullet, rederived here through the Schur complement of I − W (50-digit check to 4·10⁻²⁴ on 30 cases, `checks/sharp_near_projector_check.log`)',
    'The step is load-bearing in a proof labelled "proved here", but no derivation is written, here or in the previous bullet. The previous bullet says "audit X5 derived" the formula, yet X5-07 only stated it and checked it at 60 digits. So in the repository the formula rests on numerics. '
    'It is true: my own 60-digit check on 60 further cases gives 2.8·10⁻³¹ (t01_firstorder.log), and it has a short proof. '
    'With P^½ = diag(√(1 − εa), √ε√b) in N = P^½(I − W)⁻¹P^½, the block Schur complement of I − W gives R₁₁ = I + ε(W̃₁₁ − X(I − T)⁻¹Xᵀ) + O(ε²), R₁₂ = √εX(I − T)⁻¹ + O(ε^{3/2}), R₂₁ = −√ε(I − T)⁻¹Xᵀ + O(ε^{3/2}), R₂₂ = (I − T)⁻¹ + O(ε). '
    'Hence N₁₁ = I + εA₁, N₁₂ = O(ε), N₂₁ = O(ε) and N₂₂ = ε√b(I − T)⁻¹√b, up to O(ε²), with A₁ = W̃₁₁ − X(I − T)⁻¹Xᵀ − diag a. '
    'Then log det(I + N) = k log 2 + ε(½Tr A₁ + Tr[√b(I − T)⁻¹√b]) + O(ε²) and log det(I + NNᵀ) = k log 2 + εTr A₁ + O(ε²). '
    'Using sym (I − T)⁻¹ = (I + TᵀT)⁻¹, G = ε[¼Tr a + ½Tr((I + TᵀT)⁻¹diag b) + ¼Tr(X(I + TᵀT)⁻¹Xᵀ)] + O(ε²).',
    'Insert this derivation in (ii), or in the previous bullet, and change "audit X5 derived" to "audit X5 stated and checked at 60 digits (X5-07); derivation:".')
add('low', f'{CF}:137', 'audit X5 derived GM₂',
    'X5-07 gives the formula and a 60-digit check, not a derivation (see X7-05).',
    'Write "audit X5 stated, and checked at 60 digits,".')
add('low', f'{CF}:138',
    'g = G − ¼ Tr(P − P²) is analytic in ε, with a remainder uniform on that set',
    'True, but only asserted. The argument needs three lines, as follows. '
    '(1) F(ε, s) = G(P_ε, W₁₁(ε), sX̃(ε), W₂₂(ε)) is holomorphic near (0, 0) and even in s, so F(ε, s) = H(ε, s²) with H holomorphic; hence g(ε) = H(ε, ε) − t(ε) is holomorphic, with no half powers. '
    '(2) At the real base points det(I + UUᵀ), det(I + W) and det(I − U) are all ≥ 1, so continuity and compactness give a radius and a bound uniform over the parameter set. '
    '(3) Cauchy estimates then give the uniform remainder. '
    'Checked at 50 digits with complex ε (t03_analytic.log): g with +√ε equals g with −√ε exactly; trapezoid Taylor coefficients on |ε| = 0.02 give c₀ = 10⁻⁵¹ and c₁ = A′ to 5·10⁻⁴⁹; root-test radius estimates stay ≥ 0.67 across random, complex-structure, a_i = 0 / b_j = 1, near-zero-set, near-isometric and tiny-a parameters.',
    'Add the three steps above.')
add('confirmed', f'{CF}:138',
    'A′ = ¼ Tr(X(I + TᵀT)⁻¹Xᵀ) + ½ Tr([(I + TᵀT)⁻¹ − ½I] diag b) ≥ 0, with X = diag(√a)Θ₁₂ and T = Θ₂₂',
    'True, including the zero set. A′ = 0 iff X = 0 and TᵀT e_j = e_j for every j with b_j > 0, because (I + TᵀT)⁻¹ − ½I ⪰ 0 and its diagonal entry vanishes only on isometric directions. '
    'My 60-digit Richardson slopes on 60 cases agree to 2.8·10⁻³¹. The cases have k = 1 to 4 and n ≤ 8, with a_i = 0 (rows of Θ₁₂ then free), b_j = 0, repeated b, complex structures with Θ₁₂ ≠ 0, near-orthogonal and random Θ (t01_firstorder.log). '
    'The session\'s log (3.8·10⁻²⁴) reproduces.',
    'None beyond X7-05.')
add('low', f'{CF}:138',
    'a part near P = 0 on which T is orthogonal (the subspace where T is isometric is invariant under T and contains the support of b)',
    'For the pair to split along V ⊕ V⊥ (V = ker(I − TᵀT)), V must also reduce diag b and E, not only T. This holds but is not said. V ⊇ S = span{e_j : b_j > 0}, so diag b maps into S ⊆ V and vanishes on V⊥ ⊆ S⊥, and E₂ = diag √(1 − εb) is the identity on S⊥ and maps V into V. '
    'V⊥ is T-invariant because T is antisymmetric, and on V⊥ we have P = 0, so G = 0 = t there.',
    'Add: "V contains the support of b, so it also reduces diag b and E; on V⊥, P = 0".')
add('confirmed', f'{CF}:138',
    'At such a point the pair is, for every ε, a direct sum of three pairs',
    'True in full generality. 60 zero-set points were built with exact structure in 60-digit arithmetic (Gram–Schmidt bases, exact complex structures): 30 with some a_i = 0, 36 with V larger than supp b (V not a coordinate subspace), and 47 with V⊥ ≠ 0, where T is isometric on supp b but not on its whole block. '
    'P, E and W commute with the projectors onto group 1, V and V⊥, and P = 0 on V⊥, to 3.7·10⁻⁶¹ (t02_zeroset.log). '
    'One practical note: a double-precision T, isometric only to 10⁻¹⁶, creates a spurious first-order term. At ε = 10⁻¹⁴ it shifts g/ε² by up to 13%. The session\'s check at ε = 10⁻¹⁰ is affected only at the 10⁻⁶ level, so its 1.056 stands.',
    'None.')
add('confirmed', f'{CF}:138',
    'B′ = (1/16)(3‖a‖² + ‖√a Θ₁₁ √a‖² + 3‖b‖² + ‖√b T √b‖²) ≥ (3/16)(‖a‖² + ‖b‖²) ≥ 3/16',
    'True. The part near pure AB is exactly (I − ε diag a, ε√aΘ₁₁√a), the near-pure-AB form with Q = diag a. The part on V is (εQ_V, E_V T_V E_V) with T_V orthogonal, which the duality maps to (I − εQ_V, εQ_V^½T_VQ_V^½). '
    'On V, ‖Q_V‖ = ‖b‖, and ‖Q_V^½T_VQ_V^½‖ = ‖√bT√b‖ because √b kills V⊥. '
    '60-digit Richardson on the 60 general points agrees with the formula to 1.7·10⁻²⁸, and the least ratio to (3/16)(‖a‖² + ‖b‖²) is 1.0000 (equality when Θ₁₁ and √bT√b vanish, e.g. a single nonzero b_j) (t02_zeroset.log). '
    'The last step uses max(a, b) = 1.',
    'None.')
add('confirmed', f'{CF}:138',
    'By the first bullet and the duality below, the second-order coefficient there is',
    'Both pieces hold for singular Q, as the zero set needs (a_i = 0; V containing directions with b = 0). '
    'Near pure AB: the derivation expands N = P^½(I − εW₁)⁻¹P^½ with P^½ = (I − εQ)^½, analytic in ε for ε‖Q‖ < 1 whatever the rank of Q. I re-derived the N expansion and both log det expansions of the first bullet. '
    'Duality: the explicit purification uses no inverse (X5-10). '
    'Small wording point in the first bullet: "analytic in ε jointly with (Q, Θ)" is loose, since Q ↦ Q^½ is not analytic at singular Q. What holds, and suffices, is analytic in (ε, Q, W₁), or holomorphic in ε on a fixed disc, uniformly over the compact parameter set.',
    'Optional: in the first bullet, write "analytic in ε, uniformly on the compact set".')
add('confirmed', f'{CF}:138',
    'By compactness, B′ ≥ 3/32 on a neighbourhood U of the zero set of A′, and A′ ≥ a₀ > 0 off U.',
    'Valid. For each of the finitely many splits the parameter set {a ∈ [0,1]^k, b ∈ [0,1]^m, max(a, b) = 1} × ball is compact. A′ and B′ are continuous (Cauchy integrals of the uniformly holomorphic g). U = {B′ > 3/32} is open and contains the zero set, and A′ > 0 on the compact complement. '
    'Every P with spectrum within δ < ½ of {0, 1} is reached with ε = distance to the nearest projector; ε = 0 means P is a projector (see X7-14). '
    'The step is load-bearing: B′ is negative on most of the parameter set (255 of 300 random points, down to −2.51). Where B′ < 0, the least A′/|B′| in sampling was 0.25, the scale at which the two-term expansion alone would lose positivity (t04_break.log (a)).',
    'Optional: say that B′ is negative away from the zero set, so δ is set by how A′ grows off the zero set.')
add('low', f'{CF}:138',
    'write P = diag(I − εa, εb) with a, b ≥ 0 and max(a, b) = 1, so that (a, b, Θ) ranges over a compact set',
    'Two trivial cases are not stated. (1) δ < ½, so that "within δ of 0 or 1" splits the eigenvalues unambiguously. (2) ε = 0, where P is a projector and the normalization max(a, b) = 1 is impossible; there t = 0 and G ≥ 0 by Theorem G.',
    'Add "(δ < ½; if P is a projector, t = 0 ≤ G by Theorem G)".')
add('low', f'{CF}:138',
    'A′ = 0 exactly when X = 0 and T is isometric on the support of b.',
    'Credit. This characterization, and the tightness "on direct sums of the two regimes" that step (iii) makes exact, are from audit X5 (X5-07). The previous bullet cites X5-07, but (ii) does not. '
    'The commit message credits the expansion only as "rederived through a Schur complement", with no mention of X5; WRITE-UP v120 does credit X5. '
    'The new contributions, the exact three-part splitting, B′ on the zero set via the duality, and the compactness assembly, are correctly presented as new.',
    'Add "(X5-07)" after this sentence.')
add('confirmed', f'{CF}:138',
    'In each dimension there is δ > 0 such that GM₂ ≥ ¼ Tr(P − P²) for every admissible pair whose P has all its eigenvalues within δ of 0 or 1, whatever W is.',
    'Holds. The proof is correct, with the written gaps of X7-05, X7-07, X7-09 and X7-14. Attempts to break it at 50 digits found nothing (t04_break.log): '
    '(b) 480 evaluations near general zero-set points (perturbations 10⁻² to 10⁻⁸, ε = 10⁻⁴, 10⁻⁸, 10⁻¹²): g < 0 never; least g/(ε²(‖a‖² + ‖b‖²)) = 0.18749, the 3/16 floor; least G/t → 1⁺. '
    '(c) Minimizing ψ = g/(ε²(‖a‖² + ‖b‖²)) at ε = 10⁻³ over eight splits (n ≤ 6): least 0.187396 = 3/16 − O(ε). At the minimizers, 50-digit ψ at ε = 10⁻⁶ and 10⁻⁹ returns to 3/16 or grows like A′/ε.',
    'None.')

out = '../X7.jsonl'
with open(out, 'w', encoding='utf-8') as fh:
    for f in F: fh.write(json.dumps(f, ensure_ascii=False) + '\n')
from collections import Counter
print(len(F), 'findings:', dict(Counter(f['severity'] for f in F)))
# the two other places with the X7-01 misstatement (quoted for the record)
assert 'so only P with eigenvalues in [δ, 1 − δ] is open' in ST
assert 'what is open is P with every eigenvalue in [δ, 1 − δ]' in WU
