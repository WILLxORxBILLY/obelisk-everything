# Directed cycle parity at four and five vertices

[Interactive calculations](visual.html) · [Lean proof](HC4Nine.lean) · [Kernel log](lean.log) · [Replay log](replay.log) · [SHA-256](receipts.sha256)

![The two obstructions and the nine-gate boundary](overview.svg)

| Question | Result | Basis |
|---|---|---|
| HC₄, scalar and two-output | **$9\le J_1\le15$, $J_2\ge8$** | Lean checks both exclusions. All 4,096 rows check the upper bound. |
| HC₄, nine gates | **Open** | Two realizable circuits pass the entire modulus-8 test on $W/8$. Both fail modulus 16. |
| HC₅, scalar and two-output | **$J_1\ge16$, $J_2\ge15$** | Written counting theorem and exhaustive integer computation. |
| Scaling in the number of vertices | **Open** | The proof supplies a general necessary inequality. Its strict failure here is a finite result. |

The HC₄ interval did **not** narrow. The main advances are a kernel proof that is independent of the computed minor, and a derivative test that still works on HC₅ when the quartic contraction alone loses strength.

## 1. Circuit and spectral conventions

Order directed non-loop arcs lexicographically, starting at bit zero. Each cycle starts at 0 and visits a permutation of the remaining vertices before returning. XOR the edge products. All bit algebra below is Boolean, with integer arithmetic for signed sums. A size-$s$ DAG has operands $z=Rx+Cy+d$, products $y_i=z_{i1}z_{i2}$ and output $p\cdot x+b\cdot y+e$. Each pair of rows of $C$ can use any earlier products. The charge is one per AND, with free XOR, one and fan-out. $J_w$ allows a free arbitrary Boolean decoder on $w$ affine outputs of the DAG. In particular $J_1$ is scalar cost and $J_1\le J_2+1$.

Write $M\lambda=(R^T\lambda,C^T\lambda)$, $P=e+d\cdot\lambda+\sum_i\lambda_{i1}\lambda_{i2}$. The signed layer $L_m(t)$ sums $(-1)^P$ over solutions of
$$
M\lambda=(t+p,\mathbf1+b+1_m),\qquad \lambda_i=0\quad (i\in m).
$$
Here $m$ indexes omitted gates. The [previous proof](../sink-rank-two/SinkRankTwo.lean) gives
$$D(t)=2^{s-n}\sum_x(-1)^{h(x)+t\cdot x}=\sum_m2^{|m|}L_m(t).$$
The new `SinkTwo.Dag.logThree` retains exactly $L_\varnothing+2\sum_i L_{\{i\}}+4\sum_{|m|=2}L_m$ modulo 8. The sum runs over actual shared-wire solutions.

### Odd quotient and carries

If $D$ is everywhere odd, every top fibre is a singleton since its size is both odd and a power of two. Hence $M$ is injective and $\operatorname{im} M=\mathbb F_2^n\times W$, where $W=\operatorname{im} C^T$ has dimension $2s-n$. Indeed, differences of the top solutions span the entire first factor in the image. Write $\lambda(t)=\lambda(0)+At$ for that solution, so $A$ is injective and has image $\ker C^T$. If $1_m\in W$, define $Mv_m=(0,1_m)$ and test the omitted blocks by
$$T_m=\prod_{i\in m}\prod_{k=1,2}(1+\lambda_{ik}+v_{m,ik}).$$
Take $T_m=0$ for infeasible shifts. Write $I=\{i:e_i\in W\}$, $u=|I|$, $A_i=T_{\{i\}}$, $B_{ij}=T_{\{i,j\}}$, $p_0=P(\lambda)$ and $p_i=P(\lambda+v_{\{i\}})$ for $i\in I$.

The unique signed digits $D\equiv(-1)^\delta+4H\pmod8$ satisfy
$$
\delta=p_0+\sum_i A_i,\qquad
H=\sum_{i\in I} A_i(1+p_0+p_i)+\sum_{i<j}(A_iA_j+B_{ij}).
$$
With $a$ active singles, $c$ negative singles and signed double sum $b'$, the integer representative for the carry is $(1+p_0)a+\lfloor a/2\rfloor+c+b'$ modulo 2. The floor has parity $\binom a2\bmod2$. See `carry`, `singles`, `doubles` and `logDigits`. Shifting a quadratic changes it by an affine function. Thus the single terms have degree at most three. For two unit indices, $v_{ij}=v_i+v_j$, and the two products have identical degree-four parts. Four differences in `cancelSingle` and `cancelPair` prove these cancellations without assuming homogeneous formal polynomials.

