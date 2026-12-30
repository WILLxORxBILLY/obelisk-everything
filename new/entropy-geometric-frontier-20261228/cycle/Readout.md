# One product, one live profile and the missing eight dimensions

[Report 23](README.md) · [Exact control](readout.py) · [Results](readout.log)

## 1. Three experiments on the same phases

Keep $N=2^k$, $M=N/2$, $k\ge3$. Take precisely one $N$-cycle of a fixed binary linear permutation. Read from this cycle. In this appendix vary **only the terminal reading contract**, allowing all linear probes of the state. No change of phase is given to the reader. The auxiliary register below has no requirement to display the old public leaves. The original packet construction meets the stronger display requirement at $M+k$.

* A single original incidence needs at least $M+k$ dimensions on every fair cycle.
* A Boolean formula using XOR, linear probes and **one** shared product can read **any** prescribed $N$-periodic binary string from a register of dimension $M+1$. For a fair string, both the dimension and the product count at that dimension are minimal.
* Even arbitrarily many fixed total productions followed by one comparison cannot use less than $M+k$ if the live result must still distinguish all future phases. For [the winning trace](winner.txt), the same bound holds at nine even if the reader is allowed to destroy the state at a terminal stop.

The middle contract allows a separate product of two answer bits and then a sum with a third read. No such permission follows for the original sign. The last contract tracks a single live profile throughout. This distinction sharpens the boundary in [Observer 16](https://github.com/WILLxORxBILLY/obelisk-everything/blob/067ad533b9bef1e9522622b94954fde547e5f9e3/new/observer-composition/REPORT-16.md).

## 2. The shape of all linear readings

Suppose the orbit span is $s=M+j$, $1\le j\le M$. The period argument gives the lower endpoint. Write $J=U+I$ for the fixed call minus the identity. The vectors $x,Jx,\ldots,J^{s-1}x$ form a basis by cyclicity and nilpotence. At phase $i$ the corresponding coordinates are $\binom{i}{a}\bmod 2$ for $0\le a<s$, by expanding $(I+J)^i$. Conversely this very register exists for each $s$ in the range. A shift along the chain and a cyclic initial vector suffice. It can be built on silent coordinates with listeners by the two-turn addition of [Carrier section 5](Carrier.md).

Write $i=u+Mt$ with $0\le u<M$ and $t=0,1$. The first $M$ columns of functions give every function of $u$ by triangularity. The remaining columns are $t\binom{u}{a}$ for $0\le a<j$, since $(1+X)^M=1+X^M$. Thus every linear read is exactly of the form
$$
 f(u)+t g(u),\qquad f\text{ arbitrary},\quad
 g\in V_j=\left\langle\binom{u}{a}\bmod 2:0\le a<j\right\rangle .
$$
These are statements about static probes of the current state. The decoder need never receive $u$ or $t$ from outside.

At $j=1$ choose linear probes for $f(u)=s_u$, $t$, and $d(u)=s_u+s_{u+M}$, here using subscripts for the requested bits. The single product in $f+td$ completes the reading. No zero-product formula suffices on a fair trace by the parity theorem, since the constant is already a linear read. In particular the old 257 is exact with just this relaxation. The nonlinear formula does not install the old sign as an incidence on that register.

## 3. Exact terminal test for productions

Let $P$ be the set of residues $u$ with two ones, $Z$ those with two zeros, and $S$ the split residues. A fixed sequence of total productions followed by one freely chosen comparison can read the prescribed bit at a stop exactly when
$$
 \forall u\in S\quad \exists g\in V_j:\quad g|_P=0,\quad g(u)=1.
$$

Indeed such a word accepts an intersection of all-one linear tests. Each successful production is the corresponding F18 transvection, and a miss is absorbing. Pull back each successive test along the earlier invertible turns on success. Conversely implement the first test as a production, then transport the remaining tests by that turn and recurse with the last test as comparison. This uses access to the required actors in a nondegenerate extension, as in the listener construction. For necessity it suffices that the tests are linear, even if some are unavailable.

An accepting test $f+tg$ must have $g=0$ on $P$. A test rejecting the wrong member at a split must have $g(u)=1$. Conversely first use a linear read of the indicator of $P\cup S$ to exclude $Z$. For each required $g$ set $f=1$ on $P$, and on each split $v$ set $f(v)=1+t_v g(v)$ where $t_v$ selects the desired one. These tests keep every positive and eliminate every remaining negative. This proves sufficiency. Equivalently each split row of the first $j$ Pascal columns must lie outside the span of the rows for $P$. The least passing $j$ prices a destructive terminal reader for any prescribed trace.

At nine the winning trace has **eight double-one and eight double-zero residues in every class modulo eight**. Every $g\in V_8$ has period dividing eight. So if $j\le8$, vanishing on $P$ forces $g=0$ everywhere. Split residues exist. The test fails even if the two sign names are exchanged. At $j=9$ one linear read suffices. The [checker](readout.py) audits all thresholds through nine in both orientations. This terminal claim is for the given trace.

## 4. If the future still matters

For any fair cycle all phases have different sign futures already on the next $k$ consecutive dates. Suppose the sole surviving profile after the reading must determine that future. A first failed production sends the profile to zero, so at most one phase can ever fail. If $s<N$, every linear read of the orbit has even weight. Indeed each Pascal column of index $a<N-1$ is one on exactly $2^{k-\operatorname{popcount}(a)}$ phases. If there is a first production that misses anywhere, its test after all earlier successful turns is linear. It misses on an even, positive number of phases, a contradiction. Consequently the read is linear on the orbit and the original lower bound applies. If $s=N$ the bound already holds. The original linear reading attains it with no destructive test. This rules out a saving through a single live production sequence even when the suffix decoder itself is unrestricted.

## 5. What the several dimensions count

In [Integration 08, Theorem 3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d35d90172fd6fde97ecc478d47a80c04dee9618a/new/integration/report-08/03-carrier.md) put one vertex at each phase and allow stopping to read the sign. The conflict graph is complete by the same suffix argument. Sharp classical points and sharp complex Hilbert dimension both cost exactly $N$. For the latter, pull back a distinguishing terminal effect for each pair. The two states must lie in orthogonal eigenspaces. Storing the phase on a cyclically shifted orthonormal basis suffices. This uses one common sign question, stronger than fitting separate promised binary questions. Neither dimension equals the binary span.

There is also an exact price for combining addresses. On a single address the minimum is 265. Across all eight active addresses the joint binary span is at least **268**. The three public address rows vanish on the orbit at address zero and are independent on the union. The construction attains equality by translating its zero-address orbit by three fixed offsets. More generally $b$ independent address bits add exactly $b$ dimensions on the full family, by the same kernel argument and the linear address chart. Inert flats are separate. The result concerns the union of eight cycles with one common word, with no passage between them.
