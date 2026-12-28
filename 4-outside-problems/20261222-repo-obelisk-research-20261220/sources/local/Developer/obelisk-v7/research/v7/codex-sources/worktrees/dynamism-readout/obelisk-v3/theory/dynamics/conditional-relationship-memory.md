---
title: Conditional Relationship Memory (A Third Memory Shifts a Pair, and the Triple Intensity Reads the Loop)
status: proved-theorem
layer: dynamics
sources:
  - theory/dynamics/mediated-relations-and-reflection-memory.md
  - theory/dynamics/stationary-identifiability-and-loop-sign.md
  - theory/DEAD_ENDS.md
  - engine/coherent_bridge/constitutive_memory.py
  - engine/coherent_bridge/conditional_relationship_protocol.py
  - engine/coherent_bridge/test_conditional_relationship.py
  - lab/conditional_relationship_write/results.json
breaks_ceilings: []
---

# Conditional Relationship Memory

**Plain words.** One retained relationship can be moved by the other two, and the shift is still there after the expressed field returns to zero. That is a real conditional coupling. It is not the same fact as a loop sign, which three independent memories already store, and it is not a three-body force in the field.

The existing one-edge memory already does the write–return–probe test for a single relationship. Lemma A2 and Theorem A3 of [`mediated-relations-and-reflection-memory.md`](mediated-relations-and-reflection-memory.md): the configurations `(q, z) = (0, ±1)` agree in `q` and disagree in the later cross-response. The loop sign `χ` of a pairwise triangle is already identified from the three pair marginals under one frozen Gaussian law, by precision inversion ([`stationary-identifiability-and-loop-sign.md`](stationary-identifiability-and-loop-sign.md)). The parity law below is the existing `order3-non-pairwise` ceiling, not a new obstruction.

## 1. The third memory moves the pair

Keep the double well the engine already uses, `U(z) = (z² − 1)²/4`, on three relationship coordinates `z₁₂, z₂₃, z₃₁`. Add one bounded product,

```
V(z) = Σ_e U(z_e) − γ tanh z₁₂ tanh z₂₃ tanh z₃₁.
```

Gradient descent, with the field quiet, is

```
ż₁₂ = z₁₂ − z₁₂³ + γ sech²(z₁₂) tanh z₂₃ tanh z₃₁,
```

and the same with the indices cycled. The mixed derivative

```
∂²ż₁₂ / ∂z₂₃ ∂z₃₁ = γ sech²(z₁₂) sech²(z₂₃) sech²(z₃₁)
```

is nonzero wherever `γ ≠ 0`. The product of the three hyperbolic tangents is unchanged by a node sign flip `z_ij ↦ s_i s_j z_ij`, `s_i = ±1`, and the force transforms by the same factor as the coordinate, so the gauge of [`stationary-identifiability-and-loop-sign.md`](stationary-identifiability-and-loop-sign.md) still holds.

`|tanh| ≤ 1`, so `V ≥ −|γ|`. Each well goes to infinity with `|z|`, and the sublevel sets are bounded. The product does not replace the wells.

**The corners are equilibria only at `γ = 0`.** At `(1, 1, 1)` the product term contributes `γ sech²(1) tanh²(1) ≠ 0`. What survives is a pair of gauge classes, labeled by the loop sign `Π_e tanh z_e`.

**Theorem (conditional resting value).** For the quiet vector field above, each loop sign has a symmetric equilibrium in which the three coordinates have equal magnitude `r_σ(γ)`, `σ = ±1`, with `r_σ(0) = 1` and

```
r'_σ(0) = σ sech²(1) tanh²(1) / 2.
```

The representative with `z₁₂ > 0` therefore has

```
tanh r₊(γ) − tanh r₋(γ) = γ sech⁴(1) tanh²(1) + O(γ²).
```

Both branches are locally stable for every sufficiently small `|γ|`. A later probe of the single expressed pair, `q̇₂(0⁺) = α tanh(z₁₂) ε` with `q(0) = (ε, 0)`, differs between the branches by `α ε` times that gap.

