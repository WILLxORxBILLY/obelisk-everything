# V · Original rates, finite load, no field clamp

This result concerns the continuous 18-mode model. The [transistor implementation](CHARGE.md) realizes the same delayed Boolean experiment through a different physical state space. Its components are not a discretization of H.

## The comparison that failed

IV made damping dominate H. Returning k to 6 and α to 1 destroys its near-identity DC transfer. In particular the nominal minus port transfer at zero frequency is extremely small. Instead measure the **six port responses**, choose a carrier in the gap between the high bands, and bound the actual transient away from the wrong signed coactivity. There is no inverse of the full evolving field in the drive. Every command coefficient uses only the fixed diagonal calibration of its own port. All cross terms remain in the proof.

Use the same exact binary64 H,U as IV. For each pair set Cᵢ±=(eᵢ±fᵢ)/√2. Work in the frame rotating as exp(−510it). Define

    A=6I+i(H−510I),    B=A⁻¹C,   G=C*B,   Tᵢ=tanh zᵢ,   Dᵢ±=±Tᵢ,
    M=A−CDC*,         X=C*w,     qᵢ=(|Xᵢ+|²−|Xᵢ−|²)/2,
    w′=−Mw+ρF+e,      v′=z₀−v+η,
    zᵢ′=zᵢ−zᵢ³+(1−Tᵢ²)(2TⱼTₗ+qᵢ+δᵢ)+[i=0]·.004(v−z₀).

The frame is an exact change of coordinates. The real field quadratures rotate, and the force is invariant under common phase. The drift and rank-one statistic use the archived generator and constitutive law at k₀=k⊥=6, α=1, g=2. Continuous forcing and the reciprocal electrical load v are added. The latter requires a physical voltage representing z₀, conductance .004 and load capacitance .004 in normalized units with unit memory capacitance. It incurs backaction. It cannot be assumed available on a sealed optical device. There is no conditioned mean, threshold sampler or point process in these equations.

Allow ‖e‖≤.02, |δᵢ|≤.02, |η|≤.02. For each transaction start with ‖w‖≤24, |zᵢ|≤4, |v|≤5. The envelope 0≤ρ≤1 has absolutely continuous derivative, |ρ′|,|ρ″|≤.1 almost everywhere. Use F=Ca with no direct receiver drive and aᵢ=yᵢκᵢ/Gᵢᵢ, .99≤|κᵢ|≤1.01. The κ are constant for a transaction with arbitrary phase. Write only the last four coordinates of y in the following table.

| Task | Pair 1 plus, minus | Pair 2 plus, minus | Output bit |
|---|---|---|---|
| AND | 5, 3.2(x+y) | 4, 0 | xy |
| XOR | 4(1−x), 4x | 4(1−y), 4y | x⊕y |

The two contributions to 3.2(x+y) add as currents in one channel before phase modulation. No source knows xy. In AND the requested signs are s₁=(−1)^(xy) and s₂=+1. For clarity, the exponent here is the binary product x·y. In XOR the signs are (−1)ˣ and (−1)ʸ. Put s₀=s₁s₂.

**Result.** Once time 5 has passed, a hold with ρ≥.99 for 10 units writes all three signed coordinates to sᵢzᵢ≥1.1. They stay there for every subsequent allowed envelope, including complete turn-off. After four further units s₀v>.96 and stays so. At zero envelope the field is again eligible for another transaction after the tracking bound takes effect. Change F between transactions with the envelope and derivative zero. A 16-unit half-cosine rise, 16 hold, 16 fall and 8 idle is one example, with no reset. This removes the extreme damping and constitutive rates. It spends frequency-selective drive instead. The proof bounds ‖F‖/510 below 4.1, so the instantaneous source norm can be over 2,000. The normalization by frequency is the amplitude of an antiderivative of the unmodulated tone. It is not a power saving.

## Proof with full transient

certify.py checks all numerical margins in 160-bit balls. The norm of C squared is <1.8. Hence Re M≥4.2 I, uniformly, and the output columns have norm below 1.34 and .46. Positive elimination on (H−510I)²−98²I gives ‖A⁻¹‖≤1/98. Row sums on the two Gram matrices give ‖B‖<.00494, ‖G‖<.00642. Write S₀=A⁻¹F, S=M⁻¹F, Y₀=C*S₀ and Y=C*S. Direct enclosures over the seven command patterns give ‖S₀‖<23, ‖Y₀‖<9.5. For each component of Y₀ the off-diagonal error relative to yᵢκᵢ is <.11 on plus, <.32 on minus, and <.02 on both channels of pair 1 in AND.

Subtract ρS₀ from w. The residual has decay ≥4.2 and forcing norm ≤1.35·9.5+2.3+.02. Thus ‖w−ρS₀‖≤47 at all times and ‖w‖≤70. The z cube and v interval point inward because |qᵢ|≤.9·70², 60 cosh²4 is larger than this plus 3, and the load at a cube face contributes at most .036. This loose bound permits replacing the initial word without a preflight measurement.

The identities Y=Y₀+GDY and S=S₀+BDY give ‖S−S₀‖<.048 and, by differentiating the resolvent,

    ‖S′‖ ≤ ‖B‖ ‖Y₀‖ ‖T′‖∞ /(1−‖G‖)² < .048 ‖T′‖∞.

The essential correction is to track the *velocity of the envelope*. Set J=A⁻¹S₀ and r=w−ρS+ρ′J. Then ‖J‖<.235 and exactly

    r′=−M r + e −ρ S′ + ρ′(S₀−S−CDC*J) + ρ″J.

All forcing except −ρS′ has norm <.067 since ‖C*J‖≤‖B‖‖S₀‖ by complex symmetry of A and real C. Also ‖T′‖∞≤3.06+max |qᵢ|. This uses |z−z³| sech²z≤1. For |z|≥1, cosh²z≥1+z²+z⁴/3 and z²/3−|z|+1>0 suffice. At time 2 and thereafter the first residual estimate gives ‖r‖<4.

Given a uniform radius R, the plus/minus magnitude errors relative to ρ yᵢ are at most

    ρ(.01 yᵢ + offᵢ) + columnNormᵢ·(R+.072).

Bound the difference of squares using both ends of each magnitude interval, cutting lower magnitudes off at zero. The script encloses all 1,000 closed subintervals of ρ, including both sides of the AND cancellation. Let Q be the resulting upper bound on max |qᵢ|. After another unit a valid radius is

    R exp(−4.2) + [.067+.048(3.06+Q)]/4.2.

The successive radii 4, .80, .34, .25, .25 are valid. Each bound is for all subsequent times. At time 5 this yields

    sᵢ qᵢ > 3.75 for i=1,2 during hold,
    sᵢ qᵢ > −.434 for i=1,2 at every envelope,     |q₀| < .147.

For signed coordinate u use the lower speed u−u³+d sech²u−.04. During hold d=1.5 works for inputs. After they reach 1.1, d=1 works for the receiver. Upper Riemann sums of the reciprocal speeds from −4 to 1.1 are <3.123 and <5.142. At the signed 1.1 faces even d=2 tanh²(1.1)−.5 points inward, including on release. The RC load obeys s₀v≥1.08−6.08 exp(−τ) after τ more units. When ρ=0 the residual bound gives ‖w‖≤.25+.0235. This closes repetition.

The numerical BDF run in field.py independently uses e,f dyads, includes reciprocal loading and different random phases and gains, and compares 32 states with the historical v3 generator and force. The interval argument does not rely on solver traces. No theorem about the old discrete update at a fixed large step follows.
