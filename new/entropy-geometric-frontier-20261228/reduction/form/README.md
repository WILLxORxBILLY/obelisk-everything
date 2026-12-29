# The form behind a firing register

[Reduction study](../README.md) · [Linear proof](Reduction.lean) · [Arbitrary ordered lists](Word.lean) · [Strict replay](lean.log)

**One space appears in three roles.** It consists of the attainable firing patterns whose aggregate change is zero. It is the radical of the ordered form restricted to *relations* among positions. It is also the radical of the same form restricted to *attainable* patterns. Removing this common space from the latter restriction gives an intrinsic form of the total action. These statements apply even to repeated and dependent actors.

## 1. From turns to one linear solve

Take the finite binary profile space $V$ after identifying equal comparisons in [F8](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md), with nondegenerate alternating $B$. Allow every target in $V$. Fix any known list $w=(u_1,\ldots,u_n)$ of [F18](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) turns $T_a x=x+B(a,x)a$. Write $G=T_{u_1}\cdots T_{u_n}$, acting rightmost first. No admission of other lists is needed.

Use $U=\mathbb F_2^n$ for positions, $A e_i=u_i$ for the actor map, and

$$
L_{ij}=\begin{cases}
1&i=j,\\
B(u_i,u_j)&i<j,\\
0&i>j.
\end{cases}
$$

Write $L(u,v)=u^\top L v$. Then $L$ is nonsingular and $L+L^\top=A^\top B A$. The bit in position $i$ on target $x$ is evaluated after the suffix. Hence

$$
\lambda_i=B(u_i,x)+\sum_{j>i}B(u_i,u_j)\lambda_j .
$$

Thus the entire firing list is $Fx=L^{-1}A^\top Bx$, and the change is $Dx=(I+G)x=AFx$. The only inversions used here are triangular substitutions. In particular, the diagonal ones come from reading the firing bit itself.

An [F19 crossing](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) on adjacent actors $x,y$ has basis matrix $P$ equal to the identity away from that pair and

$$
P_{\rm pair}=\begin{pmatrix}b&1\\1&0\end{pmatrix},\qquad b=B(x,y).
$$

The actor map becomes $AP$ and the pair block of $P^\top LP$ is again unit upper with entry $b$. Every other affected entry is the comparison against the new actor or stays zero by triangularity. Consequently $L'=P^\top LP$, $F'=P^{-1}F$, $D'=D$. These are changes of coordinates, valid as operational moves only where the formulation admits them.

## 2. Exact reduction

Put $W=\operatorname{im}A$, $M=\operatorname{im}D$, $K=\ker A$, $C=\operatorname{im}F$, $H=K\cap C$. Use $m,d,h$ for the dimensions of $W,M,H$. We have

$$
\ker F=W^\perp,\qquad C=\{v:L(K,v)=0\},\qquad \dim C=m .
$$

The first follows by the solve, and $\operatorname{im}A^\top$ is the annihilator of $K$. Since $L$ is symmetric whenever one argument lies in $K$, both orthogonals of $K$ agree. By nonsingularity and dimension both orthogonals of $C$ are $K$. Thus

$$
\operatorname{rad}(L|_K)=H=\operatorname{rad}(L|_C).
$$

The actor map on $C$ has kernel $H$ and image $M$. Its induced isomorphism $C/H\to M$ carries the descended form to

$$
\chi(Dx,Dy)=L(Fx,Fy)=B(Dx,y).
$$

This is the residual bilinear form, also called the Wall form, with the argument convention displayed here. Vanishing on both sides of $H$ proves well-definedness. Nondegeneracy follows from the radical equality. The form is specified by $B,D$ alone. In particular when $G^2+G+I=0$, $D^{-1}=G$ and $\chi(u,v)=B(u,Gv)$, recovering the [earlier triangular test](../../participation/slot/README.md) on its natural domain.

Restriction to $K$ instead gives a nonsingular symmetric form $S$ on $K/H$. Write $e=\dim S=\operatorname{rank}(L|_K)$. The two dimension counts give

