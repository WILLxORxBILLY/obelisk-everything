# III · No clamp, no predicted-mean oracle

This is a theorem for a specified mathematical instrument with signed port displacements, the deployed v3 two-stage step and a passive sampled tap. There is no controller access to the mean, covariance, z, the true output, the predicted response or any interior mode. Readings enter the controller only as signs. The audit path logs internal variables separately. This is a noisy physical model supplied in addition to the exact [native circuit](NATIVE.md).

## Operational statement

Use the same 18 modes, six native port columns U=(e₀,f₀,e₁,f₁,e₂,f₂) and apex Hamiltonian H as in II of the series. Use k₀=k⊥=6, memory amplitude 1, loop coupling g=2, capacity 256 and no process noise. For the certificate use the frozen binary64 entries in matrices.json as exact reals, full support I and normalized tap direction b=f₀/‖f₀‖. Projected floating arithmetic is tested separately in the unmodified archived engine.

Let L(x,y) for signs x,y consist of mean norm <10⁻⁸, zero classical covariance and

    ‖z − 1.17114618371457 (xy,x,y)‖∞ < 10⁻⁷.

* **Write.** From any z in [−2,2]³, mean norm ≤10⁻⁸ and zero classical covariance, the fixed pulse sequence below reaches L(x,y). It excites only pairs 1 and 2 by command. Pair 0 has small, bounded leakage. Arbitrary values of the two *separate* inputs select their own local shapes. Neither actuator needs their product.
* **Observe and reuse.** From L(x,y) a single fixed read returns to L(x,y) for every finite tap result. With fresh vacuum samples, the threshold bit reports [xy<0] with conditional probability ≥.71. This remains true on every subsequent cycle, including adaptive reads and writes within the contract. A constant external input need not be reapplied between reads.
* **Learn.** The native one-hot evidence walk with stopping levels ±10 makes at most 0.000129224 conditional error per logical gate and needs ≤23.81 taps in expectation. A 36-gate computation fails with probability at most .004653. These bounds do not condition on a favorable seed. There is no hard deadline for the walk. For a hard limit of 15 taps the simpler majority guarantee is .041346 per decision.

The control word, port shapes, displacement and homodyne reference, timing and noise law are supplied. This eliminates field feedback and ideal sensing from the previous construction. The occurrence of a pulse or tap is not implied by profile identities.

## Installed step

With T=tanh and Sᵢ=eᵢfᵢᵀ+fᵢeᵢᵀ, set

    A(z)=−6I−iH+Σ T(zᵢ)Sᵢ,          qᵢ(m)=Re[(eᵢ* m) conjugate(fᵢ* m)]
    Dᵢ(z,m)=zᵢ−zᵢ³ + sech²(zᵢ) [2 T(zⱼ)T(zₖ)+qᵢ(m)].

Use z*=z+hD(z,m), m′=exp(h A((z+z*)/2))m, z′=(z+z*+hD(z*,m′))/2. Here m includes the current displacement. The port Gram row sums certify ‖U‖²<1.8. Factoring the perturbation through three weighted swaps shows ‖Σ dᵢ Sᵢ‖≤1.8‖d‖∞. Every propagator contracts by ρ=exp(−4.2h). For two coefficient vectors the difference of the exponentials is bounded by 1.8hρ times their infinity distance by Duhamel. These statements include the entire interior, regardless of its coupling under H.

## Writing without touching the receiver

On pair i with desired sign w use Fᵢ(+)=1.4(eᵢ+fᵢ) or Fᵢ(−)=9.6(eᵢ−fᵢ). Put F=F₁(x)+F₂(y). Before step n add (−1)ⁿ aₙ F, h=.002. The envelope is

1. Twelve rising values aᵢ=Σ_{j=0}^i binom(12,j)/2048 for i=0,…,11.
2. 2,400 values equal to 2.
3. Twelve falling values 2−aᵢ in the same order.

Finish with 150 undriven steps of .04. There is no displacement to cancel the resulting mean. Tapering, alternating phase and passive dynamics perform the return.

### Why the unobserved modes cannot accumulate

In alternating coordinates the start-of-step mean obeys Mₙ₊₁=aₙ₊₁ F−Eₙ Mₙ where Eₙ is the actual midpoint exponential. The sign change leaves q unchanged. Use E₀ below for the **empty-generator** exponential, not the first realized step. Let p=2(I+E₀)⁻¹F. For a realized propagator E let p_E=2(I+E)⁻¹F.

A positive LDL test on 619I±H bounds the empty phases by 1.238. Hence ‖(I+E₀)⁻¹‖<.618. Since ‖E−E₀‖≤.0036, the perturbed inverse has norm <.621 by the geometric series. Direct real-ball checks of the four possible F give ‖p‖<10.77, ‖p_E−p‖≤.621·.0036·10.77<.025. The two nominal endpoints p,E₀p have port magnitudes below 2.58, receiver magnitudes below .005 and signed input coactivities >5.87.

