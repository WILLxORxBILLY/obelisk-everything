# Certifying thermal weights across the entire spectrum

Throughout, $P(t)=\sum_x e^{t(x-1)}$ counts every eigenvalue of $H=K/\|K\|$ with its multiplicity. The log is the pressure. All tables are rounded for display. The decision thresholds use rational arithmetic. See [the enclosure script](certify_heat.py), [the power computation](heat5.py) and [the receipt](thermo.txt).

## Flat five-direction signing

The [inherited proof](../../Certificates.md) encloses the true norm of the raw integer matrix $K$ in $[27.055693866964,27.055693866968]$. Coordinate permutations and translations give 151 orbits on the 65,536 basis strings. The 67 disjoint positive quotient intervals of radius $2\cdot10^{-12}$ come from exact weighted residuals. The 151 by 151 integer quotient has rank 134 by exact elimination. Global parity supplies the 67 negative partners, leaving 17 zeros. This now exhausts the invariant sector. Optimality of this signing over all five-direction signings is unknown.

### Whole-space trace

Start with $Y_0=I$, multiply by $K/27$ and round every entry to the nearest multiple of $1/S$, $S=2^{54}$. The only rounding operation is integer division after adding 13 to the numerator. At each step the maximum integer entry times the absolute row-sum bound 80 plus 27 is checked below $2^{62}$. Propagating one column per orbit suffices because the action and rounding commute with the symmetries. Parity alternates and the odd traces vanish. The [trace integers](traces.json) are $S\operatorname{Tr}Y_j$ for $0\le j\le320$.

Write $D=65536$, $\lambda=\|K\|$, $Y'_j=(27/\lambda)^jY_j$. The error in $Y'_{j+1}=HY'_j+R_{j+1}$ is at most $D/(2S)$ in Frobenius norm, or $128/S$ per column in Euclidean norm. Since $H$ is contractive, trace error is at most $128jD/S$. Sharpen this by expanding the recurrence and bounding each $|\operatorname{Tr}(H^mR)|$ by $\sqrt{\operatorname{Tr} H^{2m}}D/(2S)$. Up through $m=160$ use the crude estimate rounded upward after square root. Thereafter reuse the last bound by monotonicity. The resulting uniform trace error is less than $2.644\cdot10^{-9}$.

For $0\le t\le180$ sum $e^{-t}t^j/j!$ times the enclosed traces. The omitted tail is at most
$$
 D e^{-t}\frac{t^{321}}{321!}(1-t/321)^{-1}.
$$
For the sum with an extra factor $j$, multiply the displayed bound by 642, by summing the differentiated geometric majorant. The in-range error in this weighted sum is at most $t$ times the uniform trace error. Dividing by $P$ and subtracting from $t$ gives $t(1-\langle H\rangle)$ in the Gibbs state. Every exponential $e^{-x}$ in the certificate uses alternating Taylor bounds of degrees 31 and 30 at $x/512\le1$, then nine outward-rounded squarings on a $2^{-1024}$ grid. Log endpoints are tested by exponentiating.

At $t=160$, $2.37297934<P<2.37297936$, $0.86414626<\ln P<0.86414629$ and $0.256119<t(1-\langle H\rangle)<0.256122$. The last two quantities sum to the Gibbs entropy. The [earlier power bound](../../Certificates.md) gives $0.0014<\ln P-\ln\operatorname{Tr} H_+^{160}<0.0015$.

| Component | Gibbs mass in percent |
|---|---:|
| 1 | 42.141117 |
| 2 | 42.117572 |
| 3 | 10.747392 |
| 4 | 4.958460 |
| 5 | 0.027637 |
| All 65,385 dimensions outside the quotient | 0.007819 |

Rows 1–5 are individual levels. The rest of the quotient is included in the computation.

### Resolving the first level outside the invariant sector

Subtract the entire quotient at $t=100,120,140,160,180$. The [five enclosures](residual.json) give sums of $y^j$ for $j=5,\ldots,9$, where $y=e^{20(x-1)}$ on the complement. Using outward bounds for each signed coefficient gives
$$
 \sum y^5(y-.15)^2(y-.232)^2
 < e^{-6.3}(e^{-1.26}-.15)^2(e^{-1.26}-.232)^2.
$$
A single $x\ge.937$ would contribute at least the right side by monotonicity there. Conversely,
$$
 \frac{\sum y^7(y-.16)^2}{\sum y^6(y-.16)^2}>e^{-1.4}.
$$
The numerator is strictly positive so the denominator is too. This weighted average forces some $x>.930$. Quotient levels five and six are respectively above .937 and below .930. Thus the **sixth full-space eigenvalue** lies strictly between .930 and .937 in the complementary sector. No simplicity assumption on that level is needed.

## All three-direction signings

[thermal3.py](thermal3.py) uses the 32 gauge representatives, groups exact characteristic polynomials and isolates real roots to width $10^{-16}$ with multiplicities. The six classes have disjoint $P(24)$ intervals. In the record model a query returns $\#\{x\ge\theta\}$ for one fixed normalized cutoff. The queries are nonadaptive. [Readings](windows.txt)

* For $\theta\in[.75,1]$ three suffice at $.77,.89,.95$. Classes 5 and 10 require a cutoff at most .791 in this range. Classes 0 and 1 require one strictly above the second level of 0 through the second level of 1. Classes 1 and 6 require one strictly above the second level of 1 through the second level of 6. These intervals are disjoint. In all three comparisons the relevant lower levels cannot affect the conclusion, as recorded in the isolated roots.
* For $0<\theta\le1$, two suffice at $.51,.60$. To rule out one, divide the domain into 1,000 half-open intervals $(a,b]$. For each class bound its possible counts below by the count certainly at least $b$ and above by the count possibly above $a$. Include the known top at 1, and remove splits of equal roots. No product of the six resulting sets contains a tuple with six distinct entries.

Obelisk [local](window-native/resolve.out.json) and [core](window-native/counts-replay.out.json) return minimum three among the three supplied probes on all representatives. The continuum lower bounds are separate. The two quantum engines also reproduce the rank fractions on $I/16$ for spectral-coordinate projections. These are exact expectation records. They presume a calibrated spectral basis for the operator being tested and do not give a single-shot measurement protocol for an unknown signing.
