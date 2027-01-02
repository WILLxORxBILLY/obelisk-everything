# Certifying the coherent threshold without prior tag tomography

[Sharp criterion](COHERENT.md) · [Integer proof](Trials.lean) · [Kernel output](logs/trials.log) · [VIII score procedure](../reset/TRIALS.md)

The 7/8 boundary requires a true clean probability, which finite data alone cannot certify to be exactly one. A single joint test avoids estimating two separate confidence intervals.

## Prospective protocol

Assume the two promised pure tag states in the eight-plus-eight experiment, conditional bistochasticity, a fixed D and U, a complete m≤16 cap, and the actual source and instrument hypotheses. In calibration one may intercept fresh tags from both groups, retain one undisturbed until the second arrives, and measure their symmetric versus antisymmetric subspaces. This is an additional **physical** measurement. It can use a controlled swap and a clean binary ancilla. It has no derivation here from a Boolean read of two labels. The pair must have the same product states as two fresh service emissions. Neither intercept nor trial selection may change which states or which apparatus is later used.

* Perform 47 clean score trials. Each uses the same tracial preparation and unitary as in [Kicks](KICKS.md), neutralizing the return. Every prior history must have success probability at most the clean maximum h*. No reset of E is needed for validity.
* Perform 26 comparisons, each on one fresh tag of each type. One can retain the first tag and wait for the other group, discarding repeated group emissions without testing them. The pair success probability is p(f)=(1+f²)/2 by the swap expectation on a product. Require this conditional law throughout.
* Certify only if **all 73 pass**. Missing calls do not count as passes. Do not restart after failure until success.

**Theorem.** False certification of complete hidden mixing has probability below 1/20. Among fixed splits in this all-pass menu with arbitrary charging before each score, 73 is the minimum total of score trials plus pair comparisons. The split 47,26 is unique at that size.

## Proof with a kernel-checkable bound

By successive conditioning the pass probability is at most h*^47 p(f)^26. In any device with a surviving obstruction h*≤H_max(f). This includes m<16 by the rank bound and the possibility h*≤15/16. For the constant branch 20(15/16)^47<1. For f≤7/8 use the endpoint 7/8. For f≥7/8 express the nonconstant branch and tag overlap using a parameter 0≤t≤1,

    h₀(t) = 1/(1+t²),     f(t) = [7+2t/(1+t²)]/8.

The score decreases and p increases. For j=0,…,255 bound the product on [j/256,(j+1)/256] by its two favorable endpoints. Set a=256²+j², b=256²+(j+1)². Each exact check is

    20 · (256²)^47 · [64b²+(7b+512(j+1))²]^26 < a^47 · (128b²)^26.

[Lean](Trials.lean) reduces all 256 integer inequalities in the kernel. The rational upper envelope from this grid is below 0.049978. There is no independence assumption on the score history. The statement is frequentist and prospective.

For sharpness allow the separate charge path to place the maximizing hidden input before every trial. This is an adversarial member of the class, not a preparation required from the tester. Identical tags with a sealed-level score of 15/16 force at least 47 score trials. The perfect obstruction at f=7/8 forces at least 25 comparisons since (113/128)^24>1/20. The remaining 72-test candidate 47,25 fails at t=1/15, f=403/452, h*=225/226 by the attaining construction. The same attack defeats 48,25. The three strict lower bounds and the stronger 55,25 case (hence also 48,25) are also checked in Lean. These costs do not optimize over other tests, collective measurements, or an experimentally restricted charge path.

An accepted test can be interpreted as rejection of the entire region h*^47 p(f)^26≤1/20. Even its complementary closed region with ≥1/20 is disjoint from the norm-one obstructions by the strict envelope. On that compact parameter set there exists a common contraction strictly below one. Two pure tags can always be compressed isometrically to their at-most-two-dimensional span before optimizing over the unknown processor. The [semialgebraic bound](COHERENT.md#2-reduction-from-all-future-histories-to-one-projection) applies. We have not computed a sharp numerical mixing time for this set.

## Costs and applicability

With the VIII four-eight-four charging routine the score path uses 752 detector reads, 94 physical calls of U and 47 terminal corrections at most four pulses each, plus 47×91 period turns. A scoring call can reuse the installed rank-one test. Each passive comparison requires one first tag and, with independent fair group labels, another two emissions in expectation to get the opposite group. For a completed schedule with no early abandonment this is 78 tag emissions in expectation (624 additional sensor reads and 3,822 period turns at eight reads per emission), 26 actual joint measurements and storage for the first tag through a random delay. A fixed upper cutoff can instead withhold certification on shortfall. These are separate resources. A dormant copy, imperfect conditional tag purity or a leaked intervening control can defeat the premise. No shots have been run.
