# A quadratic phase measured against a small streaming program

[Report 15](REPORT.md) · [Literal compiler](lift.py) · [Certificates](lift.json) · [Run](lift.log) · [Lean](Lift.lean) · [Report 14](../packets/REPORT.md)

## 1. Uniform theorem

Take an explicitly clocked implementation of $D_m$, fixed $m\ge1$. An exclusion is guaranteed wrong only on a circuit with at least half its tapes enabled and a **single** nonblank colour. Off promise any normalized answer is permitted. In [Report 12 C1](../repair/CAPACITY.md) the source has literal length $H\ge n$, no blanks, and fewer than $K=2^{\lfloor n^\gamma\rfloor}$ errors for fixed rational $0<\gamma<1$. Put $a=m+1$, $q=2^b\ge a+2$ fixed, $h=b\lfloor(n-\lfloor n^\gamma\rfloor-2)/b\rfloor$, $M=2^h$. For all sufficiently large arities the actual reply map $g(x)=A(C_x)$ has fewer than $K$ occurrences of the prevailing colour $c$. Every such occurrence requires a different mixed block. Charge construction of each literal restriction as in C1 and unroll the whole clocked program including its failed calls. The compiler below takes the **printed** map. It does not postulate any new call gate. The same construction on a printed marker is independent of exclusion.

Here is a sufficient class, with a polynomial test that can also succeed outside the class. Fix polynomial budgets in the full disclosure size. For each label let a fixed deterministic scan expose at most $B$ alternative conjunctions with exact union that label. For each conjunction let the scan produce equivalent simultaneous equations

$$
                  P_j(y) \oplus R_j(y)=0,\qquad j=1,\ldots,s .
$$

* Coordinates may first be changed by a scanned triangular permutation $y_i=x_i\oplus f_i(x_{<i})$ as in [Q2](../packets/QUADRATIC.md). Use different transformations in different terms if helpful. A raw prefix becomes one transformed prefix with uniform completions.
* The $P_j$ are arbitrary binary quadratics, with no common support or rank bound. The $R_j$ are outputs of a deterministic layered program reading these coordinates in order, once each, of polynomial width $W$. It suffices to find such a program **separately for each XOR requested in §3**. Intermediate signs may be emitted along transitions instead of at the end. There is no bound on the Boolean degree of this part.
* All requisite identities, graph sizes and equations must be produced in polynomial time from the gates. Section 4 gives a specific scan. Opaque residual constraints are also permitted if only upper charges are needed.

**Conclusion.** The compiler produces an integer C2 tree covering every sufficiently rare class simultaneously, root at most $M/q$, and polynomial-time operations on a raw prefix. It works also when exponentially many distinct prefixes reach the same residual state. A single term can test an arbitrary streaming threshold, or can mix it additively over the binary field with a dense quadratic in the same input variables. Polynomially many such tests may be enforced together under the width condition. Taking $R=0$ includes the previous recognized quadratic theorem. [The separation](BARRIER.md) shows why replacing these terms with polynomially many exact quadratic terms need not work.

The only hypothesis about $D_m$ used for the application is the rarity statement on the printed map. Uniform cost includes generating the observations. A semantic assertion that two circuits happen to compute the same function is insufficient for the scan.

## 2. The cut lemma and the two computations

Consider one sign $\chi=(-1)^{P(y)+R(y)}$ on a prefix cylinder with $l$ free bits. For any split of those bits into earlier $u$ and later $v$, the cross terms of $P$ have form $u^TCv$. Write $r=\operatorname{rank}_{\mathbb F_2} C$. If the streaming computation has at most $W$ states at that cut, then

$$
                   |\mathbb E\chi|^2\ \le\ \min(1,W\,2^{-r}).
$$

Indeed absorb all left signs, including a possible left transition parity, into $\alpha(u)$. Each state $s$ induces a right sign $f_s(v)$ including all purely right terms. The conditional mean over $v$ is $\alpha(u)\widehat f_{s(u)}(C^Tu)$ in normalized Walsh coefficients. By Cauchy, replace the squared global average by the average of the squares. Bound the selected square by the sum over states. The frequency is uniform on a space of $2^r$ points. Each state contributes at most $2^{-r}$ by Parseval. This uses no independence between the frequency and the selected state. [Lean](Lift.lean) checks finite character energy given orthogonality and the state-selection inequality. Orthogonality follows by pairing the opposite values on any differing bit.

