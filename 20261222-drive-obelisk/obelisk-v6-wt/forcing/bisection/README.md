# Must an exchange admit its own subdivision?

12 December 2026 · Obelisk

**No. There is exactly one possible nontrivial binary obstruction on the relevant controls.** It can persist even when every single-qubit rotation can be approximated arbitrarily well. A separate exchange symmetry gives a way to produce exact halves, conditional on the availability of a coherent operation.

[Binary theorem](Bit.lean) · [Reversals](Orbit.lean) · [Finite words](Word.lean) · [Swap construction](Swap.lean) · [Replay](check.txt)

## What the test uses

Take the signed exchange $F$ from the [dynamics calculation](../dynamics/README.md). One application fixes $A$, takes $B$ to $C$, and takes $C$ to $-B$. Its fourth power is the identity and its square is nontrivial. Write $G$ for the second exchange, which takes $A$ to $B$, takes $B$ to $-A$, and fixes $C$.

Assume the available reversible actions form a subgroup $H$ of proper rotations of the response frame and include $F,G$. Availability means exact implementation on **every input**. This is already the real signed representation. The original [port law](../axiom/README.md) by itself specifies no physical catalog of operations. In this note a statement is forced if it holds in every model satisfying the stated assumptions.

Use only those available operations that commute with $F$ and eventually return to the identity under repetition. Call this set $K$. No candidate root is lost. If $R^2=F$, then $RF=FR$ and $R^8=1$. The same holds with a sufficiently high power for every deeper root.

The following is the combinatorial input to the proof. Each pair in $K$ consists of powers of a common member of $K$. Indeed, commuting with $F$ forces a proper rotation to fix the signed axis $A$. Reversing that axis would conjugate $F$ to its inverse. Two rotations of that axis of finite orders $m,n$ lie in the cyclic group of planar $mn$-th roots of unity. The subgroup they generate is cyclic, so a generator is available. This also proves $K$ is a commutative group. The abstract lemma [CyclicPairs](Bit.lean) does not require a numerical representation.

## The complete binary test

A binary label respects composition if $b(xy)=b(x)\mathbin{\mathrm{XOR}}b(y)$. No continuity, physical readout or computability of the label is assumed.

| Desired result | Necessary and sufficient condition |
|---|---|
| One exact repeatable half of $F$ | Every such label on $K$ vanishes on $F$ |
| A coherent sequence of halves of $F$ at every depth | Every such label on $K$ vanishes everywhere |

**Proof for one half.** A repeated operation has zero label because identical bits cancel. To prove the converse, mark squares zero and all other elements one. Multiplying by a square preserves the marking, by cancellation. Two nonsquares are powers of a common generator. Each exponent must be odd, since an even exponent would exhibit a square. Their product has even exponent and is a square. Thus the marking obeys the binary law. If $F$ lacks a half, this very label detects it.

The nonzero label is unique when it exists. If one nonsquare has label one, its product with every other nonsquare is a square, forcing them all to have label one. The proof uses no search over histories. [Lean proves existence, uniqueness and both equivalences](Bit.lean).

**An independent way to read the bit from cycles.** For a finite cycle $x$, let $v(x)$ be the number of factors of two in its least return period. Write $M$ for the supremum of these values over $K$. If bounded, it is attained. Raising an element to the odd part of its period gives a cycle of period $2^{v(x)}$. Rotations of a fixed axis have just one subgroup of each finite order. Therefore

$$
\boxed{\quad\text{maximum exact halving depth of } F=M-2\quad}
$$

with infinite depth when $M$ is unbounded. Indeed a depth-$j$ root of $F$ has order $2^{j+2}$, and the cyclic subgroup of that order contains such a root. For finite $M$, label precisely the elements with $v(x)=M$ by one. They cannot be squares. Any element with smaller value has a half in the cyclic group it generates with a member attaining $M$. In this larger cyclic group it is an even power.

If arbitrarily deep roots of $F$ exist, the same argument gives a half of every element of $K$. Choosing successive halves gives a coherent chain. No prior compatibility between the separate witnesses at each depth is needed. [The formal proof](Bit.lean) uses finite return, the common-generator property and the order of $F$ directly.

In particular, a fourth-order cycle with no eighth-order cycle gives the first obstruction. An eighth-order cycle with no sixteenth-order cycle permits the first half but stops the second. The [finite checks](verify.py) test every pair of elements for the 64 cyclic orders divisible by four through 256. The proof has no cutoff.

