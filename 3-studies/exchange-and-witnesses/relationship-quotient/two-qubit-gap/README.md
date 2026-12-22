# Two qubits of noncentral advantage

For the doubled calibrated contract, **4,096 dimensions suffice without centrality, and 16,384 are necessary and sufficient with centrality**. The lower bound covers mixtures whose individual blocks use different commutation laws and fail on different copies. For every positive integer k the construction gives at least k qubits of advantage.

There is an important change of question in passing to binary linear constraint systems (LCS). The original positive product rows alone have the one-dimensional identity solution. A separate **signed extension** below has exact LCS optima of 4,096 for general unitaries and 16,384 for qubit Paulis. This is a construction of a second system with extra rows, without any equivalence assumption.

| Input | General minimum | Restricted minimum | Ratio |
|---|---:|---:|---:|
| Original five cells, calibrated | 64 | central 128 | 2 |
| [Ten cells, calibrated](calibrated-2.txt.gz) | 2,048 to 4,096 | central 16,384 | at least 4 |
| Either positive row list alone, ordinary LCS | 1 | Pauli 1 on zero qubits | 1 |
| [Signed extension, one copy](signed-1.txt.gz) | 64 | Pauli 128 | 2 |
| [Signed extension, two copies](signed-2.txt.gz) | 4,096 | Pauli 16,384 | 4 |

Identity also works on one qubit if one excludes the trivial tensor product. The calibrated upper bound 4,096 is a construction. I do not establish its optimality. The two-sided interval is for integer local dimension without a power-of-two restriction.

[Verification code](verify.py) · [Saved output](verify.txt) · [Spin geometry and block weights](index.html) · [Seed certificate](seed.json) · [Signed additions](signed.json) · [Row generator](instances.py) · [File hashes](instances.txt)

## The Calibrated Power Theorem

For every $k\ge1$ the explicit contract $C_k$ on $5k$ cells obeys

$$
  2\cdot32^k\ \le\ \beta(C_k)\ \le\ 64^k,\qquad
  \beta_{\rm central}(C_k)=128^k,\qquad
  \frac{\beta_{\rm central}(C_k)}{\beta(C_k)}\ge2^k .
$$

In particular the central cost is exactly multiplicative on this family. There is no assumption that a competing device factors by copy.

### What is measured

One copy has address space $V=\mathbb F_2^{10}$ with alternating form $B(x,y)=\sum_{j=0}^{4}(x_{2j}y_{2j+1}+x_{2j+1}y_{2j})$. At k copies use the orthogonal sum $B_k$ on $V^k$. A label is a base-1024 integer, least significant copy first. There are $1024^k$ labels including identity. The stations have fixed binary detectors $A_x,C_y$ with $A_0=C_0=I$. A source may choose a state $\rho_d$ for each offset d before questions arrive. For every x,y,d require

$$
 \operatorname{Tr}(\rho_d(A_x\otimes C_y))=\delta_{xy}(-1)^{B_k(x,d)}.
$$

At zero offset only, each selected triple $(x,y,z)$ also permits a joint two-sign answer on the left. Either sign or their product must perfectly match the unchanged corresponding detector on the right. The cost is the least common upper bound on local dimensions, including shared resources. Central means that pairwise multiplicative commutators are central in the detector algebra on the used space. Even centrality only on the zero support suffices for our lower bound.

### Input rows

Use [the original five-cell input](../saturated/GAP.md) with its [local data copy](seed.json). The actual seed rows are the union of the three lists scalar, mixed and frames. Everything else is certificate data. The byte hash is checked. Include each seed row on every pure copy. For each address w with at least two nonzero digits, split off its highest nonzero digit as v, keeping the place value, and put $u=w-v$. Include the triple $(u,v,w)$. These disjoint digits are B-orthogonal and $w=u\oplus v$. In particular every pair of labels on distinct pure copies commutes at zero. Recursion expresses every composite label as its pure products.

The row count is $1084k+1024^k-1-1023k$. At k=2 this gives 2,168 pure rows plus 1,046,529 cross rows, or **1,048,697** in total. The positive rows alone are only the product part of the calibrated experiment.

### Exact witnesses and every offset

On one copy let f be the invertible linear map given by the ten columns in seed.json. Set $K(x,y)=B(fx,fy)$. Use Hermitian words $P$ on five qubits in digit order $I,X,Z,Y$. For each nonzero direction vector u in the file, set

$$
 N(u)=\frac{u_1 X+u_2 Y+u_3 Z}{\sqrt{u\cdot u}}.
$$

