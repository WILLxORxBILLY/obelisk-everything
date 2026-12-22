# Entanglement depth on the doubled cube

**Linear blocks cannot improve the leading constant.** The same holds whenever
$\log_2 N=o(r^{1/6})$, including every polynomial cap $N=N(r)$ on qubits per block. No restriction is placed on the geometry of the partition, the number of blocks, the complex phases or the entanglement inside a block. The proof is uniform in these choices. The exponent $1/6$ describes a sufficient condition. Its optimality is unknown.

**The unrestricted constant remains open.** The block theorem does not determine it. An explicit global state below shows why extending the proof by simply dropping factorization fails, even at the benchmark.

[Interactive star, state, dual and bound plots](explore.html) · [Block proof](AllBlocks.lean) · [Weight optimization](Law.lean) · [Unrestricted reduction](Probe.lean) · [Lean receipt](lean.txt)

![Partner count, parity tradeoff and the two limit statements](overview.png)

## The two games

Write $m=2^r$ and $X=\{0,1\}^r$. A right vertex $y$ has star $H_y$ consisting of its $r$ neighbors. Left operators are $Z_i$. Right operators are $U_y=X_{H_y}$, where $X_S$ flips the bits in $S$. A pure unit state $u$ on $m$ qubits serves every request. The payoff on a pair of distinct sites is $|\langle P_i u,P_j u\rangle|$. This allows a sign for each Hermitian request, with the factor i on anticommuting pairs. No future observations or state changes occur. The geometry, representation and independent signs are supplied.

Let $E_{r,N}$ be the supremum of the uniform incident-edge payoff over products of arbitrary pure blocks of size at most $N$. Let $G_{r,N}$ take the infimum over all pair laws of the corresponding state supremum. A law may split mass between orientations. It is chosen before the state and partition. The new conclusion is

$$
\lim_{r\to\infty}\sqrt r E_{r,N}
= \lim_{r\to\infty}\sqrt r G_{r,N}
= \alpha=e^{-1/2}
\quad \text{if}\quad 1\le N\le 2^k,\quad (1+k)^3/\sqrt r\to0.
$$

In Lean $r=n+1$. Theorems Cube.sharpLinear and Cube.stretched concern the scaled uniform supremum. Cube.optimizedStretched concerns the law infimum. The sequence condition with integer $k$ is equivalent to the logarithmic condition by taking the ceiling. Classical mixtures inherit the upper bounds by convexity. That last extension is a written deduction.

## Block factorization from amplitudes

The Lean predicate Cube.blockState tests equality of two-copy amplitudes after swapping a single color class between the copies. Every tensor product across the classes passes by cancellation. Conversely pick a nonzero reference amplitude $u(w)$. Swap each block in turn between the remaining input and a fresh copy of $w$. The test writes $u(z)/u(w)$ as the product over blocks of the ratios with only one block changed from $w$. This proves equivalence even in the presence of zeros. Empty colors are harmless. There are enough labels in $X$ for every partition. This interpretation of the predicate is a written argument.

The kernel proves the consequence directly. For color $l$ write $S_l=H_y\cap f^{-1}(l)$, $b_l=|\langle u,X_{S_l}u\rangle|$, $d_l=1-b_l^2$ and $p_l=\prod_{h\ne l} b_h$, suppressing $y$. For $i\in S_l$,

$$
c_{iy}=|\langle Z_i u,U_y u\rangle|
=p_l\, |(Z_i u,\mathrm i X_{S_l}u)_{\mathbb R}|.
$$

Here the real inner product is the real part of the complex one. Cube.splitDot reindexes two copies, peeling off a disjoint color. Cube.factorization repeats this and uses the purely imaginary local matrix element on the distinguished color. No correlation factorization is postulated in the final theorem. Each $Z_i u$ is real-orthogonal to $\mathrm i u$. Projecting $\mathrm i X_{S_l}u$ off that direction leaves a common vector $v_l$ with $\|v_l\|^2=d_l$.

## The obstruction

Choose an integer $L>0$ and $t>0$, and put $\eta=t/L$. A star through $i$ is quiet for $i$ if its group containing $i$ satisfies $d_l\le\eta^2$. Discard incidences in groups larger than $L$, and quiet incidences of sites with at most two quiet stars.

**A quiet group.** Fix a retained $i$ and another site $j$ in its group. Since distinct sites have at most two common stars, some quiet star through $i$ misses $j$. Its relevant partial parity $X_S$ anticommutes with $Z_iZ_j$. The unit vectors $Z_iZ_j u$ and $X_Su$ are real-orthogonal. Bessel's inequality gives

$$
|(Z_i u,Z_j u)_{\mathbb R}|^2 + |\langle u,X_Su\rangle|^2\le1.
$$