## The same test without binary labels

Let $P=GF^2G^{-1}$. It fixes $B$ and reverses $A,C$. The operation $FP$ reverses $A$ and swaps $B,C$. Both are involutions. Conjugation by $P$ inverts each $x\in K$. Consequently

$$
 xPx^{-1}=x^2P,\qquad
 \boxed{\quad xPx^{-1}=FP\ \Longleftrightarrow\ x^2=F.\quad}
$$

Thus it suffices to carry one existing reversal into the other **while preserving the exchange**. The same witness performs the half-step. At every depth the equivalent condition is that conjugation by $K$ can carry any member of $KP$ to any other. [Orbit.lean](Orbit.lean) proves the general group identities.

A direct operational version requires a proper rotation fixing $A$ and carrying $B$ to a response fixed by $FP$. That response lies on the line spanned by $B+C$. Proper orientation then determines the image of $C$. Either sign works. Dropping the fixed-axis condition breaks the implication, as the example below shows.

## A positive construction using exchange symmetry

In the real quaternion lift use $AB=C$, $BC=A$, $CA=B$ and $A^2=B^2=C^2=-1$. A unit lift $U$ acts by $q\mapsto UqU^{-1}$. Real nonzero overall scaling has no effect on this action.

**Additional operational premise.** Suppose the two equally calibrated lifts for stay and act can be combined coherently into one executable reversible operation. Its nonzero coefficient pair is unchanged up to a common nonzero factor when the two inputs are interchanged. This is a claim about the allowed controls. A random choice between the inputs does not implement it.

Write the combination as $a\,1+b\,U$ with real coefficients, for a nonidentity action. Interchanging the inputs gives $(b,a)=c(a,b)$. Swapping twice gives $c^2=1$, so the only possibilities up to scale are $1+U$ and $1-U$. Neither vanishes for $U\ne\pm1$. The unit identity $U+U^{-1}=2\operatorname{Re}U$ gives

$$
 (1+U)^2=(2+2\operatorname{Re}U)U,\qquad
 (1-U)^2=-(2-2\operatorname{Re}U)U .
$$

**Both choices implement a half-step.** The central minus sign disappears under conjugation. Swapping the sign of the original lift exchanges the two choices. The equality of coefficient magnitudes was deduced from swap symmetry once the unit representatives and the linear combination were available. [Swap.lean](Swap.lean) verifies this result. Conversely, for $F$ these two lines exhaust the proper roots, by the [root classification](../dynamics/Roots.lean). Availability of a swap-invariant line is an exact reformulation in this setting.

If the construction is available after each step, iteration gives indefinite subdivision. In particular, starting at $U=(1+A)/\sqrt2$ and normalizing $1+U$ at every stage selects the branch with positive transverse contrast. [Sum.lean](Sum.lean) verifies the normalized root, its converse for positive scalar part, and iteration under the indicated closure rule. The choice of branch and the ability to prepare coherent equal-scale lifts are separate from the port axiom.

## What the existing finite records already give

Use the [older integer prescriptions](../reduction/Records.lean) $H_0,X,Z$, where $H_0$ denotes the earlier $H$, $X$ is `swap` and $Z$ is `second`. On a signed collection $v=(a,b,s,t)$ these are

$$
 H_0v=(-s-t,t-s,a+b,a-b),\quad Xv=(b,a,s,-t),\quad Zv=(a,-b,t,s).
$$

Form $M_Xv=v+H_0Xv$ and $M_Zv=v+H_0Zv$. The inverse recipes with minus in place of plus return three copies when composed with their corresponding forward move. Their normalized actions are reversible if uniform copying is ignored in the reading. These are substitutions on a formal record. Executing their induced actions on arbitrary physical inputs is an additional assumption.

Let $n=a^2+b^2+s^2+t^2$, $x=2ab+s^2-t^2$, $z=a^2-b^2+2st$, $y=a(s-t)-b(s+t)$. The normalized frame for a nonzero collection is $(x,z,\sqrt2 y)/n$ in order $A,B,C$. [Records.lean](Records.lean) gives $x^2+z^2+2y^2=n^2$ and the two changes

$$
 (n,x,z,y)\ \longmapsto\
 \begin{cases}
 (3n,3x,-z-4y,2z-y)& M_X,\\
 (3n,-x+4y,3z,-2x-y)& M_Z .
 \end{cases}
