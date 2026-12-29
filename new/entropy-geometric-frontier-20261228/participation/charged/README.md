# Five charged planes force equal shares

[Participation](../README.md) · [Exact finite checks](check.py) · [Recorded output](check.log) · [Charge on silent pairs][q] · [F18][turn]

Take $k$ mutually silent copies of the binary plane in which every nonzero vector is charged. Write $V$ for their orthogonal sum, $q(x)$ for the parity of the number of nonzero components of $x$, and $B(x,y)=q(x+y)+q(x)+q(y)$. A **charged plane** is a two-dimensional subspace with all three nonzero vectors charged. Its three points compare positively in pairs. A **frame** here means an unordered orthogonal decomposition of $V$ into $k$ charged planes.

Give each charged plane $P$ a single real value $p(P)$, the same wherever it occurs. Ask only that

$$
\sum_{P\in F}p(P)=1\quad\text{for every frame }F.
$$

**Result.** Apart from the single plane at $k=1$, the equations force $p(P)=1/k$ exactly when $k\ge5$. No positivity, symmetry of $p$, or prior on frames is used. In the three exceptional sizes, even nonnegative solutions let any chosen plane take every value in $[0,1]$.

| $k$ | Charged planes | Frames | Independent real freedoms |
|---:|---:|---:|---:|
| 1 | 1 | 1 | 0 |
| 2 | 2 | 1 | 1 |
| 3 | 120 | 40 | 80 |
| 4 | 1,120 | 11,200 | 35 |
| 5 | 23,936 | 53,616,640 | 0 |
| $>5$ | formula below | formula below | 0 |

The operational question splits in two. The turns can put every frame within reach under the specific closure conditions below. Requiring every reachable frame to share **one additive, normalized reading** is a separate condition. Bare reuse of a distinction does not say that a numerical reading exists. These shares concern planes. No frequency for visits, directions within a plane or raw packet occurrences follows automatically.

## Which frames can actually be reached?

Suppose each original plane contributes an active pair. Also allow any set of charged initial items with several nonzero components. Keep every generated label available, with $x+y$ available whenever $B(x,y)=1$. These are assumptions about possible constructions, independent of any schedule. Form a graph on the original planes by connecting two whenever some initial item uses both.

**Closure lemma.** The available labels are exactly the charged vectors supported inside a single connected component.

*Proof.* The local pairs give all three choices on each individual plane. Adding a suitable local item to a label changes any one occupied entry to either other nonzero value by a positive comparison. Thus all fillings of any available support are available. On two odd supports $A,D$, choose different entries exactly on an odd subset $E$ of their intersection, and match the others in that intersection. The pairing is one. The sum has support $(A\triangle D)\cup E$. In particular, two fillings of the same support yield every odd subset.

Two triples meeting in one position yield all five positions, hence all triples in their union. If they meet in two positions, retaining either shared position gives the two missing triples on four positions. Two sets of size at least three carrying all their triples can therefore be merged whenever they meet. For any mixed triple in their union, cover it by one triple from each set through a common position. Repeating gives every triple in each nontrivial component. Any larger odd support can be built by adjoining two positions at a time with a triple meeting the previous support once. Conversely, different components are silent to one another, so no positive sum can cross them. ∎

**Frame reachability.** Allow a generated charged actor $a$ to apply the same F18 turn $T_a x=x+B(a,x)a$ to the entire current frame. This preserves $q$ by polarization. In a connected component of size $j\ge3$, every unordered frame is reachable in at most $4(j-2)$ such turns once the actors are available.

Indeed, one charged vector $x$ can be sent to any other $y$ by $T_{x+y}$ if they compare positively. For distinct silent $x,y$, choose charged $z$ comparing positively with both. These two independent linear conditions define an affine space of dimension $2j-2$. If $q$ vanished throughout it, polarization of its second differences would make its direction totally isotropic for $B$. This is impossible because $2j-2>j$ and $B$ is nondegenerate. Going via $z$ takes two turns.

With the first vector now fixed at $y$, move its current partner $u$ to the desired partner $v$. Both pair positively with $y$. If they differ and compare positively, $T_{u+v}$ does this and fixes $y$. If distinct and silent, first use $T_y$, then $T_{u+y+v}$. Align one plane this way and repeat in its orthogonal complement. At two planes the unordered frame is unique by the count below.

Consequently reachable frames form a Cartesian product over components. For $k\ge3$, connectedness is necessary to reach every frame too. Across distinct components a charged vector occupying three original positions can be chosen. Turning the original frame by that vector would produce a plane crossing components, whereas all available turns preserve each component. When only reached planes are assigned values, the number of free parameters is

$$
(c-1)+\sum_{i=1}^c \delta_{j_i},
$$

