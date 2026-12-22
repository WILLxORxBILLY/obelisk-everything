# Locating attenuation with one coarse mask and one detector

At a forward-isolated plane immediately before the mixer, use one removable edge in a power-monitor branch. Compare actuator bypass and enabled with the edge present and removed. A mask favoring dimmer light sees a larger enabled-to-bypass power ratio under the calibrated local law. Every downstream-only actuator and every spatially uniform upstream gain give equal ratios. This places a spatially selective change before the mixer on this drive. The four measurements leave its behavior at other intensities and its independence across modes open.

## Frozen design and calibration

Use anonymous buttons 1 and 2 with positive in-phase amplitudes 1/2 and 1/4. Bypass singles have calibrated equal-arm source amplitudes. The combined source has dim-only amplitude 1/4, high-only amplitude 1/2, and, if both drives occupy one mode, overlap amplitude 3/4. The enabled amplitude at each spot is x−κx²/2, with 0.99 ≤ κ ≤ 1.01 independently. The detector sums powers in resolved-by-physics, orthogonal or spatially disjoint contributions. One detector integrates them all. Its spatial sensitivities can be arbitrary positive constants. Each spot can have a different fixed intensity transmission through the mask, including its blur. Both the calibration and the score require stable, linear, dark-corrected readout. For inferring rejected power by subtraction, the masked response must actually be a subcollection of the open response in the same units.

The frozen rule scans the equivalent of a single straight edge from either side in increasing steps, and locks the first position that meets three bypass checks. In the admitted power, unwanted bright contamination p must be at most 1/4. In the rejected power, unwanted dim contamination q must be at most 1/4. The admitted fraction m of open bypass power must be between 1/20 and 19/20. Every decision uses conservative bounds. The rule abstains if no position passes.

For each aperture obtain bypass powers X, Y and Z for the first button, second button, and their simultaneous sum. The dim-only contribution is (X+5Y−Z)/4. This follows because an overlap contributes (1/4,1/16,9/16) times its collection gain, which cancels. The overlap contribution in Z is 9(Z−X−Y)/4. Compute the same quantities on the open-minus-masked readings for the rejected light. These identities require the source model and calibrated ratios on overlapping spots. They avoid measuring an image or knowing any button supports. Three open calibration readings are shared across candidate stops, with three masked readings per tried stop. The score uses four fresh readings at the locked position. If the locked bypass readings are reused, only the two enabled readings need to be acquired after selection. For one drive with unknown open scale, masked scale and common on/off gain, any three entries of a positive four-reading table can fit a scalar model whenever their ordering is physically admissible. The fourth entry supplies the independent ratio test. Dark and gain-transfer calibrations are additional. In the numerical replay each raw bypass calibration power has absolute uncertainty 10⁻⁵ in the chosen detector units. Interval bounds on p,q,m include the extra error from subtraction.

## Statistic and sharp purity threshold

Write U₀,M₀,U₁,M₁ for open/edge bypass and open/edge enabled. Freeze the statistic D=U₀M₁−M₀U₁ and the prediction D>0. A global power gain k gives (U₁,M₁)=k(U₀,M₀), regardless of the latent population, its static detector gains or the mask's spatial profile. Downstream-only saturation is k=1 on this isolated plane.

Let a and b denote the actual on/off ratios of the admitted and rejected light. Then D/U₀²=m(1−m)(a−b). For power response R(x,κ)=(1−κx/2)², put L₋=R(1/4,1.01), L₊=R(1/4,0.99), H₊=R(1/2,0.99), and C₋=R(xmax,1.01), with xmax=1/2 or 3/4. Bypass-certified upper bounds p,q give a≥a₀=(1−p)L₋+pC₋ and b≤b₀=(1−q)H₊+qL₊. The exact worst-case gap from only these purity bounds is

- two brightness classes: (126197−130997p−128997q)/640000;
- allowing the brighter overlap: (126197−241592p−128997q)/640000.

Consequently the maximum common spill ceiling p,q≤s with guaranteed strict separation is **s < 126197/259994 ≈ 48.5384%** for two classes and **s < 126197/370589 ≈ 34.0531%** with possible overlap. Spill here is a fraction of *detected bypass power within each part*. An optical manufacturer's percentage of light transmitted through an opaque region is a different quantity. Actual unequal p and q can be tested directly in the equations. The code also uses the independently bounded overlap fraction where this improves the result.