$$

**Approximation.** The first normalized action rotates around $A$, the second around $B$. Their transverse rotation matrices have trace $-2/3$. For either one, three times its transverse matrix has trace $-2$ and determinant $9$. The traces of powers of that scaled matrix satisfy $p_0=2$, $p_1=-2$ and $p_{j+2}=-2p_{j+1}-9p_j$. Every positive-index term is one modulo three. A return would require $p_j=2\cdot 3^j$, which is impossible. [Infinite.lean](Infinite.lean) also proves nonreturn directly for the scores.

Powers of each rotation approximate its entire axis circle. Partition that circle into arbitrarily short arcs. Two distinct powers land in the same arc and their quotient gives an arbitrarily small nonzero step. Successive multiples approximate any point. The two perpendicular circles generate all proper rotations, since a turn about $B$ followed by one about $A$ can carry $A$ to any unit direction, leaving a turn about $A$ on the input side to finish the frame.

**Exact obstruction even after adding the original exchanges.** Use the combined alphabet $F,G,M_X,M_Z$ and their inverses on the real frame. Every entry of every finite word belongs to

$$
 D=\{(a+b\sqrt2)/3^n\mid a,b\in\mathbb Z,\ n\ge0\}.
$$

Products and sums stay there. A square root of $F$ would have an entry $c$ satisfying $c^2=1/2$. This would put $1/2$ in $D$, impossible because irrationality forces $b=0$ and $3^n$ is odd. [Parity.lean](Parity.lean) and [Word.lean](Word.lean) prove this for arbitrary word length, including the eight letters themselves.

The obstruction has a discrete description. Reduce entries by sending $\sqrt2$ to zero and odd denominators to one in the two-element field. Both record moves become the identity. Both signed exchanges become transpositions. The parity of the induced permutation is a well-defined binary label on these controls, and $F$ is odd. Take permutation parity after reduction, since the two signs of a determinant coincide in characteristic two.

For an explicit approximation, $F^2M_X^{104}$ differs from the positive half by less than $1/1000$ on **every** unit input in Euclidean response norm. Both fix $A$, so their difference on $B$ gives the maximum. Starting at $(z,y,n)=(1,0,1)$, the squared error after the 104 moves and $F^2$ is $2+(\sqrt2 z+2y)/n$. [The checker](verify.py) proves the bound by integer comparison. The error measure belongs to this derived representation. It plays no role in the binary test.

## Why exact midpoint preparation can mislead

Let $L=\mathbb Q(\sqrt2)$ and let $H_0'$ consist of conjugations by unit quaternions whose coefficients all lie in $L$. Products and inversion preserve this condition. The lifts $(1+A)/\sqrt2,(1+C)/\sqrt2$ give $F,G$. The following additional unit quaternion is allowed,

$$
 v=\frac{(2+\sqrt2)+\sqrt2 A+\sqrt2 B+(2-\sqrt2)C}{4}.
$$

Its action $V$ carries $B$ exactly to $(B+C)/\sqrt2$. Hence $VPV^{-1}=FP$. But $V$ moves $A$. For **every** binary label on the full group, applying the label to this conjugacy gives $b(P)=b(F)+b(P)$ modulo two. Every global label misses $F$.

Nevertheless the group contains neither half. A proper root has transverse diagonal entry $c=\pm1/\sqrt2$. For a unit quaternion giving that rotation, its scalar coefficient $w$ satisfies $4w^2=1+\operatorname{tr}R=2+2c$. Thus

$$
 w^2=(2\pm\sqrt2)/4.
$$

Multiplying by the field conjugate gives $1/8$. If $w$ lay in $L$, this would be the square of the rational number $w\bar w$, where the bar here flips $\sqrt2$. The exponent of two in $1/8$ is odd, so this is impossible. [Exact arithmetic](verify.py) checks the action, conjugacy and both signs. $V$ lies outside the 24 signed controls, so this group is also dense by the result below.

For comparison, the group of **all** proper rotation matrices with entries in $L$ contains both first halves. It has no fourth root of $F$. Squaring a fourth root gives one of the first halves. The double-angle identity forces its transverse diagonal entry to have square $(2\pm\sqrt2)/4$, excluded by the same calculation. Thus the two binary tests genuinely differ.

## How little forces approximation

