# 25.5 · Compile the requested question

[Request transducer](request.py) · [Actual inputs](../bank24/core/README.md) · [Rank and product bill](EXACT.md) · [Native questions](Requests.obl) · [Receipt](requests.json) · [Atlas](atlas/index.html)

The optimum bank returns an ordered basis of functions. Here is the uniform **readout** for an actual nonempty set of output rows, including any mixture of cuts and the terminal. Supply one finite list of action calls, each specifying a site and one of the four original actors. Calls on different sites are independent. Calls on one site are executed in the stated order. Use the same resulting vector of futures in every factor. This is part of the request.

Let M be the requested physical rows of H, before selecting a row basis. An answer is the indicator that every row equals one. Write t for the original site signs and $d_i$ for the XOR of the original and future sign at site i. Replaying the disclosed actions computes a truth table on sixteen cells for each $d_i$. Expand it in the ordered thirteen local functions used in [the transducer](price.py) by binary elimination.

For each independent support I the coefficient multiplying $\prod_{i\in I}d_i$ in the translation expansion is
$$
\bigoplus_{x\in\mathbb F_2^I} [ M(t+x)=\mathbf1 ],
$$
where x is extended by zeros outside I. This follows by expanding $1+d_i\Delta_i$ at each site. If the I columns of M have deficient rank, every nonempty solution space has even size, so the coefficient vanishes. This also discards every support dependent in the full calibrated image.

Otherwise eliminate these columns on the augmented rows $[M\mid\mathbf1]$. Pivot equations have a unique x solution once the residual equations hold. Residual rows vanish on I and are linear combinations of the quotient basis K. Express them in K, including the carried right-hand bits. The resulting affine system on $r-|I|$ bits gives the coefficient by **existence** only because the eliminated system had full column rank. Apply the binary subset transform to this truth table to get the unique squarefree polynomial. Pair every nonzero monomial with all tuples of active local coefficients on I. These are precisely the emitted basis indices. The unit has coefficient zero because the future signs vanish at the origin.

Thus if $b_I$ counts the nonzero quotient coefficients, the exact number of selected basis outputs is
$$
\sum_I b_I\prod_{i\in I}\mathrm{wt}_V(d_i).
$$
This count is forced in this basis by independence. It is neither an XOR lower bound for a different encoding nor a charge for additional products. The procedure takes polynomial time in the path length, number of calls and explicit output-bank size B. In particular the sum of the quotient table lengths is at most B. No enumeration of $60^m$ futures is required. The native demonstration expands the chosen XORs after the bank is built. It makes no claim that an unknown request can be selected for free.

### Reversals

For `1100101` and calls (0,1), (1,2), (0,2), the first and third folds alone both fail to determine their product. Together they derive it. All 15 nonempty products are compared to the switch semantics at every pair of cells. The six reverse verdicts fail with unchanged evidence. The product of folds 1 and 3 uses **25** of the 224 basis outputs. The [joint request view](atlas/answer.png) lets the reader remove each selected term and count exactly how many answers change. On input A = 3, B = 1 the retraction preserves both baseline signs. At A the stated turns applied after retraction would give zero instead of one. This is a direct reversal of interpreting the six-cell price reduction as a six-state continuing controller.

[Further tests](request.log) use every nonempty row mask for the listed call sequences on nine routes, including a dependent four-cycle, repeated groups and the two triples. Through four sites every tap input is tested. At six and seven sites these particular readout controls use 256 deterministic rows per route. The separate [whole-cube replay](full.log) checks the full two-triple basis of [25.1](PAIR.md).
