# 5 · One actor for repair, sixty-four for optimal contrast

## What is forced

This is a second, dimensionless meaning of persistent signal. It is independent of the radius in [Signal](SIGNAL.md). The latest [Entropy 48 charged comparison](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ffe776342cd222a9c6050edbf2796c689f6e55bc/new/entropy-geometric-frontier-20261228/floor48/Charge.md) optimizes lists of charge-one readers. The [diameter theorem](GATE.md) requires an actor outside that bank for arbitrary repair. What if such actors must also be counted as readers?

Let V have even binary dimension 2m≥6, s=2^m, N=s². Let B be nondegenerate with plus-type quadratic refinement q, meaning Σ_x (−1)^q(x)=s. Exclude zero. Write M for the q=1 panel, H for the remaining nonzero vectors. Use normalized counts p_x on V excluding zero. Let ρ=Σ_H p_x be the singular share. For d≠0 set

    χ_d(x)=(−1)^B(x,d),   z_d=(2q(d)−1) Σ_x p_x χ_d(x),   γ=min_d z_d.

This measures the worst oriented margin across **all** differences. Counts can be rational empirical proportions or limiting real frequencies.

| Allowed singular readers | Optimal γ | Positive exactly when |
|---|---:|---:|
| One fixed w | (1−sρ)/(s−1) | ρ<1/s |
| Free choice | (1−2ρ)/(s−1) | ρ<1/2 |

For **every** 0<ρ≤1/2 attaining the second optimum requires at least N/4 distinct singular readers. Exactly N/4 suffice. The full set of optimizing lists up to frequency is explicit below. On the original eight this is 64 out of 135 possible singular actors, compared with one for reachability. At ρ=1/4, the one-actor optimum is −1/5, the free optimum +1/30.

## Supplied accounting and proof

Every occurrence in the specified reader list counts once. Rearranging the list does not affect its score. This is an optimization over preparations at a fixed share. A repair script by itself does not ensure that the list of its actors has the required frequencies.

Write a_d=2q(d)−1. Completing the quadratic square gives Σ_{d≠0} a_d χ_d(x)=1+s a_x for x≠0. Also |M|=s(s−1)/2, |H|=(s−1)(s+2)/2. The uniform charged list U has z_d=1/(s−1) everywhere, by character orthogonality. For any reader x≠0 the sum of its scores on d in M is s a_x/2. Thus averaging over M bounds γ by (1−2ρ)/(s−1). For ρ≤1/2 it will be attained below.

For a single singular w let J be those d with a_d χ_d(w)=−1. Its size is |H|. Every charged x contributes (s+2)/2 on this set, obtained by subtracting the cross sum Σ_{d≠0}χ_d(x+w)=−1 from its total s+1, and halving. Thus the average charged contribution on J is 1/(s−1), whereas w contributes −1. The resulting upper bound is attained by (1−ρ)U+ρδ_w.

For 0<ρ≤1/2 let γ₀=(1−2ρ)/(s−1). Equality in the charged average requires every charged score equal γ₀. On H put t_d=z_d−γ₀≥0. Subtract the list (1−2ρ)U from p. The remaining measure has total 2ρ and Fourier coefficients zero on M and −t_d on H. Its value at zero must vanish, so Σ_H t_d=2ρ. Inversion now forces

    p = (1−2ρ) U + Σ_{d in H} t_d V_d,

where V_d is uniform on the affine hyperplane B(x,d)=1. Conversely each such V_d has its only nonzero nonconstant character at d, of value −1, hence contributes a positive unit oriented score there. Exactly N/4 of its N/2 points are singular, since the sum of χ_d over M is −s/2. Thus every such list works. Nonnegative mixing cannot shrink the singular support below N/4. Selecting just one d attains that bound.

**Higher loads.** For ρ>1/2 use a different attaining list. Averaging over H gives [(s+2)/2−sρ]/|H| by subtracting the charged sum from each total. This exceeds the charged average at positive ρ. Uniform shares separately on H and M produce constant scores within each class by the same character identity. Hence the charged upper bound remains sharp throughout. The mixture classification above is stated only for ρ≤1/2.

## Minimum repair and next test

At s=16 and ρ=1/4 the [exact check](contrast.py) realizes both optima with 3,840 counts and checks all 135 possible single singular choices and all 255 differences. [Data](data/contrast.json). With a growing cumulative reader list, convergence of frequencies to one of these mixtures suffices for convergence of the margin. Neither arbitrary fairness nor the return theorem forces the mixture. The result does not derive a detector magnitude from empirical contrast. Distinguish actual actor usage from visiting pre-states, and freely chosen productive turns from mandatory error correction.

## The optimum survives actual productive use on a single moving grade

Here the counted reader is the **offered actor on a hit**. A program must be a closed word of such hits. This is a stronger requirement than a frequency table. It does not impose a prescribed order of repairs.

Every rational list with positive count on all charged actors is realizable up to a common multiplicity. Start at any nonzero x. For every actor a with positive count, find a same-charge-as-x nonzero y with B(a,y)=1. Such a y exists by the one-constraint version of the affine argument in [Gate](GATE.md). Visit it by charged turns only and retrace. Reserve the resulting even number of charged uses of each kind in the list, multiplying the whole list by a sufficiently large even number. At the visit for a, spend its remaining even count by pairs of hits on y. The first hit preserves the comparison and the second undoes the first. This achieves the exact proportions on a single closed word. At the boundary ρ=1/2 a single V_d is realized at d by pairs of every hot actor. Thus in the positive-margin range all attainments above can be made productive when frequencies are rational. Initial segments may have worse scores. For a repeated period of length P and a length n window the absolute error on any score is ≤2(P−1)/n by stripping whole periods.

**Exact shortest period at ρ=1/4 with minimal singular support.** On the original eight the 135 sets H∩{x:B(x,d)=1} for singular d are distinct by [enumeration](contrast.py). Hence a 64-support optimizer must use one V_d. Its singular hot frequencies are 1/256 and charged cold frequencies 1/240. Both classes occur. The period is at least lcm(256,240)=3840.

The [constructed words](data/tour.json) attain that period and the comparison one-actor optimum at the same length. Both start and finish at 6. The good word first spends 16 copies of each charged actor, using paired detours to reach cold actors, then 15 rounds of the 128 actors hot at 6. For an odd repetition count, the simple echo argument alone would double the period. Instead split the hot half into 32 fours. In the silent three-dimensional span of 9,96,144 perpendicular to 6, choose two independent directions also silent to the current representative. Each affine four is pairwise silent with sum zero. Each can therefore fire once in sequence at 6, remain hot and restore 6. [Generator](tour.py) checks the partition, every hit, the return and every oriented score. The native [first](data/Tour0.obl), [second](data/Tour1.obl) and [third](data/Tour2.obl) panels certify all 338 distinct actor/input pairs from the two words. The order is checked separately by replay. This is a scheduled family of mathematical turns, not a self-triggering clock or a guarantee that an exogenous stream of repair jobs has these counts.
