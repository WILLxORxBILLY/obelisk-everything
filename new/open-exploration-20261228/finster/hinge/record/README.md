# 50 · The price of a retained history and its exact exterior record

[49 · cubic ranges](../../cross/selector/README.md) · [47 · normalization](../../cross/wide/README.md) · [29 · shared counts](../../descent/mark/README.md) · [Native frame action](../../frames/README.md) · [Original selector](../../../beal/Experiment.md) · [Occurrence](../../../occurrence/README.md) · [Exact certificates](check.py) · [Independent replay](replay.py) · [Lean controls](Record.lean) · [Native comparison](Record.obl) · [Atlas panel](panel.js)

**Three results on the same fixture as 49.** At every fixed positive amplitude in the test, the three protocols have disjoint sharp ranges of *actual price*. Retention gives the lowest prices, exactly reversing the order of the cubic diagnostic. All prices exceed the crossing. To preserve the conditional law of the actual history requires exactly 90 distinguishable records. Simulating the resulting pair table with an arbitrary conditionally iid common seed requires exactly **64, 66 or 69** latent states, depending on the exact selector. The triple distribution identifies all 90 weights. Even the complete terminal permutation fails to identify the probability of at least one request, with sharp cutoff nine. The state counts concern cardinality, with no conversion to entropy, elapsed time or enacted turns.

## 1. Which changes of record change the problem?

Let H have a supplied law of histories, with conditional output probabilities $\mu_H$ on a standard Borel space. For a disclosure R of H put $\mu_R=\mathbb E[\mu_H\mid R]$. A **sampling instruction** that shares R and resamples all remaining choices independently in each slot gives $\Pi_R=\mathbb E\mu_R^{\otimes2}$. With trivial R this is the product of the averaged law. With R equal to H this averages products of conditional laws. Erasing R from a transcript after drawing both outputs leaves $\Pi_R$ unchanged.

**Exact test.** For any refinement S of R,
$$
 \Pi_S-\Pi_R=\mathbb E[(\mu_S-\mu_R)^{\otimes2}].
$$
Expand on rectangles and condition each cross term on R. Testing the square of each member of a countable determining family gives equality iff $\mu_S=\mu_R$ almost surely. This also suffices for agreement at every order. For any fixed integrable symmetric cost C (assume absolute integrability under both protocols), the price changes iff
$$
 \mathbb E C[\mu_S-\mu_R,\mu_S-\mu_R]\ne0,\qquad
 C[p,q]=\int C(s,t)\,dp(s)dq(t).
$$
A positive semidefinite feature cost with integrable feature vector measures a squared change of conditional feature mean. The signed test for a general cost has no such monotonicity. Section 2 proves opposite changes on the very same outputs.

There are three distinct ways to specify the feasible set.

* **Fixed output rule.** Retaining the record passively leaves the output law unchanged. A coarsening R preserves the actual history's conditional response exactly iff $\mu_H$ is a function of R almost surely. The smallest such record is the conditional law itself, identifying histories precisely on its fibers.
* **Allow shared conditional laws.** The feasible pairs with a freely chosen common seed and conditionally iid slots are exactly barycenters of allowed products, subject to any declared marginal constraints. Necessity follows by conditioning and sufficiency by drawing that seed. Compared with independent draws this strictly enlarges the pair class iff a nonconstant conditional law is feasible, assuming the same allowed constant choices. If every component must itself be admissible, averaging prices cannot lower the infimum. For constraints only on average, take barycenters of the joint vectors (constrained moments, price) and intersect with the prescribed moment region. Improvement occurs iff this intersection contains a price strictly below the independent infimum. In finite menus these are ordinary convex hulls. No claim that a budget on average holds componentwise is needed. For a fixed supplied seed distribution only its particular mixtures are available.
* **Allow choices using the record.** Here is a sharp finite test even for the one-slot law. Assume finite histories, outputs, disclosures, one common finite menu of actions, and arbitrary randomized decisions conditional on disclosure. Write $p_{h,a}$ for the output law. For a real score f the maximal payoff is $\sum_r P(r)\max_a \mathbb E[p_{H,a}f\mid r]$. A refinement S strictly enlarges the attainable one-slot set iff some score and some positive coarse block have **no single action maximizing on every positive fine block inside it**. Indeed equality in moving the maximum inside the average requires just such a common maximizer. These support functions determine the compact convex attainable sets by separation. New feasible laws need not improve a particular objective.

