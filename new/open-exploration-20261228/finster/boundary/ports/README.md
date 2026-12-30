# 32 · When current ports carry an orientation

[Simple-plane lift](../../structure/planes/README.md) · [Observer bridge](../../descent/observer/README.md) · [F18 frames](../../frames/README.md) · [Count tests](../../descent/mark/README.md) · [Quarter turn](../../../beal/predictive/README.md) · [Exact generation](check.py) · [Independent reader](replay.py) · [Lean](Ports.lean)

**Theorem.** For any finite list of oriented two-plane ports in six dimensions, the complete orthogonal configuration needs one more orientation bit for unitary equivalence exactly when the planes span all six dimensions and each component under nonorthogonality has even span. Whenever such a bit exists, a polynomial using **at most six plane factors** sees it. Six is sharp. For coordinate ports the first possible degree is instead 3, 4 or 5 and is given by an exact edge criterion. On a common star it is five whenever the bit exists.

The bit can be retained on the present joint configuration under a precise condition on updates. The unsigned native turn supplies no choice of it. There is even an obstruction to a signed implementation satisfying all unsigned permutation relations. A conditional four-phase example shows where a quarter turn enters.

**Selector consequence.** Start one labeled port on each of the five spokes in the F18 experiment. Test whether all five admit an orientation-sensitive Clifford product. This event is decidable from the transported unsigned labels. It distinguishes independent counts, a shared count and a shared transported frame over disjoint ranges. For a shared count its smallest probability under the exact two-pair Beal constraints, allowing arbitrary finite counts, occurs uniquely at support $\{0,2,43\}$. The improvement over the limiting $\{0,2,\infty\}$ candidate is smaller than $10^{-21}$. Section 6 includes exact certificates.

## 1. What is being extended?

A port here is a specified mathematical input $B=u\wedge v$, an oriented unit simple bivector with orthonormal u,v. Identify it with the skew map $v u^t-u v^t$. Its plane is its range. Multiple ports are current ordered slots. They need not form a history and no sampling process is assumed.

* **Orthogonal equivalence** permits one simultaneous $O(6)$ change of coordinates.
* **Simultaneous unitary equivalence** of the lifted matrices $H(B)$ permits exactly $SO(6)$. Indeed [Report 07](../../structure/planes/README.md) implements plane rotations by unitary conjugation. Conversely every unitary up to scalar is the exponential of a traceless skew Hermitian by diagonalization. The differential of the lifted rotations spans that space because H maps the fifteen basis bivectors onto a basis of traceless Hermitians. Exponentiating gives the converse.

The orthogonal configuration can itself be compared finitely. Choose one orthonormal oriented basis per plane. The Gram matrix of the resulting $2k$ vectors up to independent $SO(2)$ changes within each slot is complete for k planes by extension of an isometry of spans. The smaller matrix of k bivector inner products generally loses information. Even all pair product spectra for balanced shapes depend only on the cosine, wedge norm and radii by [Report 16](../../support/codes/README.md). They are unchanged under any common improper orthogonal map.

Join two slots if their planes are **not perpendicular as subspaces**, meaning some inner product between their vectors is nonzero. Components have mutually orthogonal spans. An orthogonal stabilizer of the ordered bivectors restricts to a rotation on each plane. A map of determinant minus one has a minus-one eigenspace of odd dimension. Each plane lies wholly in that eigenspace or wholly in its perpendicular, since on a plane a rotation with eigenvalue minus one is minus identity. Thus with full span that eigenspace is a sum of component spans. Conversely, negating any odd-dimensional component or reflecting in an unused dimension supplies an improper stabilizer. An orthogonal orbit splits into two special-orthogonal orbits exactly when no improper stabilizer exists, by composing a putative reversal with a stabilizer. This proves the criterion, including repetitions.

## 2. A sharp bound of six for arbitrary planes

A signed observable is a real polynomial in the skew entries which transforms by $\det g$ under simultaneous $g\in O(6)$. Degree counts factors, including repeated slots. If a tuple has no improper stabilizer the following construction always supplies a nonzero signed observable. Its sign distinguishes the two lifts of that orthogonal configuration.

