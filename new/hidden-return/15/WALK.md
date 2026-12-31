# Appendix B · The actual PairFold acquisition

## B1 · The state and the cut convention

Use the published [PairFold-6-v1 packet](source/six.json), [generator law](source/PairFold.lean) and [four-bin controls](source/Walk.lean). First arrival comes from [X9](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8c95d95b/new/paper-frontier/06/Walk.md). The [acquisition note](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5e321d41/new/paper-frontier/07-walk/Acquisition.md) credits the all-size schedule and path-polynomial argument to the user. We give proofs to fix the normalization for the new ranks, noise comparisons and reversible minima.

Take $n\ge3$ bins $0,\ldots,n-1$, $m=n-1$ cuts $0,\ldots,m-1$, inclusive. At each tick attempt one of the four signed unit coordinate moves with probability $1/4$. Blocked moves hold. Sort the pair. This is $I+\mathrm{sealedL}/4$. It uses one attempt per tick. Independent simultaneous discrete moves give another matrix.

Compare two triangular mass tables with the same initial row and column profiles. Extend their difference V by zero below the diagonal and let $W=(V+V^\top)/2$. Folding this symmetric lift returns V. Its margins vanish and stay zero under $W\mapsto W+(DW+WD)/4$ with D the reflecting path Laplacian. Define the double prefix $H_{ab}=\sum_{i\le a,j\le b} W_{ij}$, with boundary zero at $-1,m$ in either index. Summing the two second differences gives
$$
 T H=(L H+H L)/4,
$$
where L is adjacency of the path on m cuts. Reading cumulative vertical differences is $O H=\operatorname{diag} H$. Cumulative radial gaps are their negatives, by the zero lifted margins. **Either** endpoint suffices once both original profiles are supplied.

Initially $O H=0$. Above the diagonal $X_{ab}=2H_{ab}$ is the triangular double prefix, since the transposed contribution sums whole zero columns. Mixed differences invert the prefix. Coordinate $X_{ab}$ multiplies the alternating square on rows $a,a+1$ and columns $b,b+1$, with positive near and far corners. The free dimension is $N=m(m-1)/2$. Every signed direction is attainable locally around a positive table.

<!-- page -->

## B2 · Exact observable rank and first detection

Write E for the symmetric zero-diagonal subspace. Let U send X to its initial H in E. Put $M_t=O T^t U$ and $y_t=M_t X$.

**Theorem 15.6.** Through tick h the rank is
$$
 \sum_{d=1}^{\min(h,m-1)}(m-d).
$$
For the nearest nonzero band $b-a=d$, the first nonzero output occurs exactly at d, with
$$
 y_d(i)=4^{-d}\sum_a {d\choose i-a} X_{a,a+d}.
$$
Indeed a path must close the separation. At the first date all paths are shortest, chosen by interleaving the two kinds of inward moves. Reflection gives two identical contributions of half weight. The coefficient of the leftmost nonzero entry survives. Subtract known bands and repeat. Thus the last possible arrival is $m-1=n-2$, attained by the outer square. This also proves that on **all** symmetric arrays the span of forward test rows through h is precisely the bands of width at most h, including the diagonal, using the Frobenius pairing.

**If only one initial profile is given.** With total mass known and only vertical profiles from time zero, the sharp horizon becomes m. For a zero-total comparison keep prefixes through index m, with $H_{mm}=0$. The last row and column now encode the unknown lifted marginal. They evolve tangentially by the one-coordinate reflecting rule on prefixes (neighbor weight $1/4$, hold $1/2$). Interior equations still use the four neighbors. In band d there are now $m+1-d$ entries for $d\ge1$. None reaches a cut earlier than d. At time d each entry contributes to its leftmost reachable cut a with nonzero coefficient, including $(a,m)$ via the straight path. No entry farther right contributes there. Triangular elimination recovers every band. The free $(0,m)$ proves sharpness. Reflect bins for the radial version.

<!-- page -->

## B3 · Half the width, exactly N reads

At tick $t=1,\ldots,m-1$ read the first $\lfloor(m+(t\bmod 2))/2\rfloor$ cuts. This is the [published plan](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b2371b26/new/paper-frontier/07-walk/pairfold.py). Here is a determinant proof.

Scale each reading by $4^t$. Order rows by $D=t+2i$ and columns by $a+b$. A path from $(a,b)$ to $(i,i)$ needs at least $a+b-2i$ steps. Thus the matrix is block triangular. In the equality block the coefficients are
$$
 {D-2i\choose a-i}
$$
with binomials outside range zero. All shortest paths decrease coordinates, including the mirror contribution. Columns run from $a_0=\max(0,D-m+1)$ to $a_1=\lfloor(D-1)/2\rfloor$. Rows start at $i_0=\max(0,\lceil(D-m+1)/2\rceil)$ and end at
$$
 \min(a_1,\lfloor(m+(D\bmod2))/2\rfloor-1).
