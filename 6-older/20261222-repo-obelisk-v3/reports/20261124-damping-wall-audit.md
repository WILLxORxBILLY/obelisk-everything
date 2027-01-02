# Independent audit of the dimension-free damping wall

**Verdict, November 24, 2026. Proved as written.** Theorem 4l gives

$$
\limsup_{g\uparrow k_0}\mathcal L(g)\le 5(1+\eta^2)
$$

for the contrast-only local asymptotic reading-count ratio, including optimization over unit readouts. The finite-dimensional leak-wall proof task is closed. [Theorem and claim map](../theory/acquisition/coactivity-overhead-bound.md)

## Claim and assumptions

Fix a finite dimension, orthonormal complex ports `e,f`, and a Hermitian `H` of spectral diameter at most `2h`. The damping is `K_g=k₀I−g(efᴴ+feᴴ)`, with `k₀>0`, positive baseline covariance scale `c_base`, and isotropic drive `2k₀c_base I`. Take the limit from the stable side with the model fixed. The bound holds for every nonnegative detector noise ratio and its infinite-noise endpoint. Here `η=h/k₀`.

A fresh reviewer received only the claim and frozen primary sources in a separate context. The reviewer reconstructed the proof, inspected the checker predicates and reported **proved as written**. A separate replay ran the frozen checker. Both used the full complex model of 4f.

## Closing implications checked

| Obligation | Audit result |
| --- | --- |
| Normalization and soft direction | **Passed.** Rescale the Hamiltonian and coupling by `k₀`, and the covariance by `c_base`. At the stable wall `A=K+iH`, `AC+CAᴴ=2I`, and `Ku=0` for the same unit vector `u=(e+f)/√2` throughout. Centering `H` gives `‖H‖≤η`. |
| Forward and inverse moments | **Passed.** Sandwich the stationary equation and `ZA+AᴴZ=2Z²`, `Z=C⁻¹`, with that single `u`. The commutator bound gives `1≤η√Var_u(C)` and `μ²+σ²≤ησ` for `μ=⟨Z⟩_u`, `σ²=Var_u(Z)`. Completing the square gives `μ≤η/2`. |
| Positive spectral identity | **Passed.** Write `c=λ_max(C)`, `a=1/η`, `d=⟨C⟩_u`. The spectral term expands to `−⟨C²⟩+(c+2a)d−2ca−a²+ca²μ`. Adding the other three terms of 4l leaves `c²/4−c/(2η)−1/η²`. The spectral term is nonnegative on each eigenspace, and the other terms are a square and the two moment slacks. Thus `ηc≥1+√5` on the stable wall. The invariant soft mode, including `η=0`, is handled separately by 4f. |
| Physical margin | **Passed.** The exact remainder is `E−E_m=(R/2)(Tr Δ_m)I−Δ_m`, with `Δ_m=JᵐW(Jᴴ)ᵐ≥0`. Its least eigenvalue is `(R/2)Tr Δ_m−λ_max(Δ_m)≥0` since `R=√(5(1+η²))>2`. The final certificate bounds the physical `Rq′I−D` directly. Its chord branch uses `vI−C²/2>0` before inversion. The trace bound of one for the positive congruence implies the required matrix order. |
| Interval arithmetic | **Passed.** On each closed box the new exclusion applies the necessary condition to the upper bound `p=η_max(1+y_max)`. The square-root enclosures and all lower bounds on `N,w,B₂` round outward. Expanding the chord inequality in `s=w−w₀≥0` gives the implemented quadratic with positive leading coefficient. A positive constant and either a nonnegative linear lower coefficient or a strictly negative discriminant suffice on the entire ray. Each rejected box is bisected into two closed children; an unresolved depth limit raises an error. |
| Endpoint reduction | **Passed.** The new cover includes both ends of `[1/2,3/2]`, `0≤b≤1/2`, and `0≤y≤13`. For `y≥13`, `2+4/y<√(5(1+η²))` on this interval. Theorems 4f and 4j cover the other diameters, 4h covers negative slopes and 4i covers zero noise. The singular invariant-soft-mode endpoint overheads tend to 1 and 4. For a fixed readout the positive noise multiplier `(m+ν)/(bᴴCb+ν)` has derivative of constant sign. Its two endpoints bound it before taking the supremum over readouts. |

