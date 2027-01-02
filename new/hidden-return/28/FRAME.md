# 28.5 · The eight turns fix the Gram matrix

Take [Integration 29](https://github.com/WILLxORxBILLY/obelisk-everything/tree/00ca83bf602561e19aabee09a855c6e2c0f41fb0/new/integration/report-29), no vertex, $T\ge1$ writes, exact agreement and even just a false return **cap** of $1/225$. Use its actual eight simultaneous turns, after any write. At the minimum closed quantum dimension $120^T$, all one-write preparations with a common current difference $x$ give the same line. On their 120-dimensional span, **every optimizer** has representatives unitarily equivalent to
$$
 u_x(i)=\chi_i(x)/\sqrt{120},\quad \chi_i(x)=(-1)^{B(i,x)},\qquad q(i)=1 .
$$
Consequently any added binary alternative at the stop has a single exact test at this budget, even with complex machines. For requested means $f(x)$, solve
$$
 -I\preceq M=M^\top\preceq I,\qquad
 \sum_{i+j=d} M_{ij}=120\,\widehat f(d),\qquad
 \widehat f(d)=256^{-1}\sum_x f(x)\chi_d(x)
$$
on **real** matrices, once per alternative. This test is necessary on layer one and sufficient at *every* depth for targets depending only on the last transported difference. This does not assert that later layers of each optimizer are copies of the canonical writer.

**Proof, first reduction.** Choose one ordered write per $x$ and send uniform independent choices only for the lower bound. At each step let $\rho_x$ be the images of the previous mean under these unitaries, $\rho$ their mean. The return effect for $x$ has expectation one at $\rho_x$, at most $(1+255/225)/256=1/120$ at $\rho$. Binary relative-entropy data processing gives $D(\rho_x\|\rho)\ge\log 120$. The average is the entropy increment. Saturation of the dimension forces a pure start and equality in each step.

<!-- page -->

## 28.6 · Why one turn cannot export a phase record

Here is the needed part of Integration 29.5's backwards argument. At final depth the mean is maximally mixed. Each return effect has trace at most $120^{T-1}$ but fixes the unitary image of the previous support, of dimension at least $120^{T-1}$ by entropy. Thus it is precisely that projection and the preceding mean is uniform on its support. Repeat after compressing effects to each successive previous support. This gives a tight frame of 256 pure lines at depth one with frame constant $32/15$. There the return effects compress to the corresponding projectors. The trace bound forces every off-diagonal squared overlap to equal $1/225$.

Now replace **one** diagnostic word by *any* single write followed by any legal turns giving the same $x$. These are fixed composite unitaries and can be used throughout the preceding experiment. The other 255 original lines still span the original space, since deleting one projector leaves a lower frame bound $32/15-1>0$. Thus the span is unchanged. Subtracting the two tight-frame sums forces the replacement projection to be identical. This works with arbitrary ordered representatives including equal pairs. Every actual turn therefore acts on this span and permutes the lines according to its specified turn on differences. There was no assumed invariance of an unobserved history.

Fix a unit representative of the zero line. Gauge all others to have positive inner product with it. Each turn fixes the zero line, so multiplying its implementing unitary by one scalar now permutes the representatives *exactly*. Write their Hermitian Gram as $G=I+H/15$. Then
$$
 H_{0x}=1\ (x\ne0),\quad H_{xx}=0,\quad |H_{xy}|=1\ (x\ne y),
 \qquad H^2=255I+2H .
$$
The last identity follows by expanding $G^2=(32/15)G$. The entries are constant on ordered pair orbits.

<!-- page -->

## 28.7 · Eight orbits, one solution

On distinct nonzero pairs, the eight simultaneous turns have exactly the eight orbits indexed by $(q(x),q(y),B(x,y))$. This small finite lemma has a direct [certificate](rigidity.py). Start with all 64,770 ordered pairs. Remove a seed, enqueue and remove each still-present neighbor under each of the eight permutations until exhausted, then restart. The indices are constant and no index recurs in a second component. For fixed first grade the counts by second grade and pairing are

| First | odd 0 | odd 1 | even 0 | even 1 |
|---|---:|---:|---:|---:|
| odd | 63 | 56 | 63 | 72 |
| even nonzero | 56 | 64 | 70 | 64 |

The same-charge entries are signs $s,t$ and $p,r$ since reversal stays in the orbit. Call the odd-to-even entries $z,w$. The $(x,0)$ equations and conjugation give
$$
 63s+56t+63z+72w=2,\qquad
 70p+64r+56z+64w=2.
$$
Multiplying the first by eight and the second by nine eliminates both unknown phases. Of the sixteen signs only $(-1,1,-1,1)$ survives. Then $7z+8w=1$, whence $z=-1,w=1$ by equality in the reverse triangle inequality. In this gauge $H_{xy}=-\chi_x(y)$ off zero for distinct indices. The canonical vectors have exactly this Gram after multiplying each nonzero vector by $2q(x)-1$, by the signed count. Equal Grams give a unitary on the spans.

Compress the extra mean observable to this span and take its real part on real vectors. Its expectation expands in characters, giving precisely the stated linear equations. Conversely install any feasible observables on the front slot of the canonical writer. This proves 28.5. Relabeling 1 and 2 alone preserves all the squared overlaps but changes the triple product at $(0,1,4)$. Overlaps alone would miss the oriented labeling. This control need not preserve the signed agreement law.

<!-- page -->

## 28.8 · The exact two-character region

For two distinct odd actors $e,f$, ask for one binary mean $c\chi_e+d\chi_f$. The region at the minimum is

* for $B(e,f)=1$, the disk of radius $7/15$,
* for $B(e,f)=0$, the Minkowski sum of the square $[-4/15,4/15]^2$ and the diamond $|c|+|d|\le1/5$.

These are full regions for specified means at **every** grade. They also bound those two Fourier coefficients when other modes are unrestricted.

**Proof.** On odd coordinates let $J_g$ be translation by $g$ with missing endpoints zeroed. The support function in direction $(s,t)$ is at most $\|sJ_e+tJ_f\|_1/120$ by trace duality (trace norm). Partition grades by cosets of $\langle e,f\rangle$. For pairing one the quadratic on each square has one or three odd corners. Counting 120 among 256 gives 28 triples and 36 singletons. On a triple the sum is a weighted two-edge star with eigenvalues $0,\pm\sqrt{s^2+t^2}$. This proves the disk bound. The observable $M=(120/56)(cJ_e+dJ_f)$ attains every point in the disk without additional modes.

For pairing zero the restriction is affine. Counts are six full, ten empty and sixteen pairs in **each** of three directions. Indeed if $n$ are full each direction has $(56-4n)/2$ pairs by autocorrelation. Count the odd points to solve for $n$. Each full square contributes $4\max(|s|,|t|)$ and pairs contribute $32(|s|+|t|)$ in total. On pairs independently scale each surviving $e,f$ swap in $[-1,1]$, setting the third direction to zero. On all full squares use a common linear combination of the two swaps with absolute coefficients summing to at most one. This attains the claimed sum with exactly the requested modes.

<!-- page -->

## 28.9 · One source, a late BM alternative

Use $e=1,f=2$. Label the four preparations by
$$
 u=( (\chi_e+\chi_f)/2,(\chi_e-\chi_f)/2 ).
$$
Offer either the original panel stop or a switch to only the BM game with this initial label. Both requests concern the same pair after the same transports. The probes require means $\lambda u$ at identity, hence the sharp limit
$$
 \boxed{\lambda\le 7\sqrt2/15}.
$$
For the alternative pair $(1,8)$ the identity limit is $11/15$. The BM value $1/2$ is inside both. No additional persistent dimension is needed at this contrast. A read is one binary setting. Requiring a joint sample with panel return, or correlation with an unreleased sample index, changes the test.

For the **positive pair**, put $R=2^{-1/2}\left(\begin{smallmatrix}1&1\\1&-1\end{smallmatrix}\right)$. In each star order the leaves by the two edge labels. Conjugating a probe by the direct sum of a fixed center and a real orthogonal leaf matrix acts by its transpose on the two coefficients. The probe matrix of columns in this basis is proportional to $R$. For reflection $S$, use leaf matrix $R S R^\top$, so pulled-back probes have columns proportional to $RS$. Use the same matrix with a common minus sign on both leaves with probability $(1-a)/2$, the plus choice otherwise. Act trivially on singletons. This fixed channel multiplies the row of means by $aS$. Thus every sequence, even with unequal strengths, works using only the front slot **after** switching to open operations. For $S_0,S_1$ the matrices are signed permutations. At half contrast the two unrotated read coefficients are $\pm15/28$. Rational strengths permit rational superoperators here.

The alternative menu is defined externally by commands. There is no decoder with access to the preparation or the elapsed word. A machine also responsible for flagging illegal continuations needs its own mode distinction. The construction does not permit going back to the panel after an open step.

<!-- page -->

## 28.10 · Price of refusing the open channel

For the actual BM-010 menu $I,A,B$ even the switch may remain **closed**. Instead of the random sign give the leaf matrix the common phase $a+i\sqrt{1-a^2}$ in each triple. The incoming density is real so the expectation of each real star probe retains only the factor $a$. The two probes work with the same unitary, no record of the chosen gate and no free switch coin. This proves a minimum of $120^T$ even for the enlarged menu, by restriction to the panel.

For **all words**, closed finite classical and quantum devices both fail for any repeated gate of strength strictly between zero and one and any nonzero preparation contrast. Along a subsequence of even powers the gate converges to the identity by compactness, whereas the corresponding target means converge to zero. Already for the phase construction at $AA$ the factor is $2a^2-1$ instead of $a^2$. The distinction is the December 21 fixed-versus-refreshed shift test applied to successive contacts.

For an open implementation an unread sign environment per use suffices. Erasure, environment preparation, phase synthesis and samples of an arbitrary real probability have no free physical implementation here. The construction for one gate uses exact algebraic parameters at the BM-010 optimum. It makes no rational synthesis claim.

**Scope of the comparison.** The three stop choices (panel, X, Z) are exclusive. An A or B command ends access to panel questions. Identity uses the very same X and Z probes as the gate continuations. If a gate name is passed to the decoder, a grade tape can simply use different responses. If an intermediate read is announced, posterior and physical state may both change. Neither modified protocol has the price derived below.