### Two obstructions in the Lean file

**Determinant channel.** A double involving just one unit is infeasible. Among nonunits, eligible pairs have equal nonzero images of $e_i$ in the quotient by $W$. For each such class of size $m_j\ge2$, its differences from one fixed member are independent in $W$, across classes and together with the units. Hence $u+\sum_j(m_j-1)\le4$ at eight gates. For $u\ge1$ the determinant channel has
$$\sum_j\binom{2m_j}{2}\le28$$
bits. In fact the possible class sizes are 2, 3 and 4 at costs 1, 2 and 3. A row indexed by directions $x,y$ carries the bits $a(x)b(y)+a(y)b(x)$ for each unordered pair of forms within one class. Each quartic column is a linear combination of those bits by the six pairings in `pairFormula`. Taking basis vectors gives the 66 by 66 disjoint-pair matrix, with zero for repeated indices. `viaMixed`, `viaSum` and `cap` show that no independent square minor can have more rows than there are bits. `involutive` proves the displayed 30-coordinate map squares to identity, and `noMinor` rules it out under the channel and budget conditions. [minor.py](minor.py) compares the map to all 900 entries from the [old minor](../sink-rank-two/minor.json) and to a fresh transform. This correspondence is a Python check.

**Direct kernel exclusion.** The final theorem bypasses that correspondence and even the $u\ge1$ assumption. Project $A$ to the nonunit operand pairs by zeroing the units, obtaining $B$. The polar form of $\delta$ is $\langle Bx,By\rangle$ for the ordinary block symplectic form, since every unit quadratic is counted twice. If $Bx=0$, the fourth difference of $H$ in $x$ and any other three directions vanishes. These are `bottomPol` and `unitRadical`. For HC₄, the polar radical contains six independent vectors, and every nonzero vector of that radical is detected by a fourth difference. Hence $B$ is injective and a 12-dimensional image has at least six dimensions orthogonal to itself inside a nondegenerate space of dimension 16. This would require $2^{12}2^6\le2^{16}$. `tooLarge` derives the cardinal inequality by character orthogonality.

For clarity, the target facts in this last step are also checked in Lean. The cycle masks are 785, 2145, 674, 1290, 1108 and 2188. Complementing all inputs contributes the frequency sign $(-1)^{|t|}$. After that flip the inclusion-exclusion term of a subset of $j$ cycles with union mask $m$ is
$$(-2)^j2^{12-|m|}\prod_{k\notin m}[t_k=0].$$
`trCons`, `trNil`, `flipWalsh` and `walshCertificate` evaluate the 64 terms symbolically modulo 128. The three ordered blocks of frequency coordinates are $(2,9,4,7),(0,3,8,11),(1,6,5,10)$. For a block $(a,b,c,d)$ put $P_j=(a+b)+(c+d)+(a+b)(c+d)$. `modelEq` gives
$$
\delta=1+\sum_j P_j+\sum_k t_k,\qquad
H=1+\sum_j P_j+\sum_{j<k}P_jP_k+\sum_j(1+a_j b_j c_j d_j)+\mathrm{Cub}(t),
$$
where `Cub` is the explicit sum of eight translated triple products. A radical direction has equal entries within each of the six coordinate pairs, hence leaves all $P_j$ unchanged. The triples vanish under fourth differences. Testing the other three basis directions in a block recovers each entry of the radical direction from its quartic. This proves `detect`.

`Nine.Target.noEight` quantifies over every `Dag 12 8`. `decoder` expresses any two-bit truth table as a constant plus a product of two affine bits, including affine truth tables. `appendGate` and `noSevenTwo` therefore treat every affine pair of outputs of any `Dag 12 7` with any decoder. Padding by unused zero products covers smaller sizes. Neither exclusion takes a Walsh table, minor, computed rank or circuit normal form as a premise.

## 2. What changes at nine gates

