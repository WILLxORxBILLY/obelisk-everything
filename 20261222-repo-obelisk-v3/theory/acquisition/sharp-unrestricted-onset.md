---
title: Sharp Unrestricted Quadratic Onset for Contrast and Full-Pair Acquisition
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/riccati-onset-coefficient.md
  - theory/acquisition/quadratic-threshold-onset.md
  - engine/coherent_bridge/test_sharp_unrestricted_onset.py
---

# Adding more modes cannot improve the leading excess

At zero coupling, put `δ=η²−8`, `w=√(1+η²)`, `ε=w−3`. For supremums taken over **all finite dimensions at each η**, arbitrary complex orthonormal ports, and all Hermitian generators of diameter at most `η`,

```
Fq(η)   = w² + δ²/384 + o(δ²),
Fpair(η)= w² + δ²/784 + o(δ²)       (δ ↓ 0).
```

Only the excess over the endpoint law is being compared. The result does not give a finite-gap optimizer. Its lower bounds use the separately tuned amplitudes on the explicit [three-mode ray](quadratic-threshold-onset.md). The new step is the uniform upper bound: the **actual weak response spectrum**, not just the dual probe, costs as much to leading order as one weak eigenvalue.

## 1. Positive excess locks both signed ports to the Riccati coordinates

**Why this class suffices.** For any sequence `δ_j↓0` and either objective, choose finite instances within `δ_j³` of its supremum. The three-mode lower construction gives excess at least `cδ_j²` for a fixed `c>0` eventually, so these instances must have positive excess and `Rq≥R>w²` for full-pair optimizers (or just `Rq>w²` for contrast). No bound on their dimensions or compactness of their port vectors is needed. All estimates below apply to *every* instance with `Rq>w²`, and their constants use only scalar bounds in a fixed neighborhood of `w=3` and Schatten norm contractions.

Use `T=uu†−vv†`, `P=T²`, `X+i[G,X]=T`, `s=Tr X²`, `t=Tr(PX)`. Flip the sign of `T,X` and exchange `u,v`, if necessary, so `m=λmax(X)=‖X‖op`. Write `−n=λmin(X)`. We may restrict to `Rq>w²` for either upper bound. Then `s<2m/w` and `s≥m²+n²`, so `n<1/w`. The [dual certificate](unrestricted-threshold.md) for `v` consequently has cost `C>w`, since `n≥1/C`.

Use the notation and uniform estimates of the [cost proof](riccati-onset-coefficient.md): `r=λmax(Z)`, `d=w−(1+2r)` (called `u` in that proof), `S` the sum of tail eigenvalues of `Z`, `k` their coupling column, `Ht` the generator on that tail. Along `C>w`,

```
0<d=O(ε),  r=1+O(ε),   C−w ≤ (3/4)εd−(9/4)d²+o(ε²),
‖k‖²=d/2+O(ε²),          ‖Ht k‖=O(√ε)‖k‖.
```

For the fourth estimate use `d/(1+r)<S≤Δ/A`, with `Δ=d(2w−d)/4`, `A=2+1/r`, and `‖k‖²=S+Σ z_j²`. The anchor is the plane spanned by `v` and the top eigenvector `j` of `Z` on `v⊥`; write `P₀` for its projector. Crucially, the positive port itself must satisfy `u=j+O(ε)` up to phase. Indeed

```
0 ≤ λmax(Y)−u†Yu ≤ (1+Tr Y)(n−1/C) ≤ (1+Tr Y)(1/w−1/C) = O(ε²).
```

The first upper bound uses the **actual** Rayleigh quotient on the dual probe, before relaxing `u†Yu` to `λmax(Y)`. Here `Y=Z(I+Z)⁻¹` has top eigenvalue tending to `1/2`, all others `O(ε)`; thus the squared projection of `u` off `j` is `O(ε²)`. Since `u⊥v`, its deviation within the anchor, in the aligned phase, is `O(ε²)`.

## 2. Recover the response in trace norm

Use the anchor first, tail second. Stars denote adjoints. All matrix errors below are in **trace norm** unless explicitly stated. This prevents many small errors from accumulating into a finite trace. Write `A₀` for the limiting two-coordinate response, `V` and `b` for row vectors:

```
G₀ = [[0,√2],[√2,0]],     T₀=diag(−1,1),     V=(1,i√2),
A₀ = (T₀−i[G₀,T₀])/9,     b=−i V A₀ (I−iG₀)⁻¹.
```

By the preceding localization, `Gaa=G₀+O(ε)`, `Gta=kV+O(ε^(3/2))`: the anchor diagonals are `O(√(εd))`, its off-diagonal is `√(r(1+r))`, and the two coupling columns are `k,iQk` with `Q=√(r(1+r))(rI−Zt)⁻¹=√2 I+O(ε)` in operator norm. The blocks of the drive are `Taa=T₀+O(ε²)`, `Tta=O(ε)`, `Ttt=O(ε²)` by port alignment.

The three resolvent equations imply

