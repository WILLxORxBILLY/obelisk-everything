# What feedback can replace

[Interactive explorer](index.html) · [Four-state proof](#the-adaptive-sufficiency-theorem) · [Eight-state proof](#the-sixth-read-theorem) · [48-table audit](#the-repair-census-theorem) · [Window proof](WINDOWS.md) · [Lean](Adaptive.lean) · [Results](census.tsv)

All exact collision and minimum-repair statements here use [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7). A target admits a decoder on the occurring readings iff every equal-reading pair has equal targets. Risk comparisons are separate statistical claims. Assumptions on the observer below define experiments. They make no claim about which experiment nature implements.

![Two hidden bits and three hidden bits](frontier.png)

## The Adaptive Sufficiency Theorem

A fixed unknown pair of bits is interrogated n times. Each answer is independently flipped with known probability \(0<p<1/2\). A probe is chosen before its fresh error, with all past answers available. Each costs one read. Randomization is allowed. The loss is one for any wrong pair. Then at **every** fixed horizon, including zero,
\[
R_n(x,y)=R_n(x,y,x\oplus y).
\]
This is an equality of optimal worst-case risks. A direct parity read has its own noise. Any two of the three coordinates work by relabelling. By **Obelisk.recovery_iff_constant_on_fibres**, any two recover the triple without noise, whereas any one merges distinct pairs. This applies to the conditional controller and even-history experiments in the [earlier review](../SESSION-JOINS-2026-12-17.md).

### Why the uniform calculation is minimax

For either menu the optimal uniform average error lower bounds the worst-case error. Conversely pick a uniform mask on the bits. For each linear question, flip the actual answer by the known answer on the mask. Run the uniform-optimal policy on those reports and subtract the mask from its guess. For every initial state this achieves the uniform average. The same proof works on the three-bit example below. There is no assumption of independent hidden bits in the minimax assertion.

### The Bellman identity

Order the states 00, 01, 10, 11. Let \(s_i\) count the reports matching state i. Put \(u=(1-p)/p\). The likelihood of a particular path under i, conditional on fixed policy randomness, is \(p^n u^{s_i}\). Adaptive question choices are functions of the preceding reports. They bring no extra state-dependent likelihood factor.

For a question Q define \(T_Q V(s)=V(s+1_{Q=0})+V(s+1_{Q=1})\). Put
\[
V_0(s)=f(\max_i s_i),\qquad V_{h+1}=\max_Q T_Q V_h.
\]
For \(f(j)=u^j\) the optimal success is \(p^n V_n(0)/4\), by summing winning likelihoods over leaves. Randomized actions cannot improve a conditional maximum. The theorem below holds for every nondecreasing real-valued f and every integer score vector, including those produced by parity measurements.

### Why only the two leaders matter

Call a balanced cut good if it separates some choice of the two largest scores, with ties allowed. Equivalently, neither side contains two scores strictly larger than both scores on the other side. At least one of x,y is good because they distinguish every pair.

**Claim.** Every good cut attains the full optimum for every positive remaining horizon.

At one read, a good cut yields the two terminal peaks \(a+1,\max(a,b+1)\) for the two largest current scores \(a\ge b\). Every other cut gives peaks bounded coordinatewise by these after sorting.

For longer horizons say Q can follow R when Q is good after either answer to R. By induction, whenever Q can follow R,
\[
T_R V_h=T_R T_Q V_{h-1}=T_Q T_R V_{h-1}\le T_Q V_h .
\]
The middle equality holds because adding two prescribed increments commutes and all four answers are summed. It never interchanges choices that depend on an unseen answer.

The remaining fact is local. Given a good Q and any rival R, either they coincide, Q can follow R, or the third cut can follow R and Q can follow that third cut. To check it sort \(a\ge b\ge c\ge d\).

* If \(b>c\), integrality ensures the first two remain eligible leaders after any one increment. Q still splits them.
* If \(a=b=c\) or \(b=c=d\), after any rival's increment a different balanced cut can still split two leaders. When a pair among three tied leaders is boosted, every other cut splits it. When a single high leader is accompanied by three tied runners-up, either its boosted partner is split from it or the two boosted runners-up offer a choice.
* In the remaining case \(a>b=c>d\), the cut \(ad\mid bc\) can follow either rival, because a and the boosted middle score can be chosen. Conversely after boosting ad or bc, either middle score can be chosen alongside a, so either rival can follow this cut.

These comparisons prove the induction. Thus the two-question operator already realizes the three-question maximum everywhere. This is stronger than an induction confined to product distributions. It supplies an optimal policy using only x and y. At every step pick two leading hypotheses and ask an available coordinate on which they differ.

[Lean proof](Adaptive.lean) formalizes the local cases, commutation, induction and equality of the two value functions. The likelihood interpretation and random-mask minimax step above are written arguments. At \(p=0\) the optimal success is \(\min(2^n,4)/4\), and at \(p=1/2\) it is \(1/4\).

## The Sixth Read Theorem

Consider the [Detector table](../../repair-lattice/README.md) after merging mutually recoverable columns. Its eight rows are precisely
\[
(r,s,t,r\oplus s).
\]
By **Obelisk.recovery_iff_constant_on_fibres**, the first three questions already recover the whole row and the fourth is redundant. Take the same noise, one-unit cost, full-state loss and adaptive minimax criterion. The menus tie through five reads. At six, the extra question reduces optimal error by exactly
\[
\boxed{p(1-2p)(1-p)^4>0.}
\]

The fourth question relates only the first two bits. Its value changes because a policy can spend the remaining budget on the third bit depending on the evidence so far. The fixed-horizon theorem for the pair compares terminal decisions about that pair. It does not guarantee interchangeable intermediate evidence for a larger decision problem.

### Polynomial certificate

Write \(z=u-1\ge0\). At a leaf use the vector of coefficients of \((1+z)^{\max s_i}\). At each node add the two child vectors for each question. Compute the coefficientwise maximum and **check that a single available question realizes the whole vector**. This last test is essential. The maximum of polynomials need not be the polynomial of the coefficientwise maxima. [Exact recursion](polynomial.py) passes this check at every visited node up to depth six for both menus. [The driver](census.py) checks the actual archive mapping and all six differences.

| Menu | Coefficients at six reads, in ascending powers |
|---|---|
| Three | 64, 312, 616, 624, 336, 88, 8 |
| Four | 64, 320, 648, 672, 368, 96, 8 |

The difference is \(8z(1+z)^4\). Multiply by \(p^6/8\) for the success gain. At 10% noise the worst-case errors are **16.0192%** and **10.7704%**. A separate scalar recursion checks both fractions. The polynomial computation is exact integer arithmetic outside Lean.

## The Repair Census Theorem

The [archive](../../repair-lattice/README.md#certified-partition) has 48 finite tables in 27 classes. Every result here concerns those finite rows. No extension to real or rational parameter spaces is assumed. Target the whole reduced row. Delete constant columns and identify columns with the same equality partition. Deleting an alias group removes every name for that partition. Under **Obelisk.recovery_iff_constant_on_fibres**, a deletion is essential exactly when two rows differ only on the deleted column. All other deletions preserve noiseless full-row identifiability.

For comparable one-bit reads I use the question “does column j equal value v?” for any occurring v. Binary columns give the original question up to inversion. Charging one unit for an arbitrary multi-valued report would give another problem. This assumption is mine.

[All deletion results](census.tsv) · [Replay receipt](census.log)

| Experiment | Exact finding |
|---|---|
| Structural deletion | 192 table-column pairs, 54 essential and 138 removable |
| Two adaptive reads, 10% noise | Two of the 138 deletions increase minimax error |
| Shortest guaranteed noiseless adaptive depth | Two of the 138 deletions increase depth |
| Sequential identification to vanishing error | 43 increase the worst leading cost, another 32 increase only some state costs, 63 leave all leading costs equal |

These are three distinct tests. The two-read and depth censuses do not classify every longer fixed horizon. In particular, three columns with unchanged sequential leading cost have a finite-budget effect.

| Removed question | Two-read success before and after | Noiseless depth before and after |
|---|---|---|
| Partner · line | \(9/25\) → \(189/575\) | 4 → 6 |
| Sign · magnitude and its alias lag2 | \(81/125\) → \(567/925\) | 3 → 3 |
| Identity · parity | \(81/400\) → \(81/400\) | 5 → 8 |

All other removable entries tie on both of these specific tests. The Detector result demonstrates why two-read ties alone do not settle longer horizons.

### Fixed-budget proof

For any finite menu the convex hull of conditional success vectors of policies gives an exact finite-horizon test. At depth zero take unit vectors, one per guess. At depth h combine any two depth h−1 vectors by weighting each component with the corresponding probabilities of the two answers to an allowed first question, then take the convex hull. Maximize the smallest coordinate. The recursion follows by conditioning on the first decision, and every such mixture is implementable. Comparing this value before and after a deletion decides its value at any specified budget. The census evaluates two reads on every removable entry.

[Two-read solver](fixed.py) uses scaled conditional success vectors \(v\) with 100 units for certainty. Minimize \(\sum_j x_j\) with nonnegative strategy weights satisfying \(\sum_j x_j v_j\ge\mathbf1\). Normalization gives minimax success \(1/(100\sum x_j)\). The dual maximizes \(\sum_i y_i\) over nonnegative row weights subject to \(y\cdot v\le1\) for every pure policy. For a first question multiply each y by 9 or 1 according to each answer. With one query remaining and two leading weights A,B, the best scaled payoff is \(\max(10A,9(A+B))\). Guessing a constant achieves the first term. Any test separating the two achieves the second with suitable guesses. No other two guesses can do better. The solver checks dual feasibility over all first questions and verifies equal-value primal coverage using fractions. For even N at least four with a balanced question, \(4(0.9)^2/N\) follows directly. Each of four leaves contributes at most \(0.9^2/N\) under a uniform prior. After the balanced query, choose two distinct candidates uniformly on the reported side and separate them. This equalizes success at that bound.

[Depth solver](depth.py) uses **Obelisk.recovery_iff_constant_on_fibres** on the transcript. Every nonempty terminal cell must be a singleton. A cell is solvable in h reads iff some split has both children solvable in h−1. If each global test has a smaller side of size at most b, an h-level tree has at most \(C_h=C_{h-1}+\min(b,C_{h-1})\) occupied leaves, starting at one. This is a safe pruning bound.

Both depth gaps survive 10% noise. A perfect depth-h tree has success at least \(q^h\), \(q=0.9\). With L occupied clean leaves, uniform success is at most \((Lq^h+(2^h-L)pq^{h-1})/N\), since every other leaf requires at least one flip. For Identity without parity every test isolates at most two rows on its smaller side, giving \(L\le10\) at five reads. For Partner without line only one nonsingleton split remains, of sizes 3 and 6. At four reads this gives \(L\le7\) (before the first such split each earlier step can peel off at most one singleton). Both upper bounds are strictly below the full-menu guarantees.

### Sequential price proof

This is a separate budget regime. Stop at a data-dependent time and require error at most \(\delta\) at **each** state. For state i let \(D_{ij}\) be the columns where i and j differ. Set
\[
 \tau_i=\min_{x\ge0}\{\sum_c x_c:\ \sum_{c\in D_{ij}} x_c\ge1\ \text{for every }j\ne i\},
 \qquad K=(1-2p)\log((1-p)/p).
\]
Then optimal expected reads at i have leading term \(\tau_i\log(1/\delta)/K\), simultaneously achievable at all states. Take the maximum for the worst-case price.

For necessity, compare stopped transcripts at i and j. The expected log likelihood ratio at i is K times the expected number of queries separating the pair. This follows by summing conditional expectations of bounded increments until the stopping time, assuming finite mean. Coarsening to the event of guessing i bounds this below by \((1-2\delta)\log((1-\delta)/\delta)\), by the log-sum inequality. Charging the whole column whenever queried only increases its separation count.

For sufficiency let \(L=\log(1/\delta)\). Take \(\lceil\sqrt L\rceil\) pilot repetitions per available binary question and nominate a row by majority and lookup. The wrong-nomination probability tends to zero by concentration. Using fresh reports, test equality to the nominee's value in each column c for \(\lceil x_c(L+L^{3/4})/K\rceil\) repetitions, with x optimal for the nominee. Accept only if its log likelihood ratio against every rival exceeds \(\log(2/\delta)\). If the nominee is wrong, the chance of acceptance is at most \(\delta/2\) by the likelihood-ratio expectation against the true row, conditional on the nomination. If correct, every ratio has mean at least \(L+L^{3/4}\) and variance \(O(L)\), so rejection is rare. Otherwise use fresh \(O(L)\) majority repetitions per question with total error at most \(\delta/2\). For a fixed finite table this last stage costs \(o(L)\) in expectation. This proves the matching bound.

[Price solver](price.py) verifies each optimum by nonnegative primal column weights and dual rival weights with equal objective. The exact cut lattice forgets which cuts occur together at a row. This matters. Retry and Parity share class 3 but have prices 1 and 3/2. Sides and Control share class 20 but have prices 3 and 4. Even Parity alone changes from 3/2 to 2 when one question is removed under sequential stopping, despite the all-horizon equality for a fixed deadline.

## Replay

Use Python 3.12 with assertions enabled. From this directory run

```sh
bash check.sh
python3.12 -B census.py
python3.12 -B windows.py
bash disk.sh
```

Run `python3.12 -B viewer.py` to rebuild the self-contained [interactive explorer](index.html) after the census. The figure script uses Pillow and macOS Arial. The Lean script reads existing v7 objects only. The optional disk replay installs python-flint 0.9.0 in a temporary folder here and removes it. [Lean log](lean.log) · [Window checks](windows.log) · [Interval receipt](disk.log).
