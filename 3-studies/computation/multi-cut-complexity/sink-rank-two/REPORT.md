# Terminal products, Walsh carries and directed HC₄

[Interactive visual audit](visual.html) · [Lean source](SinkRankTwo.lean) · [Axiom report](lean.log) · [Replay](replay.log) · [SHA-256 manifest](receipts.sha256)

![HC4 contraction rank comparison](overview.svg)
**Directed HC₄ needs at least nine AND gates.** Consequently even a free two-bit decoder requires at least eight paid gates. The obstruction is a rank gap of **30 versus at most 28** for the degree-four part of a Walsh residue bit. The proof combines an algebraic bound with exact finite arithmetic. The optimum beyond these lower bounds is open here.

**At internal rank two the exact saving criterion has two cases.** One allows a product of quadratics. The other allows a constant hyperplane with a specific cubic extension on its other half. In both cases all paid gates before the last can depend on just one shared XOR of raw products. All scalar targets in the stated rank-two regime have degree at most four, and this is attained.

**Proof boundary.** Lean checks the exact scalar DAG expansion, singleton step, signed one-omission reduction and terminal implication, plus the eight-input pair's spectral equality and recovery theorem. The target classification, cost labels, modulo-eight bound and proof of the HC₄ result are written below. The binary ranks, spectra, finite exclusions and native engine records are reproducible computations. The interactive plots use those files and add no proof assumptions.

## Model and normalization

Use $\mathbb F_2$ on bits, ordinary integers for sign sums. A paid gate multiplies arbitrary affine forms in inputs and earlier products. XOR, fan-out and constants are free. $J_w$ counts the paid gates before an arbitrary free truth table on at most $w$ affine outputs. Let $s=J_1(h)$, unless testing a hypothetical size. Write $W_h(t)=\sum_x(-1)^{h(x)+t\cdot x}$. For an $s$-gate circuit put
$$
 z=Rx+Cy+d,\quad y_i=z_{i,1}z_{i,2},\quad h=p\cdot x+b\cdot y+e.
$$
Rows of $C$ at gate $i$ use only earlier coordinates. Set $M\lambda=(R^T\lambda,C^T\lambda)$ and $P(\lambda)=e+d\cdot\lambda+\sum_i\lambda_{i,1}\lambda_{i,2}$. Here $m$ is the set of **omitted** gates, with indicator $1_m$.
$$
 D(t)=W_h(t)/2^{n-s}=\sum_m 2^{|m|}
 \sum_{\substack{M\lambda=(t+p,\mathbf1+b+1_m)\\
                  \lambda_i=0\ (i\in m)}}(-1)^{P(\lambda)}. \tag{1}
$$

The four-character identity at one gate is
$$
 4[y=uv]=\sum_{r,q}(-1)^{rq+ru+qv+y}
             (1+2[(r,q)=0](-1)^y).
$$
Multiply over the gates and sum over $x,y$ with the raw output and frequency sign. Triangularity leaves exactly the forward evaluation. Choosing the second term on $m$ and using character orthogonality gives (1), including each reused wire in the transpose equation.

When every $D(t)$ is odd, each top fibre has odd size and is an affine space, hence a singleton. Thus $M$ is injective, and differences of top solutions show its image contains all $(t,0)$. Consequently
$$
 \operatorname{im}M=\mathbb F_2^n\times W,\qquad
 W=\operatorname{im} C^T,\quad \dim W=r=2s-n.
$$
The top solution $\lambda(t)$ is affine with direction space $\ker C^T$. An omission $m$ can occur only if $1_m\in W$. In that case the unique candidate before testing omitted blocks is $\lambda(t)+v_m$, where $Mv_m=(0,1_m)$. These conclusions require a realizing circuit. Odd normalized coefficients alone give a lower bound and do not supply an upper bound.

## Exact classification when r = 2

