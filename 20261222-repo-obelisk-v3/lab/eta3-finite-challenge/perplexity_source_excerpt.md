Using the rational square identity $H(1 - k) = s^2$ with $m = 14$, $d = \frac{1}{m^2} = \frac{1}{196}$, and $w = \frac{12251}{2000}$:

- **Spectral parameters:**

$$
k = 1 - \\frac{1}{196} = \\frac{195}{196} \\approx 0.9948979592, \\qquad
y = \\frac{w - (1 - d)/w}{2(2 - d)} = \\frac{7159263049}{4790141000} \\approx 1.4945829463.
$$
- **Pythagorean weak-eigenvalue split:** Set $s = \frac{w + (1 - d)/w}{2m}$, $s_p = \frac{153}{185} s$, and $s_q = \frac{104}{185} s$, so $s_p^2 + s_q^2 = s^2 = H(1 - k)$ identically. This gives exact rational weak eigenvalues

$$
p = -\\frac{s_p^2}{H} \\approx -0.0034896618, \\qquad q = -\\frac{s_q^2}{H} \\approx -0.0016123791, \\qquad p + q = k - 1.
$$
- **Rational coupling vectors $b_p, b_q$:** With rational slope $\alpha = -\frac{129}{100}$, take purely real $b_p = (a_1, a_2)^T$ and purely imaginary $b_q = i(c_1, c_2)^T$ via the exact rational hyperbola parameterization:

$$
a_1 = \\frac{2 s_p \\alpha}{H - \\alpha^2}, \\quad a_2 = s_p \\frac{H + \\alpha^2}{H - \\alpha^2} + (1 + k) y a_1, \\qquad
c_1 = \\frac{2 s_q \\alpha}{H - \\alpha^2}, \\quad c_2 = s_q \\frac{H + \\alpha^2}{H - \\alpha^2} + (1 + k) y c_1.
$$


## Exact Rational Verification of Relaxation Feasibility

All checks below were verified in exact Python `fractions.Fraction` arithmetic with zero floating-point rounding:


| Constraint | Exact Rational Status | Decimal Value |
| :-- | :-- | :-- |
| Vanishing $3\times 3$ principal determinants | $p = b_p^\dagger A^{-1} b_p$ and $q = b_q^\dagger A^{-1} b_q$ | Exact identities |
| Tracelessness | $p + q = k - 1$ | Exact identity |
| Matrix budget $K_p + K_q \prec (\frac{9}{4} - y^2) I_2$ | Trace $> 0$ and $\det > 0$ for $(\frac{9}{4} - y^2) I_2 - C C^\dagger$ | Strictly feasible |
| Weak-to-weak coupling \( | g_{34} | < \frac{3}{2}\) |
| Full-pair objective $R > 10.001174053854021$ | $R - \frac{10001174053854021}{10^{15}} > 0$ | $10.001210657611$ (excess $+3.660 \times 10^{-5}$) |

## Exact Rational Equal-Modulus Dual Witness

Let $x, w \in (\mathbb{Q} + i\mathbb{Q})^4$ be the equal-modulus vectors with component moduli $r = (\frac{4}{25}, \frac{24}{25}, \frac{1}{4}, \frac{3}{100})$:

$$
x = \\begin{pmatrix} \\frac{4}{25} \\[3pt] -\\frac{42149784}{44406025} - \\frac{255168}{1776241},i \\[3pt] \\frac{9951}{40196} + \\frac{350}{10049},i \\[3pt] -\\frac{9}{925} + \\frac{21}{740},i \\end{pmatrix}, \\qquad
w = \\begin{pmatrix} \\frac{4}{25} \\[3pt] -\\frac{42149784}{44406025} + \\frac{255168}{1776241},i \\[3pt] \\frac{9951}{40196} - \\frac{350}{10049},i \\[3pt] \\frac{903}{94900} + \\frac{27}{949},i \\end{pmatrix}.
$$

Because $|x_j|^2 = |w_j|^2$ holds identically for $j = 1, 2, 3, 4$, the Hermitian matrix $Z = \frac{x x^\dagger - w w^\dagger}{2\sqrt{\|x\|^4 - |x^\dagger w|^2}}$ satisfies $\mathrm{diag}(Z) = 0$ and $\|Z\|_1 = 1$. In exact rational arithmetic (clearing the square root):

$$
\\Delta := x^\\dagger M x - w^\\dagger M w > 0 \\qquad \\text{and} \\qquad \\Delta^2 > 9\\bigl(|x|^4 - |x^\\dagger w|^2\\bigr),
$$

which certifies

$$
\\min\_{d \\in \\mathbb{R}^4} |M + \\mathrm{diag}(d)|\_{\\mathrm{op}} \\ge \\frac{\\Delta}{2\\sqrt{|x|^4 - |x^\\dagger w|^2}} \\approx 1.512020413 > \\frac{3}{2}
