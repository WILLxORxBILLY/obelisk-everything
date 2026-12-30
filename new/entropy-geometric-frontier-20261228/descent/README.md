# 21 · What does the second use reveal?

[Reading copy](Report.pdf) · [Interactive atlas](atlas/Atlas.html) · [Static plates](atlas/Plates.pdf) · [Exact data](atlas/) · [Evidence and replay](Replay.md)

## 1. What is forced

**The hidden distinction survives exactly when some admitted continuation can multiply the missing likelihood into view.** This statement has a precise scope. Fresh draws under the same conditional law multiply likelihoods. A moving word requires transporting the next test through the action. Fresh independent hidden controls erase the shared products.

Three results on the December geometry give different answers under these contracts.

* With the **same unknown active address**, seven independent signs can miss a change of operator spectrum. At the eighth the largest possible TV separation at fixed latitude is $(q-u^2)^4/8$. The defect gives the precise dimension added by the hidden directions.
* With the **same hidden translation**, four preparations suffice for the entire named array up to translation and the observable part of the translation law. Thirty passive raw-leaf calls are necessary in the worst case. Twelve suffice with the declared three-leaf control. Five Walsh coordinates also realize the observer's full $1,6,11,12$ hierarchy on a single latitude.
* With the **same repaired switch**, the named one-step law can be exact for every implementation and still miss a distinction that needs ten sign calls. The sharp advantage in TV is $1/2832334848$.

[Appendix A](Native.md) checks the raw controllers. [B](Peers.md) tests the observer and Beal transfers. [C](Return.md) proves three different sharp precision exponents near period 12. [D](Precision.md) prices the rational waiting law, including reversible ports. All claims concern specified readings of the reconstructed Fork. None selects a clock.

**New head comparison.** [Appendix E](Refresh.md) proves that the fourth-turn error sharply bounds conditional entropy. Zero error is equivalent to common coordinates for the named orbit lines. Both rational repairs maximize the obstruction angle on their cyclic lists. The same appendix prices labelled and unlabelled Beal probes separately.

### 1.1 The operational descent test

Use the [Obelisk algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/20cfac6943d7abb2aae1c2fff642cd7a3c4e78e3/algorithm-20261223/ALGORITHM.md). For the F12 formulation, cases are latent response laws $i$ in a finite list. A reading is a legal script on one preparation with its actual outcomes. The target is the distribution of the requested joint answers. The allowed actions specify whether the word is retained, restored or replaced, and whether the supplier keeps a common control. Charge measured calls, separately from available command information and reset cost. This tests sufficiency, acquisition and reuse.

Write $\ell_a(i)$ for the likelihood of a specified one-preparation transcript, including the legal requests along it. A whole script on one word can contain several calls and state changes. Start with cost $c_a\ge1$ per such factor, the sum of the call costs. Merge latent values with identical likelihoods for every $a$. Assume a common query interface, arbitrary interleaving and concatenation of independent preparations given $i$, and a finite alphabet of calls. Include refusal as an outcome where the interface exposes it.

For priors $\pi,\pi'$ write $z=\pi-\pi'$. Define
$$
 V_b=\operatorname{span}\left\{\prod_j\ell_{a_j}:
                    \sum_j c_{a_j}\le b\right\},\qquad V_0=\langle1\rangle .
$$
Products are pointwise and include repetitions. Then **all** adaptive transcripts through budget $b$ agree iff $z\perp V_b$. Given a leaf, all decisions along it are fixed, and the conditional probability factors over preparations. Conversely run the component scripts in sequence and test the indicated leaf. Randomized policies integrate deterministic ones. The test is about exact laws. A sample need not identify the law.

### 1.2 Exact rank, closure and cost

Suppose there are $r$ remaining latent rows. Give every entire preparation unit cost first. Then
$$
 V_{k+1}=V_k+\sum_a \ell_a V_k .
$$
One plateau forces final closure. For each row $i$, choose for every $j\ne i$ a likelihood separating $i,j$. Multiply the $r-1$ differences $\ell_a-\ell_a(j)$ and normalize at $i$. This constructs the singleton test, so the terminal rank is $r$ and closure occurs by $r-1$. The bound is sharp for one binary preparation with $r$ distinct success probabilities by Vandermonde. [Lean](Shared.lean) proves invariance at a plateau and interpolation by products.

