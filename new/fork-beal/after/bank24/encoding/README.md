# 24 · A compressed CNF slice with exact full-cube, recovery and joint prices

[Compiler and transducer](chart.py) · [Checks](verify.py) · [Exact instances](controls.json) · [Log](verify.log) · [Original width result](../../WIDTH.md)

For k positive, the domain is ordered CNFs with one extendible k-bit prefix. The [December transfer](../../../PROVENANCE.md) permits arbitrary further completions. Here is a syntactic subfamily on which exact prices separate **avoiding a full record**, **recovering the prefix**, and **forming all the joint products**. Every Boolean input wire of the complete serialization is available. The program basis is the [archived list recursion](../../../ALGORITHM.md) with free affine operations, unrestricted sharing and one unit per binary product. In the two panel questions the decoder is an arbitrary function of the exposed bits only. The lower bounds allow nonuniform circuits, all cancellations, and constants chosen with knowledge of the whole family.

## 1. The prices

Write $N=2^n$, $n\ge1$. Formula inputs range independently over an n-bit address x and a binary $N\times k$ table D. Every formula has exactly two full models, differing in one free suffix bit. Its forced prefix is $Y=D[x]$. Section 4 realizes these inputs as ordinary clauses. Every raw bit pulls back to a constant or an affine bit of $(x,D)$, and conversely every bit of $(x,D)$ occurs up to complementation.

For $w\ge1$ put
$$
M(B)=\max\{d:1\le d\le B,\ d+\lceil\log_2\lceil d/k\rceil\rceil\le w\}.
$$

| Question | Exact number of paid products |
|---|---:|
| Some word missing at **each** record, width at most w | $N-M(N)$ |
| Prefix recovered, width at most w | $kN-M(kN)$ when $w\ge k$, otherwise impossible |
| Execute an omitted word as k output bits | $\max(0,N-k)$ |
| Execute all k answer bits | $k(N-1)$ |
| Execute an injective bank $F(Y)$ | $k(N-1)+\mathrm{MC}(F)$ |
| Execute every nonempty joint product of the answer bits | $k(N-1)+2^k-1-k$ |

Here $\mathrm{MC}$ uses the same binary product basis. All formulas apply to a **single shared circuit across the whole chart family**. The full joint products span all Boolean continuations at a fixed x, including the answer indicators, using the free constant. Thus the last price is unchanged for any requested list spanning all Boolean functions of Y, even if it is written in another linear basis. The claim concerns executed outputs, with no free terminal decoder.

At $n=k=2$ all 1,024 formulas have 477 bits and 30 clauses each. At width three, two products allow omission but six are needed to recover. Seven products execute the full joint bank. In particular proving a price for recovering the answers alone would miss a genuine cheaper way of destroying the full-cube property.

## 2. Protection by elimination

**Lemma.** Designate some data variables as protected, including x. Take the first multiplication where an operand, expanded as an affine combination of inputs and earlier gate wires, contains an unprotected data variable z with coefficient one. Set z equal to the XOR of the remaining terms of that operand. This kills the gate. Substitute the same expression in all later linear forms and outputs. The earlier gates do not depend on z. Its replacement uses precisely their surviving wires. Repeat in topological order until no such gate remains.

After t deletions every remaining product is computed on protected inputs only. The outputs have the form
$$ Ay+h(\text{protected inputs}) $$
where y comprises all surviving unprotected coordinates and A is constant. The function h uses at most the original gate budget minus t. The substitutions express each deleted datum in the surviving variables and earlier wires. **All** assignments to the survivors are allowed. This uses the full independent table domain and the CNF construction below. No prescribed sign, fixed chart or previously hidden witness is inserted. The elimination is proof by restriction. It need not be performed by the actual receiver.

Protect x and one particular k-bit row B, and execute $F(Y)$ for injective F. At the address of B the output does not depend on y, hence $A=0$. Any surviving coordinate outside B gives a contradiction by setting x to that coordinate's row and flipping it. The output would have to change by injectivity. Exactly $k(N-1)$ deletions are therefore needed. Fixing x at B leaves an ordinary implementation of F on all inputs B, using only the surviving gates. This proves the additive lower bound even when the original circuit mixes address, data and computed outputs arbitrarily.

