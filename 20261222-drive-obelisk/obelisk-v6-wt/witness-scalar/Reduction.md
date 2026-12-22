# How many records can one visible profile need?

**One cell needs two. Two or more cells need four.** This is a minimum among finite reversible records whose order matters somewhere and whose multiplication survives specified relabelings. There is no complex scalar, hidden sign, chosen commutator, matrix or tensor product in that minimization. Preserving the particular two involutions in the paired construction raises the one-cell minimum to four as well (§5).

The comparison results alone give a different unconditional conclusion within the completed algebra. **The witnesses of any one active distinction generate every elementary comparison flip.** An invariant binary square sign exists exactly when every active distinction has indispensable witnesses, equivalently when direct otherness and distinguishability agree among active profiles. This is the one-cell case.

[Lean proofs](Sign.lean) · [Group check](verify.py) · [Five tests](threshold.py) · [Interactive two-cell example](flips.html)

## 1. What comes from the repo

Use the [completed comparison algebra](input/minimum-recovery/identity/Identity.lean#L55) with symmetric, separating, zero-diagonal tests. Joining two profiles means comparing their replies to the same probe by disagreement. Thus each profile is represented faithfully by its row, addition is XOR of rows, and the test is a nondegenerate alternating pairing $B$ over the two-element field. The [cell splitting proof](sources/Split.lean#L81) gives an orthogonal decomposition from any positive pair. Iteration in finite rank gives $r=2m$ and $4^m$ profiles.

Fix an active profile $d$. Its [witnesses](input/minimum-recovery/witness/Family.lean#L11) are $F_d=\{a:B(d,a)=1\}$. The repo's [elementary flip](input/minimum-recovery/origin/Origin.lean#L68) at $a$ is

$$T_a(t)=t+B(t,a)a.$$

This is a relabeling of profiles that preserves every comparison. Physical availability is a separate question.

**Deduction.** Suppose $v$ is active but misses $d$. Choose a common witness $a$ for $d,v$ using [common](input/minimum-recovery/origin/Origin.lean#L92). Then $a$ and $a+v$ both witness $d$. Since $T_a$ preserves the pairing and carries $a+v$ to $v$,

$$T_v=T_a T_{a+v} T_a.$$

Every active direction therefore needs one or three flips from a single witness family. A missing active direction cannot use only two. A flip has rank one after subtracting the identity. Two distinct nonzero flips composed have rank two after subtracting the identity, since their two independent test bits attain all four pairs and their directions are independent. Repeating one flip gives the identity. [Lean checks the three-flip formula](Sign.lean#L110).

### The exact failure of a single sign

A binary square rule with commutator $B$ obeys

$$q(x+y)=q(x)+q(y)+B(x,y).$$

For an active $a$, $q$ survives $T_a$ exactly when $q(a)=1$. Thus invariance under all witness flips of one $d$ forces $q=1$ on every nonzero profile. A single cell allows this. For two different, nonzero, mutually orthogonal $x,y$, the formula gives $q(x+y)=1+1+0=0$, a contradiction.

The following four conditions are equivalent in the completed algebra with $B(d,x)=1$, without a finiteness assumption.

1. Some binary square rule survives all flips at witnesses of $d$.
2. Every internally separating, join-closed subsystem containing $d$ contains this particular $x$.
3. Direct positive comparison of any two active profiles agrees with the existence of a probe distinguishing them.
4. The entire algebra is $\{0,d,x,d+x\}$.

See [sign_iff_required](Sign.lean#L55), [witness_iff_all](Sign.lean#L131), [witness_sign_iff_fixed](Sign.lean#L147), [requires_iff](input/minimum-recovery/witness/Cells.lean#L129) and [active_fixed_iff_cell](input/minimum-recovery/relation/OneCell.lean#L50). The one-cell sign agrees with the [quaternion row in v6](sources/ConstitutiveDistinctions.lean#L800). The flip requirement here is stronger than merely asking whether any one label is preferred in a large space.

## 2. The smallest reversible record

**Additional question.** Among finite groups $G$ of records with a surjective homomorphism $\pi:G\to(V,+)$, require two things.

* At least one pair of records changes its product when reversed.
* Each tested flip has some automorphism $L_a$ of $G$ with $\pi L_a=T_a\pi$.

Minimize the number $|K|$ of records per profile, where $K=\ker\pi$. No action on $K$, group of phases, or compatibility between different choices of $L_a$ is prescribed. Conjugating and composing automorphisms lifts the corresponding words of relabelings. Thus the tests in §1 suffice.

**Theorem.** With every flip liftable, one cell has minimum $|K|=2$ realized by $Q_8$. For $r=2m\ge4$ the minimum is four. At this minimum the kernel is central and cyclic with a generator $c$ of order four. Put $\epsilon=c^2$. Then

$$gh=hg\,\epsilon^{B(\pi g,\pi h)}.$$

Every profile has two representatives squaring to $1$ and two squaring to $\epsilon$. The whole group is determined up to isomorphism.

### Why the comparison becomes the commutator

Assume $r\ge4$ and $|K|\le4$. All groups this small are abelian, so conjugation on $K$ factors through $V$. Its kernel in $V$ is invariant under every flip, even if the lifts permute $K$. There are at least 16 profiles and at most six automorphisms of $K$, so that kernel contains a nonzero profile. Flips act transitively on the nonzero profiles by [move](input/minimum-recovery/origin/Origin.lean#L107). Hence the conjugation is trivial and $K$ is central.

Now the commutator $C(x,y)$ of any representatives is well-defined in $K$. Centrality makes it multiplicative in each argument. Since $x+x=0$, its values have square one, so it is symmetric as well as alternating. For $x\ne0$, the kernel of $C(x,-)$ has at least $2^{r-2}$ members. Choose $w$ in it outside $\{0,x\}$.

For $z\in x^\perp$ with $B(w,z)=1$, the flip at $z$ fixes $x$ and sends $w$ to $w+z$. Its lift preserves commutation. Therefore $C(x,w+z)=1$ and $C(x,z)=1$. Such $z$ span $x^\perp$. Indeed $w$ is outside $(x^\perp)^\perp=\langle x\rangle$, and the ones of a nonzero linear functional span its domain. Consequently $C(x,y)=\epsilon_x^{B(x,y)}$. Symmetry equates the values $\epsilon_x$ for every positive pair, and any two nonzero profiles have a common witness. All values agree on one $\epsilon\ne1$ by the order requirement.

### Why the fourth root is necessary

The square $g^2$ is in $K$. Its class modulo $\langle\epsilon\rangle$ depends only on $\pi g$, since $|K/\langle\epsilon\rangle|\le2$. This class is a linear function of the profile, as the commutator disappears in this quotient. Its kernel contains a nonzero profile and is flip invariant, hence is all of $V$. Every square is therefore either $1$ or $\epsilon$.

If every member of $K$ had square one, each profile would have a well-defined square $\epsilon^{q(x)}$ and the product rule would give the binary square rule in §1. Every lift fixes $\epsilon$ because it is the unique nonidentity commutator. This would give exactly the invariant sign ruled out in §1. A group of order at most four containing an involution and an element with nontrivial square must be cyclic of order four. Multiplying by $c$ toggles which square occurs.

For one cell, a trivial kernel would make $G$ abelian. The quaternion group modulo its central sign realizes the three axis swaps by permuting the axes with appropriate signs. Conversely at kernel size two the commutator is the unique nonzero alternating bit on a plane, and §1 forces the three nonzero squares to be negative. That gives the quaternion presentation.

### Construction and uniqueness

Choose a symplectic basis and write a profile as two binary strings $(x,z)$ of length $m$. With the last coordinate modulo four set

$$(x,z,k)(u,v,l)=(x+u,z+v,k+l+2z\cdot u).$$

The last term is twice a binary bilinear form, so associativity follows by expanding a triple product. The zero triple is the identity and the inverse of $(x,z,k)$ is $(x,z,-k-2z\cdot x)$. The central element $c=(0,0,1)$ has square $\epsilon=(0,0,2)$, and exchanging factors produces precisely the sign $B=x\cdot v+z\cdot u$.

Over direction $a$ choose any $R$ with $R^2=\epsilon$. Write $b(g)=B(\pi g,a)$. A lift is

$$L_a(g)=gR^{b(g)}.$$

Moving $R$ past the second input contributes $\epsilon^{b(g)b(h)}$, canceled by $R^2$ when both bits are one. This proves multiplicativity. Squaring sends $g$ to $g\epsilon^{b(g)}$, so the fourth power is the identity. Its projected flip has order two for $a\ne0$. The displayed lift has order four in that case. The theorem does not require all lifts to have this order or the choices to form a representation of the full symmetry group.

Conversely, in a minimizing group choose involutive representatives of a symplectic basis. Move $c$ to the front and sort the basis representatives using the derived commutator. There are at most $4\cdot 2^{2m}$ normal forms and exactly that many elements by the projection. Thus all forms are distinct and their product is the one above.

## 3. How few flips force this result?

**Exactly $r+1$ well-chosen tests suffice and no smaller list can force the four-record minimum in rank $r=2m\ge4$.** All the chosen directions can witness the same preassigned active profile.

Represent $V$ by even-sized subsets of $r+1$ labels with XOR as addition and intersection parity as $B$. This form is alternating and nondegenerate. Any vector orthogonal to all two-element sets has constant bits, and the nonzero constant vector has odd weight. A symplectic basis identifies this model with the original space.

Take the $r$ consecutive pairs $12,23,\ldots,\{r,r+1\}$ and one four-element set $1235$. Flips at consecutive pairs swap adjacent labels, so conjugation supplies every two-element and every four-element direction. To obtain any even set of size $k\ge6$, divide it into three labels and the remaining $k-3$. Add the same outside label to both pieces. The resulting sets have sizes $4$ and $k-2$ with intersection one, so conjugating their flips supplies the target. This proves sufficiency by induction.

The consecutive pairs form a basis. There is a unique $d$ testing positive on each, and $1235=12+34+45$ also tests positive on it. Transitivity transports this test set to any specified active $d$. For two cells take $d=24$.

**Why fewer tests fail.** Delete zero directions and repetitions. If the tested directions do not span, take a nonzero linear functional $\ell$ vanishing on them. Use the group on $C_3\times V$ with multiplication

$$(k,x)(l,y)=(k+(-1)^{\ell(x)}l,x+y).$$

The sign is an action by inversion on $C_3$, so this is a group. It is noncommutative since $\ell$ takes the value one. Every tested flip preserves $\ell$, hence acts on $V$ while leaving $k$ unchanged. Only three records per profile are needed in this counterexample. Allowing a noncentral kernel matters for this lower bound.

If at most $r$ tested directions span, they are a basis. A binary square rule equal to one on every basis member exists. Start with $q_0(x,z)=x\cdot z$, then add the unique linear functional that corrects the basis values. Inside the four-record group keep exactly the two representatives per profile satisfying $g^2=\epsilon^{q(\pi g)}$. The square rule makes this a subgroup with the same nontrivial commutator. For each tested direction $a$, its two retained representatives have square $\epsilon$, so the displayed lift restricts to this subgroup. This yields two records per profile.

A shorter diagnostic is possible if the commutator is already given. Two independent orthogonal directions $u,v$ and their sum cannot all have $q=1$. That three-flip obstruction alone does not imply the unrestricted minimum.

## 4. What this reduces in P5 and P6

The [v6 statement of P5 and P6](sources/THEORY.md#L53) supplies complex scalars and tensor composition. Here is the algebraic consequence of the minimum **after allowing rational linear combinations of records**. This last operation is an input. It can be performed formally, without interpreting a combination as an accessible state.

In the rational group algebra $\mathbb Q[G]$, form the two-sided ideal $I$ generated by all differences $gh-hg$. Every difference is zero or a unit times $1-\epsilon$, and a nonzero one exists. Consequently

$$I=e\mathbb Q[G],\qquad e=(1-\epsilon)/2,\qquad e^2=e.$$

This ideal has its own identity $e$. The central element $j=ec$ satisfies $j^2=e\epsilon=-e$. Thus $\mathbb Q(i)$ occurs internally. The alternative generator $c^{-1}$ reverses the sign of $j$. No orientation is selected.

The vectors $eg=(g-\epsilon g)/2$, one per pair $\{g,\epsilon g\}$, form a rational basis of $I$. Hence $\dim_{\mathbb Q(i)}I=4^m$. In a chosen symplectic basis the involutions $X_s,Z_s$ inside $I$ anticommute within each plane and commute across planes. On one plane send them to

$$X=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad Z=\begin{pmatrix}1&0\\0&-1\end{pmatrix}.$$

The four words $1,X,Z,XZ$ are independent and span the whole two-by-two matrix algebra. Products of plane words span $I$ by the normal form above. The dimensions agree, so multiplication gives

$$I\cong\bigotimes_{s=1}^m M_2(\mathbb Q(i))\cong M_{2^m}(\mathbb Q(i)).$$

Inversion of records extends to the algebra's adjoint, conjugating $j$ and fixing the basis involutions. Thus $Y_s=jX_sZ_s$ is a self-adjoint involution. For two cells the algebra is $M_4(\mathbb Q(i))$ and its smallest nonzero unital module has dimension four over $\mathbb Q(i)$, as seen from the four equivalent diagonal matrix units.

**What remains open.** No physical composition law, preferred division into subsystems, preparation space, positivity or probability rule follows from this algebra alone. There is also no inference that the original comparison table requires reversible records whose order matters. $V$ alone passes every relabeling test and forgets order. Even associativity and an order effect are insufficient without reversibility. The product $(x,a)(y,b)=(x+y,a)$ with a bit $a$ passes every flip and remembers order, yet uses two records per profile.

## 5. A shorter route if the original two involutions must survive

The record model in §2 allows a relabeling to have any representative. A stricter question is suggested by [the pair construction](sources/Quarter.lean#L13). Here we can supply its partner map directly from [the witnesses](input/minimum-recovery/witness/Family.lean#L53), without the ternary port law.

Take any active $d$. On its witnesses put $Jv=v+d$. On ordered pairs of witnesses use

$$X(u,v)=(v,u),\qquad Z(u,v)=(u,Jv),\qquad C(u,v)=(Ju,Jv).$$

Both $X$ and $Z$ undo themselves, yet

$$XZ(u,v)=(Jv,u),\qquad ZX(u,v)=(v,Ju),\qquad (XZ)^2=C\ne1.$$

Read the first output slot using the **same original probe** $v$. The readings are $B(v,Jv)=1$ and $B(v,v)=0$. This works even if $u=v$. [Lean checks both orders](Sign.lean#L186). The order effect is observable on pairs and vanishes upon identifying simultaneous partner reversal. Such a report is a chosen restriction on what is read. The full comparison algebra still distinguishes the underlying values.

These transformations generate eight operations. Each operation optionally swaps the slots and independently applies $J$ to either slot. They are distinct as functions since the arguments vary independently and $J$ is free. Simultaneous reversal is central. Modulo it the operations form a four-element plane, with the classes of $X,Z$ as a positive pair $x,z$ after identifying them with $x$ and $x+d$ for any witness $x$. This gives a local example of a noncommutative record group and a commutative report. The example alone does not imply liftability of every relabeling.

**A single equation forces a fourth root.** Ask for a group retaining these actual operations with the indicated projection. Lift $T_x$, which sends $z$ to $x+z$. The lifted image of $Z$ must be $kXZ$ for an invisible $k$, and must still square to one. If $k$ commutes with $XZ$, then

$$1=(kXZ)^2=k^2 C,\qquad k^2=C.$$

[Lean checks this calculation](Sign.lean#L212). Thus one can test precisely which extra availability would force the fourth root. The existing eight operations cannot perform that lift. Their invisible members $1,C$ both square to one.

**Sharp minimum for this stricter question.** Retaining the two specified involutions while lifting all flips costs four records per profile even for one cell. To exclude smaller kernels, for $|K|\le3$ conjugation has image of size at most two. Its kernel in the four-profile plane is nonzero and invariant, hence all of the plane. Thus $K$ is central and the equation applies. The construction in §2 with one cell contains the given eight operations as the subgroup with even last coordinate. The same reasoning forces centrality at size four too, since a group of order four cannot embed in an automorphism group of order one, two or six. This explains why the bare one-cell minimum $Q_8$ differs from the extension preserving the specified involutions. In $Q_8$ every lift of a nonzero profile has order four.

[A construction on larger witness families](Witness.md#L69) realizes the central square root on pairs. It changes some of the underlying comparisons.

**The remaining question is explicit.** Does the existing apparatus for admissible operations let a comparison flip be lifted while preserving multiplication and the specified paired operations? The witness identities provide the local order effect. A rule saying every relabeling can be implemented on histories still needs justification. It would be a new premise to ascribe that rule to bare otherness.

## Verification

* [Sign.lean](Sign.lean) imports the existing Lean algebra. It checks the equivalences and witness generation in §1, plus the order probe and correction calculation in §5. Run **bash check.sh** here with the worktree root as an optional first argument. The toolchain is Lean 4.36.0.
* [verify.py](verify.py) enumerates all binary square rules in ranks two and four. It checks the constructed groups, all products under both displayed lifts per active direction, and all triples for associativity.
* [threshold.py](threshold.py) checks the common-witness test set and smaller counterexample certificates for all 1,941 sets of at most four directions, enumerates five-test closures and checks the 64 two-cell matrices by exact arithmetic. Run both scripts with Python 3.9 or newer.
* [Replay log](checks.txt) records a local run. The general group, minimum-test and algebra proofs in §§2–4 are written arguments. The finite checks cover the indicated instances. They are not a Lean proof of those sections.
