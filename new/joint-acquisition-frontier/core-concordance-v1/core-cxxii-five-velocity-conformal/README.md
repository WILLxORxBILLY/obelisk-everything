# CXXII — Five-velocity gravitational compass and the old null-vacuum conformal bridge

Historical sources: the [five-velocity gravity paper and replay contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-drive-obelisk/obelisk-v6-wt/minimum-recovery/gravity/README.md) explicitly assumes a known local Lorentzian inner product, infinitesimal geodesic separations, marked frames, known boosts, proper time and exact second derivatives of cosines. It proves four velocities give at most 17 independent angular readings, the listed five give 19, and one relative volume acceleration completes all 20 algebraic curvature coordinates. V6's [LorentzCone](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/LorentzCone.lean), [ConeField](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/ConeField.lean) and [NullVacuum](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/NullVacuum.lean) give an earlier bridge to conformal scale and the rational nine-null-direction Hessian theorem. The two previously established results need to be connected, not rederived as if new.

## Exact compatible ten-coordinate subproblem

In the restricted, conformally flat four-dimensional reading g=η/f², fix the local normalization f(0)=1 and first jet df(0)=0; f is positive near zero, η=diag(1,-1,-1,-1). Let H=D²f(0). Using the standard conformal Ricci law (or directly the Christoffel calculation below),

    Ric(0)=2H+η tr_η H,
    Scal(0)=6 tr_η H.

For any η-null vector k, Ric(k,k)=2 H(k,k). The original NullVacuum nine rational null directions are

    (1,±1,0,0), (1,0,±1,0), (1,0,0,±1),
    (5,3,4,0), (5,0,3,4), (5,4,0,3).

The first six observations determine all three H_0i and the three sums H_00+H_ii. The last three then determine H_12,H_23,H_31. The only invisible Hessians are H=cη. The scalar curvature reading is 24c on this kernel, so one additional scalar suffices. By dimension, ten independent scalar linear readings are necessary for arbitrary H. Thus the old null tests plus **one scalar curvature measurement** recover the entire conformally flat Riemann tensor at the event (Weyl=0 in this restricted model).

This complements, not replaces, the general 20-coordinate five-velocity compass. The complete curvature for an arbitrary metric has 10 Weyl and 10 Ricci degrees of freedom; the current restricted model has no Weyl part. We have not shown that this scalar curvature measurement is the same relative volume-acceleration observable as the original paper's 20th reading. Their equivalence would require the actual specified congruence and geometric map; the independent null/trace protocol has a different experiment.

## Why the cone alone cannot fix the physical curvature

For any symmetric rational H take f(x)=1+½ xᵀ H x, locally positive. Every resulting g has the same field of causal cones (even the same normalized metric and first derivatives at the event), but Ric(0)=2H+η tr_η H ranges over **all** symmetric covariant tensors: H=½(Ric−η Scal/6). Thus the old light-cone bridge and spinor equivariance do not determine the Ricci degrees by themselves. The former is substantive; the latter requires the actual dynamics or an event-scale measurement. The old vacuum null test forces H=cη, leaving the constant-curvature scalar free, exactly the historical cosmological-scale issue.

For a constant scaling g↦λ²g, the Levi-Civita connection is unchanged, the covariant curvature scales by λ², and components in an orthonormal frame scale by λ⁻². Thus a compass reconstructs the dimensioned curvature only after the physical length/time calibration specified in the older experiment. Dimensionless square cross-ratio/temperature (CXIX) cannot supply it for free.

## Replay and exact scope

For g=η/f² the Christoffels are Γ^a_bc=−(δ^a_b f_c+δ^a_c f_b−η_bc η^ad f_d)/f. At the origin Γ=0. Differentiating gives exactly the stated Ricci expression in the standard Riemann sign convention used in the replay. The accompanying SymPy script checks it for a generic ten-variable symmetric H, and independently verifies the rank-9 null map, its one-dimensional kernel, and rank-10 augmented map with determinant 10871635968 in the specified Hessian coordinate order. This is algebraic replay of a standard conformal identity and the exact linkage to the original compass, not a general gravitational dynamics theorem, new Lean compilation or measured spacetime experiment.

The next physical bridge is to express the original five-velocity readouts in the already derived cone-field/spinor coordinates under a measurable scale calibration, and identify the congruence-dependent volume reading relative to the Ricci trace. The historical 17/19/20 theorem remains intact.
