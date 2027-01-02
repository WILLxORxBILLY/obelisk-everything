# From three encounters to a signed knot

[Session synthesis](README.md) · [Interactive calculation](index.html) · [Exact verification](verify.log) · [Measurement costs](queries.log)

**New deduction for this synthesis.** The last experiment in the session singles out a two-place response if a particular three-contact trial succeeds. Use that same trial and its time-reversed schedule as two composite instructions. They have quaternion composition. The four possible values of a **single** current charge are never being used as an eight-state machine here. Three occupied sites supply the state, and fewer sites are insufficient in this model. Closing the sites against their inputs makes the central difference observable.

The statement is conditional on a deterministic, local, renaming-equivariant two-output law, ordered adjacent contacts on three active sites and the successful trial. The closure needs an input-output comparison or an equivalent ability to count consistent assignments. All proofs below concern exact algebra. No physical measurement, uniqueness of a physical encoding or publication priority is claimed.

## 1. One observed triangle determines the active law

In the four-charge table let $a,b,c$ be active and let the neutral charge be silent. Use $\ell$ and $r$ for contacts on places 12 and 23, read chronologically. Start with $(a,a,b)$. The extra datum is that after $\ell rr$ all three comparisons are positive.

Every permutation of the active names preserves the table. Consequently equal inputs $(a,a)$ can produce only entries in $\{0,a\}$. The first output stays at place one and must be active. A second output of zero would confine the right pair to $\{0,b\}$ forever. Thus equal active inputs are unchanged. An analogous argument rules out a zero or equal right pair after the first $r$. On a distinct active pair $(x,y)$, write $z$ for the third. The six possibilities are $(x,y),(y,x),(x,z),(z,y),(y,z),(z,x)$. On squaring, the first four restore $(x,y)$, the fifth gives $(z,x)$, and the sixth gives $(y,z)$. Only the last completes the triangle. This recovers the [earlier test](../higher-frontier-dec18/encounter/Pair.md) without assuming invertibility.

Give the **three active colors only** the temporary coordinates $0,1,2$ in $\mathbb F_3$. Here color 0 is active. It is unrelated to the neutral charge. The selected rule is now

$$F(x,y)=(2x-y,x).$$