```
Xaa=A₀+O(ε),    Xta=k b+O(ε),    Xtt=D kk†+O(ε^(3/2)),
D=−i(V b†−b V†)=−10/9.
```

Details of the error estimates: the inverse of `M↦M+i(LM−MR)` for Hermitian `L,R` is an exponentially weighted integral of left and right unitary multiplications; it contracts trace norm even on rectangular matrices. Initially `‖X‖₁≤‖T‖₁=2`. The tail-anchor equation first gives `Xta=O(√ε)` from `Tta−i(Gta Xaa−Xtt Gta)`. Substituting in the diagonal equations gives `Xtt=O(ε)` and `Xaa=A₀+O(ε)`. Substitution of `k b` into the tail-anchor equation then leaves residual `O(ε)` because `Ht k=O(ε)` and `b(I−iG₀)=−i V A₀`. The tail equation has source `Ttt−i(Gta Xat−Xta Gat)=D kk†+O(ε^(3/2))`. Replacing its solution by this leading source costs only `O(ε^(3/2))` since `‖[Ht,kk†]‖₁ ≤ 2‖Ht k‖‖k‖`. The norm bounds used here do not depend on the size of the tail.

The tail block is not yet the weak spectrum: it still mixes with the anchor. Write `A=Xaa`, `B=Xta`, `L=Xtt`. The inverse of `A` is uniformly bounded, as `spec A₀={−1/3,1/3}`. A unitary rotation with skew generator having lower-left block `B A⁻¹`, upper-right its negative adjoint, and both diagonal blocks zero, separates the weak modes. Specifically, conjugate as `exp(−K) X exp(K)`. The first commutator cancels `B` to first order, and half the double commutator supplies half the diagonal correction. The off-diagonal remainder is `O(ε^(3/2))` and the lower block is `L−B A⁻¹ B†+O(ε^(3/2))`: these follow by expanding to second order, using `‖K‖op=O(√ε)`, `‖X‖₁≤2`, `‖L‖₁=O(ε)`. The upper block stays `A₀+O(ε)`.

The decisive cancellation is the scalar identity

```
D−b A₀⁻¹ b† = −1.       Hence Xweak = −kk† + O₁(ε^(3/2)).
```

Here `Xweak` denotes the effective weak block; the same trace-norm order bounds the error from discarding the remaining off-diagonal blocks. For Hermitian matrices the sum of absolute differences between the ordered eigenvalues is at most the trace norm of their difference. Apply this to the rotated matrix and the block-diagonal model keeping the rotated upper block and `−kk†` below. Its two extreme eigenvalues are separated from zero. Thus the weak eigenvalues differ in ℓ¹ from `−‖k‖²,0,…,0` by `O(ε^(3/2))`. With `W₂` their sum of squares, tracelessness yields

```
m−n = d/2+o(ε),              W₂ = d²/4+o(ε²).
```

For the common-power statistic, `Tr(P₀ X)=−Tr Xtt`. Replacing `P₀` by `P` costs `O(ε^(3/2))`: their diagonal-block differences are `O(ε²)`, their off-diagonal difference is `O(ε)`, and `Xta=O(√ε)`. Consequently in the chosen sign convention

```
t=Tr(PX)=(10/9)‖k‖²+O(ε^(3/2))=5d/9+o(ε).
```

This is why the full likelihood differs from the contrast-only readout, even though the probe cost is identical for both.

In particular this trace uses the **unrotated** `Xtt`, not the Schur complement. In the trace pairing the two off-diagonal terms are bounded together by `2‖(P−P₀)ta‖op ‖Xta‖₁`; the two diagonal terms together are `O(ε²)‖X‖₁`. Neither bound counts tail coordinates. The preceding spectral comparison, by contrast, uses the rotated blocks and the ordered-eigenvalue trace-norm inequality; an estimate only in operator norm on the discarded matrix would not justify summing the weak eigenvalues.

## 3. Account for the two losses and optimize separately

Exactly, not just to second order,

```
Rq = n⁻² [1+((m−n)²+W₂)/(2mn)]⁻²,     R=Rq/[1+(t/s)²].
```

Use `n⁻²≤C²`, `m,n→1/3`, `s→2/9`, and the expansions above. The first bracket subtracts `81 d²/2+o(ε²)` from the upper envelope `C²`; the common-power bracket subtracts a further `225 d²/4+o(ε²)`. Combining with the localized cost estimate gives

```
Rq−w² ≤ (9/2) εd − 54 d² + o(ε²),
R −w² ≤ (9/2) εd − (441/4)d² + o(ε²).
```

The errors hold along every positive-excess sequence, with no fixed-dimension subsequence assumption. Maximizing these scalar quadratics gives `3ε²/32` and `9ε²/196`, respectively. Since `δ=ε(6+ε)`, division by `δ²` yields `1/384` and `1/784`. Taking approximating sequences for each supremum is legitimate by dimension-uniformity; the matching three-mode lower bounds finish both limits. This is a hand proof, not a Lean formalization.