*Proof.* Impose equal magnitudes and write the other two tangents' product as `σ tanh² z`. The scalar residual is `g_σ(z, γ) = z − z³ + γ σ sech²(z) tanh²(z)`. Then `g_σ(1, 0) = 0` and `∂g_σ/∂z(1, 0) = −2 ≠ 0`. The implicit-function theorem gives `r_σ` and the stated derivative. The Jacobian of the three-dimensional force at `γ = 0` and every corner `±1` is `−2 I`. It remains negative definite on a neighborhood of `γ = 0`, along the continued equilibria. The cross-velocity is the existing one-edge law with the continued value of `z₁₂`. ∎

At `γ = 1/5` the positive-loop magnitude is `1.02328280` and the negative-loop magnitude is `0.97443047`. The hyperbolic-tangent gap is `0.02055549`. The linear prediction `γ sech⁴(1) tanh²(1)` agrees through `2×10⁻⁴`. Both Jacobians are negative definite. The negative-loop branch is still stable at `γ = 1.25` and is unstable at `γ = 1.5`. That upper end is a numerical bracket, not a closed value.

So the answer to the target question, for this potential, is yes. After the expressed pair is returned to a probe `(ε, 0)`, the initial cross-velocity still carries the shift. The other two memories need not be expressed while that probe runs. Their resting values sit inside the product and hold `z₁₂` off the corner. Three independent wells (`γ = 0`) already store a loop sign, but they give every edge the same magnitude `tanh 1`. The product term is what makes one edge's resting magnitude conditional on the other two.

This interaction is memory acting on memory. It is not an activation-gated field write. The double-well force `z − z³` already moves a quiet memory when `γ = 0`. The product adds a second quiet force. Field damping on the whole support is a separate condition, unchanged by the bound on `V`.

## 2. What a pairwise phase model cannot hold at once

On three phases, with `k` and `λ` toy strengths and not the reference `A`,

```
V = −k Σ_{i<j} cos(θ_i − θ_j) − (λ/3) Σ_i cos(2θ_i − θ_j − θ_k).
```

**Theorem (two arrangements).** Both the aligned point and the `120°` splay are critical points. On the plane orthogonal to a common rotation, the curvature is `3(k + λ)` at alignment and `3λ − 3k/2` at the splay. For `k > 0` and `λ > k/2` both are locally stable for the gradient flow. For `λ = 0` and `k > 0` the splay curvature is `−3k/2`.

*Proof.* At alignment, `cos(θ_i − θ_j) = 1 − (θ_i − θ_j)²/2 + O(4)`. On `θ₁ + θ₂ + θ₃ = 0` the sum of the three squared gaps is `3‖θ‖²`, so the pair term contributes the quadratic `(3k/2)‖θ‖²`. Its Hessian eigenvalue on that plane is `3k`. Each triple angle equals `3θ_i` on the same plane, and `−(λ/3) Σ cos(3θ_i)` contributes eigenvalue `3λ`.

At the splay the three pair gaps are `±2π/3` and `cos = −1/2`. The same expansion produces pair curvature `−3k/2`. Each triple angle differs from a multiple of `2π` by `3φ_i`, so the triple curvature is again `3λ`. The gradients vanish at both points by the same reduction. ∎

`dV/dt = −‖∇V‖² ≤ 0`. This is one potential on three phases. It does not say that every pairwise system fails, and it does not yet return an expressed configuration to a common value while a memory remains.

## 3. The reading that sees the loop, and the reading that does not

Let `a` be a zero-mean proper complex Gaussian in three coordinates, covariance `C`, intensities `I_i = |a_i|²`. Proper means the anomalous moments `E[a_i a_j]` vanish.

**Proposition (pair intensities miss the closure phase).** `E[I_i] = C_ii` and `E[I_i I_j] = C_ii C_jj + |C_ij|²`. In particular a sign flip of one covariance entry does not change any pair intensity moment.

*Proof.* The Wick pairing of `a_i a_i* a_j a_j*` has two surviving contractions. The contraction that pairs each amplitude with its own conjugate factors. The contraction that pairs across the two sites is `C_ij` times its conjugate. The anomalous pairing is zero. ∎