Assume $n=2s-2$, $J_1(h)=s$, and all $D(t)$ odd. A nonlinear two-bit function is a product of shifted bits up to a constant. This follows by completing the product in its ANF. Hence a saving is exactly one gate, and occurs iff some optimal scalar circuit outputs just its last product up to a constant. In particular, it has $b=e_s$ and $p=0$ in that representation.

Here is a criterion quantified only over raw affine forms and bits. Choose positive $a,b'$ with $a+b'=s-1$, and write
$$
 U=\sum_{i=1}^{a} L_i M_i,\qquad
 V=\sum_{j=1}^{b'}(A_j+c_j U)(B_j+d_j U)
$$
with every capital letter other than $U,V$ an affine input form. The target saves iff, up to a constant, it has the form
$$
             (V+cU+L)(M+dU). \tag{2}
$$
The scalar $d$ separates the following equivalent target tests.

* **Quadratic case.** Up to a constant the target factors into two degree-at-most-two functions with sum of half polar ranks at most $s-1$. When $d=1$, on the support of $M+U$ replace $U$ by $1+M$ in the first factor. It becomes a quadratic using at most $b'$ products. The other factor uses at most $a$. Conversely each quadratic of polar rank $2q$ costs at most $q$ products by symplectic elimination. Split a term $xy+xL+yM+N$ as $(x+M)(y+L)+N+LM$ and continue on the remaining variables. This removes one nondegenerate pair at each step. Send both factors.
* **Affine case.** There is a nonconstant affine $M$ on whose zero slice the target is constant. After subtracting that constant, the restriction on $M=1$ equals $V+cU+L$ with the displayed budgets and forms on that slice. Extend the forms affinely and send the two factors. This includes the budget condition on the cubic slice. A constant hyperplane alone is insufficient as a proof of this case.

**Necessity of (2).** Let $v=(1,\ldots,1,0)$, which lies in $W$ by the top equation. The kernel of the penultimate coordinate in $W$ is one-dimensional, generated by $u$. Every operand before the final gate has internal row zero or $u$. Let $A$ be the support of $u$ and $B$ its complement among the earlier gates. Both are nonempty, since $u\ne0$ and $s-1\in B$. The gates in $A$ are raw products by strict triangularity. Their XOR is $U$. The XOR on $B$ is $V$. At least one final row contains the penultimate coordinate, since the other rows miss it. If both do, use $XY=X(1+X+Y)$ to remove that coordinate from one factor. The two factors now have exactly (2). A constant second factor would contradict optimality. Conversely (2) has an immediate $s-1$ gate encoder. The true role of $U$ is in the earlier products. Assuming both final operands depend only on raw inputs and $U$ would generally lose the required independent direction $V$.

**Degree bound even without a saving.** Take any rank-two internal row matrix. Order two independent rows by first occurrence. Their corresponding XORs are $U$ and $V'$. The first uses only raw products. All products contributing to the second use only $U$ and affine inputs, so $V'=Q+U L$ for a quadratic $Q$ and affine $L$. Every operand is affine plus a combination of $U,V'$. In a product, $U^2=U$, $(V')^2=V'$ and $UV'=UQ+UL$ have degree at most four. The other terms also have degree at most four. Thus the output has degree at most four. The examples next attain it.

## A collision for every fixed precision

Choose $k\ge3$, set $n=2k+2$ and $Q=\bigoplus_{i=1}^k x_i y_i$. Write $x=x_1$. On selector bits $a,b$ define
$$
 f=abQ,\qquad g=abQ+(1+ab)x.
$$
Use mode $\mu=0$ for $f$, $1$ for $g$. The two scalar realizations compute
$$
 U=x(y_1+1+\mu)+\sum_{i>1}x_i y_i,\quad V=ab,\quad
 T=(V+\mu)(U+x),\qquad o=T+\mu U.
$$
Each uses $s=k+2$ products. The raw output bypass is zero. In gate order the first $k+1$ products have zero internal rows, and the last uses $V$ and the sum of the first $k$. Thus $C$ agrees exactly, as do every raw linear operand mask and every prefix kernel. Operand constants and the final coefficients on paid gates are deliberately outside the record.