Thus the Gram off-diagonals are at most $\eta$ in absolute value. Align signs and use Cauchy on the sum of the $a_l$ retained vectors. The group contribution is at most
$p_l\sqrt{a_l(1+t)d_l}$, since $\eta a_l\le t$. The phrase “quiet group” is essential here. A retained site in a high-defect group need not have any quiet stars.

**Summation.** For nonnegative costs $e_l$, put $F_l(s)=e_l\exp(s-\sum_j e_j)$. Then $\sum_l F_l(s)\le\exp(s-1)$ because $D e^{-D}\le e^{-1}$. For quiet groups use $e_l=d_l$ and $s=\eta^2$. Since $1-d\le e^{-d}$, $d_l p_l^2\le F_l(s)$. Young's inequality bounds each quiet contribution by $q a_l/2+(1+t)F_l(s)/(2q)$. For high-defect groups use $e_l=1-b_l$, $s=1$. Then $e_l>\eta^2/2$ and $p_l\le 2 F_l(1)/\eta^2$. Each response has magnitude at most one. The total for these groups is at most $2L/\eta^2$. Taking $q=\alpha/\sqrt r$ bounds the retained sum per star, divided by $\sqrt r$, by

$$
B(t)+\frac{2L^3}{t^2\sqrt r},\qquad
B(t)=\frac\alpha2+\frac{(1+t)\exp(t^2-1)}{2\alpha}.
$$

**Discarded incidences.** Suppose the mean number of same-color sites reachable from a site in two flips, counting the starting site, is at most $K$. Each large-group incidence consumes at least $L$ distinct other partners. Each ordered pair has at most two common stars. At most $2m$ further incidences are discarded by the quiet rule. Their combined count $M$ satisfies $LM\le(2K+2L)m$. The prior [energy estimate](../Energy.lean) bounds the sum of squared incident correlations by $24m$ on every state. Cauchy therefore charges at most $\sqrt{48(K/(Lr)+1/r)}$ in scaled payoff. This use of the actual common state is crucial.

**Why the logarithm enters.** For a subset $A$ of at most $2^k$ sites let $P(A)$ count ordered pairs within two flips in the above sense. Cube.density proves

$$P(A)\le |A|(1+2kr).$$

Split along a varying coordinate into a smaller part $S$ and larger part $T$. From each site on one side, the two flips crossing the cut must use the cut coordinate and one other. There are at most $r$ choices. Thus both orientations cost at most $2r|S|$. The smaller side has size at most $2^{k-1}$, saving exactly this much in the induction. The larger side is strictly smaller than the original set and keeps exponent $k$. The singleton case counts only the diagonal. Summing over colors permits $K=1+2kr$ instead of the trivial $K=N$.

**Finite certificate and order of limits.** Take $J\ge1$ integral, $t=1/J$ and $L=J(1+\lfloor K/r\rfloor)$. The kernel proves

$$
p_r\le\sqrt r E_{r,N}\le
B(1/J)+2J^5\frac{(K/r+1)^3}{\sqrt r}
+\sqrt{48(1/J+1/r)},\qquad p_r=(1-1/r)^{(r-1)/2}.
$$

The lower witness is the equal spinor with Bloch components $(\sqrt{1-1/r},1/\sqrt r,0)$ on every site. Use $p_1=1$. The middle error vanishes at fixed $J$ under the stated hypothesis. Then send $J$ to infinity. This proves a necessary growth rate for a fixed positive excess. Along any such subsequence $\log_2 N=\Omega(r^{1/6})$, by choosing $J$ once for the proposed excess and rearranging. This last asymptotic notation is a deduction from the finite certificate.

## Optimizing the public pair law

A new check is needed here because the state player is restricted. The previous unrestricted minimax lower bound cannot be substituted. For incident mass $p$ of a law $w$, the same one-site spinor gives value at least $p p_r/\sqrt r$. All product states qualify. All-zero and all-plus states cover the two same-side sectors. The three-tag seed construction in [Cover](../Cover.lean) covers mixed nonedges, and the new proof records explicitly that each seed is itself a product. Summing gives $1-p\le20g_N(w)$ where $g_N$ is the restricted state supremum. Elimination of $p$ gives
$$
\frac{p_r}{1+20 p_r/\sqrt r}\le\sqrt r G_{r,N}\le\sqrt r E_{r,N}.
$$
The upper bound simply chooses the uniform edge law. The proof uses independent signs and the same state across the menu. The restricted comparison is in the fixed Pauli representation, since changing the tensor decomposition can change what counts as depth $N$.

## Stronger written obstruction

