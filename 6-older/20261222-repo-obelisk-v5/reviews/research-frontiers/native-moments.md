# A depth-moment test for the native volumetric profile

2026-12-04 · Exact calculation for the v3 two-pyramid profile, with independent numerical integration.

**A calibrated detector of positive bulk density separates the stated native profile from two atomic setpoint peaks.** With setpoint depths $s_1=3/8$ and $s_2=5/8$, the native model gives

$$
Q=\mathbb E[(D-s_1)^2(D-s_2)^2]
=\frac{7481}{19095552}\approx 0.0003917666271181896.
$$

Every positive measure supported on those two depths gives $Q=0$, regardless of weights and radial or angular spread at the two depths. This is a prospective sensor for a specified source profile. The v5 return measurements test a different experiment. [v3 native amplitude, §§1–2](https://github.com/WILLxORxBILLY/obelisk-v3/blob/60077f138e0fb75b26fc4d6f2fd8c9fb764306e5/theory/dynamics/native-cell-profiles.md) · [v5 whole-band read](../../arena/write_reset/emittance.md)

## Exact calculation

For the unit 45° cone use depth $D=1-h$ and cylindrical radius $r$, with $0\le r\le D\le1$. Set $d=s_2-s_1=1/4$. The two equal-height native amplitude lobes are

$$
\Lambda_s(r,D)=\left(1-\frac{|r-s|+|D-s|}{d}\right)_+,\qquad
\phi(r,D,\theta)=\frac{(\Lambda_{s_1}+\Lambda_{s_2})\alpha(\theta)}{\|\cdot\|}.
$$

Here $\alpha$ is the same nonzero angular factor on both lobes and $\phi$ is normalized in volume $r\,dr\,dD\,d\theta$. Each lobe stays away from the axis since $s_1>d$, and the union lies in $1/4\le D\le7/8$. The lobes touch only where their amplitudes vanish. Thus $|\phi|^2$ is the sum of the squared lobes times a common squared angular factor. The angular integral cancels from the normalized depth moments.

For a lobe at $s$, set $u=(D+r-2s)/d$, $v=(D-r)/d$, and $a=d/2$. Then $D=s+a(u+v)$, $r=s+a(u-v)$ and the absolute Jacobian is $d^2/2$. On the lobe, $v\ge0$ and $|r-s|+|D-s|=d\max(|u|,v)$. The layer-cake identity $(1-w)^2=\int_w^1 2(1-t)\,dt$ gives

$$
I_{ij}=\int_{-1}^1\int_0^1u^iv^j(1-\max(|u|,v))^2\,dv\,du
=\begin{cases}
0,&i\text{ odd},\\
4/[(i+1)(j+1)(i+j+3)(i+j+4)],&i\text{ even}.
\end{cases}
$$

To obtain the raw $k$-th depth moment, expand $rD^k$ in $u,v$ and apply $I_{ij}$ to each monomial times $d^2/2$. Sum both lobes and divide by the raw mass $37/3840$, per unit integrated angular weight.

| $k$ | Normalized moment $\mu_k=\mathbb E[D^k]$ |
|---:|---:|
| 0 | $1$ |
| 1 | $85/148$ |
| 2 | $2875/8288$ |
| 3 | $14447/66304$ |
| 4 | $2691803/19095552$ |

The quartic is $(D^2-D+15/64)^2$. Applying its coefficients to the five moments gives the stated $Q$. The independently partitioned numerical integral in the original $r,D$ coordinates agrees to $5.5\times10^{-20}$ for $Q$ and $2.2\times10^{-19}$ for the largest raw moment discrepancy. These are numerical agreement figures, with the fractions supplied by the exact calculation.

There is a second exclusion that does not require the depths to be known. The moment matrix $M_{ij}=\mu_{i+j}$ for $0\le i,j\le2$ is positive definite. Its leading two-by-two minor is $5225/306656$ and its determinant is $131626609/40990359158784$. Any measure supported on at most two depths gives rank at most two because $M$ is a positive weighted sum of vectors $(1,D,D^2)$ times their transposes. This rejects every one- or two-atom **depth** marginal with the same measured moments. It does not identify the volumetric profile among general positive measures with those moments. Curto–Fialkow study the more general existence and minimal support of finitely atomic representing measures via positive moment matrices and flat extensions. The known-support witness here needs only positivity of the measure and the zero set of the quartic. [Curto–Fialkow, *Flat Extensions of Positive Moment Matrices*](https://doi.org/10.1090/memo/0648)

## Instrument, rivals and precision

- A direct bulk density read weighted by $D^k$ for $k=0,\ldots,4$ gives the five raw moments with a common gain. Divide by the $k=0$ reading. A single known positive quartic mask suffices when the total mass and gain are calibrated. Masking a launched wave and then squaring a propagated return generally yields a different quadratic form. Signed amplitudes permit cancellation and invalidate the nonnegative-measure argument.
- If at least $\beta$ of the mass lies at distance at least $\varepsilon$ from **both** depths, then $Q\ge\beta\varepsilon^4$. If all mass lies within $\varepsilon$ of one depth or the other, then $Q\le\varepsilon^2(d+\varepsilon)^2$. At $\varepsilon=1/32$ the latter bound is $81/1048576\approx7.725\times10^{-5}$, still below this native profile. For the linear combination of five normalized moments, an error bound $\xi$ on each entry gives $|\widehat Q-Q|\le (20449/4096)\xi$ before accounting for uncertainty in the setpoint depths. Fix gains, depth coordinates, spatial point-spread and error budget with independent peak and volume standards before the challenge. A diffuse response is evidence of mass away from the two **depths**. Even positive $Q$ alone cannot distinguish finite thickening, an additional depth atom, and other diffuse alternatives.
- A cone-angle change with the v3 corresponding radial profile $\psi^{(k)}(r,D)=\psi^{(1)}(r/k,D)$ multiplies the unnormalized depth moments by $k^2$. Normalization cancels it. The v3 volume-preserving cylinder map $(r,D,\theta)\mapsto(Rr/D,D^3/(3R^2),\theta)$ preserves the entire depth law when both the density and the **observable** $D=(3R^2z)^{1/3}$ are transported. Reading Euclidean cylinder height $z$ measures a different variable. A flat model with the same calibrated depth marginal also ties. These are direct rival controls for a source-depth observation. They give no geometry identification from this moment. [v3 profile transplant N1–N2](https://github.com/WILLxORxBILLY/obelisk-v3/blob/60077f138e0fb75b26fc4d6f2fd8c9fb764306e5/theory/dynamics/native-cell-profiles.md)
- The eight write/reset hosts lack a common bulk probability measure and direct volumetric observation map. The endpoint walk reads a returned amplitude after transport and erasure, while the whole-band fit treats the source as additive restrictions of a surface amplitude. Testing these eight hosts with the quartic would require assigning each host a matched volume observation operator and validating that it returns integrals of positive density. The existing six powers and held-out coherent comparison cannot be substituted for those measurements. [Walk](../../arena/write_reset/README.md) · [Band assumptions](../../arena/write_reset/emittance.md)

## Reproduce

Run with Python 3 and SciPy. The exact calculation uses only the standard library. The independent integration evaluates the squared pyramid directly in $r,D$ and splits at the absolute-value and clipping boundaries.

```python
from fractions import Fraction as F
from math import comb

from scipy.integrate import quad

sites = F(3, 8), F(5, 8)
d = sites[1] - sites[0]
a = d / 2

def taper(i, j):
    if i % 2:
        return F(0)
    return F(4, (i + 1) * (j + 1) * (i + j + 3) * (i + j + 4))

def raw_moment(s, order):
    result = F(0)
    for i in range(order + 1):
        for j in range(order - i + 1):
            coefficient = (comb(order, i) * comb(order - i, j)
                           * s**(order - i - j) * a**(i + j))
            result += coefficient * (s * taper(i, j) + a * taper(i + 1, j)
                                     - a * taper(i, j + 1))
    return result * d**2 / 2

def direct_quadrature(s, test):
    departure = float(d)

    def at_depth(depth):
        width = departure - abs(depth - s)
        low, high = s - width, min(s + width, depth)
        if high <= low:
            return 0.0

        def density(radius):
            return radius * (1 - (abs(radius - s) + abs(depth - s)) / departure)**2

        breaks = [s] if low < s < high else None
        integral = quad(density, low, high, points=breaks, epsabs=1e-14)[0]
        return integral * test(depth)

    return quad(at_depth, s - departure / 2, s + departure,
                points=[s, s + departure / 2], epsabs=1e-14)[0]

raw = [sum(raw_moment(s, k) for s in sites) for k in range(5)]
mu = [value / raw[0] for value in raw]
quartic = F(225, 4096), F(-15, 32), F(47, 32), F(-2), F(1)
witness = sum(value * weight for value, weight in zip(mu, quartic))
m0, m1, m2, m3, m4 = mu
minor = m0 * m2 - m1**2
det = m0 * (m2*m4 - m3**2) - m1 * (m1*m4 - m2*m3) + m2 * (m1*m3 - m2**2)
assert witness == F(7481, 19095552)
assert minor == F(5225, 306656)
assert det == F(131626609, 40990359158784)
direct = [sum(direct_quadrature(float(s), lambda depth: depth**k)
              for s in sites) for k in range(5)]
s1, s2 = map(float, sites)
q_direct = sum(direct_quadrature(float(s), lambda depth: (depth-s1)**2 * (depth-s2)**2)
               for s in sites) / direct[0]
assert max(abs(float(x)-y) for x, y in zip(raw, direct)) < 1e-14
assert abs(float(witness) - q_direct) < 1e-14
print(mu, witness, q_direct, det)
```