For frequency $(u,v)$ on selectors and paired inputs, put $P=2^k$ and $B(u)=\sum_{h\ne(1,1)}(-1)^{u\cdot h}$. Factoring the pair transforms on the active selector gives
$$
 W_\mu(u,v)/P=(-1)^{u_1+u_2+Q(v)}+P B(u)[v=\mu e_x].
$$
This is everywhere odd. Equation (1) excludes every smaller scalar circuit. The full normalized residues agree modulo $2^k$ at every named frequency, and $2s-n=2$. The extra bit $[W(0)/P\equiv 1+P\bmod 2P]$ distinguishes the two modes, since $B(0)=3$.

**Why only f saves.** Send $ab,Q$ for $f$, costing $k+1$. For $g$, the sum of the magnitudes at zero and at any nonzero frequency is bounded by $P(2+3P)<4P^2=2^n$. This rules out a constant hyperplane by taking the sign sum on either half of a linear test. In the quadratic case suppose $g+\epsilon=H J$ with quadratics of degree at most two. On $x=1+\epsilon$ and $ab=0$ both factors must equal one. Restricted to that $x$ slice each factor differs from one only on $ab=1$, so it has form $1+c ab$ by its degree. On $ab=1$ the target takes both values, forcing both $c$'s zero. Hence each factor on $x=\epsilon$ is affine, because changing one bit takes a quadratic to an affine difference. But $ab(Q+\epsilon)$ on that slice still has degree four. This excludes both polarities and completes the proof
$$
 (J_1,J_2)(f)=(k+2,k+1),\qquad (J_1,J_2)(g)=(k+2,k+2).
$$

For the eight-input pair the exact DC coefficients are **200 and 8**, and normalized residues agree modulo eight. Adding one bit is both necessary and sufficient on this fibre. Any sufficient probe has to separate the two modes by constancy on fibres. The bit above does so. This is a claim about the information needed on the pair, with no assumption that computing Walsh probes is cheap. The [pair certificates](pairs.json) check $k=3,4,5$ and both polarities by binary row reduction on all degree-at-most-two monomials. In particular, adding every row of the forced slice to the support evaluation matrix does not increase rank. [Core](engine/collision.reply) and [local recovery](engine/repair.reply) both receive the complete $k=3$ record and return one as the optimum. Both Boolean DAGs and the probe prefixes were also checked in the native tools.

## One more Walsh bit

For fixed $t$ write $p=P(\lambda(t))$, and let $I=\{i:e_i\in W\}$. Let $A_i$ indicate that the shifted solution for omitting $i$ is zero on block $i$, and let $p_i=P(\lambda(t)+v_i)$. For $e_i+e_j\in W$, let $B_{ij}$ indicate that both shifted blocks vanish. All indicators use the **shift for the whole omission**. Put $a=\sum A_i$, $c=\sum A_i p_i$, $b=\sum B_{ij}$, counting each pair once as integers. Terms with three omissions vanish modulo eight. Then
$$
 D\equiv(-1)^p+2a-4c+4b
    \equiv(-1)^\delta+4\delta_2\pmod8,
$$
$$
 \delta=p+(a\bmod2)\pmod2,\qquad
 \boxed{\delta_2=(1+p)a+\binom a2+c+b\pmod2.}
$$
Indeed $((-1)^p+2a-(-1)^{p+a})/4$ has this first pair of terms modulo two, by separating even and odd $a$. For example $p=0,a=1$ with a positive single gives $3=-1+4$. Omitting the linear carry would incorrectly give $-1$. The first random test caught this sign error and the corrected version was tested before the HC₄ run.

Work next in the Boolean ANF. Since $p_i+p$ is affine, $\sum_i A_i(1+p+p_i)$ has degree at most three. The carry $\binom a2$ is $\sum_{i<j\in I}A_iA_j$ modulo two. If both indices are units, $A_iA_j$ and $B_{ij}$ have the same quartic part, since translating the four linear forms affects only lower degrees. They cancel. One unit and one nonunit cannot form a feasible pair.

