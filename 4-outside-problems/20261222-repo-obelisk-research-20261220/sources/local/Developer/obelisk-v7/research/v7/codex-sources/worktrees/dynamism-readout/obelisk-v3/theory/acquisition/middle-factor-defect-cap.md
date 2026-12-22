---
title: Middle-Factor Defect Cap on 1/2 < g < 1 (Loewner Sandwich, Universal State-Independent Lower Bound, and 2x2 Transfer-Function Reduction)
status: conditional-result
layer: acquisition
sources:
  - theory/acquisition/coactivity-overhead-bound.md
  - engine/coherent_bridge/test_middle_factor_defect.py
  - engine/coherent_bridge/test_coactivity_overhead.py
breaks_ceilings: []
---

# Middle-factor defect cap on `1/2 < g < 1`

The two-sided comparison `‖D‖_op ≤ g/4` holds in every finite dimension for `0 ≤ g ≤ 601/1000` (§8). The lower comparison holds through `g = 6−3√3` (Corollary 3a). The upper comparison above `601/1000` and the lower comparison above `6−3√3` remain open. The constant bound `1/4` and the soft-ancilla value `g²/(4(2−g))` are separate comparisons.

## 1. Exact reduction and Loewner sandwich

Keep the setup of [`coactivity-overhead-bound.md`](coactivity-overhead-bound.md) §5: `T = e f† + f e†` (`e ⊥ f` unit vectors), `K = I − g T ≻ 0` (`0 < g < 1`), `A = K + i H` (`H = H†`), Lyapunov operator `𝓛(X) = A X + X A†`, stationary covariance `C = 𝓛⁻¹(2 I)`, precision `Z = C⁻¹`, middle factor `M = Z − g ∂_g Z`, and defect `D = M − I`.

Write `C = I + 2 g S` and `P = 𝓛⁻¹(S K S)`.

**Proposition 1 (exact defect identities).**
```
𝓛(S) = T,        ∂_g S = S² + 2 P,        C D C = 4 g² (P − S²/2),        D = 4 g² Z P Z − ½ (Z − I)².
```

*Proof.* Since `A + A† = 2 K = 2 I − 2 g T`, subtracting `2 I` from `𝓛(I + 2 g S) = 2 I` gives `2 g 𝓛(S) = 2 g T`, hence `𝓛(S) = T`. Differentiating `A S + S A† = T` with respect to `g` (`∂_g A = −T`) gives `𝓛(∂_g S) = T S + S T`. Meanwhile,
```
𝓛(S²) = (A S + S A†) S + S (A S + S A†) − S (A + A†) S = T S + S T − 2 S K S,
```
so `𝓛(∂_g S − S²) = 2 S K S = 𝓛(2 P)`, giving `∂_g S = S² + 2 P` by stability of `A`. Substituting `C = I + 2 g S` and `∂_g C = 2 S + 2 g ∂_g S = 2 S + 2 g S² + 4 g P` into `C D C = C − C² + g ∂_g C` cancels the constant and linear terms and leaves `C D C = 4 g² (P − S²/2)`. Multiplying on both sides by `Z = C⁻¹` and using `2 g Z S = I − Z` yields `D = 4 g² Z P Z − ½ (Z − I)²`. ∎

**Corollary 2 (equivalent Loewner sandwich).** For every `0 < g < 1`,
```
‖D‖_op ≤ g / 4    ⟺    S²/2 − C²/(16 g)  ⪯  P  ⪯  S²/2 + C²/(16 g).
```

*Proof.* Congruence by `C ≻ 0` turns `−(g/4) I ⪯ D ⪯ (g/4) I` into `−(g/4) C² ⪯ 4 g² (P − S²/2) ⪯ (g/4) C²`. Divide by `4 g²`. ∎

**Eigenvector identity:** writing `Op = Z + (g/2) T`, `Δ = 2 ⟨v, Op v⟩ − 1`, and `π = ⟨v, Π v⟩` (`Π = T²`), on unit eigenvectors `v` of `D` with eigenvalue `λ`:
```
‖Op v‖² = (1 + λ) Δ + (g²/4) π.
```
Every such eigenvector has `Δ > 0`. Proposition 1 and F3 give `D ⪰ −(Z−I)²/2 ⪰ −g² I/2`, so `1+2λ > 0`. Cauchy–Schwarz gives `‖Op v‖² ≥ (1+Δ)²/4`. Substitution into the identity yields `2(1+2λ)Δ ≥ 1−g²π+Δ² > 0`.