**Sharpness.** Let $r=k+2j$. For $r$ bits on each side take the dot product and add the sum of consecutive disjoint pair products on the last $2j$ bits of each side. The stream remembers the first $k$ left bits and cancels their dot product with the first $k$ right bits. During the right sweep it holds the remaining bits and one running parity, still at most $2^k$ states (for $k=0$ do nothing). Each remaining group of four variables contributes bias $1/2$ by summing its two right bits first. Thus the bias is $2^{-j}$, attaining equality. Width $2^r$ can cancel the entire phase. [All finite controls](lift.json) use direct tape summation through $r=9$.
Fix a dyadic $\delta=2^{-\tau}$ with inverse polynomially bounded. For each depth $i$ compute $r_i$, the maximum crossing rank over cuts of the remaining suffix. This depends on the positions alone. Fixing another variable deletes a row or removes a cut, so $r_i$ never increases. Use one certified width for the whole sign. For $m_v=2^{h-|v|}$ let $Z(v)=\sum_{x\succeq v}\chi(x)$. Compute signed upper and lower totals as follows.

1. When $2^{r_i}\ge W/\delta^2$, return $+\delta m_v$ and $-\delta m_v$.
2. Otherwise return $Z(v)$ for both. Process the fixed prefix then the free bits. Per streaming state keep a signed integer count for each residual linear coefficient vector from the processed quadratic cross terms. On bit 1 apply the linear sign, current induced bit sign and any transition sign, XOR the row of future neighbours into the vector, then drop the read position. Bit 0 only applies its transition and drops the position. Both go to their actual new states. Apply final signs. The vectors lie in a fixed translate of the crossing row space. At most $W 2^{r_i}<W^2/\delta^2$ joint states occur. Pure quadratics can use [Q3](../packets/QUADRATIC.md) exactly throughout.

**Compatibility.** Write these totals as $Z^+,Z^-$. Both children use the same mode for this sign. If both levels are bounded the child upper sum equals the parent upper, and likewise for lowers. If both levels are exact use additivity. At the change from bounded to exact, the cut lemma at the parent bounds the sum of the two exact child totals. There is no reverse change. Thus $Z^+$ dominates the sum of its children and $Z^-$ is bounded above by the sum of its children, even though either can be negative. Both are exact at leaves. No factor of tree depth enters the error. Independent absolute errors without this property would be unsafe.

## 3. Packing constraints, recovering rare labels and the LP

Reuse [Report 14 Q3](../packets/QUADRATIC.md). In a field of size $F=2^d$ pack the $s$ equation residuals into successive coefficient blocks of $d$ bits, padding zeros. For each tape let $w(x)$ be the fraction of arguments at which the resulting polynomial vanishes. Its degree bound is $e=\max(0,\lceil s/d\rceil-1)$. A joint zero has weight one. Every other tape has weight at most $e/F$. With no equations use the zero polynomial. The weight is the mean of $F^2$ signs indexed by the field argument and a binary character on the value. Each exponent is just an XOR of selected residuals since field multiplications are by constants.

Average upper and lower totals with multiplicities to obtain $A^+(v),A^-(v)$. Set
$$ U(v)=\min(m_v,\lfloor A^+(v)\rfloor),\quad L(v)=\max(0,\lceil A^-(v)-m_v e/F\rceil).$$
For the joint zero count $N(v)$ we have $L\le N\le U$ and $U-L\le m_v(2\delta+e/F)$. The upper satisfies C2 by the sign inequalities, flooring and clipping. The lower has the reverse inequality. Leaves are exact if $e<F$. When extraction discarded a constraint, only $U$ applies to the original term. For unaffordable signs use the all-slots fallback for the tree.

Use $\delta,e/F\le1/(12aqB)$. Take the maximum complete-term lower for each label and discard that label if it reaches $K$. Also use $M-U_{\ne j}$. Sum retained uppers and clip. For complete expansions each surviving term has upper below $K+M/(4aqB)$. Thus the root fits for $M\ge 2aqBK$. Otherwise either $K>\sqrt M$ at bounded arity or $M<(2aqB)^2$ and direct inspection is polynomial in written length. For sufficiently large arity exact rare-label counts fit. Small inputs use the original finite solution. For incomplete expansions check the root.

**Integration with the Report 14 dual.** In the [Report 14 LP](../packets/DUAL.md) include both signs of each feature, bounded at the root by its corresponding upper divided by $M$. Every actual assignment must have a structural lift with correct feature and marker readings. Combine prefix charges with nonnegative dual multipliers of those inequalities and the exact constant times $m_v$ from structural equalities. At leaves this dominates the event, at internal nodes it dominates the child sum, hence is nonnegative. Floor and clip. Primal feasibility at objective at least $(M/q+1)/M$ still excludes every such root dual for that relaxation. Charge all tables, rational LP and tie breaks as in D1. The executable uses explicit sum prices.