$$
Subtract the endpoints to get exactly $a_1-a_0+1$ rows for $1\le D\le2m-3$. Also $i_0\le a_0$.

Divide each column by $\binom D a$ and multiply row i by the falling factorial $(D)_{2i}$. The entry becomes
$$
 (a)_i(D-a)_i=\prod_{j<i}\big[a(D-a)-j(D-j)\big].
$$
Factor the first $i_0$ terms from each column. They are nonzero. What remains is a monic polynomial basis of consecutive degrees at strictly increasing arguments $a(D-a)$. Its Vandermonde determinant is nonzero.

The count N is necessary even with deterministic adaptive linear taps. Along the replies of an interior preparation, fewer equations leave a nonzero kernel perturbation with exactly the same replies and choices. At $m-1$ dates this requires width at least $\lceil m/2\rceil$, attained with fixed sites.

<!-- page -->

## B4 · Why a whole profile can disappear

**Theorem 15.7.** For every positive odd t, $\operatorname{rank}M_t=m-1$. At every positive even t it is $m-2$. The input rank is N throughout the ordered acquisition once the last band arrives.

Use the symmetric matrices with Frobenius inner product. T is self-adjoint. An output functional f annihilates the experiment at t iff $T^t\operatorname{diag} f$ is diagonal. At odd t parity forces that diagonal to vanish. By self-adjointness $\ker T^t=\ker T$, and a diagonal lies in the kernel precisely when consecutive entries sum to zero. This gives one dependency.

For even $t>0$ write $T^t\operatorname{diag} f=\operatorname{diag} g$. Temporarily number the cuts $i=1,\ldots,n-1$. Put
$$
 F_k=\sum_i f_i\cos(ki\pi/n),\qquad x_k=\cos(k\pi/(2n)),\quad 0\le k\le n,
$$
and similarly G. The F coordinates modulo independent constants on each parity class give an isomorphism. Indeed if constant on each class, all differences below vanish, hence all sine-basis entries of the diagonal vanish. Dimensions agree.

In the path sine basis $p,q=1,\ldots,n-1$ those entries are $(F_k-F_l)/n$ at $k=|p-q|$, $l=\min(p+q,2n-p-q)$ by the product identity. All pairs $k<l$ of the same parity occur by taking $p=(l-k)/2,\ q=(l+k)/2$. The T eigenvalue is $\pm x_k x_l$. Hence the exact condition is
$$
 G_k-G_l=x_k^t x_l^t(F_k-F_l).
$$
In the class containing n this makes G constant and F constant except at n. In the other class take reciprocals $u_k=x_k^{-t}$. Summing around each triangle says the points $(u_k,F_k)$ are collinear. Conversely $F_k=A+B u_k$ works with $G_k=-B x_k^t$. Both classes have at least two members. There are exactly two free directions modulo constants.

<!-- page -->

## B5 · The four-bin histories

