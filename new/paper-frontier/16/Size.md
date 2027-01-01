# A · How much signed state does exchange require?

## From actual comparisons to the finite question

Use the all-hit columns of [checkpoint 15, A](../15/Closure.md). Put $g_0=0$. Actor $ij$ has grade $g_i+g_j$. Acting on a target of grade $\sum_{i\in S}g_i$ gives comparison $|S\cap\{i,j\}|\bmod2$ by the all-hit Gram matrix. A hit exchanges exactly one occupied and one empty letter. This is the positive branch of the existing turn. Distinct formal targets can have equal grades. [Part B](Grades.md) tests that distinction explicitly.

For the abstract problem let a target be a $k$-subset of $n$ letters. A move replaces one member by an absent letter. Two moves with four distinct endpoints in this situation can occur in either order. Demand that the results have the same internal index and opposite sign for **every** input. We allow any signed permutation on the $d$ indices at each directed transition, with inverse on reversal. States are $(p,s)$ with $p$ one of $d$ indices, $s$ one binary sign. A signed permutation preserves the sign flip, equivalently it permutes indices and adds an arbitrary bit depending on the incoming index. No bound on program size, no stochastic premise. The question is a representation of the relative signs specified in [15](../15/Closure.md), extending the same comparison to larger occupied sets. No actual sign read is inferred.

There is little room hidden in the word reversible. If arbitrary finite maps on the same number of states give the central flip on every oriented square loop, every side on a square is bijective by cardinality. Rotating the loop conjugates its flip by that edge, forcing compatibility with the flip at the next vertex. Every side occurs in a square when both occupations and vacancies are at least two. With inverse custody this gives exactly the above menu. If the only requirement is equality after erasing the state, this argument fails.

Write $D(n,k)$ for the minimum $d$. Complementation exchanges $k$ and $n-k$. For fewer than two of either, $D=1$ since there are no squares.

## Theorem 1 · Two endpoints close at every size

$$D(n,2)=1,\ 2,\ 2,\ 2,\ 4,\ 4,\ 4,\ldots\quad(n=4,5,6,7,8,9,10,\ldots).$$

**Construction independent of size.** At a sorted pair retain a bit specifying which endpoint is first in a private ordering. The second index bit is $u$. If the first endpoint moves, toggle $u$. If the other moves, add $u$ to the sign. Update the ordering bit to follow the same two endpoints after sorting. The reverse moves the same endpoint and cancels the operation. In the two orders, precisely one sign calculation uses the toggled $u$. The final ordering and $u$ agree. This is a four-index implementation, with no pre-existing physical endpoint identifiers. Initializing either ordering works. The position of the moving endpoint is a function of the transition and the carried bit. No assertion is made that arbitrary chart changes admit the same ordering.

At five through nine letters the exact smaller cases and the lower bound at eight are in [15, Theorem 2](../15/Closure.md). Restriction propagates the latter forever. Thus the linear index-bit growth of the **translation-only** construction in 15 is avoidable outside its hypotheses. In that model the displacement is independent of the incoming index. On $n$ letters the pairings of $\lfloor n/3\rfloor$ disjoint triangle labels have rank $2\lfloor n/6\rfloor$ and require at least $\lfloor n/6\rfloor$ index bits. The present rule changes which displacement is applied according to the incoming ordering. Even with just two index bits it escapes that bound.

**All occupancies at mounted sizes.** For $2\le k\le n-2$ and $4\le n\le9$, the same row of minima holds. The upper bound is the spectator sum of Part B. At six use one moving endpoint in each of two disjoint triples. If $k=3$ use a moving hole in the second triple. All nine exchanges are legal. The two resulting loop maps anticommute, forcing $d$ even by determinants. At seven reduce to six by freezing a letter. At eight or more, assume $k\le n/2$ and first restrict attention to two triples with one occupied on each and $k-2$ frozen outside. This fits since $k\le n-4$. If $d=2$ each signed map has the form
$$(u,s)\mapsto(u+x,s+yu+c).$$
The pair $(x,y)$ adds on composition, hence sums to zero on every square. The projected label of a moving triangle does not depend on the placement of the other $k-1$ endpoints. Exchanging one of them outside this triple slides the loop across three squares whose other sides cancel. All such placements are connected. Two disjoint triples have labels pairing to one by their nine exchanges, so all triples have nonzero labels and disjoint triples differ. This would three-colour the disjoint triples on eight letters. The [92-node exclusion](../15/state.py) or Kneser's theorem forbids this. At five and four use complementation. These bounds include all signed permutations.

## Theorem 2 · The stable law for any number of endpoints