Sharpness is physical within the nuisance class. At the cutoff take m=1/2. In the admitted part put fraction 1−s in a dim spot and s in a brightest spot, both with κ=1.01. In the rejected part put fraction s in a different dim spot and 1−s in high light with κ=0.99. Positive static collection gains realize each fraction. The two spatial averages then coincide, and one common gain reproduces exactly the four physical readings and the same bypass calibration. Allowing a larger spill ceiling includes this rival.

## Absolute power errors

For exact readings and D>0, the max-norm distance to a freely refitted scalar's four powers is

    d = D / (U₀+M₀+U₁+M₁).

To reach equality, subtract d from U₀ and M₁ and add d to M₀ and U₁. Both products coincide exactly; moving each coordinate less cannot make them equal. An observed tuple excludes a scalar if its error bound is less than its distance to that set. Before taking data, errors less than d/2 per reading give disjoint error balls about the true tuple and every scalar rival. The factor two allows adversarial errors under either hypothesis. This radius is sharp for comparison to the rank-one four-reading set with refitted bypass levels. Extra, more accurate external knowledge of the absolute bypass levels can tighten it.

A prescore certificate for that four-reading radius, divided by U₀, is

    m(1−m)(a₀−b₀) / [2(1+m+2ma₀+(1−m)b₀)].

Use the smaller value at the two endpoints of the certified m interval: for a positive gap the function is concave in m. This is the spill-versus-error tradeoff. With p,q≤25% and 5%≤m≤95%, errors below **0.06811% of open bypass power per reading** suffice in the two-class model. The overlap-safe number is **0.03828%**. These conservative roundings apply after the bypass screen. There is no uniform positive raw-power radius if arbitrary gains are permitted to make either part arbitrarily dark.

## Replay and physical scope

The source-plane replay fixes five ordered positions, unequal static detector gains (0.8,1.25,1,1.2,0.75), and spatially varying κ. The simulated blurred edge transmits 98% well inside, 90% just inside, 7% just outside and 1% further outside. These are test conditions, not measured hardware specifications. The replay permutes the five source modes across positions in all 120 ways. The selector sees only aggregate bypass readings. It accepts 72 pair placements and 20 complementary-triple placements, abstaining on the rest. These counts describe this edge and this grid, not a probability of experimental success.

In the original pair order the selected right edge yields (U₀,M₀,U₁,M₁)=(0.659375, 0.0483125, 0.38999770996, 0.03574970049). Its prescore certificate, including bypass calibration uncertainty and possible overlap, allows **0.30559% of U₀** independent error per scored reading. The realized freely refitted scalar distance gives an error-ball radius of **0.31649%**. The first passing triple permutation gives (1.275,0.13996875,0.62017911743,0.10053041368), with a certified **0.40822%** radius. The upstream tap precedes host propagation. A separate replay on all eight hosts checks that the earlier pair and post-mixer triple have identical exterior traces for this same drive.

The saved access is a mode-resolving camera and its per-pixel readout. The required access is a registered and forward-isolated pre-mixer power tap, one removable spatially selective stop, one detector on a stable scale, and a bypass purity and throughput certificate. Additive offsets need dark measurements or error bounds. Aperture-dependent coherent interference can spoil the purity inversion; positive additive collection behind the stop needs independent verification. Static collection gains are already priced into the detected fractions. The numerical guarantee additionally needs actual local amplitudes and curvature bounds in physical actuator units. For example, halve the source gains of the high-only spots and quadruple their collection gains. Every bypass power stays the same in the two-class fixture, while every active spot in the scored drive now has amplitude 1/4. Local saturation then gives the same 49/64 power gain everywhere. The replay checks this obstruction.

A setting-dependent *spatial* insertion loss can equal the local saturation at one intensity. A fixed local attenuator that is switched in with amplitude transmission 1−κᵢxᵢ/2 at the selected drive duplicates this test with the nonlinear stage downstream. A claim covering this stronger mechanism needs a second intensity. The certified four-reading result addresses downstream-only action or an upstream common gain versus a spatially selective upstream change on this drive.

An independent reviewer checked the spill thresholds, raw-power distance, overlap calibration and limitations at a single intensity.

[Exact replay](coarse_mask.py) · [Earlier placement ambiguity](actuator-placement.md)