Write $[X,Y]=XY-YX$ on skew maps and $V(X,Y,Z)$ for the oriented volume coefficient in the exterior product of the corresponding bivectors. Brackets are equivariant and V is signed. With generators $XI,ZI,YX,YZ,YY$ and convention of [Report 27](../../descent/observer/README.md), using basis $e_0,\ldots,e_5$ in this order,
$$
 H([X,Y])=[H(X),H(Y)]/(2i),\qquad
 V(X,Y,Z)=\operatorname{Re}\operatorname{tr}(H(X)H(Y)H(Z))/4 .
$$
The first formula follows by differentiating plane rotations. For the second, multilinearity reduces to coordinate edges. Three disjoint edges in order $01,23,45$ give $+1$ from the five-generator product $-I$, and reordering coordinates gives the permutation sign by anticommutation. Other triples have zero real part. Repeated edges reduce to one generator image under cyclic trace, triangles have imaginary scalar product, and remaining triples have traceless product. The [matrix replay](replay.log) checks all $15^3$ coefficients.

Assume full span and all components even. If three planes span six, V works. If every two meet in a nonzero line, either all lie in three dimensions or all contain one line. Indeed, for a distinct pair meeting in a line, a plane meeting both and missing the line lies inside their three-space. Its presence forces even planes through the line into that three-space. Thus in full span we have a star with five independent leaves after projection off its center. For the corresponding five slots $A,B,C,D,E$, the expression $V(A,[B,C],[D,E])$ is a nonzero signed determinant. It agrees up to convention with the fivefold trace of Report 27. On this star five factors are necessary since any four slots leave a dimension unused.

It remains to treat a direct pair $P,Q$ spanning a four-space W. Suppose there is **no** nonzero signed observable of degree at most six. No triple spans six, so each plane projects to at most a line in $W^\perp$. Choose R,S with independent projected lines. Write r,s for unit vectors along $R\cap W,S\cap W$, respectively. For any linear map X, compression of $RXS$ to $W^\perp$ is the outer product of the two independent projected vectors, times $\pm r^t X s$. Indeed write $R=r\wedge v$, $S=s\wedge w$ and project on both sides.

* Degree four. $V(P,Q,[R,S])=0$ gives $r\perp s$ by taking $X=I$ in that compression and subtracting the transpose.
* Degree five. For any port X use $V(P,Q,RXS-(RXS)^t)=0$. Thus $r^t Xs=0$, so every plane projects with rank at most one onto $D=\operatorname{span}(r,s)$. This formula uses skew matrices recovered by the linear inverse of H.
* The planes P and Q both meet D. Indeed $(R+S)\cap W=D$ in subspace notation by independence of the projected lines, and neither triple $P,R,S$ nor $Q,R,S$ spans six. The intersections are different lines since P and Q are disjoint. Hence all four planes have the form $h_j\wedge t_j$ with unit $h_j\in D$ and $t_j\in D^\perp$. The four $t_j$ are independent since the four planes span six.
* For any distinct i,j with independent $h_i,h_j$, the other two $h_k,h_l$ must be orthogonal. Otherwise $V(B_i,B_j,[B_k,B_l])$ is nonzero. Its only surviving bracket term is $(h_k\cdot h_l)t_k\wedge t_l$ up to sign. The four lines in D are therefore two perpendicular lines, each twice. Indeed the R,S lines form one orthogonal basis and the P,Q lines another. If they share no line, pairing P with R forces Q perpendicular to S, impossible in D.
* Relabel as $P,R$ about one center and $Q,S$ about the other. If any cross pair, say P,Q, has nonorthogonal leaves, then $V([P,R],[Q,S],[P,Q])$ is nonzero. The first two brackets supply the four independent leaves and the last supplies both centers times the cross inner product. Therefore the entire quartet decomposes as two orthogonal three-dimensional spans.

The same conclusion holds for **every spanning quartet**. Such a quartet has a direct pair since four mutually meeting planes span at most five. Its other two members must project to independent lines. Now keep the first quartet. The intersection of its four triple spans is just the plane of the two centers, namely D. No extra port can equal D by the degree-five test. Thus any extra port can replace one quartet member and still span six, by choosing a triple whose five-space misses part of that port. The intact intersecting pair in the triple must still be grouped together in the new orthogonal decomposition. Its three-space is fixed, so the replacement lies in the complementary three-space. All ports are therefore contained in one of two orthogonal three-spaces. This contradicts the even-component criterion.