$$
m=d+h,\qquad n=d+2h+e.
$$

Every displacement fibre in $C$ is a translate of $H$. There are exactly $2^m$ possible answer lists over all inputs and $2^h$ over each displacement. When the displacement is already given, $h$ supplemental bits are necessary and sufficient to answer every firing question, by indexing each fibre independently. The same follows for all requests to one firing window under arbitrary adjacent forward crossings by the [window theorem](../../participation/README.md#one-window-can-require-the-entire-history). With restricted inputs only the attained subset counts. With both the initial and final targets already given, the list follows directly from the initial target.

## 3. Classification under linear recoding

A change of basis preserving the actor map and ordered form means an invertible linear map $P:U'\to U$ with $A'=AP$ and $L'=P^\top LP$. This mathematical equivalence permits arbitrary linear recoding of registers. A particular execution may permit far fewer recodings. The following classification is for binary inputs over the same $V,B$.

**Theorem.** Two such presentations are equivalent precisely when they have the same

1. actor span $W$ and displacement operator $D$,
2. isometry class of $S$,
3. in the case of alternating $S$ only, quadratic refinement $q_W$ defined by
   $q_W(Au)=L(u,u)$.

The test uses the *whole* function on $W$ in item 3. Its restriction to $M$ already equals $x\mapsto\chi(x,x)$. The zero-dimensional $S$ counts as alternating. Necessity follows by transport of the solve and the two radicals. Indeed $L(u+k,u+k)=L(u,u)+L(k,k)$ for $k\in K$, so $q_W$ exists exactly for alternating $S$. It satisfies $q_W(u_i)=1$ for every actor and has polar form $B|_W$. Conversely any quadratic refinement with value one on the actors evaluates on an arbitrary sum by the diagonal of $L$, proving uniqueness and this same criterion. In particular if a zero actor is allowed, such a refinement cannot exist on its word.

**Normal coordinates.** Choose a complement $K_0$ of $H$ in $K$. Its form is $S$, and orthogonality to it is two-sided. Split it off using nonsingularity. Inside the complement, $A$ maps onto $W$ with kernel $H$. Write $\pi:W\to Z=W/M$. For $t\in H$ the linear function $L(t,-)$ vanishes on $K$ and on $C$, so factors through $Z$. This map $H\to Z^*$ is injective by nonsingularity and surjective by dimension $h$. It canonically identifies those two spaces.

Choose a linear section of $A$ into the complement of $K_0$. We now have coordinates $(s,t,w)\in K_0\oplus Z^*\oplus W$, with $A(s,t,w)=w$ and form

$$
S(s,s')+t(\pi w')+t'(\pi w)+J(w,w').
$$

Every section lift of $m_0\in M$ inside that complement belongs to $C$. Indeed a lift in $C$ exists, lies in that complement, and the difference is in $H$. Hence $J|_{M\times M}=\chi$ and $J+J^\top=B|_W$.

**The shear calculation.** Identify the two copies of $K_0$ by the given isometry. Their section matrices $J,J'$ now differ by a symmetric bilinear form $\Delta$ on $W$ vanishing on $M\times M$. Its diagonal is a linear functional $\ell$ on $Z$ because scalars are binary.

* If $S$ is alternating, the hypothesis on $q_W$ gives $\ell=0$. Take $c=0$.
* Otherwise choose $s_0$ with $S(s_0,s_0)=1$ and set $c(z)=\ell(z)s_0$.

