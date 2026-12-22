# One source-side launch distinguishes the mixer

On the equal-arm five-endpoint fixture, one new coherent double launch and five power samples from the existing receiver distinguish pairs from complementary triples behind the fixed mixer M = J/3 − I. The best challenge tested used two anonymous buttons whose pair supports share one endpoint. On every connected host each fixture also rejects every pure rival of the other order that fits the calibrated baseline. The same source operation recovered all ten supports, up to endpoint permutation, in two examples containing seven pair writes and three triple writes. The null receiver abstained.

## What the apparatus gains

Supply a preparation plane upstream of the unknown mixer. At this plane a common control sets the local amplitude response to f(s) = s − s²/2 for real positive envelopes in [0,1]. Simultaneous drives add before f. The response acts independently in the physical source modes, vanishes at zero, resets between preparations, and leaves the subsequent linear transfer fixed. Operating the control requires neither endpoint names nor an addressable channel per endpoint. Evidence that the physical source modes experience independent local saturation at this location is essential. A global compressor or a saturator on the other side of the mixer is a different apparatus. This is a simulated source-preparation extension to the pinned walk.

Use the prior 19-configuration, equal-gain, coherent baseline at five depths, including all ten buttons. The shared source-to-receiver linear map T is determined on its five-dimensional span. The scorer independently prepares the nonlinear source, applies the candidate mixer, and propagates the four write ticks, exterior reset and five receiver ticks. In the native walk a prepared source z can be evaluated by using the bright exterior representative B₂ᵀ(B₂B₂ᵀ)⁻¹z. Every other representative differs by an exterior state that stays outside until reset. This is a way of evaluating a specified source-side actuator in the simulator. Synthesizing its model-dependent exterior representative with the physical buttons would assume the source model under test.

Adding zero preparations leaves the previous exact equivalence. Every common linear operation that treats the five modes symmetrically has the form αI + βJ and commutes with M. One extra preparation is therefore optimal in count for these two previously indistinguishable fixtures given the stage, baseline and gains. Hardware cost, repeat count and noise have separate units.

## Sealed single-launch tests

Let Hᵢ be the five-tick baseline amplitude trace of anonymous button i and HΣ their sum. In the complete equal-arm pair system a sum of two distinct columns repeats exactly when their four endpoints are distinct. Three partitions of the same four endpoints give that sum. A shared endpoint contributes coefficient two and uniquely fixes the two buttons. Rank five preserves these relations. All indexing in this note starts at one.

**Disjoint challenge.** The first repeated sum selects buttons 1 and 2. Launch both at half amplitude. The pair forecast is 3(H₁+H₂)/8. The complementary triples meet at the fifth endpoint. Their fixed-mixer forecast is (H₁+H₂)/8 + HΣ/24. These forecasts were sealed before propagation under digest `4decfdbf4873b6328413fe82e3eb956340959660abdd519b5f6b760b48a21313`. All seven connected hosts separated. A triple rival can halve its source scale at the shared endpoint and undo that scale in its mixer. Then every active coordinate of the joint drive sees 1/2, and the disjoint challenge ties exactly. The code replays this refit.

**Adjacent challenge.** After finding that refit, we selected the lexicographically first nonrepeated sum and froze fresh forecasts before scoring it. This selected buttons 1 and 4. Their pair union is a triangle with third edge k. Put U = H₁+H₄ and E = (U−Hₖ)/2. E is the measured image of their common endpoint. The predicted signed pair and mixed-triple traces are respectively

    3U/8 − E/4
    3U/8 − (U − E − HΣ/12)/4.

The second expression follows because the two complementary triples share the two coordinates outside the triangle. The power forecast digest is `dd4a99cd0774209a064f7ef48b8493f35ad024c22ea7058d80c822ceb143456c`. Squaring removes the arbitrary common sign at each baseline tick. Both predictions agreed with independent propagation in all five bins of every host.

| Host | Max power gap, fixed mixer | Pair fixture distance from all pure triple rivals, lower bound | Mixed-triple fixture distance from all pure pair rivals, lower bound |
|---|---:|---:|---:|
| Cone3D | 7.63313e−5 | 2.29261e−7 | 1.26245e−6 |
| Cone3DExactArea | 4.14449e−5 | 6.20275e−8 | 3.85013e−7 |
| MatchedCylinder | 1.66427e−8 | 3.43396e−11 | 1.50472e−10 |
| FlatMeridian | 8.21065e−10 | 3.09087e−13 | 7.68732e−12 |
| OrderedTable | 1.30796e−9 | 2.46915e−12 | 1.18995e−11 |
| OrderedTableHalfDiagonal | 8.21065e−10 | 3.09087e−13 | 7.68732e−12 |
| WeightedTable | 6.63386e−11 | 5.03430e−14 | 3.61374e−13 |
| MonotoneNull | 0 | — | — |

