# The exact entropy cost of four signs

[Reading copy](Signs.pdf) · [Proof and replay ledger](Replay.md) · [The open bound](../reduction/README.md#the-cost-of-a-nearly-fixed-xor) · [December 21 geometry](../Geometry.md)

**At equilibrium the positive sign product requires exactly**

$$
\boxed{4+\tfrac12 h_2(1/\sqrt2)=4.436214669928\ldots\ \text{bits}.}
$$

Here $h_2$ is binary entropy. The negative product needs $3.600876036693\ldots$ bits. Changing the product costs **0.835338633235… bits** while the radius, the conditional entropy and the statistics of every batch through three probes all stay fixed.

This is the entropy of the population of distinct total responses. The experiment retains three answers and asks a fourth on the same sampled word. The signs say which of the two answers is more likely on each of four pairs of records. They can change the amount of information the other two entries must carry.

The result holds at every radius of the balanced disk on the sharp conditional envelope. Two different families minimize. The first wins at equilibrium. The second wins in a thin annulus around $r=\sqrt3/2$ and has a sharp dip there. The proof uses exact finite elimination, an inequality for every real interpolation and explicit words of turns.

## The formula for every radius

Write $\eta(t)=-t\log_2 t$ for $t>0$, with $\eta(0)=0$, and $g(b)=h_2((1-b)/2)$. At depth zero put

$$
\beta=\sqrt{1-r^2},\qquad u=\min(\beta,1-\beta),\qquad
D(u)=\eta(1+u)+\eta(1-2u)+\eta(u).
$$

Keep every test through three probes maximal and the conditional entropy at $g(\beta)$. For **each fixed positive-product pattern** the exact minimum in bits is

$$
\boxed{H_+(\beta)=4+\tfrac12 h_2(\beta)+\tfrac14\min(0,D(u)).}
$$

There is one root $\tau$ of $D$ strictly between zero and one half. It lies between $0.46143747566990$ and $0.46143747566991$. The extra term is negative just for $\tau<\beta<1-\tau$. Equivalently the open annulus has radii

$$
\sqrt{1-(1-\tau)^2}<r<\sqrt{1-\tau^2},
$$

approximately $0.8425855490$ and $0.8871727318$. The minimum at its central bias $\beta=1/2$ is $4.405639062230\ldots$ bits. Both ends of the full radius interval have minimum four. At $\beta=0$ all signs disappear and the two product classes coincide.

The minimum for each negative pattern is $H_-(\beta)=3+g(\beta)$. For either product the full attainable range runs from its minimum to $5+g(\beta)$, with no gaps. Exact irrational probabilities describe allowed real laws. A finite table of equally counted occurrences has a separate arithmetic condition.

## From turns to six independent entries

Use the connected five-leaf star from the [response reduction](../reduction/README.md#an-entropy-test-the-entire-pair-family-misses). The centre $s$ meets leaves $a,b,c,d,e$. No two leaves meet. New indexed probes can have arbitrary old comparison columns. Old actors keep their expressions. One batch evaluates the same old word, with all its requested probes present.

The [F18 turn](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) adds the actor when the comparison is one. The four silent differences between $a$ and the other leaves form a basis of the zero-charge radical. Label the other leaves $1,2,3,4$ and write $u_i=a+i$ in binary name coordinates.

For $i\ne j$, make $a+i+j$ by turning $s$ successively by $j,i,a,s$. All four comparisons are one. Now turn a target by the four mutually silent actors $a,i,j,a+i+j$. Expanding the four contributions for incoming column $f$ gives

$$
u_i f(u_j)+u_j f(u_i).
$$

An old listener sees zero. A new probe listening to itself also sees zero. A pair with columns dual to $u_i,u_j$ reads one. Composing these words adds the effects since old columns are unchanged. Thus all six entries of a binary alternating matrix $K$ are independently realizable.

Within a fixed fibre of single-probe answers these are **all** possibilities. A relative change invisible to every single probe has silent image and zero self-pairing on every column. Its bilinear matrix is therefore alternating and supported on these four directions. This also follows from the [general reduction](../reduction/README.md#the-area-hidden-from-every-single-probe). No larger orbit classification is needed for this star.

The same proof below applies to any such complete four-direction fibre. With more directions it applies to the response restricted to any chosen four. Independent fair entries outside that block extend either witness with the required low-rank statistics. Their addition changes the entropy of the full response, so the formula in that setting concerns the four-direction marginal.

## Which laws does the experiment permit?

Reorder the six entries as

$$
R=(K_{12},K_{13},K_{14})=(x,z),\qquad
T=(K_{34},K_{24},K_{23})=(y,w).
$$

Here $x,y$ are two-bit vectors, $z,w$ are bits and all coordinate arithmetic is binary. The retained record is $R$. The question is $X=(-1)^w$.

For a character with coefficients $(u,a;v,b)$ consider

$$
(-1)^{u\cdot x+az+v\cdot y+bw}.
$$

The four-dimensional alternating determinant of its coefficient matrix is $(u\cdot v+ab)^2$, by expansion in the displayed order. A nonzero coefficient has rank two exactly when this vanishes. Every such coefficient is a single pair question, since a rank-two alternating tensor splits as a wedge. Every parity of comparisons on at most three probe directions has rank at most two. Consequently all required observations are maximal exactly when **all 35 nonconstant characters with $u\cdot v+ab=0$ have expectation zero**. Character inversion on each probe span proves sufficiency for its full joint law.

In particular $R$ is uniform. The conditional mean of $X$ has only record frequencies with $a=1$. Thus it has the form

$$
\mathbb E(X\mid x,z)=(-1)^z f(x).
$$

The bit is balanced. Its unresolved variance is $U=r^2=1-\frac14\sum_x f(x)^2$. The [sharp conditional bound](../reduction/README.md#the-entire-conditional-entropy-region) gives $H(X\mid R)\le g(\sqrt{1-U})$, with equality exactly for constant $|f|=\beta$. This follows by strict concavity of $v\mapsto g(\sqrt{1-v})$ on $[0,1]$. It is this equality family that carries the sign invariant.

## The positive sign and the local constraints

If the four signs multiply to $+1$, their bit exponents sum to zero. A function of two bits with that property is affine, say $\ell\cdot x+c$. Replace $w$ by $w+\ell\cdot x+c$ and $y$ by $y+z\ell$. This involution preserves entropy and the test family. The two new terms in $u\cdot v+ab$ cancel. We can therefore take $f=\beta$ everywhere.

Put $p=(1+\beta)/2$ and $q=(1-\beta)/2$. At a fixed $x$, use four nonnegative rows over $y$,

$$
P_z(y)=\Pr(y,w=z\mid x,z),\qquad
Q_z(y)=\Pr(y,w\ne z\mid x,z).
$$

The two $P$ rows sum to $p$ each and the two $Q$ rows to $q$ each. For a nonzero two-bit direction $d$ let $P_z^d$ denote the sum with signs $(-1)^{d\cdot y}$ and likewise for $Q$. Set

$$
a=(P_0^d+P_1^d)/2,\quad A=(P_0^d-P_1^d)/2,\quad
b=(Q_0^d+Q_1^d)/2,\quad B=(Q_0^d-Q_1^d)/2 .
$$

A prime means evaluation at $x+d$. The exact matching condition is

$$
\boxed{(a',A',b',B')=(-b,-A,-a,-B).}
$$

Indeed for any nonzero triple $t=(d,e)$ the conditional expectation of $(-1)^{t\cdot T}$ changes sign under $R\mapsto R+t$. Its allowed Fourier frequencies pair to one with $t$, which proves both directions. For $e=0$ the totals $P_z^d+Q_z^d$ reverse sign. For $e=1$ the differences $P_z^d-Q_z^d$ exchange $z$ positions. Solving gives the box. The remaining triple $(0,1)$ is handled by the row sums.

## A relaxation that turns out to be exact

Every signed row sum has magnitude at most its row mass. At the neighbor, the two signed $P$ readings are $-b\pm A$ and the two signed $Q$ readings are $-a\pm B$. Thus at the current record pair alone we have

$$
\boxed{|b|+|A|\le p,\qquad |a|+|B|\le q}
$$

for **each** nonzero $d$. [Local.lean](Local.lean) checks both the matching algebra and these projected inequalities. No independence assumption on the rows has entered.

Keep just the four row sums, nonnegativity and these inequalities. This yields a polytope in sixteen entries with one variable bias. It drops the requirement that all four record pairs fit together. Its value is a lower bound until we construct matching global laws.

For a block $V=(P_0,P_1,Q_0,Q_1)$ put $E(V)=\frac12\sum_i\eta(V_i)$. By the chain rule,

$$
H(K)=3+\tfrac14\sum_x E(V_x).
$$

A common lower bound on $E$ is sufficient. If the bound can be attained simultaneously, equality of the total forces equality in every block.

The key point is to retain $\beta$ as a variable while finding the vertices. In a slice of prescribed bias, every point is a convex combination of old vertices at that bias and points interpolated between two vertices bracketing it. Indeed take any vertex decomposition and constrain its coefficients by total mass one and the mean bias. An extreme coefficient vector has at most two positive coordinates, since otherwise a nonzero perturbation keeps both constraints. Decompose into those extreme vectors.

Strict concavity of $E$ on the mass simplex now reduces the minimum and **all** equality cases to these individual tests. This argument works even when the chosen pair is not an edge of the original polytope.

## The finite part of the proof

Scale each block by 12 so it sums to 24 and write $b_*=6\beta$. In the following list zeros are omitted and exponents in parentheses mean repetition. The exact vertex list, grouped by the multiset of entries, is

$$
\begin{array}{c|l|r}
b_* &\text{positive entries of }12V &\text{vertices}\\ \hline
0 &6^{(4)}&64\\
2 &8,4^{(2)},2^{(4)}&144\\
2 &4^{(4)},2^{(4)}&48\\
3 &9,3^{(5)}&32\\
3 &6^{(2)},3^{(4)}&96\\
6 &6^{(4)}&6
\end{array}
$$

Here and below the finite claims are computer-assisted. The complete [integer verifier](polytope.py) uses only the Python standard library. Its [output](polytope.log) is reproducible. The following is the certificate algorithm.

Before the 24 linear cuts, the endpoints $p=q$ and $q=0$ are products of simplexes with 256 and 16 vertices. Each row puts all its mass on a single value of $y$. Interpolate fixed normalized rows to obtain any intermediate point. For each cut retain all vertices on its nonnegative side and add precisely the intersections of strictly crossing edges.

To recognize an edge, intersect the tight constraints at the two vertices. Their common face must contain exactly those two vertices. This test is exact because every face is the convex hull of its vertices. A newly cut vertex must be in a former edge or be a former vertex, since a single plane cannot cut a face of dimension two or more at an isolated relative interior point. On each crossing use the two signed slacks to form the positive linear combination with slack zero, then divide by the integer gcd. All constraint forms are homogeneous in the rows. The verifier repeats in reverse cut order without the optional dimension shortcut and obtains the same 390 vertices.

## Why finitely many comparisons cover a continuum

Let $a,b$ be the endpoint distributions of one interpolation, $c,d$ those of a proposed lower curve over the same interval. Here divide the scaled rows by 24 so each vector sums to one. The block entropy plus the three record bits equals two plus the entropy of this normalized vector.

Suppose $H(a)\ge H(c)$, $H(b)\ge H(d)$, and for all $\lambda\ge0$,

$$
\sum_i(a_i-\lambda b_i)_+\ \ge\ \sum_i(c_i-\lambda d_i)_+ .
$$

Then for every $0\le t\le1$,

$$
H((1-t)a+tb)\ge H((1-t)c+td).
$$

**Proof.** Draw an endpoint with probabilities $1-t,t$ and then draw its label. For interior $t$, set $m_i=(1-t)a_i+tb_i$ and $s_i=(1-t)a_i/m_i$ when occupied. This is the posterior probability of the first endpoint. For each threshold $z\in[0,1]$ the expression

$$
\sum_i m_i(s_i-z)_+=\sum_i((1-z)(1-t)a_i-ztb_i)_+
$$

is at least its counterpart. The posterior means agree. Therefore expected binary entropy of the endpoint given the label is smaller or equal. To see this, linearly interpolate binary entropy on the combined finite posterior support. The interpolant is an affine function minus a sum of positive multiples of these hinges, by decreasing secant slopes. If any original hinge inequality is strict, a strict one occurs at an interior knot and the posterior comparison is strict by strict concavity.

The chain rule for endpoint and label proves the assertion. A strict hinge gives strictness throughout the open interpolation. [Hinge.lean](Hinge.lean) proves the non-strict result for arbitrary finite measures and all nonnegative mixing coefficients, including zero masses.

## Three possible interpolations survive

In units of $12V$ the two proposed lists are

$$
\begin{aligned}
B(b_*)&=(6,6,b_*,b_*,6-b_*,6-b_*),\\
A(b_*)&=(6+c,6-2c,c,c,c,6-c,6-c),\\
c&=\min(b_*,6-b_*).
\end{aligned}
$$

The order of entries in these lists is kept fixed during interpolation. The $B$ list is affine on the full interval. The $A$ list is affine on each side of three.

For a pair of vertices of distinct levels, use $A$ if either is the level-three vertex type containing a nine. Otherwise use $B$. For each endpoint $v$ with comparator $w$ check $\prod v_i^{v_i}\le\prod w_i^{w_i}$ over positive entries. Taking logs proves the required entropy order. At an isolated vertex compare with the smaller entropy of the two lists.

For the hinge inequalities retain the paired entries $(a_i,b_i)$ of the vertices. For each nonzero second coordinate in **either** list test the ratio $n/d$ of first to second coordinate, using integers $\sum_i(d a_i-n b_i)_+$. The order at zero follows from equal totals, and beyond the last ratio both sums are constant. Between ratios the sums are affine. This proves every required inequality.

The [verifier](polytope.py) checks 47,360 pairs grouped into 110 paired spectra. All comparisons pass. Except for the following three families there is a strict hinge. In each exception the paired masses agree with the comparator up to permutation and zero padding.

$$
\begin{array}{c|c|r}
\text{list}& b_*\text{ endpoints}&\text{labelled block pairs}\\\hline
B&0,6&96\\
A&0,3&224\\
A&3,6&96
\end{array}
$$

This proves the lower bound, including interpolation at irrational biases. The counts here refer to local blocks. We still need laws that attain them.

## Why the dip has exactly two boundaries

Converting list $B$ to bits gives $H_B=4+\tfrac12 h_2(\beta)$. For list $A$ the value is

$$
H_A=4+\tfrac14\big(\eta(1+u)+\eta(1-2u)+3\eta(u)+2\eta(1-u)\big).
$$

The difference is precisely $D(u)/4$. This is a comparison of the two attainable lists at a fixed bias. Since the function $-x\log x$ is strictly concave on the nonnegative reals, $D$ is continuous and strictly concave on $[0,1/2]$. Further,

$$
D(0)=0,\quad D(1/3)>0,\quad D(1/2)<0.
$$

The middle inequality reduces to $3\log 3>4\log 2$. Continuity gives the interior root. Strict concavity with the zero at the origin forces positivity up to the root and negativity afterwards. [Switch.lean](Switch.lean) checks existence, uniqueness and both strict signs.

The [rational calculation](bounds.py) encloses the root, both radii and the equilibrium values. It expands $\log x=2\sum_{i\ge0}y^{2i+1}/(2i+1)$ with $y=(x-1)/(x+1)$. A geometric tail bounds the error. All reported inequalities use fractions and integer square roots. The plots are illustrations.

The two formulas are symmetric under $\beta\mapsto1-\beta$. In particular there are **two global maxima of the minimum**, at the switching biases. The outer formula increases strictly until the first switch. On the inner part the entropy of the affine list is strictly concave, so its minimum on that interval lies at an endpoint. To check the direction at the switch, differentiate the list formula on $0<u<1/2$,

$$
4H_A'(u)=\log_2\!\frac{(1-2u)^2(1-u)^2}{(1+u)u^3}.
$$

This is negative for $2/5\le u<1/2$, already negative at $2/5$ and strictly decreasing. Thus the minimum curve falls from each switch to the cusp at $u=1/2$.

## Attaining the two lists by actual responses

In all constructions $R=(x,z)$ is uniform. Write $x=(x_1,x_2)$, $k=(1,0)$, $l=(0,1)$, and $M x=(x_1,x_1+x_2)$. Thus $d\cdot Md=1$ for every nonzero two-bit $d$. All choices below give values of $(y,w)$ and hence complete six-entry matrices. Use the star words to realize them.

**Family B.** Put $h=(0,x_2+z)$. Use the following conditional outcomes with their indicated probabilities,

$$
\begin{array}{c|ccc}(y,w)&(h,1-z)&(h,z)&(h+k,z)\\ \hline \text{mass}&q&\beta/2&1/2\end{array}
$$

The two $z$ rows together give exactly list $B$ after scaling.

**Family A.** Write $m=Mx$. Use three endpoint laws.

* At zero, take $w$ fair and $y=m+wk$.
* At one half, give $w=1-z,y=m$ mass $1/4$. With $w=z$ use $y=m$ of mass $3/4$ when $z=0$. When $z=1$ use each of the three other $y$ with mass $1/4$.
* At one, take $w=z$ and let $y$ be uniform over $m+zl$ and $m+zl+k$.

Between adjacent biases mix the two given laws by linear interpolation in $\beta$. Their common entries line up as required. On the lower half, for instance, the $z=0$ majority mass is $p$ and its two minority masses are $\beta/2$ and $1/2-\beta$. The $z=1$ majority masses are $q,\beta/2,\beta/2$ and the minority mass is $q$. This gives the seven entries of list $A$. Above one half the same multiset results with $u=1-\beta$.

These are candidate probability laws on admitted words. The weights have been derived as minimizers of the stated problem. No probability operator or scheduling rule is added to the turn language.

## Verifying the constructions

For each law every $w$ has the required conditional probability. It remains to check every low-rank statistic. By linearity it suffices to check the endpoints. Consider coefficients $(u,a;v,b)$ as before, now writing $u$ for a two-bit frequency.

**Family B at zero.** Here $w$ is fair, $y=(1+z+w,x_2+z)$. A nonzero expectation requires $u=(0,v_2),a=v_1+v_2,b=v_1$. Then $u\cdot v+ab=v_2+v_1v_2+v_1$, which equals one for $v\ne0$. For $v=0$ only the constant survives.

**Family B at one.** The first bit of $y$ is fair and its second is $x_2+z$. A surviving term needs $v_1=0,u=(0,v_2),a+b=v_2$. For $v_2=1$ the product $ab$ is zero and the rank is four. For $v=0$ only the constant and the rank-four parity $z+w$ can survive.

**Family A at zero.** A surviving term requires $u=M^\top v$, $a=0$, $b=v\cdot k$. Every nonconstant survivor has rank four by $v\cdot Mv=1$. At one, $v_1=0$, $u=M^\top v$, $a+b=v_2$, giving the same conclusion as for the other family.

**Family A at one half.** For $v\ne0$ average $(-1)^{v\cdot y+bw}$ at fixed $(x,z)$ and factor out $(-1)^{v\cdot Mx}$. For $b=0$ the remaining values at $z=0,1$ are $1,0$. For $b=1$ they are $1/2,1/2$. A surviving term therefore has $u=M^\top v$ and either $b=0$ or $a=0$. Its rank is four. For $v=0$ use the already specified law of $w$.

This proves joint maximality for every batch through three probes. Undoing the sign change gives all eight positive patterns. [Independent verification](witness.py) checks the 35 characters, the 105 independent pairs and the signed means for each pattern at the listed test points.

## Counting all the equality cases

Strict concavity inside each slice forces a minimizing block to occur among the three paired spectra or the isolated minimizing vertices. At $b_*=2$ neither vertex type attains the smaller entropy. At $b_*=3$ only the type containing nine does. At a switch both adjacent families qualify. The [matching calculation](glue.py) gives the following exact counts for **one prescribed sign pattern** in the labelled coordinates, without identifying symmetries.

$$
\begin{array}{c|c|r|c}
\beta &\text{families}&\text{laws}&\text{support sizes}\\ \hline
0&\text{zero bias}&384&16\\
(0,\tau)&B&192&24\\
\tau&B,A&1152&24,28\\
(\tau,1/2)&A&960&28\\
1/2&A&64&24\\
(1/2,1-\tau)&A&192&28\\
1-\tau&A,B&384&28,24\\
(1-\tau,1)&B&192&24\\
1&\text{fixed parity}&12&16
\end{array}
$$

To reproduce the count, give each $x$ one of the surviving labelled blocks. For each neighbor direction $d$ require exactly the four equalities of the matching box. Check both endpoints of each affine interval. If simultaneous compatibility occurred at one isolated interior parameter, all four affine differences would vanish there. The script checks their common roots exactly, including cross-family matches at the switches. There are no isolated matches.

For the four vertices $0,1,2,3$ in binary order choose the first two compatibly, intersect their permitted lists for the third, and count the intersection of three lists for the last. This tests every edge exactly once per assignment. Distinct choices give distinct laws. A minimizing interior point of a chord must be extreme in its slice by strict concavity. Its smallest face in the unsliced polytope therefore has dimension one. This edge has unique endpoints, preventing double counting.

Thus the reflection $\beta\mapsto1-\beta$ preserves the minimum and its mass multiset away from the ties. It cannot bijectively transport all minimizers between the two sides of the dip. Even the two limiting populations at zero and unit bias have different counts.

## How much must survive to participate again?

Suppose the three entries of $R$ are already kept. The observer needs to answer any future pair query on this same word. Any two different remaining responses disagree on a pair, so the additional record needs one label for each response still possible within the largest fibre. Labels can be reused across fibres. This is exactly the [F15 recovery test](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md).

Among entropy minimizers, the **smallest supplementary alphabet sizes** are

$$
\begin{array}{c|r|r}
\text{regime}&\text{given }R&\text{given }R,X\\ \hline
\beta=0&2&1\\
B\ \text{interior}&3&2\\
A\ \text{interior, including }1/2&4&3\\
\beta=1&2&2
\end{array}
$$

At a switch one can use $B$. For interior $B$ each record has a two-point majority and one-point minority. In the central family away from the midpoint each pair of records contains seven responses. Some record therefore needs at least four labels. The two midpoint rows have sizes two and four. The explicit construction attains four throughout the central range. The largest row after also reading $X$ has at least three entries for every minimizing central block, as the [finite check](glue.log) verifies.

There are even distinct memory requirements at exactly the same optimal entropy. For $\tau<\beta<1/2$ only 192 of the 960 minimizing laws fit four extra labels given $R$. The other 768 require five. Given $R,X$, 384 laws fit three labels and the others require four. These are support sizes, without assumptions on encoding or how often a continuation is chosen.

## The other sign and the exact interval

For any law on this fibre, use the chain rule and the remaining two bits $y$,

$$
H(K)=3+g(\beta)+H(y\mid R,w).
$$

The upper value $5+g(\beta)$ follows at once. It is attained by using the prescribed conditional law of $w$ and choosing the two bits $y$ uniformly and independently. To check maximal pair statistics, every character with nonzero $v$ vanishes. When $v=0$ and $b=1$, the only possible nonzero correlations have $a=1$, as required.

For the negative product take the eight equal responses of [Star.obl](../reduction/Star.obl), in order $12,13,14,23,24,34$,

$$
\begin{array}{cccc}
000000&001100&100101&111001\\
110110&011010&010111&101011 .
\end{array}
$$

All $R$ are distinct. Every allowed nonconstant parity is balanced by direct enumeration. At $z=0$ three of the four $w$ values are one. Translating $x$ and optionally flipping $w$ produces all eight odd patterns. Translations use attainable hidden words. Mix with the law obtained by toggling $w$ alone in proportions $p,q$. Now $y$ is determined by $R$, and the lower chain-rule bound is attained.

For either sign product the minimizing law and the upper law have the same prescribed conditional means. Interpolation preserves them as well as all local tests. Entropy is continuous, so every intermediate value occurs.

At equilibrium $\beta=1/\sqrt2>1-\tau$ the positive minimum is attained by $B$. The negative minimum is $3+g(1/\sqrt2)$. Their difference is the exact cost of the sign constraint. Neither value is the one-bit comparison entropy or the conditional entropy $g(1/\sqrt2)$.

## Exact occurrence counts and native execution

If $\beta=a/b$ in lowest terms, the least number of equally weighted occurrences attaining the positive minimum is

$$
\boxed{16b.}
$$

Each occupied mass in a minimizing law is an entry of the appropriate list divided by 96. Equivalently in sixteenths, the $B$ list uses $1,\beta,1-\beta$ and the $A$ list uses $1+u,1-2u,u,1-u$. For $A$ the numbers $u,1-u$ both occur away from the endpoints, and for $B$ the corresponding statement holds for $\beta,1-\beta$. Their sum forces the count to be divisible by 16, then the reduced denominator forces the additional factor $b$. At both endpoints all sixteen masses are equal. The same lists give sufficiency by integer repetition. Thus irrational biases cannot be exact in finite equal counts, and rational approximation approaches every point.

The [native generator](witness.py) uses original indexed actors and their positive sums. It cancels repeated silent turns and tests six individual readbacks and a joint comparison. Each case is one distinct total response. The header specifies its multiplicity for a counted example.

* [Flank](Flank.obl) uses $\beta=2/3$ and 48 equally counted occurrences.
* [Lower](Lower.obl) and [Upper](Upper.obl) use $9/19$ and $10/19$ respectively, each with 304 occurrences.
* [Centre](Centre.obl) uses $1/2$ and 32 occurrences.

All four fit their claimed branch by the rational bound on $\tau$. The compiler checks the support, including the failures of recovery and the positive derivation of the joint bit. Counting and entropy are checked separately. No record identifier is added to the turn expressions. No assertion that the execution must visit these cases equally is used.

## What if the four magnitudes differ?

The simultaneous equilibrium requires the sharp conditional envelope. Specifying its radius alone is weaker. Here is an exact control **at the very same radius** $r=1/\sqrt2$ with four strictly positive conditional signs.

Mix equally two of the odd-pattern deterministic laws, with a single negative sign in the third and fourth position respectively. This gives $f=(1,1,0,0)$ and costs at most four bits. Let $b=200/10001$, $c=2/10001$. Use this mixture with weight $1-b-c$, the all-positive unit-bias four-bit law with weight $b$, and the full six-bit uniform law with weight $c$. The result has

$$
f=(1-c,1-c,b,b),\qquad (1-c)^2+b^2=1.
$$

All low-rank tests remain maximal. Entropy is at most $4+h_2(b+c)+(b+c)+2c<4.2$ bits by recording the choice of component first. Its conditional entropy is strictly below $g(1/\sqrt2)$ since the magnitudes differ. The positive formula would be false if applied using only the radius in this larger problem.

**Exact finite reduction for an arbitrary prescribed $f$.** Form the matrix of characters on the 64 responses using the constant, the 35 tested parities and the four characters with exponent $u\cdot x+z+w$ for two-bit $u$. The right side is one, 35 zeros and the four normalized Fourier coefficients of $f$. The rows are orthogonal, so the rank is 40. For each invertible 40-column restriction, solve once, discard negative vectors and take the minimum entropy of the remaining vectors, padding other entries by zero. This finite formula is exact even with zero biases. A vertex must have independent support columns, else a small signed null vector would split it. Extend its columns to a basis. Concavity puts a minimum at a vertex. The upper construction above ensures feasibility.

This larger calculation has a different input. The one-variable closed formula proved here covers the entire disk on the constant-magnitude equality family of the sign theorem.

## What the calculation forces

The same 35 parity tests admit a continuum of populations. The operational question specifies what is to be recovered on the same occurrence, and the resulting signs constrain which populations can achieve the smallest entropy. A seemingly local comparison of two choices produces an exact change of the minimizing support and its memory requirements.

At equilibrium the sign costs more than four fifths of a bit. In the annulus the law that is optimal at equilibrium ceases to minimize. At the two switches optimal distributions with different support sizes coexist. The measured radius and conditional entropy alone cannot reveal this difference.

The proof uses the admitted comparison extensions, a specific retained record, maximality of the stated batch observations and the conditional equality condition. It determines the least entropy compatible with those requirements. A claim that actual histories minimize entropy, or that an execution selects any of these laws, would require further evidence. These results give no packet weighting rule or physical interpretation of the sign.

[Reproducible proof and source ledger](Replay.md) · [Previous response geometry](../reduction/README.md) · [Original atlas](../atlas/Obelisk-atlas.pdf)