For weighted calls the exact recursion adds $\ell_a V_{b-c_a}$ whenever $c_a\le b$ to $V_{b-1}$. An isolated flat step can precede another increase. Rank is the ordinary row rank of these columns. Equivalently sort the monomials by cost and keep an independent basis greedily. Its cost list records the first budget for each new direction. The minimum distinguishing cost is the first retained column with nonzero pairing against $z$. For deciding the law of every future it is the last increase. A finite separating family of cost at most $C$ gives the bound $C(r-1)$. A linear demand $g$ on mixtures descends exactly when $g\in V_b$. Otherwise a kernel direction perturbs a strictly positive prior both ways. More sharply,
$$
 \max_{\pi-\pi'\perp V_b} |(\pi-\pi')g|
       =2\,\operatorname{dist}_\infty(g,V_b).
$$
The upper bound follows from TV. If the distance is positive, in finite-dimensional norm duality a maximizing annihilator of unit 1-norm has positive and negative parts of mass $1/2$ since $1\in V_b$. Normalize them to attain equality.

### 1.3 Exact reading versus identification

A single scalar response means one measured expectation. On a full simplex, $\dim V_b-1$ independent nonconstant scalar linear readings are necessary and sufficient to recover all budget-$b$ predictions. Even adaptive choices of expectations cannot reduce this worst case. Follow the decisions at a strictly positive prior. A common annihilator of the measurements on that path supplies the collision. This price allows repeated runs for exact expectations. A distribution-valued response can return multiple coordinates.

For equal-cost or weighted **sample** experiments, the maximum possible advantage at a given budget can also be computed exactly. Carry the two unnormalized prior rows with the internal transcript of each live preparation. At a node take the larger of the absolute difference of total masses and, for each affordable next call, the sum of child values. Update each row by the conditional probability of that outcome given its local history and latent value. Zero-mass choices stay zero. Start new preparations according to the same latent value. Half the root value is optimal TV by partitioning leaves and backward induction. This remains true when the best policies are adaptive. Exact identification in one run requires leaves of disjoint support for incompatible cases. For deterministic cases the corresponding Boolean recursion requires every child to be solvable. [A](Native.md) computes both fixed and adaptive costs.

Composition matters. For a changing raw state $x$ a deterministic pulse $T_a$ with resulting bit $b_a(x)$ gives the recursion
$$
 f(x)\longmapsto [b_a(x)=b]\,f(T_a x).
$$
Dropping the transport is justified only with restoration or invariance of that continuation. A genuinely stochastic update uses the corresponding labelled transition matrix. The one-preparation transcript supplies a factor of 1.1 only after the reset and shared-control conditions have been checked.

### 1.4 Keep the original geometry

Keep [all 4,382 words](../intrinsic/packet/README.md), with 269 positive and 17 negative flats and the twelve signs of the early history. The three address bits are the parities on triples $z_j,z_{j+3},z_{j+6}$ for $j=0,1,2$. The other leaves are $c_0,c_1,c_2$. $X$ is the total product. Every address has 256 words of each sign. At counted each flat has weight 512 and each early word one.

Use $P$ conditional expectation onto the chosen record, $T=M_X$, $e=1$, $J=2P-I$, $Q=JT$, $A=PTP$ and
$$
 L=(I-P)TP,\qquad D=PT(I-P)TP=L^*L .
$$
With masses $M_i$, posteriors $m_i=E[X\mid i]$ and $\delta_i=1-m_i^2$, the visible actions $A,D$ multiply by $m,\delta$. Write $d=EX\ge0$, $U=E\delta$, $t=r^2=d^2+U$. The [cone](../fork/README.md) has height $1-d$, transverse radius $\sqrt U$ and $d\le r\le1$. The sphere wall has azimuth and depth scales $\sqrt{1-d^2}$ and its reciprocal, giving the same area element as the unit cylinder. The scale $4/\sqrt3$ gives $64U=3t^2$ at crossing. The counted values are
$$
 d=6/7,\quad U=4/147,\quad t=16/21,\quad 1-t=5/21.
