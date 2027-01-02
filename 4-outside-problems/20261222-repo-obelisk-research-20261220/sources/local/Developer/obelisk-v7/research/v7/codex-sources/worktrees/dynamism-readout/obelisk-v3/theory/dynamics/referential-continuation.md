---
title: Two-round adaptive continuation of the zone-rule comparator
status: conditional-result
layer: dynamics
sources:
  - theory/dynamics/referential-computation-and-a-meaning.md
  - theory/dynamics/non-gaussian-coherent-mixtures-and-active-ports.md
  - engine/coherent_bridge/referential_continuation.py
  - engine/coherent_bridge/test_referential_continuation.py
  - engine/coherent_bridge/finite_mixture.py
breaks_ceilings: []
---

# Two-round adaptive continuation

The follow-up question is: given the observations so far, which of the four encoded records remains plausible, and which permitted homodyne best resolves what is left. Constitutive learning stays frozen. The preparation family is the four coherent records of the zone-rule comparator, propagated by the passive apex dynamics `e^{-γτ} e^{-iτ H_A}`. Two homodyne rounds, on a menu of two transported ports and two phases.

## The reduced instrument

Every record mean starts in `span{f_e, f_f}`, with zero within-component covariance. That span is two-dimensional because the pitch and call ports are not collinear. A linear propagation sends the span to another span of dimension at most two, and a vacuum covariance stays vacuum. The occupied frame `Q` is the orthonormalization of the two propagated templates. The record coordinates are the triangular factor of that factorization, so the loss and the transport stay in the two-mode amplitudes.

A unit port `b` has measured coupling `c = Q† b`, with `‖c‖ = 1` when `b` lies in the frame and `‖c‖ < 1` when it does not. The homodyne mean is `√(2(1−ζ)) Re(e^{-iφ} c† μ)`. The predictive variance adds `1/2` for the output vacuum and does not rescale that `1/2` by `‖c‖`. A coupling of half the strength has half the mean and the same vacuum floor. The engine's public port routine normalizes its argument, so the same half-strength vector, passed through that routine, is reported at full strength. The reduced instrument does not do that.

The tap is `T_b = I + (√ζ − 1)|b⟩⟨b|`. Reading order is fixed. The likelihood of the current sample uses the pre-tap coupling `Q† b`. Conditioning, the Kalman update, happens in that same frame. The factor `R` in `T_b Q = Q' R` is applied after that update and produces the retained state in `Q' = orth(T_b Q)`. The next sample uses `Q'† b_next`, not `Q† b_next`. `T_b Q` has two columns, so its rank is at most two. When `b` already lies in the frame, `Q'` is that frame up to orthonormalization. When `b` leaves it, `Q'` moves, and a projection back onto the old `Q` drops part of `T_b`.

The identity is componentwise. For each record, that pre-tap Gaussian, the vacuum floor `1/2`, the Kalman update, and the retained mean `T_b m` match the full field. A mixture weight vector only normalizes the sum of those component likelihoods, so one step holds for every weight vector. On this fixture the match is `1e-8` for the uniform weights, for `(1/2, 1/5, 1/5, 1/10)`, and for the off-span call port under both of those and `(2/5, 1/10, 1/10, 2/5)`.

A finite sequence follows by induction. The base step is the transported preparation: every record mean lies in the initial frame and the orthogonal complement is vacuum. If the same holds in the current frame, one application of the componentwise instrument produces the next likelihood and a retained state in `Q'`, with vacuum outside that frame. After any finite number of passive taps, the observation law and the retained state still match the full field, for every initial weight vector.

## Continuation

The joint density of an adaptive pair `(y_1, y_2)` is `p(y_1) p(y_2 | y_1, port(y_1))`. Each factor is the mixture of the component Gaussians. Because the port chosen for the second round is a function of `y_1` and of those declared laws, the equality of the factors gives the joint law for every policy that stays on the menu.

Two different losses get confused if they are stated as one. Gaussianization replaces the mixture by the single Gaussian with the same mean and covariance. For the equal mixture of the two opposite agreeing records, that Gaussian's log-density at the bright homodyne mean sits more than `0.3` nats below the mixture density. Separately, the two pure agreeing preparations, Inside/Strike and Outside/Ball, have the same agreement bit and opposite means on the later agreement-port homodyne. The bit does not determine that law.

## The policy

The compiler may use the family, the reference, and the frame. It aligns the signal phase so the real quadrature of each transported port carries the record amplitude. Round one is the violation port on that quadrature. Round two minimizes the expected posterior entropy over the four menu entries, using the posterior from `y_1` and the predictive laws of the retained field. The hidden record and the future sample are not inputs.