Indeed $2x-y=-x-y$ in this field. It gives the remaining color for unequal inputs and returns $x$ for equal ones. Every change of color names is affine, so this formula has assumed no preferred color. This is exactly the inverse crossing convention in the Fox coloring representation. [Goh, Jeong, Oh and Yoo, `2](https://arxiv.org/pdf/2608.29046#page=3). Mirroring both generators conjugates the difference matrices by a diagonal reflection and leaves the fixed counts unchanged.

## 2. The extra state is in the three sites

Set $k=x-y+z$, $u=x-y$, $v=y-z$. These are invertible coordinates since $(x,y,z)=(k+v,k-u+v,k-u)$. The first coordinate is conserved. On the row vector $(u,v)$ the two contact matrices, in chronological product order, are

$$
M_\ell=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
M_r=\begin{pmatrix}1&0\\-1&1\end{pmatrix}.
$$

Thus $\ell$ adds $u$ to $v$, and $r$ subtracts $v$ from $u$. Both cube to identity. Direct multiplication gives $M_{\ell r\ell}=M_{r\ell r}$ and $M_{(\ell r)^3}=-I$. The two elementary shears generate $SL(2,3)$ by elimination. There are eight choices of a nonzero first row and three choices of the second row with determinant one, hence 24 matrices.

For each $k$ there are eight nonconstant triples. All pair comparisons within one triple detect only the zero pattern of $u,v,u+v$. These are the four lines through zero in $\mathbb F_3^2$, with the fourth corresponding to no equality. Thus the record identifies $(u,v)$ with $(-u,-v)$, even with all later contacts. The two triples are related by reflecting every color about $k$. For the sample seed the reflection sends $(a,a,b)$ to $(c,c,b)$. Both share the comparison pattern 011 in the order 12,13,23.

The sign has a concrete location. It is the difference between the two nonzero vectors on one line. The experiment still has to be able to see it.

## 3. The very test that selects the rule generates the quaternion action

Write $P=\ell rr$, $Q=rr\ell$, and $T=(\ell r)^3$. The schedule of $Q$ reverses the letters of $P$. It does **not** invert the individual contacts. Multiplication modulo three gives

$$
 M_P=\begin{pmatrix}2&1\\1&1\end{pmatrix},\qquad
 M_Q=\begin{pmatrix}1&1\\1&2\end{pmatrix},\qquad
 M_{PQ}=\begin{pmatrix}0&1\\2&0\end{pmatrix}.
$$

Their squares are all $-I$. Also $M_{QP}=-M_{PQ}$. The eight elements $\pm I,\pm M_P,\pm M_Q,\pm M_{PQ}$ are distinct and closed. No nonidentity element fixes a nonzero difference vector. A noncentral element would also fix it on squaring, which is impossible for $-I$. Thus the action on each fixed-$k$ nonconstant orbit is free and transitive.

This subgroup is intrinsic to the matrix image. Its six noncentral members exhaust the trace-zero determinant-one matrices over $\mathbb F_3$ by counting $bc=-1-a^2$ in a matrix with diagonal $a,-a$. Together with $\pm I$ they constitute a normal subgroup of index three. The quotient is cyclic, and the two conjugate elementary generators have the same image in it. Hence precisely the positive words of length divisible by three land in this subgroup. This also proves that three is the shortest possible positive length for a contact word squaring to $-I$.

**Minimal resources in this model.** One occupied place admits no pair contact. With two active places the only operations are the contact and, if the order of inputs can be reversed, its reflected operation. On the three active colors that reflection is its inverse. Their words form a cyclic group of order three. Even granting the swap of places separately gives at most the six-element dihedral group, since the swap inverts the contact. A readout of these effects cannot produce eight distinct futures. Three places suffice above. A single repeated color on all sites is fixed throughout, whereas two initially distinct colors in the seed $aab$ suffice. This proves the three-site and two-initial-color minima for the stated active law with no auxiliary memory. The carrier still has three available active values.

### What reads the sign?

Let $C(w)$ be the number of assignments of active colors to the input sites that close against their corresponding outputs. This is the ordinary fixed-point count

$$ C(w)=3\cdot 3^{\dim\ker(M_w-I)}\in\{3,9,27\}. $$

The leading factor counts $k$. This is an integer count of colorings. It is a different observable from a Jones intensity. On $P,Q$ words, $C$ equals 27 only for identity and 3 elsewhere. For two different effects, appending a positive word realizing the first inverse gives 27 for the first and 3 for the other. Therefore all eight effects are distinguishable as futures. A single reproducible nonconstant seed and a test for pointwise return suffice on this subgroup. Constant seeds fail.

| Trial | Result on the seed $aab$ | Internal comparisons | $C$ |
|---|---|---|---:|
| Idle | $aab$ | 011 | 27 |
| $P$ | $abc$ | 111 | 3 |
| $Q$ | $cac$ | 101 | 3 |
| $PP,QQ,PQPQ$ | $ccb$ | 011 | 3 |
| $QPPQ$ or $PPPP$ | $aab$ | 011 | 27 |

These operators satisfy the session's common double, return and detectable difference. Order becomes visible at the sharp four-instruction witness $PQPQ$ versus $QPPQ$ with this return detector. The common double occurs for **composites**. The earlier trial on elementary $\ell,r$ still fails, since $\ell^2$ fixes $aab$ and $r^2$ sends it to $abc$.

The terminal triangle test itself uses a weaker instrument than $C$. One must still identify an input with its corresponding output, or have an equivalent closure test. Under an instrument restricted to comparisons **within** each final triple, the very same dynamics have only four futures on this orbit.

## 4. The same words at the Ising root

Use the session's [writhe-corrected Jones convention](../higher-frontier-dec18/Proof.md), with $i^2=j^2=-1$, $ij=-ji=\mathbf{k}$ in the real quaternions. Write $U_\ell=-(1+i)/\sqrt2$, $U_r=-(1+j)/\sqrt2$ and $J(w)=2\,\mathrm{Re}(U_w)$ on three strands. The group background is the finite braid image described by [Franko, Rowell and Wang, ``4–5](https://arxiv.org/pdf/math/0503435#page=11). The convention and scalar readout are fixed here explicitly.

Then $U_P=-(j+\mathbf{k})/\sqrt2$, $U_Q=(-j+\mathbf{k})/\sqrt2$ and $U_{PQ}=-i$. All three square to $-1=U_T$. The same eight-element multiplication table holds in both representations on these words. The equalities are equalities of actions in the specified images. No equality of arbitrary underlying braids is inferred.

If each instruction must also restore the strand permutation, use instead

$$ A=\ell^2r^4,\qquad B=\ell^4r^2. $$

The color matrices are $M_A=-M_Q$ and $M_B=M_P$. The signed images are $U_A=-i$, $U_B=-j$. Thus the paired actions again generate eight elements. Pure positive words have even length, and a square equal to $-I$ requires a multiple of three, so six is optimal for these pure instructions. They give a **different pairing** of the same eight color matrices with signed operations. For example $M_P=M_B$ but $U_P\ne U_B$. This is why the allowed family matters.

## 5. A maximal family with a common record

Use $G$ for the image of words under the pair $(M,U)$ and $\Delta$ for the paired subgroup generated by $A,B$. A composable family means a nonempty subset of the finite joint image closed under concatenation. Such a set is automatically a group, by taking powers. We seek families containing $\Delta$ where the color operator determines the entire signed operator. Named programs and the choice of this particular pairing are explicit inputs.

Take $X=\ell r^3$, $Y=\ell^3 r$. Then

$$ M_X=M_\ell,\quad M_Y=M_r,\qquad
U_X=(-1-i+j+\mathbf{k})/2,\quad U_Y=(-1+i-j+\mathbf{k})/2. $$

Both paired effects have order three. Direct multiplication gives, with the minus denoting the paired central element $T$,

$$ XAX^{-1}=-B,\quad XBX^{-1}=-AB,\quad YX^{-1}=-B. $$

Hence $X$ normalizes $\Delta$ and $X,Y$ generate $H=\Delta\langle X\rangle$. Indeed $-B$ and its conjugate $AB$ up to sign generate $\Delta$. The product has $8\cdot3=24$ elements. Its projection to the color matrices is onto, so each color operator in $H$ has exactly one signed partner. Substituting $X,Y$ for individual $\ell,r$ preserves their color actions. It changes the actual braid and generally changes its Jones value.

**Maximality and uniqueness for this pairing.** A family with injective color projection has at most 24 elements. If it contains $\Delta$, its projection has size 8 or 24. In the latter case it must choose a lift of $M_\ell$ of order three with specified conjugation on the two signed axes $-i,-j$. Two such lifts differ by a quaternion commuting with both, hence by $\pm1$. Of the two choices only one cubes to $+1$. It must be $U_X$. Thus every such family lies in $H$. This proof concerns the finite paired effects, so multiplying a program by a braid in both kernels changes nothing.

**Even giving the observer every future Jones intensity leaves the same maximal family.** In a subgroup containing $\Delta$, the kernel of projection to color consists of elements $(I,q)$. If the observer can recover the signed state from colors and projective Ising data, $(I,-1)$ is forbidden. The signed quaternion subgroup $\{\pm1,\pm i,\pm j,\pm\mathbf{k}\}$ is normal in the Ising image because the generators conjugate axes to signed axes. The kernel projects to a subgroup normalized by this quaternion subgroup. Their intersection must be trivial since every nonidentity subgroup of $Q_8$ contains $-1$. Their commutators lie in that intersection, so each kernel element commutes with both $i,j$. This forces $q=\pm1$ and only $+1$ is allowed. The color projection is therefore injective and the previous proof applies.

This uniqueness is relative to $\Delta$. The short pairing $P,Q$ cannot extend injectively to 24 with the same Ising generators. The [finite check](verify.py) tries every possible image of $M_\ell$ with cube 1 in the 48-element signed image. None extends the short pairing. The test is exhaustive because the eight matrices and $M_\ell$ generate all 24 matrices.

## 6. Recover a signed Jones number from two unsigned counts

**Promise.** The unknown three-strand word has paired image in $H$. Put $C_0=C(w)$, $C_1=C(wT)$. Then

$$
 d=\log_3 C_0-\log_3 C_1,\qquad
 \boxed{J(w)=(-1)^d d}.
$$

| $C_0$ | $C_1$ | Signed $J$ | Number of paired effects |
|---:|---:|---:|---:|
| 27 | 3 | $+2$ | 1 |
| 3 | 27 | $-2$ | 1 |
| 9 | 3 | $-1$ | 8 |
| 3 | 9 | $+1$ | 8 |
| 3 | 3 | 0 | 6 |

To prove the table, identity and the central element give the first two rows. Every noncentral element of $\Delta$ squares to the central element and has zero real part. Outside $\Delta$, each matrix has trace $2$ or $-2$ in $\mathbb F_3$ and is a nontrivial unipotent or its negative. The former has a one-dimensional fixed space and order three. Its signed partner also has order three, hence real part $-1/2$. Multiplying by the full twist changes both signs and exchanges the counts. There are eight of each kind by negation. This proves the decoder without assuming an orientation of a color vector. A single fixed-point count after any fixed suffix has only three outcomes for five possible signed values. Two are optimal for this target and query menu. On the knot subfamily one count suffices.

The promise is essential. The bridge is a statement about inputs produced by a known family of procedures. A black box with an unknown kernel component cannot be certified as belonging to that family by these counts alone.

## 7. A literal change of information geometry

For $g$ in the eight pure paired effects, append $X,AX,BX,ABX$. All closures are knots since $X$ has cyclic strand permutation. Each count 3 gives a $+$, each count 9 gives a $-$. These are also their signed Jones values.

| Pure effect | $X$ | $AX$ | $BX$ | $ABX$ |
|---|---:|---:|---:|---:|
| 1 | − | − | + | − |
| $A$ | − | + | − | − |
| $B$ | + | + | + | − |
| $AB$ | − | + | + | + |
| $-1$ | + | + | − | + |
| $-A$ | + | − | + | + |
| $-B$ | − | − | − | + |
| $-AB$ | + | − | − | − |

The first three columns give a cube. The first four rows are orthogonal in four coordinates and the others are their negatives, giving a four-dimensional cross-polytope. With all eight **pure** suffixes instead, the count 27 occurs exactly once per row, at the inverse. The other entries all equal 3. Centering these eight one-hot vectors gives a regular seven-dimensional simplex. This is a third geometry for the same eight effects. Equal weighting and common symmetric reliability in the [earlier Fisher design](../higher-frontier-dec18/Geometry.md) give these shapes up to scale. No Hilbert-space dimension is inferred.

The full return-only menu costs seven questions in the worst case, even adaptively. Outside $\Delta$, each suffix splits these eight states into four and four with counts 3 and 9. Every fixed-count query therefore has only two possible answers on this input class. Three are optimal when the larger family of suffixes is allowed. For all 24 unknown effects of $H$, an exact [decision-tree search](queries.py) gives six fixed or five adaptive count queries to recover the **operator**, in contrast with two for one scalar. [Search output](queries.log). A fixed panel may be translated to include identity, since translating the inputs compensates the suffix change up to cyclic conjugation. The adaptive recursion tries all suffixes and all resulting classes. At most one state per question can produce 27, so depth $d$ distinguishes at most $2^{d+1}-1$ states. This pruning cannot exclude a successful tree.

## 8. Why arbitrary knots defeat the decoder

On unrestricted three-strand words the joint image is the entire product of the 24 matrices and 48 signed Ising operations. Each color generator has order three and each Ising generator has order eight. Raising a letter to the 9th power gives identity in color and the same Ising operation. Raising it to the 16th gives the original color operation and identity in Ising. Therefore both coordinates can be generated independently. The $1,152$ joint states give $576$ records after forgetting only the Ising sign. For example $\ell^{12}$ acts as identity in color and minus identity in Ising.

Even keeping the length and multiplicities does not cure this. The following are positive words with seven $\ell$ and three $r$ each. Both permutations are three-cycles.

| Word | Color operator | $C$ | Jones |
|---|---|---:|---:|
| `LLLLLRRRLL` | $M_\ell$ | 9 | −1 |
| `LRLLLLLLRR` | $M_\ell$ | 9 | +1 |

The complete quaternion images are $(-1+i-j+\mathbf{k})/2$ and its negative. Consequently after **every** suffix the color actions are identical and Jones intensities agree. The [enumeration](join.py) searches increasing lengths and checks that no shorter positive pair of equal length and letter multiplicities has these properties with nonzero opposite Jones values. This is a word-length bound in the given alphabet, not a minimal crossing number of knot types.

Keep positions 1 and 2 alone and reclose. The first word gives $\ell\ell$, the second $\ell r$. Their intensities are 0 and 1. The session's [addressed-subset distinction](../higher-frontier-dec18/reference/Four.md) therefore repairs this particular collision. There is no conflict between a boundary having a relative comparison in a specified family and a sealed operator failing to encode a general history.

## What was checked

[Exact arithmetic](join.py) uses a matrix over $\mathbb F_3$ and four integer quaternion coefficients with a power of $\sqrt2$ in the denominator. [Independent verification](verify.py) enumerates all 27 active input triples, works directly with the comparison-based update, and separately evaluates the bracket via three-strand Temperley–Lieb diagrams in $\mathbb Z[r]/(r^4+1)$ with $r=e^{-\pi i/4}$. It checks 1,152 joint representatives and both one-letter extensions, the 24-member table, the two pairing tests, the knot menu and the obstruction under all suffix classes. [Log](verify.log). The general deductions here are written proofs with finite cross-checks. They have not been added to the prior Lean development.
