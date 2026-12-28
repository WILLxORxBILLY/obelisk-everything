---
title: Sharp Unrestricted Acquisition Threshold via a Dual Riccati Certificate
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/coactivity-overhead-bound.md
  - theory/acquisition/probability-fold.md
  - engine/coherent_bridge/test_unrestricted_threshold.py
---

# Unrestricted threshold at the calibrated value

**Theorem.** In every finite complex dimension, suppose `diam(G) ≤ η ≤ 2√2` and `T=uu†−vv†` for orthonormal `u,v`. Let `X+i[G,X]=T` and `a=1/√(1+η²)`. Then

```
λmin(X) ≤ −a,       λmax(X) ≥ a,       R ≤ Rq ≤ 1+η².
```

The endpoint pair attains both overhead bounds. The known three-mode families violate the corresponding bounds above the threshold (see [coactivity](coactivity-overhead-bound.md) and [full pair](probability-fold.md)). Thus for either overhead the worst case at `g=0` equals `1+η²` exactly on `0≤η≤2√2`. Here `u=(e+f)/√2`, `v=(e−f)/√2`; neither the spectrum nor the port phases are restricted. The readout is not confined to their plane.

## 1. Construct a dual probe for a given negative port

Center `G` by a scalar so `‖G‖op ≤ h=η/2`. In `span(v) ⊕ v⊥` write

```
G = [[g, k†], [k, H]].
```

Choose a positive semidefinite solution on `v⊥` of

```
Z + Z² − i[H,Z] = kk†.                                      (1)
```

Such a solution exists with no controllability assumption and no restriction on the spectrum of `H`. On Hermitian matrices evolve `Z'=kk†−Z−Z²+i[H,Z]` from `Z(0)=0`. Along the solution this is `Z'=kk†+A Z+Z A†` with `A=iH−(I+Z)/2`, so variation of constants writes `Z(t)` as an integral of congruences of `kk†` and `Z(t)≥0`. The trace obeys `Tr Z'≤‖k‖²−Tr Z`, hence `Tr Z(t)≤‖k‖²` and the solution exists for every `t≥0`.

The comparison of two arbitrary solutions is not the symmetric Lyapunov equation `F'=BF+FB†` with `B=iH−(I+Z₁+Z₂)/2`. The quadratic difference is `Z₂²−Z₁²=Z₂ F+F Z₁`, which is not that symmetrization. Monotonicity of the trajectory that starts at zero is read off its velocity instead. Write the vector field as `kk†+A₀†Z+ZA₀−Z²` with the frozen generator `A₀=−iH−I/2`. Differentiating gives
```
S'=(A₀−Z)† S+S(A₀−Z),    S=Z'.
```
At `t=0`, `S(0)=kk†≥0`. The Lyapunov equation propagates `S` by congruence, so `S(t)≥0`. Therefore `Z(t+τ)−Z(t)=∫₀^τ S(t+u) du≥0`. The trajectory increases in the positive semidefinite order and is bounded, so it converges to a Hermitian limit `Z∞≥0`. The velocity tends to the vector field at `Z∞`, which must vanish, and `Z∞` solves (1). Repeated eigenvalues of `H`, a kernel in `k`, and the zero solution `k=0` are included.

Write `Y=Z(I+Z)⁻¹`, `r=‖Z‖op`. Define a Hermitian matrix and vector in the same decomposition by

```
W = 1 ⊕ Y,        b = (1, −i(I−Y)k).
```

The exact dual identity is

```
W − i[G,W] = bb†.                                           (2)
```

Indeed its first column is `b`; for the lower block multiply `Y−i[H,Y]` on both sides by `I+Z`. The result is `Z+Z²−i[H,Z]=kk†`, since `(I+Z) · [H,Y] · (I+Z) = [H,Z]`. Thus the lower block is `(I−Y)kk†(I−Y)`. Taking the trace of (2) gives `‖b‖²=1+Tr Y`. Duality with the original resolvent equation gives, **for every** unit `u⊥v`,

```
b†Xb = Tr(WT) = u†Yu−1 ≤ −1/(1+r).
```

So it is enough to bound the single cost `(1+r)(1+Tr Y)` by `√(1+4h²)`.

## 2. A two-coordinate test pays for the entire tail

In a `Z` eigenbasis on `v⊥`, put `z₁=r` and `t_j=z_j(1+z_j)`. Equation (1) gives `|k_j|²=t_j`. Moreover, on each eigenspace of positive eigenvalue `z`, its compression gives `z(1+z)I=(projection of k)(projection of k)†`; the eigenspace is one-dimensional. If `r=0`, then `Y=0` and the cost is one. Otherwise rephase the eigenbasis so `k_j=√t_j`. For `j>1`, `z_j<r` and (1) gives

