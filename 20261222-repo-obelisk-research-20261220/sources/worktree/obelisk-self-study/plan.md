# Follow-up protocol

The paired-variable example and first 320 SAT cases have already been inspected. Treat them as exploratory. Choose each next probe to minimize the number of irredundant conflicts crossing the resulting cut. Break ties by the original probe number. No truth labels from the solver or timing data enter the order.

Evaluate without retuning on 128 new six-variable formulas. Use seed 12132026, 26 clauses per formula, each drawn as three distinct uniform variables with independent signs. Count peak states and total expansions against the input order on the same instance. A tie counts separately. Compare exact optima, multiplicities and least masks against the shipped search. Use enumeration of all 64 assignments for a separate check. Include unfavorable results.

For the stress test use a subdivided complete graph on four primary vertices. At every cut with two primary vertices on each side, enumerate all prefix and suffix choices. Count distinct nonzero rows of the success table. Prediction before scoring is at least four at every such cut.

## After scoring the greedy rule

Try ordering only by connected component of the minimal conflict family, preserving within-component order. This follow-up uses the same cases, so the comparison with the greedy rule is exploratory. The peak and total expansions should never increase because components are independent. Check every simple graph on five probes, including disconnected graphs, and the original runs. The claim concerns the number of states, excluding preprocessing and runtime.
