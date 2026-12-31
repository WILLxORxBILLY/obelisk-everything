# 04 · Exact noisy scalar prices in small dimensions

All questions in this chapter are triples. Query cost counts one response bit with arbitrary substitutions at up to $T$ times. A protocol must identify the unordered frame with certainty for every permitted answer string by a fixed deadline. An adaptive protocol may use earlier delivered bits. In the fixed case the same list is asked regardless of the replies. Public predicted bits may be subtracted for free. Write $d=2T+1$. There is no extra source of information.

**Theorem 19.3.** The following are exact.

| Rank | Adaptive identification | Fixed identification | Fixed test of a specified candidate against all rivals |
|---|---:|---:|---:|
| At most 3 | 0 | 0 | 0 |
| 4 | $d$ | $d$ | $d$ |
| 5 | $3T+3$ | $\sum_{i=0}^3\lceil d/2^i\rceil$ | $\lceil5d/4\rceil$ |
| 6, $T=0$ | 5 | 5 | 3 |
| 6, $T=1$ | 9 | 9 | 6 |
| 6, $T=2$ | 12 | [13](06-twelve.md) | 9 |

To verify a fixed candidate the question is only whether it is correct. Fixed tests require distance $d$ between that candidate's reply word and every other one. The competitors need not be mutually separated. This follows by the disjoint Hamming balls criterion. At rank four the two frames admit a separating question. Balancing their disagreements proves the matching adaptive lower bound.

## Five dimensions give exactly the two-versus-four questions

By the [packet calculation](../report-18/packet/Aperture.md) or the independent enumeration in [small.py](small.py), the six calibrated defects in quotient coordinates are
$$
                   0,\quad e_1,e_2,e_3,e_4,\quad \mathbf1.
$$
The scalar tests on them are linear. All fifteen nonzero functionals occur because every 3-vector in four variables is decomposable. Indeed its dual covector determines the three-dimensional kernel whose basis wedge gives the functional, with no nontrivial scaling over the binary field. The six points sum to zero. Every nonconstant scalar splits them into two and four. The fifteen unordered bipartitions of that type all occur since the six affinely span and zero fixes orientation after reference subtraction. Relabeling the two reports lets us ask about any desired pair, including a pair with an eliminated member.

**Fixed identification.** The fifteen nonzero pair differences are precisely the fifteen nonzero binary four-vectors. Hence the response differences of a fixed list are the nonzero inputs of a linear encoder of dimension four, and all must have weight at least $d$. For completeness take a minimum word of weight $w$ and puncture its support. The quotient by that word has dimension one less and distance at least $\lceil w/2\rceil$. Indeed for a nonzero coset the two representative weights sum to $w$ plus twice the weight outside the support and both weights are at least $w$. This proves the iterated Griesmer bound. For $d=8a+s$ with $s=1,3,5,7$, take $a$ copies of all fifteen tests, each contributing distance eight. Append respectively a basis, the seven-column code below, the simplex with four deletions, or the simplex with one deletion. More precisely for $s=3$ use the seven columns
$$
                  1,2,4,8,7,11,13 .
$$
Their minimum weight is three by direct evaluation. For $s=5$ delete $1,2,3,4$ from the fifteen. At most three of these can give one. These lists have lengths $4,7,11,14$, exactly the required remainders.

**Fixed verification.** Each test distinguishes the candidate from at most four of the five others. Choose questions pairing it with each rival in round-robin order. In $q$ calls every rival suffers at least $q-\lceil q/5\rceil$ disagreements. This proves the fixed verification formula.

**Adaptive lower bound.** Call the number of additional contradictions a candidate can sustain before being eliminated its lives, initially $T+1$. For three surviving candidates the adversary can reply with their majority, spending at most one life per step until one is gone. For the last two, whenever the replies differ take a life from the one with more remaining lives, sustaining both until their sum is two. This forces at least the sum of the original three lives minus one calls. After the first rank-five query at least four candidates on one side have all lives. Keep three and add that first query. This gives $3T+3$. An adaptive adversary here is shorthand for producing a transcript with at least two still-compatible fixed frames. It never needs a changing true frame.

**Adaptive upper bound.** Partition the six into three permanent pairs. Ask about a pair of largest remaining lives as long as at least two pairs survive. Until individual separation the members of each pair have identical lives. Sort their three counts as $a\ge b\ge c\ge0$. An answer spends either one from the largest or one from each other positive pair. The potential
$$
                  a+b+c+\max(0,a-c-1)
$$
starts at $3(T+1)$. When reducing the largest, the extra term cannot increase, including the all-equal tie. When reducing both others the extra term increases by at most one. If only one other survives its decrease leaves the extra term unchanged. Thus each step costs at least one unit of potential. With one pair left the potential is $2a-1$ and a question separating its two members, repeated that many times, finishes by majority. Pair a member with any eliminated candidate. This proves the law at every budget. [Lean](Acquisition.lean) checks the potential on all integer counts and the three-candidate bound in life units.

