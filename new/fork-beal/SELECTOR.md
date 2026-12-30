# Selector cost and the rigidity threshold

The equal-block results are [G00550–51 in the transfer](PROVENANCE.md#what-the-transfer-actually-says). An [earlier written reconstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b7458275595b6956e32bb0b4364c5dfbfaa71db4/new/entropy-geometric-frontier-20261228/history/proofs.md#L74-L103) gives the equal-block proof. Below is a new derivation covering unequal sizes. The projection and unrestricted-program facts used here are [Lean checked](GATES.md). The optimization, entropy calculation and basis exchange below are by hand.

## The finite theorem

Take $k$ disjoint groups of $m_j\ge1$ independent raw bits on the full cube, and let $Y_j$ be their conjunctions. Sort the sizes increasingly. A panel uses at most $s$ paid changes and exposes at most $w$ bits. All XORs, constants and reuse are free. For each panel take the largest possible conditional Shannon entropy in bits of $Y$ given the panel, varying the input distribution. This is exactly the logarithm of the largest answer support on an attained record. The upper bound holds on each fibre. Equality follows by choosing one representative per distinct answer in a largest fibre with equal weights. Under strictly positive weights this gives the supremum.

Put $M_i=m_1+\cdots+m_i$, $M_0=0$. The least possible worst entropy is

$$
k-t,\qquad t=\max\{i:0\le i\le\min(k,w),\ M_i\le s+w\}.
$$

For equal sizes $m$ this is the reported $k-\min(k,w,\lfloor(s+w)/m\rfloor)$.

* **Upper bound.** Partition the first $t$ groups into $\min(M_t,w)$ nonempty pieces, each within its original group, initially one piece per group. Expose the conjunction of each piece. This costs $M_t-\min(M_t,w)\le s$ and determines those $t$ answers. At $t=0$ use a constant record.
* **Lower bound.** It also applies to arbitrary **odd-weight** decisions on the same blocks. The full decision product has odd weight by independence. Hence on some record its joint parity is odd. For conjunctions this is the record of the all-ones input. Choose a smallest subset $S$ with odd joint parity there. The [projected cube](Cube.lean) gives at least $2^{|S|}$ answers on that record. Every odd-weight block has its full ANF coefficient one, so the threshold of $Y_S$ is $\sum_{i\notin S}m_i$. By [shared expansion](Expansion.lean) this is at most $s+w$. Thus $k-|S|$ cannot exceed the number of cheapest blocks fitting that budget. Separately $2^w$ records must cover all $2^k$ words, giving the width bound. Take the stronger bound on the maximum support. The two witnessing records need not coincide.

The matching construction uses conjunctions. No cost upper bound for arbitrary odd-weight decisions is implicit.

## At equality one fixed subset is retained

The exact recovered hypotheses are $m\ge2$, $1\le w\le k$, $s=w(m-1)$ and worst entropy $k-w$. More generally, take **all** $m_i\ge2$, odd-weight decisions and $s=M_w-w$ under the same width and attainment assumptions. Then the panel is a reversible relabeling of the answers on **one fixed set of $w$ blocks of total size $M_w$**. This is necessary if attained. No claim is made that every relabeling has such a low formation cost.

1. Counting forces all $2^w$ fibres to have disjoint answer supports of size $2^{k-w}$. The record is a function of $Y$. Write each indicator as $h_r(Y)$. A monomial of $h_r$ on index set $I$ has raw weight $\sum_{i\in I}m_i$ after taking the leading term in each block. The maximum such weight is exactly the composed degree. Each maximizing monomial contributes its whole block union uniquely, because any other contributor would require a strict superset of indices. Thus all weights are at most $s+w=M_w$, and $\deg h_r\le w$ in the target variables.
2. A nonzero binary function of degree $d$ on $k$ bits has support at least $2^{k-d}$. Fix the variables outside a highest monomial. Its coefficient persists for every fixing. Hence $\deg h_r=w$ and every size-$w$ term has weight $M_w$.
3. At raw degree $M_w$ there is only one possible leaf of the [expansion](Expansion.lean). The homogeneous part is therefore that of one product of $M_w$ affine forms. Its nonzero coefficients are exactly the invertible column selections of their linear parts by the determinant expansion in characteristic two. If there were two distinct such bases, one column of the second outside the first would have a nonzero coordinate on a column of the first outside the second. Replacing that column would still give a basis. But each maximal term is a union of whole blocks of size at least two, and a single replacement cannot give another such union. This also excludes competing terms of smaller **target** cardinality but equal raw weight.
4. Adding the indicators for any two records cancels their complete product of the $w$ output bits. The remaining terms have raw degree at most $s+w-1$. Thus the unique top term, on some set $I$ of $w$ blocks, is common to all records.
5. For $j\notin I$, adding $h_r$ to its translate flipping $j$ gives degree at most $w-2$ and support at most $2^{k-w+1}$. The degree bound on minimum support forces this difference to vanish. For $w=1$ there is no such term to differentiate. Hence each support depends only on $I$, and its size forces one assignment there. The supports partition all words, proving bijectivity on those assignments.

With singleton blocks, exposing $Y_1+Y_2$ on two singleton inputs is optimal at zero cost and width one without retaining either bit. With extra budget, two two-switch conjunctions can likewise be mixed at cost two instead of the tight cost one. These examples locate the role of the hypotheses.

## Reproducing the historical small counts

[selector.py](selector.py) enumerates every one-change one-output function on six inputs up to complement. It finds **41,728** and reproduces the four exact G00550 counts. It also partitions the eight answer words into four labelled pairs. Of 2,520 balanced maps, 216 have one top monomial in every class and 72 have a common one, exactly the fixed-subset maps. [Output](logs/selector.txt) from `python3 -IB selector.py`. These are new checks of old counts. [Native selector tests](native/README.md#selector-and-seven-row-checks) exercise the dictionary independently. The [shared row cost](BLOCKS.md) concerns actual outputs. The [uniform question](GAP.md) has different quantifiers.