## 2. Universal state-independent lower bound

**Theorem 3 (Universal lower bound).** For every finite dimension and every `g ∈ (0, 1)`,
```
λ_min(D) ≥ −c(g) = −(1 − √(1 − g²)) / 2.
```
Consequently:
1. For every `g ∈ (0, 4/5]`, `λ_min(D) ≥ −g / 4`.
2. For every `g ∈ (0, √3 / 2] ≈ (0, 0.8660]`, `λ_min(D) ≥ −1 / 4`.
3. `λ_min(D) > −g² / 2` strictly holds everywhere on `(0, 1)`.

*Proof.* For any shift `c ∈ (0, 1/2)`, define `Q_c = Op − (1 − c) I`. For every unit vector `v`,
```
E_c(v) := ‖Op v‖² − (1 − c) Δ − (g²/4) π = ‖Q_c v‖² + c(1 − c) − (g²/4) π.
```
Choosing `c(g) = (1 − √(1 − g²)) / 2` satisfies `c(1 − c) = g²/4`. Since `π = ⟨v, T² v⟩ ≤ 1`,
```
E_c(v) = ‖Q_c v‖² + (g²/4) (1 − π) ≥ 0
```
for *every* unit vector `v`. On an eigenvector `v` of `D` with `D v = λ v`, the exact eigenvector identity gives `E_c(v) = (λ + c(g)) Δ`. Since `Δ > 0`, dividing by `Δ` gives `λ ≥ −c(g)`.

Evaluating `c(g)`:
- `c(4/5) = (1 − 3/5)/2 = 1/5 = (4/5)/4`. For `g ≤ 4/5`, `c(g) ≤ g/4`, so `λ_min(D) ≥ −g/4`.
- `c(√3/2) = (1 − 1/2)/2 = 1/4`. For `g ≤ √3/2`, `c(g) ≤ 1/4`, so `λ_min(D) ≥ −1/4`.
- For all `g ∈ (0, 1)`, `c(g) < g²/2`, so `λ_min(D) ≥ −c(g) > −g²/2`. ∎

**Corollary 3a (lower side through `6−3√3`).** On a unit eigenvector of `D` with eigenvalue `−b < 0`, put `W=2(Z−I)/g+T` and `a=‖Wv‖`. Theorem 5 below gives `4b(1+g⟨W⟩)=g²(π−a²)`. The denominator is positive, so `a<1`. Since `π ≤ 1` and `⟨W⟩ ≥ −a`, we get `4b ≤ g²(1−a²)/(1−ga)`. Independently, Proposition 1 gives `8b ≤ g²‖(W−T)v‖² ≤ g²(1+a)²`.

If `b>g/4`, both inequalities require
```
a²−a+1/g−1 < 0,            a > √(2/g)−1.
```
There is no solution for `g≤4/5` by the discriminant. Above `4/5` the first condition requires `a < (1+√(5−4/g))/2`. This upper endpoint increases with `g`, while `√(2/g)−1` decreases. They coincide at `a=1/√3`, `g=6−3√3`. Hence `λ_min(D) ≥ −g/4` throughout the claimed interval. ∎

## 3. Exact 2×2 Pick–Nevanlinna transfer-function reduction

Split the Hilbert space into the 2D port plane `H_p = span{e, f}` and the `(n − 2)`-dimensional dark space `H_d = H_p^⊥`:
```
T = diag(T₀, 0),        K = diag(K₀, I_d),        K₀ = diag(1 − g, 1 + g),
A = [ K₀ + i H₀    i B   ]
    [   i B†     I_d + i H_d ]
```
Define the dark resolvent `R_d(ω) = (I_d + i H_d + i ω I_d)⁻¹`, the 2×2 positive-real transfer function
```
Σ(ω) = B R_d(ω) B†,
```
and the effective 2×2 port resolvent `R_eff(ω) = (K₀ + i H₀ + i ω I₂ + Σ(ω))⁻¹`.