$$
For a literal hidden-plane compression the off-diagonal $\sqrt U$ forces $f=Le/\sqrt U$. Its diagonal is $-E[m\delta]/U$. It equals $-d$ iff the third moment is $d(1-U)$. This fails throughout the original sphere. Both [repaired records](../carrier/README.md#12-the-three-observations) attain it by changing the observation.

### 1.5 A common rank identity for the actual operator

Draw a record once with its stated mass. Given the record, grant independent conditional sign draws. A length-$k$ word has likelihood a product of $(1\pm m)/2$, so its span through length $k$ is $1,m,\ldots,m^k$. The sign product isolates $m^k$. This also proves equality of the scalar data through degree $k$ with the constant-vector rotation readings through tick $k$, since Chebyshev polynomials have nonzero triangular leading terms. It asserts no equality of path laws.

Let $r_0$ count distinct positive-mass means and $r_1$ count the distinct mixed means. For the signed pair, exactly
$$
 \dim\operatorname{span}\{Q^j e:-k\le j\le k\}
 =\min(k+1,r_0)+\min(k,r_1).
$$
Indeed the sum of opposite powers gives twice the visible Chebyshev polynomial. The difference gives twice $L$ applied to the second-kind polynomial of degree $j-1$, up to sign. These are orthogonal sectors by $PL=0$. Vandermonde interpolation gives the two ranks. Equivalently the two Gram matrices are Hankel in $E m^j$ and $E m^j-E m^{j+2}$. The latter is the **same filtration seen through the compression defect**. The two-sided formula counts a mathematical span. On the reachable space the spectrum of $Q$ has one root for each pure mean and a distinct conjugate pair for each mixed mean. Every projection of $e$ there is nonzero. Thus $k+1$ forward vectors alone have rank $\min(k+1,r_0+r_1)$ by complex Vandermonde and real rank equality.

The final ranks are $4,6,4$ for original counted, H=1 and H=13, against $302,266,265$ retaining every named input. The common algebra sees equal means only once. Raw transition access can split those rows again [A](Native.md).

### 1.6 Seven-sphere, sharp eighth sign

On the [uniform-name sphere](../clocks/README.md#19-all-crossings-with-uniform-attained-names) let $u,q$ be the mean and second moment of the eight active means, $v=q-u^2$. Then
$$
 d=6/7+4u/147,\quad U=4(1-q)/147,\quad
 t=\frac{2d^2}{1+\sqrt{1-3d^2/16}}.
$$
The deviations sum to zero and have norm $\sqrt{8v}$. Each interior latitude is a six-sphere. They contract to singletons at $u=0$ and $u=\beta\approx-0.1309836883$. The suspension is a seven-sphere. Only the zero pole is the original counted record. With $g(x)=h_2((1+x)/2)$ the spectral, axial, conditional and joint entropies are $g(r),g(d),E g(m),H(R)+E g(m)$. The first three reach one at the closed centre, upper disk and its rim respectively. The equilibrium circle on that disk is $t=1/2$, with constant $|m|$ additionally required to saturate the combined bound. The original sphere has conditional maximum $8/294$ at zero.

Suppose two arrays agree through seven independent signs at one hidden uniform active address. Then the **largest possible TV at eight** is
$$
 \boxed{v^4/8}.
$$
The extremal pair has
$$
 m_j^\pm=u+\sqrt{2v}\cos((2\pi j+\phi_\pm)/8),
 \qquad \phi_+=0,\quad \phi_-=\pi.
$$
Indeed all harmonics below eight average away. Their eighth moments differ by $v^4/4$. Expanding each sign likelihood shows every word differs by that amount times its sign product divided by $2^8$. With a hidden draw from all 294 old names the TV is scaled by $8/294$. An eighth moment always suffices for the unordered list by Newton identities. Even infinitely many such moments cannot assign the names.

### 1.7 Proof that no wider gap is possible

The following argument works for any $n\ge3$ equal-weight real entries centered at zero with variance $v$. If moments through $n-1$ agree, Newton identities give two monic root polynomials differing by a constant $2a\ge0$. Their average is $P$. The difference of the normalized $n$th moments in absolute value is also $2a$. Assume $a>0$. Every level $P(x)=y$ for $|y|<a$ has $n$ distinct real solutions. Rolle interlaces the derivative roots at each endpoint, counting multiplicity. The same critical point cannot be a multiple root at both levels. The derivative therefore has simple roots and its alternating extrema bound both levels. The leading terms give the two exterior branches.

Take $m\ge2$ and the $m$ levels $y_j=a\cos((2j-1)\pi/(2m))$. Put equal weight on all $N=nm$ preimages. They still have mean zero and variance $v$. Let $l=n(m-1)$. The conditional average over a level of any monic polynomial of degree $l$ is a monic polynomial in $y$ of degree $m-1$. Subtract $P^{m-1}$ and reduce lower powers of $x$ using $P(x)=y$. Each additional factor of $y$ costs $n$ powers of $x$, and the first $n-1$ moments are constant over the levels. By Jensen its squared norm is at least
$$
 2(a/2)^{2(m-1)}
$$
since the monic scaled Chebyshev polynomial of degree $m-1$ minimizes the norm on the cosine grid. Discrete cosine orthogonality follows by summing the finite geometric series.

### 1.8 A trace bound closes the proof

Orthonormalize $1,x,\ldots,x^{N-1}$ on the $N$ preimages, choosing positive leading coefficients. Multiplication by $x$ is symmetric tridiagonal since an earlier polynomial advances at most one degree. Write $b_j>0$ for its subdiagonal entries, $j=1,\ldots,N-1$. Comparing leading coefficients shows that the monic orthogonal polynomial of degree $l$ has squared norm $\prod_{j=1}^l b_j^2$. The trace of the square of multiplication is $Nv$, so $2\sum b_j^2\le Nv$. Consequently
$$
 2(a/2)^{2(m-1)}
 \le \prod_{j=1}^l b_j^2
 \le \left(\frac{Nv}{2l}\right)^l .
$$
Raise to $1/(m-1)$ and let $m$ increase. This gives $2a\le4(v/2)^{n/2}$, with equality at the two Chebyshev endpoint lists. For eight it is exactly the asserted gap. [Controls](levels.py) verify both polynomials and every matched moment at a rational latitude. Repeated endpoint roots are different addresses with equal means. The eight original addresses have not been quotient-counted as distinct values.

### 1.9 Literal repairs need a different number of signs

Allow arbitrary positive masses, with at most $k$ distinct mixed posteriors and both endpoints permitted. A hidden record followed by independent conditional sign draws determines the unlabelled bias law by order **$2k+1$**. The union of two supports has at most $2k+2$ points. Apply Vandermonde. Equivalently recover the mixed support from the defect moments and restore the pure masses by normalization and mean.

For $k\ge2$ the bound is sharp even within the counted literal fibre. Put $n=2k-1$ and $x_j=d+(j-n/2)b$ for $0\le j\le n$ and sufficiently small rational $b>0$. Use two laws on the $x_j$ with defect shares $\binom nj/2^{n-1}$ on even and odd indices respectively. Both have mean $d$. Convert shares $\nu_j$ to probabilities $U\nu_j/(1-x_j^2)$ and fill the two pure signs to restore the mean. Positivity follows by continuity from the strict pure masses at H=13. The alternating finite difference annihilates degrees below $n$ and has magnitude $n!b^n$ on the leading monomial. Therefore the ordinary moments agree through $2k$ by the defect recursion. At $2k+1$ the TV is exactly $U n!b^n/2^n$. Rational choices are realizable on the old words with a sufficiently large uniform register by [C](Return.md). The case $k=1$ has the unique H=13 posterior distribution under the literal condition.

The two fixed repairs already agree through three and split at four since their defect variances differ. The original pole differs at three. A repeated read of the **same raw sign** has no such power. Its square is one.

## 2. What is supplied

The historical boundary is the [recovered December reading](../history/README.md) continued from `02f3ad34`. No claim is made that the originally cited executable Return or the native T04 display has been verified. No occurrence weights, port, conditional redraw, stochastic independence, postselection, optimized objective or instrument are supplied by the crossing.

The products in 1.1 require a common latent record and conditional independence across preparations, or observational equivalence to such a model. Arbitrary mixtures of the admitted turns are comparison hypotheses. Under D6/D7 a complete deterministic description must retain any supplying choices. Granting F18 public turns does not settle F19 ordered product requirements or F20–F21 access to traces.

* A **shared address** can be resampled conditionally as in 1.5. Selecting a single address once and re-reading a fixed word, or sampling a new hidden address each time, gives different products.
* A **shared translation** in 2.1 acts once per fresh preparation, retaining the same pulse word. Visibility of the translation and whether the supplier is allowed to choose it are material.
* A **shared routing** in A retains a private switch implementation. There can be several successive commands before a fresh word. The prepared word is then a running state.
* In the **waiting law** of D, names are independent at the original attempts. The installed sign can predict the future return. That dependence and the disjoint parser are explicit. Success, arrival and credited residence are separate laws.

Even exchangeability on a fixed batch cannot justify likelihood multiplication across all future trials. [Observer 05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-05.md) shows where unlimited consistent extension enters its converse. For a packet control, condition independent counted active signs on either value of their product over the whole batch. Every proper subbatch is unchanged while the final products are disjoint.

### 2.1 Actual public turns and the sign modes

On the early bank use $G=\mathbb F_2^3$, the three parities $R$ and $\chi_s(i)=(-1)^{s\cdot i}$. For uniform active addresses let
$$
 a_s=E[X\chi_s(R)\mid\mathrm{active}],\quad
 m_i=\sum_s a_s\chi_s(i),\quad a_0=u,\quad\sum_{s\ne0}a_s^2=v .
$$
An address shift $g$ preserving the total sign is executable on this bank by an even sequence of [public leaf turns](../enact/README.md#which-operation-is-physically-allowed). For each selected address bit $j$ pulse $z_j$ and $c_0$. Each toggles its own leaf. Together they toggle that address bit and preserve $X$. The controller need not see the shift for the output to have Fourier means $a_s\chi_s(g)$. This gives a translation action on the **labels of a law**, without requiring each individual input law to be stationary under it.

A passive reading of $X\chi_s(R)$ cancels the selected triples, leaving a support $B_s$ of size $w_s=12-3|s|$. For the exact lower bounds on raw calls take the admissible uniform completion within each sign. The conditional density after the shift, relative to uniform early words, is
$$
 1+\sum_s a_s\chi_s(g)\prod_{j\in B_s}x_j
$$
where $x_j$ are sign values. A marginal retains exactly the terms supported inside its inspected set by cancellation. This holds for a fixed leaf of an adaptive tree. With arbitrary completions these products still supply the same means, but other marginals may leak extra information.

The controlled comparison grants the [report 19 address dispatcher](../signed/Native.md#address-control-lowers-the-sharp-order-to-three). One chosen mask is encoded by the reversible $c_0$ pulse, followed by the three hidden outputs, without revealing the address. A proper subset of those outputs has a uniform law. Repeated probes of one word are not counted as independent samples.

### 2.2 The exact rank of a hidden translation

For a known array put $S=\{s\ne0:a_s\ne0\}$. Allow all eight shifts as latent values. The single-word span is exactly the constant and the characters of $S$. On $k$ fresh words with the **same** shift the rank equals the number of different XOR sums of at most $k$ members of $S$. For raw cost $b$ count only sums whose least total cost $\sum w_s$ is at most $b$. Indeed character products add masks, and the individual product readings attain those columns. Orthogonality proves necessity. For a restricted shift promise take the rank on the allowed rows.

The terminal rank is $2^{\dim\operatorname{span}_{\mathbb F_2}S}$. Invisible shifts form the annihilator of that span. Every least positive-cost expression is independent, since a dependent subset can be removed. Thus **three preparations and 27 passive calls** suffice for an unknown shift distribution modulo the invisible subgroup given known $a$. Both maxima are attained on the three singleton masks. A small positive or negative perturbation of uniform shift weights along the last missing character gives the lower bound. For $S=\{1,2,4,7\}$ the preparation ranks are $1,5,8$.

This applies to arbitrary unknown probabilities on the fixed shifts. Fitting $m$ as well changes the answer.

### 2.3 A blind reconstruction theorem

Allow **both** the original signed array and the law $\lambda$ of a shared translation to be unknown. The joint moments of chosen products are
$$
 \prod_j a_{s_j}\ \widehat\lambda\left(\bigoplus_j s_j\right).
$$
Repeated masks give every square because $\widehat\lambda(0)=1$. The mean $u$ is available from mask zero. Every minimal nonempty zero-sum subset of $S$ gives its exact signed product regardless of the shift law. Such subsets have at most four elements in rank three. They generate all dependencies by repeatedly removing a minimal subset.

Suppose two arrays agree in these data. On $S$ their sign ratios have product one on every dependence. Assigning those ratios to generators therefore defines a character on their binary span. Extend a basis to all of $G$ to write it as $\chi_s(g_0)$. Thus the arrays are translates. After choosing one representative, divide by the nonzero coefficients on an independent expression for each mask to recover $\widehat\lambda$ on the span. Fourier inversion gives exactly the shift distribution modulo the invisible subgroup, translated by the same gauge choice. This joint ambiguity is real. A simultaneous change of origin gives all the same predictions.

In three bits the triangles cost at most 24 and the four-element circuits at most 30. For a quartet the three singletons together require the fourth mask 7, or there are at most two singletons. A triangle of singletons is impossible. Squares cost at most 18 for nonconstant masks. [All 128 supports](atlas/levels.json) and 2,187 assignments of nonzero signs were checked. Thus four preparations, 30 raw calls, or twelve hidden-leaf outputs with the controller suffice, as worst budgets per script for exact laws. No complete knowledge of the 4,080 conditional within-sign coordinates is implied.

### 2.4 Exact first advantage and a sharper separation

At the rational latitude
$$
 u=-2310/21038,\quad d=62894/73633,\quad t=55696/73633
$$
use masks $1,2,4,7$ with coefficients $(597,499,507,\pm417)/21038$, all other nonconstant entries zero. The two points have equal $q$, third moment, compression discrepancy and scalar crossing coordinates. The supplier shares one uniform shift. Every proper sublist of these four masks is linearly independent. Sign dependence first appears when all four occur oddly. The fourth moments differ by $48$ times the absolute product.

At 30 passive calls a distinguishing adaptive leaf must inspect exactly one full support per mask on four words. There is no room for another term separating the alternatives. Each such leaf has absolute probability difference $2\prod |a_s|/2^{30}$. Summing and dividing by two proves the optimal TV is
$$
 \prod|a_s|=62982354357/195892497435333136 .
$$
A fixed four-product schedule attains this. With one controlled mask per preparation the identical argument uses twelve calls. The lower bounds even permit interleaving. Redrawing the shift independently every time removes the difference forever.

**Even the full unordered spectrum can miss a third-use distinction.** On the same latitude let $c=\sqrt{v/5}$. Take masks $1,2,3,4,5$ with coefficients $c(1,1,1,1,-1)$ or $c(1,1,-1,1,1)$. Swapping address bits corresponding to masks 2 and 4 interchanges the arrays. Magnitudes coincide and every unlabelled moment agrees. The triple $1,2,3$ reveals opposite signs at cost 24 raw leaves. The only triangles are $1,2,3$ and $1,4,5$, both costing 24. The same leaf argument gives optimal TV $c^3$ there. This distinction cannot be inferred from the scalar entropy loci.

## 3. The minimum repair

### 3.1 An actual copy of the observer filtration

**Which part of the nine-call effect survives in the packet?** Here is a conditional experiment on the original names for which the answer is exact. Fix the rational latitude of 2.4. Take the twelve observer designs $C$ of [B](Peers.md). Keep their five coordinates
$$
 e_j=01,12,23,34,04,\qquad x_j=2[e_j\in C]-1.
$$
These coordinates span all ten membership signs. The incident sums at each vertex vanish. The unselected edges form an odd cycle, so the five missing signs follow by a nonsingular linear system. Indeed differences would have to alternate around that cycle.

Use masks $s_j=7,3,5,6,1$ in this order. Set $a_{s_j}=c x_j$ with $c=\sqrt{v/5}$ and other nonconstant entries zero. Choose the completion of 2.1, with **no unknown shift**. Each row is a valid crossing with full support since $|u|+5c<1$. The latent design is retained. The early-word density is affine in the five signs. Each sign is recovered linearly from a single-preparation law by the corresponding product. Whole observer tables have the very same span since they give membership at one random edge. Consequently the two filtrations on these twelve points agree at **every preparation degree**. This includes every prior collision and its first resolving degree. The twelve alternatives are choices of source law. No one pulse orbit can produce even a six-element observer orbit by uniform translation since orbit size divides eight.

### 3.2 How much does a causal read cost?

Through three preparations the dimensions are $1,6,11,12$ by the opposite simplices of [B](Peers.md). With the three-output mask control and one mask per preparation the increments occur at $3,6,9$ calls, exactly as for the observer. With passive packet leaves the generators cost $3,6,6,6,9$. For any budget include each square-free monomial with total cost within budget. Each is obtained by a product test. Conversely each term in a transcript expansion has this form after cancelling repeated signs. The [32-column certificate](atlas/levels.json) gives by exact elimination
$$
 \begin{array}{c|rrrrrr}
 \text{calls}&0&3&6&9&12&15\\
 \text{rank}&1&2&5&9&11&12.
 \end{array}
$$
For the uniform opposite orbits, the first distinguishing passive product uses the three path edges $01,12,23$. Its expectation difference in absolute value is $4c^3/3$. The sharp TV at cost 15 is $2c^3/3$, also attained at nine controlled calls. Indeed all even products agree by sign inversion, singletons agree, and on any three distinct edges the difference of the two means of their sign product has magnitude at most $4/3$ by direct evaluation on the twelve cycles. At the first budget any contributing leaf must use exactly the three full supports. Each inspected set can then contribute just one top term, so summing the absolute leaf bounds gives the claim as in 2.4. The corresponding observer TV is $16/375$. For three whole active words versus three whole observer tables, [E §5](Refresh.md) gives $185c^3/64$ versus $6/25$. Equal filtrations need not have equal statistical power.

### 3.3 A physical distinction between the two directions

There is an exact stochastic postprocessing from **three** observer calls to one packet word, uniformly for every design. Choose $j$ uniformly among the five edges. Multiply the observer signs on its complementary triple to get $Z$, with conditional mean $-2x_j/5$. Choose a uniform active address $i$. Return a sign of conditional mean
$$
 u-(25c/2)\chi_{s_j}(i) Z.
$$
The rational inequality $(1-|u|)^2>625v/20$ certifies feasibility. Averaging gives exactly $m_i$. Complete the word uniformly given address and sign. If full words are requested, select the active branch with probability $8/294$ and each specified flat with probability $1/294$. Two observer calls cannot suffice since their law is constant. The decoder needs the specified randomization, potentially irrational. It does not know the design.

Conversely no finite number of these packet words yields a full observer table exactly for every design. Every possible finite input has positive probability under every design. Opposite observer designs have disjoint output supports. Even an almost surely terminating adaptive decoder would have to give a positive-probability terminal event at some finite depth. That event remains positive under the opposite design. This is a strict direction of simulation despite equality of every rank.

### 3.4 Why the shared count behaves differently

In [B](Peers.md) the Beal count $t$ is held across independent copies of the joint block $(J,H)$. On $0,\ldots,11$ the ranks are $1,6,12,12$. The actual first-level rows already exclude **every** relabelling onto the observer span, by the unequal pair sums of $(3/8)^t$. Still, for any chosen bijection a decoder can produce the Beal block exactly with $k$ whole observer tables and $b$ extra independent fair bits precisely for
$$
 k\ge6,\qquad k+b\ge97 .
$$
This counts bounded resources and deterministic decoding of the resulting finite seed. In reverse the overlap of the last two count rows precludes a finite exact cost. B gives the sharp error exponent. The positive reduction relies on an explicit dictionary and postprocessing. Neither the selection clock nor the Beal request stream can be deduced by matching dimensions.

### 3.5 From distinguishability to repeated resets

For an operational use of [Integration 05, Theorem 1](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8870d122d40866769816af8286df8cfd1f970e9f/new/integration/report-05/01-reset.md), suppose instead the two mixed H=1 rows are **commands**, with a terminal sign request for the last row set. Grant all command words, a fixed unitary per command, no imposed inverse equations, a terminal channel and no external history. Both diagonal targets are faithful on the same binary support. For $p=16/17$ and $q'=32/35$, the exact closed quantum dimension through horizon $T$ has
$$
 \lim T^{-1}\log_2 D_T=
 h_2(z)-\lambda h_2(p)-(1-\lambda)h_2(q'),
$$
where
$$
 z=\big(1+2^{(h_2(p)-h_2(q'))/(p-q')}\big)^{-1},
 \qquad \lambda=(z-q')/(p-q').
$$
This follows by maximizing the binary entropy gap, differentiating and using strict concavity. The cost is strictly positive despite identical supports. The same theorem applies to the twelve full-support packet laws in 3.1 by maximizing their Shannon entropy gap. The optimizing prior tests the memory bound. It does not prescribe an arrival process.

Contrast the original $Q$ on a fixed record, whose repeated coherent use needs just its closure dimension. Reporting successive signs is a further experiment. Even the calibrated H=1 involution gives joint TV $2/147$ from conditional redraws at the third sign. In [A](Native.md) hidden choices with the same sign channel, masses and compression give rank $1,3,6$ under shared use. The first gains cost four and five signs. A second preparation can be necessary at ten signs. The distinction between consuming a source and changing a physical state is essential for interpreting all these numbers.

### 3.6 Where finite precision first bites

[Appendix C](Return.md) measures error on all named signed planes. For $L$ repeats, tolerance $0<e<\sqrt3$ and period $P$, the exact condition is
$$
 \max_i \operatorname{dist}\left(P\arccos(m_i)/(2\pi),\mathbb Z\right)
 \le \rho=\arcsin(e/2)/(\pi L).
$$
For literal counted repairs the first possible limiting period is twelve. No rational record masses attain any exact period. Near twelve, real posteriors with rational record masses require common denominator of order $\rho^{-1/2}$. Rational joint masses raise the order to $\rho^{-1}$. The same latter order suffices for a uniform register and deterministic repartition of the original words. A more constrained two-value split costs $\rho^{-3/2}$. The sharp upper construction uses additional mixed labels. A weighted average error would permit hiding an inaccurate turn in a rare row.

[Appendix D](Precision.md) prices the independent-name waiting experiment separately. For rational interior targets with some nonzero tilt, $h$ predictive phases and a common denominator of at most $B$ bits with boundedly many distinct prime factors, the negative log of the best excess information has order $\min(h^2,B)$. With sufficient precision it is $\Gamma h^2+O(h)$. The open reversible construction retains this exponent in predictive phases. With equal fresh ports the number of stationary copies is linear in $h$. The closed autonomous finite version cannot supply even the original independent name traces.

## 4. The next irreducible reduction

There are two independent barriers. An operational requirement must specify what really persists across preparations and how it can be tested. Otherwise the same command can produce the products, destroy them by fresh redrawing, or transport them through an involution. These alternatives occur on the actual carrier. Conditioning on a shared turn is an experimental promise.

A separate unresolved arithmetic question remains for the waiting law. With unrestricted primes, start precision $A$ and transition precision $B$, the proved necessity for a quadratic exponent is $A+hB=\Omega(h^2)$. With a synchronized start this leaves linear versus quadratic precision. The determinant obstruction uses every future hit date, while the stronger bounded-prime obstruction uses a short string of exact odds. Closing the gap requires controlling which short rational odds strings a small common alphabet can support. The leading precision coefficient and the optimal exponent in stationary copy count also remain open. No claim here extends the finite-latent closure test to synthesis of all finite reversible devices.

[Published-head comparison and reproducibility](Replay.md) · [Frontier index](../README.md)
