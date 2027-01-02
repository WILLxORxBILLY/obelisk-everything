# IV · A writable nonlinear turn with no timed pulse sequence

## Compare, collide, repair, close

Start at the finite interface. A bit is a reply to a comparison. On a triple of grades take x=⟨0,1⟩, y=⟨0,2⟩, t=⟨1,2⟩. The ordinary turn 0→1 gives t′=t⊕xy and leaves x,y fixed. This follows by bilinearity and alternation. Lift.obl realizes all eight inputs from the original E including a preparation turn for 111. Two turns restore even the grades. Equal comparison triples need not identify grades under more questions.

There is a sharp obstruction to composing only the two-input parity writes of III. Under fixed wiring with constants, duplication and complements, the XOR of a reply on the four corners of any input rectangle vanishes. Prove by induction on the circuit. Hold t fixed. The required turn has rectangle sum one. The two panels {00,11} and {01,10} have identical aggregate affine answers and different aggregate control products. On the two-dimensional panel the missing function space has codimension one. In the parity panel with unit Euclidean weights the omitted normalized Walsh direction is (1,−1,−1,1)/2, and the real product column has squared projection 1/4 there. This latter metric is a separate real linear diagnostic. In the binary grammar one nonaffine two-input gate is necessary, and one NOR plus affine wiring suffices. Branching on a reply to choose the wiring would already supply a nonlinear operation.

**Construction.** Use two independent positive currents into one rail and a fixed opposing bias into its partner. Only their sum enters the device. No source tests the pair. The force inside the cell decides which sign wins. The *same* cell can instead multiply two signs with separate inputs. This yields NOR and XOR. A power difference from either cell can feed both kinds of cell through a one-input saturating driver. Thus every finite acyclic Boolean comparison circuit has a settling realization, including the turn, its inverse, and higher comparison panels. This is a conditional implementation theorem. The differential equations, drives and services below are additional structure. There is no continuum or sampling postulate at the primitive comparison layer.

## Calibrated layer and theorem

Time is the local evolution parameter. Take the exact binary64 entries in matrices.json as reals. U=(e₀,f₀,…,e₂,f₂) and H are the same 18-mode v3 native apex columns and Hamiltonian as in III. Use k=720000, α=k/6=120000 and loop strength 2. This is a new rate regime. Define

    Cᵢ±=(eᵢ ± fᵢ)/√2,   b=f₀/‖f₀‖,   Tᵢ=tanh zᵢ,   Dᵢ±=±Tᵢ/6,
    M=I+iH/k−CDC*,    w=√α m=h+ξ,    X=C*w,
    qᵢ=(|Xᵢ+|²−|Xᵢ−|²)/2,
    h′=k[−Mh+F+CDC*ξ+Δw+e],
    zᵢ′=zᵢ−zᵢ³+(1−Tᵢ²)(2TⱼTₗ+qᵢ+δᵢ),   {i,j,l}={0,1,2}.

The star denotes conjugate transpose. The port identity gives qᵢ=α Re[(eᵢ*m) conjugate(fᵢ*m)]. Thus the drift and realized rank-one coactivity are the v3 generator and force. This is a continuous driven sample path model. No mean response or posterior is queried. ξ is the convolution of additional forcing with the bare −kI−iH evolution, or simply a bounded measurable disturbance in this split. Assume

    ‖ξ‖≤.001,  ‖Δ‖₂≤.0001,  ‖e‖≤.001,  |δᵢ|≤.02,   ‖h(0)‖≤24,  |zᵢ(0)|≤3.

Use measurable inputs and absolutely continuous h,z satisfying the equations almost everywhere. The estimates apply to every such solution. Assume well-posed sources. Before a command settles any ‖F‖≤16 is allowed. During the hold F=A b+C a with a₀±=0 and |A|∈[.40,.45], ‖F′‖≤10 with F absolutely continuous. A is independent of the answer. The following are the only active command coefficients.

* XOR of bits u,v. On pair 1 for u and pair 2 for v, use the plus channel with modulus 3 to 3.6 for zero, the minus channel with modulus 21 to 24 for one. The pairs and probe can have unrelated complex phases.
* NOR of u,v. On pair 1 minus put modulus 17.8 to 18.2, on pair 2 plus put modulus 3 to 3.6. On pair 1 plus add a real 4.1 to 4.2 for each asserted bit. This is a common electrical summing node before the single mode drive. Two independent optical phasors could cancel and would break the theorem. The sum may have one arbitrary common phase.

Write s₁,s₂ for the intended signs. In XOR these are (−1)ᵘ,(−1)ᵛ. In NOR they are 2[u+v>0]−1 and +1. Set s₀=s₁s₂. Bit one means negative.