The directions use the 13 real lines of [Yu and Oh](https://arxiv.org/abs/1109.4396) completed along orthogonal pairs. Their role here is to index spin axes. For label x use its listed axis index i. Use $D_{-1}=I$ and either of these last factors for i ≥ 0.

* For the general realization, $D_i=N(u_i)$ on a qubit.
* For the central realization, $D_i=(-1)^{\mathrm{flip}_i}P(\mathrm{aux}_i)$ on two qubits.

Then $A_x=(-1)^{\mathrm{minus}_x}P(fx)\otimes D_i$. Bob uses transposes. These are Hermitian involutions. Scalar rows have three trivial last factors. Mixed rows have two equal nontrivial factors and a trivial third. On a frame the three unit vectors are mutually perpendicular, so the first two spins multiply to the third times $i$ or $-i$ according to the determinant. Checking the squared determinant against the three squared norms and taking its sign suffices over integers. The checker combines those phases with exact Pauli phases in every row, giving $A_x A_y=A_z$ for both realizations. Hermiticity gives commutation, hence a joint test. Axes $(0,0,1)$ and $(0,1,-1)$ are neither perpendicular nor parallel. Their spin commutator is unequal to its inverse and conjugation by an endpoint inverts it. A first-factor scalar sign cannot change that fact. The spin realization really is noncentral.

Use the maximally entangled state shifted on Alice by $U_d=P(t_d)\otimes I$, where $B(fx,t_d)=B(x,d)$. The inverse dual map exists by invertibility. Normalized trace and the transpose identity give

$$
 D^{-1}\operatorname{Tr}(U_d^* A_x U_d A_y)
 =(-1)^{B(x,d)}D^{-1}\operatorname{Tr}(A_xA_y)
 =(-1)^{B(x,d)}\delta_{xy}.
$$

Here D is 64 or 128. For unequal labels the first-factor Pauli product is traceless. At equal labels both factors square to identity. The verifier checks all 1,048,576 pairs and all 1,048,576 character signs on one copy. Tensoring the displayed equality gives every moment at every k, including the full ten-cell table. Tensoring also gives the selected cross products exactly. No floating-point comparison or sampling is used.

### Why the lower bound applies to arbitrary competitors

At a perfect diagonal test the Cauchy–Schwarz bound is attained on every pure component. Thus $(A_x\otimes I)\psi=(-1)^{B_k(x,d)}(I\otimes C_x)\psi$. The marginal supports are invariant and the contractions square to identity there. On the zero support, transfer identifies both joint marginals and the parity observable with the corresponding single detectors. A joint effect under a projection is supported on it. Consequently the joint effects are products of commuting projections and the triple product identities hold on this support. At zero the single tests give $\operatorname{Tr}(\rho_A A_x A_y)=\delta_{xy}$.

Split the zero-support algebra into irreducibles, including multiplicities if needed. The trace state on the algebra is a convex combination of the block states with weights $w_b$ summing to one. Off-diagonal coherences between blocks do not contribute. On a central block each exchange commutator is scalar, hence a sign by inversion under conjugation. The binary sign matrix descends to the quotient of the formal label space by the selected sums because exchanging past a product adds bits. Commuting rows give linear constraints on its alternating form. In an incidence dependency, concatenating triples and sorting the letters gives a further constraint from the parity of the swaps, since every letter occurs evenly. An exchange form of rank 2p requires dimension at least $2^p$. Take products for a symplectic basis, phase them to involutions, diagonalize the p commuting first partners and use the other p to flip the signs independently.

### The anchor test

Denote the 698 nonzero labels with axis −1 by R, and use $R_0=R\cup\{0\}$. The word “scalar” in the input refers to the auxiliary factor of the supplied witness. It does not assume that those detectors are scalar in a competing device.

Define $\ell(x)=(x,Q(x),Q(fx))$, where Q counts bit pairs 11 modulo two. The polar forms of the last two coordinates are B and K. Both vanish on scalar and mixed triples, so the lift is additive there. On R the 687 scalar rows have incidence rank 686, and the lifted labels have rank 12. Thus the scalar symbol quotient is exactly this 12-space. Among the 66 alternating entries, the row and sorting constraints have rank 65. The nonzero solution is K on the first ten coordinates, of rank ten. Pulling any block law back to this quotient gives either K or zero, even if the rest of the contract introduces additional identifications. The verifier also checks that the entire seed's native-address system has rank 45 of 45. For two copies it has rank 190 of 190. In general all off-diagonal coordinates vanish by the cross triples. In particular the native cost floor is impossible.

For clarity, the native gap used here has a short dimension proof. Write $q=32^k$, $m=q^2$ in this paragraph. Under a budget below $2q$, transfer between irreducible blocks is either zero or a scaled unitary between equal sizes a, by Schur's lemma. The offsets available to one pair lie in a coset of its implementable twist subgroup. The implementing unitaries for that subgroup have different conjugation signs under the full label set, so are trace orthogonal. The subgroup thus has size at most $a^2$. The sharper divisibility follows by choosing a maximal isotropic subgroup for the projective commutator form of the implementers. For h twist bits it has at least $\lceil h/2\rceil$ independent bits. Their commuting involutions have equal joint multiplicities since conjugating by the labels flips all characters. Hence $2^{\lceil h/2\rceil}\mid a$. A pair smaller than q covers at most $m/4$ offsets. If all pairs were small, the m orthogonal labels at every offset would require $m^2\le(m/4)(\sum a_i)(\sum b_j)<m^2$. Therefore one large pair exists, unique by the budgets. The remaining blocks have total dimension below q and cannot supply m orthogonal operators, so that pair participates at every offset. Divisibility forces size q. The m distinct conjugation characters then fill the whole matrix algebra, making products proportional to the summed labels. Their exchange form is native, alternating, and nonsingular since a radical letter would be central. Products hold on this block at zero, contradicting the native test. This is the [original native gap argument](../Contract.md). The central lower bound below does not need this paragraph.

### The Peeters alternating-fit rank check

For each axis i the mixed triples $(x,y,z)$ with scalar z connect all labels of that axis, and the $\ell(z)$ on those edges span all 12 coordinates. Both facts are rank assertions in the verifier. If j maps the scalar quotient to the block symbol space, then $b_i=[x]+j(\ell(x))$ is independent of the label of axis i. Commutation with z and $K(x,z)=0$ force $b_i$ orthogonal to every scalar symbol **in both branches**.

In the zero branch all anchors therefore commute with every pure detector of the copy. They also commute with other copies, and hence with every composite word. They act as scalars on the irreducible block. This last implication is crucial for tensor powers.

In the K branch, each frame consists of three labels with pairwise K equal to one. Actual commutation there forces the b vectors to pair to one on each edge of the graph G of 25 directions and 48 edges. The convention for the fit parameter here is

$$
 \rho(G)=\min\{\operatorname{rank}_{\mathbb F_2}F:F=F^\top,\ F_{ii}=0,\ F_{ij}=1\text{ on edges}\}.
$$

Nonedges are free. This specifies the convention separately from other notions of [graph fitting](https://research.tilburguniversity.edu/files/191434/orthogon.pdf). Rank at most two would assign each incident vertex one of the three nonzero vectors of a symplectic plane, giving a proper three-coloring. Fixing the first triangle removes only color permutations. Exhaustive search finds no coloring. The two-qubit auxiliary words explicitly supply an alternating fit of rank four, so $\rho(G)=4$. Two mutually orthogonal copies have residual rank at least eight. This uses the forced zero cross pairings, not an assumption of rank additivity for disjoint graphs with free cross entries.

The scalar and residual subspaces are orthogonal. The pullback along their sum map has block diagonal form, so the combined rank is at least $10+4=14$ even if the subspaces intersect. The same argument adds ranks across different pure copies.

## The Block Weight Theorem

Let a zero-support block have dimension $d_b$ and use the K branch on s copies. Rank already forces $d_b\ge128^s$. The remaining $k-s$ copies might all have collapsed in this particular block. Consider exactly the $H=699^{k-s}$ labels obtained by using an arbitrary member of $R_0$ in each of those copies and identity elsewhere.

All these words are scalar signs on this block. Their global Gram matrix is $I_H$ by calibration. The block contributes $w_b vv^\top$, where v is a sign vector. Every other contribution is positive semidefinite. Testing on v gives $w_b H\le1$. The subset of labels used to bound one block may depend on the block.

$$
 d_b\ \ge\ 128^s\ \ge\ w_b\,128^s699^{k-s}\ \ge\ w_b\,128^k .
$$

Sum over the blocks and use $\sum_b w_b=1$. This gives $\beta_{\rm central}\ge128^k$ and the Pauli witness attains equality. For two copies the possible pairs (minimum size, maximum weight) are $(1,1/488601)$, $(128,1/699)$ and $(16384,1)$. A mixture cannot evade the bound by changing which copy carries the expensive law.

More generally, if an active copy contributes a mutually orthogonal exchange rank of at least $2p$ and a collapsed copy has h scalar labels including identity with the same product and calibration guarantees, this proof gives the reusable lower bound $\min(2^p,h)^k$. The ceiling in the question is respected since $\beta_{\rm central}=128^k\le1024^k=(32^k)^2\le\beta^2$. The last inequality also follows directly from the number of orthogonal labels. ∎


## The Positive Row Theorem

**The original contracts do not directly give a gap in ordinary binary LCS dimension.** In the verbatim product-row translation every right side is zero. Assigning every variable $+1$ solves it both classically and as dimension-one unitaries. A global change of signs only changes b by an incidence coboundary. It still has a classical assignment.

I read the three supplied TeX files for Markus Frembs, [arXiv:2609.16490](https://arxiv.org/abs/2609.16490). The claims here use the supplied text. In particular, [LCS.tex, lines 5–12](/Users/will/.gemini/antigravity/brain/a65eb859-5c74-404d-b267-f29538b8ef87/scratch/arxiv_2609_16490/LCS.tex#L5) gives these three conditions verbatim.

~~~tex
    X^n_i&=\one\; ,\\
    X_iX_jX^{-1}_iX^{-1}_j&=\one\qquad\text{whenever $A_{ri}\neq 0\neq A_{rj}$ for some $r\in[M]$}\; ,\\
    \prod_iX_i^{A_{ri}}&=\zeta^{b_r}_n\one\qquad\forall r\in[M]\; .
~~~

Here n denotes the **modulus**, equal to 2 throughout our comparison. It is independent of our cell count. The opening of that definition requires unitaries. Each is then a Hermitian involution. Any two variables in the same row commute, and the product in row r is $(-1)^{b_r}I$. There are no offset states, no second station, no fixed detector Gram matrix, and no requirement that different variable indices represent different operators. The calibrated lower bound in the zero branch used precisely that extra Gram information.

* [main.tex, abstract and section list](/Users/will/.gemini/antigravity/brain/a65eb859-5c74-404d-b267-f29538b8ef87/scratch/arxiv_2609_16490/main.tex#L33) and [LCS.tex, lines 13–26](/Users/will/.gemini/antigravity/brain/a65eb859-5c74-404d-b267-f29538b8ef87/scratch/arxiv_2609_16490/LCS.tex#L13) address existence of **classically unsatisfiable** systems with quantum solutions. The dimension and gcd criterion is existential across systems. It gives no equality between Pauli and arbitrary unitary minima for one fixed system.
* [App-PauliComparison.tex, lines 17–66](/Users/will/.gemini/antigravity/brain/a65eb859-5c74-404d-b267-f29538b8ef87/scratch/arxiv_2609_16490/App-PauliComparison.tex#L17) describes Hermitian Pauli lifts, incidence phases, changes by coboundaries and the pullback of the multiplication cocycle. Its cocycle symbol is unrelated to our dimension function. Our Pauli assignments are signed Hermitian qubit Weyl words, with binary coordinates interleaved instead of split. This is a restriction on solutions in the equation above. We impose no separate injectivity convention on the map from variables to Pauli words.
* The [projector reduction and magic-square discussion, lines 136–179](/Users/will/.gemini/antigravity/brain/a65eb859-5c74-404d-b267-f29538b8ef87/scratch/arxiv_2609_16490/App-PauliComparison.tex#L136) uses orthogonal resolutions of identity for the projector construction. Our perpendicular directions in real three-space specify qubit spins that **anticommute** within a frame. Only after multiplication by the native Pauli factors do the composite operators in that row commute. The three axes do not define an orthogonal resolution on a qubit. We use the signed square as a direct LCS gadget below, without projector refinement.

## The Signed Extension Theorem

A separate binary LCS $L_k$, obtained by adding constraints to the positive rows, satisfies

$$
 d_{\rm unitary}(L_k)=64^k,\qquad
 d_{\rm Pauli}(L_k)=d_{\rm central}(L_k)=128^k .
$$

Here the minima are in the ordinary LCS model above. In particular this extension gives a genuine quantitative gap under exactly the operator conditions in Frembs. The construction adds constraints tailored to the supplied witnesses. Its 64- and 128-dimensional solutions extend the two supplied seed assignments. No claim is made that all calibrated strategies extend, or that all solutions of the extension satisfy calibration.

### Enforcing signs by ordinary binary rows

Keep every positive row of $C_k$. In each pure copy choose the twelve original variables with local addresses

    1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 362, 134.

The first ten are scalar labels forming a binary address basis. The last two are the first two labels of a frame. In both explicit assignments every pair of these twelve has a scalar exchange sign. Its bit is K on every pair except the last pair, where the perpendicular spin factors (or their two-qubit replacements) contribute one additional bit. The resulting alternating matrix J has rank twelve. The first ten give rank ten and removing their paired components from the last two leaves a symplectic plane. The rank and the witness signs are checked directly.

For each of the 38 commuting pairs a,d, add a positive triple $(a,d,e)$ with fresh e. For each of the 28 anticommuting pairs a,d choose original scalar anchors b,c whose base words anticommute with one another and commute with a,d. The [explicit wiring](signed.json) supplies the choices. Add the three rows and three columns of

    a    b    e
    c    d    f
    g    h    j

with e,f,g,h,j fresh and with a negative right side only in column three. All six rows are ordinary LCS constraints. In any solution $e=ab$, $f=cd$, $g=ac$, $h=bd$, $j=gh=-ef$. Hence $acbd=-abcd$, so $cb=-bc$. Since $ef=fe$, also $ad=-da$ using the other four commutations. For the converse, these two anticommutations and the four commutations allow all five fresh values to be defined by the products just given. The verifier multiplies the four-generator words with their exact reordering signs, checking involutions, all within-row commutations and all six phases. The square itself is inconsistent classically because each variable occurs twice and precisely one of the six right sides is odd.

### Lower bounds and attainment

In any unitary solution the selected twelve in each copy have forced exchange matrix J. All cross-copy pairs of these original variables commute by the old cross rows. Their total exchange rank is $12k$, forcing at least $2^{6k}$ dimensions by the paired-generator argument. This uses no assumption about any other commutator. The spin solution attains it using the indicated products on the new variables.

In a Pauli solution, or on any irreducible block of a central solution, the scalar-label restriction cannot vanish on **any** copy. The first ten selected variables already have forced K of rank ten. The same mixed-line and frame argument therefore forces rank at least fourteen in each copy on the original variables. These ranks add across the commuting copies. Thus dimension at least $2^{7k}$ is necessary. The central witness and its extensions are signed Hermitian Pauli words because every fresh product defining a variable multiplies commuting Pauli words. This proves equality. The added rows do the work of excluding collapsed branches here. No Gram argument has been imported into the LCS proof. ∎

## Reproduction and format

Run from this directory with Python 3.9 or later. No packages, compilation, network, TeX installation or floating-point solver are needed.

~~~sh
python3 -B verify.py > verify.txt
~~~

Assertions are mandatory. The verifier rejects optimized mode. It checks exact binary linear algebra, phase arithmetic, both witnesses, calibration by factorization, the individual block inequalities, all signed squares and the complete expanded files. The finite checks support the written proofs for arbitrary dimensions, block mixtures and all k. The proofs are mathematical arguments with executable finite checks. No Lean formalization or literature priority claim is implied.

Each gzip file has one line per equation in the form `a b c rhs`. Variable IDs are positive integers. Only three entries of the row are nonzero, each with coefficient one. In the calibrated files add the singles, identity, offset and joint tests specified above. In the signed files the rows alone are the entire LCS. Identity is implicit. The extra IDs are consecutive starting at $1024^k$, with 178 per copy.

| File | Variables excluding implicit identity | Rows |
|---|---:|---:|
| [calibrated-1.txt.gz](calibrated-1.txt.gz) | 1,023 | 1,084 |
| [calibrated-2.txt.gz](calibrated-2.txt.gz) | 1,048,575 | 1,048,697 |
| [signed-1.txt.gz](signed-1.txt.gz) | 1,201 | 1,290 |
| [signed-2.txt.gz](signed-2.txt.gz) | 1,048,931 | 1,049,109 |

[instances.py](instances.py) defines a streaming row generator for every k and writes k = 1 or 2 by command line. Use `python3 -B instances.py 1` and `python3 -B instances.py 2` to regenerate. [instances.txt](instances.txt) records hashes of the decompressed rows. [signed.json](signed.json) stores the added one-copy equations, the twelve indices, their exchange rows, and the wiring used to assign fresh variables. The verifier rebuilds these choices in lexicographic order and compares them to the file.

The optional viewer uses vector graphics and supports 8K SVG export. [The logic test](test-view.cjs) checks all 16 frames and 65 choices of copy count and block type. [Saved output](view.txt) covers the JavaScript logic only. No browser rendering check was performed.

### Exact source snapshot

The three local TeX files were read directly. The external version is linked for reference. Source SHA-256 values follow in the order main.tex, LCS.tex, App-PauliComparison.tex.

~~~
da2362d88ccb1c5de24c5f6ed8007a1454675ea8ce1b7394d8e330f9fcf43a76
53998aee71217871cf6044867aff1f476f07ae518991b195ae2facf324ee281e
cf389d96ded9b22f25a921be3a1f1cf275f8269b096d294d2f29c23f8a2c0a48
~~~