**Proposition (the two matrices).** Let both matrices have unit diagonal and off-diagonal magnitude `1/4`, the second with one edge negative. Both are positive definite, with eigenvalues `(3/2, 3/4, 3/4)` and `(1/2, 5/4, 5/4)`. Every mean intensity is `1` and every pair intensity product is `17/16`. The triple moments are `39/32` and `37/32`, so the third cumulants are `+1/32` and `−1/32`.

*Proof.* The first matrix is `(3/4)I + (1/4)11ᵀ`. The eigenvalues are immediate. The second characteristic polynomial is the same calculation with one sign reversed; the test records the spectrum through the exact triple moment below, and the pair formula above gives `1 + (1/4)² = 17/16`. The triple moment is the sum of the eight real monomials in `x_i² + y_i²`, each evaluated by Isserlis' pairing on the real covariance `Re(C)/2`. That finite sum is `39/32` and `37/32`. Subtracting `3·(17/16) − 2` leaves `±1/32`. ∎

The cumulant equals `2 Re(C₁₂ C₂₃ C₃₁)` on these two matrices. The full covariance already distinguishes them. The new fact is only that pairwise intensity readings do not. Scalar damping with isotropic noise forces `C ∝ I` (`gibbs-inverse-misses-noncommuting-coupling`, the commuting case), and then the cumulant is zero even if the constitutive loop is not. The probe that reads the conditional memory directly is the cross-velocity `α tanh(z₁₂) ε`, not the stationary intensity.

The binary parity `p_τ(s) = (1 + τ s₁ s₂ s₃)/8` has every mean and every pair moment equal to zero, and `E[S₁ S₂ S₃] = τ`. That is the `order3-non-pairwise` ceiling. It is also a mixture of eight hidden point masses, four of each parity, with weights `(1±τ)/8` on each atom. Each visible coordinate is a function of the hidden atom alone. A triple moment does not require a three-body force among the visible variables. It requires that the visible pairwise state is not the whole state.

## 4. Write, return, and one common probe

The product is the quiet force in `ConstitutiveMemorySystem`, under `loop_coupling`. Canon is unchanged. A quartic field term such as `Re(a_i² a_j* a_k*)` is not added, so the expressed state stays Gaussian and the pair stays linearly driven by a coefficient the memories set.

The protocol fixes one apex, `apex_alpha = -2`, the sensitivity value of [`apex-reference-extension.md`](apex-reference-extension.md) §5, and `γ = 0.2`. Six cells form three disjoint pairs, so a probe of one pair does not ride the other two. Both sectors start at the zero coherent state and at `z = 0`. The probed edge is held at the same coactivity `0.64`. The other two edges carry the loop. The field is driven back to that zero state and left there for time 3. The covariance stays at zero: the return error is below `10^{-21}`.

The probed coordinate then sits at `1.02338` on the positive loop and `0.97467` on the negative loop. The gap is `0.04871`. The symmetric equilibria of §1 are `1.02328` and `0.97443`. The same writes with `γ = 0` leave both probed coordinates at `1.000`, with a gap of `3.6×10^{-5}`. Resetting `z` to the start after the coupled write makes the two later probes agree exactly.

The common probe is the legal dual vector on the first pair, amplitude `1`. Its initial cross-velocity, the derivative of the drift the step integrates, is `0.771241` and `0.750749`. The gap is `0.020492`, equal to `tanh 1.02338 − tanh 0.97467`. The independent-well gap is `1.5×10^{-5}`. The reset gap is `0`. One step of size `10^{-6}` of the installed propagator reproduces these gaps. The absolute rate at that step still carries a common second-order piece from the apex, about `0.081`, and that piece cancels in the difference.

Preparation cost, the logged displacement before the probe, is `152.51` on the positive loop and `173.75` on the negative loop. The probe itself adds `1.637` on both, and it moves the probed coordinate by `-5.8×10^{-4}` and `-7.7×10^{-4}`.

The same probe, read by a passive homodyne at time `0.25` with leakage `0`, has predictive standard deviation `1/√2 = 0.707`. The gap in that quadrature is `-7.3×10^{-4}`. One shot confuses the two sectors with probability `0.500`. Separating that quadrature to half its gap takes about `3.8×10^6` independent preparations. The conditional memory is carried by the initial cross-velocity of this probe.