Let `V(ω) = (A + i ω I)⁻¹ E_p = [ R_eff(ω);  −i R_d(ω) B† R_eff(ω) ]`.

Because `K` acts as `I` on the dark space, `R_d(ω₁)† + R_d(ω₂) = (2 + i(ω₂ − ω₁)) R_d(ω₁)† R_d(ω₂)`. Therefore, every operator in the problem (`S`, `C − I`, `P`, `D`) acts trivially on `(span{V(ω) u : ω ∈ ℝ, u ∈ ℂ²})^⊥`. On that span, their Gram structure depends on the arbitrary-dimensional dark space exclusively through `Σ(ω)` via the two 2×2 kernels:
```
G_I(ω₁, ω₂) = V(ω₁)† V(ω₂)   = R_eff(ω₁)† [ I₂ + (Σ(ω₁)† + Σ(ω₂)) / (2 + i(ω₂ − ω₁)) ] R_eff(ω₂),
G_K(ω₁, ω₂) = V(ω₁)† K V(ω₂) = R_eff(ω₁)† [ K₀ + (Σ(ω₁)† + Σ(ω₂)) / (2 + i(ω₂ − ω₁)) ] R_eff(ω₂).
```
Full resolvent identity: `R(ω₁) V(ω₂) = (V(ω₁) − V(ω₂)) / (i(ω₂ − ω₁))`.

This reduces the uniform cap across all finite dimensions `n` to a dimension-free statement on 2×2 Pick–Nevanlinna functions `Σ(ω) = ∫_ℝ dM(μ) / (1 + i(μ + ω))` (`dM ⪰ 0`).

## 4. Eigenvector commutator identity on `(4/5, 1)`

With `L = Z − I`, on a unit eigenvector `v` of `D`:
```
λ Δ = ‖L v‖² + g Re⟨L v, T v⟩.
```
Rewriting the precision equation `Z K + K Z + i [Z, H] = 2 Z²` in terms of `L` gives:
```
Z (L + g T) + (L + g T) Z = i [L, H].
```
Taking the expectation on `v` and substituting `λ Δ`:
```
(⟨L⟩ + g ⟨T⟩) + λ Δ = −Im⟨L_⊥ v, H_⊥ v⟩,
```
where `L_⊥ v = (L − ⟨L⟩ I) v` and `H_⊥ v = (H − ⟨H⟩ I) v`.

- If `L_⊥ v = 0` (zero-variance port ray), `(ℓ + 1)(ℓ + g ⟨T⟩) = 0`, forcing `ℓ = −g ⟨T⟩` and `λ = 0`.
- A nonzero defect eigenvalue therefore requires `L_⊥ v ≠ 0`. The diagonal lemma applies when `v` is an eigenvector of `Z`. On the optimizing soft ancilla, `‖L_⊥ u₊‖² = g²/16`.

## 5. Single-qubit Pauli mass invariant and exact spin Rayleigh quotient

Define the traceless Hermitian operator
```
W = (2 / g)(Z − I) + T = (2 / g) L + T.
```

**Theorem 4 (Single-qubit mean-square invariant).** In *every* finite dimension `n`, for *every* Hermitian `H` and *every* `g ∈ (0, 1)`:
```
Tr(Z) = n,        Tr(L) = 0,        Tr(W) = 0,        Tr(W²) = 2.
```
Consequently `‖W‖_op ≤ √(2(n−1)/n) ≤ √2`. The Frobenius identity says the whole matrix carries the mean-square of one Pauli. It does not by itself set the dark block to zero.

*Proof.* In the orthonormal eigenbasis `Z φ_j = ζ_j φ_j`, the Lyapunov equation `Z A + A† Z = 2 Z²` yields `2 ζ_j (1 − g ⟨φ_j, T φ_j⟩) = 2 ζ_j²`. Since `Z ≻ 0`, `ζ_j > 0`, dividing by `2 ζ_j` gives the diagonal lemma:
```
⟨φ_j, T φ_j⟩ = (1 − ζ_j) / g.
```
Summing over `j = 1, …, n`:
```
Tr(T) = (n − Tr(Z)) / g.
```
Since `T = e f† + f e†` is rank 2 and traceless (`Tr(T) = 0`), this forces `Tr(Z) = n`, so `Tr(L) = Tr(Z − I) = 0` and `Tr(W) = 0`.
Next, write `R = (g/2) W = L + (g/2) T`. In terms of `L`, the Riccati equation reads
```
L² + L + g T + (g/2) (L T + T L) = (i/2) [L, H].
```
Taking traces: `Tr([L, H]) = 0`, so `Tr(L² + g L T) = −Tr(L) = 0`. Now expanding `Tr(R²)`:
```
Tr(R²) = Tr(L² + g L T) + (g²/4) Tr(T²) = 0 + (g²/4) · 2 = g² / 2.
```
Therefore `Tr(W²) = (4 / g²) Tr(R²) = 2`. ∎