For attainment, a selected bit on any nonempty address subset S costs at most $|S|-1$ products. Split on a differing address bit a, recursively form child values b,c, and return $b+a(b+c)$. Values outside S need not be specified. Use each coordinate on the whole address set and then compute F. For the full bank, every degree-at-least-two squarefree monomial supplies an independent direction modulo raw affine functions, so at least $2^k-1-k$ products are needed on B. Extending each monomial from a smaller one attains that many. This count includes multiplicative sharing.

## 3. Why arbitrary postprocessing gives exactly the other two prices

Protect x alone. Pad to width w. Let $\rho=\operatorname{rank} A$. At each address a the reachable records form the coset $h(a)+\operatorname{im} A$. Equal cosets give exactly the same set of records. There are at most $2^{w-\rho}$ cosets.

**Recovery.** All $d=kN-t$ untouched data coordinates must be recoverable at their own addresses. Each coordinate functional therefore vanishes on $\ker A$ and belongs to the row space of A. Hence $\rho=d$. At most k untouched coordinates can belong to addresses in one coset. Indeed on that common set of records, two different untouched bits required in the same output position would have to define the same function. Pull back along one coset parametrization $p=p_0+Ay$. They are distinct independent coordinates of y plus constants, which cannot agree. Thus $d\le k2^{w-d}$ and $d\le M(kN)$ whenever positive. If $d=0$ the lower bound is immediate.

**Omission.** There are at least $N-t$ completely untouched rows. Use all m such rows. For each such a let $r_a$ be the dimension of the part of the row space of A supported solely on a. On a given record p in its coset, the possible Y form an affine subspace of codimension $r_a$. In fact its difference space is the projection of $\ker A$ to row a, whose annihilator consists precisely of these supported forms. If $r_a=0$ the record contains the whole cube. Therefore $r_a\ge1$, and disjoint supports imply $\sum r_a\le\rho$.

Within one coset there are at most k rows with $r_a=1$. For such a row the attainable words form a hyperplane $\lambda_a(Y)=b_a(p)$ with a nonzero form $\lambda_a$. As the common record p varies, all these right sides vary independently. Indeed writing $p=p_0+Ay$ gives $b_a(p)=c_a+\lambda_a(y_a)$ for some constant $c_a$. The blocks $y_a$ are disjoint. A missing word would satisfy all the opposite equations $\lambda_a(Y)=1+b_a(p)$. More than k equations allow a choice of right sides making this inconsistent. At that record the union of the attainable hyperplanes already fills the cube.

At most $\rho-m$ rows have larger codimension. Consequently
$$
m\le k2^{w-\rho}+\rho-m\le k2^{w-m},
$$
where $2^s-1\ge s$ for $s=\rho-m$. Thus $m\le M(N)$ when positive and $t\ge N-M(N)$. This argument requires a **single record** attaining all words. It avoids an inference from separate bit ambiguities.

**Attainment.** For recovery set $d=M(kN)$ and $h=\lceil\log_2\lceil d/k\rceil\rceil$. Expose the h high address bits. Give each output position either $\lfloor d/k\rfloor$ or $\lceil d/k\rceil$ groups, summing to d. Obtain each partition by splitting the complete address set along the first h bits until it has that many nonempty dyadic groups. For each group emit its selected coordinate, at cost group size minus one. The receiver identifies the right group for each position. If charged, the residual binary trees cost exactly $d-k$ more products.

For omission set $m=M(N)$ and define h from m in the same way. For $k\ge2$ one has $2^h\le m$. Distribute m groups as evenly as possible between the $2^h$ high-bit buckets, so each bucket gets at least one and at most $\min(k,N/2^h)$ groups. Partition its addresses into that many nonempty sets. Assign distinct answer coordinates to the groups in the same bucket. Emit the h high bits and one selected coordinate per group. The decoder fills the corresponding coordinates of its proposed word with the complements of the emitted values in the indicated bucket. At least the true group's coordinate is wrong. When $k=1$, complement the scalar recovery construction instead. Taking $w=k$ gives $M(N)=\min(N,k)$ with no bucket bits. The output word is then formed by complements and padding alone. Conversely a k-bit executed wrong word itself excludes a full fibre at width k, giving its matching lower bound.

