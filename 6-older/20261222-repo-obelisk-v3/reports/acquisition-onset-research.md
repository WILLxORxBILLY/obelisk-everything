# How the two acquisition overheads start to rise above the threshold

> [!NOTE]
> Closed: The unrestricted dimension-free onset coefficients are settled in [`theory/acquisition/sharp-unrestricted-onset.md`](../theory/acquisition/sharp-unrestricted-onset.md) and adopted in `canon/measurement.md` §4.3 as $\delta^2/384$ (contrast) and $\delta^2/784$ (full-pair).

Research handoff, 2026-11-23. All statements concern zero coupling. Write `δ = η² − 8`, `s = 1 + η²`. Limits below approach the threshold from above. The diameter is that of `G`. The engine's three-mode family takes levels of `H = 2G` at `k₀ = 1`.

## Where Letta's argument now stands

Letta's determinant test is correct in ambient dimension three. With `y = Tr X²`, `a = 1/√s`, and `b = y/(2a)`, the resolvent gives `2b² ≥ y`. A root outside `[−b,b]` puts the other two strictly inside. Testing the traceless characteristic cubic at both endpoints therefore gives exactly `|det X| ≤ y²(y−2a²)/(8a³)`. For fixed diagonal and off-diagonal magnitudes of `T`, its zero determinant fixes the real part of the three-edge product. Conjugation realizes the two possible signs of the imaginary part. These reductions concern three coordinates.

The checked-out [three-mode proof](../theory/acquisition/three-mode-threshold.md) already covers arbitrary complex ports in that dimension. The working tree also contains a [dimension-free cubic trace proof](../theory/acquisition/small-gap-ratio.md). Its integer checker passes the trace-word identity and positive-definiteness tests. Both worst-case ratios equal `s` through `η = 2√2`. The [midpoint witness](../theory/acquisition/three-level-witness.md) concerns the stronger eigenvalue floor, with arbitrary multiplicities at the three specified levels. Its standalone integer checker certified 520 coefficient polynomials on six charts each in this pass. A concurrent [general floor proof](../theory/acquisition/negative-eigenvalue-floor.md) now covers every finite dimension through the threshold. Its pure-input eigenvalue budget gives the additional result below. Letta's wording correction is already present in the working tree.

## Three-mode result of this pass

Let `S₃,q(η)` and `S₃,pair(η)` be the suprema over Hermitian `G` of diameter at most `η` and all orthonormal complex ports in ambient dimension three. Then

```
S₃,q(η)    = s + δ²/384 + o(δ²),
S₃,pair(η) = s + δ²/784 + o(δ²).
```

The parameter matters. These coefficients multiply `(η²−8)²`. The full-pair readout keeps the total as well as the contrast and has the smaller excess. The two suprema are optimized separately. The argument below is a hand derivation with exact symbolic checks on the local coefficients. Arbitrary-dimension upper bounds with these coefficients remain open in this pass.

### Upper bound for all three-mode symbols

Use the response eigenbasis and notation of the [three-mode proof, §§1–3](../theory/acquisition/three-mode-threshold.md). In particular take `D = ±X/m = diag(1,−r,r−1)`, where `m = ‖X‖op` and `0 ≤ r ≤ 1/2`. Put `p=r(1−r)`, `l=1−p`, `a=1+r`, `b=2−r`, `c=1−2r`, `B=(1−r)b²`. Center `G`, write `h=η/2`, `Δ=h²−2=δ/4`, `v=|G₁₃|²`, and `w=h²−v`. In the gauge `G₁₃=i√v`, put `x=|G₁₂|`, `z=|G₂₃|`, `k=Re(G₁₂G₂₃)`. The same comparison gives

```
K = [[x²,k],[k,z²]],     0 ≤ K ≤ wI,
M = [[ra²,abc√v],[abc√v,2c²]],
l²(Rq−s) = Tr(MK) − Bw − p² − h²r²(4r²−7r+7).                 (A)
```