Values are rounded, in the receiver's power units. Error uses the maximum over ticks. Half the underlying certified distance separates adversarial error balls conditional on the exact baseline. No apparatus noise was measured.

**Why refitting cannot rescue these fixtures.** Under a fixed injective transfer a full positive pure rival fitting the ten calibrated equal-arm baseline columns must express each source-coordinate row as hᵀB₂. Its entries are hᵢ+hⱼ. There can be at most one negative entry of h. With one negative, all zeros belong to its four-edge star. With nonnegative h the zero count is triangular. Six zeros, required for a pair coordinate, force h to be a positive coordinate vector. Four zeros, required for a triple coordinate, force the negative star with all four other coefficients equal and opposite. Full rank supplies all five rows. This accounts for all assignments, diagonal source scales and fixed linear mixers under each pure model.

Consequently every pair rival's new trace lies in the span of the three baseline edges of the triangle. Every triple rival's new trace lies in the span of the four edges incident on the shared pair endpoint. Both facts only need the new source operation to preserve zeros and act locally. The actual pair response leaves the triple hyperplane. The actual mixed-triple response leaves the pair triangle span. To check powers, project all 16 real sign lifts (modulo overall sign) onto each wrong subspace and take the least Euclidean residual δ. Its exact square was strictly positive on each connected host in both directions. For positive measured powers P the sup-norm power distance is at least max(δ²/5, δ / √Σₜ(1/Pₜ)). These are fixture-specific bounds. If both hypotheses can choose all upstream gains in advance, for any fixed nonnegative joint drive they can each scale its active coordinates to one common level and undo those scales in their baseline transfers. Then f produces the same scalar attenuation and that shot ties. Universal support recovery needs more information.

## Sharp count with unknown positive gains

For the complete pure classes matching this ten-button equal-arm baseline, **two new nonnegative launches suffice and one can always tie** in the exact model. This counts launch configurations with the local saturation stage and the existing power receiver. The two launches require coherent control of ten and nine buttons respectively, the same f, a known upper bound on each endpoint gain in the equal-arm gauge, and five nonzero linear tick predictions for each pattern. One-shot fixture-specific discrimination above needs only two simultaneous inputs.

From the baseline stars express each pure source as a canonical incidence followed by a positive diagonal G. A fixed arbitrary receiver matching the baseline must undo G. Drive all ten buttons with weight 1/8 and then the first nine with the frozen prime weights divided by 256. In pair coordinates their unsigned drives are u₁ = 1/2 on all axes and u₂ = a/256. In complementary coordinates v₁ = 3/4 on all axes and v₂ = b/256. In one endpoint ordering, a = (44,51,32,35,38) and b = (56,49,68,65,62). All of this is computable from anonymous baseline columns up to simultaneous permutation.

Let C = J/2 − I and M = C⁻¹. If both models match both nonlinear returns, their gain vectors g and h must satisfy C diag(uₖ²)g = diag(vₖ²)h for k=1,2. The first equation fixes h = (4/9)Cg. Eliminating h gives an integer matrix on g whose (i,j) entry is (1−2δᵢⱼ)(9aⱼ²−4bᵢ²). Its determinant is exactly **−262224653882880000**. The only solution is zero, which excludes all strictly positive gains. This ranks the competing classes over the *same* observed linear baseline.

The return sign at each tick can be secured without a new phase reference. The replay takes Gᵢᵢ ≤ 2. For each model get its canonical receiver R from the baseline, with unscaled linear prediction H for the chosen drive u. For launch scale λ the absolute quadratic correction is bounded by λ² times Σᵢ|Rₜᵢ|uᵢ². Choose λ from the baseline alone to make that bound at most λ|Hₜ|/2 at every tick in both models, and keep every local input ≤ 1. Each raw power then has the known linear sign in the baseline tick frame. The determinant test is unchanged by either nonzero scaling. On Cone3D the two scales were 0.0854991 and 0.363339. On WeightedTable they fell to 0.00760448 and 0.00173744. All connected hosts correctly identified the pair, the fixed triple mixer, and the triple gain refit that defeated the first disjoint shot. An arbitrarily small positive gain can erase the practical power margin. This is exact identification, without a universal noise tolerance.

With only one nonnegative drive, each rival can equalize its own active inputs to the same positive s using diagonal gains, and cancel those gains in its linear receiver. Choose s small enough to meet the upper bound. Both nonlinear observations become f(s)/s times their common baseline, including all power bins. This proves the lower bound in the stated design class. It does not price signed multitone excitation, source-side detectors, or hardware manufacture.

If nine- and ten-way coherent drives are costly, a simpler design uses only the disjoint buttons. Measure their two half-amplitude singles and their sum under f. The signed residual is T(x⊙y), exactly zero for every pair refit and nonzero for every positive complementary triple refit. Two drive scales recover each signed response from the existing power detector, for six nonlinear configurations. The replay checks all three mechanisms including the gain refit. Gains approaching zero and weak reference ticks still cost precision.