The normalization in this section is **$W/8$**. Write $L_j$ for the sum over omission sets of size $j$. Every target entry is 2 modulo 4. Put $K=\ker M$, $d=\dim K$, $c=\operatorname{rank}C$. For each feasible omitted set $m$, intersect its affine solution space with the zero block constraints. If the result is nonempty, it is a translate of
$$K_m=\{k\in K:k_i=0\text{ for }i\in m\}.$$
Let $a_m=\dim K_m$ and $\rho_m$ be the dimension of the polar radical on $K_m$. For representative $\ell$, use the translated phase $P(\ell+k)+P(\ell)$ on this space. The layer vanishes if this phase is nonzero on the radical, by translation. Otherwise its magnitude is $2^{(a_m+\rho_m)/2}$. Squaring the sum and grouping pairs by their difference gives this formula by orthogonality. The sign is the constant sign at $\ell$ times the sign of the quadratic sum on the quotient. The offset matters even for a line.

The joint equations, with the signed sums taken before division, are
$$
 L_0\equiv0\pmod2,\qquad
 L_0/2+L_1\equiv1\pmod2,\qquad
 L_0/2+L_1+2L_2+4L_3\equiv W_{HC_4}/16\pmod8 .
$$
Reducing the last equation modulo 4 tests $W/8$ modulo 8. These imply several unconditional restrictions.

* $d\ge3$ is impossible. The top sum is divisible by four and every single-omission fibre has dimension at least $d-2$ if nonempty, giving an even sum.
* If $d=2$, the top contributes odd half-sum exactly on feasible fibres with nondegenerate polar restriction. A single contributes odd parity precisely when feasible after zeroing and its block projection on $K$ has rank two.
* If $d=1$, the top contributes odd half-sum exactly on nonempty lines of constant phase. A single contributes odd parity precisely when feasible after zeroing and its block projection on $K$ is nonzero.
* If $d=0$, the top must be empty everywhere. The parity XOR of feasible singles after zeroing must be one everywhere.
* Before zeroing, each nonempty layer for a fixed omission set is supported on a coset of $R^T(\ker C^T)$ of dimension $18-c-d$. The top and nine singles have to cover all frequencies. Consequently $0\le c+d-6\le3$ since $2^{c+d-6}\le10$. Triangularity also gives $c\le8$.

### Realizable modulus-8 witnesses and a modulus-16 exclusion

Take the input parities $(z_1,\ldots,z_6,r_1,\ldots,r_6)$ with masks
`512 128 8 2048 64 1024 516 144 9 2304 66 1056`.
The two functions are
$$
z_1z_2+z_3z_4+z_5z_6+\prod_{i=1}^6(1+r_i)+E,\qquad
E\in\{r_1r_4,(z_1z_2)r_5\}.
$$
The second reuses the first product. Both take nine ANDs as written. [gauss.py](gauss.py) assigns each of the $2^{18}$ operand characters its uniquely determined omission mask, rejects nonzero omitted blocks and accumulates every signed layer. The full weighted sum agrees with a separate truth-table Walsh transform. [gauss.json](gauss.json) records gates, joint layer counts, kernels and every modulus-16 mismatch.

| Extra term | $d$ | $\rho_\varnothing$ | $c$ | Top size | Equal mod 4 | Equal mod 8 | Equal mod 16 |
|---|---:|---:|---:|---:|---:|---:|---:|
| $r_1r_4$ | 2 | 0 | 4 | 4 | 4,096 | 4,096 | 2,460 |
| $z_1z_2r_5$ | 1 | 1 | 5 | 2 | 4,096 | 4,096 | 2,460 |

In both cases $L_0$ is $-2$ at 2,176 frequencies and $+2$ at 1,920. $L_1$ takes each sign of 2 at 512 frequencies and is zero at 3,072. Modulus 8 cannot by itself exclude size nine.

A stronger restricted exclusion comes from [smith.py](smith.py). Suppose a split into independent input coordinates $x,y$ permits an output
$$a(x)+b(y)+(u(x)+v(y))(r(x)+s(y))$$
with arbitrary Boolean side functions. The sign matrix has rational rank at most four. Up to row signs the row depends only on $(u(x),r(x))$. Walsh transforms in these coordinates act separately on the two sides, preserving the bound. If the candidate matches $W/8$ modulo 16 then its Walsh matrix divided by 16 is integral and equals the target quotient modulo 8. By integer Smith normal form a rank-four matrix can have at most four nonzero invariant factors after reduction modulo 8. Equivalently its row module needs at most four generators.

