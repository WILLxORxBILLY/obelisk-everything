# 83 · Adaptive joint extensions with a uniform $n^{-41/35}$ budget

[72 · compact sign](../../consistency/charge/README.md) · [76 · previous rate](../../realization/kernel/README.md) · [31 · ordered flags](../../descent/flags/README.md) · [63 · determinant floor](../../bridge/adj/README.md) · [75 · finite obstruction](../../realization/order/README.md)

**Theorem.** The unrestricted compact minimum at $\kappa=7/172$ and the minimum on at most n atoms satisfy
$$0\le\delta_n-\delta=O(n^{-41/35}).$$
This strictly improves the exponent $7/6$. It holds on the full domain of arbitrary spectra and orientations. The constants here are large. In the [explicit ledger](budgets.csv), the first listed budget beating the previous allocation has $h=2^{112}$. The useful finite test at smaller sizes is the adaptive variance estimate below, used in addition to the earlier bounds.

Use exactly [72](../../consistency/charge/README.md). The compact matrices z have Frobenius norm two, $\tau z=\operatorname{tr}z/4\ge0$ and at most two eigenvalues of each strict sign. For moduli $r_i$ of the four roots of zw counted with multiplicity, put
$$K(z,w)=C(z,w)-.94(\tau z)^2(\tau w)^2,\qquad C=.215\sum r_i^2-.045(\sum r_i)^2.$$
Integrate against two independent samples, using the same Borel probability in both slots, for the excess I. Write K also for the bilinear extension to measures, $D(q,r)=(I(q)+I(r))/2-K(q,r)$.

For integer $h\ge16$ define
$$
 B=1818\cdot10^{120}h^{54},\quad M=9000h^{70},\quad U=180\cdot10^{60}h^{70},\quad J=\binom{21}{5}-\binom{19}{3}=19380.
$$
At $n\ge B+M+JU+m$, integer $m>0$, a finite joint relaxation with infimum b satisfies
$$
 \boxed{\delta_n-6000J/(mh^{12})\le b\le\delta\le\delta_n .} \tag{1}
$$
Let h grow proportionally to $n^{1/70}$ with $m\ge n/2$ to get the stated exponent. For instance take the largest integer h with $B+M+JU\le n/2$. By 72 a physical saving of $\eta$ in normalized units requires a strict finite violation at every such n with error below $7\eta/752$. A sign conclusion at a finite stopping order does not follow from (1).

## 1. The reduced negative witnesses have a fixed spectral break

If $\delta<0$ take finite negative witnesses approaching it by weak density and continuity. Minimize over their weights and then minimize support cardinality among minimizing weights. The usual mass variation gives constant potential $c<0$ on each retained list and strict positivity of K on its nonzero zero-sum vectors. This uses both signs of a sufficiently small variation and, in a flat direction, sliding until a weight vanishes. If $\delta=0$, the upper bound follows from W and we use W for the relaxation embedding. No positive δ is possible.

In a negative list every $t=\tau z$ is positive since C is nonnegative. Set $A=E t^2$, change masses to $t^2/A$ times their old values, and use shapes $X=z/t$. The new mean shape price is $.94+c/A^2$ and the row at X is $.94+c/(At^2)<.94$. By 63, $G=E_{\rm shape}\sqrt{\det X}>.043$. The AM–GM bound on C gives $.14G\sqrt{\det X}<.94$, hence
$$\sqrt{\det z}<157t^2.$$
The four absolute eigenvalues cannot lie in an interval of width $1/20$. They would all be at least $19/20$ by the norm, with two signs each and $t\le1/40$, contradicting that inequality. Thus in decreasing absolute order some adjacent break j has absolute gap $>1/60$. Choose one such j per atom.

Write $\epsilon=h^{-6}$, $d=h^{-2}$. A regular atom has relative opposite-sign gap $\Delta\ge\epsilon$ as defined in 31. We first keep all regular atoms individually, at cost at most B.

## 2. A two-scale flag bound, including singular spectra