## 4. Finding the equations

Recognize literal XOR templates, hash identical gates and propagate constant bits. A required true AND gives both demands. Push negation into the required bit. Expand remaining XORs by descending topological index with binary coefficients, collecting exact ANFs of degree at most two. Keep each unexpanded wire as a formal atom shared across equations. These rows are equivalent to the demand. A bounded disjunctive split of false ANDs gives alternatives as in Q2.

Try adding each atom in gate order to the retained tuple. Substitute both raw bits at each layer, hash remaining gates and merge identical residual tuples. Reject an addition on the first layer exceeding the width limit. This applies [F1](../packets/FOREST.md) to the lifted observations. For a transformed basis substitute inverse triangular formulas before testing stream width. The executable uses identity coordinates.

Gaussian eliminate **only the rejected columns**. Keep every combination row left with no rejected coefficient, including a contradictory constant. Record original row indices. This generates the full subspace of rows eliminating those columns. Treating rejected wires as free variables, solvability for fixed inputs is equivalent to those retained equations by back substitution. The overcover is exact for this relaxation. If no opaque pivot remains the marker is captured exactly. Otherwise never infer a successful input from relaxed satisfaction. Check the original circuit on the chosen leaf.

**Cost and certificates.** Let $G$ count gates and inputs after parse and basis substitution. Each of at most $G$ width trials uses at most $2hW$ cofactor transitions, visiting $O(G)$ nodes per transition. Even linear scans of interned nodes and dense degree-four temporaries are polynomial. Gaussian elimination takes $O((G+h^2)^3)$ bit operations including proof columns. Double $F$ until $e/F$ meets the target and $e<F$, so $F=O(1+saqB)$. Charge modulus search and $F^2$ masks as in Q3. Precompute all suffix ranks by $O(h^5)$ binary operations per sign. Each prefix DP uses at most $2hW^2/\delta^2$ transitions per sign, sorting state keys of $O(h+\log W)$ bits per layer, signed counts of $h+2$ bits and sums with $O(h+\log F+\tau)$ bits. Charge polynomial indexing overhead. Repeat for $aB$ terms. [C2](../repair/CAPACITY.md) needs $O(h)$ prefix calls per walk. Verification reproduces the state table, row combinations, signs, ranks and prices from scratch in polynomial time. No shortest-proof guarantee is used.

## 5. From actual gates to a witness

Take $x,y$ of length $r$, three tags and a tail. Let $p=x\cdot y$, $s=\bigvee x$, $t=\bigvee\text{tail}$ and $D=(t\lor p)\land(t\lor(p\oplus y_0))$. Demand
$$D=0,\qquad D\oplus s\oplus p\oplus z_i=0\quad(i=1,2,3).$$
Every row contains the unaffordable atom. Eliminating it gives $z_i=s\oplus p$. The stream has width two. Use $F=8$, $\delta=1/8$. Four of eight signs mix the stream with the dot product. Each is charged $M/8$ at root for $r\ge7$. The other signs sum to $M$. The root price is $3M/16$. At suffix rank six the compiler switches to exact summation. Both examples peak at 64 joint states.

For audit, $D=0$ forces a zero tail and rules out $p=1,y_0=0$. Each nonzero such $y$ cuts half the $x$ assignments. Hence $2^{2r}-(2^{r-1}-1)2^{r-1}$ marks. Use [G1](../repair/GRID.md) with $q=4$ and $\gamma=3/4$. Its two-suffix test yields the reply $g=1-B$ for marker $B$, a simplification of the wrapper on this family. Its extension to arbitrary inputs assumes $D_m$. Scan both labels. The lower $M-U_0$ excludes label 1 from rarity. Walk by the first child with spare space, then verify both suffixes and the tagged CNF witness.

| Source $n$ | $h$ | $r$ | G1 literal bits | Tagged CNF bits | Leaks |
|---:|---:|---:|---:|---:|---:|
|81|52|12|5,264|19,364|12,584,960|
|256|190|25|16,838|62,595|844,424,946,909,184|

Smaller controls enumerate every prefix twice. Relaxed support is 512 both times, actual supports are 512 and 200. Both big certificates reject altered transitions, provenance rows, ranks and omitted terms.