The computation pivots on a minimum-valuation nonzero entry, removes its odd unit and clears the row and column by invertible operations over $\mathbb Z/8$. The remaining diagonal ideals count the minimal generators since each nonzero summand contributes one dimension modulo twice the module. All 1,749 unordered splits with both parts of size at least four were checked in each of two frequency bases, the original and the listed masks. For a frequency basis the corresponding primal coordinates are its dot products with the input. Minimum counts are six in both scans. The split between the six $z$ and six $r$ coordinates gives one unit and twelve 4s. Thus even arbitrary side functions and a final cross product cannot repair either example across that split. Multiple interactions and unrestricted changes of basis remain possible. There is no complete modulus-16 decision for size nine here.

### Search from above

[upper.py](upper.py) enumerates all $7^6=117,649$ unordered nontrivial bipartitions of the six monomials at their product roots. Two distinct cycles intersect in at most one arc. The two subproducts per cycle therefore cost two internal ANDs in this monomial scheme and cannot share a nonlinear submonomial with another cycle. Common singleton roots share a final multiplication by distributing over XOR. The costs 15, 16, 17, 18 occur 8, 1,446, 25,896, 90,299 times. A second search tries 5,677 sequences including identity, single coordinate shears and ordered pairs of shears sharing a coordinate, with recursive XOR factoring and Dickson decomposition of quadratic leaves. The best cost remains 15. These are restricted construction costs.

[trytri.py](trytri.py) additionally asks for four ANDs for $abx+bcy+caz$ on six variables with nine choices of fixed first operands. This window arises by grouping the six cycle monomials into two triangles in their intersection graph, taking the products of the two outside arcs as the three weights in each triangle. Each of the nine Glucose calls reached its 40,000-conflict budget with **unknown** status. None is an unsatisfiability certificate.

[hc4_upper.json](hc4_upper.json) stores the best DAG and the truth-table hash. In each operand/output mask bit 0 selects one, bits 1 through 12 select the arcs and bits 13 onward select earlier ANDs. The three groups each XOR two three-arc paths and multiply the sum by their common outgoing arc from 0. All 4,096 assignments match.

## 3. HC₅ and a bound using derivatives

### Exact spectrum

[scaling.py](scaling.py) generates 24 cycles on 20 arcs and applies an integer butterfly transform to all 1,048,576 signs. The largest possible absolute forward intermediate is $2^{20}$. In the inverse check, after undoing any subset of the axes the intermediate is a power of two times a partial transform of the original signs, still bounded by $2^{20}$. Parseval uses Python integers. [hc5_spectrum.json](hc5_spectrum.json) contains the complete histogram, masks, ranks, valuations and bounds. [hc5_walsh.i32](hc5_walsh.i32) is signed little-endian 32-bit data indexed by frequency mask.

**Every coefficient has valuation exactly 5.** The odd support of $D=W/32$ is the whole space. There are 162 distinct Walsh values, ranging from $-13,024$ to $472,928$, the latter at frequency zero. For comparison HC₄ has valuation 4 everywhere and 15 distinct values. Let $L=(D-(-1)^\delta)/4$. The following are Boolean ANF term counts including the constant when present. Ranks are over $\mathbb F_2$ on the highest-degree component, flattening $j$ indices against $d-j$ indices for $1\le j\le\lfloor d/2\rfloor$. An entry is zero for intersecting subsets, otherwise it is the coefficient of their union.

| HC₅ residue bit | Degree | Terms | Contraction ranks |
|---|---:|---:|---|
| $\delta$, binary bit 1 | 2 | 81 | 6 |
| Binary bit 2 | 4 | 1,580 | 6, 14 |
| Binary bit 3 | 7 | 55,996 | 20, 119, 315 |
| $H=L\bmod 2$ | 4 | 1,661 | 6, 14 |
| $\lfloor L/2\rfloor\bmod 2$ | 7 | 59,720 | 20, 119, 315 |
| Bit 1 of $(-1)^\delta L$ | 7 | 56,035 | 20, 119, 315 |

