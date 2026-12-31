# Sharp one-sided reuse detection and all equality cases

[Lean fibre lemmas](Fibre.lean) · [Independent enumeration](verify.py) · [Exact counts and examples](counts.json) · [Original rigidity theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/729095596ed18bb4ae225567925f6ae917db65e1/new/joint-acquisition-frontier/Reuse-rigidity.md)

## 1 · The theorem

Use the calibrated population of [Certification-gap.md](../../resident/peer/Certification-gap.md). All vectors and coefficients are binary. A known nondegenerate symmetric form $g$ is congruent to the identity on $V$, of dimension $r$. Write $c$ for its characteristic vector, $g(c,x)=g(x,x)$. A **fixed** symmetric trilinear $C$ satisfies $C(x,x,z)=g(x,z)$ and $C(c,x,y)=g(x,y)$. Define $xy=M_x y$ by $g(xy,z)=C(x,y,z)$. Then the product is commutative, idempotent, unital with unit $c$, and invariant for $g$. Write
$$
 K_x=M_x^2+M_x,\quad G=\{x:K_x=0\},\qquad
 p=\Pr_{x,y\text{ uniform independent}}[K_xy\ne0].
$$

**Sharp result.** Either a frame exists and $p=0$, or
$$
 \Pr[K_x\ne0]\ge 9/16,\qquad p\ge 27/64.
$$
Equality in either inequality implies equality in both. For every $r\ge5$ it occurs precisely for an orthogonal algebra sum of one exceptional five-dimensional algebra and $r-5$ one-dimensional coordinate factors. All exceptional five-dimensional algebras are isometric as algebras. The exact number of labeled extremizers in a fixed chart is
$$
 \frac{|O(r,2)|}{72\,(r-5)!}.
$$
There is also a uniform gap. Every other invalid product satisfies $p\ge57/128$. This last bound is a guaranteed separation. We have no proof that it is attained.

In particular, a stable calibrated nonframe escapes $t$ independent full-vector probes with probability at most $(37/64)^t$, attained by the extremizers. Uniform scalar contraction against a third independent direction gives minimum one-shot rejection $27/128$, because it sees any fixed nonzero difference half the time. Neither calculation bounds the error of the actual attachment, constancy of the product or availability of a next experiment. A passed randomized test remains probabilistic evidence even with perfect arithmetic.

## 2 · The four-dimensional calculation

The original packet proves that $K_x$ is self-adjoint and $g(y,K_xy)=0$, so every nonzero defect has even rank at least two. For completeness,
$$
 g(M_xy,M_xy)=g(c,M_xy)=g(x,y)=g(y,M_xy).
$$
Introduce
$$
 R(x,y,z,w)=g(xz,yw)+g(xw,yz).
$$
This is alternating in each pair and symmetric under pair exchange. Its three cyclic reorderings of the last three inputs sum to zero by cancellation. Invariance gives
$$
 R(x,y,z,w)=g((M_xM_y+M_yM_x)z,w),\qquad
 k_x(y,w):=g(y,K_xw)=R(x,y,x,w).