Then $\Delta_0(w,w')=\Delta(w,w')+S(c\pi w,c\pi w')$ is alternating and zero on $M\times M$. There is a linear $b:W\to Z^*$ with

$$
\Delta_0(w,w')=b(w)(\pi w')+b(w')(\pi w).
$$

To see this, split $W=M\oplus Z$ using any section of $\pi$. Set $b(m_0)(z)=\Delta_0(m_0,z)$. On $Z\times Z$ use the strict upper triangle of $\Delta_0$ in any basis. These choices give the required values on all blocks.

Finally put $c^*(s)(z)=S(s,c(z))$. The invertible triangular transformation

$$
(s,t,w)\longmapsto(s+c(\pi w),\ t+c^*(s)+b(w),\ w)
$$

adds exactly $\Delta$ to $J$. The cross terms of $S$ cancel the terms from $c^*$ in characteristic two. Thus the two presentations are equivalent. This proves sufficiency.

The class of $S$ itself needs only its dimension and whether it is alternating. For a nonsingular alternating symmetric form split hyperbolic pairs. Otherwise split norm-one vectors orthogonally until an alternating part remains. One norm-one vector $a$ and a hyperbolic pair $u,v$ can be replaced by the orthonormal triple $a+u,a+v,a+u+v$. This absorbs each remaining hyperbolic pair.

**Why the equivalence has limits.** In the [six-position, three-pair example](../../participation/README.md#six-candidates-rule-out-a-mixed-second-actor), $K=0$ and $W=M=V$ with the same $D$ in all four crossing components. Their linear presentations are equivalent by this theorem, yet their words cannot be joined by F19. Equality of an aggregate register geometry does not identify the original positions. To ask about a named slot after changing coordinates one must transport its coordinate functional too.

## 4. Formal status

[Word.lean](Word.lean) constructs the slot presentation for any finite list by induction, including the empty list. The leading diagonal entry and upper comparison row are added by a block map. The induction proves its invertibility, actor span, compatibility, action, and the bijective encoding on attained bit lists. The theorem **WordReduction.word_law** proves $2m\le n+d$, the cardinality of the attained lists, and the cardinality over every displacement directly for the recursive turns. The finite field cardinality replaces the binary base in the general statement.

[Reduction.lean](Reduction.lean) proves the solve, kernel, image, common radicals, quotient equivalence, exact dimension identities, descent and existence and uniqueness of the reduced bilinear form. The Lean convention reverses the displayed arguments, so the expression $L\,v\,u$ in Lean means $L(u,v)$ here. It works with an alternating isomorphism into the dual and subtraction for displacement, agreeing with XOR over the binary field. The classification by shears, the coordinate transformation under F19, and the interpretation as record requirements are written proofs.

To replay use the [pinned environment](../../participation/Replay.md) and set MATHLIB to the prepared checkout. Run

    set -eo pipefail
    bash replay.sh | diff -u lean.log -

The script uses an isolated build directory. The [log](lean.log) records strict flags, hashes, compiler version, exit status and axiom reports.

## 5. Which invariants cannot be dropped?

Let $x,y$ be independent mutually silent actors and $z=x+y$. In a full nondegenerate comparison space of dimension four such pairs are available. Below a double letter denotes two occurrences.

* The words $xx\,yy$ and $xx\,zz$ have $D=0$, the same span $W$, and $S=0$. The first has $q_W(y)=1$, the second $q_W(y)=0$. No linear isometry over the actor map can identify the registers.
* The words $xx\,yy\,xx$ and $xx\,yy\,zz$ have the same $D,W$ and $\dim S=2$. In the first case the linear functional on $W$ assigning one to $x$ and $y$ supplies $q_W$. In the second case it cannot also assign one to $z$. Hence $S$ is alternating for the first and nonalternating for the second.
* Even the words $xx$ and $yy$ have the same displacement operator and rank data, with different actor spans. The missing distinction is which targets trigger the unseen bit.

The [finite check](check.py) independently computes each displacement and pattern, the relation and pattern spaces, and the invariants. For every predicted equivalence class it takes a representative and enumerates all possible column lists of an isometry $P$ yielding another word presentation. Retain the next column if its norm is one and its row annihilates all earlier columns. This gives a unit upper triangular matrix, forcing independence, and the skew identity then specifies the entire matrix. The resulting words agree exactly with each predicted class in the tested sizes. Zero actors and repetitions are included. These are finite tests supplementing the shear proof.

    python3 -I check.py | diff -u check.log -

[Recorded output](check.log) covers 1,365 words of lengths zero through five in dimension two and 4,369 words of lengths zero through three in dimension four.
