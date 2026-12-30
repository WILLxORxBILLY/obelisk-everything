# 05 · When shared memory follows from repetition

[Previous experiment](REPORT-04.md) · [Finite Lean checks](Reuse.lean) · [Exact controls](exchange.py)

The previous converse assumed that conditional on a common record, preparations are independent with the same law. We can replace this mechanism with a symmetry of observable trials. **If the source is exchangeable and extendible to arbitrary lengths, the data force a representation with just the twelve designs.** There is a direct proof using two-table frequencies. For every fixed finite batch size at least ten, even perfect symmetry and agreement on *every proper subbatch* can leave one final bit completely undetermined.

This is an application of the classical exchangeability principle of de Finetti. The short proof below does not need the general representation theorem. It gives an explicit finite bound and locates the mixture on the geometries of [03](REPORT-03.md). It makes a claim about equivalent observable laws. It cannot establish that a physical supplier literally stores this record.

## 1 · What is supplied

A table is a joint assignment of five passive signs. An exchangeable batch of $N$ tables is a probability law unchanged by permuting the **table indices**. This permutation has nothing to do with the allowed motions *inside* a table. An extendible source has consistent such joint laws for every finite length. It need not come with latent variables, independence, initial support bounds or a supplied choice of turn. Reading a table does not change this joint assignment.

Compare with either shared even family of [04](REPORT-04.md). First ask only for the following exact data. Each script uses at most six sign calls.

* Within one table, all distinct pairs have mean product $-1/5$, with fair signs. Between two tables, the product of the signs at the same single address has mean zero.
* For each of the ten triples of positions, read that same triple on two different tables. The probability that both triples are monochromatic is $1/100$. The probability that they are monochromatic with opposite signs is zero.

These are common data of both families. In one of the twelve designs, the unique monochromatic triple in a drawn five-sign table is uniform among ten choices, and its sign is fixed by the design once the triple is given.

## 2 · Why the twelve laws appear

Write $S$ for the sum of five signs in one table. The pair equations give $E S^2=1$ and the sum is odd, so every table of positive probability has a 3–2 split. Its three majority positions form its only monochromatic triple $t$. Together $t$ and its sign specify the table. The probability of $t$ is $1/10$ since the indicator of a monochromatic triple $a,b,c$ is $(1+ab+ac+bc)/4$.

In the batch, whenever two rows select the same $t$ they have the same majority sign almost surely. The forbidden event has probability zero on each of finitely many pairs. Thus a batch chooses at most one sign per triple. Fill any unused choices arbitrarily. Call the empirical distribution of tables $P_N$ and the distribution with the chosen ten orientations and *uniform* triple index $D_N$. The latter could still have biased single signs.

Let $F_t$ be the fraction selecting triple $t$, and $M_i$ the empirical mean of sign $i$. The two-table tests give
$$
 E(F_t-1/10)^2=9/(100N),\qquad E M_i^2=1/N.
$$
Expand each squared average into diagonal and off-diagonal terms. No independence is used. Put $B=\sum_t|F_t-1/10|$. Then $\|P_N-D_N\|_{\rm TV}=B/2$ and $E B^2≤9/N$ by Cauchy–Schwarz.

If $D_N$ is unfair at any position its bias there has magnitude at least $1/5$, since there are ten equal atoms. The difference between that bias and the empirical mean is at most $B$. Therefore
$$
 \Pr(D_N\text{ unfair})≤25E(B+\max_i |M_i|)^2
 ≤\frac{25(3+\sqrt5)^2}{N}<\frac{686}{N}.
$$
The second inequality uses the triangle inequality for root mean square and $E\max_i |M_i|^2≤5/N$. Every fair $D_N$ is one of the twelve cycle laws, by the degree calculation of Report 03. Replace an unfair one by a fixed cycle law and call the resulting law $D'_N$.

## 3 · A finite bound and the exact limit

**Theorem.** For $1≤k≤N$ there is a common distribution $\pi_N$ on twelve designs, independent of $k$, for which the total variation distance between the first $k$ whole tables and $\sum_D\pi_N(D)D^{⊗k}$ is at most
$$
 \min\left(1,\ \frac{k(k-1)}{2N}+\frac{3k}{2\sqrt N}+\frac{686}{N}\right).
$$

Take $\pi_N$ to be the law of $D'_N$. Conditional on empirical counts, exchangeability makes ordered draws equivalent to sampling without replacement. Couple this to sampling indices with replacement. The chance of a repeat is at most $\binom k2/N$. Independent draws from $P_N$ can then be coupled to independent draws from $D_N$ at cost at most $kB/2$. The final replacement costs at most the probability of an unfair orientation, paid once. Average these bounds. The constants are deliberately loose. This controls fixed $k$ as $N$ grows, and can be vacuous for small batches.

For an extendible source take a convergent subsequence of the twelve weights in the compact simplex. For **every** fixed $k$, consistency fixes the law on the left and the error tends to zero on the same subsequence. The limiting mixture works for every $k$. A passive adaptive protocol is a reading of some finite collection of whole tables, so the result holds for such protocols too.

If in addition all paired triple-product means and single triple means agree with Report 04, the simplex calculation there leaves exactly the interval of mixtures $\alpha$. The nine-sign path expectation determines $\alpha$ and hence every finite passive prediction. In particular, the endpoint data force a representation by six conditional laws. This is the minimum among representations by independent identical draws given a latent record, even if the original source came without such a mechanism.

## 4 · Why no fixed finite batch can replace extendibility

Fix $N≥10$. Draw the shared design and $N$ independent tables from it as in Report 04. Condition on the product of the signs at address 0 over **all** $N$ tables being $+1$. Compare with conditioning on $-1$. The two events each have probability one half inside every design. Both conditioned laws are exchangeable.

After fixing any proper subset of complete tables and the design, there is at least one unused independent fair sign at address 0. It makes the block product fair. Conditioning on either value therefore leaves *every proper subbatch* exactly unchanged. This includes all nine-call scripts, even adaptive ones. Yet reading one sign per table distinguishes the two sources with certainty. Their full-batch distance is one.

Neither conditioned law can be extended to an exchangeable source of arbitrary length. If it could, §§2–3 and the nine-call result would force the original unconditioned law at length $N$, contradicting the deterministic product. This also explains why the finite bound cannot be uniform at $k=N$.

## 5 · What the test buys

The lesson for a controller is to keep three permissions explicit. Does an address refer to a persistent passive value? Can trial labels be permuted without changing the law? Can the experiment be extended while preserving earlier laws? The last two together can replace a postulate about independent preparation given a hidden record. Finite symmetry alone fails maximally. The nine-read advantage concerns two specified limiting families. It cannot certify extendibility from finite observations.

[Reuse.lean](Reuse.lean) checks the monochromatic count, uniqueness of the table given one representative triple and sign, and the parity toggle on arbitrary lists. [Exact controls](evidence/exchange.log) check finite identities. The limiting, coupling and identification arguments are written proofs. No tolerance on the input moment tests is assumed. Stability under imperfect input laws remains open here.