Identity (A) uses only algebra and holds on either side of the threshold. If `v ≤ 2`, the original comparison of the sum of the positive eigenvalues of `M` with `B` still applies. Thus positive excess forces `2 < v ≤ 2+Δ` and `0 ≤ w < Δ`. Replacing `v` by 2 in `M` costs `O(Δ)` in operator norm uniformly for `0 ≤ r ≤ 1/2`, hence `O(Δ²)` in (A). The last two terms then force `r=O(Δ)` for every positive-excess symbol.

At `r=0,v=2`, the eigenvalues of `M₀` are 4 and −2. Its positive spectral projector is

```
J = [[1,√2],[√2,2]]/3.
```

For any sequence with positive excess, (A), `B=4+O(Δ)`, and `M=M₀+O(Δ)` give

```
0 ≤ 4 Tr[J(wI−K)] + 2 Tr[(I−J)K] = 4w−Tr(M₀K) ≤ O(Δ²).
```

The two diagonal errors in this eigenbasis are `O(Δ²)`. Positivity bounds the off-diagonal by `O(Δ^{3/2})`, since `‖K‖ ≤ Δ`. Hence `K=wJ+o(Δ)`, including when `w/Δ → 0`. Substitution in the exact zero-determinant constraint

```
0 = p + (1−r)a²x² + rb²v − c²z² − 2abc√v k
```

gives `0=9r−3w+o(Δ)`. In particular `r=w/3+o(Δ)`.

Write `λ₊` for the larger eigenvalue of `M`. It is simple here. Differentiating the two-by-two characteristic polynomial at `(r,v)=(0,2)` gives `∂r(λ₊−B)=−1` and `∂v(λ₊−B)=2/3`. The smaller eigenvalue stays negative, so `Tr(MK) ≤ λ₊ w`. Since `p²+h²r²(4r²−7r+7)=15r²+o(Δ²)`, equation (A) yields

```
Rq−s ≤ (2/3)Δw − (8/3)w² + o(Δ²) ≤ Δ²/24 + o(Δ²).
```

For the full pair let `P=T²`, `Y=Tr X²=2m²l`, `C=Tr(PX)`, and `U=D+i[G,D]`. Since `U=±T/m`, `|C|/Y=(m/2l)|Tr(U²D)|`. Expansion in the same diagonal basis and substitution of the determinant identity give

```
Tr(U²D) = 3p + (1−r)a²x² + rb²v − c²z²
         = 2p + 2abc√v k = (10/3)w + o(Δ).
```

Here `m → 1/3` from `m⁻²=l+a²x²+b²v+c²z²`. Using `R=Rq/(1+(C/Y)²)` subtracts `(25/9)w²+o(Δ²)` from the contrast-only ratio. Its upper quadratic is therefore `(2/3)Δw−(49/9)w²`, whose maximum is `Δ²/49`. A symbol with positive full-pair excess also has positive contrast-only excess, so the concentration argument applies. All estimates hold along any such sequence, which suffices for the claimed upper limits of the suprema.

### Matching lower bounds

Take the exact midpoint ports in [Theorem 9](../theory/acquisition/coactivity-overhead-bound.md), with amplitude `t`. At the threshold, remove their common denominator `1+t²/2` and call the resulting numerator vectors `e₀,f₀`. Let `n=(1+t²/2)²`, `Z=nX` and `P₀=e₀e₀†+f₀f₀†`. Exact expansion at `η²=8` gives the following entries through degree four.

| Quantity | Constant | Coefficient of t² | Coefficient of t⁴ |
| --- | ---: | ---: | ---: |
| Tr Z² | 2/9 | 4/3 | 131/81 |
| det Z | 0 | 4/27 | −8/243 |
| Tr(P₀Z) | 0 | 40/27 | −8/9 |
| Positive eigenvalue of Z near 1/3 | 1/3 | 5/3 | −695/108 |

The last row follows by substituting into `λ³−(Tr Z²)λ/2−det Z=0`. This simple positive eigenvalue realizes the norm for small positive `t` near the threshold because the determinant is positive and the matrix is traceless. Substitution into the two ratios gives `9−384t⁴+O(t⁶)` and `9−784t⁴+O(t⁶)` respectively. The exact second variation (Theorem 2a) gives the same coefficient of `t²` for both, namely `2sη²(√s−3)/(4+η²)=2δ+O(δ²)`. The eigenvalue branch is analytic and the ratios even in `t` (changing its sign conjugates by a diagonal reflection). For either `A=384` or `784`,