**Theorem 5 (Exact eigenvector spin Rayleigh quotient).** On every unit eigenvector `v` of `D` with eigenvalue `λ`, with port mass `π = ⟨v, T² v⟩ ∈ [0, 1]` and `Δ = 1 + g ⟨v, W v⟩ > 0`:
```
λ (1 + g ⟨W⟩) = (g² / 4) (⟨W²⟩ − π),
```
or equivalently:
```
λ / (g / 4) = g (⟨W²⟩ − π) / (1 + g ⟨W⟩).
```
Consequently:
```
‖D‖_op ≤ g / 4    ⟺    ⟨W²⟩ − ⟨W⟩ − π ≤ 1/g   and   ⟨W²⟩ + ⟨W⟩ − π ≥ −1/g.
```

*Proof.* From `Op = I + (g/2) W` and `Π = T²`, `‖Op v‖² = 1 + g ⟨W⟩ + (g²/4) ⟨W²⟩ = Δ + (g²/4) ⟨W²⟩`. Substituting into the exact eigenvector identity `‖Op v‖² = (1 + λ) Δ + (g²/4) π` and subtracting `Δ + (g²/4) π` yields `λ Δ = (g²/4) (⟨W²⟩ − π)`. ∎

**Sharpness and saturation:** On the soft ancilla `h = (2 − g)/2`, both extreme eigenvectors have `⟨W⟩ = −1/2` and `⟨W²⟩ = 1/2`:
- Dark mode (`π = 0`): `⟨W²⟩ − ⟨W⟩ − π = 1/2 − (−1/2) − 0 = 1 ≤ 1/g`, yielding `λ = +g² / (4(2 − g))`.
- Port mode `u₊` (`π = 1`): `⟨W²⟩ + ⟨W⟩ − π = 1/2 + (−1/2) − 1 = −1 ≥ −1/g`, yielding `λ = −g² / (4(2 − g))`.

Both forms meet `±1/g` asymptotically as `g → 1⁻`, with ratio `g / (2 − g) → 1`.

## 6. 5D extremal dark-mode analysis at `g = 0.51`

Numerical multi-start search on `[0.50, 0.70]` locks onto a 7-real-parameter chiral family in dimension 5:
```
H = [  0,   i p,  r₀, r_s,  0  ]
    [−i p,   0,   q₀, q_s, i q_a]
    [ r₀,   q₀,   0,   0,   0  ]
    [ r_s,  q_s,  0,   0,   α  ]
    [  0, −i q_a, 0,   α,   0  ]
```
with `(p, r₀, r_s, q₀, q_s, q_a, α) ≈ (−0.1355, 0.5850, 0.5655, 0.5939, 0.2479, 0.9649, 1.1856)`.
At `g = 0.51`:
- `‖D‖_op ≈ 0.044949`, compared to ancilla envelope `0.043641`, `g/4 = 0.127500`, and `1/4 = 0.250000`. The ratio to `g/4` is only `0.352543`.
- The extreme eigenvector has port mass `π = 0.985319` and dark mass `1 − π = 0.014681`.
- Block norms: `‖P_port D P_port‖ ≈ 0.044028`, `‖P_port D P_dark‖ ≈ 0.020510`, `‖P_dark D P_dark‖ ≈ 0.031427`.
- Dark mixing shifts that searched eigenvalue by about `0.000921`. This is one family at one coupling. It is not a bound on every dark perturbation.

## 7. High-gauge search, not a proof

