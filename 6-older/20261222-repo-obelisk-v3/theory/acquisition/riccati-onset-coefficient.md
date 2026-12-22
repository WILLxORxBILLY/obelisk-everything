---
title: Sharp Onset Coefficient of the Riccati Cost and an Upper Bound for Both Readouts
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/unrestricted-threshold.md
  - theory/acquisition/quadratic-threshold-onset.md
  - engine/coherent_bridge/test_riccati_onset_coefficient.py
---

# Where the Riccati bound stops

Write `δ=η²−8`, `w=√(1+η²)`, `e=w−3`. In this note `e` is a scalar, not a port. Let `C` be the cost `(1+r)(1+Tr Y)` of the [dual probe](unrestricted-threshold.md), and `C_*` its supremum over all finite dimensions, generators of diameter at most `η`, and choices of the negative port. Then

```
lim_{δ↓0} (C_*²−w²)/δ² = 1/96.
limsup_{δ↓0} (Fq−w²)/δ² ≤ 1/96,    and likewise for F.
```

The overhead inequalities follow from the two floors `±1/C_*` and `Tr X² ≥ ‖X‖² + C_*⁻²`. The equality concerns the **cost**, not either overhead. In particular a uniform scalar bound on this cost alone cannot give the respective three-mode lower coefficients `1/384` and `1/784` (convert the [explicit branch](quadratic-threshold-onset.md) using `δ=(w+3)e`).

## Localize the probe, uniformly in dimension

Retain notation of the dual proof: `h=η/2`, `r=max spec Z`, `z_j` the remaining eigenvalues (`j>1`), `t_1=r(1+r)`, `t_j=z_j(1+z_j)`. Set

```
x=1+2r,  u=w−x,  Δ=h²−t_1=(w²−x²)/4,
A=1+t_1/r²,  S=Σ z_j,  S₂=Σ z_j²,
B=x+(1+r)Δ/A=x+(x²−1)(w²−x²)/(16x).
```

We need only sequences with `C>w`; they have `r>0`. Then `0<u=O(e)`, by the exact identity

```
B−w = u(w²−9)/8 − u²(2w+x+1/x)/16,      C ≤ B.
```

In particular `B−w=O(eu)`, `r→1`, and the constants below do not depend on dimension. Since `C=x+(1+r)Σ z_j/(1+z_j)`, we have `S>u/(1+r)` and, by the original generator budget, `S≤Δ/A=O(u)`.

## Near contact forces a pure tail

Use the two-coordinate unit test `b₀=(iα,β,0)` of the dual proof, with `q=√t_1/r`, `α=1/√A`, `β=qα`. These two real coefficients stay bounded away from zero. In its basis `G` has top-left block `[[g,√t_1],[√t_1,H₁₁]]` and the two lower columns are `k` and `iQk`, where here `k` denotes the **tail** with entries `√t_j`, `Q=√t_1(rI−Z_t)⁻¹`, `Z_t=diag(z_j)`. Write `H_t` for the tail compression of `G`. Thus `‖Q−qI‖=O(S)` and `‖k‖²=S+S₂` is comparable to `u`.

For `D₀=h²I−G²`, the same test, retaining the two real diagonal squares, gives

```
0 ≤ ⟨b₀,D₀ b₀⟩ + α²g² + β²H₁₁² ≤ Δ−AS ≤ A(B−C)/(1+r) = O(eu).
```

Indeed the squared tail norm of `Gb₀` is `‖(αI+βQ)k‖²≥A‖k‖²`, and `Δ−AS ≤ Δ−AΣ z_j/(1+z_j)`. Since `0≤D₀≤h²I`, this yields `‖D₀ b₀‖=O(√(eu))` and `|g|+|H₁₁|=O(√(eu))`. Now multiply the blocks once more:

```
(G²b₀)_tail = √t_1(βI−αQ)k + i(αgI+βH₁₁Q)k + iH_t(αI+βQ)k.
```

The left side is the tail of `−D₀b₀`. In the first term the constant cancels because `β=qα`; in the last term `αI+βQ=√A I+O(S)` and `‖H_t‖≤h`. Dividing by `‖k‖` gives `‖H_t k‖/‖k‖=O(√e)`, even for `u` much smaller than `e`.

Compress the Riccati equation: `Z_t+Z_t²−i[H_t,Z_t]=kk†`. For `P=kk†/‖k‖²` and `Ψ=(I−i ad_Ht)⁻¹`,

```
‖Z_t/S−Ψ(P)‖₁ ≤ 2S₂/S ≤ 2S.
```

This follows from `Z_t=Ψ(kk†−Z_t²)` by positivity and trace preservation; `‖·‖₁` denotes trace norm. In the energy basis of `H_t`, the purity `Tr(Ψ(P)²)` is the expectation of `1/(1+(θ−φ)²)` for independent draws from the spectral law of `k/‖k‖`. It is at least `1−2 Var(θ) ≥ 1−O(e)`. Both normalized matrices are positive of trace one, so the difference of their purities is bounded by twice their trace-norm distance. Therefore

```
S₂/S² = 1−O(e).
```

This is concentration of the **dual tail**, not a three-mode reduction of the actual ports.

## Cost to second order

Keeping the tail row denominators in `‖Gb₀‖²` gives

```
Δ ≥ Σ t_j [1+t_1/(r(r−z_j))]² / A ≥ AS + (A+2t_1/r³)S₂.
```

For the second inequality use `1/(r−z)≥1/r+z/r²`, expand, and keep the nonnegative terms up to quadratic order. Since `Σ z/(1+z) ≤ S−S₂/(1+S)`,

```
B−C ≥ (1+r)[1+2t_1/(Ar³)+1/(1+S)] S₂ = (20/3+o(1)) S₂.
```

Combine the concentration estimate and `S>u/(1+r)` with the exact expression for `B−w`. Uniformly on `C>w`,

```
C−w ≤ (3/4)e u − (7/12+5/3)u² + o(e²) ≤ e²/16 + o(e²).
```

The maximum of the quadratic is at `u=e/6`. Squaring and converting `e²/δ²→1/36` gives `1/96`.

## This coefficient is attained for the cost

Take `x=w−e/6`, `r=(x−1)/2`, and `t=r(1+r)`. Choose `z` as the small positive solution of

```
Δ=h²−t = z(1+z)[1+t/(r−z)²].
```

The right side is increasing from zero to infinity on `0≤z<r`. Set `s=z(1+z)`. In the ordered basis `(negative port v, first Riccati eigenvector, tail)` take the zero-diagonal Hermitian `G` with entries `G₁₂=√t`, `G₁₃=√s`, `G₃₂=i√(ts)/(r−z)`. Its cycle product is purely imaginary, so `det G=0`; its eigenvalues are `0,±√(t+s+ts/(r−z)²)=0,±h`. Substitution in (1) of the dual proof gives `Z=diag(r,z)` on `v⊥`. A PSD stationary solution is unique: for two such solutions the difference solves `BF+FB†=0` with Hermitian part of `B` at most `−I/2` as in the dual flow proof; `exp(tB)F exp(tB†)=F` must decay to zero.

On this family `Δ=Az+(A+2t/r³)z²+O(z³)` and `z=u/2+O(e²)` because `Δ=u(w+x)/4` and `A→3`. Thus `B−C=(20/3)z²+O(e³)` and the upper quadratic is attained to second order. This does **not** assert that the actual overhead attains the cost bound: it used the probe's Rayleigh quotient and subsequently dropped all response eigenvalues except the dominant one and one opposite-sign eigenvalue. To improve the overhead coefficient further, at least one of those losses must be controlled.
