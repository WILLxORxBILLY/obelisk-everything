# Can an exchange act on itself?

12 December 2026 · Obelisk

**The existing axiom forces an exact squaring identity on operations. It leaves a choice about which operations exist.** A rational system supports exchanges on operations and a reversible swap of acting with abstaining, yet it cannot halve that action. There is a sharp distinction between using a live input once and using it twice.

[Intrinsic proof](Tower.lean) · [Rational witness](Closure.lean#L161) · [Single-use lower bound](Bound.lean#L146) · [Two-use construction](Twice.lean) · [Verification log](check.txt)

## 1. What follows from the port axiom alone

Start with the [one exchange axiom](../axiom/Axiom.lean#L14) and three distinct ports $i,o,e$. Use $S_{ab}x$ for the table with the old convention $S_{aa}x=x$. The [existing partner theorem](../consequences/Partner.lean) gives

$$
 Jx=S_{io}\big(S_{e,S_{io}e}x\big).
$$

$J$ exchanges $i,o$, takes $e$ to $S_{io}e$, has no fixed port and undoes itself. Use the partner pair of $x$ to answer the same query $o$ each time. Put

$$
 M_x=S_{x,Jx},\qquad E(x)=M_x o,\qquad T_x=M_x M_o.
$$

These are abbreviations for table evaluations. Composition runs from right to left. $M_x$ fixes both its anchors and commutes with $J$ by transport. It follows directly that

$$
 \boxed{T_e=J,\qquad T_x o=E(x),\qquad T_x T_x=T_{E(x)}.}
$$

For the last identity, conjugate the fixed exchange $M_o$ by $M_x$. The new anchors are $M_x o$ and $M_x Jo=J M_x o$. Therefore $M_x M_o M_x=M_{E(x)}$. Append $M_o$ to both sides. This is a statement about the action on **every** port. No field, linearity, angle, norm, probability or external time parameter enters. [Tower.lean](Tower.lean#L38) imports the original axiom and proves it.

Consequently, a way to answer $e$ from a partner pair gives an action carrying $o$ to $e$ whose square is $J$. A way to answer its input from another partner pair halves the action again. The operation $T_x$ identifies precisely the two partners $x,Jx$, since its product with $M_o$ recovers the exchange with that exact fixed pair.

### A proposed additional rule

> Any answer to the fixed query obtained with the shared anchor can also be obtained with a pair of partners.

$$
 \boxed{\qquad\forall x\ \exists y\qquad S_{i,x}o=S_{y,Jy}o.\qquad} \tag{R}
$$

The only operation in (R), after expanding $J$, is the original $S$. Apply the rule at a specified frame, or universally over distinct triples if every frame is to have it.

Why this works follows from the [old center lemma](../universal/Carry.lean). Every $v\ne i$ can be written as $S_{i,x}o$ for a suitable $x$. The missing $i$ is already $E(e)$. Thus (R) is exactly surjectivity of $E$. It is an extra existence statement. No converse from the existence of a single chain to surjectivity is assumed.

Pick $u_0=e$ and take $E(u_{n+1})=u_n$. Put $R_n=T_{u_n}$. The identity gives

$$
 R_0=J,\quad R_1 o=e,\quad R_{n+1}^2=R_n,\quad
 R_n^{2^n}=J,\quad R_n^{2^{n+1}}=\mathrm{id}.
$$

Because $J$ has no fixed points, the exact period of every port under $R_n$ is $2^{n+1}$. [The Lean proof](Tower.lean#L104) constructs the chain by choice and checks the displayed equalities and nonidentity. The period statement follows since every proper divisor of $2^{n+1}$ divides $2^n$. This supplies neither a preferred branch nor an elapsed duration.

## 2. A countermodel to automatic subdivision

Interpret the operations about a common axis as ports on a projective line over an ordered field $K$. Use nonzero pairs $[a:b]$ up to common nonzero scale. Composition is the multiplication of $a+b\mathbf i$ with $\mathbf i^2=-1$ followed by forgetting the scale. Here $\mathbf i$ is an algebraic unit, distinct from the port $i$. For this interpretation set

$$
 o=[1:0],\qquad i=[0:1],\qquad e=[1:1].
$$

In slope notation these ports are $0,\infty,1$. $o$ means stay. Multiplication by $e$ is the quarter-turn $F$ on the earlier response frame, since conjugating by the quaternion $1+A$ sends $B$ to $C$ and $C$ to $-B$. Multiplication by $i$ is the partner map $J$. [The earlier analysis](../bisection/README.md) describes the response representation. This is a model of the same-axis part of the problem.

For the original ternary operation use the involution obtained by sending the two distinct anchors to $\infty,0$, negating the probe and undoing the change of frame. Every projective transformation preserving the unordered reference pair is a scaling or scaled inversion. Both commute with negation. The operation is well defined and is transported by every projective change of frame.

**Why the full original sentence holds.** Normalize the common anchor to $\infty$, the other two to $0,t$. Then the two exchanges send a finite $z$ to $-z$ and $2t-z$. At $t\ne0$, each admissible sample is $0$ or $x^2/(2t)$. At $t=0$ the only allowed sample is zero. For samples $p,q$, the two offsets subtract $p$ and add $q$. Transport cancels the inner test using its involutivity. The finite comparison reduces to $z-p-2t=z+q$. For $t\ne0$ multiplication by $2t$ would give $(2t)^2$ plus two squares equal to zero, impossible. At infinity the comparison always succeeds. This is the original biconditional. [Models.lean](../axiom/Models.lean) verifies the normalized calculation. The change of frame is the written argument above.

The same table now acts on operations. Both multiplication by any port and inversion are projective transformations. They preserve every exchange. In particular the two maps

$$
 L_e(z)=ez,\qquad W_e(z)=ez^{-1}
$$

are exact symmetries. $W_e$ is involutive and exchanges stay with act. For a finite slope $t$,

$$
 L_e(t)=\frac{1+t}{1-t},\qquad W_e(t)=\frac{1-t}{1+t}.
$$

A fixed operation of $W_e$ is precisely a square root of $e$. In this model,

$$
 J[a:b]=[-b:a],\qquad E([a:b])=[a^2-b^2:2ab],\qquad T_x(z)=x^2z.
$$

In particular $E(x)=e$ requires $(t+1)^2=2$, and infinity replies with $o$. Over $\mathbb Q$ this is impossible. Thus even a swap preserving the whole table, commuting with $J$ and exchanging the right endpoints can lack a fixed operation. Reapplying the same universal table identities cannot supply the missing witness. [Field.lean](Field.lean) checks the pole, fixed-operation and square-root tests.

The rational model even retains the older four names when required only on triples with distinct names. Reduce a primitive integer representative modulo three, giving one of four projective directions. For anchors of distinct reductions the change-of-basis determinant is invertible modulo three. The reduced harmonic exchange fixes those two names and trades the other two. Extending this global coloring to a field containing $\sqrt2$ is obstructed by [the earlier argument](../universal/README.md#why-the-charge-readout-has-to-be-treated-carefully-over-the-reals). The operational construction needs no such global coloring.

## 3. What it means for replies to inherit exchange

A more local condition uses only replies already obtained from partner pairs.

$$
 \boxed{\quad\forall x,y\ \exists z\qquad S_{i,E(x)}E(y)=E(z).\quad} \tag{C}
$$

It asks for closure at just one fixed anchor. **In the harmonic model this is necessary and sufficient for every operation to have an exact half.** In particular, asking that the entire family of replies support the original inherited ternary operation suffices, since $i=E(e)$.

Here is why one more exchange already covers the whole line. For $t\ne0$ put $g(t)=(1-t^2)/(2t)$. This is the reply of the projective port $[1+t:1-t]$. But

$$
 S_{\infty,g(2t)}g(t)=2g(2t)-g(t)=-3t/2.
$$

Every finite nonzero target occurs by taking $t=-2\,\mathrm{target}/3$. The two remaining targets are immediate using replies $0,\infty$. Thus (C) is equivalent to (R) here. [Closure.lean](Closure.lean#L112) verifies the entire argument over an arbitrary ordered field. The implication from (C) to (R) in abstract exchange systems without such a representation remains open in this work.

**An explicit failure of inheritance.** Over the rationals,

$$
 E(-7)=7/24,\qquad E(5)=-5/12,\qquad S_{\infty,7/24}(-5/12)=1.
$$

The old table returns $1$. No partner pair can return $1$ to the same query. [Lean verifies this collision](Closure.lean#L161) for all possible candidate ports.

For any nonzero $[a:b]$, a finite half has slope $t$ satisfying $b(1-t^2)=2at$. If $b\ne0$ this is equivalent to $(a+bt)^2=a^2+b^2$. The identity case $b=0$ has the half $o$. Therefore universal subdivision is equivalent to every sum of two squares being a square in $K$, the Pythagorean field condition. [Split.lean](Split.lean) proves the corresponding statement for real subfields. The field is a way to check the condition, absent from the port sentences (R) and (C).

## 4. Why one live input matters

Consider a different meaning of recursion. Must the swap $W_g$ or the composition map $L_g$ be computable **by the original table using the argument just once**? The program is a finite expression in $S$ with arbitrary fixed ports as constants. Count occurrences in the expanded expression. Branching on equality, external memory, ancillas and extra primitives are outside this program model.

| Task on the rational operation line | Fewest occurrences of the live argument |
|---|---:|
| Implement $L_e$, composition by the quarter-turn | 2 |
| Implement $W_e$, the involution swapping stay and act | 2 |
| Find a fixed port of $W_e$ | No such rational port |

**Why one occurrence forces a half.** In a reversible one-occurrence term the live input must stay in the probe position. At the first use as an anchor, the map $x\mapsto S_{x,b}c$ identifies $b$ with $c$ when they differ. When they coincide it is constant. All earlier probe operations are bijections. No subsequent deterministic operation can undo the collision. Therefore the entire term is a word of fixed-anchor exchanges. [Linear.lean](Linear.lean) proves this for arbitrary ports under the diagonal, anchor, symmetry and involution laws.

An elementary exchange in the harmonic model is conjugate to the matrix with diagonal $1,-1$. Its determinant is minus a square in any representative. A skipped step has square determinant. Thus the absolute determinant of every word is a square, a property unchanged by rescaling its matrix.

For $g=[a:b]$ the composition and swap matrices are

$$
 L_g=\begin{pmatrix}a&-b\\ b&a\end{pmatrix},\qquad
 W_g=\begin{pmatrix}a&b\\ b&-a\end{pmatrix}.
$$

Both have absolute determinant $a^2+b^2$. Thus either implementation with one occurrence implies an available half in the field model. Conversely if $x^2=g$, then $W_g=M_x$ and $L_g=M_x M_o$. One occurrence suffices in each case, using $x$ as a fixed port. The equivalence concerns existence, without an algorithm for discovering the constant $x$.

[Word.lean](Word.lean#L120) proves the matrix equivalences. The connection to projective actions holds because an invertible map fixing $0,\infty,1$ is scalar. [Bound.lean](Bound.lean#L146) checks the lower bound on the actual rational table by following the images of precisely those three test ports under any candidate word.

**Why two occurrences suffice.** Abbreviate $r_c(z)=S_{\infty,c}z$ and $j_c(z)=S_{c,-c}z$. On the rational line these are reflection $2c-z$ and reciprocal $c^2/z$, with the projective pole convention. Use

$$
 D(z)=r_0\big(S_{\infty,z}(j_2(j_1(z)))\big).
$$

One copy of the argument supplies an anchor and the other supplies a probe. The inner reciprocals give $4z$, and the two reflections give $2z$. At infinity the equal-anchor convention returns infinity as required. Now

$$
 L_e=r_{-1/2}\,r_0\,D\,j_1\,r_{1/2},\qquad W_e=L_e\,r_0.
$$

The constants are generated by the initial frame. $2=S_{\infty,1}0$, $1/2=S_{0,1}\infty$, and $r_0$ gives their negatives. [Twice.lean](Twice.lean), [Concrete.lean](Concrete.lean) and [Inverse.lean](Inverse.lean) verify the formulas on the whole line and their injectivity. Using a classical port twice in a term is a syntactic operation. No copying of an unknown quantum state has been assumed.

## 5. Scope and replay

There are three distinct conclusions.

1. The squaring identity for $T$ is intrinsic to the existing axiom. Rule (R) suffices for an infinite tower on abstract ports.
2. In the harmonic operation model, closure of partner replies under one shared-anchor exchange is equivalent to universal subdivision. A specified gate can be halved exactly when its swap can be expressed with one live input.
3. Mere table symmetry and ordinary term expressibility allow the rational counterexample. Inferring coherent physical control would require an operational reason for one of the stronger requirements. Neither a time scale nor a quantum superposition device follows from this calculation.

The [clean log](check.txt) covers ten new Lean modules and twelve prior modules with warnings as errors. The rational model's general change of frame, its four-color interpretation and the physical reading are written arguments. [Independent exact checks](verify.py) include all pole cases and 3,840 triples. The bounds on word length and rational preimages are theorems with no finite search cutoff.

Run in this directory with Python 3. The Lean replay requires the prebuilt Obelisk v6 checkout and Mathlib dependencies at the commit in the log. Compiled files go to a fresh temporary directory.

    python3 verify.py
    bash check.sh /path/to/obelisk-v6
    shasum -a 256 -c SHA256SUMS