## 5. Direct-history readout

The twenty-one-read probe below reads the edge the two writes set to opposite signs. It is a readout of that stored sign. It is not the conditional-memory target.

The lasting disturbance limit is `0.02`. After a probe the field is returned and the memory settles for time `1.5`. A coordinate that has moved by more than `0.02` has been moved by a sizable part of the conditional gap `0.049`, and past a few tenths the context coordinate leaves its well.

The search covers the six native ports, waits from `0.04` to `0.32`, the homodyne phase, and the strength. At each port and wait the write is the unit displacement that maximizes that port's separation. The winner reads the edge the two writes set to opposite signs, pair `1` at its first endpoint, after a wait of `0.12`, at phase `0` and strength `3.840`.

One shot separates the homodyne means by `0.520`. The standard deviation is `0.707`, so the error is `0.357`. The lasting shift on the coupled histories is `0.0128`. The same preparation can be read again: by the fourth read the shift has settled at `0.014` and the separation is still `0.518`. Twenty-one reads of that one preparation bring the error to `0.046`.

The preparation impulse is `152.51` and `173.75`. Each read adds `5.51` and `5.97`. The preparation-and-read cost of the twenty-one reads is `268.3` and `299.0`.

The independent wells, written with the same signs and `γ = 0`, separate by `0.518` under the same probe. One shot of that control moves a coordinate by `0.0199`. The reset control, both memories put back to `0`, separates by `0`. This probe is reading the sign the writes left on the disagreed edge. That sign is present without the product term.

## 6. The edge both histories write the same way

Pair `0` is held at coactivity `+0.64` in both histories. Pair `2` is held at `−0.64` in both. Pair `1` is the opposite-sign edge of §5. The probe in this section reads a same-sign edge. Its write is the coupled propagator difference with the independent-well difference removed, so a gap that the opposite stored signs would produce is excluded before the strength is chosen.

The search covers those two edges, waits from `0.08` to `0.24`, and strengths `2`, `2.5`, `3`, and `4`. The lowest cost inside the same lasting-disturbance limit `0.02` is pair `0`, its second endpoint, wait `0.16`, phase `−0.0036`, strength `2.5`.

One read separates the homodyne means by `0.004215`. The standard deviation is `0.707`, so the error is `0.499`. Re-reads of the same preparation settle at `0.003962`. The six measured gaps are `0.004215`, `0.003972`, `0.003962`, `0.003962`, `0.003962`, `0.003962`. The predictive variance stays `1/2`, so the expected log likelihood ratio of a settled read is the squared gap, `1.570×10^{-5}` nats. Holding the sixth measured gap fixed after the measured prefix gives a likelihood-ratio error estimate of `0.050` at `344,748` reads and an estimated cumulative expected log likelihood ratio of `5.411` nats.

The lasting shift is `0.0062`. Each read adds impulse `3.604` and `3.613`. With the preparation, the cost is `1,242,736` and `1,245,578`.

The independent wells separate by `8.7×10^{-6}` under this probe, and one shot of that control moves a coordinate by `0.0041`. The reset separates by `0`.

## 7. Acquisition diagnostics before uniform validation

Section 6 remains the conditional-memory benchmark. The observe cycle is the homodyne update on one memory. The probe is written, the field evolves, and `passive_port_observe` conditions the state at the predictive mean with retained power `0`. The memory then settles for time `1.5`. After the tap the port amplitude is `0`, and both histories give that observation the same vacuum log likelihood `−0.572365`. The separating information is the difference of the predictive means.

`P_cl = 0` is invariant under that cycle. A coherent write replaces the mean and leaves the covariance where it was. With no process noise the Gaussian step is `P ↦ X P Xᵀ`, so zero stays zero. At a predictive-mean observation the Kalman gain is zero when `P_cl = 0`, and the tap `T_e` then sends zero to zero. The measured covariance norm through every stage of the benchmark orbit is `0`.

