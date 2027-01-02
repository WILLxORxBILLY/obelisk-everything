# Certified distance above the coherent threshold

[Native synthesis](pair.py) · [Exact envelopes](bounds.py) · [Integer checks](Margin.lean) · [One miss](Tolerant.lean) · [IX criterion](../../returning/COHERENT.md)

## Private service and active comparison

Split the actual 16 suffix labels by a known balanced question g. Allow a fresh arbitrary tag σᵢ per raw label, independent of previous memory and references. Denote the class means by ρ₀,ρ₁. Simply testing the means is unsafe. Make just one raw label emit an orthogonal exception tag. This permits [IX’s disconnected attack](../../returning/KICKS.md) at rank one, preserving a sector with a perfect clean score. A uniform cross-group pair passes a symmetric-subspace test with probability 15/16. All 26 pass with probability above 0.18.

**Repair.** After tag formation, before U, translate the live ray to a uniformly chosen label of its own class, privately and independently. The joint unnormalized tag at each new label j is Σ_{i:g(i)=g(j)} σᵢ/128 = ρ_{g(j)}/16. This identity holds against every spectator. Thus only two effective programs remain and per-tag balance bounds survive by convexity. Orthogonal raw tags force all eight destinations at every row for this uniform decorrelation task, requiring three fresh fair bits. The [VIII menu](../../reset/YIELD.md) needs eleven reads and 70 period turns. No old label, address, timing or cleanup record may leak back. This conclusion applies to the corrected service only.

Follow [§4.1](../../native/README.md) on the terminal comparison bank. The actual [E](data/EffectE.obl) and [U](data/EffectU.obl) productions and turns yield common single squared-grade translations 2,3,4,5,6,7,12,13,14,15. Every other nonzero translation takes two such grades. [Hide](data/Hide.obl) tests all 128 within-class requests in the hardest example and each bit deletion. Across those 128 ordered pairs for any cut, 112 require a nonzero shift. Shifts 1,8,9,10,11 cost an additional action. The first three join every pair within each of four squares, forcing at least two monochromatic unordered edges per square, hence 16 extra directed actions. At most 80 are possible. Both extremes occur (masks 255 and 3855), so mean physical cost ranges from one to 1.5 squared grades.

For calibration retain the first tag and, **before** the second tag is formed, keep the next independent label if opposite, otherwise apply a fixed crossing matching. Each opposite label has exactly two preimages, so the two tags are independent uniform class samples given their class order. This costs two emissions and on average half an action, optimal for two fresh raw draws with a mandatory opposite pair. It requires controlled emissions faithful to the passive channel. Otherwise wait for the first opposite label, costing three emissions on average.

For each candidate shift t issue g(i) xor g(i xor t) and adjoin an all-zero dummy. Separating genuine rows from the dummy requires every row to have a crossing. Enumerate palettes by size then check matching via augmenting paths. On all 6,435 cuts up to interchange the cover lower bound equals the matching cost. Exactly 1,035, 5,160 and 240 cuts require one, two or three single-grade addresses respectively. Allowing two grades per address gives 1,395 and 5,040 cuts of costs one and two. [Palette](data/Palette.obl) returns collisions for all 55 smaller rivals on cut 20543 and passes shifts 4,7,12. [Pair](data/Pair.obl) issues the conditional change on 256 ordered pairs. The host search is exponential in label count across all cuts. The native reader supplies act comparisons and joint judgments. Dispatch, storage, timing isolation and physical measurement are separate costs.

## Sharp statistical certificate

Let h be the maximum clean score and f=‖√ρ₀√ρ₁‖₁. Purify both programs with ancillary frames aligned by polar decomposition to obtain overlap f. Discarding that ancilla reproduces the original processor, including its balance defect. Thus a pure-program guarantee at f suffices. The comparator is

    H(f)=max{15/16,(1+√(1−max(0,8f−7)²))/2}.

