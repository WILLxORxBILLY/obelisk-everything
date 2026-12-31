# X11 · Certified windows and input noise

Let $c=|\tau|/\sqrt N$, $t=N\log(c/c_*)$ and $S_N(c)=\|F\|_2^2$ for the normalized background [04 X4](../04/Spectrum.md). Degree $j$ contributes
$$w_j^2=\left(\frac{(N)_j}{(2N)_j}\right)^2\frac{(Nc^2)^j}{j!}\left(\frac{q_j}{N^j}\right)^2,\qquad
q_{j+1}=2j q_j+j(N-j+1)q_{j-1},\quad(q_0,q_1)=(1,0).$$
Low means $10j<3N$. At $c=c_*$ define $E=1/\sqrt{S_N}$ and $L_N$ as the square root of the low fraction. Let $t_{1/2}$ be the tilt with equal high and low masses. It exists uniquely because the logarithmic derivative of their ratio is twice the difference of their conditional mean degree fractions, strictly positive, and the endpoint limits are zero and infinity.

## Directed enclosures

[Machine-readable certificates](window.json) contain all endpoints for nine sizes and six tilts each. The following intervals were widened outwards.

| $N$ | $E$ | $L_N$ | $t_{1/2}$ |
|---:|---:|---:|---:|
| 64 | [0.6904268, 0.6904269] | [0.8993050, 0.8993051] | [2.0390671, 2.0390672] |
| 256 | [0.6808376, 0.6808377] | [0.8616469, 0.8616470] | [1.6118080, 1.6118081] |
| 1024 | [0.7004230, 0.7004231] | [0.8158415, 0.8158416] | [0.9758785, 0.9758786] |
| 4096 | [0.7039450, 0.7039451] | [0.8055582, 0.8055583] | [0.8468738, 0.8468739] |
| 16384 | [0.7047386, 0.7047387] | [0.8057135, 0.8057136] | [0.8462455, 0.8462456] |

The equal-mass point has limit approximately $0.84622948$ in $t$, distinct from the rate tie at zero. For example at $t=1$, high mass exceeds half at 1024, but is below half at 512. No monotonicity in $N$ is assumed.

[certify.py](certify.py) brackets $s=\sqrt{u_*}$ by testing
$$ s-s^2/2+\log\frac{(2-s^2)^2}{4(1-s^2)(1+s)}=0 $$
on the decreasing branch of the saddle function $g(s)$ of X4. This equation is the rate after substituting $c=1/g(s)$. It is increasing there. In particular
$$1.60430109031649558404007587\le c_*\le1.60430109031649558404007588.$$
The endpoint decimals have 29 fractional digits, so polynomial intermediates through cubic degree are exact at precision 90. The fourth power in the numerator is rounded directionally. Logs, exponentials and square roots are widened by one adjacent decimal on the appropriate side of a correctly rounded value. All energy operations are positive using directed 48-digit arithmetic on the scaled recurrence $q_j/N^j$. Evaluate the two polynomials by Horner at $\exp(2t/N)$ with directed integer powering. Binary floating point only proposes candidate crossings. Separate upper and lower evaluations prove the signs at both ends. These are arithmetic certificates conditional on the decimal implementation, independent of asymptotic error estimates. The [replay](checks.py) also uses exact fractions for small sizes.

## Two different precision scales

An error $\Delta$ in log amplitude moves $t$ by $N\Delta$ exactly. To resolve a fixed window increment $\epsilon$ requires relative amplitude resolution of order $\epsilon/N$, i.e. $\log_2(N/\epsilon)+O(1)$ significant bits. Conversely degree masses change by factors between $e^{-2N|\Delta|}$ and $e^{2N|\Delta|}$. This prices amplitude calibration independently of reading the entries.

Suppose the observer gets $Y=(X+\sigma G)/\sqrt{1+\sigma^2}$ with $G$ an independent copy, or just $PYP$. Set $\rho=(1+\sigma^2)^{-1/2}$. Conditioning the holomorphic target gives exactly $F$ evaluated at $\rho PYP$ with the original amplitude. Indeed the residual is independent circular Gaussian, so every positive holomorphic moment vanishes. The best cosine of **all** square-integrable functions of this noisy record is therefore
$$\sqrt{S_N(c\rho)/S_N(c)}.$$
In the critical window with $N\sigma^2\to v$ finite, the squared optimum tends to
$$\frac{L+B e^{2u_*t-u_* v}}{L+B e^{2u_*t}},$$
by the [04 limit](../04/Spectrum.md), with $L=1.30634950\ldots$ and $B=0.70563872\ldots$. For $\sigma\to0$ but $N\sigma^2\to\infty$, only the low part survives in the numerator. For fixed $c>c_*$, the squared optimum tends to $e^{-u_c v}$ for bounded limiting $v$, by concentration of $j/N$ at the larger stationary point $u_c$ and the exact tilt $\rho^{2j}$. It vanishes if $N\sigma^2\to\infty$, by separating degrees above $u_c N/2$. Thus the RMS noise scale per Gaussian entry is $N^{-1/2}$, or roughly half $\log_2 N$ bits on a unit scale **in this noise model**. It is not a worst-case quantizer theorem. A deterministic evaluation bound appears in [X10](Wilson.md). No finite window number here certifies Xu's unknown size cutoff.
