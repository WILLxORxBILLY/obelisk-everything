---
title: Acquisition Threshold at Maximal Spectral Overlap
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/spectral-overlap-threshold.md
  - theory/acquisition/three-mode-threshold.md
  - engine/coherent_bridge/test_maximal_overlap_threshold.py
---

# Maximal overlap is not restricted to binary phases

**Theorem.** At `g=0`, let `T=uu†−vv†`, with orthonormal `u,v`. Suppose the [spectral overlap](spectral-overlap-threshold.md) `c=Σθ |u†Eθv|` is **one**. For spectral diameter `D`, both overheads obey `R ≤ Rq ≤ 1+D²` in either regime:

1. Any number of occupied energies, `D² ≤ 27/5`.
2. At most four occupied energies, `D² ≤ 8`, regardless of multiplicity or ambient dimension.

The endpoint example saturates the bound. These results do not assume the stronger eigenvalue floor. They do not cover all `c<1` by continuity.

**Reduction.** Equality in `Σ |u†Eθv| ≤ Σ ‖Eθu‖ ‖Eθv‖ ≤ 1` implies equal block norms and parallel vectors in every occupied block. Thus each block contributes just one active dimension; the orthogonal remainder is killed by `T` and `X`. In an active energy basis `v_j=z_j u_j`, `|z_j|=1`, `Σ |u_j|² z_j=0`. Write `z_j=exp(iα_j)`. Removing the phases of `u_j exp(iα_j/2)` from `Tij=u_i conjugate(u_j)(1−z_i conjugate(z_j))` makes `T` purely imaginary skew-symmetric, with zero diagonal. This rephasing commutes with `G`. It does **not** remove the phase of the resolvent. In particular every product `Tij Tjk Tki` is purely imaginary. For `D=0` the conclusion is immediate from `X=T`. Below take `D>0` and write `a=(1+D²)^−1/2`, `s=Tr X²`.

## Any number of energies: a positive phase kernel

Set `d=θ_i−θ_j`, `U(d)=(1+id)/(1−id)`, `t(d)=(D²−d²)/(1+D²)`. It suffices to exhibit a Hermitian PSD kernel `Kij=K(d)` satisfying

```
|(1+t(d)) K(d)−U(d)| ≤ t(d)      (|d|≤D).                         (1)
```

Indeed, for a unit vector `b_j=√p_j exp(iβ_j)`, put `γ=β_i−β_j`. Taking the real part entrywise in `b†Xb` gives the line projection factor `sin(γ+arctan d)` since `Xij=i·real/(1+id)`. Weighted Cauchy–Schwarz bounds `|b†Xb|²` by the product of `Σ(1+t)|Xij|²` and `Σ p_i p_j sin²(γ+arctan d)/(1+t)`. The latter is ≤`1/2`: (1) implies

```
[1−Re(exp(2iγ)U(d))]/(1+t) ≤ 1−Re(exp(2iγ)K(d)).
```

Sum over `i,j` and use positivity of `K` on the vector `p_j exp(−2iβ_j)`. The first factor equals `2s−2a²` by `Σ(1+d²)|Xij|²=2`. Consequently `‖X‖op² ≤ s−a² ≤ s²/(4a²)`; the last bound is `(s−2a²)²≥0`.

For `0≤d≤D` take the chord `K(d)=1+(d/D)(U(D)−1)` and extend by conjugation. This kernel is PSD: choose a uniform random cut on the interval of length `D` containing the energies and give each level phase `U(D)` above the cut, `1` below it. The expected outer product of this phase vector has entries `K(d)`.

Direct expansion gives

```
|(1+t)K−U|²−t² = 4d(D−d)²(d²−2D²−1)(D−D²d+Dd²+d³) / [(1+D²)³(1+d²)].
```

For `x=d/D`, the last numerator factor is `D[1−D²x(1−x−x²)]`, and `5/27−x(1−x−x²)=(3x−1)²(3x+5)/27`. Hence (1) holds for `D²≤27/5`. For `D²>27/5` it fails at `d=D/3`: this is the exact limit of **this chord**, not of the theorem being sought.

## Four occupied energies: a cubic-moment certificate

Order the active energies. Write `w_p=1/(1+p²)`, `A=a²`, and `E=Σ_{i<j}(w_{θj−θi}−A)|Tij|²`. Then `Σ_{i<j}|Tij|²=1` and `s=2(A+E)`. A sufficient condition in any dimension is

```
|Tr X³| ≤ 3aE.                                                    (2)
```

To see this, if `m=‖X‖op > s/(2a)=a+E/a`, orient the extreme eigenvalue positively by a sign flip. The remaining eigenvalues have total squared mass `s−m²`; their total absolute cubes are at most `(s−m²)^(3/2)`. The assumed strict inequality forces `E<a²` since `m²≤s`. Substitution into the strictly increasing function `m³−(s−m²)^(3/2)` yields `|Tr X³| > a³[(1+E/a²)³−(1−E²/a⁴)^(3/2)] ≥ 3aE`.

For an ordered triple take adjacent gaps `p,q>0`, `H=p+q≤D`. Its cycle of three resolvent multipliers has imaginary part of magnitude `pqH w_p w_q w_H`. For `D²≤8` we claim

```
pqH w_p w_q w_H ≤ a √[(w_p−A)(w_q−A)].                          (3)
```

The ratio is `pqH(1+D²)^(3/2)/[(1+H²)√((1+p²)(1+q²)(D²−p²)(D²−q²))]`. Holding `p/H,q/H,D` fixed, its derivative in log-log coordinates is `3−2H²/(1+H²)−f(p²)−f(q²)`, where `f(x)=x/(1+x)−x/(D²−x) ≤ 1/2`: replace `D²` by `8` for an upper bound and clear denominators to obtain `3x²−7x+8>0`. Thus the ratio is largest at `H=D`. There the squared comparison reduces to `pqH²(1+H²) ≤ (2H²+pq)(1+p²)(1+q²)`, since `(H²−p²)(H²−q²)=pq(2H²+pq)`. Use `2H²+pq≥9pq`, `(1+p²)(1+q²)=H²+(pq−1)²`, and `1+H²≤9`.

Define strictly upper triangular real matrices `Vij=|Tij|`, `Zij=√(w_{θj−θi}−A) Vij`. The trace cube is six times the sum of the real parts of the oriented triangle products; there are no diagonal terms. The imaginary-cycle property of `T` and (3) imply

```
|Tr X³| ≤ 6a ⟨V,Z²⟩_F ≤ 6a ‖Z²‖_F,    ‖V‖_F=1,   ‖Z‖_F²=E.
```

For at most four active levels, pad to size four. Direct multiplication gives

```
‖Z²‖_F² = Z23²(Z12²+Z34²) + (Z12 Z24+Z13 Z34)²
         ≤ (Z12²+Z34²)(Z23²+Z24²+Z13²) ≤ E²/4.
```

This proves (2) and the claimed threshold. The last triangular-matrix estimate uses size four; it is not a dimension-free norm inequality. Both proofs allow arbitrary phases `z_j`. Neither lifts the restriction `c=1`.
