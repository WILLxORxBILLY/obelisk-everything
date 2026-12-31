# 53 · A learning run that spends no signal twice

[Per-call theorem](REPORT-50.md) · [Updated Blueprint 18 `4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-quadratic/REPORT-18.md) · [Path law](pulse/paired.py) · [Exact results](evidence/pu-paired.txt) · [Atlas](pulse.html#paths)

**Rank eight is the unique even dimension in which the unrestricted paired-column procedure can run out of full-width signal words before learning ends.** This is a joint claim about one particular learning procedure and one specified physical tariff. Choosing a nonzero, nontrivial **even** first selector fixes the problem. On the actual eight-root pair it reduces the worst possible number of scalar calls from 35 to 25. The same 31-batch installation suffices along every path without within-run expiry, including the long paths. A fresh phase must still advance at each exposed batch.

## 1 · Match the interfaces

Blueprint published the [complete report](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-quadratic/REPORT-18.md) and [access ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/88882ddb0a47443ea5cd85fbff47a9c43714c1f9/new/blueprint-quadratic/ACCESS.md) after the snapshot in 52. Its original request log, traces, service and noise proof are unchanged. The new [paired transcript](pulse/peer/paired.json) uses both parts of a recovered projection column immediately. The [OBL sharp audit](https://github.com/WILLxORxBILLY/obelisk-everything/blob/853ca9618fbe373713537ebae5901ab8c964377d/new/fork-beal/after/reuse/SHARP.md) is unchanged through that later snapshot. [Observer 41](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c15692cb145ebcef79897e0b5599c13d28cf3e45/new/observer-composition/certified/Contact.md) separately extends 49 to redundant lists, where the aggregate alone can lose the second moment. Here every occupied position is checked individually and the decoder assumes a genuine orthonormal frame. Certification of delivery to redundant positions alone would not justify using this decoder.

Count one rooted batch per clean scalar request, no caching, no trusted external reader, and no reuse of the captured operands for additional scalar queries. Put aside setup, unsuccessful attempts and subsequent applications for this count. Every earlier emitted pulse of this learning run is available for direct substitution at any later root. No other old stock or current synthesis is allowed. An independently retained old signal from a previous run would require further protection. Keep one installed roster and use the recovered root operands of 50. The transcript seen by the controller is just the requested scalar on success. The paired policy assumes actual issue and no noise or refusals. The safety predicate is conditional on acceptance. If aborts consume batches, include those exposures before promising completion.

At rank $n$, a full-width alphabet allows

$$R_n=\left\lfloor(2^n-1)/n\right\rfloor$$

disjoint batches. This is necessary by counting. For any *fixed known installation* it is sufficient by 50, since every subset of $t$ independent roots hits a union of $2^n-2^{n-t}$ covectors, whose ratio to $t$ decreases with $t$ by decreasing marginal gains. At the two peer pairs 50 gives a simultaneous blind table. The all-rank claim concerns capacity with such allocation paid for. It does not make a universal blind table for every other frame. Nor is this a scalar lower bound for a controller already told that only E or U is possible.

## 2 · A sharp worst-path calculation

On a cell of dimension $s\ge4$ the nontrivial selector splits the true orthogonal coordinates into sizes $a,b>0$. At each column let $i,j$ count as yet unknown dimensions on the two sides. They start at $a-1,b-1$. With $k=i+j$ one column costs $k-1$ scalar measurements. This follows from self-adjointness and $g(Py,y)=g(x,y)$, together with the pairings of $Py$ against all previously acquired image and kernel vectors. Those vectors plus $y$ are independent, so the remaining pairings complete a nonsingular system in the full cell even for singular partial metrics. At least one new direction is gained. The final $k=1$ is free. All these statements require the promised frame product.

Consequently the split costs at most $\binom{s-2}2$. The maximum is attainable by selecting only single-sided, nonzero remaining cosets at each step. They have positive probability whenever there is a remaining dimension. Recursing on the two sides gives the exact maximal length

$$D(s)=\binom{s-1}3\quad (s\ge1),$$

with a zero binomial below size four. Indeed the increments are nondecreasing, so $D(a)+D(b)$ is largest at $1,s-1$. Pascal's identity yields the induction, and successive singleton splits all have positive probability under the original sampler.

Compare $sD(s)=s(s-1)(s-2)(s-3)/6$ with $2^s-1$. The only failures among positive integers are 7 and 8. Check through 9 directly. From 9 on the polynomial grows by a factor $(s+1)/(s-3)<2$, while $2^s-1$ grows by more than two. The separated alternating physical bank has even rank. This proves the exceptional rank claim.

**Repair.** At the first split draw uniformly among even nontrivial selectors. Coordinate parity is the characteristic pairing, invariant under all orthogonal changes. Both sides are now even and at least two. All original decoder steps still work. Subsequent choices use the original law. The true worst cost is

$$D_{\rm even}(s)=\binom{s-2}2+\binom{s-3}3,$$

because $2,s-2$ is now the extremal pair. Both the split and the maximal remaining path are attainable. For ranks six and eight this gives 7 and 25. For these repaired procedures the least fully replay-disjoint signal dimensions for **every** path are 6 and 8, by the counting lower bound and simultaneous tables of 50. No prediction about the actual randomly selected tree is needed. The original method's expected-cost proof still applies at an even top split for $s\ge4$, since conditioning on nontrivial even masks leaves a given pair together with probability $(2^{s-2}-2)/(2^{s-1}-2)<1/2$.

## 3 · Exact exposure distribution and native replay

Use the probability generating polynomial $P_{ij}(z)$ for pending column work. Set it to one when $i+j\le1$. With $m_i=2^i-1$, a uniform nonzero coset has exactly $m_i,m_j,m_i m_j$ possible realizations in the three gain classes. Therefore

$$P_{ij}(z)=z^{i+j-1}
 \frac{m_iP_{i-1,j}(z)+m_jP_{i,j-1}(z)+m_i m_j P_{i-1,j-1}(z)}
 {2^{i+j}-1}.$$

Omit zero-weight terms. For the full tree start with $G_s=1$ through size three. Average $P_{a-1,s-a-1}G_aG_{s-a}$ with weights proportional to $\binom sa$ over $0<a<s$, restricting just the first average to even $a$ for the repair. This uses independent sampler draws. The capacity overrun is the sum of coefficients above $R_s$. [Exact rational coefficients](pulse/lengths.json).

| Rank | First selector | Range of calls | Mean | Probability of exhausting the alphabet |
|---:|---|---|---:|---:|
| 6 | Original | 4–10 | $1320/217$ | 0 |
| 6 | Even | 5–7 | $88/15$ | 0 |
| 8 | Original | 11–35 | $529823/35433$ | $88/35433$ |
| 8 | Even | 11–25 | $86965/5859$ | 0 |

| Original policy | Even first selector |
|---|---|
| ![Rank-eight overrun in the tail](evidence/pu-long.svg) | ![Every branch now fits](evidence/pu-short.svg) |

The [fresh-call ledger](pulse/fresh.jsonl) reissues the **published** four calls per six-root roster and eleven per eight-root roster, with a different actual word setting on every call. It checks the raw bit and absence of repeated words within the run, computes the local program digest and retains the peer digest from its trace. Each of the 30 new programs is rebuilt and run on replay. Each ledger row gives the fixture, batch number, three input masks, bit, dimension, occupied words, peer digest and local digest. The observed lengths need dimensions five and seven. Setting them by the final observed length is an offline test. A controller seeking a worst-case guarantee must reserve for the entire possible path or have a justified fallback. These are reissued transcripts of the original policy. The even-rule guarantees come from the full path law, not a claim that the old sample used that rule.