where $c$ counts components, $j_i$ are their sizes and $\delta_j$ is the final column above. Holding other components fixed shows each component subtotal is constant across its own frames. The subtotals sum to one and can be split uniformly inside each component, with independent local zero-sum deviations. Unreached planes would add completely unconstrained variables.

## Counting and the frame equations

In a nondegenerate binary quadratic space of dimension $2j$, put $v=2^j$. The sum of $(-1)^{q(x)}$ over the space is $sv$ for a sign $s$. Indeed a symplectic basis splits the space into planes. Each is either charged, with sum $-2$, or hyperbolic, with sum $2$, and sums multiply. Two charged planes can be exchanged for two hyperbolic ones. In charged bases $e_i,f_i$, the vectors $e_1+e_2,f_1+e_2$ give a hyperbolic plane and the sign makes its complement hyperbolic. Thus dimension and sign suffice for isometry. In particular any orthogonal family of charged planes in our space extends to a frame, since the complement has the sign of the requisite number of charged planes.

Write $n,t,N$ for the counts of charged points, charged planes through one charged point and all charged planes, respectively. Then

$$
n(v,s)=\frac{v(v-s)}2,\qquad
t(v,s)=\frac{v(v-2s)}8,\qquad
N(v,s)=\frac{n(v,s)t(v,s)}3.
$$

The sign sum gives $n$. For any charged point $x$, translation by $x$ toggles charge on $x^\perp$, so $v^2/4$ charged points are silent to it. Its remaining charged partners come two per plane, giving $t$. Count incidences for $N$. At dimension zero set $N(1,+1)=0$.

Return to $w=2^k$, $\epsilon=(-1)^k$, and abbreviate $n=n(w,\epsilon), t=t(w,\epsilon), N=N(w,\epsilon)$. Frame counts obey $f_0=1$, $f_k=Nf_{k-1}/k$ by marking one plane. Let $A$ connect two distinct orthogonal charged planes. Its degree is $d=N(w/2,-\epsilon)$. Let $M$ be the zero-one incidence matrix of frames against planes. For $k\ge2$,

$$
M^\top M=f_{k-1}I+f_{k-2} A,\qquad
\frac{f_{k-1}}{f_{k-2}}=\frac{d}{k-1}.
$$

Hence $p-1/k$ is exactly an eigenvector of $A$ at $-d/(k-1)$ or zero. For $k=2$ there is only one pair. For $k=3$, each plane lies in one frame, giving 40 independent triples. The asserted freedoms and endpoints follow at once in those sizes.

## Spectrum from the charged points

For $k\ge3$, let $R$ have rows indexed by charged points, columns by charged planes and entries recording membership. Use real matrices. The space of plane readings splits orthogonally as $\operatorname{im}R^\top\oplus\ker R$.

On charged points define $C_{xy}=(-1)^{B(x,y)}$. Taking the sum over charged $z$ of $(-1)^{B(x+y,z)}$ by writing the charge indicator as $(1-(-1)^{q(z)})/2$ gives

$$
C^2=\frac{w^2 I-\epsilon w C}{2},
\qquad C\mathbf 1=\frac{\epsilon w}2\mathbf 1 .
$$

Here the full character sum vanishes off zero, and translating $z$ by $x+y$ evaluates the signed sum since $q(x+y)=B(x,y)$ for charged $x,y$. The same calculation with a single charged $x$ gives the row sum. Thus the only eigenvalues are $-\epsilon w,\epsilon w/2$. Their multiplicities are $m=n(w-2\epsilon)/(3w)$ and $n-m$ by the trace.

Two different charged points share a plane exactly when they pair positively. Hence $RR^\top=tI+(J-C)/2$, with $J$ the all-ones matrix. It is positive definite since $t>w/2$. In particular $R^\top$ is injective.

Set $u=t(w/2,-\epsilon)$. The entry $(AR^\top)_{P,x}$ equals $u$ if $x\perp P$ and zero otherwise. The indicator of silence is $(1+\sum_{y\in P\setminus\{0\}} C_{yx})/4$ by summing a character on $P$. Consequently for every centered point reading $g$,

$$
AR^\top g=\frac u4 R^\top Cg .
$$

This accounts for the constant eigenvalue $d$ and the eigenvalues $-\epsilon wu/4,\epsilon wu/8$ with respective multiplicities $m,n-1-m$. The orthogonal complement $\ker R$ is also invariant because $A$ is symmetric.

## What point sums miss

The entry $(A^2)_{P,Q}$ counts charged planes in $P^\perp\cap Q^\perp$. Project $Q$ onto $P$ and $W=P^\perp$, and call its image in $W$ the subspace $L$. The desired intersection is $L^\perp$ inside $W$. Put

$$
X=N(w/4,\epsilon),\qquad Y=N(w/4,-\epsilon),\qquad Z=16N(w/8,-\epsilon).
$$