For the nominal rise define rᵢ=aᵢF−E₀rᵢ₋₁ with r₋₁=0. The corresponding nominal fall from the steady orbit is p−rᵢ. Their norms sum over the twelve entries to <71 and <60 respectively. The last rise differs from p by <.014. Expanding the finite sum gives p−r₁₁=[(I−E₀)/2]¹² p. The verification uses the direct recurrence.

Against a nominal sequence the next error is ≤ρ times the old error plus .0036 times the current nominal norm. The first plateau step is therefore within .014+10⁻⁸+.0036(71+11)+.025<.35 of its instantaneous p_E. Both ramp endpoint amplitudes satisfy the same 2.58 and .005 limits as above. Signed driven q is ≥−.001 on both nominal ramps. These bounds and the rising error <.256 put all rising |q| below 10.

On the plateau let eₙ bound ‖Mₙ−p_Eₙ‖. For eₙ≤.35 every port error at both endpoints is ≤1.000001(eₙ+.025), since E p_E=2F−p_E. Thus |q|≤10. The next starting mean is within ρeₙ of the preceding p_E, so this bound applies at the next start before the next midpoint is known. For |q|≤10 the Euler map sends [−2,2] into itself. In one coordinate it is

    w ↦ w+h(w−w³+d sech² w),           |d|≤12.

It increases in w by the derivative bound 1−h(11+.77·12)>0 and points inward at the endpoints. The averaging step preserves the cube too. Each force has magnitude ≤18. Consecutive midpoints differ by at most 18h since their difference is half a step times the sum of the preceding second and following first forces. The resolvent identity therefore gives the uniform comparison

    eₙ₊₁ ≤ .99164 eₙ + .621·.0036·10.8·18h.

This closes the induction. Starting at .35 gives <.2 after 150 steps and <.11 after 2,400. In particular, over the last 2,250 steps the receiving |q|<.1 and both signed inputs lie in [4,10] by the product error bound (2·2.58+δ)δ for per-port error δ.

Change signs by (xy,x,y), which leaves the product term equivariant. Lower bounds a,b,b for the signed coordinates evolve under each Euler stage by taking d₀=2P(b)−.1 and d₁=d₂=2 with P(b)=tanh² b for b>0 and −1 otherwise. Apply twice and average with the starting bounds. From −2 the directed recursion ends above 1.047,1.218,1.218. No initialization of the old answer was used.

For the fall the final plateau error relative to p is below .11+.025. Include one nominal propagation and the <60 sum. Every field error relative to the nominal fall is <.11+.025+.0036(11+60)<.391, also after multiplying by the port norm bound. This gives |q₀|≤.18 and signed driven q in [−2.2,10]. Twelve interval steps from [.9,2]×[1,2]² leave every signed coordinate above .8. The final mean has norm below .42 after including .014. The quiet steps use |q|≤(1.000001‖m‖)² and contract the mean on every step. The interval calculation returns within 4.78·10⁻¹² in mean norm and 5.8·10⁻¹⁰ in coordinate error. See certify.py and certificate.json for all checks.

## Sampling a disturbed relationship

1. Add 4.5(e₀+f₀). Take eleven .01 steps without freezing memory.
2. Add 3.035 b and immediately take a full passive tap in direction b, phase zero. The collinear reference is annihilated by I−bb* before any further constitutive step. It is a fixed offset, independent of the actual state. The controller receives only [Y>0].
3. Take 150 undriven steps of .04. No mean correction or memory reset is made.

At zero classical covariance all engine updates preserve that covariance. In particular the conditional gain P h/(hᵀP h+1/2) vanishes. For **any outcome** the retained mean is (I−bb*)m, using the pre-reference mean m. With s=Re(b* m)+3.035, the sampled Y has law N(√2 s,1/2) under the archived vacuum convention.

For validation use a complex mean ball and intervals for the three coordinates. At radius r, a projected product with nominal factors u,v incurs error at most δ(|u|+|v|+δ), δ=1.000001r. Evaluate the Euler stage at interval endpoints for state and d. On the verified boxes |w|<2.01 and h(11.2+.77|d|)<1, which suffices for monotonicity. For midpoint coefficients with maximum radius η and nominal mean m, center the exponential at their midpoints. The output radius is at most

    ρ (r+1.8hη ‖m‖) + evaluated recentering residual.

The second Euler stage uses this new ball. Average with the original interval. The tap is a contraction. Enclose the first 15 settling steps this way, then use the norm-only bound for 135 steps. All arithmetic inequalities are checked with 160-bit Arb balls. Displayed floats summarize the checks. Real certification is for the frozen matrices with real arithmetic, not a floating-point implementation error proof.

For all four words the calculation gives (−xy)s>.28, mean norm <2.2·10⁻¹¹ after settling and memory error <2.8·10⁻⁹. A negative product starts with z₀ near −1.171 and has z₀ above +.1376 at the tap. Its return to a negative value is a genuine re-formation of that sign. At probe coefficient 6 instead of 4.5 on (−,+), the same verification gives z₀>1 at the end, a failed return. The matched g=.2 and g=0 controls in audit.json keep the stale positive answer at the second write. All control observations are recorded, including wrong signs.

## What the sign alone buys