Write $L_{i1},L_{i2}$ for the linear parts of the two top coordinates. For distinct nonunit indices put $i\sim j$ if $e_i,e_j$ agree modulo $W$. The top degree in the Boolean filtration multiplies as an exterior product over $\mathbb F_2$ because repeated variables drop degree. Consequently
$$
 [\delta_2]_4=
 \sum_{\text{nonzero classes }E}
 \ \sum_{i<j\in E} L_{i1}\wedge L_{i2}\wedge L_{j1}\wedge L_{j2}. \tag{3}
$$
No hypothesis of independent gates was used. [mod8.py](mod8.py) generates 240 deterministic random triangular circuits satisfying the top hypotheses, checks the entire expansion by integer equality and both carry bits, and independently compares (3) to the ANF. The checks cover 16,960 frequencies, 7,406 negative single terms, 5,076 single-pair carries and 4,976 double omissions.

## Directed HC₄

Use the 12 ordered, loopless arcs on vertices 0 through 3 in lexicographic order. Take XOR over all six directed Hamiltonian cycle monomials. [hc.py](hc.py) evaluates all 4,096 inputs, matches the previous histogram, and checks $W(t)\equiv16\bmod32$ throughout. Equation (1) gives $J_1\ge8$. Suppose $s=8$. Now $r=4$. The first phase $\delta$ is quadratic with polar rank six. The top phase $p$ restricts the symplectic form of rank 16 to a codimension-four space, so its polar rank is at least eight. Deleting four rows and columns in an adapted basis proves this estimate. Since $\delta=p+\sum A_i$ modulo two, there is at least one unit in $W$.

Let $u=|I|$ and let $m_j\ge2$ be the nontrivial nonzero class sizes in (3). Each class contributes $m_j-1$ independent differences with a fixed representative, independently of all other classes and unit words by disjoint support. Thus
$$
 u+\sum_j (m_j-1)\le4,\qquad u\ge1.
$$
A class of size $m$ uses at most $2m$ linear forms. For a four-form $F$, consider the linear map sending two contracted directions to the resulting two-form, extended linearly on exterior pairs. On that class the image lies in the exterior square of a space of dimension at most $2m$. Its rank is at most $\binom{2m}{2}$. By subadditivity all possible total ranks are bounded by **28**, achieved as a numerical cap by size four. Sizes three and two give at most 21 and three pairs give at most 18.

For the actual $\delta_2$ the ANF has 203 terms, including 51 quartics. In pair-mask coordinates the $66\times66$ contraction matrix has entry one precisely when the two pairs are disjoint and their union is a quartic term. It has 306 ones and **rank 30 over $\mathbb F_2$**, by exact binary elimination. [Matrix](matrix.svg) · [ANFs and enumeration](hc.json). This contradicts (3). The [row-space solver](spaces.json) also enumerates all 11,811 four-dimensional binary subspaces on the first seven coordinates by unique reduced row echelon forms. The eighth coordinate is zero by triangularity. Of these spaces 4,811 have no units and 7,000 pass the unit requirement. Every one of the latter fails the rank test. This exhaustive projection covers every possible $R,C,d,b,p,e$, including spaces that would never arise from an actual circuit. No heuristic SAT cutoff enters the conclusion.

Therefore $J_1(\mathrm{HC}_4)\ge9$ and $J_2(\mathrm{HC}_4)\ge8$ by appending at most one product. The direct six-cycle construction still supplies $J_1\le18$.

A compact independent check of the decisive inequality is in [minor.json](minor.json). Each row and column mask contains exactly two positions. Recompute the corresponding entries from the quartic list using the disjoint-union rule above. Each packed row uses its low bit for column zero. The supplied 30-row inverse multiplies to the identity on both sides. Rank at least 30 already suffices.