The retained state consists of the coherent mean and all three memory coordinates. The current code evaluates a 3×3×3 grid on the memory cube at the zero-mean slice (`mean = 0`) and estimates the Lipschitz allowance by doubling the largest adjacent secant slope times half a cell diagonal. Because finite differences on a 27-point grid do not bound the derivative between samples, and because resetting `mean = 0` omits the coupled `(mean, z)` evolution, that calculation is a **sampled extrapolation** rather than a proved uniform enclosure.

For each history, let `F` be the full read–tap–settle map on `(mean,z)`. A uniform claim needs a region containing the first retained state, a proof that `F(region) ⊆ region`, and gap and disturbance bounds for every subsequent pair of states in the two regions. One sufficient route bounds all four derivative blocks throughout each region, propagates both radii through the actual coupled steps, and shows that the center residual plus the propagated radii fits inside the original radii. The saved work supplies neither a validated tube enclosure for both histories nor the required self-map implication.

A check can start with two centers `c_h` comprising the actual retained vectors and memories after read six. For each history `h`, use a product of a mean ball and a memory ball of radii `r_m, r_z` enclosing the first retained state. Bound the four Jacobian block norms of `F` by the entries of `B_h` and verify the componentwise inequality `|F(c_h) − c_h|_blocks + B_h (r_m, r_z)ᵀ ≤ (r_m, r_z)ᵀ`. This requires enclosing the eight coupled `0.02` steps, the port tap, and the thirty coupled `0.05` steps in the [executed cycle](../../engine/coherent_bridge/conditional_relationship_protocol.py). The tap projects the mean away from the port at one instant. At the two sampled centers, the drift block from the port complement into the port has norm about `155.34`, so the compressed decay rate alone cannot justify the settle bound. The first-to-sixth vector distances are about `3.20×10⁻⁸` and `2.04×10⁻⁷`, both larger than the corresponding differences of scalar mean norms. These floating-point samples help locate the tubes.

On `P_cl = 0`, the observation gain is zero for every homodyne outcome, so the full retained map is deterministic even when those outcomes are random. Once the two tubes are validated, bound each pre-tap predictive mean throughout its tube to obtain a signed gap floor, and bound the final memory displacement relative to each written memory. With Gaussian vacuum variance `1/2` and fresh vacuum inputs, this yields the repeated-read error bound from the sum of the squared gap floors, using measured gaps only for a separately validated prefix.

At the sampled 27-point grid and zero-mean slice, the fixed-point residual is `4.381×10⁻⁷`, the two balls have radii `4.65×10⁻⁵` and `2.11×10⁻⁴`, the mean-return norm is `2.068×10⁻⁴`, the sampled gap floor is `0.003985`, and the disturbance ceiling is `0.006524` (inside the cap). Extrapolating that sampled gap floor reaches 5% error at `340,685` reads (conditional extrapolation, not a uniform guarantee). The original §6 count `344,748` is the sampled calculation with the sixth measured gap held fixed. The two estimates use the same acquisition fixture.

The per-read charge is the same `drive_impulse` ledger as §6, restricted to the writes the cycle actually performs. The observe cycle's only write is the probe, norm `2.5`. Just before the tap the field still has norm `1.113`. A hand return of that field would add exactly that norm, and `2.5 + 1.113 = 3.613`, the larger of the two §6 per-read charges. The `2.5` figure is that ledger with the hand return omitted, because the tap and the settle dissipate the field instead.

The information-per-impulse comparison is nine evaluations, and only nine. The family is the benchmark write: pair `0`, its second endpoint, and the conditional-specific direction rebuilt at each wait. The waits are `0.12`, `0.16`, and `0.20`. The strengths are `2`, `2.5`, and `3`. It is not a search over ports, phases, or other directions. Inside that line the maximum is the benchmark probe, `6.413×10^{-6}` nats per unit impulse, and a stronger probe lowers the ratio before the disturbance reaches `0.02`.

The matching controls are unchanged. Only the queried coordinate differs: gap `0.003405`. Only the other two memories differ: gap `0.000757`. The independent wells and the reset remain at `−7.4×10^{-6}` and `0`.

## 8. Uniform observe-cycle bound for the resolved fixture

