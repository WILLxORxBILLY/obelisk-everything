# One experiment with both obstructions

This construction couples [the diagonal and slant tests](Boundary.md) to [the surface filtration](Surfaces.md). All patches below are subgroups of **one** group. Even the candidate global multiplication is allowed arbitrary circle coefficients. The result therefore tests whether leaving the chosen family of sign formulas could repair a failed comparison.

## J. Construction and statement

Over the binary field take a spanning list of distinct nonzero vectors $w_i$ in W of dimension m. Choose surjections $l_j:W\to B_j$ for $1\le j\le d$, with $B_1=W$ and $l_1$ identity. Let $A$ have basis $a_1,\dots,a_d$, and $B=\bigoplus B_j$. Define
$$
t(w)=\sum_j a_j\otimes l_j(w),\qquad r(w)=\#\{j:l_j(w)\ne0\},\qquad
C=(\Lambda^2 A\oplus (A\otimes B))/t(W).
$$
The independent B slots give t(w) matrix rank r(w). On $A\oplus B\oplus C$ use the group Q with central carry
$$
(a,b,c)(a',b',c')=(a+a',b+b',c+c'+[\eta(a,a'),a\otimes b']),
\qquad \eta(a,a')=\sum_{j<k}a^{j}a'^{k}a_j\wedge a_k .
$$
Square brackets denote the quotient. Bilinearity gives associativity, zero is the identity and adding the self-carry gives the inverse. Removing the quotient gives a cover with kernel W. For each i put $B(i)=\bigoplus_j\langle l_j(w_i)\rangle$, and let $Q_i$ consist of all A, B(i) and **all C**. The B projection of Q has a homomorphic section. So do the corresponding patch projections.

Supply the following data.

* A marked associator inflated from B, in the fixed trilinear presentation of Boundary §1, parametrized by a degree 1 through 3 polynomial q (zero constant). Promise $q|_{B(i)}=0$ for every i. Call this linear space of possibilities P. Use one specified normalized trivialization on each B(i), pulled back to its patch, taking the identity solution whenever the restricted **cochain** is trivial.
* On each patch multiply that reference by a projective class from the cover, pushing W into signs by a linear functional taking value $b_i$ on $w_i$. Bits are independent input parameters. The demand is a common multiplication on all graded lines in $\mathrm{Vec}_Q^\omega$ inducing the supplied local classes modulo local changes of basis. If the lattice interpretation is intended, assume the marked data and relative phases can actually be read, and the resulting scalar implementation can be installed. The algebraic theorem itself only requires these labels, cochains and group operations.

**Joint theorem.** A common product exists exactly when
$$
q=0\quad\text{and}\quad b\in\operatorname{im}(W^*\to\mathbb F_2^I),\qquad f\mapsto(f(w_i))_i.
$$
The second condition is one parity per basis relation of the list. An implementation in the cover family always suffices in the affirmative case. The first detecting genus of the i-th comparison is **exactly** $r(w_i)$, even when all backgrounds on that patch are allowed. The bits refer to the relative classes, after removing the chosen reference.

### Proof

In any patch a flat word of handles lifts to a sum in $t(W)$ whose cross tensor lies in $A\otimes B(i)$. Reading the first row forces its W label to lie in $\langle w_i\rangle$. Conversely the handles $(a_j,l_j(w_i))$ for the nonzero slots give precisely $t(w_i)$. Here pure A and B vectors designate elements with other coordinates zero. Thus each bit distinguishes two classes. Choices agreeing on the bit give the same class. Indeed a sign character killing all lifted flat words kills the kernel intersected with the derived subgroup of the preimage. It extends from the kernel image in the abelianization to a circle character by divisibility, trivializing its pushout. This also proves that the sign classes agree trivially on every pair overlap, since distinct first-row lines meet in zero.

For the lower bound on genus write the A portions of g handles as the columns of R, and B portions as columns of S, ordering the two entries of each handle consecutively. Let J be the direct sum of g binary exchange matrices. Flatness forces $RJR^t=0$ by the retained A wedges. The row space of R is isotropic in dimension 2g, so its dimension is at most g by containment in its orthogonal complement. The cross tensor $RJS^t$ thus has rank at most g. This proves the asserted minimum. Keeping the A wedges is important for this estimate.

A global multiplication restricts to the split B subgroup. The diagonal test forces q to vanish. Its chosen representative then equals one globally and all reference cochains are trivial. A global solution is now **any** projective class, represented by a central circle extension of Q. In every patch the lifts of C commute with the entire patch, since this holds in the specified cover and commutators of commuting pairs are invariant under changing section and equivalence of extensions. The patches generate Q by the spanning and surjectivity assumptions. Thus the full preimage of C is central in the extension. Commutators of lifts consequently give a well-defined alternating biadditive function on $Q/C=A\oplus B$ valued in that preimage. In particular its values square to one. Evaluating its cross part on $t(w)$ gives a homomorphism on W into the circle kernel, hence a sign character. The displayed handles in patch i force its value to be $(-1)^{b_i}$. This proves necessity for unrestricted global solutions. Conversely push the cover along the indicated f and take a normalized section. The resulting 2-cocycle supplies the product. ∎

The assumption of all C in each patch is a sufficient way of enforcing centrality. Only commutation of C lifts with a generating set is used in that step. A claim using smaller patches must establish it or control the extra commutators.

## Exact prices in this model

Allow unit-price diagonal evaluations on B and full slant-commutator tables at price c ≥ 0, as well as separately prepared connected surface tests of **one relative class at a time**. No shared experiments, free gauges carrying information, or cross-family probes. Compute ranks over the binary field. Write
$$
P_U=\{q\in P:D_uD_xD_yq(0)=0\text{ for all }u\in U,\ x,y\in B\},
\qquad p_0=\min_{U\le B}(c\dim U+\dim P_U).
$$
The slant kernel makes $P_U$ exactly the intersection of P with polynomials whose cubic tensor descends to B/U. Thus this expression is computable by finite elimination. It reduces to the targeted formula of Boundary §1 for unrestricted q on B. Put $K=\ker(e_i\mapsto w_i)$, $J_0=\bigcup_{v\in K}\operatorname{supp}v$ and $c_i=2r(w_i)+1$.

| Duty | Optimal worst-case acquisition cost |
|---|---:|
| Decide global feasibility | $p_0+\sum_{i\in J_0} c_i$ |
| Supply a product or refuse | $p_0+\sum_i c_i$ |
| Supply a product given global feasibility | $\min_{S:\{w_i:i\in S\}\text{ basis}}\sum_{i\in S} c_i$ |

On the all-zero path, after the chosen flux span U, fewer than $\dim P_U$ diagonal bits miss a nonzero q. Conversely evaluations span the dual of this polynomial space, so a basis suffices. Each informative patch query reads one bit at best and incurs at least its indicated cost. The all-zero path must cover every coordinate involved in a relation for decision, and every coordinate for output or refusal, by Theorem A. Under the promise the learned values must determine f, and a minimum-price basis suffices. These lower bounds add on the very same path. They are attained by the fixed panels described above. This prices a requested class representative, with arbitrary local gauges, excluding the cost of physical assembly.

The independent uniform input has $\dim P+\dim K$ obstruction bits. If F15 suffices to read all of them, every corresponding December defect is zero. A nonzero value still prohibits a product. For a freely encoded Wang exterior with k distinguishable sector states per use the exact message demand for output or refusal is
$$
k^s\ \ge\ 2^m+\mathbf1_{\dim P+\dim K>0}.
$$
Distinct valid bit patterns have disjoint sets of products and the cover supplies one per pattern. Refusal is a separate message. Under global feasibility omit that extra message. This communication step requires independent access to preparations and a decoder as in Composition §4.

## Two failures on the same patches

Take $m\ge3$, $w_i$ the m coordinate vectors and their sum, and g copies of the identity for the slots. All informative prices are $2g+1$. Use just the first B slot with coordinates x. The nonzero cubic $x_1x_2x_3+x_1x_2$ restricts to zero on every listed line. **Even its chosen trilinear cochain** $x_1 y_2 z_3+x_1 y_2 z_2$ vanishes on the patch projections. With all bits zero, every local product can therefore literally equal one. A global product fails the diagonal test. The whole first-slot slant detects the cubic if queried at the first basis vector. The quadratic $x_1x_2+x_1x_3$ gives the same local failure of detection and escapes every slant as well.

Independently put q zero and give just one negative sign. Every proper subfamily extends, including all pair tests. Joint extension fails. Its one parity costs $(m+1)(2g+1)$ replicas to decide in the specified menu even with q supplied zero. These parameters can grow independently. With the additional slot $l_{g+1}(w)=w^1$ two patches cost two more replicas each and all others keep their price. Under the promise omit one most expensive patch. Thus the price difference persists for a nonconstant genus filtration.

For the constant-slot example covered by this construction, the sign-pushout pairing on W also tests a specified Shen sign cover **if** a marked grading group realizes that cover. Jones's classification can give fixed-charge order parameters under its classification hypotheses. Neither statement identifies the patch subgroups with spatial intervals. The construction uses Xu's marked extraction only on the split binary subgroup. No theorem about automatic physical access is used.

### Concrete tariff at m = 3

For the four directions 100, 010, 001, 111 take either two identity slots or identity and first coordinate. The dimension n of B is 6 or 4. In both cases the patches impose independent conditions already on the lower-degree terms. For two copies, in each slot the three singleton values and the sum-direction value are independent (use a pair monomial for the last). The four mixed conditions are the three diagonal entries of a 3 by 3 matrix and the sum of all its entries. This gives twelve conditions. For the unequal slots there are four conditions in the first slot and one in the second. Mixed conditions read the first coordinate and the sum on a three-component column, giving seven conditions total. Consequently every cubic tensor survives after suitable lower-order correction, with respectively 9 and 3 lower-order bits free. Hence
$$
p_0=b+\min_{0\le a\le n-2}\{ac+\tbinom{n-a}3\},\qquad(n,b)=(6,9)\text{ or }(4,3).
$$
At c = 2, the equal case costs 16 for association and 20 for local signs, the uneven case 6 and 16. The total verdict prices are 36 and 22. With the global promise, construction costs 15 and 11. These totals use one accounting unit per diagonal or replica. For either setup there are eight valid reports and an additional refusal. Two uses of a four-sector output suffice with or without the promise. Three uses of a binary output suffice only with the promise, and four allow refusal.