The asymptotic fixed price divided by the adaptive price tends to $5/4$. The cheapest verification price divided by the adaptive identification price tends to $5/6$. A numerical verification success cannot be substituted for an identification result.

## Rank six with one and two lies

Use the packet's five separating triples to identify the 32 clean frames with all five-bit words, after reference subtraction. The [finite certificate](certificates/small.json) gives actual triples inducing each of nineteen usable nonzero masks on that word. A code mask is admissible here only because its values coincide with **one** such triple on all 32 frames. One cannot XOR already corrupted bits and count that as a new call.

With one lie, the nine masks $1,2,3,4,8,13,16,21,27$ have minimum distance three. With two lies the decision table in the certificate finishes in twelve calls. Each state records the remaining contradictions allowed for each word, using $-1$ when excluded. Translate word indices by one common XOR to put a maximal entry at zero. This changes a linear answer by a known constant. Choose the stored mask and proceed on the updated state, undoing the offset for the answer and for terminal naming. The checker expands both children at every reachable state and verifies every possible actual frame and up to two error times independently. The corresponding lower bounds are $32(1+8)>2^8$ and $32(1+11+55)>2^{11}$. Padding a shorter branch cannot spoil the counting bound. The zero-error case uses the original five questions and counting.

## Resource accounting

The finite receiver can retain the entire binary transcript, compute the next probe and recompute the state if needed. With a known cap $q$, unrestricted exact transcript interruption at every depth and no free time index, a joint record for a fixed policy costs $b\sum_{i=0}^q N_i$ points or dimensions **if** it must also report the depth, where $N_i$ counts distinct feasible length-$i$ prefixes and $b$ is an independent retained input dimension. Indeed the demanded records are distinct and require disjoint point sets or orthogonal subspaces. Store each feasible prefix together with the input. Appending one given bit is injective across all prefix lengths on which it is prescribed, so it completes to a permutation, tensored with identity on the input and any reference. This stronger record is optional.

In particular a fixed, fully separating code with $q$ questions has $N_q=M_r\sum_{j\le T}\binom qj$ under this noise budget. For the rank-four optimal repetition code every string is possible, so a full prefix and depth record costs $b(2^{q+1}-1)$. A much smaller exact record suffices if only majority and completion matter. See §05. The general decoder's raw answer and random tapes require $O(r^2+T)$ bits per bounded attempt. A public chart and a proposed basis cost $O(r^2)$ bits. One may recompute older partitions from the tapes and use one live box at a time. Polynomial preprocessing and ordinary polynomial scratch are charged separately. No claim about a minimal reversible implementation of the arithmetic is needed. Independent unbounded attempts have finite expected read cost but no finite worst-case transcript bound.

## A sharper terminal result for the whole rank-six orbit

**Theorem 19.4.** At rank six the least number of fixed comparisons to verify **any proposed frame** against all other promised frames with $T$ flips is
$$
                    V_6(T)=\max\{3,\,1+\lfloor 5(2T+1)/3\rfloor\}.
$$
In particular at thirteen flips just 46 calls suffice. The earlier 132-call finite construction in §02 used a more restrictive product panel.

Work in the proposed chart. Index the 31 rivals in the [exact incidence certificate](certificates/verify6.json). Let $A$ be the fifteen retaining two coordinate axes, and let $J$ be the complement of every axis in all six coordinates. For any question let $a$ count distinguished rivals in $A$, and $j$ indicate that $J$ is distinguished. Then
$$
                               a+5j\le12 .
$$
Moreover among the five members of $A$ retaining axis one, an even number are distinguished. Here is the complete small calculation. Change each question argument by the characteristic vector as necessary to clear coordinate six. This leaves all defects unchanged. A dependent triple contributes nothing. The other triples can be represented by unordered triples of distinct nonzero words on five bits. Loop over their $\binom{31}3$ possibilities, compute the 31 defect bits from the cubic formula, and keep one of each column. Alternation makes each subspace basis equivalent. The [verifier](verify6.py) checks the following counts, the even constraint and every pair of columns for joint coverage. This finite exhaustion is part of the proof.

| Distinguished in $A$ | Other fifteen | $J$ | Columns |
|---:|---:|---:|---:|
| 0 | 0 | 0 | 1 |
| 3 | 12 | 1 | 20 |
| 4 | 4 | 0 | 45 |
| 7 | 8 | 1 | 60 |
| 8 | 8 | 0 | 15 |
| 12 | 12 | 0 | 15 |

Weight the fifteen rows by one and $J$ by five. Thus $12q\ge20d$. Equality would give weight exactly $d$ to each of the special five rows. Their total is even, whereas $5d$ is odd. Hence $3q>5d$. At $d=1$ no two of the 156 columns cover all rivals, giving the exception. The certificate supplies explicit lists of lengths $3,6,9,10,12$ at distances $1,3,5,6,7$ respectively. Starting from $3,5$ or $7$ and appending copies of the distance-six list proves all remaining odd distances with equality in the stated rounding. The computation also checks these five lists after transport into each of the 32 candidate charts. Repeated list entries cost separate calls.