## 4. True syntax and true length

Use a fixed-length literal field within an ordered CNF. The [program](chart.py) writes Elias gamma codes of n, k, variable count V and clause count C. Every clause has a two-bit size in 1–3, then sign (one for negative) and an r-bit zero-based variable index for each literal, $r=\lceil\log_2 V\rceil$. Internally the Python literal list uses signed one-based indices. This is an explicit convention for the [promise](../../PROMISE.md), with no claim that a lost serializer used these exact fields.

Place Y first. Then place n unit-fixed address variables in little-endian order, plus one unconstrained variable occurring in a tautology. A two-way selection $y=\operatorname{mux}(t,a,b)$ uses the four clauses
$$
(t\vee\neg a\vee y),\quad(t\vee a\vee\neg y),\quad
(\neg t\vee\neg b\vee y),\quad(\neg t\vee b\vee\neg y).
$$
Each setting of the predecessors forces exactly the selected y.

Let $\ell=\max(0,\lfloor\log_2 n\rfloor-1)$, $d=2^\ell$, $H=N/d$. Starting with constants zero and one fixed by units, build variables for **every** function of the low j address bits for $j=1,\ldots,\ell$. Each is the mux of its two functions on the preceding level. Order the final $2^d$ variables by truth table integer, low bit first. With
$$
U=\sum_{j=1}^{\ell}2^{2^j},\qquad
p=-(k+n+1+2+U-2^d)\bmod 2^d
$$
use p zero-pinned padding variables before the library. Its final level then starts at a zero-based index divisible by $2^d$, including when $\ell=0$.

For each prefix position, build a binary mux tree on the high address bits with H leaves. A leaf is a **reference** to the final-level function for the corresponding d data bits of that position. The low d bits of that variable index are exactly those d bits. Opposite literal signs and repeated occurrences do not change the index. The tree root is the corresponding prefix variable. No wire for any supplied answer, compiled circuit or independent chart exists outside the printed CNF. This is a shared low-function lookup construction in the spirit of classical truth-table synthesis. Its use here requires the precise affine bit layout.

All non-free variables are determined by the units and the acyclic selections. The two assignments to the free variable therefore give exactly two witnesses. With $G=U+k(H-1)$, the printed sizes are
$$
 V=n+3+p+G,\qquad C=n+p+3+4G,
$$
$$
 L=\sum_{a\in\{n,k,V,C\}_{\rm list}}(2\lfloor\log_2 a\rfloor+1)
   +2C+(r+1)(n+p+4+12G).
$$
The sum counts all four fields even on ties. There are $n+p+2$ units, one binary tautology and $4G$ ternary clauses. For fixed k this gives $L=\Theta(N)$, since $d=\Theta(n)$, $U+p=O(2^{n/2})$ and $r=\Theta(n)$. The dependence for variable k is given by the exact formula. The bits of a complete witness, V, are counted independently.

**Transfer from [WIDTH](../../WIDTH.md).** Restrict to one fixed D before choosing an adversarial panel. Only the n signs now vary. Every affine sign question remains available, every raw wire is affine in those signs, and arbitrary label tables are realized. The earlier occupancy proof at $w=n-k$ therefore gives a fixed chart resisting all shared panels through $\Omega_k(\sqrt L)$ products for large n. The earlier split-table upper bound gives $O_k(\sqrt L)$ products for any chart with at least one exposed bit allowed. One extra bit still defeats the full cube for free at that width. The guard list in the earlier construction had $kN$ clauses of length $n+1$ before counting the units. Here the **whole binary input**, including indices, occupies linear space in N. The new varying-chart omission lower bound is instead $\Theta_k(L)$ for $w=o(N)$. Neither bound exceeds polynomial cost in true length.

