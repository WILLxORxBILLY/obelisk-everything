# Recovering the cycles of the original grid

The [previous experiment](../measurement-memory/Preparation.md) used a small family on an exact rational grid. Here we enlarge the family to the whole nonzero grid. Let

$$
 n=33,\quad M=3^n-1,\quad D=M/2=2{,}779{,}530{,}283{,}277{,}761,\quad
 y=j/D,\quad 1\le j<D.
$$

These are first-read positions. The old initial multiplication by 9 just permutes them. All four wires $y,y+1/2,-y,1/2-y$ are taken modulo one and binned by $\lfloor9\{\cdot\}\rfloor$. This family avoids boundaries since $D$ is coprime to 18. A report is equivalent to the cell $i=\lfloor18y\rfloor$. The first wire gives $\lfloor i/2\rfloor$. The difference of the second and first indices modulo 9 is 4 for even $i$ and 5 for odd $i$. The other wires are constant on each open cell.

For the proof only, index the tests by $t\in\mathbb Z/33$ with coordinates $y_t=\{3^t y\}$. The old step $y\mapsto9y\bmod1$ visits these in the order $0,2,4,\ldots$ and covers every test. Indexing by tripling is an algebraic description of the test set. One physical partner round in the earlier model is **negative** tripling. A recovered graph has no sign convention for the underlying direction.

## The Single Orbit Theorem

A subset $S$ of tests identifies every nonzero grid row exactly when

$$
 |S\cup(S+1)|\ \ge\ 32.
$$

The same criterion holds for just the 33 starts of the orbit of $j=(D+1)/2$ under multiplication by 9 modulo $D$. Replacing the full table by this orbit preserves **every subset's identification answer**, not the full report distributions or every individual comparison.

**Proof.** Divide $4j=bM+A$. Then $b=0,1$, $0<A<M$ and $2b+A\equiv0\bmod4$ since $M\equiv2\bmod4$. Conversely these constraints give exactly one allowed $j$. Write $A$ in 33 padded ternary digits $d_0,\ldots,d_{32}$. Thus $2y=b+0.\overline{d_0\cdots d_{32}}_3$. Tripling shifts the digits and updates $b_{t+1}=(b_t+d_t)\bmod2$. The cell at $t$ is precisely

$$
 i_t=9b_t+3d_t+d_{t+1}.
$$

Digit indices are cyclic. Two rows agree at $t$ exactly when the three components agree. The decoder never needs the numerical names. They are used to prove the claim.

For a nonempty selection rebase at any selected test by multiplying each row by the corresponding power of 3. This permutes the grid. There the initial bit is known, and all but at most one digit are known if coverage reaches 32. The coefficient of the missing digit in $A$ is odd, hence invertible modulo 4. Its residue fixes it uniquely among 0, 1, 2. This proves injectivity.

Conversely, choose two missed digit positions. In one row put a single 2 at one such position and zeros elsewhere, in the other do the same at the second position. Both have $b=1$, all shifted bits remain one, and all selected digit pairs are 00. These are different valid rows. The 33 such words are rotations under the old gain-nine operation, including $A=2$. This proves both implications even when the selection is empty.

