# 26.3 · Two orders and the exact joint frontier

## A finite decision theorem for all sizes

The game may cap each read direction by B and the full read count by J. It may also cap time by t. Let $h(w)$ be length, including stationary letters. The following criterion is necessary and sufficient. It even allows unequal caps on the two directions.

1. Assign the H words to k nonempty labels, at most once per signed support within a label. For each label make one job per present support, carrying its one or two words.
2. Choose **two orders of those same jobs**. In either order the depth of a job is its one-based position, except that a final singleton takes depth one less. A final double requires the test. Write $p_i,q_i$ for the two depths within this label.
3. Impose the directional ceilings and require, for every word of the job,
$$
 p_i+q_i\le \min(J,t-4-2h(w)).
$$
For a literal mirror use the very same order twice. For a ceiling on total visits sum these depths with job multiplicity. For a streamed stop ceiling add $4H$ to that work. For a prescribed test fee per support, replace position by the corresponding prefix sum of fees, excluding an untested last singleton. This last extension prices contacts, leaving a unit contact's role in the time equation unchanged unless that equation too is changed.

**Proof.** Normalize the forward decoder and the inverse of cleanup independently by their all-denial paths. Removing repetitions, known denials and questions after identification only shortens each individual path. If the last untested support has both signs left the answer is not determined. Otherwise a last singleton needs no contact. This gives the two orders even if the original adaptive decoder had a shared graph. Conversely compile the two forests by §26.1. Return uses the second order **backward**, starting at the identified word. Since the inverse port is local, an incoming probe address, free sign bit or retained transcript is unnecessary. The joint stop test follows from distinct visits in each direction. The result concerns upper ceilings. A compulsory exact number of delayed calls would be a different problem.

An explicit integer formulation lists columns consisting of a feasible single label with the two orders. Take k columns covering each word exactly once, with summed work within the bound. If only lengths and signs vary, group interchangeable words by support, sign and length and replace exact cover by their count equalities. Assign the actual ranks consecutively after the counts fit. This is a finite exact method, potentially large. It makes no claim of a polynomial simultaneous time optimizer. For a separate cap on public codes the forest construction certifies the sum of its two node counts, and the universal lower bound is §26.2. They agree on all four frontier witnesses below. The order test alone is not asserted to minimize all possible shared graphs under an extra code cap.

## Closed reduction of the peak contacts

Fix the least possible one-way cap $b=b(k)$ of §26.2 in each direction. The minimum worst **sum** J has the following exact law. Here a high label has $b+1$ jobs. All others are low.

* If $b\le1$, the answer is $2b$. If $H>2bk$, the answer is $2b$.
* Otherwise, if $M\le bk$, the answer is $b+1$.
* In the remaining case $M>bk$, the answer is $b+2$ if there is a packing with at least two singleton jobs on every high label, and $2b$ otherwise. At $b=2$ both numbers are four.

The packing test needs no enumeration of orders. For each $1\le r\le k$ let $u=k-r$. Choose pair totals $p_i$ in the intervals of §26.2. Put $z_i=c_i+d_i-p_i$. Choose numbers $x_i,y_i$ of its paired and singleton jobs sent to the high group with
$$
 0\le x_i\le p_i,\quad 0\le y_i\le z_i-p_i,\quad
 x_i+y_i\le r,\quad z_i-x_i-y_i\le u .
$$
Require
$$
 \sum(x_i+y_i)=(b+1)r,\qquad
 \sum x_i\le(b-1)r,\qquad
 u\le\sum(z_i-x_i-y_i)\le bu .
$$
All variables are integers. This is a three-sum dynamic program over supports, polynomial for an explicit bank. Necessity counts the jobs on each side. Sufficiency applies the balanced circulation separately to the two groups, skipping an empty group. High rows have exactly $b+1$ jobs and at most $b-1$ doubles. The low rows have between one and b jobs.

**Proof of the law.** At any z-job label a single order pays at least $f(z)-1$ depths over jobs counted once each. Hence for $z\ge3$ two orders have some sum at least $z+1$. Opposite permutations attain that ceiling if $z\le b$. For $z=b+1$ this works precisely when two different singletons can occupy the two ends, allowing each direction its own last fallback. A sole singleton must be last both times and then costs $2b$. Zero singletons there is infeasible. For $H>2bk$ some label has at least $2b+1$ words, forcing that sole fallback. At $b=1$ any ambiguous label requires one test in each direction for a pair of unresolved histories.

If $M\le bk$ pair every minority word and balance job totals. This gives $z\le b$. Minimality of b forces $H>(2b-1)k$ or $M>bk$, so in this case some label must have at least $2b$ words. At z = b such a label consists entirely of pairs and its two depth sums average $b+1$, including $b=2$. At larger z the general bound suffices. Finally if $M>bk$, at least one label is high. The preceding high-row criterion is then exact. [Independent finite decision](ends.py) checks the law against direct joint search. For example with $k=2$ and types $(2,2),(2,2),(2,1),(1,0)$ the peak is five at $b=3$. With $(2,2),(2,2),(2,2),(1,0)$ it rises to six.

## The 28-label experiment