$$
The polar difference $k_{x+x'}+k_x+k_{x'}=R(x,x',-,-)$ follows from the operator formula. Hence a zero tensor is equivalent to commutation and thus associativity. For example $(xy)z=M_zM_x y=M_xM_z y=x(yz)$. Conversely associativity gives commuting operators and $M_x^2=M_{x^2}=M_x$. The rigidity theorem supplies the unique unordered frame exactly in this case.

### A hyperplane of good selectors would force a frame

Suppose a hyperplane $H$ lies wholly in $G$. Polarizing within $H$ shows the $M_h$ for $h\in H$ commute. Commuting self-adjoint projections have an orthogonal decomposition into nondegenerate joint eigenspaces, by successively splitting into kernels and images. For a joint summand $V_j$ and its eigenvalue functional $\chi_j$ on $H$, write $c_j$ for the component of $c$. Every $h=M_hc$ belongs to the span of the nonzero $c_j$. Therefore at least $r-1$ summands have nonzero characteristic vector. Either all summands are lines or the only larger one is a plane with nonzero characteristic. Such a plane has an orthonormal basis by splitting off a norm-one vector. In the resulting orthonormal chart $c$ is all ones, so $h=M_h c$ says exactly that $M_h$ is coordinate multiplication by $h$. The alternating cubic difference from coordinate multiplication vanishes whenever a leg lies in $H$. It descends to the one-dimensional quotient, where it vanishes identically. This proves the claim.

If $G$ does not span $V$, then either $|G|\le 2^{r-2}$ or we can use a sharper hyperplane argument. For any hyperplane containing $G$ that is not wholly good, some nonzero entry of $K$ restricts to a nonzero polynomial of degree at most two on that hyperplane. It is nonzero on at least one quarter of its points. Thus $|G|/|V|\le 3/8$ for a nonframe whose good selectors do not span. Here and below the polynomial estimate follows by taking the mixed difference along a maximal monomial. On each parallel coordinate cube the XOR is one. Constants and linear polynomials satisfy the same lower bound.

### Every affine four-block has at most seven good points

It remains to handle a nonframe with a basis of good selectors. This basis need not be orthogonal. With respect to it any $R$ entry with repeated indices vanishes, either by alternation or because $k_{e_i}=0$. There must be four different basis elements on which $R$ is nonzero. Up to reordering their indices 1 through 4, the three unordered pairings have values
$$
 R(1,2,3,4)=0,\qquad R(1,3,2,4)=R(1,4,2,3)=1.
$$
Here the digits denote basis elements. This uses the cyclic identity and the fact that two ones is the only nonzero pattern of even parity on three bits. Let $W$ span this four-block and $T$ the span of remaining basis elements.

For $x=t+\sum_{i=1}^4x_i e_i$ set $a=(x_2,x_1)^t$, $b=(x_4,x_3)^t$. In the matrix of $k_x$, take the two-by-two submatrix with rows 1,2 and columns 3,4. Its entries together are
$$
 F_t(a,b)=ab^t+U_t(a)+V_t(b)+C_t.
$$
Indeed the coefficient of $x_i x_j$ in $k_x$ is $R(i,j,-,-)$. The four quadratic terms in this submatrix are $x_2x_4,x_2x_3,x_1x_4,x_1x_3$. The two linear maps $U_t,V_t$ depend linearly on $t$, and $C_t$ has degree at most two.

For each $a$, define $T_a b=ab^t+V_t(b)$. If $F_t(a,b)=0$ has any solutions at this $a$, it has exactly $|\ker T_a|$ solutions. Distinct $a$ give kernels meeting only at zero since $(a+a')b^t=0$ forces $b=0$. Thus
$$
 \#\{(a,b):F_t(a,b)=0\}\le\sum_a|\ker T_a|\le4+3=7.
$$
Each of the four kernels contributes its zero and the three nonzero vectors $b$ can each occur at most once. So every affine block has at least nine failing selectors. At each of these a uniform $y$ witnesses failure with probability at least $1-2^{-2}=3/4$ by rank-nullity. This proves $p\ge27/64$ without a promise of prior basis tests.

## 3 · From seven zeros to an exact normal form

Equality on a block requires every nonzero $b$ to occur in a kernel, so $V_t(b)=A_b b^t$. Additivity on the two independent vectors and their sum forces all three $A_b$ equal. Thus $V_t(b)=A(t)b^t$. Interchanging the two sides gives $U_t(a)=aB(t)^t$. These $A,B$ are unique and linear in $t$ whenever the conditions hold globally. Now
$$
 F_t(a,b)=(a+A(t))(b+B(t))^t+C_t+A(t)B(t)^t.
$$
A nonzero prescribed outer product over the binary field has at most one representing pair. To have seven solutions one must have $C_t=A(t)B(t)^t$. On every equality block the zeros of the entire $k_x$ coincide with these seven solutions.

At global equality apply the linear change $a'=a+A(t)$, $b'=b+B(t)$. Every entry of $k_x$ is a multilinear polynomial of degree at most two in the new coordinates after binary reduction. Vanishing whenever $a'=0$ or $b'=0$ forces every monomial to contain a coordinate from each group. This uses uniqueness of multilinear normal forms on the binary cube. Thus every entry depends only on $a',b'$ and is bilinear in them.

Write $Z=\{z:R(z,-,-,-)=0\}$. By polarization this contains the kernel of $x\mapsto(a',b')$. Conversely any direction with a nonzero component in either group gives a nonzero polar difference of $a'(b')^t$ with a suitable vector in the opposite group. Hence $Z$ has codimension **four**. Pair symmetry and alternation put $Z$ in the radical of every $k_x$. All data now descend to the four-dimensional quotient. On $W$ the within-side submatrices vanish, because the unused pairing has value zero. The two cross submatrices are an outer product and its transpose. Every nonzero $k_x$ consequently has rank exactly two. The two equalities in §1 coincide.

**Uniform gap.** If either linear alignment of $V_t$ or $U_t$ fails somewhere, it fails on at least half the $t$ because the aligned maps form a subspace. Those blocks have at most six zeros. Hence $\Pr[K_x\ne0]\ge(9+10)/32=19/32$. If the alignments both hold globally but the constant condition fails, the latter fails on at least a quarter by the quadratic support bound. Those blocks have at most one zero, yielding at least $(9+6/4)/16$ failing selectors. Finally suppose every block has seven submatrix zeros yet some entry of $k_x$ is nonzero among them. After the linear change that entry is nonzero somewhere on one of the subspaces $a'=0$ or $b'=0$. It is then nonzero on at least a quarter of that subspace, adding at least $1/16$ of all selectors to the baseline $9/16$. The weakest of these bounds, times $3/4$, gives $57/128$. The nonspanning case gives even more.

## 4 · The exceptional algebra

The radical $Z$ above consists precisely of elements $z$ for which $M_z$ commutes with every $M_x$. For such $z$, $(zx)y=M_yM_zx=M_zM_yx=z(xy)$, so $M_{zx}=M_zM_x$. In particular $Z$ contains $c$ and is closed under multiplication. It is a finite Boolean algebra under its inherited operations. Let $z_1,\ldots,z_s$ be its minimal nonzero elements. They form a basis of $Z$ and sum to $c$ by the Boolean decomposition in the rigidity proof. The operators $M_{z_i}$ are pairwise orthogonal self-adjoint projections summing to the identity and commuting with all multiplications.

The corresponding mutually orthogonal nondegenerate ideals $I_i=M_{z_i}V$ have zero products with each other. Each has unit $z_i$, also its characteristic vector, and its own central subalgebra has dimension one since it must lie in $Z\cap I_i=\langle z_i\rangle$. Each ideal admits an orthonormal basis. Indeed its characteristic vector is nonzero. Split off norm-one lines until the remainder is alternating, then absorb each hyperbolic plane into one line. In the sum of a unit line $l$ and a symplectic pair $p,q$ the three vectors $l+p,l+q,l+p+q$ are orthonormal.

An associative ideal would be its own centre, hence have dimension one. A nonassociative ideal has dimension at least five. In dimension at most three the calibrated cubic defect on the quotient by the unit is zero. In dimension four the single possible nonzero defect is realized by the orthogonal change $I+uu^t$ with $u$ all ones, so both possibilities are associative. Since
$$
 \sum_i(\dim I_i-1)=\dim V-\dim Z=4,
$$
there is exactly one nonassociative ideal, of dimension five.

**Five dimensions.** The defect coordinates have dimension four. For each of the five four-subsets take the orthogonal change $I+vv^t$ with $v$ its characteristic word. The resulting defect on different basis triples is 1 precisely when the triple lies in the subset, by expanding its transformed coordinate product. The five defects sum to zero and any four are independent, as seen by looking at the four triples avoiding a fixed fifth axis. The sixteen forms consist of the reference, five single changes and ten sums of two. The last ten are one orbit under coordinate permutations. They cannot be frames since there are exactly $720/5!=6$ unordered orthonormal bases. The rank-five case is attained. For example the sum of changes on 0124 and 0134 in zero-based indices has 14 good selectors, and 18 failing selectors each of rank two, verified in [counts.json](counts.json) by direct multiplication. The resulting probability $432/1024=27/64$ holds on the entire orbit and persists on adjoining independent coordinate lines.

**Counting.** The order of the orthogonal group satisfies $o_1=1$, $o_j=(2^{j-1}-(j\bmod2))o_{j-1}$ for $j>1$. The first column must have norm one and cannot be the characteristic vector when the complement has positive dimension. All other norm-one choices have a nonalternating complement and can be completed as above. This gives $o_5=720$. The exceptional core thus has stabilizer order $720/10=72$. At equality all algebra isometries preserve the decomposition by central atoms, fix the unique five-dimensional ideal and permute the other lines. Conversely every such product of a core automorphism and a line permutation preserves the algebra. Orbit-stabilizer now gives the count in §1. The order refers to genuine *algebraic* representations of the specified cubic, independently of any claim about physical realizability.

## 5 · Intrinsic coordinates and the exact basis-pass population

There is a direct model of the exceptional five-space. Take a unit line $h$ orthogonal to two mutually orthogonal symplectic planes $P,Q$. Use $h$ as multiplicative identity. The two planes annihilate one another. Inside either plane, every vector squares to itself and the product of different nonzero vectors $p,p'$ is $p+p'+h$. These prescriptions are bilinear. Indeed set them on a symplectic basis $e,f$ and extend. Multiplication of $e$ by $e+f$ gives $f+h$, and likewise for the remaining pair. The cubic is symmetric. Its entries on two equal plane elements reduce to their pairing with the third, and for three distinct nonzero plane elements it is zero. Pairing a plane product against $h$ gives the pairing of its factors. Together with zero mixed-plane products this checks every type of triple. The characteristic vector is $h$.

For $p\in P$ the operator $M_p$ is idempotent. It annihilates $Q$, sends $h$ to $p$, fixes $p$ and sends any other nonzero plane element $s$ to $p+s+h$, which it fixes. The same holds on $Q$. Therefore, writing $x=\alpha h+p+q$ with $p\in P,q\in Q$,
$$
 K_x y=(M_pM_q+M_qM_p)y=g(q,y)p+g(p,y)q.
$$
This gives rank two precisely when both projections are nonzero, with probability $(3/4)^2$. It proves attainment without using enumeration. The five-dimensional orbit calculation shows that adjoining coordinate lines to this one model covers **every** extremizer.

In arbitrary dimension, the centre $Z$ is nondegenerate with orthonormal basis the core unit and the added coordinate lines. The planes are recovered as the two maximal subspaces in $G\cap Z^\perp=P\cup Q$. Any space containing a vector of each plane outside zero contains their bad sum. The central atom $h$ is distinguished by the dimension of its ideal. Conversely the unordered planes and the orthonormal basis of their common complement with this one distinguished vector uniquely specify the product. For this construction one may choose **any** two orthogonal nondegenerate alternating planes. They lie in $c^\perp$ by alternation. Their common complement has nonzero characteristic $c$ and admits such an orthonormal basis.

**Basis-pass theorem.** Fix the coefficient axes. A coordinate $e_i$ has nonzero projection on a plane exactly when some vector of that plane has nonzero coordinate $i$. Therefore all basis selectors pass iff the two planes have disjoint coordinate supports. In particular no rank-five extremizer passes these tests. Every rank $r\ge6$ has basis-passing extremizers.

For a given support of size $k$, write the plane generators as rows of a binary two-by-$k$ matrix. Its columns have the three possible nonzero types. Both rows are even and the pairing is one iff each column type occurs an odd number of times. In particular $k$ is odd and at least three. Filtering labeled assignments by the three parity conditions gives $[3^k-3+3(-1)^k-(-3)^k]/8$. Divide by the six changes of basis. For odd $k$ this gives $a_k=(3^k-3)/24$ planes on the specified support. Each pair of disjoint supports already guarantees orthogonality. The **number of labeled basis-passing extremizers** is consequently
$$
 \frac{o_{r-4}}{(r-5)!}\cdot\frac12
 \sum_{\substack{k,l\ge3\ \mathrm{odd}\\ k+l\le r}}
 \binom r k\binom{r-k}l a_k a_l.
$$
The factor before the sum chooses an orthonormal basis on the complement with one marked unit, and removes the order of the remaining lines. This gives 20, 210 and 6,720 products in dimensions 6, 7 and 8. In rank six the total 20 accounts for *all* spurious basis-pass forms. This last exhaustion relies on the independent rank-six census. The count in larger dimensions is specifically of equality cases.

## 6 · A less expensive trial in the scalar oracle model

There is a direct improvement over two full columns of $r$ questions when the calibrations hold. This subsection charges scalar cubic calls, granting known reference arithmetic and free classical linear algebra, and says nothing about the cost of attaching the probes.

If $x,y,c$ are linearly dependent then $K_xy=0$. Indeed if $x$ is zero or $c$ this is immediate, and otherwise $y\in\langle x,c\rangle$ lies in the kernel. Sampling only independent triples by rejection of public choices thus gives the **sharp** one-sided probability
$$
 \frac{27}{64(1-2^{1-r})(1-2^{2-r})}
$$
for $r\ge5$. This is the conditional worst case of precisely this sampling policy.

On a permitted triple let $S=\langle x,y,c\rangle$. For $u=xy$ the three readings of $g(u,-)$ on $x,y,c$ all equal $g(x,y)$ by calibration. Complete a basis and use **$r-3$** scalar queries to recover $u$. If $u\in S$, linearity gives $M_x u$ immediately using $M_x x=x$, $M_x y=u$, $M_x c=x$. Otherwise observe that $K_x y=M_xu+u$ is orthogonal to all of $S$ and to $u$. The first three follow by self-adjointness, $K_xx=K_xc=0$ and alternation. The last follows from
$$
 g(M_xu+u,u)=g(x,u)+g(c,u)=0.
$$
Complete $S+\langle u\rangle$ to a basis and query $C(x,u,-)$ on the remaining **$r-4$** directions. Thus **$2r-7$ calls always suffice**, excluding random sampling, controller, operand routing and arithmetic.

Each stage is sharp with its indicated interface, without claiming an arbitrary joint lower bound. A calibrated perturbation is any alternating trilinear form on $V/\langle c\rangle$. For fixed independent $x,y,c$, its values on $x,y$ and each complementary direction are free bits in a basis. Determining $u$ requires $r-3$ bits. Given this $u$ from exactly those first readings and $u\notin S$, varying the coefficients on $x,u$ and each new complementary direction preserves all first readings. It gives the entire $r-4$ bit affine family of second answers, including the desired zero discrepancy. Any fewer scalar queries on that accepting path leave a nontrivial affine kernel. This last argument allows arbitrary additional triples as probes. Retaining extra side information from another protocol changes the premise.

## 7 · Replay boundaries

Run `bash verify.sh` with Python 3.10 or newer and Lean 4.36. The core proof above is analytic. [Fibre.lean](Fibre.lean) checks the affine four-equation bound even with arbitrary row offsets and proves saturation requires the common shift on one side. Transposition gives the other side. It also checks the constant residual criterion and the mismatch formula for all pairs in the explicit five-dimensional core. [verify.py](verify.py) counts all $2^{20}$ affine corrections of the four-equation system and finds exactly 16 maximizing it. It independently enumerates every calibrated tensor in dimensions 4, 5, 6, computes the defect ranks and checks the period and plane structure at equality. Rank six gives exactly 320 extremizers among 992 invalid tensors, matching the formula. The checker further counts disjoint plane pairs through rank eight. The orthogonal decomposition, all-rank classification and conditional cost bounds are written proofs. No query method that actually supplies a fixed physical cubic is assumed to follow from these calculations.
