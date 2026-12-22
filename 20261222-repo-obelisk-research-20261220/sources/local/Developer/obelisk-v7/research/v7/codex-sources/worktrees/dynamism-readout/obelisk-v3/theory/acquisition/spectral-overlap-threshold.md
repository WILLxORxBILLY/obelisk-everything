---
title: Dimension-Free Acquisition Bound at Limited Spectral Overlap
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/coactivity-overhead-bound.md
  - engine/coherent_bridge/test_spectral_overlap_threshold.py
---

# A threshold test for coherent ports

Write `T=uu†−vv†` with unit orthogonal `u,v`, `Φ=(I+i ad_G)⁻¹`, `C=Φ(uu†)`, `D=Φ(vv†)`, `X=C−D`. For each distinct eigenvalue `θ` of `G` use its **whole spectral projection** `Eθ`. Define

```
c = Σθ |u†Eθ v|,              0 ≤ c ≤ 1.
```

The upper bound follows by Cauchy–Schwarz over the blocks. This overlap is basis-independent even at degeneracies. It is not `Tr(PX)` and is not a statistic that the experiment must measure.

**Theorem.** Suppose `diam(G) ≤ η ≤ √8`, and set `a=1/√(1+η²)`, `κ=371/904`, `L=a²+κ(1−a²)`. In every finite dimension, if

```
c² ≤ 2κ √L/(√L+a),
```

then `R ≤ Rq ≤ 1+η²`. At `η=√8` this excludes every `c ≤ 0.74390858…`, including nonzero overlaps. The exact cutoff in this statement is the square root of its displayed right side; sharpness of the sufficient condition is not asserted. The theorem is about overhead, not the stronger eigenvalue floor. At `η=0` one has `X=T` without any condition on `c`.

## 1. The purity of either filtered port cannot be too small

For a concrete four-level instance take `u=(1,1,3,3)/√20`, `v=(3,−3,1,−1)/√20` on four distinct energies of diameter `√8`. Every coordinate of both vectors is nonzero, yet `u†v=0` and `c=3/5`; the theorem applies regardless of where the two interior energies sit.

In the spectral projections of `G`, the purity `Tr(C²)` is the energy of the probability weights `u†Eθ u` under `K(θ,φ)=1/(1+(θ−φ)²)`. This follows by taking the squared Frobenius norms of the blocks of `C`. The formula for `D` uses the weights of `v`.

First consider `K*(x,y)=1/(1+(x−y)²)` on `[−√2,√2]`. It is positive semidefinite, since it is the integral of `cos(t(x−y))` against `exp(−t)dt` for `t≥0`. Use a fixed comparison probability `μ` of masses `(7/20,3/10,7/20)` at `(−√2,0,√2)`. Its potential is, in `z=x²`,

```
U(z) = (7/10)(3+z)/((3+z)²−8z) + (3/10)/(1+z),
U(z)−22/45 = (2−z)(22z²−23z+9)/(45(1+z)((z−1)²+8)).
```

On `[0,2]` the right side is nonnegative: the quadratic has positive leading coefficient and negative discriminant. The energy `E(μ,μ)=(7/10)U(2)+(3/10)U(0)=113/225`. For any probability `ν` on the interval, positivity of the kernel and Cauchy–Schwarz give

```
E(ν,ν) ≥ E(ν,μ)²/E(μ,μ) ≥ (22/45)²/(113/225) = 484/1017.
```

For `0<η≤√8`, rescale and center the spectrum into `[−√2,√2]`. A normalized gap `r=|x−y|/√8` lies in `[0,1]`. Pointwise,

```
[1/(1+η²r²)−a²]/(1−a²) = (1−r²)/(1+η²r²) ≥ (1−r²)/(1+8r²).
```

Integrating against the product probability and using `(484/1017−1/9)/(1−1/9)=κ` proves `Tr(C²), Tr(D²) ≥ L`. This need not be the optimal purity bound.

## 2. Bound the overlap term, not the eigenvalue floor

Let `zθ=u†Eθ v`. Then `Σ zθ=0` and `Tr(CD)=Σ K(θ,φ) Re(zθ conjugate(zφ))`. The ordered-pair real products sum to zero; their positive part therefore sums to half their total absolute value, at most `c²/2`. Subtract the constant `a²` from the kernel and use `0 ≤ K−a² ≤ 1−a²` to get

```
0 ≤ Tr(CD) ≤ (1−a²)c²/2.
```

Both `C,D` are positive semidefinite (the integral representation of `Φ` averages unitary conjugations). Swap their roles, if needed, so that `m=‖X‖op` is a positive eigenvalue of `C−D`. Then `m ≤ ‖C‖op ≤ √A` where `A=Tr(C²)`. Because `A ≥ L ≥ a²`, the function `A−2a√A` is nondecreasing here. With `s=Tr X²`,

```
s−2am = A+Tr(D²)−2Tr(CD)−2am
       ≥ 2(L−a√L)−(1−a²)c².
```

For `η>0`, `2(L−a√L)/(1−a²)=2κ√L/(√L+a)`. This proves the theorem. Alternatively the sharper input-specific test `Tr(CD) ≤ L−a√L` suffices, including when `c` is large but phase cancellation makes the mixed trace small.

## 3. A separate restriction on any surviving response spectrum

In an eigenbasis of `X`, the diagonal of `T` is `λ_i` and `Tij=i(λ_j−λ_i)Gij` off-diagonal. Every two-dimensional compression of `T` has at most one positive and at most one negative direction (inertia of `uu†−vv†`). Its determinant is nonpositive. Thus nonzero eigenvalues of `X` of the same sign are simple, and for each nonzero `λ_i`, centering `G` gives the simultaneous budget

```
Σ_{j≠i, λ_i λ_j>0} λ_i λ_j/(λ_i−λ_j)² ≤ Σ_{j≠i}|Gij|² ≤ η²/4.
```

In particular, for two same-sign eigenvalues with magnitudes `b ≥ d>0`, `d/b ≤ (1−a)/(1+a)`. At `η=√8` successive magnitudes in either sign sector decrease by at least a factor of two. The sum bound is stronger than checking pairs separately. These are necessary spectral constraints, not a proof for arbitrary coherent symbols.

The [three-dimensional theorem](three-mode-threshold.md) does not need the overlap restriction. For the unresolved higher-dimensional interval, the present result allows a search to reject low-overlap or low-mixed-trace inputs before treating the surviving cases. The endpoint pair itself has `c=1` and attains `Rq=1+η²`: high overlap is necessary for a violation, not sufficient.