## 5. Uniformity, execution and limitations

The three commands below emit a canonical instance, validate and recover the prefix with a leading success bit, and generate an omission panel from public sizes. Replace `omit` by `read` or `joint` for recovery or the unrestricted full bank. For joint output the w argument is a placeholder at least k. Wires start with address bits, then table bits by row and position. A triple [a,b,c] appends $b+a(b+c)$ and a pair appends a product. The descriptor lists selector buckets for the free decoder. Joint outputs are indexed by nonempty subset mask. Interface coordinates are directly tapped from the serialization as above.

```bash
python3 -IB chart.py emit 2 2 2 11000110 | python3 -IB chart.py answer
python3 -IB chart.py compile 2 2 3 omit
python3 -IB verify.py "$REPO" | diff -u verify.log -
```

On canonical inputs the prefix transducer can scan to the leaf references at the first high-tree level for each position. Use the high address to pick a leaf and the low address to pick its index bit. Counters and comparisons of $O(\log L)$ bits per clause fit $O(L)$ bit time on sequential work tapes and $O(\log L)$ working bits. Header-only arithmetic polynomial in $\log L$ is absorbed. With sequential access $\Omega(L)$ worst-case input travel is necessary for fixed k and growing n, by varying just the last leaf reference at its addressed entry. The supplied `answer` implements a more conservative total recognizer. It bounds n and k against input length before expanding, extracts the data fields and compares a reconstructed canonical serialization, returning zero on malformed strings. For bit length L this uses polynomial work and space. For example allowing $O(L^2)$ tape cells and $O(L^5)$ tape steps suffices by whole-list scans and school arithmetic. Thus the claimed polynomial extension is effective, including outside this family. No efficiency assertion on the unknown answers of **other** promised CNFs follows.

For circuit generation let $S=L+w+2^k$ for the full bank, omitting $2^k$ otherwise. A wire list and decoder membership lists use $O(S\log(S+2))$ bits. Bucket lists have at most $k2^h$ total entries, $O(kN)$. Indices are generated by elementary loops and binary splits with no search for advice. $O(S^5)$ tape steps and $O(S^2)$ cells suffice for an implementation including arithmetic and repeated scans. This bound is in the explicit output regime. No polynomial running time in the binary encoding of n or k alone is asserted. With indexed wire storage, running the paid DAG after exposing its inputs uses constant Boolean operations per node. Writing the full bank costs at least $2^k-1$ bit writes. The checker compares all 1,056 address/table inputs at $(n,k)=(1,2),(2,2)$ and checks 44 CNFs by exhaustive assignment search. It tests all affine subspaces at (1,2) and (2,1), larger deterministic fixtures and malformed packets. The larger size rows are formulas evaluated in integer arithmetic. These are written proofs with executable checks, not Lean proofs.

The [first-principles catalog](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce21ee528958022e965d54ea2a2ae08ef388832c/3-studies/otherness/substrate-29078/Complexity.md#L104-L120) distinguishes predicate closure from FP. [StandardComplexity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce21ee528958022e965d54ea2a2ae08ef388832c/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/StandardComplexity.lean#L1278-L1284) uses polynomial output length and pullbacks of every P predicate. [The correction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c4f1af4340be98dc23e78de0009e1bb60e258caf/new/joint-acquisition-frontier/STANDARD-COMPLEXITY-RESTORATION-20270101.md) shows that noncomputable choices can satisfy those tests. Here all maps needed by the upper bounds have explicit procedures.

[Lines 1406–1461](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ce21ee528958022e965d54ea2a2ae08ef388832c/1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/StandardComplexity.lean#L1406-L1461) give the exhaustion and opposite-pair results, with `NPComplete` and `Exhausts` required by the entropy-zero formulation. They concern fixed languages and uniform questions. This entire compressed slice has a single polynomial-time first-bit question, so it cannot by itself witness the [reported stronger full-cube quantifier](../../../GAP.md). The price proofs neither assume nor establish P versus NP.
