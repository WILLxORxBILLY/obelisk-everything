# One sign ruled out globally; a certified two-sided band at the exact attained score

> [!NOTE]
> Proof stage artifact. For the complete proof of exact equality $F_4(3) = F_3(3) = Q^*$, see [`theory/acquisition/eta3-four-mode-equality.md`](../../../../theory/acquisition/eta3-four-mode-equality.md) (`[R-048]`).

Order p<q, set `b=1-k`, `p=-b-q`, `d=b+2q`. Use the complete zero-response face certificate and established physical equality tube. Result: **R<Q* for q>0 and for −6·10^-211≤q<0**. For q=0 the previous exact equality classification applies. No unrestricted upper endpoint is changed.

## Shared budget with the actual second column

All notation uses the full signed pair. Set `h=3/2`, `f=h²-y²`, `H=k+(1+k)² y²`, `A=1+Q*t²/4`, `v=Q*t/2`, `C=A+vb`, where `Q=Q*`, `t,g` are the exact `stationary.py` multipliers. Denote by `Aanc` the leading 2-by-2 block of `U=D+i[G,D]` and by `B_s=i diag(s-1,s+k) J_s` its cross column, with `J_s` the generator column restricted to the two anchors. Throughout,

```
s=B_s† Aanc⁻¹ B_s,    i d G34=B_p† Aanc⁻¹ B_q,
d² |G34|² = pq+|det B|²/H.
```

In particular the weak levels are **quadratic functions of the complex coupling columns**. Nothing sets either column to zero at small q. The physical generator satisfies both original common-diagonal PSD pencils. The shared real Gram budget is a necessary consequence, not a replacement for exact feasibility. `nonzero_stability.md` uses the same G again including its diagonals. No boundary points are removed by inverting a singular PSD pivot. Ordering gives d>0 on the remaining domain and H>0. The scalar comparison does not divide by d at all.

At fixed b,y use the face active coefficient N=N(−b,g) and its positive part L=N_+. With K_s=Re(J_s J_s†), define the nonnegative **actual unused budget**

```
S = tr[L(fI-K_p-K_q)] + tr[(L-N)K_p].
```

Write H3 for the stationary three-mode tangent envelope at these same coordinates, and Dscore=ell²+j²/(4tau). Using `nonzero_tangent.md`, before replacing its eigenvalue factors by coarse lower bounds the first two charges sum to **exactly S**. The common-power square stays present. On the entire localized box one has

```
(R-Q*) Dscore ≤ H3 − S − .55 ||J_q||² + 5.3 |q| − Q*(j−t tau)²/(4tau).
```

This bound is not a Taylor expansion. Indeed, subtract the two exact Schur diagonal identities with multipliers g and .6; include the term Cpq from the weak determinant. The scalar change at fixed b,y is exactly `(2Q*ell0−2vb)pq −Q*(pq)² + (.6−g)Hq`. The norm of each coefficient matrix changes by ≤4.4|q|; their total cost is ≤8.8 f|q| by the shared budget. The complex determinant costs <.05||J_q||² when the column is nonzero. These yield the stated one-sided remainder. For positive q, pq<0; the signed scalar saving dominates the matrix perturbation, and the `+5.3|q|` can instead be replaced by `−1.9q`. This establishes strict loss for the entire positive sign, without using the tube.

For the exact stationary multipliers the 3-mode envelope and its first derivatives vanish at `(b*,y*)`. A strict Hessian bound on a convex rectangle containing both that point and every residual scalar point gives `H3 ≤ −3[(b−b*)²+(y−y*)²]`. `nonzero_curvature.py` checks this directly against the stationary defining equations on the residual projection; `nonzero_tangent.py` covers even the initial localization rectangle with 64 boxes.

## Every nonlosing completion in the band enters the established tube

Suppose R≥Q*. With ε=|q| and D²=(b−b*)²+(y−y*)² the preceding estimate gives `3D²+S+.55||J_q||²≤5.3ε` (strict for ε>0 using the strict remainder). **This is conditional on nonloss**. Thus `E=max(D in sup norm, ε, sqrt(S), ||J_q||)` has `E²≤(106/11)ε` since ε<1 in localization. By `nonzero_stability.md`, at E≤10^-6 there is a single genuine embedding with generator and signed frame errors ≤3000E and ≤40000E. This includes |d1|,|d2|≤2E, |d3|≤60E, |G34|≤1500E from the exact complex Schur equation. The comparison uses s=d4 without restricting that energy away from collisions. The proof bounds the nonnegative pencil consequence `h²I−G²` on the moving active eigenvector and never assumes the free diagonals are zero. The inequalities control the physical, not just reduced, variables. At ε≤6·10^-211 the common bound is strictly below 10^-100 (exact rational check). In the input tube, equality only occurs at embeddings, which have q=0. Thus R≥Q* is impossible for every nonzero q in the closed band.

## Remaining domain and replay

Only `p<q<−6·10^-211` remains, with `.0005<d=b+2q<min(b,.0065)`, `.002<b<.014`, `1.480<y<1.5`, `b≤√10 d`, the prior common-power and weak-level localization and all earlier tree/complex box/tube exclusions. Moreover the displayed necessary deficit inequality applies with the retained square; in particular `||J_s||² < (106/11)|s|` for **each** s=p,q (relabel the two weak indices for this inequality). Keep both exact diagonal Schur identities, the complex forced edge and both common-diagonal pencils. These conditions only describe survivors, not winners. Equality off the face in this remaining domain is unresolved, as is strict improvement over Q*. Unrestricted `F3(3) ≤ F4(3) < 10.001416` is unchanged.

Replay from repository root with Python 3, mpmath and SymPy, without `-O`: see `NONZERO-REPLAY.txt` inside the distribution. All comparisons use the actual attained score with the original root isolation, not a finite precision decimal threshold.