Test n clean scores and m fresh cross-class pairs prospectively. Each score has conditional pass probability at most min(1,h+a). The symmetric projector has probability (1+tr ρ₀ρ₁)/2 ≤ p(f)=(1+f²)/2 since Hilbert–Schmidt norm is at most trace norm. Require the conditional probability before each pair to be at most min(1,p(f)+e). For intercepted product states differing from service means by trace distances δ₀,δ₁, pair inflation is at most (δ₀+δ₁)/2 before instrument error, by expanding the trace product and testing each difference against an effect. Include this in e. Neither allowance bounds service imbalance.

Under h−H(f)≤D the sharp all-pass probability over this additive-error class is

    max_f min(1,H(f)+b)^n · min(1,p(f)+e)^m,   b=D+a.

Successive conditioning gives the upper bound. Pure tags, h=min(1,H(f)+D) by [VIII’s partial exchange](../../reset/MIXING.md), arbitrary charging to the maximizing state, and independently promoting failures up to each inflation cap attain it. These are costs to certify the scalar margin under this trial menu, without requiring a nonmixing device for every near-threshold margin.

For 0≤b<1/16 and 0≤e≤0.01 separately test the constant branch at f=1. On the angular branch put

    t∈[0,1/√15], H₀=1/(1+t²), f(t)=(7+2t/(1+t²))/8.

Smaller f cannot improve the product. Pair probability is unsaturated here. Until t_b=√(b/(1−b)) the score is saturated and the product increases. Afterwards the log derivative has sign

    m f(t)(1−t²)(1+b(1+t²)) − 4n t(1+t²)(1+f(t)²+2e).

The ratio of positive terms decreases strictly since f(t)/t, 1−t², 1/(1+t²)+b and 1/(1+f(t)²+2e) decrease. Clamp the unique zero to the interval from t_b to the angular endpoint. Bisect by exact signs and use the left score and right pair probability for upper bounds. Any point gives a lower bound.

For noiseless 47+26, the infimum of h−H(f) over h⁴⁷p(f)²⁶≥1/20 lies strictly between **0.00053375158964 and 0.00053375158965**. [Lean](Margin.lean) verifies derivative brackets of width 10⁻¹⁶, strict upper risk at the lower margin and a violating point at the higher. [Rational replay](bounds.log) independently bisects the inverse.

| D with a=e=0.001 | Clean scores | Pairs |
|---|---:|---:|
| 0.005 | 52 | 29 |
| 0.010 | 57 | 31 |
| 0.020 | 71 | 35 |
| 0.030 | 94 | 38 |
| 0.040 | 138 | 41 |
| 0.050 | 259 | 44 |
| 0.060 | 1996 | 47 |

All seven give risk below 5%. Each count is individually necessary. The derivative is negative by saturation exit. The plateau forces the score count and the saturated endpoint forces the pair count. Lean checks both adjacent failures and sufficient bounds using brackets of width 10⁻⁸.

**One failure per arm.** For D=0.02 and the same inflation replace each power by xⁿ⁻¹[n−(n−1)x], the probability of at most one miss, sharp by conditional domination and the earlier construction. [Tolerant](Tolerant.lean) checks left score and right pair bounds on 256 intervals across [0,1] in t, plus the plateau. Risk is below 0.049761 for 113+56. At f=1 at least 113 scores are necessary. At t=0.146 the score is saturated and 54 pairs fail. At t=0.16 even 114+55 fails. Thus 113+56 uniquely minimizes total attempts.

Use [VIII charging](../../reset/TRIALS.md) with 16 reads per score and eight per emission, 2n calls of U, m joint symmetry tests. Withhold certification on missing calls. No restarting until a favorable run. These are prospective confidence statements, with no shots claimed. Run `bash replay.sh /absolute/path/to/obelisk-lang` with Python 3, Lean 4.36.0 and the IX Git object. [Native replay](pair.log) checks 77 judgments twice in both polarities. The seven [margin](lean.log) and [tolerance](tolerant.log) certificates use kernel reduction without axioms. Continuous arguments and physical premises remain written.