**Retention theorem.** Within 8 units from the last stable command, s₁z₁,s₂z₂≥1.1 and 1.05≤s₀z₀≤1.5. These bounds persist while held. Drop both command pairs together. Subsequently any F=A b with |A|≤.45, even arbitrary switching between light and dark, preserves sᵢzᵢ≥.95 and s₀z₀≤1.55 forever on the disturbance contract. Resume a stable probe for .00008 and the same output comparison works. Every new command can start from the entire initial box, including any stale word. The probe need never turn off. The read has no prescribed end time or recovery operation.

### Enclosures and proof

certify.py checks the strict numerical inequalities with 160-bit Arb balls. All norms on vectors are Euclidean unless specified. The row sums of U*U give ‖C‖²<1.8, so Re M≥.7 I. The diagonal entries of C*C are below 1.792 and .209 on plus and minus with off-diagonal row sums <.0003. Use 2|xy|≤|x|²+|y|² on cross terms, including the probe coefficients ±A/(√2‖f₀‖). Both drive boxes have norm <16. Convex interpolation of any legal drives is safe before settling. At ‖h‖=24 the radial derivative divided by k is at most −.7·24+16+.00371<0. Each |q|≤.9·24.001², so the cube points inward at ±3 and |z′|∞<546.

For the static response S=M⁻¹F let Y=C*S, G=C*(I+iH/k)⁻¹C. Absorb the probe into a₀± as above. Then Y=G(a+DY). Write Rᵢ=Gᵢᵢ/(1−GᵢᵢDᵢᵢ), now indexing six channels. The inverse denominators are <1.43 in modulus. The plus |R| lie in [1.37,2.56], the minus in [.20,.217]. G off-diagonal row sums are below .00028, restricted to minus columns below .000021. Hence

    ‖Y‖∞ ≤ 21.504 + 1.43·.00028(24+‖Y‖∞/6) < 21.54
    |Yᵢ−Rᵢaᵢ| ≤ 1.43[.00028(8.4+21.54/6)+.000021·24] < .006.

For NOR bound pair 1 by (21.54,3.96), pair 2 by (9.24,.006). For XOR each active component is ≤9.24 and its partner ≤.006. Including the probe gives ‖Y‖<24 in both. Also ‖S‖≤16/.7. Differentiating gives ‖S′‖≤(10+.225·24‖z′‖∞)/.7. Variation of constants on h−S over .00004 gives

    ‖w−S‖ ≤ 48 exp(−20.16)+.00371/.7+.001+(10+.225·24 V)/(.7·504000)

for V bounding ‖z′‖∞. With 546 this is <.016. Thus |q|≤(21.54+1.35·.02)²/2 and V=264 works after the first interval. After two such intervals the tracking error is <.0109. Each Xᵢ differs from Rᵢaᵢ by <.025. This argument includes a zero command with a stable probe.

Consequently |q₀|≤.38. A commanded XOR channel has desired projection ≥4.11−.025 and opposing projection ≤.025. In NOR the worst cancellation with at least one assertion still has q₁≥[(1.37·4.1−.025)²−(.217·18.2+.025)²]/2>7. With neither asserted −q₁≥[(.2·17.8−.025)²−.025²]/2>6. All signed command forces exceed 6. Let f(r,d)=r−r³+d sech² r. Signed input coordinates have derivative ≥f(r,3.98). Once both reach 1.1 the receiver has derivative ≥f(r,2 tanh²(1.1)−.4). Upper rectangle sums for the reciprocal speeds with mesh .001 give travel times from −3 to 1.1 and 1.05 below 1.262 and 5.194 respectively. The same inequalities point inward at the targets. Above 1.5 the receiver derivative is ≤f(1.5,2.4)<−1.4. This proves the hold claim with slack.

After release ‖w‖≤.45371/.7+.001+24 exp(−504000t). Integrating 26.02+.9(1+24 exp(−504000t))² for .00008 costs <.003 in each coordinate. Afterwards ‖w‖<.6495 gives |q|<.38 even for a discontinuous probe. At the lower signed face .95 the derivative is ≥f(.95,2 tanh²(.95)−.4)>0. The upper receiver face is inward as before. No infinite-time noise claim follows for unbounded Gaussian forcing.

## From the physical port to a comparison

Adopt the passive input/output convention with loss L*L/2 and reflected wave input−Lm. Coupling √(k/.83) b* and incident amplitude √(6·.83) A give precisely the probe term and reflected amplitude √(6/.83)(.83 A−b*w). Four drive couplers √(.05 k) Cᵢ* with incident amplitudes √120 aᵢ suffice. The total normalized loss is ≤1/(2·.83)+.05·1.8/2<.648, paid from the damping floor .7 with residual dump channels. A separate tap of incident power provides intensity (6/.83)·.0315|A|². No optical reference is recombined. The relative signs within each prepared C shape and port isolation still cost calibration. This balance is for the field subsystem. Supply, constitutive feedback and read electronics are powered.

With r=b*w/A and t=tanh z₀, r differs by <.05 from

    r₀(t) = [G₀₀/(1−G₀₀t/6)+G₁₁/(1+G₁₁t/6)]/(2‖f₀‖²).