Binary bits refer to nonnegative residues modulo 4, 8 or 16, numbered from zero. The signed digit $H$ has the same quartic part as binary bit 2. The pair rank actually **falls from 30 to 14**. At $s=15$ the class budget is 10. Even one class of size four fits with a unit and already permits 28 determinant bits. The old rank comparison gives no contradiction. Neither does a raw comparison of 315 to the gate count, since no corresponding degree-seven cap has been proved.

### Shortening the unit coordinates

Here is a general necessary inequality for an everywhere odd quotient at size $s$. Use the notation in §1 and let $\operatorname{rank}\operatorname{pol}\delta=2b$. In the $2(s-u)$ nonunit coordinates the image of $B$ of dimension $l$ has radical dimension $l-2b$, contained in its orthogonal complement of dimension $2(s-u)-l$. Thus
$$
 J=\ker B,\qquad\dim J\ge n-s+u-b.
$$
Each $h\in J$ lies in the polar radical of $\delta$ and $Ah$ is supported only on the $u$ unit blocks. The following improvement over quartic cancellation is what makes the count work.

**Derivative bound.** For $h\in J$, $\Delta_h H$ has degree at most two, and
$$\operatorname{rank}\operatorname{pol}(\Delta_h H)\le2|\{i:(Ah)_i\ne0\}|.$$

**Proof.** Treat the operand coordinates $\lambda$ as independent Boolean variables until the last substitution. Write $q_i=\lambda_{i1}\lambda_{i2}$ and $[a,b]=a_1b_2+a_2b_1$. Each single test $A_i$ has quadratic part $q_i$. The linear part of $p_0+p_i$ is $\sum_j[v_{i,j},\lambda_j]$, where $v_{i,j}$ is the block $j$ of the singleton shift $v_i$. Its own-block contribution multiplied by $A_i$ has degree at most two because only two bits occur.

For distinct units $i,j$ replace the shift $v_i$ on block $i$ by $v_i+v_j$ in the pair test. This changes the test by an affine function with linear part $[v_{j,i},\lambda_i]$, and similarly on the other block. On expanding $B_{ij}+A_iA_j$ the surviving degree-three contribution is precisely
$$q_i[v_{i,j},\lambda_j]+q_j[v_{j,i},\lambda_i].$$
These two terms cancel the unit-to-unit cubic terms of the singles. Every remaining feasible double outside the unit pairs uses only nonunit coordinates. Consequently, with $N$ denoting the nonunit indices,
$$H=G(\lambda_N)+Q(\lambda)+\sum_{i\in I}q_i\,\ell_i(\lambda_N),\qquad \deg Q\le2,$$
for linear $\ell_i$. Translating by $Ah$ kills $G$, takes $Q$ to an affine difference and produces at most one product of affine forms per changed unit block. Each product has polar rank at most two. Pulling back by the affine top solution cannot increase that rank. This proves the bound, including for nonlinear reuse of earlier products.

**Counting consequence.** Count *nonzero* directions $h$ of the polar radical for which $\deg\Delta_h H\le2$, using $N_{2j}$ for the number with derivative polar rank $2j$. Fix $0\le w\le u$. For each $w$-element subset $S$ of unit indices, impose $(Ah)_i=0$ outside $S$ on $J$. This takes at most $2(u-w)$ independent linear equations. Count pairs of such $S$ and nonzero surviving directions. A direction of rank $2j$ needs at least $j$ active blocks, so it can belong to at most $\binom{u-j}{w-j}$ choices of $S$. The necessary inequality is
$$
\boxed{\binom uw\big(2^{\max(0,n-s+u-b-2(u-w))}-1\big)
\ \le\ \sum_{j=0}^{w}N_{2j}\binom{u-j}{w-j}.}
$$
The right side can overcount by including directions outside $J$. That only weakens the test.

### Exhaustive application

For HC₅, $n=20,s=15,b=3$. All $2^{14}$ directions of the radical annihilate the fourth component in one slot. [hc5_ranks.bin](hc5_ranks.bin) stores one byte per direction in mask order on the `radical_basis` vectors of the JSON. The zero direction is the only direction of rank zero.

| Rank | 0 | 6 | 8 | 10 | 12 | 14 | 16 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Count including zero | 1 | 35 | 1 | 27 | 600 | 7,320 | 8,400 |

