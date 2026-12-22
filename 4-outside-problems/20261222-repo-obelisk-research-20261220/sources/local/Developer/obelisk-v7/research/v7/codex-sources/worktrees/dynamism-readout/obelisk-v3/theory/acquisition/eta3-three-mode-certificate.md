---
title: Certified Three-Mode Full-Pair Optimum Enclosure at Diameter Three
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/three-mode-threshold.md
  - engine/coherent_bridge/verify_eta3_three_mode.py
---

# A fixed-gap comparison threshold

At zero coupling, for the full-pair objective and diameter **at most** three, the maximum `F3` over all complex orthonormal ports in three dimensions satisfies

```
10.001174053854020 < F3 < 10.001174053854021.
```

Both endpoints are exact rationals. Compactness after centering `G` ensures a maximum. Adding an unused coordinate covers smaller dimensions. This is not an upper bound in dimension four. The [checker](../../engine/coherent_bridge/verify_eta3_three_mode.py) independently verifies the lower witness and upper certificate; it requires Python and SymPy but no optimizer.

## Upper bound: retain both the complex cycle and the common power

Use the [three-mode response basis](three-mode-threshold.md): after a possible sign flip, `D=X/‖X‖=diag(1,−r,r−1)`, `0≤r≤1/2`. Set `a=1+r`, `b=2−r`, `c=1−2r`, `p=r(1−r)`, `ℓ=1−p`. Center the generator to norm at most `3/2` and rephase so `G13=iy`, `0≤y≤3/2`. Let `u=|G12|²`, `z=|G23|²`, `k=Re(G12 G23)`, `K=[[u,k],[k,z]]`, `f=9/4−y²`. No restriction on the generator's middle eigenvalue, diagonal, or port phases is imposed. The norm budget yields `0≤K≤fI`, including `f=0`.

Put `U=D+i[G,D]`. Its determinant vanishes, and its invariants give

```
E=(1−r)a²u+rb²y²−c²z,       0=p+E−2abc yk,
d=Tr(U²)/2=ℓ+a²u+b²y²+c²z,  j=Tr(DU²)=3p+E.
```

For the last identity, the diagonal cubes sum to `3p`, and edge `ij` contributes `(Dii+Djj)(Dii−Djj)² |Gij|²`. Since `T=U/√d` and `P=T²`, the full readout is `4d²/(4ℓ²d+j²)`; dropping `j²` would certify a different problem.

Take exact `Q=10.001174053854021`, `t=0.005023387696625173`, `g=0.953193199091722332`. Completing a square gives `j²/d ≥ 2tj−t²d`. It suffices to prove

```
(1+Qt²/4)d − Qℓ² − Qtj/2 − g(p+E−2abc yk) < 0.
```

The last term is identically zero on admissible drives. With `A=1+Qt²/4`, `λ=Qt/2+g`, the left side is `O+Tr(NK)` where

```
O=A(ℓ+b²y²)−Qℓ²−(3Qt/2+g)p−λrb²y²,
N11=a²(A−λ(1−r)),  N22=c²(A+λ),  N12=N21=gabc y.
```

Over **all** contractions `0≤K≤fI`, the maximum of the trace term is `f` times the sum of the positive eigenvalues of `N`. So it suffices to check `−O>0`, `−O−f Tr N>0` and `−OI−fN` positive definite. For the last test use its first principal minor and determinant. These four strict polynomial inequalities depend only on `r,y`; the coverage is an upper relaxation, not a claim that every contraction is attained.

Set `r=R/2`, `y=3Y/2`. On the entire closed unit square, the checker converts the four polynomials to tensor Bernstein form, clears a positive common denominator, and bisects alternately in `R,Y` by exact integer de Casteljau subdivision. Positive coefficients on a leaf imply strict positivity there by the partition of unity. The four complete covers have respectively `12,12,12,92` leaves, with maximum depths `11,11,11,50`. The multipliers may be found numerically; their origin is not an assumption of the proof.

## Lower bound: an actual configuration

Use energies `0,3/2,3`. The checker supplies three Gaussian-integer vectors `v,b,w`. Set `A₀=proj(v)`, `B₀=proj((I−A₀)b)`, `T=A₀−B₀` and `P=A₀+B₀`. This gives exact signed orthogonal ports. In the energy basis compute `Xij=Tij/(1+i(θi−θj))`; use the single direction `w` as a lower bound on the operator norm. The resulting full-pair Rayleigh ratio is rational and exceeds the lower endpoint by an exact rational comparison. Its decimal begins `10.001174053854020231201`. The floating stationary candidate, the exact Rayleigh lower bound and the global upper bound play different roles; none alone determines unrestricted optimality.