Indeed (.0109+√2·.006/‖f₀‖)/.40<.05. The ball check subdivides t, bounding |r₀−1.30|<.05 in the positive receiver interval and |r₀−.83|<.02 in the negative one. Put

    P₀=γ (6/.83)|A|² [η₀|.83−r+ε|²+d₀],
    P₁=γ (6/.83)|A|² [η₁·.0315+d₁].

Assume |ε|≤.01, relative efficiencies .9 to 1.1, backgrounds 0 to .001 inside brackets, common γ>0. The reflected normalized amplitude is ≥.36 on positive and ≤.08 on negative. **The correct channel exceeds three times its rival and the signed power difference exceeds .023 γ.** Thus no field, state, expected probability or timing input is needed for an ideal analog power comparison. A powered electrical implementation takes the quadratic voltages directly. Counting is a different interface analyzed separately.

For γ≥.5 use clip(.5−50(P₀−P₁),0,1). This driver is exactly the answer on the certified intervals and lies in [0,1] at all other times. Use its value or complement to interpolate the drive coefficients. With constant restored levels, induction on depth D gives correct answers by 8D after external commands stabilize, even if earlier hazards trigger full erroneous writes. Add interconnect and driver settling bounds along each path if needed. This establishes composition without an interstage clock or reset. It requires positive progress and a stable final input. No result for arbitrary feedback cycles is implied.

At the settled boundary the reduction is the bit per cell for reads, complete overwrites, fanout and subsequent settled queries. Equality suffices by the induction and differing bits separate by a read. For independent accessible latches this gives exactly 2ⁿ behavioral classes. Include more state for asynchronous mid-write probes, analog traces or the laws of individual counts. For example the same signed z₀ at different depths in its well has different r₀. The deterministic quotient concerns decoded comparison answers, with a reliability refinement for counts. It is not an exact stochastic lumping. An update and inverse restore answers. Erasing the old continuous trajectory is irreversible.

## Delayed query and erasure of the entire fast field

A sharper learning test separates acquisition from use. Write n=xy with the two active-low inputs to NOR. Remove both controls, both bias rails and the probe. Later introduce a fresh t and store d=n⊕t in a second cell. Remove t and all command inputs of the second cell. A third cell, wired only to the first two stored comparisons, computes n⊕d=t. For each fixed n the update is a translation on the target by the learned product, with its own inverse. This protocol permits arbitrary extension of each storage interval. The separate enable signals and eventual presentations of the operands remain supplied.

In Gap.cir each of eight 36-unit transactions starts the product at .1. All its command rails and probe ramp down at 8.2. Restore its probe at 12.2, enable the update from 12.3 to 20.5 and the inverse from 24.6 to 32.8. Ramps take .00001. Drivers are gated by external enables, with no state telemetry. The first two cells are read again with both command pairs off. The simulation checks zero drive voltages in the intervening gaps and all three power differences through the final idle interval.

A turn-off ramp of duration ≤.00001 and norm ≤16 costs at most .00546 by the cube bound. Together with the following .00008 relaxation this costs <.009. The tighter storage region sᵢzᵢ≥1, s₀z₀≤1.51 is then invariant since f(1,2 tanh²(1)−.4)>0 and the upper face points inward. **Replace h at any one later time by any vector of norm ≤24**, independently of the learned word, leaving z fixed. Under probe-only operation the same .00008 estimate now costs <.003. Thus the .95 to 1.55 read region survives and the probe transfer bound returns. This is an adversarial counterfactual, never a required field reset. All fast field distinctions can be erased. In particular, an arbitrarily small residue of the original excitation cannot be essential to this result. The three slow coordinates and their signed basin still matter.

### Exact loss and minimum retained relationship

For this delayed interface the history prefix is (x,y) and every future query supplies t after erasure. A sufficient statistic is n. Equal n gives identical decoded futures for all such queries, including repeated uses and compositions through the proved gates. Different n separates immediately at t=0. Thus precisely one retained bit is necessary and sufficient. A parity-only merge p=x⊕y collides on 00 and 11. The direct defect can be computed before choosing any probabilities. Order histories 00,01,10,11 and let P average each equal-p fiber with counting weights. For f=(0,0,0,1)ᵀ take L=I−P. Then L*L=I−P and Lf=(−1/2,0,0,1/2)ᵀ. The squared response defect is 1/2 in the counting metric. The complemented query at t=1 has opposite residual. Stacking both columns gives rank one with squared singular value one. The minimum deterministic split within p separates exactly 00 from 11, leaving three classes if p must also survive. If the interface releases p, two suffice. Enlarging the continuation set to include separate control queries requires four. This is why a learned relation can commute with delayed read and return while failing to preserve all native continuations.

At the moment of inversion the pair (n,d) represents four distinguishable histories if both replies can be queried. Retaining d alone loses t when n changes as well. No hidden-state inference can resolve that exact collision. A two-bit ordinary state-space realization can store the same pair. The new content is the port-written, observable witness for this minimal interface.