```
R_branch − s = 2δt² − At⁴ + O(δ²t² + δt⁴ + t⁶).
```

Taking `t²=δ/A` proves the matching lower bounds. Padding the construction with unused coordinates also proves the two lower bounds for every ambient dimension at least three.

As an engine check, at `δ=0.003` the two choices of amplitude gave scaled excesses `0.002603935` and `0.001275171`. The limiting predictions are `0.002604167` and `0.001275510`. These are direct evaluations of the explicit family. The upper bounds come from (A).

## A dimension-independent bound above the threshold

Write `S∞,q` and `S∞,pair` for the suprema over all finite dimensions. Both excesses have order exactly `δ²`. More explicitly,

```
1/384 ≤ liminf (S∞,q−s)/δ²    ≤ limsup (S∞,q−s)/δ²    ≤ 9/224,
1/784 ≤ liminf (S∞,pair−s)/δ² ≤ limsup (S∞,pair−s)/δ² ≤ 9/224.
```

The lower bounds come from the midpoint family. For the upper bounds, the new [general floor proof, §§1–2](../theory/acquisition/negative-eigenvalue-floor.md) supplies two facts which continue to apply beyond the critical diameter. First, the leading eigenvector of the adjoint resolvent on a pure input can be prescribed. Its diagonal scaling proof uses simplicity and coercivity and allows every finite diameter. Second, for the decreasing eigenvalues of that output, set `r=d₂/d₁`, `S=Σⱼ≥₃ dⱼ/d₁`. The three-dimensional compression gives

```
r/(1−r)² + (1+1/r)S ≤ h²,         d₁−d₂ = (1−r)/(1+r+S).
```

Here `r` is a pure-output eigenvalue ratio, distinct from the response coordinate above. A rank-one output has gap one. Otherwise the inverse gap is bounded by

```
fδ(r) = [1+r + r/(1+r) · (2+δ/4−r/(1−r)²)]/(1−r),
0 ≤ r ≤ (√s−1)/(√s+1).
```

Let `Fδ=max fδ` on that interval. The prescribed-eigenvector argument applied to each sign of the drive gives response eigenvalues of both signs of magnitude at least `1/Fδ`. After choosing the extremum of magnitude `m=‖X‖op`, the opposite sign contributes at least `1/Fδ²` to `Y=Tr X²`. Hence `Rq=4m²/Y² ≤ 4m²/(m²+Fδ⁻²)² ≤ Fδ²`. This estimate is uniform in dimension.

For the scalar maximum the following exact threshold identity localizes the optimizer:

```
f₀(r)−3 = −(2r−1)²(2−r²)/[(1−r)³(1+r)].
```

It has a unique, nondegenerate maximum at `1/2` on the limiting interval. The right endpoint for positive `δ` is `1/2+δ/48+O(δ²)`. Continuity localizes all maximizers near `1/2`; the implicit function theorem gives the unique nearby stationary maximum. It lies inside the interval: expanding at `r=1/2+zδ` gives

```
fδ(r)²−s = −(48z−1)(168z+1) δ²/36 + O(δ³)
```

uniformly for bounded `z`, with differentiable Taylor remainder. The stationary branch has `z=5/672+O(δ)`, strictly below the endpoint slope `1/48`. The quadratic takes its maximum `9/224` there. Thus `Fδ²=s+(9/224)δ²+O(δ³)`. Together with the explicit lower bounds this gives quadratic growth even when the supremum allows the dimension to grow as the threshold is approached.

## A four-mode check of the first competing family

Split the midpoint into two levels of the engine Hamiltonian `H` at `±b√δ`, retaining outer levels `±η`. For each new level, take its optimal second-variation port direction from `three_mode_family(η,1,level)`, using the unnormalized middle entries `e[1]/e[0]` and `f[1]/f[-1]`. Scale the two directions by `t√α` and `t√(1−α)`. With resulting middle vectors `E,F` and `c=E†F`, normalize `(1,E,−conj(c)/2)` and `(−c/2,F,1)` separately. They are orthogonal by construction.