This is the distinction behind the exterior test in [Fork-Beal 06 §§2.2–4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0846f4d1ea2522aa6a3f96d6ddba6b2624c3fa68/new/fork-beal/after/glue/FUTURES.md). At a fixed exterior record, for finite outputs and histories the support of two slots sharing H is the union over compatible positive histories of the two supports multiplied **at the same history**. Multiplying separately projected supports loses that condition. For example a repeated profile cannot display opposite marks under one retained history. Under independent histories it can, as proved by the orbit below. Attainment and exclusion at this port do not supply probabilities.

Likewise [Relational Origin 06](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af82478e3fb746d717e3e9393c76afaecf16e/new/relational-origin/REPORT-06.md) separates a map from its enactment. An empty word and two calls of the same actor act identically. Even with count two, two distinct repeated actors can agree on the entire output table. [Relational Origin 12](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a02af82478e3fb746d717e3e9393c76afaecf16e/new/relational-origin/REPORT-12.md) treats transported effective words under its own hypotheses. Here silent calls count, and only the stipulated selector and actor law provide randomness. No occurrence law follows from the geometric price.

## 2. Exact hinge ranges

Use precisely [49 §1](../../cross/selector/README.md#1-a-controlled-test). The frame $r=(1,2,7,11,15)$ and $r_0=0$ label the nonzero profiles by edges $ij\leftrightarrow r_i+r_j$ of $K_6$ using binary addition. A uniform F18 actor is a uniform choice among the 15 transpositions and the identity in this action. The [native table](Record.obl) and [direct check](check.py) test all actor/profile inputs. Write
$$
 x=3/8,\quad y=-1/8,\quad z=5/8,\quad
 F(t)=\mathbb E t^N,\quad X=F(x)=3/28,\quad F(y)=1/28,\quad Z=F(z).
$$
N is a.s. finite and independent of the iid actors. Use the signs of the five comparison bits divided by $\sqrt5$ as a direction in one common Clifford star. In the size-weighted law $\nu$ take the profile u uniform, independently per slot. The supplied mark is $i=1/5+\rho h(Tu)$ with $0<\rho\le1/40$, T the actor product, $h=(s_1-s_3)(s_2-s_4)/4$ on unscaled signs. Its positive edges are 12 and 34, negative edges 14 and 23. Return to balanced shapes of squared separation $a=2/(1-i)$ by $d\mu=(5/2)a^{-1}d\nu$. This gives a probability at **every** context, since the marks sum to zero after subtracting $1/5$. We use trace-one representatives and $L=64(S+\kappa T_{\rm size})/(1+4\kappa)$ at $\kappa=7/172$.

Put $t=\sqrt{.8}, U=\sqrt{.8+\rho}, W=\sqrt{.8-\rho}$ and
$$
 \beta=(U+W)/2-t,\quad\gamma=(W-U)/2,\quad
 b=\beta^2/\rho,\quad g=\gamma^2/\rho,\quad c=.2+\frac{.2}{1+\sqrt{1+1.25\rho}}.
$$
Use the common conversion
$$
 L=.94+\frac{25\rho}{64}(K+Q),\qquad
 K=\frac3{16}+\frac{15}8(c+.3)+\frac{t\beta/2+\beta^2/16}{\rho}.
$$
Define
$$
\begin{aligned}
 q(p,w)&=b(1/240+w^2/12+p^2/10)+gp^2/4\\
 &\quad+c(1/360+2w/45+w^2/36+3p^2/20-pw/10)-3p^2/20,\\
 r(w)&=3b/16+g/4+c/8-1/20-w/10,\qquad q_n=q(x^n,z^n),\\
 Q_-&=(3q_0+8q_1+45q(0,0))/56,\quad
 Q_+=(15q_0+268q_2+256q_4)/539.
\end{aligned}
$$

| Shared information used to generate the slots | Q | Exact range over all exact selectors |
|---|---|---|
| Whole history | $r(Z)$ | $[r(4/13),r(1/7))$ |
| Count only | $\mathbb E q_N$ | $(Q_-,Q_+]$ |
| None | $q(X,Z)$ | $(q(X,1/7),q(X,4/13)]$ |

In the first two rows the price is the expectation of conditional prices. Only the last row prices independent samples of the averaged law. Uniformly,
$$
 r(1/7)<-.023<-.007<Q_-<Q_+<.0002<.001<q(X,1/7).
$$
All three satisfy $L-.94\ge(25/4)(3\rho/64-\rho^2/16)>0$ by [49 §3](../../cross/selector/README.md#3-price-check-independent-of-the-sufficient-test), including the same lower bound on every individual conditional price. The cubic ranges decrease strictly from the first row to the last. This supplies a concrete failure of using the size of that one feature to predict the signed change in price.

**Original December 21 cutoff.** The table above uses the unrestricted a.s. finite selector of Report 49. If $N\le2m=4$ is required, replace the open Z endpoint $1/7$ by the closed $50/203$ and the open shared lower endpoint by the closed $(30q_0+67q_1+512q_4)/609$. Everything else stays the same. Indeed at a vertex of this three-equation selector polytope at most three weights are positive, since any larger support admits a two-sided null perturbation. The [check](check.py) solves all ten triples. The four vertices use counts $(0,i,j)$ with $i=1,2$ and $j=3,4$. The Z minimum and shared minimum both occur on $0,1,4$, the latter by comparing the eight coefficient corners. Thus the strict reversal already holds inside the original cutoff.

### Proof of the price formulas

In a single conditional law let $d(u)=\mathbb E h(Tu)$ and $e(u)=\mathbb E h(Tu)^2-1/4$. Use the uniform inner product on profiles and the degree-ten adjacency A of direction cosine $m=.2$. The low and zero displacement probabilities are $f=(e+1/4-d)/2$ and $.75-e$. On a common star the two product cosines coincide, their variance vanishes and the negative clipping hinge is inactive on these rows. Thus the [balanced cost](../../cross/wide/README.md#3-the-comparison-on-the-band) gives exactly
$$
 L-.94=(25/4)(\mathbb E_{\nu^2}J-.1),\qquad
 J=[m^2+\sqrt{(1-i)(1-j)}m-(i+j)/2]_+ .
$$
Indeed the base term is $.14(5/2-1)^2$. The negative root of this polynomial lies below $-.6$, the smallest available cosine. For equal directions, averaging the two square roots independently at the same profile gives contribution to $\mathbb E J$ of
$$
 .1+\{(t+\beta/4)^2-.8+\|\beta e+\gamma d\|^2\}/16 .
$$
On adjacent directions only low-low and low-zero in either order pay, respectively $1.2\rho$ and $(c+.3)\rho$ by direct substitution. Low-high gives zero by the arithmetic-geometric mean inequality. The adjacent contribution is
$$
 \frac{\rho}{16}\{1.2\langle f,Af\rangle+2(c+.3)\langle f,A(.75-e)\rangle\}.
$$
Expansion using centering gives
$$
 Q=\|\beta e+\gamma d\|^2/\rho+.3\langle d,Ad\rangle-c\langle e,Ae\rangle+(c-.3)\langle e,Ad\rangle.
$$

For n independent calls let P be the average actor permutation on profiles. On edges this is half identity plus $1/16$ times incidence adjacency, and zero profile is fixed. Decompose $h^2-1/4=e_0+e_z+e_x$ by eigenvalues $1,z,x$ of P. The four columns $h,e_0,e_z,e_x$ have ordinary Gram diagonal $(1/4,1/240,1/12,1/10)$ with all other entries zero, and A-form
$$
\begin{pmatrix}
 -1/2&0&0&0\\0&-1/360&-1/45&0\\
 0&-1/45&-1/36&1/20\\0&0&1/20&-3/20
\end{pmatrix}.
$$
These finite identities and $Ph=xh$ follow by multiplying the 16 rows in [check.py](check.py). Substitution of $d=x^nh,\ e=e_0+z^ne_z+x^ne_x$ gives $q_n$. Averaging the columns before substitution gives $q(X,Z)$. Under a fixed history $\|d\|^2=1/4,\|e\|^2=3/16$, both cross forms vanish and $\langle e,Ae\rangle=-1/8$ by the 90 rows below. The column indexed by histories' mark patterns with entries $\langle d,Ad\rangle+1/6$ has initial value $-1/3$ and eigenvalue z under a fresh transposition including the silent possibility, by the same finite multiplication. Averaging gives $r(Z)$.

### Proof of sharpness

The box $.299\le c\le .3,\ 0\le b\le10^{-6},\ 0\le g\le.009$ follows from
$\gamma=-\rho/(U+W)$ and $\beta=-\rho^2/[(U+W)^2(t+(U+W)/2)]$, with both denominator bases greater than 1.76. The first and third ranges follow from $1/7<Z\le4/13$ in [49 §2](../../cross/selector/README.md#2-proof-and-exact-endpoints) and strict monotonicity in Z. For shared count interpolate $q_n$ by $a+u x^n+v y^n$ on $0,1,\infty$ from below and $0,2,4$ from above. [duals.csv](duals.csv) gives $(a,u,v)$ in columns a,b,c at all eight box vertices in lexicographic $(c,b,g)$ order. All expressions in the comparisons are affine in the box variables. Check through n=10 by substitution. For the lower tail divide the residual by $z^n$. Its positive $2c/45$ dominates
$$
 |u|(x/z)^{11}+|v|(|y|/z)^{11}+(c/10)x^{11}+.15(x^2/z)^{11}.
$$
For the upper tail $a-q(0,0)$ dominates
$$
 |u|x^{11}+|v||y|^{11}+(b/12+c/36)z^{22}+(2c/45)z^{11}
$$
since the pure $x^{2n}$ coefficient is negative. The ledger checks strict margins and the displayed separating constants. The upper bound is attained with weights $(15,268,256)/539$ on $0,2,4$. The lower bound is strict and approached on $0,1,M$ as the exact weights tend to $(3,8,45)/56$ by [49](../../cross/selector/README.md). Convex mixtures fill all intermediate values.

## 3. Which history weights can a common seed replace?

**Theorem.** Use the full pair of marked outputs with their labels, allowing arbitrary common seeds with conditionally iid outputs. For every exact selector set
$$
 v=F(1/16),\qquad \Delta=(896v-140Z+9)/5040.
$$
The minimum number of seed values reproducing the retained pair distribution is
$$
 66\ \ (\Delta<0),\qquad 64\ \ (\Delta=0),\qquad 69\ \ (\Delta>0).
$$
Preserving the conditional law at the actual history, or reproducing the retained triple distribution, requires and suffices to have 90 states. The triple identifies the distribution on these states, without identifying the actor sequence.

**Proof of rigidity.** The transposition orbit consists of all 90 alternating signed four-cycles of $K_6$ (15 four-sets times six ordered pairs of distinct perfect matchings). Exact length supports have sizes 1,12,50,90 through length three by [direct multiplication](check.py), then stay full by the silent actor. Solving the selector constraints up to length two gives weights $(0,-1/7,8/7)$, so every cycle has positive probability. All 90 give distinct conditional output laws.

Even a replacement seed with freely chosen component distributions must use these cycles. First tilt each physical output by $w=a/(5/2)$. For each original component the expectation of w is one. Thus the one- and two-slot tests of w force the conditional expectation to be one almost surely under any replacement by zero variance. Tilting each slot now gives normalized components and the same pair table in $\nu$. By the identical argument on indicators, each component has uniform profiles, positive and negative frequencies each $2/16$, and zero mark on profile zero. Opposite or otherwise differing marks at the same profile have zero joint probability. Conditional iid sampling therefore forces a deterministic mark at each profile within each component. The signed number of marked edges incident at each vertex is zero, by testing the square of the corresponding conditional mean using the two slots. Two distinct positive edges and two distinct negative edges of equal incidence with disjoint edge sets must be two matchings of the same four-set. Indeed if the positives meet, the common endpoint and both other endpoints force identical negatives. This proves rigidity. Two positive edges and one specified negative edge determine the full signed cycle, so each weight is read directly from a triple probability times $16^3$.

**Exact pair ambiguity.** For omitted vertices $i,j$ write a cycle's positive matching as $ab,cd$ and negative as $ac,bd$. Orient the omitted edge so that $(i,j,a,b,c,d)$ is even. The four equivalent choices of the last four letters are even double transpositions or the identity. Two weight vectors give the same pair probabilities iff their difference at each such cycle is
$$
 t_{ij}=u_i-u_j .
$$
Indeed, within each four-set put the weights in a three by three off-diagonal table indexed by the two matchings. Two positive slots fix every row sum, and two negative slots fix every column sum. A difference with these sums zero alternates around the six cells, which is exactly antisymmetry in the oriented omission since a transposition of two vertices transposes two matchings. The pair $ab$ positive and $ac$ negative then imposes $t_{ij}+t_{jd}+t_{di}=0$ by cycling the remaining three letters. All triangles occur, giving the potential u by fixing a reference vertex. Conversely these identities exhaust mixed-sign pairs since disjoint opposite edges are impossible. Repeated edges and zero marks follow by marginalization. The ambiguity has dimension five and all sufficiently small perturbations are feasible by full positivity. [Replay](replay.py) checks the one-, two- and three-slot ranks 24,85,90.

**Weights and multiplicities.** In the rest of §3 use local letters a,b,c,d,e for the minimum individual cycle weight at an ordered omission of the indicated type. Inner vertices are 1 through 4.

| Type | Ordered omission | Multiplicity of minimum out of three | Excess per remaining cycle |
|---|---|---|---|
| a | $0i,i5$ | 2 | $(11-56v)/840$ |
| b | $i0,5i$ | 3 | — |
| c | $ij$ inner, distinct | 2 | $(1-16v)/120$ |
| d | $05$ | 3 | — |
| e | $50$ | 2 | $4(14v+1)/105$ |

Here is the finite certificate for all counts. Let T be the integer sum of the 16 permutations on cycles, and f the initial cycle indicator column. The rows of [weights.csv](weights.csv) multiply the entries $F(\lambda/16)$ for $\lambda=(-8,-2,1,6,10,16)$, giving individual weights within each group. To verify it form $M=[f,Tf,\ldots,T^5f]V^{-\mathsf T}$ with $V_{n,j}=\lambda_j^n$ for $0\le n\le5$. Check $M\mathbf1=f$ and $TM=M\operatorname{diag}(\lambda)$, which proves the formula at every count by induction. The [primary check](check.py) groups all rows by ordered omission and verifies the table. [Replay](replay.py) constructs the cycles from incidence alone, matches entire trajectories and proves the common degree-six recurrence.

The interpolation of [49 §2](../../cross/selector/README.md#2-proof-and-exact-endpoints) gives $v<(3+8/16)/56=1/16$ since $y<1/16<x$ and the selector needs mass above one. Thus all displayed excesses are strictly positive. Substituting the rows gives
$$
 d>2a,\qquad e+a>b,\qquad c<a+b,\qquad
 2b-e=\Delta,\qquad \Delta-c=(16v-1)/120<0.
$$
The affine identities and the first three strict signs can also be checked at the eight corners $|F(-1/2)|\le1,\ 0\le v\le1/16,\ 1/7\le Z\le4/13$ as in [check.py](check.py).

**Maximum number of vanished weights.** An ordered omission $ij$ imposes $u_j-u_i\le$ its minimum. Tightness deletes exactly its multiplicity. Write $m,M$ for minimum and maximum inner potential, $s=M-m$. The constraints reduce to
$$
 0\le s\le c,\quad M-a\le u_0\le m+b,\quad
 M-b\le u_5\le m+a,\quad -d\le u_0-u_5\le e .
$$
Both intervals have strictly positive length. If $s=0$, taking both b ends gives 24 deletions and outer difference $2b$. This is feasible for $\Delta\le0$ and gives two extra deletions at equality. Both a ends give 16, with outer difference $-2a$ strict. One of each gives 20 and strict outer difference $b-a$. At most one endpoint gives at most $12+3$.

If $s>0$, let p and q count the inner minima and maxima. Inner edges delete $2pq$ only when $s=c$, otherwise zero. Both b ends delete $3(p+q)\le12$ more. At $s=c$ the outer difference $2b-c$ is strictly interior since $c<a+b$ and $\Delta<c$. Thus this case gives at most 20. Both a ends give at most $8+8+3=19$. At most one endpoint gives at most $8+9+3=20$. One of each gives strict outer difference $b-a$ and at most $5\max(p,q)+2pq\le21$, using $p+q\le4$. Equality is realized at $s=c$, three maxima, one minimum, $u_0=M-a,\ u_5=M-b$. Subtracting the maximum feasible deletions from 90 proves the theorem.

All three regimes already occur through three calls. Weights $(3,24,64)/91$ on $0,2,3$ give $\Delta=-1/1456$. Weights $(3,3,64)/70$ on $0,1,3$ give $\Delta=1/560$. Their mixture in ratio $13:5$ gives zero. [Replay](replay.py) independently exhausts all $6^4\,2^5=41472$ oriented spanning trees per instance. This suffices because, after fixing translation, the feasible potential polytope is compact and a face of maximum deletions contains a vertex. Its tight edges must connect all vertices, otherwise a component can move in both directions. The analytic proof covers arbitrary selector tails.

The reduced pair simulation changes latent weights and need not be generated by any exact selector. In fact every exact selector has full support on all 90 states, so a minimal replacement cannot itself be the original retained experiment. At zero amplitude the marked outputs collapse and one state suffices. The theorem assumes positive amplitude and access to the full labeled marks. Neither the aggregate score nor a raw F18 comparison alone implements those probes.

## 4. A sharp limit of even the complete product map

Here we explicitly extend the original cutoff four as allowed in Report 49. At cutoff four the full permutation distribution identifies all count weights. The ambiguity about occurrence persists beyond that cutoff even if the entire terminal F18 permutation is accessible. Call an occurrence here one **requested** call, including a silent one. There are two exact selectors supported on counts 0 through 9 which give identical distributions of this permutation, yet their empty probabilities differ by $105/134217728$. This count cutoff is minimal. Reusing the complete map any number of times cannot separate them through an output rule depending on the map alone. Sharing the count once with two fresh independent actor words does separate them.

**Proof.** Let B be the sum of left multiplication by identity and the 15 transpositions on the 720 permutations. Let f be the point mass at identity. Set
$$
 \mathcal J=\{-14,-8,-4,-2,1,4,6,10,16\},
 \qquad D(t)=\prod_{j\in\mathcal J}(t-j/16).
$$
The ten columns $B^nf$, $0\le n\le9$, have rank nine and $D(B/16)f=0$. The [first certificate](check.py) composes the actual profile tables. The [second](replay.py) composes the six-vertex permutations and counts by the eleven cycle types. Summing within each type loses no information here since the operator and initial law are invariant under conjugation. The sole dependence through nine therefore has nonzero leading coefficient, proving independence through eight. Polynomial division also shows that two finitely supported selectors give identical complete map laws iff their generating polynomials agree at the nine listed nodes divided by 16.

Take the generating polynomial P of degree nine with coefficients $1/100$ except at indices $0,1,3$, where they are respectively
$$
 \frac{2536257279}{58720256000},\qquad
 \frac{2817637889}{58720256000},\qquad
 \frac{192406027}{229376000}.
$$
Direct substitution gives $P(1)=1,P(x)=3/28,P(y)=1/28$. Both $P\pm D/128$ have strictly positive coefficients and preserve those constraints by the roots of D. Their difference in absolute constant term is $|D(0)|/64=105/134217728$. Their full map distributions coincide by the recurrence. Yet the plus selector uses $D'(1)/64=1366875/134217728$ more expected requests, counting silent calls by the [original convention](../../../beal/Experiment.md). One shared count on the other hand yields $F(x^2)$ by multiplying the two resulting h values at any fixed input with $h=1$ and taking expectation, since each conditional mean is $x^n$. The two values differ because $9/64$ is absent from the node list. This uses the declared ability to reset the input and independently renew both actor sequences at the retained count.

This also changes the **actual conditional price**. For selectors $P+D/128$ and $P-D/128$, let $Q^{(+)}$ and $Q^{(-)}$ be the shared-count entries in §2. Subtraction gives
$$
 64(Q^{(+)}-Q^{(-)})=(b/12+c/36)D(z^2)
 +(b/10+g/4+3c/20-3/20)D(x^2)-(c/10)D(xz)
 <-59/10^7.
$$
Indeed $2^{54}(D(z^2),D(x^2),D(xz))=(690677552565,1013840953125,288547303275)$ and the affine expression is maximal at the upper bounds of b,g,c. [Lean](Record.lean) verifies the last bound and [replay](replay.py) tests the signed count sum directly. The independent and whole-history prices agree between these selectors. Thus retaining a reusable count can resolve a distinction that unlimited reuse of a single terminal map loses.

In particular, conditional on observing the identity map the posterior probability of *no call* differs between the two selectors. Its denominator is the same positive identity mass and its numerator is the respective constant term. A nonidentity map excludes the empty word under both laws. Even the ideal map sensor therefore makes a precise distinction between sometimes certifying a past event, estimating the event frequency, and supplying an event itself.

## 5. Reproduction and scope

Run from this directory with Python, SymPy, python-flint, B set to the Obelisk executable and Lean 4.36.0 with Mathlib on its path. The native run uses the [documented stand-in build](../../../REPLAY.md).

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Record.lean
~~~

[Primary log](check.log) · [Replay log](replay.log) · [Lean log](lean.log). The first check reads the ledgers and native program, verifies all five probes and individually reverses each judgment as a negative control. Passing the optional flag --write regenerates those artifacts. The replay uses a separate edge model and absolute tail bounds starting at 18. The Lean file checks local variance, hinge expansion, potential, order and endpoint arguments. The orbit computation, tail certificates and combinatorial proof are separate from that formalization. Nothing in this test permits replacing the independent product in the unrestricted Finster problem by a lower conditional average.