On this fixture, at `τ = 0.15`, `γ = 0.2`, `ζ = 0.5`, a reading at the `(Inside, Ball)` mean selects a second look at the violation port. A reading at zero, where the two agreeing records still share the posterior, selects the agreement port. Seeded draws from those two laws select the violation port at different rates, separated by more than `0.4`. The boundary sits near `1.5`, so a draw from the bright component is not deterministic; the change is in the law of the choice.

## Adaptive against the best fixed schedule

The budget is the uniform prior on the four records, the preparation above, `H_A` at `apex_alpha = −2`, the four-entry menu, two reads, and `ζ = 0.5`. Both the fixed schedule and the adaptive policy may choose the first read. The fixed schedule then commits to its second read. The adaptive policy chooses the second read from the first sample by the same expected-record-entropy rule. The objective is the expected final entropy of the record identity, integrated on the mixture's own homodyne laws. Agreement-bit entropy is the binary entropy of the agreeing-record total and is not the objective.

On a 321-point grid, checked against the same integrals at 161 points, the best fixed schedule reads the agreement port and then the violation port. Its expected record entropy is `0.337766`, with agreement-bit entropy `0.264017`. The best adaptive policy reads the violation port first and then, under the prior, the agreement port on `0.648` of the observation mass and the violation port again on `0.352`. Its expected record entropy is `0.335793`, with agreement-bit entropy `0.253313`. The adaptive improvement is `0.001973` nats, about `0.00285` bits per prepared record. Refining the grid from 161 to 321 points moves that difference by `1.4 × 10^{-5}`, which is `0.71%` of the gain. Across those two resolutions the gain is small and stable. That refinement difference is not a proved bound on the integration error.

Signal energy after propagation and before either tap is `2.343302`. The fixed schedule extracts `1.171651` and leaves `1.171651`. The adaptive policy extracts `1.445765` and leaves `0.897537`. The extra information spends signal that is already in the field. It does not ask for more preparation energy. Preparation energy, before propagation, is `2.488204`. The template propagation is still once per evolution, and each of the two taps still updates the two full-field templates and recompiles the couplings.

The agreement bit is a function of the record, so

`H(record | D) = H(agreement | D) + H(record | agreement, D)`.

Subtracting the reported agreement entropies from the record entropies gives the expected uncertainty inside an agreement class: `0.073749` nats for the fixed schedule and `0.082480` nats for the adaptive policy. The adaptive policy gains `0.010704` nats on the agreement question and gives back `0.008731` nats inside the class. The net is the `0.001973`-nat record gain. The two questions move in opposite directions. The agreement improvement is a side effect of policies scored on record entropy. It is not the best policy for the agreement question alone.

## Cost

The full field has complex dimension `d > 2`. Two retained bosonic modes are two oscillator amplitudes. The claim does not assign them a finite Hilbert-space dimension, and it does not make the apex solve cheaper. Propagating the two full-field templates under `H_A`, and the signal phase read from that frame, is paid once per evolution. Each passive round then updates those two templates by `T_b`, orthonormalizes `orth(T_b Q)`, and recompiles every coupling against the new frame. The sample, the componentwise reweight, and the factor `R` are the other per-round costs. The controller stores the posterior, the round record, and the current frame. Preparation energy is the weighted sum of `‖m‖²` before propagation.

## The fixed port moves the frame

A passive tap on the fixed call port, after the evolution, is a supported operation and that port does not lie in the transported span. `T_b Q` still has rank two on this fixture. The repeated reading of the same port matches the homodyne compiled in `orth(T_b Q)`, including the vacuum variance. The same reading, compiled by projecting onto the old frame, misses by more than `10^{-3}`. That miss is the loss from the old projection. It is not a third occupied mode.

## Matched extraction

The last comparison holds expected extraction at the fixed winner's unrounded value, `1.1716511768864393`. The preparation, prior, `H_A`, menu, two-read horizon, and retention are unchanged. The fixed side may mix schedules drawn before the hidden record, and the observer is told which schedule was drawn. The adaptive side may mix, on the same terms, policies that penalize extraction inside the second-read choice.

Under that cap the fixed optimum remains `0.337766` nats. Agreement-then-violation and violation-then-agreement both sit on the cap with that entropy, and the mixture uses one of them. The adaptive reoptimization stops switching: its second read is the agreement port, and its record entropy agrees with the fixed optimum through `10^{-9}` nats. On the 321-point grid the adaptive entropy is higher by `5.8 × 10^{-10}`. The 161-point grid moves that gap by `1.2 × 10^{-10}`. No adaptive benefit is resolved at matched consumption. The `0.001973`-nat gain stands only for the original budget, where extraction was free to rise.

This four-record example stops here. The passive instrument matches the full field, the second read responds to the first sample, the record gain and its split across the agreement bit are computed, and the gain does not survive when both sides must leave the same signal behind.