Fix the padded sign word and the selected break j. Split the four positions at j. Use the Haar flag event of 31 but at each sequential column require each remaining complex coordinate to have modulus below $\alpha\epsilon$ for a position in the same block, $\alpha\sqrt\epsilon$ otherwise, with $\alpha=10^{-10}$. These are the coordinates after the preceding shortest rotations. Conditional squared moduli on the remaining positions have constant density $(k-1)!$ on the simplex in remaining complex dimension k. All the boxes lie inside it. There are $j(4-j)\ge3$ cross pairs, hence event probability at least $\alpha^{12}h^{-54}$.

Here and below matrix norms without a subscript are operator norms. When two events intersect we can rephase the eigenbases so their relative unitary U is a product of at most six such rotations or inverses. With remaining coordinate vector v the rotation has blocks $c,-v^*,v,I-vv^*/(1+c)$ where $c=\sqrt{1-\|v\|^2}$. Thus each differs from identity by at most $4\alpha\sqrt\epsilon$, with either diagonal block error at most $3\alpha\epsilon$ (using $\|v\|^2\le3\alpha^2\epsilon$). Telescoping and expanding terms of order at least two give
$$\|U-I\|\le24\alpha\sqrt\epsilon,\qquad \|(U-I)_{bb}\|\le20\alpha\epsilon$$
for both diagonal blocks b. The higher terms sum to at most $1024\alpha^2\epsilon$.

Use the triangular correction of [31](../../descent/flags/README.md). First take nonzero magnitudes $a_i,b_i$ for the two points. L is lower unit triangular and $P=UL$ upper triangular. In column i one solves the system on the trailing principal block of U to cancel the tail. Thus $L-I$ differs from minus the strict lower part of $U-I$ by at most $2\|U-I\|^2/(1-\|U-I\|)\le2500\alpha^2\epsilon$ in Frobenius norm by the inverse bound on each column. The global and diagonal block Frobenius bounds on $L-I$ are $60\alpha\sqrt\epsilon,50\alpha\epsilon$ respectively. Multiplication gives bounds $200\alpha\sqrt\epsilon,200\alpha\epsilon$ for both corrections. The same estimates hold after scaling $P-I$ by $\operatorname{diag}(1/\sqrt{a_i})$ on the left and its inverse on the right, or $L-I$ by $\operatorname{diag}(\sqrt{b_i})$ and its inverse. Triangularity and ordering decrease entry moduli.

At a sign break k test the pencil of 31 at $t_*=\sqrt{a_k b_k a_{k+1} b_{k+1}}$. Under congruence by P then scaling by $\operatorname{diag}((b_i+t_*/a_i)^{-1/2})$, the unperturbed diagonal entries are
$$\sigma_i(a_i b_i-t_*)/(a_i b_i+t_*).$$
The perturbation has norm at most $2000\alpha\sqrt\epsilon$ and diagonal block norms at most $2000\alpha\epsilon$. Indeed expand each of the two scaled congruences as identity plus the two linear and one quadratic error terms, with outer diagonal contractions. Every diagonal magnitude is at least $\epsilon/2$ by the two relative gaps at k. One whole block has magnitudes at least $1/240$. For $k\le j$ take the lower block and for $k>j$ the upper, using $a_{j+1}/a_j,b_{j+1}/b_j\le1-1/120$. This block remains invertible with inverse norm below 250. Its Schur correction to the other block, together with that block's error, costs at most
$$ (2000\alpha+250(2000\alpha)^2)\epsilon<\epsilon/2 .$$
Hence the tested inertia is unchanged. As in 31 the changes of index exhaust the four roots, giving only positive real products. Successively smaller signed padding magnitudes at zero slots preserve the chosen strict break and the relative lower bound in the limit argument. Products then have nonnegative real spectrum.