The first calculation forms every polar entry as the eight-value difference $\Delta_h\Delta_{e_i}\Delta_{e_j}H(0)$. An independent coordinate calculation extends the radical basis, transforms the truth table into those coordinates and contracts its cubic ANF in Gray-code order. Terms of degree four in these coordinates contain no radical variable, by the eligibility test. The ranks agree direction by direction. [stress.py](stress.py) also checks the derivative claim directly on 256 seeded saturated DAGs. Of 6,390 tested nonzero unit-supported directions, 322 attain the bound.

| $u$ | First failing $w$ | Required | Available at most |
|---:|---:|---:|---:|
|0|0|3|0|
|1|0|1|0|
|2|1|6|0|
|3|1|3|0|
|4|2|18|0|
|5|2|10|0|
|6|3|60|35|
|7|4|245|141|
|8|4|210|176|
|9|5|882|557|
|10|6|3,150|1,975|

For example the last row requires $\binom{10}6(2^4-1)=3150$, whereas $35\binom73+\binom62+27\binom51+600=1975$. All possible $u\le2s-n$ fail. Size 15 is impossible, and padding excludes smaller circuits. Thus the spectrum plus the derivative theorem gives **one gate beyond $20-v_2$**, even though the isolated quartic rank test fails. Completing a two-bit decoder gives $J_2\ge15$. This is a written proof with a finite calculation, outside the Lean claim.

## 4. Reproduction and scope

Run `sh replay.sh > replay.log 2>&1` in this folder, then `shasum -a 256 -c receipts.sha256`. The replay checks [frozen inputs](inputs.sha256), the [six earlier manifest hashes](before.sha256) and all their entries at both ends. It uses the local engine's NumPy environment, Python 3.12 with the earlier solver dependencies, Node for the offline viewer's calculation tests, and [check.sh](check.sh) for the single Lean file. The build path uses the previous `SinkRankTwo.olean` and existing v7 libraries. The output is local. The [axiom log](lean.log) lists 25 declarations and only standard axioms. `classCap` combines the channel proof into one statement for arbitrary finite sums of translated four-form products from within classes. The HC₅ enumeration, native recovery, SAT attempts, Smith calculations and cross-file minor comparison are separate computational evidence.

## What the record forced

For the slice test I used all labelled one-arc cofactors at four and five vertices, keeping the original coordinates, and recorded the ANF degree histogram and term count. This explicit choice recovers whether the arc was fixed to zero or one. Exactly $(m-2)!$ cycle terms contain that arc. A zero deletes them, a one shortens them. A second test inserts the last vertex immediately before 0, reroutes old incoming arcs to that vertex, forces its sole outgoing arc to 0, and zeros the other new or displaced arcs. This preserves smaller cycle parity by contraction. The checks cover all 64 inputs for HC₃ and all 4,096 for HC₄.

## What it did NOT force

The histogram cannot recover the labelled restricted truth table. For instance setting arc 1 versus arc 0 to zero gives different values at masks 785 and 99361 for HC₄ and HC₅ respectively, with equal records within each target. At fixed value one, masks 784 and 99360 work. [slices.json](slices.json) supplies a separating assignment for every pair in each fibre. Labels and position-sensitive recovery were supplied choices. The experiment does not transfer cost lower bounds from counts of labels, and the nine-gate witnesses only collide on the truncated spectrum.

## Exact minimum repair

Each fixed-value fibre has $m(m-1)$ distinct labelled functions, so the sharp additional bit cost is $\lceil\log_2(m(m-1))\rceil$. Arc-index bits attain it, four for HC₄ and five for HC₅. [slices.py](slices.py) runs core `finite` with expected digest replay and local `recovery` on these same records and target IDs. Local `orthogonal_panel` checks recovery of the highest index bit from the successive probes. [Native receipts](engine_receipts.json) bind all requests and responses in [engine](engine/).

## Next foundational reduction

For nine gates the remaining question is whether top spaces of dimension zero, one or two can jointly realize the modulus-16 equation **with the same triangular operands for every layer**. The two concrete near matches exclude an argument based only on modulus 8. The split calculation excludes their repair through just one final cross product in the specified bases. Neither settles a general size-nine DAG. For larger vertex counts the derivative inequality gives a precise test, conditional on full odd support at the candidate size and the measured rank distribution. No asymptotic separation follows here.
