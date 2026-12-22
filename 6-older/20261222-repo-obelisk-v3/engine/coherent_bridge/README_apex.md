# A in the engine: configuration

The supported realization of `A` (`[R-038]`; theory and proofs: [`apex-reference-extension.md`](../../theory/dynamics/apex-reference-extension.md) §7–8).

## Supported entry point

```python
from engine.coherent_bridge.apex_engine import ApexReference
from engine.coherent_bridge.obelisk_system import ObeliskSystem
from engine.coherent_bridge.constitutive_memory import ConstitutiveMemorySystem

ref = ApexReference(apex_alpha=-2.0,                       # declared by the domain's reference specification
                    provenance="where this value comes from", # required; never "fitted"
                    resolution=(8, 12), cutoff=(0.45, 0.9), window=200)
system = ObeliskSystem("A label", cells, roughness_scale="none", reference=ref)
memory = ConstitutiveMemorySystem("A label", cells, pairs, k0=..., memory_coupling=...,
                                  roughness_scale="none", reference=ref)   # port_basis defaults to "effect"
```

Runs that claim these A dynamics should pass `construction_audit(require_apex=True)`.

## Fields

| Field | Meaning |
|---|---|
| `apex_alpha` | The declared boundary parameter: `ψ = q/(Ωρ) + p + o(1)`, `p = apex_alpha · q`, `Ω = π(2 − √2)`, canon units. `inf` is the declared Friedrichs condition (`q = 0`). Fixed: never learned, fitted, transferred to another value or changed by any operation. |
| `provenance` | Required text naming the source of the value. |
| `resolution = (M, N)` | Interior regular modes `rⁿ cos/sin(nθ) P_k(2r²−1) P_l(2h−1)`, `n ≤ M`, `k + l ≤ N`. |
| `cutoff = (r1, r0)` | Cutoff of the apex singular mode `g = χ(ρ)/(Ωρ)`. In the continuum it does not enter `H_α` (analytic); at finite resolution the two tested cutoffs agree to the reported differences (measured, not a bound). |
| `window` | Declared state reduction: the `window` lowest eigenvectors of the resolved `H_A` outside the cell span (`None` keeps the full resolved space). Its error against the resolved space is measured in the theory note §7, separately from the resolved space's own error (§5); neither is a bound for arbitrary trajectories or learned operators. Choose it for the accuracy you claim. |
| `rank_tol`, `quadrature` | Numerical settings of the resolved Gram. On the reported checks, `1e-12`, `1e-14` and keeping every positive eigenvalue give the same readings to `≤ 1e-3`; that robustness is scoped to those checks. |

Not the same parameter: `ConstitutiveMemorySystem(memory_coupling=...)` (legacy name `alpha`) is the constitutive coupling `g(z) = a tanh z`.

## What changes in the state

- `system.dim = n_cells + n_interior`; `system.J` embeds cell coordinates; `system.P_c` is the cell-span projector, `system.Pi` the full support.
- `native_port`, `cell_port`, effects, `G_state` (native noise) are lifted; cell-coordinate inputs of length `n_cells` are lifted automatically.
- `activation()` adds `non_cell_intensity` and `non_cell_fraction = non-cell / total`. `fire_cell` can return the interior outcome; `observe(..., noncell_likelihood=...)` and `predict_categorical(..., q_given_noncell=...)` need the declared non-cell response.
- `ConstitutiveMemorySystem(k_perp=...)`: damping on the interior directions (default `k0`); `kappa_full = min(kappa, k_perp)`.
- `build_hamiltonian(residual=..., residual_bound=...)`: a residual needs a declared physical norm bound. Polynomial coefficients act on `H_A` (supported class: real polynomials of the principal operator plus bounded lifted terms; not arbitrary functions).
- `evolve(H=None)` uses `H_A` (legacy default: the bridge generator `S`).
- `state_dict()` / `from_state_dict()` save and continue the complete state; a mismatched reference is refused.
- `a_status()` reports the stages supplied / selected / installed / engaged (no `L1` value).

## Legacy configuration

`reference=None` is the historical cell-span engine (Friedrichs compression; `axiom` is identity metadata). It is kept unchanged for reproducing earlier results and does not qualify as using the implemented A dynamics.

## Not supported with the apex realization

`cylinder_twin_operators` (a legacy cell-span diagnostic; the twin has no apex) raises. The noisy-memory certificates require `k_perp == k0`.