Write $s$ for the number of nonzero points of $Q$ in $P$ and $r$ for the number in $W$.

| Relation | $s$ | $r$ | $L$ inside $W$ | $(A^2)_{P,Q}$ |
|---|---:|---:|---|---:|
| Equal | 3 | 0 | Zero | $d$ |
| Orthogonal | 0 | 3 | Charged plane | $X$ |
| Projection onto $P$ has rank one | 0 | 1 | Hyperbolic plane | $Y$ |
| Rank two, meeting in a line | 1 | 0 | Totally singular line | $4Y$ |
| Rank two, disjoint off zero | 0 | 0 | Totally singular plane | $Z$ |

At rank one the projection contributes zero to the polar form, so projection to $W$ is injective with nondegenerate image. Exactly one nonzero image point is charged. At rank two the projection onto $P$ preserves charge, so $L$ is totally singular, meaning $q$ vanishes on it. For singular dimension $h$, the quotient $L^\perp/L$ has dimension $2(k-1-h)$ and sign $-\epsilon$. To see this, split off one hyperbolic plane at a time using a nonzero singular vector and a partner pairing positively with it. Adding the vector to its partner if necessary makes that partner singular too. The remaining singular directions descend to the orthogonal complement. Each charged plane in the quotient has $2^{2h}$ lifts by arbitrary linear maps into $L$, explaining both factors.

The matrices with entries $s,r$ are $R^\top R$ and $(R^\top CR+3J)/4$. Both vanish on $\ker R$, as does $J$ since each plane has three points. Subtract from the table the entries $Z+(4Y-Z)s+(Y-Z)r$. Only the equal and orthogonal rows remain. Therefore on $\ker R$,

$$
A^2=(d-12Y+2Z)I+(X-3Y+2Z)A
=\frac{w^4}{2048}I+\frac{w^2}{64}A .
$$

The two possible eigenvalues are $2b,-b$ with $b=w^2/64$. Their multiplicities follow from dimension and $\operatorname{tr}A=0$. The first is

$$
\frac13\left(N-n-\frac{d+(u/4)(n-\epsilon w/2)}{b}\right),
$$

and the second is the remainder in $N-n$. Add multiplicities when eigenvalues coincide.

## Threshold, stability and witnesses

Comparing the eigenvalues gives the least eigenvalue $-\rho_k d$ where

$$
\rho_k=
\begin{cases}
6/(2^k+2) & k\text{ even},\\
3/(2^k-2) & k\text{ odd}.
\end{cases}
$$

Indeed $u=w(w+4\epsilon)/32$, so the negative eigenvalue from the point readings is at least as large in magnitude as $b$. It occurs with positive multiplicity. Dividing by $d=n(w/2,-\epsilon)u/3$ gives the displayed ratios.

For any real errors $x(P)$, the frame Gram matrix now gives the **sharp** inequality

$$
\frac1{f_k}\sum_F\left(\sum_{P\in F}x(P)\right)^2
\ \ge\
k\bigl[1-(k-1)\rho_k\bigr]\frac1N\sum_P x(P)^2 .
$$

Equality holds on the least eigenspace. These are finite sums testing all equations. No probability of selecting a frame enters. At three and four the factor is zero. At five it is three. It stays positive thereafter because $2^k-2>6(k-1)$ for $k\ge5$. Set $x=p-1/k$ to obtain uniqueness. Alternatively, once the five-plane case is known, freeze all but five members in any larger frame. Every decomposition of their span has the same subtotal, hence all five values equal its fifth, by subtracting the constant solution. Any two members can be included among the five.

**Sharp obstruction at four.** Only the eigenvalue $-40$ contributes, from the $-16$ eigenspace of $C$, of dimension 35. Thus every freedom comes from summing one such point reading over each plane. Fix any plane $P$ and let $g$ be its point indicator. Then $(8I-C)g$ lies in the $-16$ eigenspace. Its plane sums are

$$
h(Q)=8s-4r+3 .
$$

In table order these are $27,-9,-1,11,3$. Consequently $1/4+h/36$ and $1/4-h/108$ are nonnegative on every plane and normalized on every frame. They give $1$ and $0$ respectively at $P$. Mixing them realizes the full interval. Mixing either with the constant solution gives strictly positive nonuniform witnesses.

## Reproduction

Run **python3 check.py** in this directory with Python 3.10 or later. The [log](check.log) covers every support family up to five original planes and every ordered charged pair for the four-turn construction at sizes three to five. For the adjacency check it counts neighbors in each of the five classes at every plane by bit sets. It then tests the annihilating polynomial on the column of one fixed plane. Transitivity on planes carries the result to every column. Diagonal entries of the Lagrange spectral projectors times $N$ recover multiplicities. The symbolic argument above covers all sizes without numerical inference.

[q]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L352-L357
[turn]: ../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md