Each digit position is the edge joining the two tests that see it, so the coverage rule is exactly the [failed-erasure rule](Recovery.md#the-three-erasures-theorem). Only 33 rows are needed, the least possible even if arbitrary tables are allowed. Independent scripts simulate the original four wires before anonymizing. The [Lean proof](GridLean/README.md) verifies the modular code criterion and sharp minimum with a designated reference test. The coordinate bridge and rebasing here are written proofs.

## The Two Orbits Theorem

Inside the specified nonzero grid there are exactly $2^{33}-66$ minimum **sets** of starts preserving every identification answer. Exactly two are closed under the gain-nine step. They are exchanged by $y\mapsto1-y$.

**Proof.** By [minimum table uniqueness](Recovery.md#the-unique-minimum-table-theorem), label row $j$ by its two exceptional tests $j-1,j$ (here $j$ indexes a digit site). At tests $i-1,i$ the same digit $d_i$ is read. Their majority outcomes agree on this digit, since the majority row sets intersect. Thus a common background digit $w_i$ occurs in every row except possibly row $i$. Likewise the majority bits satisfy $B_{i+1}=(B_i+w_i)\bmod2$ by considering an ordinary row at both tests. In row $j$, the ordinary bit at $j-2$ and the ordinary digits at $j-2,j-1$ force the bits at $j-1,j$ to be ordinary too. The bit at $j+1$ is ordinary. The exceptional digit at $j$ must differ and preserve parity. The only possibility is a flip between 0 and 2.

Every such background on $\{0,2\}^{33}$ works except those with one or 32 twos, since some flip then makes $A$ equal 0 or $M$. All rows have the same bit, the parity of the number of twos after one flip, by the modulus-four rule. The singletons at each test are distinct and the majority digit recovers the background, so there is no double counting. Closure under 9 rotates the background by two places. Coprimality forces a constant word. Complementing the ternary digits and the half-bit implements the claimed reflection.

## The Finer Cycle Theorem

There is a second, independent way to recover the first cycle. For two tests make a bipartite graph of their outcomes. Join two outcomes when some row gives that pair. Count connected components. A component label is a common function of both tests, and any such function is constant on each component since every observed edge forces equality. This is the standard [common part of two observations](https://arxiv.org/pdf/1512.07735#page=6).

| Shorter ternary gap | Supported pairs on the whole grid | Components |
|---|---:|---:|
| 1 | 54 | 6 |
| 2 | 162 | 2 |
| 3 through 16 | 324 | 1 |

**Proof.** Put $q=3^h$ for the shorter gap $h$. Starting in cell $i$, the possible destination cells are $(qi+u)\bmod18$ for $0\le u<q$. Each branch has an open interval of length $1/(18q)>1/D$, so every branch contains a nonzero grid point. One shift gives six complete three-by-three components. Two give two complete nine-by-nine components. Subsequent gaps give full support.

In the [53-row certificate](grid.json) all 18 outcomes occur in every column and all 528 component counts coincide with that rule. Missing edges from sampling can only split components if all vertices remain. Thus any putative ternary neighbor must occur among the 33 pairs with at least six components. They form a single cycle. [The verifier](verify.py) reconstructs it using only the scrambled columns, then checks the hidden generating order. The [design](grid_design.py) searched for coverage using greedy component reduction. Its size is an upper bound. This is a different goal from preserving every identification answer on 33 rows. A small sample need not realize every supported pair.

## The Unmarked Direction Theorem

Even the **entire** nonzero grid, with the full equality table, admits a reflection exchanging directions. It also admits every cyclic rotation. These are exactly the induced test symmetries.

**Proof.** Keep $b$ and reverse the 33 digits of $A$. Since $3^r\equiv3^{32-r}\pmod4$, the residue of $A$ is unchanged. This is a bijection of the grid. The reversed bit at $k$ is $b_{-k}$, by the recurrence and the even total digit sum. The reversed cell at $k$ is therefore obtained from the original cell at $-k-2$ by the same outcome permutation at every test,

$$
 (b,d,e)\ \longmapsto\ ((b+d+e)\bmod2,e,d).
$$

Rotations follow by multiplying all starts by powers of 3. No other symmetries are possible because the first cycle is recovered from equality alone. The same reflection restricts to the single-2 orbit. A selected finite sample without this symmetry may carry extraneous orientation information.

Erasing order hides which of the 20 unit strides was actually used. Multiplying by $9^a$ for any $a$ coprime to 33 visits all columns, hence gives the same unordered evidence. Even if we reveal the order but allow row and outcome permutations, two such constant-stride schedules agree up to relabeling precisely when their strides differ by sign, at fixed origin or with a phase adjustment. Necessity follows from the cycle automorphisms, sufficiency from the explicit reflection and rotations. The [optimal-window criterion](Recovery.md#the-fastest-clock-theorem) singles out the gain-nine schedule and its inverse. A physical duration has never been provided.