**The following extension is a mathematical argument outside the kernel certificate.** It pushes the sufficient condition to $\log_2 N=o(\sqrt r)$. It has two changes. Both use the actual block state. [Operator checks](ladder.py) cover 982,016 basis commutators and 2,880 numerical tangent tests [with receipt](ladder.txt). Those finite tests do not establish the asymptotic theorem.

1. Take $0<t<1$, $\eta=t/\sqrt L$. Discard groups above $L$ and quiet incidences of sites with at most $2L$ quiet stars. The scaled discarded charge is now at most $\sqrt{48(K/(rL)+L/r)}$. On one retained quiet group of size $a$, for every retained site $i$ choose a quiet star through $i$ missing **all** the other retained sites in that group. This is possible because at most $2(a-1)$ stars are forbidden. Let $R_i$ be the selected partial parity with sign chosen for nonnegative expectation. The $R_i$ commute with each other, anticommute with $Z_i$ and commute with the other retained $Z_j$. Put $Q_i=(I-R_i)/2$. Then $\|Q_i u\|^2=(1-|\langle R_i\rangle|)/2\le\eta^2$. For any signs let $A=\sum_i \sigma_i Z_i Q_i$. Cross-site commutators vanish. On the diagonal $[Z_iQ_i,Q_i Z_i]=R_i$. Consequently $A+A^*=\sum_i\sigma_i Z_i$, $\|Au\|\le a\eta$ and $\|A^*u\|^2\le\|Au\|^2+a$. The signed sum applied to $u$ has norm at most $\sqrt a+2a\eta\le(1+2t)\sqrt a$. Use the earlier quiet-group calculation with $(1+2t)^2$ replacing $1+t$ and $\eta^2\le t^2$.

2. For high-defect groups $H$ of size at most $L$ in a star, write $\beta_l=\langle X_{S_l}\rangle$, $v_l=\mathrm i(X_{S_l}-\beta_l I)u$, and
$$
w_y=\sum_{l\in H}\big(\prod_{h\ne l}\beta_h\big)v_l,
\qquad T_y=\|w_y\|^2=\sum_{l\in H}d_l p_l^2.
$$
The equality follows by factorization across disjoint blocks, which makes centered vectors orthogonal. For $i$ in one selected group only its own term has a nonzero real pairing with $Z_i u$ and its absolute pairing equals the original $c_{iy}$. For all other $i$ the pairing vanishes because every parity in the sum commutes with $Z_i$. Use the real Gram matrix of the left vectors and $w_y/\sqrt{T_y}$, adjoining an orthogonal unit vector at zero. This satisfies precisely the unit, positivity, entry and cross-support hypotheses of Cube.matrixEnergy in [Energy.lean](../Energy.lean). Thus $\sum_{y,i\text{ selected}} c_{iy}^2/T_y\le24m$ with zero terms omitted. Put $D=\sum_l d_l$. Then $T_y\le D\exp(1-D)$ and the selected count $a_y\le LD/\eta^2$. Hence $a_yT_y\le4L/\eta^2$, since $D^2\exp(1-D)\le4/e$. Cauchy bounds the high-defect scaled charge by $\sqrt{96L/(r\eta^2)}$.

Combining, the scaled upper bound is
$$
\frac\alpha2+\frac{(1+2t)^2 e^{t^2-1}}{2\alpha}
+\sqrt{48(K/(rL)+L/r)}+\sqrt{96}\,L/(t\sqrt r).
$$
For $k=o(\sqrt r)$ set $K=1+2kr$ and $L=\lceil\sqrt{(k+1)\sqrt r}\rceil$. Then $K/(rL)\to0$ and $L/\sqrt r\to0$. First take the dimension limit at fixed $t$ and then send $t$ down to zero. The first term pair tends to $\alpha$. The product-law lower bound is unchanged. This gives a written necessary depth $N\ge2^{\Omega(\sqrt r)}$ on any subsequence with a fixed positive excess. In particular it leaves room for a global advantage.

## A counterexample to dropping the product identity

Let $r$ be odd. The binary adjacency matrix $A$ is symmetric and $A^2=I$ over the binary field, because two distinct flips cancel in both orders and the $r$ equal-flip terms give one diagonal. Apply a sitewise Hadamard to the product witness, followed by the basis permutation $z\mapsto Az$. Pullback interchanges $Z_i$ with $X_{H_i}$ and $X_{H_y}$ with $Z_y$. Consequently every edge has exactly the earlier payoff $p_r/\sqrt r$.

Yet every nonempty partial parity $X_S$ has expectation zero. Its pullback is $Z_{A1_S}$ with nonempty support and all initial one-site Z means vanish. Two distinct sites in a star have Gram entry $(\sqrt{1-1/r})^{2r-4}$ because their stars overlap twice. This tends to $e^{-1}$. The product witness has zero Gram entry for these pairs. Whenever a star meets two blocks the right side of the would-be factorization vanishes on every edge there. The actual scaled signal persists. For this state, any genuine block partition must therefore keep every star intact. The two-step cube connects each parity class, so a block has size at least $2^{r-1}$. Even exponential depth can just tie the benchmark.