The probability of a correct tap conditioned on the past is ≥Φ(.56)>.71. Use only p=.71. The injected noise is generated by read_shot with a non-null random generator. The simulator must evaluate its distribution internally. Neither a mean nor a likelihood reaches the controller.

For an odd fixed count n, majority error is bounded by Pr[Bin(n,p)≤(n−1)/2] by conditional coupling to uniform increments. In the larger service class specified only by the conditional correctness floor this is minimax sharp. Independent symmetric errors at the floor attain it and majority is their equal-prior likelihood test. At 13 taps the worst error is .0526525, at 15 it is .0413452. For an even count randomized tie-breaking gives the preceding odd risk. Thus fifteen is the least fixed count for a five-percent guarantee **on that service class**.

For sequential operation start at 0 and move +1 on a positive tap and −1 otherwise. Stop at ±k. With the direction oriented toward the true answer let S be the lead. Its conditional drift is ≥2p−1. Stopping first at time n or absorption yields (2p−1) E[min(n,τ)]≤k, hence finite expected time and almost sure stopping. The process ((1−p)/p)^S is a nonnegative supermartingale. Stop it in the same way and pass to the limit on the bounded interval. Solving for error gives

    error ≤ 1 / (1+(p/(1−p))^k),      Eτ ≤ k/(2p−1).

The error bound is attained by independent floor noise. In that case the exact mean is k(1−2 error)/(2p−1). The instrument uses k=10. Apply the union bound at the first failed gate conditional on any previously correct transcript. It is valid even when the next inputs depend on the previous signs. No nontrivial zero-error decision is possible with almost surely finite sampling in this positive-noise model. Every finite sign transcript has positive probability under both hypotheses, and the stopped transcript space is countable. A deterministic corrupted-sign service could instead use 2t+1 votes against at most t flips.

Counter.obl encodes the live walk on 19 interior positions and two stops. Each active entry a is a p1 profile, the sampled direction d a p0 profile, blank is zero. T(d p0,a p1)+a p1 is ad p0. Project onto p1 and take the residual for the other direction. Route the two contributions to neighbors by profile sums. The Rust compiler evaluates all 38 interior transitions, 799 judgments including a refutation. instrument.py indexes that checked table, with a supplied clock and stopping check. The profile computation does not invent a tap or choose the next sample.

## Costs and information boundary

A write costs 2,424 nonzero timed port displacements, 2,574 propagations and duration 10.848. Its total displacement norm is 4,824 ‖F‖, including the two complementary ramps. A read costs two nonzero displacements of total norm 4.5‖e₀+f₀‖+3.035, one passive tap, 161 propagations and duration 6.11. The archived primitive also invokes a zero displacement and zero-duration evolve inside read_shot. Input-dependent drive work, the instrument's internal private port readings, controller state and diagnostics are not emitted to the external learner. The headless engine represents 18 complex means, three coordinates and a 36×36 zero classical covariance. The threshold service needs one phase reference and a signed comparator. The traversal additionally stores previous output wires and uses the same supplied schedule as report II.

At the returned cut all admitted stored words have small field norm. The archived L2/L3 view on the tested trajectories reads zero activation with L3 unavailable. The exact ball proof asserts a small residual, not zero. Under the restricted sign contract the intended bit is preserved up to the decision bound, including on a later rewrite. The full noisy laws can still distinguish hidden inputs. In particular ++ and −− have different certified tap offsets even though both encode 0. Exact equivalence of raw instruments therefore cannot be inferred from the Boolean quotient. No posterior about a hidden coordinate is used to perform a write.

## Precision price beyond a fixed run

The worst-case expected tap bound is close to a matching lower bound when the decoder sees only the sign stream, with no side information about the stored bit. Consider two members of the conditional service class with i.i.d. signs of bias p and 1−p. Define δₖ=1/(1+(p/(1−p))ᵏ). Any sequential rule with both errors ≤δₖ has worst-case expected length at least

    (1−2δₖ) k / (2p−1).

Indeed the expected log likelihood ratio at stopping in favor of the true hypothesis is the expected length times (2p−1) log(p/(1−p)). Sum over the events of reaching each sample, or stop first at a bounded time and use integrability of the length and bounded increments. Processing the stopped path to the decision can only decrease relative entropy (log-sum inequality). Its binary relative entropy is at least (1−2δₖ) log((1−δₖ)/δₖ), by monotonicity in the two separated decision probabilities. The two i.i.d. witnesses thus force the claimed lower bound. Infinite expected length already satisfies it. For k=10 the upper and lower limits differ by less than 0.0062 expected taps. This near-optimality is relative to the one-bit conditional envelope. A device-specific waveform, analog meter or externally supplied operands are different information contracts.

For an unknown future number of operations choose kⱼ at decision j to be at least

    ceil(log(j(j+1)/ε)/log(p/(1−p))).

The probability of **ever** making an error is at most ε by the telescoping sum of ε/(j(j+1)), with O(log(j/ε)) expected taps at decision j. This uses the whole-cycle return guarantee. The growing counter needs new levels, a clock and a supplied precision schedule. The finite Rust fixture instantiates k=10 only. No fixed finite precision is advertised as error-free forever.
