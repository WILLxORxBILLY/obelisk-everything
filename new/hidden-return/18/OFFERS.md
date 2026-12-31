# E · Returning the actual routing operands

## E1 · A hidden cost even on a refused call

Suppose the selectors in D2 arrive one at a time. They control the realized visits. We must return the **same choices**, including silent ones, in reverse order through a return port. There are ten alternatives at each lane, the eight originals, one common decoy and loss after launch. No separate first omission here. The sealed ranker can use the held pulses and all nine writable states including the decoy. Route offers are accessible to that ranker when applied. Neither routing nor private changes are readable by the receiver. No external route tape survives. This is a stronger interface than a detector of whatever uncontrolled routing happens.

**Theorem 18.8.** For any finite fixed sequence of such controlled permutations let $h_i(y)$ count offer prefixes giving writable array $y$ after $i$ steps. Include every accessible fixed parameter in the conditioning. The least additional persistent address capacity for exact routing return is
$$
                      K=\max_{i,y} h_i(y).
$$
Maximize also over the installed banks. On this population $K=1{,}088{,}640$, exactly 21 binary bits. The current ten-way offer or return wire is separate. Thus 25 bits including a four-bit port can replace the 32 selector bits in D2 at the cost of additional reversible logic. The saving is common to both scalar policies.

The price is conditional on fixed unrolled lane instructions and a prescribed writable array at every cut. Nothing else writable, including the arithmetic scratch, can hold information between lane steps. Every completed scan still reserves the same 32 contact opportunities. We charge returned operands to the surrounding service. A sink that discards them is outside a fully reversible system. Offering the ranker no access to actual routing and demanding it recover invisible choices makes even an unbounded recorder useless.

<!-- page -->

## E2 · A reversible online code

Different prefixes at a common array must have different persistent labels. Append the same remaining choices. With no other exterior help their exact reversed histories must be different. This proves the lower bound already at intermediate cuts.

For the other direction use the recurrence starting at unit mass on the prepared array $z$. For a step with offered symbol $j$ acting by $U_j$ put
$$
 n_j(y)=h_i(U_j^{-1}y),\quad h_{i+1}(y)=\sum_j n_j(y).
$$
At each $y$, run consecutive intervals of lengths $n_j(y)$ in port order. A predecessor of rank $a$ reaching $y$ with offer $j$ receives rank
$$
                      a+\sum_{\ell<j}n_\ell(y).
$$
Apply the actual move with the control held. Given $y$, the rank and offer update to the new rank and a blank offer port is a partial injection. Complete it to a permutation separately at each $y$. For reverse, the interval supplies the exact offer, and subtracting its left endpoint recovers the old rank. Now perform the actual inverse and deliver that offer back. This returns a blank ranker at $z$. No statistical source law and no measurement of an unknown actor by the receiver are required.

The [Lean interval proof](proof/Offers.lean) proves monotonicity, disjointness, total decoding and recovery of the predecessor for involutions. A finite rank table may be very large. This is an address bound allowing arbitrary combinational control. The table is computed from the declared action on finite data. It confers no extra call to a resident. While the source is held, neither the ranker nor the changed array has to be copied outside.

<!-- page -->

## E3 · Why the blank is worst

For an empty history the numbers of individually silent choices, including loss, are
$$
                     M=(5,8,9,9,3,4,4,7).
$$
Their product is already 1,088,640 histories at the same untouched targets and the same refusal. A blank can hide more than a million distinct operations.

Here is a general sufficient test for equality. If the pulse vectors are independent, the final differences at each position determine exactly the set of effective writes there. Indeed each turn adds either zero or the pulse, and each pulse occurs only once. Thus a final array fixes the whole path of **changes**. Let $A$ be its effective indices. At any other site $j$, each earlier effective visit can have changed at most one further destination from active to silent. The number of silent choices there is at most
$$
 M_j+\#\{i\in A:i<j\}\ \le\
 M_j\prod_{i\in A,\ i<j}(1+1/M_j).
$$
Each active site has one choice. Relative to the all-silent product the fiber size is therefore bounded by
$$
           \prod_{i\in A}\left(M_i^{-1}\prod_{j>i}(1+1/M_j)\right).
$$
If every bracket is at most one, the blank attains the maximum. Here the largest is $125/189$. Loss extends every prefix to the end without decreasing its multiplicity.

Independence fails on exactly four banks. The XOR dependency has mask 90 for 2 and 8, mask 163 for 455 and 729. Use E2 directly there. [Full count](routes.py) propagates integer multiplicities at every reached tuple, including collisions, verifies total $10^i$ and checks the exact maximum against the silent product at each layer on **all 52**. The [data](data/routes.json) include interval trajectories and the numbers of different arrays. Equal final arrays can conceal completely different causes.

<!-- page -->

## E4 · What leakage costs

![Hidden selector and leaked term](atlas/06.png)

The contact burden and the matched test refer to different sectors. Under honest contacts the ranker returns blank and the routing operands are fixed. They need leave no evidence of the unknown bank. On the ordinary joined rejection leaf, however, the first term of mask 63 splits the twenty rows evenly.

**Proposition 18.9.** Suppose a protected inaccessible witness of that first term remains, in one of two specified pure unit states with inner product of magnitude $\gamma$. All other work can be clean. The best squared matched overlap at the chronological cut is
$$
                         (232+200\gamma)/2704.
$$
In the projection of B3 the two ten-row groups contribute norms at most ten each. The magnitude of their cross term is at most $2\cdot10^2\gamma$ by the fixed pure factors. Add the 32 singletons. The clean leaf write with common other work within each leaf and aligned phases attains the bound when those phases are controllable. For the real nonnegative overlap in the atlas no correction is needed. This is a supplied leakage model. A classical retained first bit has $\gamma=0$ and loses the entire disturbance advantage even with the smaller receiver. An erased local latch and a permanently copied operand have different consequences.