**Sharpness.** Let
$$
 P=e_0\wedge e_1,\quad R=e_0\wedge e_2,\quad
 Q=e_3\wedge(c e_4+s e_1),\quad S=e_3\wedge e_5,\qquad c^2+s^2=1,\quad c,s>0 .
$$
All six off-diagonal bivector cosines vanish. The bracket witness of degree six above equals $sc$. Every proper subtuple misses a dimension. Decompose a signed polynomial into multihomogeneous components by rescaling each slot independently. Each component is signed, so a nonzero component needs all four slots. If the polynomial is initially prescribed only on unit ports, average its ambient polynomial extension over $O(6)$ with the determinant character. This preserves its restriction and does not increase degree. Reflection of $e_0$ negates precisely P,R, and reflection of $e_3$ negates Q,S. A nonzero component needs odd total degree at least three on **each** pair. Six is necessary. For $s=0$ the odd components separate, while $c=0$ loses full span. The [rational arc](tilt.csv) takes $s=2t/(1+t^2), c=(1-t^2)/(1+t^2)$. All spectra and contacts of the original and globally reflected tuples agree at all balanced radii.

## 3. Exactly which native port sets support a sign?

Use vertices 0 through 5, with labels $f=(0,1,2,7,11,15)$ in the low-bit-first convention of [the frame theorem](../../frames/README.md). A coordinate port on edge ij has binary profile $f_i+f_j$. The fifteen nonzero profiles are thereby all used once. Comparison tests incidence of distinct edges and a turn swaps endpoints in the six-vertex picture. For a **signed lift** retain also $\sigma_{ij}=\pm1$ multiplying the chosen generator $H(e_i\wedge e_j)$ for $i<j$.

For an ordered product of lifted edge matrices, record the subset of edges used oddly. Its normalized trace is nonzero precisely when the binary profile sum vanishes. Indeed multiplication up to scalar phases adds the profiles, and every nonidentity profile is traceless. Equivalently, multiply the Clifford generators for nonzero-index endpoints, using $H(e_i\wedge e_j)=-i\Gamma_i\Gamma_j$ when $0<i<j$. Only the empty set or all five survive after cancellation. The five nonzero columns have their sum as their sole nonempty relation. Total endpoint parity is even. Thus there are exactly two types.

1. All vertex degrees even. These cycle products are invariant under orientation reversal.
2. All six degrees odd. These products detect reversal. In fact a coordinate reflection changes the sign of precisely the factors incident to its vertex. Since all proper rotations act unitarily and any improper rotation is such a rotation times that reflection, this test works for every reversal.

Hence with available edge graph G, a signed orientation witness exists iff every component, including isolated vertices, has even order. Necessity follows by summing degrees. For sufficiency take a spanning tree in each component, removing leaves while setting each leaf edge parity to meet the desired degree. Even order ensures the final vertex fits too. The first degree is the minimum size of an all-odd subset. It lies between three and five by the forest construction. The lower bound applies to **any** signed polynomial, by multihomogeneous decomposition and the six coordinate reflections. Three occurs on a perfect matching, four on a three-leaf star plus one disjoint edge, five on a five-leaf star. [Exhaustive counts](summary.csv) on the 32,768 graphs give 5,479 blind, 24,823 at degree three, 2,370 at four and 96 at five. In [graphs.csv](graphs.csv) bit i uses the ith lexicographic edge starting at zero. Witness is a minimum mask.

### Exact state size for current signs

At fixed unsigned labels, suppose the open tests allow all labeled normalized trace words. With one slot per edge, $m=|E(G)|$ and c components, the exact number of independent sign bits up to simultaneous unitary is
$$
 b=m-6+c+\mathbf1_{\{\text{all components even}\}} .