The [original I and II](https://github.com/WILLxORxBILLY/obelisk-everything/blob/718b49e8/2-core-and-proofs/20261222-repo-obelisk-v6/core/Obelisk/Pairs.lean#L129-L142) have half weights on $(1,2),(2,3)$ and $(1,3),(2,2)$ respectively. Thus $X_{12}=1/2$. The cumulative vertical gaps are
$$
 (0,0,0),\quad(0,1,1)/8,\quad(0,0,0),\quad(3,8,5)/128.
$$
At tick two the triangular tables still have total variation distance $1/2$. Every even observation ties, by parity. The affine mixture parameter is identified from cut one at tick one. It can be retained through the tie, or inferred later from a separating odd reading if waiting is legal. Given only the tied record, forecasting tick three requires an extra real coordinate for arbitrary mixtures, one bit for the two pure choices.

![The physical gap remains after a complete profile collision.](atlas/02.png)

A different control uses rows 0,1 and columns 2,3. It is invisible at tick one. At tick two the complete gap is $(1,2,1)/32$. The installed reading there is just $1/32$. These are **different records**. The [pinned peer proof](source/Walk.lean) applies the v6 generator. [Our replay](walk.py) transports the two positive mass tables separately and checks every supplied cut.

<!-- page -->

## B6 · A future query that needs no new register

**Theorem 15.8.** For an interior fibre with a linear transcript R and desired future response Q, the least number of additional real **linear** readings, freely chosen on the original input, is
$$
 \operatorname{rank}\begin{pmatrix}R\\Q\end{pmatrix}-\operatorname{rank}R.
$$
Use a basis of the extra rows. Necessity follows by varying inside the common kernel. In particular even an arbitrary decoder from R alone requires $\ker R\subseteq\ker Q$. For a fixed linear dynamics and a current-state record, repeat this inclusion for all futures. On an invariant domain closure amounts to invariance of the kernel under the update. For physically restricted taps the missing rows may have to be measured earlier.

At six bins the single tick-four record has rank three. All six odd-separation squares are invisible. In the remaining four columns ordered $02,04,13,24$ the exact response is
$$
 256 M_4^{\rm even}=
 \begin{pmatrix}
 9&1&4&0\\20&4&16&4\\15&6&24&15\\4&4&16&20\\0&1&4&9
 \end{pmatrix}.
$$
The seventh missing direction has $X_{13}=1,\ X_{04}=-4$, all else zero. It changes tick-six cut zero by $-3/1024$. Reflection gives the same change at cut four. In contrast
$$
 y_6(0)-y_6(4)=\tfrac{69}{4096}(X_{02}-X_{24})
 =\tfrac{23}{48}(y_4(0)-y_4(4)).
$$
Seven extra coordinates recover the original or all future profiles by C1. One suffices for the entire tick-six profile since odd bands stay invisible then. None is needed for that rim contrast. These signed controls become positive preparations by adding $1/100$ of each indicated direction to the uniform triangular table. The corner and central cells are disjoint and $4/100<1/21$.

**Sharp noisy query.** Among all tick-four data, use $69/256$ times the difference of cuts 1 and 3. Its error gain is $69/128$. Take $X_{02}=16, X_{24}=-16$ alone. The five gaps are $(9/16,1,0,-1,-9/16)$, attaining the bound by opposite perturbations. This improves the gain $23/24$ from the two rim cuts alone.

<!-- page -->

## B7 · Sharp margins with noisy taps

Use absolute error at most $\eta$ in every acquired cumulative mass. Two specified histories can be distinguished under worst-case errors exactly when their maximum tap gap exceeds $2\eta$, by intersecting intervals. For two half-mass pairings at separation d, the first-date full threshold is
$$
 \eta < \tfrac14\,4^{-d}\binom d{\lfloor d/2\rfloor}.
$$
It decays as $2^{-d}/\sqrt d$ up to absolute factors by Stirling. At six bins the latest corner 04 yields $(1,4,6,4,1)/512$ at date four. The full threshold is $3/512$ and the published plan's is $1/256$. There is no positive uniform threshold on arbitrarily small differences.

**Theorem 15.9.** For six-bin reconstruction measure maximum error in X per unit maximum reading error. The optimal gain with width three and ten taps on dates one through four is $248/3$, equal to that of all twenty taps. Restricting to three fixed sites raises the best ten-tap value to $584/5$. The published schedule costs 384.

![Each filled tile is one observed cut at one date.](atlas/04.png)

The values are exact for the linear space and locally sharp over positive tables for sufficiently small errors. They refer to cumulative measurements in physical units. Integer scaling of the rows without scaling noise would change the optimization.

<!-- page -->

## B8 · A dual witness that prices every design

For a full-column measurement matrix G the gain is
$$
 \sup_{\|Gv\|_\infty\le1}\|v\|_\infty
 =\max_j\min_{G^\top w=e_j}\|w\|_1.
$$
The equality follows by LP duality for each coordinate. Use those row combinations for the upper bound. For the lower bound, inputs at opposite perturbations of an interior table can both produce its unperturbed readings. Even adaptive tap choices with the same error budget see exactly that same branch. These extrema price signed differences directly, or a single measured table relative to a known reference.

For all twenty readings take $X_{02}=X_{24}=-8,\ X_{04}=248/3$, other entries zero. The largest output magnitude is one. Conversely the outer coordinate is recovered by
$$
 6 X_{04}=256 y_4(2)-48\big(y_2(1)+3y_2(2)+y_2(3)\big).
$$
Its row norm is exactly $248/3$. For all ten coordinates the moving schedule
$$
 013,\qquad123,\qquad124,\qquad2
$$
lists the cuts at the four consecutive dates. The inverse splits by parity. Maximum absolute row sums are $572/7$ on the odd block and $248/3$ on the even block. [Exact pricing](margin.py) computes the two inverses by elimination, with the full-record dual and primal witnesses in [margin.json](data/margin.json). [Rust replay](checks/audit.rs) verifies the lower bound and outer row identity by direct moves.

For fixed sites enumerate the ten triples of cuts and the ten-row subsets of their twelve available slots. Only six odd and four even taps can span. Reject singular subsets. Of the 82 invertible choices counted with their site sets, the best uses cuts 023 on the first three dates and cut 2 on the last. The original 012, 01, 012, 01 plan has its largest inverse row sum at coordinate 24. The [acquisition conditioning note](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5e321d41/new/paper-frontier/07-walk/Inverse.md) reports these same gains on designs optimized for smallest singular value. Its best free-location design uses four cuts simultaneously. Our maximum-error optimum needs only three per date and the lower bound includes redundant readings. The [two-atom delay theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5e321d41/new/paper-frontier/07-walk/Delay.md) optimizes over later dates under a discrete promise. Our deadline and real fibre matter.
