# The negative sector is strictly suboptimal: F4(3) = F3(3)

This is a hand proof with rational and outward interval checks, conditional only on the established localization, signed-column bounds, stationary certificate and face classification. Not a Lean theorem. Assume for contradiction a physical configuration in the remaining negative sector scores R≥Q*, where Q* is the isolated algebraic stationary value. Write p=−a, q=−c, d=a−c>0, b=a+c, k=1−b. Previous covers give b<.014, d<.0065, hence a<.01025; 1.480<y=|G12|<1.5. Both generator columns J_s satisfy ||J_s||²≤m0 |s|, m0=106/11, conditional on nonloss. All diagonals belong to one centered G with both hI±G PSD, h=1.5. Fix G12=iy. No inverse of these pencils is taken.

## 1. Reprice both Schur identities at the same multiplier

Use `nonzero_tangent.md` and `nonzero_band.py` with the original exact stationary t,g,Q=Q*. This time subtract g times BOTH diagonal Schur identities, not .6 times the second. Write e for the real unit positive eigenvector of the face N(−b,g), n=(e₂,−e₁); eigenvalues λ>3.5, μ<−1.7. Let f=h²−y², σ=f−Σ|eᵀJ_s|²≥0, β'_s=nᵀJ_s. The actual common-power cleared residual `(R−Q*)(ell²+j²/(4tau))` is at most

```
H3(b,y) − λσ − |μ| Σ|β'_s|² − Q*(j−t tau)²/(4tau) + K ac,
K=2Q* + 8.8 m0 + (1+Q*t²/4+Q*t*b/2)·1.03⁴ m0²/H < 117,
H=k+(1+k)²y².
```

Here is the cancellation. The scalar change from the face after including the `pq` part of the weak determinant is `(2Q*ell0−2vb)ac−Q*(ac)²`, v=Q*t/2; the linear-in-q multiplier difference is identically zero. The two matrices `N(−a,g),N(−c,g)` are compared to the **same** `N(−b,g)`; their norms of difference are ≤4.4c and ≤4.4a by the established derivative bound on the enclosing segment. Multiplying by their respective column budgets gives ≤8.8m0 ac. The remaining determinant costs ≤C·1.03⁴m0²ac/H by complex Hadamard. The face envelope is nonpositive at the exact multipliers on the residual rectangle by `nonzero_curvature.py`. Thus nonloss implies

```
3.5 σ + 1.7 (|β'_p|²+|β'_q|²) ≤ 117 ac.                     (1)
```

These estimates are after clearing the score denominator, not numerical gaps in R.

## 2. Keep the normalized complex mixed Schur entry

Put `D_s=diag(s−1,k+s)` and `B_s=iD_s J_s`. For u∈{a,c} independently rephase its weak coordinate so `J_{−u}/√u=α_u e+β_u n` with α_u≥0 (if zero the initial phase is arbitrary). Define the normalized **negative** Schur Gram `M_uv=−B_{−u}† Aanc⁻¹ B_{−v}/√(uv)` in that very same gauge. Diagonals equal 1 and `M_ac=−i d G34/√(ac)`; changing column phases changes G34 too. Since `det(Aanc)=−H<0`, `det M≤0`, so `|M_ac|≥1`. This alone does not control its real part.

The mixed form in (e,n) is the real matrix `−D_{−u} Aanc⁻¹ D_{−v}` expressed in that orthonormal basis. The checker encloses *both* off-diagonal coefficients independently by `.045` in magnitude, the ee coefficient by `.36` above and the nn coefficient between `−.37` and zero. This holds across the entire rectangle, including u≠v. From (1), `|β_u|²≤117·.01025/1.7<.85²`; the input column bound gives α_u≤√m0<3.11. The two diagonal equations now imply `1≤.36α_u²+.09α_u|β_u|`, hence **α_u>1.55**. Since the α's are real, the imaginary mixed product satisfies

```
|Im M_ac| ≤ .045·2·3.11·.85 + .37·117 b/(4·1.7).
```

Here `|β_a β_c|≤117√(ac)/(2·1.7)` by (1). The checker verifies that the square of this upper bound plus `.94²` is <1. Therefore `|Re M_ac|>.94`. No complex component of either column has been assumed zero apart from the two legitimate phase gauges.

## 3. A component of the same completed generator contradicts (1)

Test `L=h²I−G²` on `v0=(e₁,e₂,0,0)`. The two original pencils on the same G imply `0≤L≤h²I`. With `Ddiag=diag(G11,G22)` real, `v0†L v0=σ−||Ddiag e||²`; consequently `||Ddiag e||≤√σ` and `||Lv0||≤h√σ`. These include all singular cases. The fourth component of G²v0 is

```
J_q†Ddiag e + i y J_q†n + G43 √a α_a + G44 √c α_c.
```

In its imaginary part the last term and the α_c part of the first term vanish because the diagonals are real. Thus, putting `W=√a α_a |Im G43|`,

```
W ≤ h√σ + (y+√σ)|β'_q|,
W = (a/d)√c · α_a |Re M_ac| > (a/d)√c ·1.55·.94.
```

By (1), `√σ<.05`. Weighted Cauchy–Schwarz and `d²/a≤d<.0065` give the mutually incompatible bounds

```
W² / [(a/d)² c] ≤117·.0065·(1.5²/3.5+1.55²/1.7)<1.564,
W² / [(a/d)² c] >(1.55·.94)²=2.122849.
```

The divisions here are by strictly positive quantities on the open negative sector. This is a joint **necessary norm cost**, not sufficient feasibility inferred from a relaxation. It rules out every completion scoring ≥Q*. `negative_normalized.py` verifies the rational and outward interval constants on 64 boxes. `negative_normalized_alt.md/.py` give a second quantitative version using sharper column bounds instead of the mixed-Gram imaginary estimate.

Together with the established signs, strip and exterior results this excludes all nonembedded maximizers. Embedding gives the reverse inequality, so the exact maximum is Q*. Equality is exactly the family in `equality_embedding.md`: stationary active triple and signed ports, fourth generator eigenline unused with arbitrary centered energy in [−3/2,3/2], modulo the stated symmetries. This conclusion is specific to diameter 3 and dimensions 3 versus 4 for the full-pair objective.
