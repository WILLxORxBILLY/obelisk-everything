# Can four finite-time heat returns establish a seal?

**Verdict.** No finite waiting time and positive read error give a guaranteed separation from all positive connecting conductances. This holds with the same pulse, the same gains, and even the same pad partitions. A calibrated minimum mixing rate for the admissible connected rivals gives a conditional exclusion test. No qualifying thermal matrix or independent rate bound was found in the reviewed v5 records. All calculations below use the old pad depths 3/8 and 1/2. The proposed new depth stays sealed.

## Connected rival with identical ports

Let the two regions have heat capacities E and I. The conductance g connects their uniform temperatures through flux g(T_E−T_I). Write C=E+I, π=I/C, β=C²/(EI), λ=g(1/E+1/I), and τ=1/λ. Sending a metered heat pulse Q at pad j places fraction s_j inside and 1−s_j outside. Receiver i reports the weighted temperature with interior share r_i. Write γ_ij for the product of the fixed receive and transmit gains, with the transmit gain omitted when Q is already metered at the pad. Normalize the baseline-subtracted reading as h_ij=H_ij/(γ_ij Q/C). Within the two-capacity model,

    h_ij(t) = 1 + β(r_i−π)(s_j−π) exp(−λt).

Indeed the heat-weighted mean temperature is constant and the difference of the two temperatures decays at rate λ. Nonnegative partitions can be distinct on send and receive. Reciprocity gives r_i=s_i. All four measurements use the same waveform and acquisition timing relative to its own pulse.

For a uniform positive pulse on [−d,0] and a uniform average over [T,T+w], replace the exponential by

    ρ = exp(−λT) F(λd) F(λw),       F(z)=(1−exp(−z))/z,       F(0)=1.

Here T is measured from the end of the pulse to the start of the read. More generally ρ is the average exponential over the two fixed nonnegative normalized windows. The sealed model has ρ=1. With the same contacts the absolute change in any normalized entry is at most

    max(E/I,I/E) (1−ρ) ≤ max(E/I,I/E) [1−exp(−λ(T+d+w))].

For E=1/3, I=1/6, T=2 and d=w=1/32, g=0.000025 gives a uniform bound 0.00092791 per entry. Unknown contact can make even noiseless single-window data identical. If the sealed fractions are strictly between zero and one, transform every send and read fraction a to π+(a−π)/sqrt(ρ). For small enough g the transformed fractions are admissible and reproduce the original sealed matrix exactly. For example g=0.02 with fractions (0.173255,0.653490), rounded here, reproduces sealed fractions (0.2,0.6) at this window, retaining all gains.

There is also an explicitly connected rival for the full finite spatial host before either region equilibrates. Keep every microscopic capacity, original link and pad. Add one link of conductance g between the two sealed components. In symmetric heat coordinates the positive decay operator changes from A to A+g vvᵀ, with v=M⁻¹ᐟ²(e_u−e_v). Integrating the derivative of exp[−(t−s)(A+g vvᵀ)] exp(−sA) from 0 to t bounds the operator difference by tg‖v‖², because both heat evolutions are contractions. Multiplying by the finite drive and detector norms bounds each return. The largest time lag for the windows above is T+d+w. Thus the failure of unconditional finite-time separation holds for the early spatial transient too.

## A gain-independent criterion with a calibrated clock

For a positive determinant use J=1−H₁₂H₂₁/(H₁₁H₂₂). Constant gains and pulse strengths cancel provided that both detectors read the same pulse in each column and their gains are stable across trials. The normalized determinant is

    det h = βρ (r₁−r₂)(s₁−s₂).

Even at finite g this determinant can be positive. The sharp upper bound across unknown positive-gain pad partitions is

    J ≤ Jmax(ρ) = βρ / [(1+(I/E)ρ)(1+(E/I)ρ)].

To see sharpness, order the two send fractions and the two receive fractions in the same direction. For fixed send fractions, the ratio h(r,s_high)/h(r,s_low) is increasing in r, as follows by differentiating its two affine factors. The cross ratio is therefore largest at the two extreme receive fractions. The same argument then pushes the send fractions to the extremes. Pure opposite contacts attain the bound, including under reciprocity. For independent send and read partitions with the opposite ordering, one can exchange the two row labels to test the sign-corrected contrast. A negative determinant is inconsistent with the ideal reciprocal two-capacity model. The endpoint identity follows by continuity for a singular zero cross return. Jmax is increasing on [0,1].