I evaluated 1,476 symbols counting repeated zero-amplitude controls, using `δ ∈ {0.03,0.01,0.003}`, `α ∈ {1/4,1/2,3/4}` and `t²=uδ/384` for 41 equally spaced values of `u` from 0 to 2. The table gives the largest sampled `(Rq−s)/δ²` at `δ=0.003`, with zero included as the exact endpoint control.

| Interior locations in H | Largest sampled scaled excess |
| --- | ---: |
| Both at zero | 0.002603935 |
| ±0.25√δ | 0.002288364 |
| ±0.5√δ | 0.001465158 |
| ±√δ | 0 to displayed precision |

These split midpoints lowered the best observed excess. The search used the indicated local port directions and a finite amplitude grid. Free complex directions, additional levels, and higher-order deformations remain available.

## Reproducing the two midpoint coefficients

This SymPy check constructs the response from the ports, then solves its characteristic cubic to the required order. It uses the unnormalized port convention of the table.

```python
import sympy as sp

t, A, B = sp.symbols("t A B", real=True)
root = sp.sqrt(2)
phase = (-1 + 2*sp.I*root)/3
e = sp.Matrix([1, t, -t**2*sp.conjugate(phase)/2])
f = sp.Matrix([-t**2*phase/2, t*phase, 1])
levels = [-root, 0, root]
drive = e*f.H + f*e.H
Z = sp.Matrix(3, 3, lambda j, k: sp.expand_complex(
    drive[j,k]/(1 + sp.I*(levels[j]-levels[k]))).expand())

def through_four(expr):
    return sp.Poly(expr, t).slice(0, 5).as_expr().expand()

Y = through_four(sp.trace(Z**2))
PZ = through_four(sp.trace((e*e.H + f*f.H)*Z))
ev = sp.Rational(1,3) + A*t**2 + B*t**4
residual = through_four(ev**3 - Y*ev/2 - through_four(Z.det()))
coeff2, = sp.solve(residual.coeff(t, 2), A)
coeff4, = sp.solve(residual.coeff(t, 4).subs(A, coeff2), B)
ev = ev.subs({A: coeff2, B: coeff4})
n = (1 + t**2/2)**2
for denominator, target in [(Y**2, 384), (Y**2 + PZ**2, 784)]:
    ratio = sp.series(4*ev**2*n**2/denominator, t, 0, 6).removeO()
    assert sp.expand(ratio - 9 + target*t**4) == 0
```

## Reproducing the scalar upper coefficient

Run from the checkout with `.venv/bin/python`. The calculation expands the scalar relaxation in the proof and uses rational arithmetic throughout.

```python
import sympy as sp

r, delta, z = sp.symbols("r delta z")
budget = 2 + delta / 4
f = (1 + r + r * (budget - r / (1-r)**2) / (1+r)) / (1-r)
threshold = -(2*r - 1)**2 * (2-r**2) / ((1-r)**3 * (1+r))
assert sp.factor(f.subs(delta, 0) - 3 - threshold) == 0

shifted = f.subs(r, sp.Rational(1, 2) + z*delta)
excess = sp.series(shifted**2 - 9 - delta, delta, 0, 3).removeO()
quadratic = -(48*z - 1)*(168*z + 1) / 36
assert sp.simplify(excess - delta**2 * quadratic) == 0
stationary, = sp.solve(sp.diff(quadratic, z), z)
assert stationary == sp.Rational(5, 672)
assert quadratic.subs(z, stationary) == sp.Rational(9, 224)
```

## What would advance the result

An arbitrary-dimensional near-extremizer may distribute a small response over many eigenvectors. The step `r=w/3+o(Δ)` uses exactly three response eigenvalues. A next proof needs a uniform replacement, or an explicit family where that concentration fails and gives more excess. An approach using trace-polynomial optimization can exploit the rank-two identity for the drive and the existing exact Gram certificate. Published work supplies a hierarchy of relaxations and conditions for extracting optimizers. Applying it here requires a suitable encoding of rank, normalization and the distinguished extremal eigenvector. [Klep, Magron and Volčič, *Optimization over trace polynomials*](https://arxiv.org/abs/2006.12510)