## Recovering mixed supports

The measured quadratic cross term for a background p and probe x is

    T[f(p) + f(x) − f(p+x)] = T(p ⊙ x).

Use the first nine anonymous buttons to make p with weights (2,3,5,7,11,13,17,19,23)/256. Select five independent baseline probes from these nine and drive each at quarter amplitude. Eleven nonlinear configurations supply the background, five probes and five combined launches. From their cross terms and the unperturbed basis solve for the linear map L = T diag(p) T⁻¹. The tenth button appears only in the linear baseline until scoring.

When p has five distinct entries, the vectors y, Ly, … for y = Tx span as many directions as x has active coordinates. In particular the sum of all positive baseline writes must have degree five. The minimal polynomial for each button contains exactly the roots belonging to its active coordinates. Taking polynomial greatest common divisors splits the roots into the complete multiset of endpoint membership patterns, even if two endpoints always occur together. This recovers every support up to a shared relabeling. The decoder receives no source coordinates, eigenvalues or arity labels.

The ten-pair, ten-triple, and seven-pair/three-triple fixtures have identical passive traces. The mixed fixture uses S = I + e₁e₂ᵀ/2 (indices 0 through 4 here), with S⁻¹ in the transfer. The decoder recovered all supports on every connected host. The held-out tenth button had orders 2, 3 and 3, respectively. Moving the shear to S = I + e₂e₄ᵀ/2 creates a repeated background coordinate. The one-background decoder correctly abstained. The fallback recovered all ten supports and assigned order 2 to the tenth button in that fixture.

**Guaranteed calibration design with a full-rank nonnegative source.** Use five independent probes and all 15 unordered doubles including self-doubles, at a common safe scale. The 20 nonlinear preparations give all five multiplication maps in the receiver frame. The five rows of the invertible probe matrix are distinct. For each pair of rows, coincidence under offline weights (1,t,t²,t³,t⁴) excludes at most four t values. Thus one of 41 positive integer choices gives simple spectrum, with no additional acquisitions. This handles backgrounds with tied coordinates. The remaining premises are injective readout, linear superposition in preparation, resolvable stable local curvature and sufficiently small amplitudes. Noise and nearly coincident modes can make that exact reconstruction expensive.

**Acquisition and held-out power check.** For the same calibrated linear transfer the amplitude from drive tq is tH+t²N at each tick. Powers at full and half drive determine 2HN = 16P(1/2)−P(1)−3H², where H comes from the baseline in its per-tick reference frame. Every required H was nonzero in the tested connected fixtures. This costs 22 new power configurations for the single background, or 40 for the full design when chosen from the outset. A failed preliminary design costs additional exposures. Small |H| amplifies power errors. To predict a fresh mixture q, express Tq as r(L)Tp in the background Krylov basis. Then T(q⊙q) = r(L)² L Tp. This forecast used buttons 4 and 10 together at quarter amplitude, with the tenth withheld from nonlinear calibration. Separate propagation reproduced its five powers on all seven connected hosts for all four fixtures.

## A linear alternative with extra source readout

An unresolved upstream intensity tap with a calibrated common gain can measure the power of half-amplitude sum and difference launches. Their difference is the source inner product. For the disjoint challenge this is exactly 0 for pairs and 1 for the pinned complementary triples in the incidence units used here. More generally strict positivity makes an overlap detectable for arbitrary positive gains in an orthogonal source metric. A single time-isolated reciprocal cross echo gives the same witness when its round-trip metric is calibrated to a scalar identity. Simply placing a uniform reflector upstream does not establish that calibration. On the disjoint buttons the replay checks an exact reciprocal retarder that makes both cross echoes zero. If c is the missing singleton and w is a unit signed contrast orthogonal to both pair sources and c, put v = c−w. A reciprocal unitary with round trip I−vvᵀ exchanges c and w and leaves both disjoint pair vectors fixed. A forward intensity tap survives this unitary. Unknown differential loss before the tap can also change its metric. These controls price additional physical access beyond the single-receiver experiment.

An independent reviewer reproduced the disjoint forecast and both adjacent exclusions on all connected hosts, checked the two-launch determinant and power-sign bound, and supplied the retarder obstruction and finite calibration design. The upstream placement of a real local actuator remains experimentally unverified.

## Replay

From the blind-pairing worktree, use a fresh output directory.

```sh
scratch_dir=$(mktemp -d)
for test in source_side source_adjacent; do
    python3 "reviews/research-frontiers/$test.py" forecast "$scratch_dir/$test.json"
    python3 "reviews/research-frontiers/$test.py" score "$scratch_dir/$test.json"
done
python3 reviews/research-frontiers/source_two.py
python3 reviews/research-frontiers/source_support.py
```