**Within the proper rotation representation, any one available operation outside the 24 signed permutations already forces density.** This sharpens the sufficient half-step criterion. It is a consequence of standard rotation-group theory. Compare [Etingof, Groups Around Us, §10](https://math.mit.edu/~etingof/groups.pdf#page=22) for the finite-group counting argument.

Here is the short proof for this frame. Assume first that $H$ is finite of order $N$. Count pairs of a nonidentity rotation and a unit vector it fixes. Each such rotation contributes two fixed points. An orbit of $r_i$ points with stabilizer order $k_i\ge2$ contributes $r_i(k_i-1)=N-r_i$. Thus $\sum_i(N-r_i)=2N-2$. Each term is at least $N/2$, so there are at most three orbits. One is impossible. Two would give a total of just two points, whereas the orbit of $A$ contains all six signed axes.

For three orbits write their sizes as $r,a,b$ and stabilizer orders as $k,l,m$ with $r$ for the orbit of $A$ and $l\le m$. Then $r+a+b=N+2$, $rk=al=bm=N$, $r\ge6$, and $4$ divides $k$ since the stabilizer contains $F$. If $l\ge3$ the sizes sum to at most $N/4+2N/3$. With $l=2$, having $m=2$ would give $r=2$, and $m\ge4$ gives a sum at most $N$. Thus $m=3$. With $k\ge8$ the sum is at most $N/8+N/2+N/3$. Hence $k=4$, forcing $N=24$. [Counting.lean](Counting.lean) verifies this last arithmetic deduction. The group already contains the 24 signed permutations, so a single new rotation makes it infinite.

In an infinite subgroup, compactness gives distinct rotations with quotients tending to the identity. Choose a subsequence of those nonidentity quotients with axes converging to a unit vector $u$ and positive angles tending to zero. Taking integer powers with angles approaching any fixed angle puts the entire $u$-circle in the closure. Conjugating by the signed permutations supplies circles about axes spanning three dimensions. Indeed, adding $u$ to its half-turn about a coordinate with nonzero component isolates that coordinate, and the exchanges move it to all the others. Multiplying three such circle motions with linearly independent axes has full-rank derivative at the identity. The inverse function theorem gives an open neighborhood there. The closure is an open subgroup of the connected rotation group, hence the whole group. This proof includes infinite groups without assuming a particular infinite-order generator.

## A limit on finite instruction sets

A finite list of fixed real rotation matrices under composition and inversion **cannot** supply an infinite tower of exact halves of $F$. Let $E$ be the field generated over $\mathbb Q$ by their entries and $i$. Choose a maximal algebraically independent sublist $T$ from these finitely many generators. The remaining generators are algebraic over $\mathbb Q(T)$, so $[E:\mathbb Q(T)]$ is finite. For any algebraic number $\alpha$ in $E$, its degree over $\mathbb Q$ is at most this bound. Indeed $T$ stays algebraically independent over the finite extension $\mathbb Q(\alpha)$, so adjoining $T$ preserves the degree of $\alpha$. Equivalently, clear denominators in any proposed shorter relation and compare polynomial coefficients in $T$.

A depth-$j$ root commutes with $F$. Its transverse multiplier $c+is$ belongs to $E$ and has order $2^{j+2}$. Its degree is $2^{j+1}$, since $X^{2^{j+1}}+1$ becomes Eisenstein at two after $X\mapsto X+1$. All interior coefficients are even by repeated squaring modulo two, and the constant is two. The degrees eventually exceed the bound. This rules out an infinite exact tower from fixed finite gates alone. A single rule for constructing new gates can go beyond that restriction.

## Verification and scope

The nine Lean files prove the abstract binary and orbit theorems, the arithmetic count, the record identities, the nonreturn recurrences, the obstruction for arbitrary words in the combined alphabet, and the coherent construction. The application to rotations, the density arguments, field arguments and the interpretation of physical availability are written proofs. The numerical bounds and example matrices have independent exact checks. No assumption of time, a preferred duration, multi-qubit interaction or an experimentally realized coherent combiner follows from these results.

[Verification log](check.txt) · [Exact checker](verify.py) · [Replay script](check.sh)

Run in this directory with Python 3 and SymPy, tested with 1.14.0. The Lean replay uses a prebuilt Obelisk v6 checkout with its Mathlib dependencies at the commit recorded in the log. It writes compiled modules to a temporary directory and treats warnings as errors.

    python3 verify.py
    bash check.sh /path/to/obelisk-v6
    shasum -a 256 -c SHA256SUMS