By [76 §2](../../realization/kernel/README.md#2-partition-only-what-can-cost-something) at most 101 retained points share the event, by the positive rank 100 on real products and strict zero-sum positivity. Integrate the event count over the 18 choices of sign word and break. This proves B.

## 3. Count additional degeneracies separately

For each nonregular point choose one opposite pair with relative gap below $\epsilon$. Its magnitudes differ by at most $2\epsilon$. Call it multiple if some magnitude is below d or some **other** unordered pair of magnitudes differs by less than d, irrespective of signs. Otherwise call it isolated.

For counting spectra divide by the largest magnitude, between one and two. The first ratio is one and the chosen difference at most $\epsilon$. Divide the three free ratios into intervals of width $\epsilon$ with one included at the last endpoint. For a multiple point the additional constraint is a difference of at most d between two ratios or between one ratio and a fixed zero. Think of these two constraints as different edges with anchors 1 and 0. They form a forest and cannot connect the two anchors since $d+\epsilon<1$. There is exactly one free component. Give its first variable $h^6$ bins and traverse the edges outward, with at most 5 and $5h^4$ child bins respectively. This gives at most $6\cdot6\cdot10\cdot25 h^{10}=9000h^{10}$ spectral labels including sign word and edge choices.

Use the two remaining ordered lines at resolution $\epsilon$ as in 76. At most $h^{60}$ centers suffice. In each cell choose one member's magnitudes, equate the opposite pair and rescale to norm two. This changes that member's magnitudes by at most $4\epsilon$ in Euclidean norm. All initial magnitude lists in the cell differ by at most $4\epsilon$ since normalization to norm two on a face with pinned coordinate one is 2-Lipschitz. Moving each pair of ordered lines to its center costs at most $16\sqrt2\epsilon$ in Frobenius norm by 76. The two leftover lines may rotate freely because the reference square is scalar there. Each member is within $31\epsilon$ of a reference with the same square throughout the cell. Thus there are at most M cells and by 76 §1
$$D(z,w)\le33(31\epsilon)^2<40000\epsilon^2 .$$

For isolated points use ratio bins of width $v=10^{-4}h^{-5}$. There are at most $6\cdot6\cdot5\cdot10^{12}h^{10}$ spectral labels since one difference is at most $\epsilon\le10^4 v$. Use the full ordered flag at resolution v, selecting a maximal disjoint family of Haar events as in 76. At most $v^{-12}$ centers suffice. Each flag is taken to its center by three rotations in each direction of norm displacement at most $\sqrt2v$ per rotation. Moving the matrix costs at most $24\sqrt2v$. Two matrices in a cell can instead be moved relative to one another through **two** such comparisons. We use the resulting conservative diameter bound $80v$ including $4v$ from the spectra. This proves the count U.

## 4. A polynomial surrogate through the real-to-complex transition

**Local claim.** In each isolated cell K differs by at most $3000\epsilon^2$ from a polynomial in the two matrices' real coordinates of total degree at most eleven. The polynomial can depend on the cell. No analyticity of the individual resonant roots is required.

Fix a cell member $z_*$ and vary both matrices linearly from it, $z_\lambda=z_*+\lambda(z-z_*)$, $w_\lambda=z_*+\lambda(w-z_*)$. Allow complex $|\lambda|\le h$. Each matrix differs from $z_*$ by at most $.008d^2$. The product differs from $z_*^2$ by at most $.008(4+.008)d^2$. At the reference the eigenvalues are at least $d^2$, and apart from the chosen pair their mutual separations are at least $d^2$ by the differences of magnitudes. The chosen two squares differ by at most $8\epsilon\le d^2/32$. Draw three disks of radius $d^2/4$ about the singleton eigenvalues and one chosen squared magnitude. The normal reference resolvent bound keeps the eigenvalues of the varying product inside these disjoint disks with counts $1,1,2$ by continuity.

Write u,v for the singleton roots and p for the product of the two remaining roots. They are holomorphic on a neighborhood of the parameter disk. For example, contour integration of $\operatorname{tr}((\xi I-z_\lambda w_\lambda)^{-1})$ against $\xi,\xi^2$ on the three circles gives the power sums and hence p. Every disk is in the right half plane with half-angle at most $\arcsin(1/4)$ as seen from zero, so take the principal square root of p. Use the analytic expression
$$
 F=.215(u^2+v^2+2p)-.045(u+v+2\sqrt p)^2-.94(\tau z_\lambda)^2(\tau w_\lambda)^2 .
$$
The root moduli are below five and the absolute normalized traces below two, so $|F|\le60$. Its Taylor polynomial through degree eleven evaluated at $\lambda=1$ incurs error at most $120h^{-12}$. Its coefficients through degree eleven are polynomials of the corresponding total degrees in $z-z_*,w-z_*$ by the resolvent series and analytic composition near the reference. Take real parts. At $\lambda=1$ the singleton roots are positive real by conjugate symmetry. F gives the exact price if the pair is nonreal.

Suppose the two roots are real. We show their difference in magnitude is at most $24a\epsilon$ where a is the larger chosen magnitude of z. It is essential here to keep the factor a, because the cluster can approach zero. Work in the eigenbasis of z, P the resonant plane, Q its orthogonal complement, and use block subscripts for compressions. The cluster disks and labels can equally be defined about $z^2$: the corresponding centers move by at most $16v$ since the lists differ by at most $4v$. The normal resolvent bound places both roots within $d^2/4$ of $a^2$ and separates the Q spectrum of $z_Q^2$ by at least $3d^2/4$ from each root.

The diagonal-block traces obey
$$|\operatorname{tr} z_P|\le2\epsilon,\qquad |\operatorname{tr} w_P|\le3\epsilon.$$
Indeed each ordered eigenvector of w projects onto the opposite block of z with norm at most $2\|w-z\|/d\le .016 h^{-3}$ by its eigen-equation, since the corresponding magnitudes are separated by at least $d/2$ across blocks. The trace difference between the P compression and the sum of w's own chosen eigenvalues is at most $8(.016 h^{-3})^2$ by summing the four eigenvalues times the squared leakage. For a cluster root r the inverse of $rI-z_Qw_Q$ has norm at most $2/d^2$ by the resolvent bound and $\|z_Q(w_Q-z_Q)\|\le2\cdot80v$. In the Schur equation for r, the correction to $z_Pw_P$ costs at most
$$ a(80v)^2\cdot2\cdot 2/d^2 \le a\epsilon.$$
Removing the half-traces in $z_Pw_P$ costs at most $5a\epsilon$, using $\|w_P\|\le2a$ and the traceless part of $z_P$ of norm at most a. The product of two traceless Hermitian two-by-two matrices is normal with both eigenvalues having the same real part. This follows from their scalar squares and the polarized scalar-square identity. Each real root is therefore within $12a\epsilon$ of this same real part, by the normal resolvent bound. This proves the claimed spread including multiple roots.

For real cluster roots $r_1,r_2$ the sum of the squares of the separate moduli in the first price term differs from $2p$ by $(r_1-r_2)^2$. In the linear sum the change is $(r_1-r_2)^2/(\sqrt{r_1}+\sqrt{r_2})^2\le 24^2\epsilon^2$ since both roots are at least $3a^2/4$. Thus the absolute price change is below $2000\epsilon^2$ by $.215(24\cdot2)^2+.045\cdot40\cdot24^2<2000$. With the Taylor error this proves the claim.

## 5. Adaptive allocation by the actual conditional variance

For each isolated cell, its conditional finite law is the expectation of a random probability q on at most J of the same points, with **every realization** preserving the same real coordinate moments through degree **five**. Choose orthonormal Frobenius coordinates on the space of Hermitian matrices. On the radius-two sphere eliminate the square of the final coordinate using the fixed norm. Among all $\binom{21}{5}$ monomials of degree at most five, the $\binom{19}{3}$ divisible by that square can be removed. This leaves J constraints, including mass. Take the polytope of nonnegative weights with these moments. A vertex has at most J positive entries by linear dependence. Decompose the original weights into vertices. For any two such realizations q,r one has $2D(q,r)=K(q-r,q-r)$. Every monomial of total degree at most eleven has degree at most five in **at least one** of the two variables. Its integral against $(q-r)\otimes(q-r)$ is therefore zero. The surrogate disappears exactly and the remainder is bounded using $\|q-r\|_{\rm TV}\le2$ (full variation norm). Hence $D(q,r)\le6000\epsilon^2$. For multiple cells let q be one sampled atom. Call the allowed numbers of atoms per slot $a_i=J,1$ respectively. All regular labels keep one fixed atom.

For a nonsingleton label i of mass $p_i$, let $v_i=E D(q_i,q_i')$ for distinct slots. These quantities are nonnegative on the reduced support by zero-sum positivity. For conditional slot sampling the mean excess of the empirical mixture with $k_i$ slots per label, using their average within each label, is exactly
$$ c+\sum_i p_i^2 v_i/k_i . \tag{2} $$
The cross-label terms and distinct-slot terms match by independence. The same identity holds under partial exchangeability if c is the price read from different slots with independent label choices. In that case no product assumption on different slots is necessary for (2).

At most m additional atoms beyond one slot per label give an adaptive choice. Set $H=\sum_i p_i\sqrt{a_i v_i}$ and
$$ k_i=1+\left\lfloor m p_i\sqrt{v_i/a_i}/H\right\rfloor.$$
Use one slot if $H=0$. The cost $\sum a_i(k_i-1)$ is at most m, and the excess error at most
$$ H^2/m\ \le\ (\sqrt{40000}\,\alpha+\sqrt{6000J}\,\beta)^2/(mh^{12}), \tag{3}$$
where $\alpha,\beta$ are the total masses of the multiple and isolated labels respectively. In particular a reduced improving witness saving s on the compact scale must satisfy $\sqrt{40000}\alpha+\sqrt{6000J}\beta\ge h^6\sqrt{ms}$ if $\delta_n=0$. This is a joint quantitative restriction after weight reduction on *every* strict counterexample. At equal slot costs the exact optimal allocation successively takes the greatest $p_i^2v_i/(k_i(k_i+1))$ available per increment. This follows by sorting the decreasing marginal savings within each label. With unequal costs the finite integer minimization can be used directly. A realized empirical law at least as good as its expectation proves the upper half of the approximation result.

## 6. The finite relaxation

As in [76 §4](../../realization/kernel/README.md#4-a-lower-hierarchy-using-joint-extensions), optimize over label masses and one separately exchangeable random array. Use at most B singleton labels, M multiple labels and U isolated labels. Zero weights may be omitted. A slot here is a probability on up to $a_i$ actual compact matrices. Use $\max(4,k_i)$ slots per label, singletons repeating the same atom. The integers are outer variables obeying the extra atom budget above. Require almost surely:

1. K is PSD on zero-sum vectors of the combined realized atoms.
2. Between any two slots of the same nonsingleton label the upper D bound is $40000\epsilon^2$ or $6000\epsilon^2$ respectively. On isolated labels require the slots to agree on all monomials through degree five.

Let c denote the distinct-slot price as in (2). Require $m\sum p_i^2 v_i/k_i\le H^2$. One may include any finite subset of the independent disjoint, constant-potential and rooted PSD tests in 76 using a draw from each **distinct** slot in place of a matrix. Products of readings reusing one draw must retain that very same matrix. These are finite expectation constraints on the array, with bounded semialgebraic readings. The number of slots and monomials can be enormous. A finite mixture of arrays suffices for these expectations by the finite barycenter argument of 76, with slot symmetrization. Thus this is a finite real-algebraic optimization, also for multiple product roots. The program may omit cell coordinate constraints because the D bounds suffice.

Every reduced negative list embeds by independently sampling slots from the decompositions in §5 and choosing the allocation there. For $\delta=0$ use the W singleton embedding. Its compact scaling is constant and it has constant zero potential there and PSD K by the W table. Therefore $b=\inf c\le\delta$. Conversely (2) and (3) apply to every feasible array and its empirical probability on at most n matrices, giving (1). Neither an exact joint hierarchy stopping order nor the unrestricted sign is certified here. The obstruction in 75 still applies to a scheme using only disjoint factorization.

[Scalar and allocation checks](check.py) · [Second reader and block examples](replay.py) · [Lean controls](Resolution.lean) · [Outputs](check.log) · [Independent log](replay.log) · [Axiom reports](lean.log). The proofs of the geometry, holomorphic estimates and measure reduction are written mathematics. The checked ledger records compact errors and corresponding physical savings, comparing to the 76 half-budget allocation.