An independent bound g≥g_min for all admissible connected rivals fixes λ_min and ρ_max from the full window formula. With a measured positive lower bound J_L, reject the connected class if J_L>Jmax(ρ_max). For a shortcut using only T, let x* be the unique solution Jmax(x*)=J_L, with 0<J_L<1. A sufficient calibration is

    g_min > log(1/x*) / [T(1/E+1/I)],
    or equivalently τ_max < T / log(1/x*).

For J_L=0.02 and the capacities and T above this is g_min>0.300273 or τ_max<0.370034. This is a sufficient bound using the start of the read window. Using the known window widths modestly weakens the required rate. With uncertain capacities, maximize the connected ceiling over their independently allowed range.

For positive readings with additive per-entry uncertainty e_ij in measurement units, a conservative lower bound is

    J_L = 1 − (H₁₂+e₁₂)(H₂₁+e₂₁) / [(H₁₁−e₁₁)(H₂₂−e₂₂)],

provided both lower diagonal entries are positive. Include any bounded unresolved within-region relaxation, finite settling of electronics and drift. The slow connecting mode is already included explicitly in ρ. The temperature uncertainty is per reading; applying a single absolute tolerance directly to J is incorrect.

## Four-read protocol and an illustrative decision threshold

1. Independently calibrate or bound E, I and the slowest relevant equilibration time of the connected alternatives. A side-selective prototype measurement can bound the decay of an independently observed inter-region temperature difference. In a valid two-capacity regime, a lower bound D₁ on the magnitude at an early time and an upper bound D₂ at a late time give λ≥log(D₁/D₂)/Δt when D₁>D₂>0. Extending this to every connected rival requires a material or fabrication bound that covers them. Calibrate the remaining local transient or bound its pad contribution separately. A pair of nearly equal late snapshots from an unknown pad overlap supplies neither guarantee.
2. From thermal baseline send one positive rectangular pulse of total heat Q at the old 3/8 pad. Average both old pad readings over the identical read window. Restore baseline and repeat at the old 1/2 pad. Use the same pulse heat, bandwidth, gains, read precision and timing in both trials and in both models. The two pulses yield four scalar entries. Subtract pre-pulse baseline and propagate its error.
3. For a numerical example use E=1/3, I=1/6, d=w=1/32 and T=2. Assume an independent connected-rival calibration g≥1/3 (τ≤1/3), stable gains, and error units where the common-temperature equilibrium signal is one. Allow 0.001 measurement error per entry and 0.0005 additional error per entry for unresolved within-region settling. These are protocol assumptions; the settling allowance and the rate bound have no observed pad certificate. Then ρ_max=0.002258583 and the threshold is **J_L>0.01010651**, using e=0.0015 per entry. Using only T gives the conservative threshold 0.01108563.
4. Hypothetical readings with both diagonal entries 1.005 and both cross entries 0.995 give J_L=0.01390251 and pass under those assumptions. Failure to exceed the threshold leaves both explanations open. A pass excludes the stated connected class. Arbitrarily smaller positive g remains possible without a physical lower bound.

For an arbitrary connected sheet, one bond's conductance alone may miss other slow regions or large local pad amplitudes. The sharp two-capacity threshold requires that its remaining projected transients obey the assigned error allowance. An alternative is to calibrate a **global** spectral gap λ₂≥λ₀ and a pad-dependent amplitude bound B. In normalized units, positivity and reversibility give |h_ij−1|≤B exp(−λ₀T), with B bounding C‖(1−P₀)M⁻¹ᐟ²q_i^read‖ ‖(1−P₀)M⁻¹ᐟ²q_j^send‖ and P₀ projecting onto the capacity-weighted constant mode in symmetric coordinates. If this upper bound is η<1, then J≤1−[(1−η)/(1+η)]². An independently calibrated uniform pad-settling envelope supplies the same test directly.

## Evidence

The [thermal aperture runs](https://github.com/WILLxORxBILLY/obelisk-v5/blob/61534ca/arena/fold_memory/aperture/README.md) drive prescribed windows in the bulk. The [old-pad measurements](../../../arena/shared_setpoint/surface-terminals.md) operate on a driven two-mode wave fixture. The [pad calibration audit](heat-pad-calibration.md) found neither a four-entry old-pad thermal matrix nor a face-specific thermal calibration. No independently bounded equilibration time for the connected rivals was located in the reviewed records. The protocol above has therefore not been scored on measured data.

Run `python -B finite_pad_bottleneck.py` with NumPy and SciPy. It independently integrates the two-state matrix exponential over both finite windows, checks contact refitting and the extremal contrast, and reproduces the numerical decision rule. [Checker](finite_pad_bottleneck.py) · [Output](finite_pad_bottleneck.json)
