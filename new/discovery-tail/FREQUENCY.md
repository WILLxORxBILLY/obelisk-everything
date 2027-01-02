# Expected and observed frequencies

The objective in the [original contract](../discovery-exact/THEOREM.md) is long-run expected mean turns. Under this objective even the *observed* fraction of eighth turns converges in mean absolute error to the stated constant. For every policy attaining the optimum on sample paths, including the published controller, the fraction converges almost surely. This distinction matters for policies with arbitrary memory and private randomization.

Let Xᵢ be the entry type on warm trial i, Tᵢ its movement, and b the bounded optimal price. Condition on the past and the private seed for the current decision tree, independent of the fresh object. Write δᵢ for the conditional expectation of

    Tᵢ + b(Xᵢ₊₁) − b(Xᵢ) − g.

It is nonnegative. Each tree projects to a finite physical observation and action tree of depth at most 24. The set of possible positive slacks therefore has a strictly positive minimum if nonempty. Subtracting δᵢ gives bounded martingale differences, whose averages vanish almost surely (for example by Azuma's inequality and Borel–Cantelli). The prices telescope. Consequently, on paths with limiting mean g, the density of nontight decisions tends to zero almost surely. For controllers with limiting expected mean g the expected density tends to zero, hence the density tends to zero in probability.

Apply the same bounded-difference argument to the indicators of each entry, projected tree and next state, and of each duration. More precisely, for every fixed entry-tree pair and outcome, subtract from its observed joint indicator the pair's indicator times the conditional outcome probability. These differences again have zero conditional mean. There are only finitely many such tests. Any limit of empirical pair frequencies when the exceptional density vanishes must therefore obey flow balance, as the beginning and ending state counts differ by at most one.

The [forced occupation proof](../discovery-exact/GLOBAL.md) then removes type 387 and fixes the state marginal π. The marked law in [KERNEL.md](KERNEL.md) is common to all tight decisions at the other entries. Every such empirical limit must thus have exactly the same fraction of eighth turns. Compactness gives almost sure convergence in the sample-optimal case. For the expected objective, every subsequence has a further subsequence along which the nontight density vanishes almost surely. This gives convergence in probability along the original sequence. Since the fractions are bounded, they converge in mean absolute error as well.

This gives no deterministic density guarantee against an adversarial input stream. The operation cap and identification guarantee remain pathwise. The invariant frequency uses fresh independent uniform inputs.