The reviewer also obtained zero symbolic residual for the positive identity and all three coefficients of the half-line quadratic. As a separate normalization check, the exact two-mode case with unit off-diagonal Hamiltonian and damping eigenvalues zero and two gives `Var_u(C)=1`, `⟨Z⟩_u=1/2`, and `Var_u(Z)=1/4`, saturating both soft moment inequalities at `η=1`.

## Source fingerprints

The local checkout was based on `9ff9a88df10e114b3c2a930d96d7cfb4c8512ec8`. The SHA-256 values identify the uncommitted bytes used in the audit.

| Artifact | SHA-256 |
| --- | --- |
| [Theory note](../theory/acquisition/coactivity-overhead-bound.md), frozen before recording the verdict | `57c43b10b3ad0604231d6599cb9e5372c3af312f751cc564892f5752addc18d5` |
| Same note after updating only its §8 claim-map row | `0fd22bb311527e474860af9668177ddae4a47553ad99b0e47b537b77f982fb9a` |
| Theorem 4l and proof, identical in both files, from the opening `**Theorem 4l (` through its final ∎ inclusive, UTF-8 | `a5e24fa9244e01c2e131f4ed0ecb1e43198ece58d76749b8751eb19b68f97688` |
| [Exact checker and overhead tests](../engine/coherent_bridge/test_coactivity_overhead.py) | `f9f0e17d4c3b4272348e5a3d28e96069c5200896415dde60de781094f7af597d` |
| [Overhead evaluator](../engine/coherent_bridge/coactivity_overhead.py) | `eae1b76044eb1c98d57d1df0d79356d01dbf2c523d0990eea343d11943457f2d` |

## Verification receipt

The frozen replay imported the checker and evaluator from a temporary source copy and used the repository's virtual environment. The copy included both package initializers and `engine/coherent_bridge/bridge.py`. Runtime versions were CPython 3.12.16, NumPy 2.5.5, SciPy 1.18.1 and SymPy `1.15.0rc3.post81.dev0+ge3aef0df27.uninstalled`.

At 13:06:58 UTC the replay started the command below with the source copy as its working directory. It exited zero at 13:07:16 UTC. All 37 tests passed in 18.213 seconds with zero skips. The output SHA-256 is `140d8b4868efb5cc0d9b8a236d931a5a42e020940f1ae5a202c7f763eef44821`. [Verbose replay transcript](20261124-damping-wall-replay.txt)

```sh
/Users/will/Developer/obelisk-v3/.venv/bin/python -E -B -m unittest -v engine.coherent_bridge.test_coactivity_overhead
```

A second invocation observed the accepted boxes of the unmodified predicate in `GeneralCouplingTests.test_positive_infinite_noise_wall_interval_certificate`. For each terminal box it summed the product of its three rational side lengths and recovered depth from the power-of-two ratio of initial to terminal volume. Each sum equalled the full starting volume.

| Factor | Diameter interval | Inverse-moment exclusion | Terminal boxes | Maximum observed depth | Exact volume |
| ---: | --- | --- | ---: | ---: | ---: |
| 5 | `[3/2,15/4]` | off | 4,082 | 24 | `117/8` |
| 21/4 | `[1/2,3/2]` | off | 62,293 | 30 | `13/2` |
| **5** | **`[1/2,3/2]`** | **on** | **67,783** | **30** | **`13/2`** |

The focused replay passed in 13.813 seconds. The mathematical certificate consists of the inequalities on whole boxes, the exhaustive bisection, and the analytic endpoint and tail reductions.

After recording the claim-map and handoff closure, `.venv/bin/python -u tools/check.py` passed all six repository fast gates.