Use actors with grades $(36,96,67,99,100)$ in A–E order, target 128 and comparison rows $(22,41,73,134,97,146,148,104)$. These follow by the two original-eight preparations of [bench.py](bench.py). A through D each hit twice. E is a committed refusal at the fifth step. From the 44 full words take all 820 factors. One completed exterior forces the guard profile, and parity fixes the sign. Of 327 supports, 125 realize both signs. The complete one has 28 positive and 16 negative words. Thus its positive side uses all k = 28 labels exactly once.

| Length h | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Words | 1 | 5 | 24 | 82 | 140 | 152 | 152 | 132 | 88 | 44 |
| Mandatory jobs | 1 | 5 | 24 | 74 | 100 | 112 | 100 | 84 | 56 | 28 |

Here $M=584$, $D=P=236$, $L=16$, $A=28$. So $Q=556$, $V=7472$, $b=20$. There are 4,555 letters over the bank, 715 of them E. One full case of length nine has nine guard/receipt contacts, eight forward and eight inverse payload writes and a stationary administrative return. The nominal per-direction cap is 20, with no obligation to use 20 contacts in short cases.

**Mirror.** In each label order paired jobs first, within each multiplicity by decreasing length. Use the balanced allocation in [trace.json](data/trace.json). The [two identical orders](data/cycles.json) verify $h+d\le23$ on every case. If 22 sufficed, each label would have at most 21 jobs, so at least 24 labels would have 21. In each such label the twentieth test and last singleton both need length at most two. Only 30 words have that length or less. This rules out 48 short jobs. Thus $2\cdot23+4=50$ is necessary even with adaptive literal retracing. The unsorted calibration has the same minimal work but takes 62 ticks. The peak time cannot be read from total work.

**End-clean.** Count one job per support per label. There must be at least 584 jobs. For Z such jobs the two depth sums cost at least $2T(Z,28)-56$. At 584 this is 12,712. For given $J,t$ pay a mandatory job of length h the credit
$$
 a(h)=\min(J,t-4-2h).
$$
A negative credit already means impossibility. Every extra split of an opposite-sign job increases the required depth sum by at least 42 while contributing at most 40 credits. Thus the following deficits are conclusive, even allowing different allocations or unnecessary extra tests.

| Rejected ceilings | Credits on 584 compulsory jobs | Deficit |
|---|---:|---:|
| 21 contacts at any time | 12,264 | 448 |
| 23 contacts, 38 ticks | 12,604 | 108 |
| 24 contacts, 37 ticks | 12,540 | 172 |
| 40 contacts, 36 ticks | 12,442 | 270 |

At **22 contacts and 42 ticks** that global test passes. Instead take any 21-job label. There must be one. The complete support occurs there exactly once, all other jobs have length at most eight. Total credit is $20\cdot22+20=460$, exactly twice $f(21)-1$. Thus every job must exhaust its credit. A first test can spend at most $1+20$ across the two orders, so the first job in each order must be the very same nine-letter support. It would spend two of its required twenty. Contradiction. This local obstruction survives the global relaxation.

**Positive witnesses.** [front.json](data/front.json) contains one 820-entry label vector and the two orders at each operating point. Each of 24 labels has 21 jobs and each of four has 20. The search [front.py](front.py) exchanges jobs of equal multiplicity across bins, using a fixed reproducible seed to find feasible length slacks. It then assigns one permutation and sorts inverse positions by the remaining deadline, reserving a legal fallback. Neither the seed nor a sorting choice enters a play. The deterministic certificate is the actual pair of orders. [check.py](check.py) evaluates their paid contexts directly by the grade recurrence, recovers each actual word twice and checks each maximum. [routes.py](routes.py) installs a single full permutation per private table, including the unused cells, for each design. No optimization solver's failure is used as a lower bound.

| J | Worst ticks | Forward visits | Return visits | Joint streaming stops | Closed split stops |
|---:|---:|---:|---:|---:|---:|
| 22 | 43 | 9,114 | 8,742 | 21,136 | 30,246 |
| 23 | 39 | 8,777 | 8,973 | 21,030 | 30,140 |
| 24 | 38 | 8,721 | 8,950 | 20,951 | 30,061 |
| 25 | 37 | 8,710 | 8,896 | 20,886 | 29,996 |
| Literal mirror | 50 | 7,472 | 7,472 | 18,224 | 27,334 |

The closed addition is $2\cdot4555$. Each design bills 28 HELD, 556 TEST, 820 VIEW, 556 CLEAN and 820 each CAP and POP. The public alphabet fits 12 fixed bits and the private one 9. The streamed minimum of 18,224 attained joint positions is a different count (15 bits if monolithically packed with the port restriction preserved). The handoff alone has 820 attained configurations in a rectangle of 12,656. A packed address is not independently available to the querying controller.

**A strict incompatibility.** Minimum total visits on this fixture forces all 236 possible pairs, balanced x in 8 or 9 and z in 20 or 21, by strict decrease of the §26.2 bound through 236 and strict convex balancing. Each direction has to put every pair before every singleton. On a 21-job label with x pairs, the minimum average sum over the $y=21-x$ singles is $2x+y+1-2/y$. Hence some complete round spends at least 30 contacts. In fact some 21-job label has nine pairs (12 labels have nine, only four are short), forcing at least 31. Opposite orders **within** pairs and within singles attain 31, since $x+z+1\le31$. Thus 22 total contacts and 18,224 stops cannot coexist. This rules out combining even two sharp scalar optima on exactly the same interface.
