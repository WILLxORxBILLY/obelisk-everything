# The eighth turn is globally necessary

**Among controllers minimizing the limiting expected mean turns, the minimum warm peak is eight and the minimum limiting expected mean readings is 11.500031588208754.** Both are attained by the same controller. The exact read fraction is in the [last line of the certificate](evidence/invariant.log). This strictly separates minimum mean movement from minimum mean reading under the combined cap.

[Exact movement theorem](THEOREM.md) · [local rigidity](RIGIDITY.md) · [mandatory exits](exits.cpp) · [count matrix](evidence/exits.out) · [chain audit](invariant.py)

## Determine the handoffs every optimal decision must make

Call a one-trial policy tight when its expected turns plus exit price equal g plus entry price. Fix an entry orbit. A tight paid policy attains equality at every relaxation used to price its chosen prefix, since all inequalities point the same way. In particular, each free group of positive mass must itself attain its exact free value. Skipped observations are simulated by ignoring answers. No orientation, history or sign convention restricts this comparison.

For a free group with n supports, bound below its vector of endpoint probabilities multiplied by n. At a terminal chart return the unit vector of its orbit. At a forced observation split, add the child bounds. Both signs have the same lower bounds even if they lead to different actions. At an exhausted chart take the componentwise minimum over **all** equality moves. The scaled cost strictly decreases along such moves. At full rank the spread below one requires stopping at a candidate chart if already there. A loose bound can leave the sum below n. A sum of n forces the entire vector.

For the 85 uncorrected starts repeat this calculation for every minimizing covering word. For the four corrected starts use every competitive option from the third-stop split, retaining all equality cases. Use the free suffix only when its value is attained, otherwise count zero guaranteed exits on that suffix. Again take componentwise minima. The [tie log](evidence/exits.log) records the nonunique words and the one incomplete row. All 88 other rows sum to 270. At type 387 the 246 guaranteed exits already suffice.

## No exceptional long-run policy can avoid these decisions

In the directed graph of positive guaranteed counts every start has a path of length at most three to 759, and likewise to 2062. Each edge has conditional probability at least 1/270 under any tight decision. The set reachable from 759 contains exactly the 88 complete rows, which consequently form a closed irreducible class. The incomplete row 387 is transient. Each complete row agrees with the independently replayed signed controller. Its [unique stationary distribution](evidence/study.json) is checked by exact rational balance, nonnegativity and normalization.

For clarity, this also controls history dependence and decisions that occasionally accept a price loss. Fix random choices for the current trial. With a finite observation alphabet, finite actions and at most 24 operations, there are only finitely many distinct projected decision trees, including signed orders. Price slack is nonnegative and any strictly positive slack is separated from zero by a fixed positive gap. Telescoping shows that if the average expected movement converges to g, expected frequency of such nontight decisions tends to zero. The same holds for a limsup optimum by the liminf lower bound.

Take any convergent subsequence of expected empirical state and decision frequencies. Boundary terms vanish, so the limit obeys flow balance and uses only tight trees. No mass can remain at 387 since no complete row returns there and every tight row at 387 has a positive chance to leave. On the remaining class the transition matrix is forced. Every such limit thus projects to the same stationary vector π. This proves convergence of the expected state frequencies without assuming stationary control.

## Consequences

The [local calculation](RIGIDITY.md) forces an eight-turn input for every tight tree at 759. Its stationary mass is about 0.000389033. Even the crude probability lower bound π₇₅₉ / 4,320 is positive. Thus a seven-turn ceiling cannot attain g. This does not identify the smallest possible frequency of eighth turns. The witness has about 7.648 per million warm trials.

All trials need at least 11.5 readings in conditional mean. Each tight decision at 759 and 2062 needs at least 12/270 more. Hence the limiting lower bound at optimal movement is

    11.5 + (π₇₅₉ + π₂₀₆₂) × 12/270 = 11.500031588208754…

The controller pays exactly this. Per million warm identifications the forced excess is about 31.59 readings over the reading minimum. No assertion is made about the optimum of a different weighted sum of the two resources.
