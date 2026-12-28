# Evaluation record, 2026-11-07 (agent-written). Findings, not decisions.

Command: `python3 -E -s evaluate_operator.py ../examples/blm-density.json`, after `python3 -E -s -m unittest test_cone_model` (16 tests, all pass).

## What was tested

The eight-octant Markov operator estimated from the Black Lives Matter density series (7 facts, 9 slices, 40 pooled transitions), scored by squared one-step error on transitions it did not see, against two baselines: identity (every fact stays in its octant mix) and uniform.

## Result

- In sample, the fitted operator beats identity: 2.10 against 3.04.
- Out of sample on a time-ordered split (fit on the first k slices, score the later transitions), the fitted operator is no better than identity at any k. Ratios fitted/identity: 1.03, 0.99, 3.18, 1.16, 1.33, 1.41 for k = 3 to 8. Uniform is far worse everywhere.
- Leave-one-fact-out: four facts slightly better than identity (0.79 to 0.97), two worse (1.84, 2.06), one undefined (Juneteenth has only two slices and does not move).
- The full-fit stationary distribution puts 0.947 of the mass in octant 7 (x above apex, y above midpoint, z above apex): the chain's long-run attractor is the necessary, constitutive, many corner. That is an in-sample statement about a chain with no out-of-sample support, so it is not a prediction.

## Reading

With 40 transitions, a pooled operator over eight states has 56 free parameters and cannot be learned. The honest conclusion is the one the playground's own research reached: the dynamics are better stated as constraints on paths than as an estimated operator until there is far more data or a far smaller parameterisation (for example, a per-axis operator with three 2×2 matrices, 6 parameters, or the hyperbolic quadrant structure imposed as a prior). The evaluation harness is in place for whichever comes next; it will say so when something beats stay-put out of sample.

## Limits

The coordinates in the series are rule-based estimates, not measurements (playground pass 1, §5.2). Octant masses use axis-independent normal components as the record declares them. The split is by time with no gap, so adjacent slices share information.