For each fixed $k\ge2$ and all sufficiently large $n$,
$$\boxed{D(n,k)=\begin{cases}8&k=4,\\2^k&k\ne4.\end{cases}}$$
The upper bounds hold for **every** $n$. For the lower bound a sufficient finite cutoff is the homogeneous-set Ramsey number for sets of size $k+1$, target size $k+2$, with $(2^d d!)^{\binom{k+1}2}$ colours, maximized over smaller candidate widths $d$. This bound is very large. The result neither identifies the first stable size nor contradicts the four-index nine-letter controller.

### Construction by signed permutations

Number sorted slots $0,\ldots,k-1$. Use generators $X_i$ toggling bit $i$ and adding to sign the parity of lower bits. They are anticommuting involutions. Let $P_i$ swap slots $i,i+1$ and add to sign the product of those bits. These are adjacent permutations with the usual braid relations, and conjugate the $X$'s by relabelling. One verification uses the binary multiplication
$$(x,s)(y,t)=(x+y,s+t+\sum_{a>b}x_a y_b).$$
It is associative by bilinearity. $X_i$ is left multiplication by the $i$th unit, and slot permutations act by reordering the generators with their inversion signs.

For a move, apply $X$ at the old slot and then apply the permutation moving that slot to its new sorted position. Reversal cancels since the permutation intertwines the toggles. The two routes of a square have the same final sorting permutation of the moving endpoints. Bringing all permutations to the left leaves two distinct toggles in opposite orders. This proves the required central flip on arbitrary prior states.

**Four slots.** Use the same multiplication on four bits. Identify a word $v$ with $v(15,0)$ on the right, where 15 is the four-bit all-ones word. Its square is the identity. Keep the unique representative of mask below 8, writing $N$ for reduction. Left multiplication descends. Direct sorting alone fails, since transposing two letters changes the sign of the all-ones word. Instead use
$$P_i(v)=N\bigl(\operatorname{swap}_i(v)(e_{a_i},b_i)\bigr),\qquad
(a_0,a_1,a_2)=(2,3,0),\quad (b_0,b_1,b_2)=(1,0,0).$$
Here swap includes the inversion sign. Right multiplication by one generator anticommutes with the all-ones word and cancels the sign problem. The remaining finite identities are completely explicit. [Lean](Exchange.lean) checks on all sixteen signed states the seven squares, centrality, six anticommutations, twelve conjugations, both braid equalities and the distant commutation. [Generation](formal.py) and [direct route replay](many.py) are separate checks. The result is eight indices, one bit fewer than the ordinary construction.

### Necessity without a slot rule assumption

First choose any numerical labelling of the $d$ indices at each target. Colour each $(k+1)$-subset by its entire list of increasing transitions between the $k$-subsets in it, read by relative order. The stated Ramsey bound gives $k+2$ letters on which the data depend only on relative positions. There is no symmetry assumption on the original controller.

Let $X_i$ be an increasing move that stays in slot $i$ and $S_i$ an increasing move crossing just the next slot. We use rightmost-first composition. Two separate moves within slots give $X_iX_j=-X_jX_i$ for distinct slots. Four consecutive positions $a<b<c<d$ containing $a,b$ allow two more tests. For $a\to d,b\to c$ and for $a\to c,b\to d$, respectively,
$$S_i X_{i+1}=-X_i S_i,\qquad S_i^2=-X_iX_{i+1}.$$
The other $k-2$ letters are held fixed. Thus conjugation by $S_i$ sends $X_{i+1}$ to $-X_i$ and $X_i$ to $X_{i+1}$, the latter by conjugating twice. A move in any untouched slot anticommutes with $S_i$. Two disjoint crossings anticommute as well, using two groups of three positions. Set $P_i=S_iX_i^{-1}$. Then
$$P_i^2=1,\quad P_iX_jP_i^{-1}=X_{(i\,i+1)j},\quad
P_iP_j=P_jP_i\quad(|i-j|>1).$$
These follow by substitution, with four sign changes in the distant relation. Neither a braid relation nor involutivity of the $X_i$ is used for this converse.

Forget signs temporarily. The $X_i$ now commute. On any one orbit of the underlying permutations the index set is a translation space $\mathbb Z^k/L$ for a finite-index subgroup $L$. Let $C$ be its reduction modulo two, with dimension $r$. Then the orbit size is a multiple of $2^{k-r}$, by mapping to $\mathbb F_2^k/C$. Any two relations in $L$ act diagonally on this orbit and commute. Their lifted commutator gives the necessary condition
$$\beta(x,y)=|x||y|+x\cdot y=0\quad(x,y\in C),$$
since all distinct generators anticommute. The $P_i$ permute the resulting orbits and their codes by the adjacent coordinate transpositions. If the permutation orbit of $C$ has size $h$, this costs at least $h2^{k-r}$ indices. Multiplicity per code is constant along its permutation orbit.

### Counting the exceptions

