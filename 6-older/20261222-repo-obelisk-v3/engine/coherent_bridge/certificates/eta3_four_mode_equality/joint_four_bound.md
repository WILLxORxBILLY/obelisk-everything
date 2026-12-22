# A global joint upper enclosure on the actual four-mode readout

> [!NOTE]
> Proof stage artifact. For the complete proof of exact equality $F_4(3) = F_3(3) = Q^*$, see [`theory/acquisition/eta3-four-mode-equality.md`](../../../../theory/acquisition/eta3-four-mode-equality.md) (`[R-048]`).

At spectral diameter at most 3, `F3(3) ≤ F4(3) < 10.00161`. This is not equality with the attained three-mode maximum. The [prior auxiliary bound](eta3_dual_tail_compression.md) supplies only localization; no local-insertion region is removed.

Orient and normalize the actual response to `D=diag(1,−k,p,q)` with `p+q=k−1`, `Q=D+i[G,D]`, `τ=Tr Q²/2`, `ℓ=Tr D²/2` and `j=Tr(DQ²)`. Since `Tr Q=0`, the cubic `Q³=τQ` with the specified positive `τ` forces precisely two nonzero eigenvalues of opposite sign. Conversely, the physical drive gives this cubic. Every candidate above the established three-mode rational lower bound satisfies `.97555≤k≤1`, `|p|,|q|≤.02995`, `1.456≤y≤1.5`, where a diagonal unitary makes `G12=iy`. The checker covers the entire closed rectangular box for each of the two choices `s=p,q`, even where the other weak eigenvalue `k−1−s` would be outside its localized range. Normalized coincident or zero weak eigenvalues are allowed throughout.

## Identities that survive the complex rank constraint

Use `a=1+k`, `f=9/4−y²`, `H=k+a²y²>9`. For each weak index `s` let the real symmetric Gram matrix `K_s` have diagonals `|G1s|²,|G2s|²` and off-diagonal `Re(G1s Gs2)`. The weak rows of `G(v1,v2,0,0)` for real `v` contribute `vᵀ(K_p+K_q)v`; the imaginary anchor entries already spend `y²‖v‖²`. Hence `K_s≥0` and `K_p+K_q≤f I`. This uses arbitrary complex couplings; it does not assume that the two cycle phases align.

Let `B=Q_{anchor,weak}`. The leading two-by-two determinant of `Q` is `−H`. Since `rank Q=2`, its weak block equals its exact Schur prediction `B†Qaa⁻¹B`. Taking its determinant gives

```
w=(p−q)²|G34|² = pq + |det B|²/H ≤ pq + (1.03)⁴ f²/9 .
```

Indeed each squared row norm of `B` is at most `1.03² f` by the diagonal budgets above, so complex Hadamard bounds the squared determinant. For each `s`, the vanishing three-by-three principal determinant also gives

```
0=−sH + k(1−s)²(K_s)11 − (k+s)²(K_s)22 − 2ay(1−s)(k+s)(K_s)12.
```

These equations connect the two weak eigenvalues, their connecting edge, and both complex anchor cycles. They would not follow merely from a bound on the Riccati cost.

## Bound the joint score

For `U=10.00161` the desired full-pair inequality is `τ−Uℓ²−Uj²/(4τ)<0`. Complete the square with `t=.0050234` to bound its left side above by `Aτ−Uℓ²−v j`, with `A=1+Ut²/4`, `v=Ut/2`. Thus the common-power penalty is retained via a supporting line, not dropped. In `τ`, edge `ij` contributes `(Dii−Djj)²|Gij|²`; in `j` it contributes `(Dii+Djj)` times that same quantity. Subtract `g=.9531932` times the sum of the two zero determinants. The positive coefficient of `w` is `C=A−v(k−1)`. Substituting the upper bound on `w` gives the joint upper bound

```
O+ Σ_s Tr(N_s K_s),
O=A(ℓ+a²y²)−Uℓ²−v[1−k³+p³+q³+(1−k)a²y²]
  +g(k−1)H+C[pq+1.03⁴ f²/9],
N11=(1−s)²[A−v(1+s)−gk],  N22=(k+s)²[A−v(s−k)+g],
N12=ga y(1−s)(k+s).
```

To use the *shared* budget, fix `r=.7173` and `e=(r,1)/√(1+r²)`, `h=(1,−r)/√(1+r²)`. Set `hh=(1+r²) hᵀNh`, `pp=(1+r²)eᵀNe`, `ph=(1+r²)eᵀNh`. For each `s` the checker proves `hh<0`. Then `N_s ≤ u_s eeᵀ` for `u_s=(pp−ph²/hh)/(1+r²)` by a two-by-two Schur test. Each `u_s>0` since `(N_s)22>0`. The trace sum is at most `f max(u_p,u_q)`, not the sum of two separate full budgets. For **each** index the exact checker verifies `hh[(1+r²)O+f pp]−f ph²>0`, i.e. `O+f u_s<0`. This finishes the bound. The two polynomials have multidegrees `(3,3,1)` and `(7,7,5)` and positive Bernstein covers of 1 and 54 leaves, respectively. Compactness gives strictness for the maximum itself. No neighborhood radius or asymptotic remainder is used.

Run `python3 joint_four_bound.py` with SymPy. Rational arithmetic handles interpolation, Bernstein basis inversion and all subdivisions. A datum still lost here is the **complex off-diagonal Schur equation**: only its determinant and the two diagonal equations were used. Also, the determinant-magnitude estimate need not be saturated by the same weak coupling matrices that maximize the trace sum. The ceiling cannot be identified with an attainable four-mode configuration.