## Kernel checks and reproduction

Run **sh replay.sh** from this folder on the pinned installation. [check.sh](check.sh) uses a direct single-file invocation of Lean 4.36.0 with one job, warnings as errors and a local olean. The prior five manifests are checked at both ends against [before.sha256](before.sha256). The current package can be verified with **shasum -a 256 -c receipts.sha256**. Run the replay without redirecting over the sealed log. The scripts require the installed Python 3.12 and Node environments, the pinned prior helper modules, both Obelisk launchers, and the existing v7 oleans. They do not run a project build. Native core jobs include a second run with the expected digest. [Engine receipts](engine_receipts.json) also hash the full request and response bytes for each launcher. The visual generator reads the checked data. Its controls are exercised in a JavaScript test harness.

[SinkRankTwo.lean](SinkRankTwo.lean) reuses the previous general signed rigidity proof in the same file. The following are its new connections.

* **Dag.expansion and Dag.normalized** use additive rows on the concatenated vector $(x,y)$ and store constants separately. The equality of characters as functions is the pair of transpose equations, by testing the coordinate vectors. The structure includes a forward run satisfying the equations. Dag.unique proves uniqueness by strict triangularity. The undivided theorem gives $4^s W=2^{n+s}\,\text{series}$ even before assuming $s\le n$.
* **Dag.singleton and Dag.fromWalsh** get injectivity from the signed top sum. Any nonzero kernel vector lets a separating coordinate sign pair off under translation. That zero sum has the same parity as the signed fibre, a contradiction. The theorem constructs the unique top solution for each frequency.
* **Dag.W** is defined as the set of pure internal characters $(0,u)$ in the image. It equals the internal projection under the top hypothesis, since differences realize all pure input characters. **Dag.oneTest** centers the affine top map and derives the two affine zero tests after a unit shift. **Dag.logTwo** discards the tail modulo four. **Dag.congruence** assembles the exact signed statement.
* **Dag.gateRigidity** invokes signedRigid directly. Its external assumptions are $s\le n$, a specified normalized Walsh sign modulo four, the size $2^r$ of the internal character space and the strict polar-row threshold (or $r=0$). It concludes exactly $r$ units, equality of supported and unit indices, and $s-r$ sinks routed into the output. The matrix rank estimates used to verify numerical premises in applications remain written mathematics.
* **PairCase.formula, same, repairBit and collisionRepair** prove the eight-bit spectrum formula from the sign sum, its normalized residue collision, and the minimum distinguishing-bit claim by the imported Obelisk theorem. The additional record can be any function equal on these two modes. Equality of the specific circuit masks and kernels is checked in [pairs.py](pairs.py). Identification of the target label with a gate saving uses the written classification.

## 1. What the record forced

Odd normalization at equality forces singleton fibres. Rank two reduces a prospective last product to (2). On directed HC₄, the measured modulo-four and modulo-eight records together rule out all eight-gate circuits.

## 2. What it did NOT force

At internal rank two, matching $C$, raw masks, prefix kernels and any prescribed fixed number of normalized Walsh residue bits can leave last-product feasibility undecided. The paired circuits supply specific attaining representatives. They do not equate all optimal circuits, operand constants, paid-wire output coefficients or restriction labels. The HC₄ result gives a lower bound with no matching upper construction here.

## 3. Exact minimum repair

One extra bit is necessary and sufficient for the displayed two-case fibre. At $k=3$ it is the test $[W(0)/8\equiv9\bmod16]$. It separates the saving target from the other target. The construction for growing $k$ precludes a universal fixed precision for this record.

## 4. Next foundational reduction

At nine gates on HC₄ the normalized spectrum is even, so the singleton argument no longer applies. The next distinction is between empty top fibres and positive-dimensional fibres. For the latter, the parity of the signed top sum after division by two depends on the restricted quadratic phase. A further bound will need to control that contribution jointly with the single omissions before using the quartic test again.
