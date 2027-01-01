# Seven probes on one closed walk

## Optimal probes under the kernel promise

The 55-call example has an additional operational consequence. Its 63 guard columns are precisely the nonzero elements of the six-dimensional space $U=\operatorname{im}\Gamma$. The zero-constant quadratic functions there have dimension $6+\binom62=21$ because singletons and pairs in any basis identify every coefficient. The [independent traversal](full.txt) gives 21 independent kernel columns. They therefore realize **every** such function. To read the trace of an unknown kernel element one must implement the full quadratic functional even under the kernel promise.

In a deterministic exact query model each evaluation costs one use of the same unknown loop at a chosen guard. On the all-zero branch of any adaptive procedure the demanded functional must belong to the linear span of the evaluations, or the invisible subspace would contain a counterexample. Thus a shortest plan expresses $\Gamma$ as a sum of outer products. Rank six and zero diagonal require at least seven rows. Seven suffice as in [the explicit panel](Frontier.md). This gives a worst-case optimum even with adaptive row selection.

There are exactly **288** unordered minimum panels. Define the nondegenerate alternating form on $U$ by $\beta(\Gamma x,\Gamma y)=x^t\Gamma y$. If $A$ has seven probe columns with $AA^t=\Gamma$, then $A{\bf1}=0$ and its sole dependence is the sum of all columns. The transpose maps the actor coordinate space onto the even seven-bit space. The form on that space is ordinary dot product. For $u=\Gamma x$, $v=\Gamma y$, the equality $\beta(u,v)=(A^t x)^t(A^t y)$ identifies the two forms. The preimages of the columns under the resulting isometry are $e_i+{\bf1}$. Consequently every two distinct columns pair to one, and conversely any such seven columns give an isometry and the required outer product.

Ordered panels are simply transitive under symplectic changes of coordinates. Count symplectic bases by choosing a nonzero first vector, then a partner pairing to one and recursing on their orthogonal complement. The number of unordered panels is
$$
 \frac{(63\cdot32)(15\cdot8)(3\cdot2)}{7!}=288 .
$$
[Enumeration](panels.py) finds the same count as seven-cliques and checks all 288 outer products. The [atlas](atlas.html) lets the reader move among all of them.

## Three setup contracts

Starting at mask zero with guard 1, breadth-first search of the live actions gives the minimum setup price for each probe. With seven independent fresh starts, the unique cheapest seven-row panel has total setup **20**. The native panel has setup 28. The [full histogram](panels.json) includes prices through 88.

| Guard | Shortest call path from zero | Sign on long witness |
|---:|---|---:|
| 1 | empty | 0 |
| 14 | 041 | 1 |
| 17 | 0 | 1 |
| 18 | 04 | 1 |
| 40 | 04125 | 1 |
| 72 | 04126 | 1 |
| 108 | 0412 | 0 |

If the same recipient persists and each probe returns the grade, the open route **0412556** visits these seven rows in seven setup calls. Read at the root, after each of the first five steps, and at the end. Six steps cannot suffice. A six-step visit to seven distinct rows would give a sum of fresh-start distances at most 21. The histogram forces the displayed panel. Its induced adjacency is a path ending at a fork with two leaves, with no Hamilton path. This argument minimizes setup among minimum-use plans.

If instead one final sign is available at the original recipient, append **62140**, the reverse of the path to the last leaf. The setup then costs **12**, and replacing each read by an application of the unknown loop yields one closed comparison. All seven returned signs accumulate centrally. Without those applications the two consecutive 5 calls cancel and the remainder retraces exactly. The final bit is therefore the trace. At length 55 the total is $7\cdot55+12=397$ calls before any separately priced read. [Direct replay](panels.py) checks this concatenation on all 21 basis words.

Twelve is sharp for closed setup. Any seven-probe panel affinely spans $U$ since the sole linear dependence has odd weight. Each setup actor can change guards only along its one column of $\Gamma$. At least six distinct directions must be used. Returning the independent mask requires every hitting actor an even number of times. This lower bound also holds if more evaluations are used, because any representing family must linearly span $U$ and a family in a proper affine hyperplane with constant value one would give zero contraction of $\Gamma$ against its defining functional, by the zero column sum. The all-zero transcript gives the adaptive version. These prices assume repeatable access to one sign-preserving target and an allowed matched read. A grade-only interface erases the result.
