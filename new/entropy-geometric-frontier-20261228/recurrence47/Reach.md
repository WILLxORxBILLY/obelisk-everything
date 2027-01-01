# Four directions generate a dense geometric cell

## Exact contract and sharp result

Use only the counted product and its original cap from the [December chain](../complement/Source.md). The [Reentry program](../native/Reentry.obl) and its [host](../native/controls.py#L79-L108) use the three primitive axes and three cyclic probe directions. Take just four of those six directions
$$
 P=(1,0,0),\quad Y=(0,1,0),\quad Z=(0,0,1),\quad Q=(20,5,-4)/21.
$$
These are signed occurrence coordinates. Write $M(p)_i=\sum_j p_j-p_i$, $K(p,q)=2(Mp\times Mq)$. The Cartesian chart sends $(a,b,c)$ to
$$
 (d,x,z)=(a+b+c,(2a-b-c)/2,\sqrt3(c-b)/2).
$$
In this chart $r^2=x^2+z^2$, $[A,B]=d_A d_B-x_A x_B-z_A z_B$ and $k=4/\sqrt3$. In **every** gate require $0<d\le r\le1$. We grant finitely many arbitrary ordered products per preparation, reuse of supplied leaves, and storage of terms to join two branches. There is no normalization step. Granting Q as a reusable operand goes beyond giving the Boolean answers of Reentry. The proof claims neither native generation of Q nor mandatory action.

**The closure of the set of generated triples is the entire closed cell $0\le d\le r\le1$. Four is minimal among unit null directions.** This is a topological statement, including the zero vector and excluded disk only as limits. Every actual product is rational in signed coordinates. By [dyadic descent](../complement/lean/Lean.md), no positive-length descendant of a used nonzero expression equals it, even if the cap is relaxed. Thus a finite rational alphabet gives both full approximation and an absolute obstruction to exact feedback. The construction below specifies a search terminating at any requested positive tolerance for a computable target.

## Why three cannot work, even with arbitrary storage

For three distinct unit null rays choose positive representatives $N_i$ with pairwise brackets one. This is a proof coordinate choice, possible by the three positive pairings. Their Gram matrix has zeros on the diagonal and ones elsewhere, with inverse $J/2-I$ where J is all ones. Use coordinates $y_i=[X,N_i]$, identifying opposite vectors for this lower bound only. Up to permutation the nine possible projective points are
$$
 S=(1,0,0),\qquad N=(0,1,1),\qquad V=(0,1,-1).
$$
The leaves are the three N types. A product of distinct points lies on the common perpendicular. In y coordinates perpendicularity to these three forms imposes, respectively, $y_1=y_2+y_3$, $y_1=0$, $y_2=y_3$. Intersecting any two distinct equations, with permuted indices, yields only the listed forms or $(1,1,1)$ or a permutation of $(2,1,1)$. The latter have positive square under $J/2-I$, outside the cell. Repeated rays give zero. This proves closure by induction, also for two or fewer leaves by embedding. [Exhaustive control](reach.py) checks all 36 unordered pairs.

## An irrational direction from a rational word

Start with $B=K(P,Q)=(18,2,-2)/21$. Its tangent plane $P^\perp$ is $(a,b,-b)$ in signed coordinates. Use the sides
$$
              Y,\ Z,\ Q,\ Y,\ Z,\ P
$$
in that order, each as left factor against the last result. For the calculation temporarily retain signed outputs. Reversing a product when necessary is an allowed order choice made before that gate. The resulting positive direction is unchanged in the projective calculation. Direct multiplication sends the pair $(a,b)$ to
$$
 \frac{512}{21}\begin{pmatrix}4&-20\\21&-5\end{pmatrix}\binom ab .
$$
Since the last input is P the image is back in $P^\perp$. The integer matrix has determinant 400 and trace $-1$. Dividing the **matrix in the proof** by 20 gives determinant one and nonreal eigenvalues of modulus one. A real change of basis conjugates it to rotation. A finite projective order would make an eigenvalue a root of unity, hence its trace with the inverse a rational algebraic integer. The trace $-1/20$ excludes this. Irrational rotations are dense, by the pigeonhole principle applied to their first n multiples followed by steps of arbitrarily small angular size. Every tail of the tangent directions is dense.

A calculation of formal directions would leave two holes. First, no intermediate may have zero depth. For this test clear Q to $21Q$ and B to $21B$, and reduce modulo 19. The six boundary pairs before consecutive words are
$$
 (18,2),(6,12),(7,10),(1,17),(13,7),(12,9)
$$
and the next is the first. All 36 intermediate depths and the Y and Q contact depths at each boundary are nonzero modulo 19. See the [residues](reach.json). At every gate the side N is null, so the exterior excess is $k^2[N,X]^2\ge0$. Second, the upper wall must be met without rescaling. The following construction does this.

## Exact scale operations on that tangent plane

For $X\in P^\perp$ the triple identity of [Report 46](../complement/Return.md) gives
$$
 K(K(A,X),P)=k^2[A,P]X.
$$
Take $A=Q$ for gain $b=8/21$ and $A=Y$ for gain 8. Either order may be reversed to get positive depth. The intermediate radius is at most $2kr_X$ by the Cartesian formula. For contraction from B the intermediate is $bQ$ up to sign, so arbitrarily many initial contractions are legal. For any prescribed finite number of direction words, first contract enough that even the bound $(2k)^{6n}r_{\rm start}$ is below $1/(2k)$. Every intermediate then fits. At the new direction arbitrary further contractions fit. Expansion fits whenever its endpoint fits since $2k<8$. All tests are homogeneous. The modular check is unaffected by scalar multiples because it tests the underlying projective representative before scaling.

The two logs have irrational ratio by prime factors. Consequently $\{b^i8^j:i,j\ge0\}$ is dense on positive scales. Indeed take arbitrarily late multiples of $\log b$ modulo $\log8$ in the desired interval and undo the excess with a nonnegative integer multiple of $\log8$. Use all contractions first, then the expansions in increasing scale. Thus every positive tangent point up to the wall is approximable. All decisions on a finite candidate are rational, using $r^2=d^2-3(ab+bc+ca)$ on signed inputs. Neither division by the measured radius nor a free phase register occurs in the gate word.

## Filling the full three-dimensional cell

Transfer to either of $Y^\perp,Z^\perp$ by a single product. For instance, for target $W\in Y^\perp$ the candidate $K(P,W)/8$ is in $P^\perp$ with radius at most $2k/8<1$. Crossing this with Y gives W up to sign. This specifies a tangent **target** for the dense construction. Perturb to avoid zero depths and move the output a little inside the wall before approximation. The exceptional equations are proper linear equations. Equalities in the exterior condition are harmless for these null-sided gates.

For an interior direction $T=(t,n)$ with $0<t<1$ and $n$ spatial unit, choose two of the three axis directions $p,q$ whose shorter bisector is within $60^\circ$ of $-n$. Such a pair exists because the three bisectors are equally spaced. Put $P_i=(1,p)$ and $P_j=(1,q)$. Use the directions of $K(P_i,T)$ and $K(P_j,T)$ on their respective tangent planes. They are perpendicular to T. For generic n both have nonzero depth. At unit spatial radius on both these directions, the final product has radius
$$
 \frac{k\,|\det(P_i,T,P_j)|}{|n-tp|\,|n-tq|}
 \ \ge\ \frac{k\sqrt3(1+t)}{2(1+t)^2}=\frac2{1+t}>1 .
$$
Indeed with bisector unit m the determinant magnitude is $\sqrt3(t/2-n\cdot m)$ and both norms are at most $1+t$. The formula follows from the signed double identity. Choose the radii of the two tangent inputs strictly below one so the desired product radius lies strictly inside the wall. Their orientations can be selected separately and the final pair ordered for positive depth. The last product is strictly exterior, so sufficiently close actual inputs still pass. This proves the assertion first on a dense open set and then on the whole closed cell by closure.

For a fully constructive search, enumerate finite ordered trees on the four letters by gate count, rejecting at the first illegal product. Stop on an output in the open tolerance ball. For a computable target use dovetailed strict comparisons, so a tie for one tree never stalls the rest. This proves termination, without an efficiency claim. For a fixed interior target the last two branches may also be searched separately by the construction above. The visualization samples actual finite paths. It cannot certify topological density by eye.

## Finite certificates

[The constructor](reach.py) writes [the signed results](reach.json) as exact fractions. A code $(u,n,g,i)$ starts from B, uses $u$ two-gate factors $8/21$, repeats the six sides $n$ times, uses $g$ two-gate factors 8 and optionally transfers to tangent Y or Z when $i=1,2$. Its length is $1+2u+6n+2g+1_{i>0}$. The final join costs one further product. [Independent expansion](replay_words.py) checks every intermediate with integer inequalities and both input orders as needed. It replays 326,778 gates for 160 tangent samples and 72,744 for five joined targets. All five Cartesian distances are strictly below $1/100$ by exact squared comparisons. The search uses floating suggestions. The certificates are integer tests. Costs are separate per tree, with reuse of the four directions. They give upper bounds, not minimum gate counts.
