# What otherness needs to remember

**Obelisk · 11 December 2026 · One bit per trial, one exact probability across trials**

The charge name, the two answer labels and the point name can all disappear from the saved record. The two preparations must still be linked during the comparison. An experiment using a point and its Obelisk swap recovers exactly the **fraction of names in the strict interior** from a single pooled probability.

At the locked depths, if one named point is drawn uniformly from an assignment on $N$ names with $K$ interior points,

$$
\boxed{p=\frac12+\frac{K}{192N}}.
$$

The test makes the three allowed cells equally likely to produce a one. The interior changes that probability by exactly $1/192$. This is the largest possible gap in the two-preparation experiment specified below, even if we allow any randomized rule for turning the two signs into a bit.

[Try the comparison](index.html#lab) · [Network proof](Linked.lean) · [Forced law](Sharp.lean) · [Optimality](Device.lean) · [Full replay](replay.log)

## One yes-or-no question already forces the symmetry

The [supplied pooled proof](input/Pooled.lean) gives $3-6q(s,t)=s\cdot t$ for a uniform common charge and independent answers conditional on it. Thus $3-6q(s,s)=r^2$. This recovers the six classifications at any supplied height on the normalized Bloch ball. Conversely, the family of closed-region answers over all heights recovers $r$.

**The symmetry needs much less.** Fix any one height $0<h<1$. Demand only that the exact pooled rate decide whether $r\le 1-h$ for every preparation. The three charge probabilities must already be equal. A single binary target at one height is enough to force the design, even though its answer alone does not determine the radius.

Write $d=1-h$. If two weights satisfy $0\le\alpha<\beta$, put

$$
t=\sqrt{\alpha/\beta},\qquad u=\min\{1,2d/(1+t)\},\qquad v=tu.
$$

Then $v<d<u$ and $\alpha u^2=\beta v^2$. Place radius $u$ on the lighter axis and radius $v$ on the heavier. The rates coincide and the answers differ strictly. This includes a missing axis of weight zero. At $h=0$ every allowed state is in the cone. At $h=1$ the question only detects the origin and any three strictly positive weights suffice. [Single-height proof](Height.lean)

## Compare the point with its swap

Take a strict seed with $0<a<b\le1$. On a single meridian use the [native pair coordinates](/Users/will/Developer/obelisk-v6/core/Obelisk/Pairs.lean#L30-L72) $x=1-h$ and $y=r$. The site has radius $y$, its [swap](/Users/will/Developer/obelisk-v6/core/Obelisk/Geometry.lean#L31) has radius $x$. Each row preserves the separate lists $[a,a,b]$ and $[a,b,b]$. Every occurrence must lie at one of four corners.

| Local label | $(x,y)$ | Radius of site | Radius of swap | Output rate |
|---|---|---|---|---|
| A · radial setpoint | $(a,a)$ | $a$ | $a$ | $1/2$ |
| B · vertical setpoint | $(b,b)$ | $b$ | $b$ | $1/2$ |
| C · strict cell | $(a,b)$ | $b$ | $a$ | $1/2$ |
| I · strict interior | $(b,a)$ | $a$ | $b$ | $1/2+(b-a)^2/12$ |

**Preparation assumption.** A source can prepare independent copies on demand at $x\mathbf n$ and $y\mathbf n$, where $\mathbf n$ is a common unit Bloch direction for that draw. It may be unknown and may vary from point to point. Obelisk's meridian label has no intrinsic Bloch orientation. The source supplies this alignment and access to both states. We do not derive a quantum operation that creates the swap from one unknown copy.

Choose one name. Choose one common charge uniformly. Independently select a row of the table below. Compare two conditionally independent preparations and save only the indicated bit.

| Prepared radii | Probability | Save one when |
|---|---|---|
| $x,y$ | $1/2$ | the answers differ |
| $x,x$ | $b/[2(a+b)]$ | the answers agree |
| $y,y$ | $a/[2(a+b)]$ | the answers agree |

Equivalently, reverse the second reported sign on the two self-comparisons and use disagreement throughout. This relative reversal is a deliberate part of the experiment. Simultaneously reversing both answers changes nothing.

[The signed calibration](input/Calibrated.lean) gives the three biases and the common reversal law. Since $q(x\mathbf n,y\mathbf n)=1/2-xy/6$, the saved probability simplifies to

$$
\begin{aligned}
p(x,y)-\tfrac12
&=\frac{b x^2+a y^2-(a+b)xy}{12(a+b)}\\
&=\frac{(x-y)(b x-a y)}{12(a+b)}.
\end{aligned}
$$

The first factor vanishes on the two projections. The second vanishes on the strict cell. Both are positive on the swap of the strict cell. The construction needs the two endpoints and the ordered depths, with no test for which corner is present. [Linked.lean](Linked.lean) derives the probability directly from the two-sign law and proves the sum for arbitrary overlapping records using [Overlap.square](input/Overlap.lean).

## Where forgetting fails

One list of three names admits just two unordered pairings, $A,B,C$ and $C,C,I$. They have identical endpoint lists. At $a=1/2,b=3/4$, choosing one position uniformly gives the following [exact controls](check.log).

| How the preparations are selected | $A,B,C$ | $C,C,I$ |
|---|---|---|
| Keep the common position until comparison | $1/2$ | $289/576$ |
| Draw the two endpoint positions independently | $865/1728$ | $865/1728$ |

With independent draws on a common direction the entire joint input law is just the product of the two endpoint distributions. Every downstream method using only those draws has the same law on these rivals. **Which point was sampled can be forgotten. Which two observations belonged together must survive until they interact.**

Alignment matters too. If the two directions have dot product $c$, the rate increases by $xy(1-c)/12$ over the aligned answer. Even an interface point $A$ with orthogonal directions produces $25/48$ at the sample depths. This is a direct failure control. Misalignment can mimic the signal.

## Recoverability forces the whole sampling law

Allow any joint distribution on the three charges and three comparison types, fixed before seeing the hidden point. Keep the agreement and disagreement rule above. Require that the single pooled rate determine the interior fraction for **every population**, with arbitrary real mixture weights and hidden directions. It suffices to require this just for populations supported on two atoms. An atom here means one corner and one direction. Arbitrary mixtures are a stronger requirement than one fixed finite network.

For charge $j$ write $c_j,l_j,r_j$ for the joint masses of the cross, swap-self and site-self comparisons. On the hidden direction along axis $j$ the saved rate is

$$
\tfrac12+\tfrac12(l_j x^2+r_j y^2-c_j xy).
$$

The [mixture lemma](Mix.lean) forces all noninterior atoms to have a common rate, and all interior atoms another common rate. Indeed, sort any three rates. The middle rate can be produced by mixing the other two. The target must interpolate with the identical weight. Two distinct rates for one target would violate this condition as soon as a different target is included. No smoothness of the decoder is assumed.

Equating A and C, then B and C, forces $(a+b)r_j=a c_j$ and $(a+b)l_j=b c_j$. The interior excess is now $c_j(b-a)^2/2$. It must be independent of $j$. Normalization forces

$$
\boxed{c_j=\tfrac16,\qquad l_j=\frac{b}{6(a+b)},\qquad r_j=\frac{a}{6(a+b)}.}
$$

Thus uniform charge sampling and independence of charge from pair type both follow. At the sample depths the pair probabilities are $1/2,3/10,1/5$. [Sharp.lean](Sharp.lean) checks necessity, sufficiency, and generic failure via [the original Cohen construction](input/Cohen.lean) for every other law in this class. The generic conclusion concerns countably many independent comparison problems and the stated dense requirements. It is separate from the probability of drawing an incorrect answer.

### Even arbitrary processing of the signs cannot improve the gap

Allow a separate randomized output rule for each of the nine settings and each ordered pair of raw signs. Keep the same two independent preparations, the same single charge on both and a fixed choice of setting distribution. Recovery for all two-atom mixtures still forces the two constant rates. Average each axis with its opposite. The linear terms cancel. The remaining axis response is

$$
u+\tfrac12(L_jx^2+R_jy^2-C_jxy).
$$

For a table of conditional output probabilities $w_{++},w_{+-},w_{-+},w_{--}$, the signed coefficient $(w_{++}-w_{+-}-w_{-+}+w_{--})/2$ has absolute value at most one. Multiplying by the respective setting masses gives $\sum_j (|L_j|+|R_j|+|C_j|)\le1$.

Equality of the two diagonal outputs gives $L_j+R_j=C_j$. Taking the alternating difference of the four corners shows that the interior gap $g$ satisfies $2g=(b-a)^2 C_j$. Each axis therefore uses at least $4|g|/(b-a)^2$ of the budget. Summing yields $|g|\le(b-a)^2/12$, attained by the experiment. [Bound.lean](Bound.lean) and [Device.lean](Device.lean) include the reduction from arbitrary raw sign tables. No optimality claim is made for other measurement resources or adaptive repeated trials.

## The obstruction and the complexity question

Write $K$ for the number of interior names in the assignment being measured. Sample names uniformly, counting each shared name once. The measured rate gives $K$ directly. A different question asks for $D(H)$, the minimum $K$ over assignments preserving the same records. With $M_i=\rho_i-h_i\mathbf1/2$ the remainder form, the preceding [determinant calculation](../obelisk-native/FormOverlap.lean) gives

$$
\sum_i[\det M_i]_+
=\frac{b^2-a^2}{4}K
=3N\frac{a+b}{b-a}\left(p-\frac12\right).
$$

At the sample depths the multiplier is $15N$. The least rate on the prism is $1/2$. On Petersen it is $1441/2880$, regardless of which of fifteen locations carries the single necessary interior. The [exact enumeration](check.py) checks every pair of matchings on both networks.

For the [previous formula construction](../obelisk-native/README.md) a supplied assignment already has one interior point. Consequently the minimum rate is $1/2$ for a satisfiable formula and $1/2+1/(192N)$ otherwise. A polynomial method to decide whether the minimum is $1/2$ is equivalent to $\mathrm P=\mathrm{NP}$ on that family. Testing the supplied assignment alone always gives the latter rate. The experiment reads the cost of its input. Finding an optimal assignment remains the computational problem.

## One exact probability for every possible cost

There is a second experiment that needs no optimal assignment. Give each name an independent uniform choice among the four corners. Reject proposals failing any record. On a legal proposal perform $k=192N$ fresh trials of the linked test at **each** name. Accept only if all bits are zero. This deliberately uses many trials per proposal and one final acceptance bit. It requires the ability to prepare each proposed corner.

Let $A_c$ count legal assignments with $c$ interior names. For $N\ge1$ the exact acceptance probability $P$ obeys

$$
4^N 2^{192N^2}P=\sum_{c=0}^{N} A_c t^c,\qquad t=(95/96)^{192N}.
$$

Indeed each noninterior zero has probability $1/2$, and each interior zero $95/192$. Their ratio gives $t$ over $k$ repetitions. Since $4^Nt<1$ and the counts sum to at most $4^N$, the floor of the scaled probability is precisely $A_0$. Subtract it and divide by $t$. Repeat to recover all $N+1$ counts. The first positive entry gives $D(H)$, and the all-zero list means no legal assignment exists.

[Tail.lean](Tail.lean) verifies the conditional probability algebra, separation, threshold and extraction from a supplied count list. [The replay](check.log) recovers all sixteen counts on each of the two fifteen-name networks using exact fractions. The implementation evaluates the probability from enumerated assignments, with no physical sampling. Even before validity rejection, $P\le 2^{-192N^2}$. At fifteen names this is at most $2^{-43200}$. Identifiability at this precision gives no efficient sampling algorithm.

## How much relative geometry remains?

One pairwise comparison supplies the inner product. The radii must also be known to get the general two-state geometry. Two center states and two orthogonal pure axes both have cross-rate $1/2$ but different radii and distances. The two self-rates and the cross-rate give the entire Gram matrix. [Relative.lean](Relative.lean) proves, in the existing complex matrix model,

$$
\begin{aligned}
3q(s,t)-1&=\det(\rho_s+\rho_t)-\det\rho_s-\det\rho_t\\
&=1-\operatorname{tr}(\rho_s\rho_t),\\
\|s-t\|^2&=6\big(2q(s,t)-q(s,s)-q(t,t)\big).
\end{aligned}
$$

For three states all these comparisons still miss one sign. The Gram determinant gives the square of $4\operatorname{Im}\operatorname{tr}(\rho_s\rho_t\rho_u)=s\cdot(t\times u)$. Reflecting the Y coordinate preserves every pooled comparison and reverses that sign. The proof exhibits two triples with opposite signs that no common unitary relates. Known reference preparations supply orientation.

## Replay and scope

Run `python3 -B check.py` for exact rational checks using the standard library. For the proofs, run `bash verify.sh` with Lean 4.36.0 and the compiled v6 checkout. Set `OBELISK_REPO` to its absolute path if needed. The [source manifest](input/SOURCES.md) identifies the twelve copied inputs. The script checks their hashes, rebuilds them and the eight new modules in a temporary directory with warnings as errors, and runs the controls. The [log](replay.log) records the checkout and reported axiom dependencies.

The binary law, ability to prepare the two states, two independent outcomes conditional on the chosen test, and the row sharing experiment are inputs. The checks establish mathematical and computational results under those inputs. No device implementation, finite-sample precision or efficient optimization follows merely from a formula for a probability. The reader runs offline. Links to the prior workspace and v6 source require those paths.
