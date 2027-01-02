# What one forbidden ray forces at twelve contacts

**Three results in the stationary hidden-qubit model.** An 82-node tree escapes a version of the [twelve-call test](../twelve-boundary/README.md) that keeps **all** measurement equations simultaneously and checks parallel translation at equality. A further necessary condition eliminates 14 of its 15 leaves. At the remaining leaf, report 1948, two exact matrix identities and a nonzero terminal stabilizer assignment satisfy the new condition. This isolates a causal realization question that terminal identities alone cannot answer. The unrestricted bounds remain **12–38**.

![Escape tree and two signed word identities](orbits.png)

[Tree](tree.txt) · [Orbit verifier](orbit.py) · [Identity](Orbit.lean) · [Replay](replay.txt) · [Pins and reproduction](HANDOFF.md) · [Ledger](LEDGER.md)

## 1. One tree with persistent equations

Use the paired simulation of [phase-deadline](../phase-deadline/README.md), the signed evaluation classes of [phase-lift](../phase-lift/PROOF.md), and the [equality rule](../haar-gap/README.md#4-extension-at-exactly-half). Define an explicit relaxation. Keep A, the sampled affine posterior, and B, the set allowed by every split equation so far. The actual enlarged live set can be smaller than B. Initially, just after the first forced zero, $A=\{0\}$ and $B=\{0,1\}$. One failed opening suffices to defeat the adversary.

* A forced step selects one raw report, appends zero to A and permits both new bits in B.
* An open step requires both report children and appends both bits in A and B.
* At a raw split one affine equation on the old phase prefix partitions A into equal halves. For each report, intersect both A and B with that outcome equation, then append both phase bits. A free split does the same intersection without a raw step.

A class is good if it is class zero or contains a point outside B. At a terminal the surviving points of A must be at least half uncertified to escape. At exactly half, let H be those uncertified points and start with translation group $S=\{0\}$. Every point of $H+S$ must be uncertified. Adjoin to S all differences between these points and their signed class mates, closing under linear span until stable. This follows from the equality rule. If successful the leaf escapes.

[tree.txt](tree.txt) is preorder after the first contact. A force has its report argument. An open has two children in order 0,1. A raw split gives a signed index mask and a twelve-bit ambient mask e, with suffix bits zero. For a positive index mask the odd-index-parity half goes to report zero, for a negative mask the even half goes there. This fixes the affine constant. The checker verifies the split on every sorted member of A and intersects **all of B** using e. An end lists H.

The resulting tree has 53 forces, three ordinary openings, eleven raw splits and fifteen leaves. There are no free splits and at most four posterior points anywhere. Every leaf has exactly four points with two uncertified, and every translation closure succeeds. This uses a single consistent choice of moves throughout the tree. The artificial controller in the earlier 307-node proof could use different moves for different tests of one state.

## 2. A second use of the arithmetic kernel

**Ray theorem.** At any saturated leaf of an exact controller there is one binary subspace S such that for every $x\in H$ the set $x+S$ is the support of a Gaussian-unit word identity **in the phase coordinates themselves**. This S must contain the entire translation closure above. It can be larger. Every such coset indicator belongs to the binary kernel for the report.

To prove it, let $V_t$ be the unnormalized visible ket just after the last contact in the artificial simulation allowing every phase bit. The nonzero kets have the same norm and an identical unsigned stabilizer tableau with affine signs. Their live domain is affine and contained in B. The directions in that domain preserving every generator sign form a linear subspace S. Two live kets are parallel precisely when their difference lies in S. All other pairs are orthogonal.

On A the paired bound on average cat probability is one half. The certified half must succeed exactly. Each $V_x$ for $x\in H$ must therefore miss with certainty. Include all remaining free processing in an isometry J with refined outcome flags. The unit vector $JV_x/\|V_x\|$ lies entirely in the forbidden subspace. Contract the physical amplitude with this fixed vector. Exactness makes that matrix polynomial vanish identically. Because J is an isometry, the corresponding phase evaluations, up to common scale, are

$$v_t=\langle V_x,V_t\rangle/\|V_x\|^2.$$

Their support is exactly $x+S$. Nonzero values are fourth roots of unity. Indeed the coherent phase-index ket $\sum_t |t\rangle V_t$ is a stabilizer ket up to scale by controlled Pauli insertion on the fixed record, or equivalently by Walsh transforming the coherent history records. Project onto the stabilizer ray of $V_x$. Ratios on a stabilizer support are Gaussian units.

Here is the arithmetic step. In the original identity with coefficients b, substitute

$$M_{r,h}=X_{r,0}+(-1)^h X_{r,1}.$$

The matrices X are formal and independent. Expansion gives a new word polynomial on **the same report**, with coefficients $L_t(b)$, the phase evaluations. Thus v itself gives a matrix identity. Reduce the normalized coefficients modulo $1+i$. Their binary support, without any sign choice left, must lie in the very same necessary binary kernel that was computed for the original histories. This argument uses a change of variables before reduction. Applying a binary Walsh matrix directly would lose the information.

### A finite exclusion algorithm

Row-reduce by the private unit coordinates of the binary kernel basis. For each other coordinate j there is an even-parity check consisting of j and those private coordinates whose rows contain j. Remove points outside B from the checks. All possible indicators already vanish there.

Starting at the forced translation span, search over enlargements of S. At each node repeat the class closure and reject whenever $H+S$ meets a certified class. For every $x\in H$ test all checks on $x+S$. If a check has odd intersection, any valid enlargement must add some not-yet-present y from the check. Branch on adjoining $x+y$ for each candidate y outside certified classes. Every child strictly increases the dimension. This exhausts all possible larger groups, including those identifying two points of H with the same ray. An accepted group passes only a necessary test.

[orbit.py](orbit.py) computes the private checks directly on the binary row bases from [the preceding generator](../twelve-boundary/kernel.cpp). Fourteen leaves admit no S. For example report 1951 has no class translation forced initially, yet one restricted parity check already precludes the needed support. The largest search here takes 19 calls including the initial span. In general there are $2^{O(N^2)}$ subspaces, with exponential linear-algebra tables. No efficient general synthesis is implied.

## 3. Why report 1948 survives

The sampled set is $\{1024,1026,1552,1554\}$ with $H=\{1552,1554\}$. Take $S=\langle20,520,1280\rangle$. Give $s=20u\oplus520v\oplus1280w$ the character $\chi(s)=(-1)^{u+v+w}$. For both $x\in H$ the eight terms with coefficients $\chi(s)$ vanish as a **formal** qubit matrix polynomial.

Write A,B,C,D in this paragraph for the four phase matrices $X_{00},X_{01},X_{10},X_{11}$. Set

$$P=D^2C-CD^2=\operatorname{tr}(D)[D,C],\qquad
Q=DC^2-C^2D=\operatorname{tr}(C)[D,C].$$

By Cayley–Hamilton these formulas hold over any commutative base ring. Thus $PZQ=QZP$ for **every** intervening matrix Z. [Orbit.lean](Orbit.lean) proves the factors and the identity. Writing the letters high bit first gives one order of the factors. The reverse order follows by transposing the four variables. For $x=1552,1554$ the signed sum in written high-bit order is

$$A\big(P(CAA)Q-Q(CAA)P\big)W,\qquad W=AA,BA\text{ respectively}.$$

[identity.py](identity.py) checks all sixteen words against their actual indices. Flipping the first coefficient breaks cancellation on the tuple below. The native control also detects a missing character bit.

### A terminal stabilizer assignment

For $i,j\in\{0,1\}$ set

$$V_{1024\oplus528i\oplus2j\oplus s}
=\chi(s)G_i\otimes |jj\rangle,\quad
G_i=(|0000\rangle+(-1)^i|1111\rangle)/\sqrt 2.$$

Use zero elsewhere. These 32 indices lie in B and form an affine set. The phase-index state is a stabilizer state up to scale, since the labels are an injective affine encoding and the signs are a linear character times the bilinear cat sign. On the four sampled points the mixture is paired, as averaging the cat sign gives the two sharp occupation strings and j is independent. The same holds on every translate within this domain. Use the identity as final decoder. Each forbidden component vanishes by the two word identities. The inverse Walsh coefficients occupy 512 histories given by dot product one with each of the three generators of S.

This is nonvacuous even on physical unitary substitutions. Take the four original matrices in order to be $I,I,\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right),\operatorname{diag}(1,i)$. In written high-bit order, using sums and differences without the factors of one half, the good 1024 sum is $1024\left(\begin{smallmatrix}-1&-1\\1&i\end{smallmatrix}\right)$. For the opposite order use the transposed tuple. The normalized substitution divides the sum by $2^{12}$. A further common scaling can make the branch contractive uniformly, since each normalized phase matrix is a contraction and the sum has 32 terms.

This constructs terminal coefficients only. There is no claim of a legal causal circuit producing them. The other fourteen leaves of this particular tree already forbid an exact implementation. A different twelve-call tree could use different reports, split equations and terminal subspaces.