$$
For duplicate slots use a multigraph with each occurrence an edge. Each repetition beyond the first adds one relative sign bit. To prove the formula, consider the binary incidence map from slots to vertices. Its image consists exactly of vertex vectors with even sum in each component, by the same forest procedure. The kernel has dimension $m-6+c$. The inverse image of the span of the all-ones vector adds one dimension exactly in the indicated case. For every vector in this inverse image the associated word has a known nonzero phase times the product of the corresponding slot signs. A basis of b such products therefore separates $2^b$ classes, all realizable with freely supplied signs. Conversely if two assignments agree on those products, their binary difference annihilates that inverse image. It is therefore the transpose incidence image of an even-sum vertex vector, by taking the annihilator of the kernel of incidence followed by quotient by the all-ones vector. Flipping those coordinate axes is a proper rotation, giving unitary equivalence. This proves completeness without a generic-position assumption.

For the full graph the result is eleven bits, ten from cycles and one from orientation. For a single star it is one bit total. Only the latter bit concerns the extension from orthogonal to unitary data in §1. The dimension counts do not specify an entropy or a preparation law.

## 4. A present boundary and a replay obstruction

Here is the precise sense in which a boundary can be sovereign and Markovian. Let p be a proposed record of the current joint slots X. For every admitted input l, require a record-only transition and current readout, using the same functions at every step. On attained records this exists **if and only if**
$$
 p(X)=p(Y)\ \Longrightarrow\
 \text{same present answers, same input menu, and }
 p(F_l(X))=p(F_l(Y))\text{ for every legal }l.
$$
Necessity is substitution. For sufficiency apply the maps to any representative. The condition makes the result independent of the choice and induction handles every finite script. [Lean](Ports.lean) proves the total-menu version. For a supplied random transition replace the last test by equality of the joint answer and next-record laws for every representative. This is the corresponding strong lumpability criterion for a common kernel. It says nothing about occurrence or probabilities in the absence of such a rule.

For any declared $SO(6)$-equivariant updates and unitary-invariant answers, the unitary configuration in §1 satisfies this test. The extra bit where needed is a function of current slots, computed by choosing the first nonzero witness in a fixed finite order. No previous owner of those slots, record of past choices or external orientation vector is needed. The sign convention belongs to the lift. On coordinates, if the underlying labels are retained, §3 gives the minimal additional b bits when all the indicated experiments are admitted and the updates descend. Sign classes can be updated by any representative for operations equivariant under proper coordinate flips. This includes simultaneous signed conjugation by a retained actor and updates of named slots via that actor. Fresh signed inputs must themselves be supplied in the joint configuration, or an input rule must satisfy the same descent criterion.

If the regime forgets a port leaving an improper stabilizer, the two orientation classes collapse immediately on the remaining tuple. No continuation that factors through that tuple can recover the old sign. The same obstruction applies at once to a boundary retaining only orthogonal data on a full split orbit, even with arbitrary future computation. Conversely an unsigned register with just native comparison, addition and turn has identical answers on any two choices of lift signs by induction. It can determine which products could carry a sign and cannot output their actual variable signs. A convention assigning one sign per profile does not recover any erased assignment.

### Why the unsigned permutation relations do not fix a signed transport

There is **no group section** realizing every permutation of the six vertices by proper rotations with the prescribed effect on all fifteen unoriented coordinate planes. Indeed a linear isometry permuting the planes in that manner takes coordinate lines to coordinate lines by intersection, hence is a signed permutation. If lifts obey all relations, the lift of transposition 01 squares to identity. Its signs at 0 and 1 therefore multiply to plus one. Commuting with lifts of all permutations on 2 through 5 forces the other four signs to be identical, by applying commutation on each untouched coordinate. Their product too is plus one. The lift would have determinant minus one, impossible. Central scalar phases of implementing unitaries cannot help since conjugation already removes them. Even permutations alone admit their plain permutation lifts, consistent with the observer menu.

## 5. The conditional quarter turn

Retain signed generators $A=H(01), B=H(02)$ and a moving slot T initially equal to B. Put $C=[A,B]/(2i)=H(12)$. Use the explicitly declared lift
$$
 T\mapsto (I-iA)T(I+iA)/2 .
