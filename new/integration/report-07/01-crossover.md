# 01 · A double logarithm governs the quantum transition

## Theorem 1

Use precisely the [ten-vertex presentation](../report-05/05-critical.md) with a single initial preparation and one permutation or unitary for each independent letter. Every persistent coordinate counts. The upper commands set $u,v$ from either upper vertex. Start at $u$. Exit $x$ sends these to $(0,L,0),(0,R,0)$. Below the exit, $c_j$ sets position $j$. Gate $g_{hj}$ requires position zero on the left or one on the right, replaces the bank by $h$ and sets position $j$. The side never changes. Only bank zero on the left and bank one on the right are asked for a terminal response, respectively the pure states $|0\rangle,|+\rangle$. No outcome is released in transit. No side, command history, time or receipt is supplied to the decoder. Missing actions and stops are promises. The worst-case trace distance of the actual response at each required stop is at most $\varepsilon$.

Write $D$ for minimum quantum dimension and use **natural logs** throughout 01–03. For $0<\varepsilon\le\varepsilon_*<1/\sqrt8$ set
$$
 L=\ln(1/\varepsilon),\quad r=\ln L,\quad X=T/r,\quad
 M=r\,\frac{\ln X}{\ln\ln X}
$$
where the expression for $M$ is used only as $X\to\infty$.

1. **Transition to exponential dimension.** Along arbitrary schedules $\ln D=o(T)$ iff $r=o(T)$, and $\ln D=\Theta(T)$ iff $r=\Omega(T)$. In particular $\varepsilon=\exp(-\exp(o(T)))$ permits sublinear memory bits. If $L\ge 16(\ln 2)2^T+(T+1)\ln9$, the sharp dimension is $\Theta((4/3)^T)$ by [Report 06 §03](../report-06/03-precision.md). Zero tolerance has this same order. A single point suffices at and above $1/\sqrt8$.
2. **Interior asymptotic with constant one.** If $\ln T\ll r\ll T$, then
$$
 (1-o(1)) M\ \le\ \ln D\ \le\ (1+o(1)) M+O(\sqrt{T\ln T}).
$$
In particular $\ln D\sim M$ whenever $M\gg\sqrt{T\ln T}$. For $r=T^\beta$, $1/2\le\beta<1$, the equivalent is $(1-\beta)T^\beta\ln T/\ln\ln T$.
3. **Every precision power.** For $r=O(\ln T)$ the upper bound is $O(\sqrt{T\ln T})$. Throughout the interior, $\ln D=\Omega_{\varepsilon_*}(\sqrt T)$ by [Report 05 §07](../report-05/07-stretched.md). In particular if $\ln(1+r)/\ln T\to b\in[0,1]$, the limiting power $\ln(\ln D)/\ln T$ is exactly $\max(1/2,b)$. For faster growth it is 1. These statements include exponentially small errors and the previous $T\log T$ scale for $L$, at which the new upper bound still has power $1/2$.

The [construction](02-routing.md) uses an internal pair of signals whose separation changes with the route. The [converse](03-volume.md) uses the spectrum of a sum of *future terminal tests*. Neither requires the pending-probe or bank-string tests of [Report 06 §07](../report-06/07-logdet.md). In particular its conditional leading costs cannot be extended to the specified experiment. At $L$ proportional to $T\ln T$ this gives a direct contradiction to a would-be linear lower bound. Mixed classical memory still has $\log_2 D_C=\Theta(\min(T,\sqrt{TL}))$ by [Report 06 §01](../report-06/01-interpolation.md). The definite classical cost remains $\Theta((4/3)^T)$ points below the midpoint.

**Limits of the classification.** For fixed $r/T>0$ below $\ln2$ the converse proves a positive rate but does not determine its value or the earliest attainment of the exact base. At $r/T=\ln2+o(1)$ even from below, apply the precision test with $H=T-o(T)$ to obtain rate $\ln(4/3)$, with no claim of constant-factor dimension there. In the lower precision regime a logarithmic factor can remain between the bounds. In particular the exact power result is weaker than an equivalent there.

**Joining the ranges.** For $r$ comparable to or greater than $T$, use the principal-angle test of Report 06 with $H=\min(T,\lfloor(r-5)/\ln2\rfloor)$ for large $T$. For a bounded ratio $r/\ln T$ use 02 with the small-precision parameter choice. Between these use 02 and 03. The conclusions for irregular schedules follow by subsequences, taking further limits of $r/T$ and $r/\ln T$ in the extended half-line if necessary. Logs in bits are obtained by dividing $\ln D$ by $\ln2$.
