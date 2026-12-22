# Sharp full-pair theorem on the zero-response face, diameter three

On the ordered face `q=0, d=b`, including nonremovable configurations, the maximum equals the attained algebraic three-mode value `Q*`. The only equality configurations are the embedded stationary triple with an unused fourth generator eigenline as specified in `equality_embedding.md`. Up to symmetry its fourth centered energy is arbitrary in the closed interval `[−3/2,3/2]`. This theorem settles the face, not any open strip around it.

Here is the one-rectangle proof (`face_sharp.py`); `face_dual.md` and `face_dual.py` give a second proof on the larger initial localization. A contender at or above Q* must lie in the earlier residual face rectangle `r=b=d∈[.002,.0065], y∈[1.480,1.5]` by the previously certified strict comparison to the lower rational endpoint. There are no restrictions on where `(r,y)` lies within this rectangle. Include *all* completions. Write `k=1−r`, `a=(1+k)y`, `H=k+a²>0`, `f=9/4−y²`, `D=diag(1,−k,−r,0)`, `U=D+i[G,D]`, `B=U_{12,34}`. Let `J_p,J_0` be the two generator coupling columns and `K_p,K_0` their real two-by-two Grams. The shared real-vector pencil budget is `K_p+K_0 ≤ f I`. It is a necessary consequence of the original two full PSD pencils using a single Hermitian G; no choice of real diagonals has been made and no inverses of the PSD pivots are used.

Both diagonal drive Schur equations hold. In particular if `J_0=(u,v)`, then `2a Re(conj(u)v)=|u|²−k|v|²`. The complex off-diagonal equation fixes the actual weak edge, with `w=r²|G34|²=|det B|²/H` on this face. Consequently `w ≤ 2 f (1+r)² (|u|²+|v|²)/H` by complex column Hadamard and the two anchor row budgets. No phase alignment is assumed.

Use the same multipliers as the attained 3D certificate: in its contact rectangle use the exact algebraic `(Q,t,g)`, and outside it use its exterior rationals. Put `A=1+Qt²/4`, `v0=Qt/2`, `C=A+v0 r` and `den=ell²+j²/(4tau)>0`. In the tangent upper bound `A tau−Q ell²−v0 j`, subtract g times only the active weak-column Schur identity (zero). The constant `O` and its active two-by-two coefficient `N` are then *identically* the triple stationary coefficients, as checked symbolically. For the zero column the extra term is `(A−v0)|u|²+k²(A+v0 k)|v|²+Cw`. Let `e=(rho,1)/sqrt(1+rho²)` be the top unit eigenvector of N, eigenvalue lambda. Since the other eigenvalue is negative, `Tr(N K_p) ≤ lambda (f−eᵀK_0 e)`. The null diagonal equation gives exactly

```
eᵀK_0 e = [(rho²+rho/a)|u|² + (1−rho k/a)|v|²]/(1+rho²).
```

The rational outward checker encloses both multiplier triples and the whole rectangle at once. It proves that the resulting lambda charge minus **all three** extra terms exceeds `0.80 (|u|²+|v|²)` whenever this norm is nonzero. Thus for every feasible completion

```
(R−Q) den ≤ O+f lambda − 0.80 ||J_0||² − Q(j−t tau)²/(4tau).
```

The previously certified triple *envelope*, not merely the triple score, is strictly negative on the exterior at `Q0=10.001174053854020<Q*`. In the contact rectangle it is ≤0 at `Q=Q*` with equality only at the isolated stationary `(r*,y*)`. The defining polynomial and derivative equations and the radius `10^-38` isolating box are in `stationary.py`. Equality forces `J_0=0`, then `G34=0` by the full Schur equation since `r*>0`. Hence this line is unused by both ports and reduces G. Conversely every listed embedding attains Q*. This accounts for all 1,069 previously unresolved face leaves without removing any scalar box by tube containment.

**Physical bridge.** `face_metric_bridge.md` gives an all-completion sufficient test for containment in the established uniform physical tube, hence in the union of its separated/collision charts. It also exhibits a distinct feasible nonremovable completion at the EXACT same `(r*,y*)` which lies outside that tube. The analytic score bound above, not metric pruning, disposes of it.

Replay from the worktree root with assertions enabled and SymPy/mpmath installed: `D=lab/eta3-finite-challenge; python3 -B "$D/face_sharp.py"; python3 -B "$D/face_dual.py"; python3 -B "$D/face_metric_bridge.py" "$PWD"`. The last command also replays the stationary root and exterior certificate. This is an algebraic/interval certificate, not a Lean proof.