$$
Anticommutation gives the cycle $B,C,-B,-C$. The current readings $x=\tau(T(B+C))$, $y=\tau(T(B-C))$ use $\tau=\operatorname{tr}/4$. They give $(x,y)\mapsto(y,-x)$ and the x sequence $++--$. The four cyclic futures are distinct, so predicting the entire binary continuation including now needs exactly four states. At even phases the additional bit is the relative sign on two copies of 02. At odd phases it is the 01,02,12 triangle product. Both are cycle bits in §3. **This sign is not the ambient orientation bit.** The slots use only three coordinates. The unsigned actor is involutive and reads only the alternating profiles 2 and 3. Each unsigned state merges two phases with opposite current x. No history-free read on that data can substitute for the signed read.

The [December 21 minimum predictive result](../../../beal/predictive/README.md#deterministic-observations) gives the same four-cycle from entered binary runs of length two and saturation of the state bound. The example supplies an explicit joint realization under a lift. Without that sign read and the selected repeated application, no such binary clock is implied by native turns. Uniform choice of phase would give two bits of predictive entropy and zero entropy rate, an optional stationary experiment. The [original signed reply law](../../../Signed.md) also retains signs on current support, with its own fusion rule. No equality of those update laws is assumed.

## 6. A five-spoke selector theorem

Use the [two-pair Beal experiment](../../../beal/Experiment.md) and exact target $(3,3,1)/7$ on the intersection dimension. Actors are independent uniform profiles including zero and independent of a nonnegative almost surely finite count N. Set $x=3/8,y=-1/8,z=5/8,F(t)=\mathbb E t^N$. By the [native transition calculation](../../frames/README.md), exactness is equivalent to $F(x)=3/28,F(y)=1/28$. We impose **no upper cap** here. In particular a minimizer requiring 43 requests in its support is outside the original $2m=4$ cap at two pairs. It is a new statistic on exact selectors, with no change to [the sharp maximum-count theorem](../../../beal/Budget.md).

Start the five distinct labeled spokes $01,02,03,04,05$ once each. Test whether their five output edges, counting repetitions, have odd degree at every vertex. This is precisely the test in §3 that the **product of these five** supports an orientation sign. It is distinct from testing existence of a subproduct. It requires no observation of the signs. First test zero profile sum by addition and four dual comparisons. Conditional on zero, all parities are equal, so test parity at vertex zero by summing membership in its star. The degree-four elementary symmetric Boolean polynomial in comparisons with the five spokes reads membership on nonzero profiles, since members have four hits and others two. [Ports.obl](Ports.obl) checks all memberships.

For comparison, the collision column below uses the [different probe in Report 29](../../descent/mark/README.md), drawing one unsigned axis uniformly from each of two resulting frames, independently given the frames. The joint histories follow the same sharing convention across the requisite number of slots. The same count law is used at every slot of any one protocol. Different protocols may choose different exact selectors.

| Protocol | Two random axes collide | These five labeled spokes pass |
|---|---|---|
| Fresh counts and histories | $(17/245,67/845]$ | $(1051069/34420736,7937755121/245772660224]$ |
| Shared count, fresh histories | $(13/160,5879/71680]$ | $[L,1261881/14336000)$ |
| The same history applied to the frame | $\{1/5\}$ | $\{1\}$ |

Here $L\simeq0.05909971638236727$ is given exactly below and in [support.csv](support.csv). The new three ranges are separated even by $1/30$ and $1/10$. These are observable consequences of the named protocols. They do not identify an arbitrary hidden implementation outside those hypotheses. With independent histories the five-spoke test uses five sets of actor requests, while the retained frame can be transported by one history. Neither statistic counts enacted changes or determines a clock law.

### The polynomial for five independent ports

On edges let k be the size of the intersection of the initial and final edge. Define
$$
 f_k(l,r)=\frac1{15}+\frac{k-2/3}{4}l+
 \left(\mathbf1_{k=2}-\frac1{15}-\frac{k-2/3}{4}\right)r .
$$
The n-step probability for a specified final edge is $f_k(z^n,x^n)$. Indeed if M is the edge versus vertex incidence matrix then $M^t M=4I+J$ and the actor transition is $(6I+MM^t)/16$. Off-diagonal neighbors have one transposition taking one edge to the other, and the diagonal counts eight fixed choices. Thus the constant mode, centered vertex mode and remaining mode have eigenvalues $1,z,x$ respectively, with centered projection entries $(k-2/3)/4$.

Write $k_i(a,b)=|\{0,i\}\cap\{a,b\}|$ and define
$$
 H(l,r)=\frac1{64}\sum_{\epsilon\in\{\pm1\}^6}
 \left(\prod_{j=0}^5\epsilon_j\right)
 \prod_{i=1}^5\left(\sum_{0\le a<b\le5}\epsilon_a\epsilon_b f_{k_i(a,b)}(l,r)\right).
$$
The sign sum is a character filter for all degrees odd. It is an algebraic identity with no added random source. For independent counts the answer is $H(F(z),3/28)$, for a shared count it is $\mathbb E H(z^N,x^N)$, and for a common history all five remain a star. [Terms](terms.csv) record the complete polynomial in l,r. The independent answer is strictly increasing on $(1/7,4/13]$, the exact [range of F(z)](../../descent/mark/README.md). All Taylor coefficients at $1/7$ are strictly positive by the two readers. Evaluation gives the endpoints.

### Why the shared minimum is attained at 43

Let $h_n=H(z^n,x^n)$ and $h_\infty=H(0,0)=172/5625$. For each of $I=(0,2,43)$ and $J=(0,1,\infty)$ solve
$$
 a+b x^n+c y^n=h_n,\quad n\in I\text{ or }J,
$$
using zero for powers at infinity. Use $(a,b,c)$ for I and $(A,B,C)$ for J. This defines $L=a+3b/28+c/28$ explicitly by three rational equations. The [dual coefficients and attaining or limiting masses](duals.csv) list the three masses in the indicated order, with column indices by position. The following pointwise signs are exact,
$$
 a+b x^n+c y^n\le h_n\le A+B x^n+C y^n\qquad(n=0,1,\ldots).
$$
The lower equality set is I, the upper equality set on finite counts is $\{0,1\}$.

For $0\le n\le64$ the [ledger](slack.csv) gives both residuals by direct substitution. For $n\ge65$ write $H=\sum k_{ij}l^i r^j$, $q_{ij}=z^i x^j$. The exact tests are
$$
 A-a>|b|x^{65}+|c||y|^{65}+\sum_{i+j>0}|k_{ij}|q_{ij}^{65},\qquad
 Bx^{65}>|C||y|^{65}+\sum_{i+j>0,\ k_{ij}>0}k_{ij}q_{ij}^{65}.
$$
Every positive nonconstant coefficient uses $q_{ij}<x$. Thus the lower bound holds by decreasing powers and the upper by dividing through by $x^n$ first. The negative coefficient $k_{20}=-7/450$ has $z^2>x$. This explains why interpolation at infinity is treacherous for the lower envelope. In fact the limiting feasible weights on $(0,2,\infty)$ yield an expectation above L by strictly between 88 and 90 times $10^{-23}$.

Taking expectations proves the two inequalities. The positive weights solving normalization and the two target equations on I are unique by invertibility. Equality forces this selector, by the strict signs away from I. For the upper limit the weights on J are $3/56,1/7,45/56$. They stay positive on replacing infinity by any sufficiently large finite count and solving anew, by continuity of the inverse. No law on zero and one meets both targets and normalization. Convex mixing supplies every interior value.

## 7. Reproduction and proof scope

Run from this directory with the [documented native evaluator](../../../REPLAY.md) in B, Python 3.12 with SymPy, and Lean 4.36 with Mathlib on LEAN_PATH.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Ports.lean
~~~

[Primary checks](check.log) include actual native turn results, individually reversed judgments, subset enumeration, rational brackets, the sign transform and infinite dual bounds. The optional --write flag regenerates the native source and tables. [Independent checks](replay.log) use exact Clifford multiplication, sign orbits, direct transition matrices, a recurrence on endpoint parities and separately grouped exponential tails. [Lean](lean.log) checks record factorization for a total input menu, the unique binary column relation, the degree-six arithmetic and scalar phase controls. The geometric classification and measure arguments are written proofs. The spectral and signed observables use declared mathematical lifts. No new native rule or stochastic coordination is assumed over all experiments.