```
H_{j1} = i √(t₁ t_j)/(r−z_j).
```

The eigenvalue `0` of `Z` may have any multiplicity. Those coordinates have `t_j=0`, hence `k_j=0` and `H_{j1}=0`, and they add nothing to the tail. The denominator `r−z_j` is used only where `t_j>0`, so `z_j<r`. Repeated eigenvalues of `G` are not used: the test below spends only `‖G‖op≤h`.

Test `G` on the vector having components `iα` at `v`, `β` at eigenvector 1, and zero elsewhere, with `α,β≥0`, `α²+β²=1`. The rephasing that made `k` real is a diagonal unitary on `v⊥`. It does not constrain `u`. The first two output components are `igα+k₁β` and `ik₁α+H₁₁β`; together their squared magnitudes are at least `t₁`. Each remaining component is `i√t_j(α+β√t₁/(r−z_j))`. Thus the tail terms add with the same sign for every complex port. Taking `(α,β)` proportional to `(1,√t₁/r)` gives

```
h² ≥ ‖G(iα,β,0,…)‖² ≥ t₁ + (1+t₁/r²) Σ_{j>1} t_j.        (3)
```

In particular `r(1+r)≤h²≤2`, hence `r≤1`. Set `Δ=h²−r(1+r)≥0`. Since `z_j/(1+z_j)≤t_j`, (3) bounds the cost by

```
(1+r)(1+Tr Y) = 1+2r+(1+r) Σ_{j>1} z_j/(1+z_j)
               ≤ 1+2r + [r(1+r)/(1+2r)] Δ.                  (4)
```

## 3. Where the threshold enters

Rationalizing the square root gives

```
√(1+4h²)−(1+2r) = 4Δ / [√(1+4h²)+1+2r] ≥ 2Δ/(2+r),
```

since `√(1+4h²)≤3`. On `0≤r≤1`, `r(1+r)/(1+2r)≤2/(2+r)` because

```
r(1+r)(2+r)−2(1+2r) = (r−1)(r²+4r+2) ≤ 0.
```

Together with (4) this proves the cost bound, including `Δ=0`. Every comparison is non-strict, so the endpoint `h²=2` is included: then `√(1+4h²)=3`, the constraint forces `r≤1`, and at `r=1` the coefficient comparison is equality. The normalized Rayleigh quotient of `b` is at most `−1/√(1+4h²)=−a` for every unit `u⊥v`, because `u†Yu≤r/(1+r)` and `‖b‖²=1+Tr Y`. At `h²=2` this is at most `−1/3`. This proves the lower spectral floor for an arbitrary complex port. Interchanging `u,v` proves the upper one. The rotation `u=(e+f)/√2`, `v=(e−f)/√2` preserves orthonormality for complex `e,f`, so the original symbol `ef†+fe†` is included.

Finally, if `m=‖X‖op`, the eigenvalue opposite in sign to an extremal eigenvalue has magnitude at least `a`. Thus `Tr X² ≥ m²+a² ≥ 2am`, proving `Rq=4m²/(Tr X²)² ≤ 1+η²`. Adding `(Tr(PX))²` to the denominator can only lower the overhead. For equality take the original ports `e,f` to be eigenvectors of `G` at a gap `η`: `X` has just two conjugate endpoint entries of modulus `a` and `Tr(PX)=0`.

**Equality at nonzero diameter budget.** If `Rq=1+η²`, both inequalities `Tr X² ≥ m²+a² ≥ 2am` must be equalities. Thus `m=a` and `Tr X²=2a²`. In the energy basis `Tr X²=Σ |Tij|²/(1+(θi−θj)²)`, and `Σ |Tij|²=2`. The minimum `2a²` is attained only if every nonzero entry of `T` crosses the entire allowed gap `η`: the symbol couples only the two opposite endpoint eigenspaces, with no same-endpoint block. Conversely on such a symbol the resolvent is, up to endpoint rephasing, multiplication by `a`; hence `m=a`, `Tr X²=2a²`, and `Tr(PX)=0` since `P=T²` is block diagonal and `X` is off-diagonal. These and only these symbols attain either overhead bound. At `η=0` all symbols attain it.

This proof constructs a new dual probe; it does not certify the earlier proposed single-pullback or `Xξ` readout, nor the proposed linear slope estimate. It does not determine the finite-gap supremum above `2√2`. This is a hand proof; the companion tests check the block signs, scalar algebra, endpoint, and a higher-dimensional Riccati solve, not a Lean formalization.