For `g ≥ 0.765`, multi-start search in dimensions 3–6 returns the soft ancilla, and the transverse curvature there is negative, so that point is a local maximum. Its value is `g² / (4(2 − g))`, which is strictly below `g/4`. A local maximum does not rule out another critical point. `‖D‖_op ≤ g/4` is not proved on `[0.765, 1)`.

## 8. Two-sided cap through 601/1000

**Theorem 6.** For every finite-dimensional symbol and `0 ≤ g ≤ 601/1000`, `‖D‖_op ≤ g/4`.

*Proof.* At zero coupling `C=Z=I`. For positive coupling Theorem 3 gives the lower side on this interval. Write `c=(1−√(1−g²))/2`. In an orthonormal eigenbasis of `D`, use `w_i, q_i, p_i` for the expectations of `W, W², Π`. Theorem 5 gives, for an eigenvalue `−b < 0`,
```
‖(gW+2bI)v_i‖² = g²p_i − 4b(1−b).
```
Since `b ≤ c` and `4c(1−c)=g²`, we have `b ≤ c p_i`. Thus the negative eigenvalue magnitudes sum to at most `2c`. This uses the total port mass `Tr Π=2` only once.

Suppose that the largest eigenvalue `λ` exceeds `g/4`. Set `E=D/λ=E₊−E₋` with positive and negative parts on orthogonal subspaces. Let `v` be a unit eigenvector of `E` with eigenvalue one. Write
```
m = Tr E₋ = Tr E₊,    s = Tr E₋²,    h = Tr(W E₋) = Tr(W E₊),
w = ⟨v,Wv⟩,           q = ⟨v,W²v⟩,   k = 1000/601,    r = 669/1000.
```
The trace equalities follow from `Tr D=0` and `Tr WD=0` by differentiating `Tr W²=2`, since `W′=−2D/g²`. All negative magnitudes of `E` are at most `4c/g = 2g/(1+√(1−g²)) ≤ r`, since `601/1000 ≤ 4r/(4+r²)`. Their sum lies in `[1,2r]`. In particular there are at least two. If the two largest are `b₁ ≥ b₂`, then
```
s ≤ r²+(m−r)²,                 s ≤ r²+(m−r)b₂.                         (8.1)
```
The first maximum is obtained by concentrating mass `m` into entries `r, m−r`. For the second use `s ≤ b₁²+(m−b₁)b₂`, increasing in `b₁ ≥ b₂`.

Let `P₋` project onto the negative eigenspace. Sum Theorem 5 there, using `Δ_i>0` and `4λ/g > 1` to get
```
Tr(P₋W²) ≤ 2 − m/g − h ≤ 2 − km − h.
```
Cauchy–Schwarz yields `h² ≤ s Tr(P₋W²)`. Completing a square gives a second estimate:
```
h²/s + h + km − 2 ≤ 0,       ‖(W+E₋/2)P₋‖_F² ≤ 2−km+s/4.             (8.2)
```

In the span of eigenvectors for `b₁,b₂`, choose a unit vector `u` orthogonal to the positive port `u₊`. Then `Tu=−P_h u` where `P_h=u₋u₋†`. Proposition 1 implies `D ⪰ −g²(W−T)²/8`, so `‖(W−T)u‖² ≥ 8λ b₂/g² ≥ 2k b₂`. Put `a=(b₁+b₂)/4 ≤ 1/2`. On this two-dimensional subspace `‖(E₋/2−aI)u‖ ≤ (b₁−b₂)/4`, and `‖aI−P_h‖=1−a`. Consequently `‖(T+E₋/2)u‖ ≤ 1−b₂/2`. Subtracting this vector from `(W+E₋/2)u` and using (8.2) gives
```
√(2k b₂) ≤ √(2−km+s/4) + 1−b₂/2.                                    (8.3)
```

Now split off `v` from the matrix `W`. The identity `Tr W²=2` gives `2q=2+w²−‖W|_{v⊥}‖_F²`, where the last matrix is the compression. Its negative-space block has squared Frobenius norm at least `h²/s`. Its block on the other positive directions has squared norm at least `(h−w)²/(m−1)²`, by Cauchy–Schwarz against `E₊−vv†`, whose Frobenius norm is at most its trace `m−1`. Maximizing the resulting quadratic upper bound on `q−w` over real `w` gives, with `V=(m−1)²<1`,
```
q−w ≤ G(V,s,h) = 1 + (h²−2h+V)/(2(1−V)) − h²/(2s).                   (8.4)
```
At `m=1` we have `w=h` and the same formula follows directly. But on `v`, Theorem 5 and `4λ/g>1` require `q−w > 1/g + ⟨v,Πv⟩ ≥ k`.

