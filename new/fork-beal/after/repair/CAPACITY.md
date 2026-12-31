# One program, every program, and a single affine equation

[Report 12](REPORT.md) · [Original criterion](../pure/LEAKAGE.md) · [Sparse dictionaries](GRID.md) · [Lean](Capacity.lean) · [Finite tests](route.py) · [Data](route.json)

## C1. Implementation choice

Use the fixed parameters and conventions of [Report 11 L1](../pure/LEAKAGE.md#l1-an-exact-condition-on-an-implementation). The original source has $n$ bits, length $H\ge n$, no blanks, $a=m+1$ colours and fewer than $2^k$ wrong tapes, with $k=\lfloor n^\gamma\rfloor$, $0<\gamma<1$ fixed rational. Put $q=2^b\ge a+2$ fixed, $r=\lfloor(n-k-2)/b\rfloor$, $h=br$, $M=2^h$. The canonical restrictions leave $d=n-h$ bits per tape. Bounded small arities are solved directly. For each polynomial-clocked implementation $A$ of $D_m$, form the **actual answer circuit**
$$
                  g(x)=A(C_x),\qquad x\in\{0,1\}^h .
$$
Normalize replies and use the specified literal substitution on each query. Write $c$ for the true predominant colour, unknown to the algorithm. At most $2^k-1$ prefixes can have $g(x)=c$ since each needs a different mixed block. Other colours can occur in arbitrary proportions. All costs below include generating and evaluating the answer circuit. There is no second call to $A$ on a renamed copy in place of the initial answers.

**Theorem.** Assuming $D_m$, the following statements are equivalent.

1. $\mathrm{prBPP}=\mathrm{prZPP}$.
2. Some implementation satisfies Report 11's missing-dimension criterion on all these inputs.
3. For **every** implementation there is a uniform polynomial-time **involution** on prefixes moving every leak into the fixed slice given by the first $b$ bits zero. It suffices to supply the printed circuit for $g$, with no oracle for the predominant colour or the illegal calls. In fact one algorithm works for every such $g$ given as a circuit and simultaneously moves all sufficiently rare reply classes there.
4. For **one** fixed implementation on the [planted sources of G1](GRID.md#g1-a-fixed-implementation-already-tests-the-whole-search-problem), even with the prevailing bit public, the Report 11 criterion can be supplied uniformly. Take the specified wrapper which leaks on every planted mixed restriction.

Statement 4 refers to the wrapper of G1, not to a free choice of program on that special family. The reduction from 4 uses no calls to the general solver. The transformation in 3 is a single linear test after a permutation, with no exceptional prefixes. The permutation itself may be nonlinear. In particular, an affine equation after a general change of coordinates is different from one in raw coordinates.

The implications $1\Leftrightarrow2$ and $2\Rightarrow S$ are [Report 11 L3](../pure/LEAKAGE.md#l3-both-directions-and-the-quantifiers), where $S$ denotes deterministic search on every disclosed circuit enabled on at least half its tapes. Here $3\Rightarrow2,4$ by the linear polynomial $y_1$ over $\mathbb F_q$, with dictionary $(1,y_1)$, and $4\Rightarrow S$ by G1. The reverse implication from $S$ to 3 follows below. [Report 10](../guard/LISTS.md) identifies $S$ with $\mathrm{prBPP}=\mathrm{prP}$ and with the conjunction of $D_m$ and item 1. These equivalences are conditional comparisons. In particular we do not invoke a deterministic gap solver under the hypothesis $D_m$ alone.

## C2. A sufficient certificate with no colour labels

On the binary prefix tree write $m_v=2^{h-|v|}$ for the number of leaves under $v$. Set $T=M/q$ and $t=0^b$. Suppose a program computes integers $U(v)$ on demand with
$$
 0\le U(v)\le m_v,\qquad U(v0)+U(v1)\le U(v),\qquad U(\emptyset)\le T .
$$
Every leak must be marked, meaning $U(x)=1$ at that leaf. Any other leaves may be marked too. No ability to list the marked set is needed. We give a permutation swapping just the marks **outside** the target with distinct unmarked leaves inside. It is optimal in number of swaps for moving these marks by transpositions.

**Encode.** At a node with $U$ slots give the left child its first $U(v0)$ and the right child the next $U(v1)$. Keep the remaining slots unused. The address $i$ of a marked leaf is obtained by adding the left capacities on every right turn. Its inverse descends by the same boundaries, rejecting unused space. All marks outside the target have addresses in $[U(t),U(\emptyset))$, since $t$ is the leftmost depth-$b$ prefix.

**Decode free space.** Put $L(v)=m_v-U(v)$. The inequality reverses to $L(v0)+L(v1)\ge L(v)$. For $0\le j<L(t)$ descend from $t$ using the first $L(v0)$ slots on the left and the rest on the right, subtracting the left capacity on a right turn. Each chosen index stays within the corresponding child's capacity. The terminal leaf is unmarked. This is an injection with a computable partial inverse. Sum the left free capacities on right turns from $t$ and verify the index by forward replay. This rejects any unused leaf, even if many more than $L(t)$ unmarked leaves exist.

**Swap.** For an outside mark of address $i$, take the free leaf indexed by $i-U(t)$. This fits since $U(\emptyset)\le T$. For a proposed target leaf recover its free index $j$, try the inverse address $j+U(t)$ and require an actual outside mark. Check the mate both ways. Fix everything else. The pairs are disjoint, so the same program implements both directions. Each evaluation takes $O(h)$ capacity evaluations on $O(h)$-bit arguments with $O(h)$-bit additions and comparisons. [Lean](Capacity.lean) checks the two recursive round trips, space bound and involution for a symmetric mate function. The prefix interpretation and composition are written proofs.

For the converse at the level of **uniform tasks**, a computable upper tree of this kind already yields a leak-free prefix. Take any index in the positive free capacity at the root. The reply on that prefix excludes a colour different from $c$, whether the original block was pure or mixed. The promise is used to prove the cover property, not to infer truth from the reply alone.

## C3. Building the tree from additive estimates

Take any disclosed Boolean marking predicate $F$ on $h$ bits. Let $p_v$ be its true conditional density. Suppose a clocked deterministic procedure supplies integers $a_v$ between 0 and $D$, with $|a_v-Dp_v|\le1$, for an integer $D\ge1$. Repeated queries must return identical estimates. With $l=h-|v|$, put
$$
 U(v)=\min\left(m_v,\left\lfloor\frac{m_v(a_v+2l+1)}D\right\rfloor\right)
$$
and at leaves set $U(x)=F(x)$ exactly. This gives
$$
             m_v p_v\le U(v)\le m_v(p_v+(2l+2)/D).
$$
For the lower bound the true count is integral. To check consistency, each pair of child estimates sums to at most $2a_v+4$. The two child cushions sum to $4l-2$. Thus the sum of the two **unrounded counts** is at most the parent's unrounded count. Floors preserve the desired inequality and the two clipped child sizes also sum to at most $m_v$. Replacing leaf estimates by actual membership only decreases them. This avoids exact counting, including at small subtrees.

**Under $S$** these estimates are deterministic in polynomial time in $D,h$ and the actual predicate length. Use [the Report 10 comparison method](../guard/ONE.md#11-the-contract-and-a-stronger-positive-equivalence), using midpoints $(j-1/2)/D$ for indices $1,\dots,D$. Allow uncertainty 1/(3D) on each side and take the largest affirmative index with zero fallback. The returned index lies within $5/6$ of $Dp_v$, by considering that index and the next one, with the endpoints truncated. Each comparison can use $16D^2$ independent evaluations with the usual Chebyshev bound. The deterministic simulator is used only with its guaranteed behaviour outside the uncertainty interval. All estimates in the proof use the midpoint rule or another rule satisfying the one-unit bound.

Apply this first to the $a$ classes of $g$ at the root with $D_0=8aq$. Mark an entire class if its estimate is at most $2$. Every class of fraction at most $1/D_0$ is marked. Their union with the other marked classes has density at most $3a/D_0=3/(8q)$. In particular the class of $c$ is marked for all sufficiently large $n$, since $2^{k-h}\to0$. This works with every distribution of the other answers. Apply the tree construction to the union with $D=8q(h+1)$, giving $U(\emptyset)\le M(3/(8q)+1/(4q))<T$. Section C2 proves statement 3. This algorithm uses neither the original predominant bit nor a test of mixed blocks, and works on arbitrary printed maps with rare labels.

For finitely many smaller arities where a whole rare class might not fit, use the original strict-predominance convention and count directly. The no-exception compression assertion is only at sufficiently large arities. The threshold depends just on $a,q,\gamma$.

**Bit cost.** The restricted syntax has exactly the length in [L2](../pure/LEAKAGE.md#l2-adaptive-proof). On a variable prefix use the two constant reference patterns and one input-controlled choice per reference bit, with all other bits fixed. Literal construction costs $O(H+n\log(H+2))$ gates, even allowing explicit arity padding. Unroll the fixed solver under its actual polynomial clock as in [Report 05 §3.2](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization). The universal procedure takes this resulting finite circuit as its input. It never assumes one polynomial runtime common to all unspecified solver programs. Per forward or inverse evaluation there are $O(aD_0+hD)$ deterministic comparisons, all on polynomial-size disclosed inputs. In Obelisk the affine and shared product formation costs remain those of [Build](../../Algorithm.lean). The coordinate program is charged separately as an ordinary algorithm. It has not been turned into a free reading.

## C4. Numerical and conceptual controls

In [route.py](route.py), true counts from the small [grid circuit](grid.json) are used **only** to generate controlled estimates and audit the resulting tree. At $D=160$ with alternating extreme errors the raw rounded root is 102 slots while its children demand 111. Using the cushion gives 236 slots with child sum 233. Of 106 leaks, 13 already occupy the target. The other 93 are moved by disjoint swaps, all within 256 slots. The [replay](route.log) checks eight estimate policies at four precisions, all permutations on 1024 inputs, all admissible eight-point supports at two policies and 12556 local rounding cases.

[Goldberg and Sipser, *Compression and Ranking*](https://doi.org/10.1137/0220034) distinguish efficient compression and ranking. The addresses here may leave gaps, so they are not exact ranks. [G1](GRID.md) gives another reversible construction using blockwise order estimates, with the generally smaller guaranteed clean region $(\mathbb F_q^\times)^r$. The integer construction keeps a full $1-1/q$ fraction clean. A single leak-free prefix is enough for exclusion, but the reversible result controls **all** the leaks at once.