The [joint tube checker](../../lab/conditional_relationship_write/verify_joint_tube.py) validates the observe–tap–settle cycle at phase zero for the two resolved histories of §7. Its inputs are the binary64 matrices, ports, written memories and probe direction produced by the fixture, treated as exact numbers. The result concerns the mathematical evolution of those inputs. Uncertainty in preparation or calibration would require enlarged initial sets. The hand-return protocol of §6 has a different map and retains its conditional benchmark.

Use the Euclidean norm for the complex mean and the infinity norm for the three memory coordinates. Reconstruct the six retained centers by running the actual cycle. Starting from zero mean and each written memory, enclose the entire six-read prefix. Around the sixth retained vector, the product ball with radii `(3e-6, 4e-4)` contains the first retained state. A second product ball with radii `(1e-9, 1e-8)` contains the validated sixth state. Both products map into themselves in each history. Rounded outward, the following are bounds on the image distances from the respective centers, including center residuals.

| History | Wide mean | Wide memory | Tail mean | Tail memory |
|---|---:|---:|---:|---:|
| Positive | 1.03e-6 | 3.47e-5 | 2.72e-11 | 8.79e-10 |
| Negative | 1.40e-6 | 6.33e-5 | 3.66e-11 | 1.66e-9 |

For one Euler memory stage at fixed mean, include the signed diagonal inside the Jacobian of the identity-plus-force map and bound the two off-diagonal loop terms in absolute value. Include the mean variation via the bilinear port coactivity: its Lipschitz constant on a mean ball of norm at most M is at most twice M times the product of the two port norms. This bounds the predictor radius. For the field step, let u be the midpoint-memory radius and L a bound on the Lipschitz constant of the projected generator in that tube. A checked Cholesky residual gives Hermitian part at least 4 throughout the midpoint tube. Duhamel's formula bounds the propagated mean error by the support projection factors times exp(−4 dt) times the sum of the incoming mean radius and dt L u times the nominal mean norm. The corrector is half the original state plus half a second Euler stage at the predicted memory and propagated mean. This carries both feedback directions through every step. The tap is an orthogonal projection followed by the engine support projection. No complement-only decay estimate is used.

Each nominal exponential and stage residual is enclosed in 192-bit Arb ball arithmetic against the candidate trajectory. The checker adds mean and coordinatewise memory residuals when recentering and tests the final image against each input radius. It also encloses the pre-tap predictive mean. On the wide tubes the signed separation exceeds 0.00342541, and the retained memory's displacement from its written state is below 0.006714. From the sixth retained state onward the signed separation exceeds 0.00400413194. Coherent covariance stays zero, and the tap outcome therefore has no effect on the next retained state.

For fresh vacuum inputs, equal priors and the likelihood test, the error after N reads equals one half of erfc of the square root of the sum of squared predictive gaps divided by two (the division is outside the square root). Using the six validated prefix gaps and the unrounded lower tail gap, the integer comparison gives **337,496 sufficient observe-cycle reads**, with error below 0.04999981. The saved 340,685-read sampled extrapolation is superseded for this cycle. The hand-return cycle has its own validated bound in §9. The controls, impulse charges and nine-setting optimization in §7 are unchanged.

## 9. Uniform certificate for the hand-return cycle

The [hand-return checker](../../lab/conditional_relationship_write/verify_hand_return.py) uses the §6 probe phase, amplitude, eight read steps, and actual return drive `drive(-mean)`, followed by thirty settle steps. The same resolved binary64 fixture convention and Arb enclosure method as §8 apply. At both histories the retained mean and all memory coordinates enter a joint invariant tail after six reads. Throughout that tail the signed predictive gap exceeds `0.003961792714928988` and memory displacement from the written state stays below `0.006207`. The six prefix gaps and unrounded lower tail gap give an equal-prior likelihood error below `0.049999821` at **344,748 reads**. This bound holds for each conditional error probability under the Gaussian model and fresh vacuum reads.

The validated per-cycle impulse ledger includes the write and return displacement. Its tail upper bounds are `3.604354` for the positive history and `3.612577` for the negative history. The original preparation costs are separately recorded in §6. These bounds apply to the exact resolved fixture used by the checker; preparation and calibration uncertainty would require new enclosures.