The following finite rational check gives `G<k` throughout (8.1)–(8.3). Partition `[1,2r]` into 256 equal closed intervals `[l,u]`. Start with the upper bound `S=r²+(u−r)²` for `s`. If `d=2−kl+S/4<0` discard the interval. Otherwise (8.3) bounds `b₂` by the largest `b ∈ [0,r]` satisfying `2kb ≤ (1+√d−b/2)²`, or by zero if no positive value is feasible. The left side increases and the right side decreases on this interval. Use 18 bisections keeping the upper endpoint, then tighten `S` with the second bound in (8.1). Repeat twelve times.

For the final `S`, replace `h²/s` in (8.2) by the smaller value `h²/S` and `km` by `kl`. Completing the square in this relaxed inequality bounds `h` between `−S/2 ± √(S(2−kl+S/4))`; a negative radicand excludes the interval. The function `G` increases weakly in both `V` and `s` at fixed `h`. Substitute `V=(u−1)²` and `s=S`. On every retained interval `S<1−V`, so the maximum in `h` is at `−S/(1−V−S)` clipped to the stated interval. All 256 comparisons give a strict upper bound below `1000/601`. The exact checker `test_quarter_cap_601_over_1000_certificate` in [the coactivity tests](../../engine/coherent_bridge/test_coactivity_overhead.py) uses fractions and rounds each square root upward to the next multiple of `10⁻⁸`. Thus the finite comparisons cover every real parameter in the intervals. The matrix reductions here are written proofs and the finite cover is checked in Python. This contradicts (8.4) and the required `q−w>k`. ∎

## 9. Remaining comparison and a failed strengthening

The upper side remains open on `(601/1000,1)` and the lower side on `(6−3√3,1)`. For the directional result, let `A†w=aw` with unit `w`, subtracting a scalar from `H` to make `a=1−g⟨w,Tw⟩` real. Then `u=aCw−w=(aI−A)(aI+A)⁻¹w` is orthogonal to `w` and has norm at most one by accretivity. Testing the derivative Lyapunov equation on `w` gives
```
⟨Cw,D Cw⟩/‖Cw‖² = (g Re⟨Tw,u⟩−‖u‖²)/(1+‖u‖²).
```
For `u ≠ 0` let `x=u/‖u‖`. Since `(A+aI)u=2g(T−⟨w,Tw⟩I)w`, the quotient equals `−(g/2)(⟨w,Tw⟩+⟨x,Tx⟩)‖u‖²/(1+‖u‖²)`. The trace of `T` on an orthonormal pair lies in `[−1,1]`, proving the directional `g/4` bound, also immediate when `u=0`. On the optimizing soft ancilla the top eigenvector of `D` becomes orthogonal to all these directions in the wall limit. The cross terms still matter.

The proposed stronger lower comparison `⟨W²+W−Π⟩ ≥ −1` on every `D`-eigenvector is false. Take `g=4/7`, `T=diag(1,−1,0)` in the port eigenbasis, and
```
        ⎛   0     5/3   −1/5 ⎞
iH  =   ⎜ −5/3     0      1  ⎟.
        ⎝  1/5    −1      0  ⎠
```
Let `J=[(I+74D)(I−60D)]²`. This positive matrix commutes with `D`. The two rational Lyapunov solves give
```
Tr[J(I+W²+W−Π)] / Tr J
= −1109673872993760513354185516471431786210209599
   / 2981257553607375014927056463338129270614589387201 < −1/3000.
```
The left side is a convex combination of diagonal entries in a `D`-eigenbasis, so at least one eigenvector violates the stronger comparison. The requested bound holds on this symbol: `Tr D² = 1547763475906390060800/3275473665505602586264801 < (g/4)²`. The test `test_stronger_unit_spin_comparison_fails` checks both statements using exact rational matrices.

The proofs and checkers above concern the middle factor. The frequency-kernel reduction in §3 and the numerical searches in §§6–7 retain their stated scopes.