[Dual replay](dual.py) checks all nonempty star subsets and incident edges at odd dimensions through nine using operator labels, plus explicit amplitudes at dimensions one and three. [Results](dual.txt) use floating point for expectations. The all-odd proof above is written. The dual construction does not imply that an arbitrary optimizing state can be made shallow on one side.

## Verification boundary

The authoritative proofs are [AllBlocks.lean](AllBlocks.lean), [Law.lean](Law.lean) and [Probe.lean](Probe.lean) in that order. Earlier working fragments are isolated under drafts and excluded from the search path. The first file imports Obelisk and the previous Leading object. The second adapts the earlier product witness and seed coverage so their depth is explicit. The third checks the one-block specialization and signed transfer. [Check script](check.sh) uses the read-only 4.36.0 cache and local outputs. Run from this folder.

~~~sh
bash finish.sh > lean.txt
bash replay.sh > replay.txt
export TMPDIR="$PWD" PYTHONDONTWRITEBYTECODE=1
python3 cases.py > cases.txt
python3 dual.py > dual.txt
python3 -Werror ladder.py > ladder.txt
python3 diagram.py
sips -s format png overview.svg --out overview.png
node test.js > visual.txt
~~~

The ladder test uses NumPy. The illustrated curves are evaluations of finite estimates and the interactive checks use a mock DOM. The exact recovery and quantum tests are [here](cases.txt) with [input and output pairs](testcases). Local probability checks use floating point. Native rational outputs are checked by fractions, with repeated native SHA receipts. The controls [query](canon.txt) and [replay](replay.txt) include the real Walsh rival, cube and matching ranks, marked menus, the shared-port failure, the entropy and cut checks, earlier integer witnesses, and the finite dimer control. The Walsh rival changes the cross signs. The shared-port issue is avoided using one actual common state. The collision targets below were explicitly computed before running the recovery engines.

## 1. What the record forced

The full star incidence pattern and the chosen block cap force the product coefficient for both games throughout the stated Lean range. Large blocks can repeat every incidence, yet most quiet sites admit a second star separating them from a proposed partner. The two-copy amplitude test, two-step count, separation inequality and decay of the exceptional contribution are all parts of the kernel proof.

## 2. What it did NOT force

The record of dimension, number of blocks and common block size does not determine whether every incidence has a same-block partner. At $r=2^t$ for $t\ge2$, split into subcubes by freeing the first $t$ bits. Every star then has one group of size $t$ and $r-t$ singletons. For a second partition index directions by binary $t$-vectors and let $H(x)$ be the XOR of indices on the support. Label $x$ by $x+e_{H(x)}$. The label has syndrome zero and each zero-syndrome center has its $r$ neighbors as a block. At syndrome zero all directions share a group. At nonzero syndrome $h$, direction $a$ shares a group with $a+h$ since both yield the same center after two flips. Thus every incidence has a partner. Exhaustive counts at $r=4,8,16$ agree. The cap and a large repeat fraction alone certify no payoff advantage. The dual example further separates edge evidence from partial parity bias.

## 3. Exact minimum repair

For the two partition families at fixed dimension with target “every incidence has a partner”, the coarse records coincide and the targets differ. One bit suffices. At the zero star test whether direction $r-1$ has a partner, and return that bit. Zero bits fail by the constant-on-fibres criterion. Lean checks the abstract two-row collision and decoder, and both engines check the actual supplied rows. The family calculation is written. This is a minimum for that target on those rows only. It is not the entanglement depth of a winning unrestricted state.

## 4. Next foundational reduction

Write $G_r=G_{r,2^r}$. For any depth sequence in the Lean range, the kernel reduces convergence of the scaled signed unrestricted value to $c$ to convergence of
$$\sqrt r\,(G_r-G_{r,N})\longrightarrow c-e^{-1/2}.$$
For $N=2^r$ the constant coloring admits every pure state. There is no restriction left. The current unrestricted interval remains $[e^{-1/2},\sqrt3]$ for subsequential limits by the [previous comparison](../README.md). A positive excess requires control of much larger connected blocks. One concrete test is to bound the signed star sum after choosing between primal and dual parity coordinates on the odd cubes. A proof must control states that are deep in both descriptions and must address even dimensions, where binary adjacency is singular. A criterion based on small primal partial parities alone is ruled out by the dual witness. Neither unrestricted convergence nor a strictly positive limiting excess is established here.