For these isotropic codes, $h\ge 2^r$ except for the all-ones line, the three-letter span of a unit and its complementary pair, and the four-letter partition into two pairs. Here are details to make the small exceptions auditable.

* For $k\le7$ the [finite check](many.py) builds subspaces from zero by adjoining each orthogonal vector outside, deduplicates, and closes under every adjacent transposition. This exhausts them by deleting the last basis vector. The counts of nonzero subspaces at $k=7$ are 127, 1323, 1395 and 135 in increasing dimension. The [log](many.json) gives every short orbit.
* For $k\ge8$, if $r\le3$ and the code is not invariant, its orbit has at least $k$ elements. Otherwise the permutation action has a nontrivial normal kernel by counting. Such a kernel contains the alternating group. Indeed commuting a permutation with a transposition gives a three-cycle if the pair and its image meet in one letter. This can be arranged for a cycle of length at least three or an involution with both a moved letter and a fixed letter. A fixed-point-free involution first gives a double transposition by using two pairs, then the preceding case. All three-cycles are conjugate under the full symmetric group. An alternating-invariant code with any nonconstant word contains a weight-two word by subtracting a three-cycle image and hence every pair, contradicting isotropy on intersecting pairs. Only zero and the all-ones line remain.
* If $r\ge4$ and no pair occurs, take systematic generator matrix $[I\mid A]$. Isotropy gives $I+AA^\mathsf T=ww^\mathsf T$ where $w$ contains the row parities. Thus $A$ has rank at least $r-1$. A pivot-coordinate permutation preserving the code fixes the columns of $A$ pointwise after restoring systematic form. Its difference from identity has rank at most one, so only a transposition could be nontrivial. Such a transposition would produce a weight-two word by subtracting a row. Therefore $h\ge r!\ge2^r$.
* If there are pairs they form a matching of size $t$ by isotropy. Each word is constant on each such pair. Strip them by subtracting the pair words. This splits off $t$ dimensions and leaves a code without pairs. By induction the latter has orbit at least $2^{r-t-1}$. Matching placements multiply this by $\binom{k}{2t}(2t-1)!!\ge2^{t+1}$ for $k\ge8$. Check $t=1,2,3$ at eight letters. For $t\ge4$ the double factorial alone suffices. This concludes the count.

### Why only four saves a bit

Suppose $d<2^k$. The above short orbits all have $h\ge2^{r-1}$, forcing a single orbit per code and orbit size exactly $2^{k-r}$. Thus $L$ is exactly the parity preimage of $C$. On such an orbit every $X_i^2$ is a scalar sign, since it is diagonal and commutes with the transitive generators. If $e_i+e_j\in C$, their transposition preserves $C$ and hence the orbit, so these two signs agree by conjugation. But $X_iX_j$ is diagonal and its square is $-X_i^2X_j^2=-1$, impossible. This excludes both pair exceptions and the two-letter all-ones case.

Only $C=\langle\mathbf1\rangle$ remains. There is one orbit identified with $\mathbb F_2^k/\langle\mathbf1\rangle$. Write $W=X_0\cdots X_{k-1}$. It is diagonal and conjugation by each $P_i$ negates it. For odd $k$ it commutes with every $X_j$, hence is scalar on the orbit, impossible.

For even $k\ge6$, $W$ alternates by the parity of a translation. On indices $P_i$ is the adjacent swap followed by a translation $a_i$ because it conjugates the translations exactly. Thus $|a_i|$ is odd. Take $i=0$. Involutivity gives $a_{0,0}=a_{0,1}$ since a vector on two coordinates cannot be all ones. Commutation with each $P_j$ for $j\ge2$ gives
$$(1+\tau_j)a_0=(1+\tau_0)a_j\pmod{\langle\mathbf1\rangle},$$
where $\tau_i$ swaps positions $i,i+1$. These vectors have disjoint supports with union of size at most four. At six or more letters they must both vanish. Thus the remaining $k-2$ coordinates of $a_0$ are all equal, contradicting odd parity. **Four is exactly where this disjoint-support argument breaks.** The eight-index construction attains the remaining lower bound.

## Mathematical context

Signed anticommuting generators, Clifford algebras and the symmetric group action are established mathematics. See [Stembridge](https://doi.org/10.1016/0001-8708(89)90005-4), [Jones and Nazarov on the crossed product](https://arxiv.org/abs/q-alg/9712041), and [Wan and Wang, §2](https://arxiv.org/abs/1110.0263). For graph configuration spaces see [Harrison et al.](https://arxiv.org/abs/1304.5781) and [Maciążek and Sawicki](https://doi.org/10.1007/s00220-019-03583-5). The proof here concerns signed **permutations** with a prescribed negative square return. Flat transport, unrestricted linear representations and an actual quantum system have different premises. No literature priority is asserted.
