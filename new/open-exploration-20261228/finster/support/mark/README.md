# 18 · When can three records recover the request law?

[December 21 experiment](../../../beal/Experiment.md) · [All-rank attainment](../../../beal/Proof.md) · [Native turns](../../frames/Stars.obl) · [Transport](../../structure/transport/README.md) · [Centered Gram matrix](../../structure/bridge/README.md) · [Exact witnesses](selectors.csv) · [Clock](clock.csv) · [Replay](#6-verification)

**Independent planes have a hard information limit.** In the fixed-frame F18 family at the exact Beal target, the centered symmetric-square matrix is fixed. One ordinary pair collision probability then fixes the entire law of arbitrarily many independent signed axes. Even that whole law leaves $m-1$ continuous degrees of freedom in the selector on counts $0,\ldots,2m$.

**A shared count changes the answer.** Draw one count and run three independent actor histories of that length. Keep one intersection dimension and just the bit saying whether the other two axes agree. Their joint distribution identifies the entire selector through cap $2m+1$, sharply. Even at cap $2m$, every two-record marginal of the invariant experiment together can fail. We prove the exact rank for any number of paired comparison records.

**A return clock hides and restores the answer.** Use these dimension-bit pairs as independent arrival names under the waiting convention of the [entropy study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/84f5a069c46dd56edf8d94d15da888ab0fc5a054/new/entropy-geometric-frontier-20261228/clocks/README.md). Read only the held dimension at guest attempts. At the exact target all adjacent laws coincide. Across two steps the return probabilities already identify the selector. The process has exactly $2(m+1)$ linear dimensions but countably infinitely many minimal predictive states.

These are theorems about specified sampling protocols. Only the independent-plane result concerns tensor powers of a single angular measure. None supplies an inequality for arbitrary spin-two measures or invokes a new native rule.

## 1. Two spectra and a full-dimensional exact family

Fix $m\ge2$, $D=2^m$, $K=2m+1$, $n=D^2-1$. Draw $N$ independently of all actors with generating polynomial $F(z)=\sum_{t=0}^M p_t z^t$. Actors are independent uniform profiles including zero. A requested F18 turn counts even on a silent input. For the first experiment start at the reference maximal silent subspace and measure its intersection dimension $J$ with the transported one. Write $L_t$ for the row distribution at $t$ requests. The one-step probabilities from $j$ are $1-2^{-j}$ down, $(2^{-j}-1/D)/2$ up, remainder hold. For any real coefficients $c_t$,
$$
 \sum_t c_t L_t=0\iff R(\lambda_i)=0\quad(0\le i\le m),\qquad
 R(z)=\sum c_t z^t,\quad
 \lambda_i=\frac{2D/2^i-2^i+1}{2D}.
$$
Indeed the transition on $2^{ij}$ is triangular in $i$ with these distinct diagonal entries by substitution. The initial row at $m$ is cyclic because $L_0,\ldots,L_m$ first reach successive lower states with positive probability. Hence annihilating the starting row annihilates the operator.

The exact target is $\tau_j\propto1/\prod_{i=1}^j(2^i-1)$. We use one consequence of the [positive-column proof, §§3–5](../../../beal/Proof.md#3-the-positive-columns). For $m\ge10$ the grouped columns have an invertible evaluation matrix with strictly positive solution, supported through $2m$. Each group is a nonnegative combination of count columns, with positive scalings harmless. Thus the support of a positive solution contains a basis. For $2\le m\le9$ one can use the [full-rank positive bases](../../structure/transport/check.py) directly, rechecked [here](check.py). For every finite $M\ge2m$ put a sufficiently small positive mass on each missing column, compensating on that basis. This gives an exact selector strictly positive on the entire cap, with rational values by rational elimination. Hence the exact-target polytope has dimension $M-m$. In particular a nonzero null direction of the observation equations can be tested by actual rational selectors in the interior whenever the equations are rational.

For an angular experiment start from a fixed maximum frame of $K$ pairwise comparing profiles. Transport a uniform axis from it, equivalently draw within the transported frame. With $A_{xy}=B(x,y)$ the real zero-one comparison matrix on nonzero profiles, one request has matrix $P=I/2+A/D^2$. The only actor sending $x$ to a different $y$ is $x+y$, available iff $B(x,y)=1$. Independent comparison questions give $A^2=(D^2/4)(I+\mathbf1\mathbf1^t)$. Let $f$ be the starting probability column and $f_\pm$ its orthogonal projections onto the $\pm D/2$ eigenspaces. Put
$$
 z=\eta_+=\frac{D+1}{2D},\quad w=\eta_-=\frac{D-1}{2D}=\lambda_1,\quad
 a=\|f_+\|^2=\frac{(D-2)(D+K-1)}{2DK(D-1)},\quad
 b=\|f_-\|^2=\frac{(D+2)(D-K+1)}{2DK(D+1)} .
$$
These follow from $f^tf=1/K$ and $f^tAf=(K-1)/K$. Both are positive except $b=0$ at $m=2$. The resulting marginal is
$$
 u_F=\mathbf1/n+F(z)f_++F(w)f_- .
$$
By [Report 13](../../structure/bridge/README.md) the centered symmetric-square feature has Gram matrix $D^2\Pi_-$ and sees only $F(w)f_-$. Exact $J$ fixes $F(w)$. For two **independent counts and histories** the equality probability $\|u_F\|^2=1/n+aF(z)^2+bF(w)^2$ recovers the missing positive $F(z)$. Consequently it fixes $u_F^{\otimes k}$ for every $k$, including after independent fair signs and any common change of coordinates. This applies to every statistic of the iid sampled axes, including all relations on triples. Since $z$ is distinct from the $\lambda_i$, the remaining dimension at cap $2m$ is $m-1$ on interior slices by Vandermonde independence. The uncontrolled directions are genuine even if every iid order is known. Sampling whole frames or retained histories is another experiment.

## 2. One dimension and one bit

For each block draw one $N$. Given it, use independent actor streams to generate $J$ and two axes $X,Y$ as in §1, with independent choices within the starting frame. Put $H=1_{X=Y}$ and $C=B(X,Y)$. Direct projection gives
$$
 q_t=\Pr(H=1\mid N=t)=1/n+a z^{2t}+b w^{2t},\qquad
 c_t=\Pr(C=1\mid N=t)=D^2/(2n)+(D/2)(a z^{2t}-b w^{2t}).
$$
Here $0<q_t\le 1/K$. The law of $(J,H)$ is equivalent to the two row vectors $\sum p_t L_t,\sum p_t q_t L_t$. In particular no coordinate labels are required.

**Theorem.** The linear map to this law has rank $\min(M+1,2m+2)$. The full-law cutoff $M=2m+1$ holds for arbitrary selectors and is sharp even on the exact target.

**Proof.** A difference polynomial $R$ must satisfy
$$
 R(\lambda_i)=0,\qquad a R(z^2\lambda_i)+b R(w^2\lambda_i)=0\quad(0\le i\le m).
$$
It suffices to prove independence through degree $2m+1$. At $m=2$ the second family supplies roots at $z^2\lambda_i$ directly. These six nodes are distinct by odd numerators and their reduced dyadic denominators. For $m\ge3$ continuity and positive weights supply a root in each closed interval $I_i$ between $w^2\lambda_i$ and $z^2\lambda_i$. All $\lambda_i$ are nonzero. Toward zero, successive nodes of the same sign contract strictly by a factor smaller than $1/2$. Indeed with $x=2D/2^i$, $y=2^i$, one has $2(x/2-2y+1)<x-y+1$ and $2(y/2-2x-1)<y-x-1$. Since $z^2/w^2\le81/49<2$, these intervals are disjoint, including their boundaries.

To exclude the original roots, $I_0$ lies strictly between $\lambda_2$ and $\lambda_1$ by substitution. For $i\ge1$ use units of $1/(8D)$. Every point of $I_i$ differs from $\lambda_i/4$ by at most $(4+2/D)|\lambda_i|<3$ such units. The interval is strictly between $\lambda_i$ and zero. The signed differences of its center $\lambda_i/4$ from $\lambda_{i+2},\lambda_{i-2}$, when defined, are $15y-3$ and $-15x-3$. By monotonicity only the immediate neighbors need attention. Write $R_0=x/y=2^{m+1-2i}$.

* The difference from $\lambda_{i+1}$ is $(7-R_0)y-3$, of magnitude at least three as $R_0\ge8$ or $R_0\le4$.
* The difference from $\lambda_{i-1}$ is $(1-7R_0)y-3$. It is at most $-3$ for $R_0\ge1/4$. For $R_0\le1/16$, $i\ge5$ if $m\ge4$ (and $m=3$ cannot occur), so the difference is at least 15.
* For $R_0=1/8$ one has $m=2i-4$, $i\ge4$. The difference is $2^{i-3}-3$, at least five for $i\ge6$. At $i=5$ it is one and the displacement bound is $(4+1/32)27/128<1$. This leaves $m=i=4$.

Thus outside $m=4$ there are $2m+2$ distinct roots. At $m=4$ the [ten-row matrix](exception.csv), first the rows $\lambda_i^t$, then $\lambda_i^t(a z^{2t}+b w^{2t})$, in increasing $i,t$ starting at zero, has determinant **3 modulo 101**. The [short elimination](check.py) inverts only units. This resolves the actual overlap $I_4\ni\lambda_3$. Adding columns preserves full row rank. The nullity at any larger cap is $M-2m-1$ and the interior argument in §1 gives strictly positive exact witnesses. ∎

For the physical price experiment at squared radius two use independent fair signs. Conditional on any given $J$ of positive probability, let $s=D^3 S$ and $t'=D^2 T$ denote the normalized pair expectations. With $e=\mathbb E[H\mid J]$, $c=\mathbb E[C\mid J]$, [Report 09 §1](../../structure/transport/README.md) gives
$$
 s=5-e-5c,\qquad t'=4+e-3c,\qquad e=-(5+3s-5t')/8 .
$$
Thus the probabilities of $J$ and these conditional prices also suffice. With a shared count these are coupled pair expectations. They need not equal the Finster action or size of the unconditional mixture. Sharing the *whole* history would give $q_t=1/K$ independently of count and destroy the recovery.

## 3. Why three records are necessary here

To define invariant marginals literally, apply one fresh uniformly random symplectic relabeling to **both** axes after the block, leaving the dimension unchanged. Equivalently observe only simultaneous symplectic orbits of every marginal. This is a supplied observation convention. A single axis then has uniform conditional law given $J$. For two axes the three orbits are equality, comparison one, and distinct comparison zero. For the transitivity claim, a comparing pair extends to a symplectic basis by splitting off its plane. Two independent silent vectors admit duals from independent linear questions. Add the first vector to the second dual if necessary to make the duals mutually silent, then split off that four-space. A singleton extends by choosing any comparing partner.

Thus **all** pair marginals of the three records are equivalent to the $J$ law and $\mathbb E H,\mathbb E C$. They fix $F(z^2)$ and, when $b>0$, $F(w^2)$. Conversely those evaluations suffice by §2. These are distinct new nodes by reduced dyadic denominators. At $M=2m$ the data leave dimension $m-1$ for $m=2$ and $m-2$ for $m\ge3$ through an interior point. These dimensions are positive. In contrast the triple law determines the selector by §2. The claim concerns this invariant observation protocol. In fixed visible coordinates a joint dimension-axis observation can convey additional information.

At $m\ge4$ one may even fix $F(z)$, making **all ordinary iid angular laws** match too, and retain $m-3$ dimensions. At $m\ge5$ fixing $\mathbb E N$ still leaves $m-4$. A rational witness direction is the coefficient vector of the product of $(u-x)$ over all prescribed evaluation nodes $x$, with one extra factor $(u-1)$ when fixing mean requests. This follows by the factor theorem, since $1=\lambda_0$ already occurs. A small perturbation in either direction preserves strict positivity. Without the extra factor the derivative at one changes. Selector Shannon entropy varies on any such open segment by strict concavity, including at fixed mean. [Paired selectors](selectors.csv) A and B give examples through $m=5$, with the additional constraints whenever dimensions permit. Rows cap_a and cap_b give the first failure of the bit experiment at $M=2m+2$.

## 4. Exact hierarchy for larger samples

Use $r$ conditionally independent pairs of axes at the same count as $J$, with fresh histories throughout. Retain the three-valued relation per pair, ignoring cross-pair labels. Put
$$
 d_r=(m+1)\begin{cases} r+1 &m=2,\\
 (r+1)(r+2)/2 &m\ge3 .
 \end{cases}
$$
The observation rank is exactly $\min(M+1,d_r)$. Thus the least sufficient number of pairs is the least $r$ with $d_r\ge M+1$. This is sharp for arbitrary selectors, and for exact selectors whenever $M\ge2m$.

Indeed the conditional relation probabilities span $1,z^{2t},w^{2t}$, omitting the last when $b=0$. Independence and multiplication give the full span of monomials $z^{2it} w^{2jt}$ for $i+j\le r$ (only $j=0$ when $m=2$). Multiplying by the rows for $J$ gives the evaluations at $\lambda_l z^{2i}w^{2j}$. They are all distinct. In reduced form the denominator is $(2D)^{2(i+j)+1_{l>0}}$, identifying total degree and whether $l=0$. Within one degree, an imbalance of at least one power between two putatively equal nodes would force $(D+1)^2$ or $(D-1)^2$ to divide a nonzero odd numerator of magnitude at most $D-1$, by coprimality of $D+1,D-1$. This is impossible. The remaining equality forces identical $l$. Vandermonde independence proves the rank. The all-ones normalization belongs to the measurements, so small null perturbations of positive laws are possible as before. This is an order bound for the named comparison protocol, with no implication that a degree-three moment argument proves the unrestricted variational inequality.

## 5. The clock can hide every adjacent difference

Take iid **blocks** as in §2 with the exact $J$ marginal. Their names are $(j,h)$ of probabilities $p_{j1}=x_j$ and $p_{j0}=\tau_j-x_j$. Here $0<x_j\le\tau_j/K$, so the bit-one name has strictly smaller mass. Use the [pinned parser](https://github.com/WILLxORxBILLY/obelisk-everything/blob/84f5a069c46dd56edf8d94d15da888ab0fc5a054/new/entropy-geometric-frontier-20261228/clocks/Return.md#L1-L22). Start a fresh held name, wait through **and including** its next match, then take a fresh name at the following letter. Count only guest attempts. Immediately before each attempt read only the dimension of the held name, denoted by $Y$. We use stationary attempt time.

The iid assumption gives mean waiting $1/p_i$ at a held name $i$. Entry probability times mean credit is one, hence uniform stationary occupation on $d=2(m+1)$ held names. More directly the attempt-time transition is
$$
 U=\operatorname{diag}(1-p)+pp^t .
$$
A miss retains the slot, a hit moves to a fresh independent name. This symmetric positive-entry matrix is positive definite since all $p_i<1$. It is reversible in law and mixing. The supplied iid names ensure the stationary frequencies on single trajectories as well.

### Duration three suffices, even using only its endpoints

For $j\ne k$,
$$
 \Pr(Y_0=j)=1/(m+1),\qquad
 \Pr(Y_1=k\mid Y_0=j)=\tau_j\tau_k/2.
$$
These reveal nothing about the selector within the exact family. Write $t=\tau_j$, $f_j=x_j^2+(t-x_j)^2$. Conditional on the central held name the two neighbors are independent with transition $U$ in both directions. Therefore
$$
 b_j=\Pr(Y_{-1}\ne j,Y_1\ne j\mid Y_0=j)=(1-t)^2 f_j/2.
$$
This gives $x_j=(t-\sqrt{2f_j-t^2})/2$ without any label ambiguity. For fixed $t$ two solutions satisfy $|\Delta x_j|\le |\Delta b_j|/[(1-t)^2t(1-2/K)]$ by factoring the difference. This bound concerns the clock inversion. It does not bound the conditioning of the subsequent selector inversion.

In fact only $A_j=\Pr(Y_2=j\mid Y_0=j)$ is needed for each $j$. Sum squared probabilities to enter group $j$ over the central hidden names, divided by two. Inside the group they are $1-p_i(1-t)$ before squaring, outside they are $p_i t$. Thus for $F_2=\sum f_j$,
$$
 r_j=2(A_j-1+t(1-t))=(1-2t) f_j+t^2 F_2,\qquad
 F_2=\frac{\sum_j r_j/(1-2\tau_j)}
 {1+\sum_j\tau_j^2/(1-2\tau_j)}.
$$
Every $t\le3/7$ by the first three target weights. Solve for $f_j$, then $x_j$, then apply §2. Consecutive windows of length three are minimal at the original cap. A nonadjacent pair suffices. At caps above $2m+1$, even the infinite attempt process cannot distinguish two selectors with identical $(J,H)$ laws.

### Exact predictive memory and linear rank

Let $v=(t-x_j,x_j)^t$, $Q=\operatorname{diag}(1-v)+vv^t$ the within-$j$ block, and $s\ge1$ the observed age of the current run of $j$. At a change into $j$ the posterior is $v/t$ independently of the earlier history, since cross-block entries of $U$ factor. A run of age $s$ gives posterior proportional to $Q^{s-1}v$. The next exit probability is
$$
 e_{js}=(1-t)\frac{v^t Q^{s-1} v}{\mathbf1^t Q^{s-1}v}.
$$
On exit the new label has distribution $\tau_k/(1-t)$ over $k\ne j$. The odds for the larger coordinate strictly decrease at the first repeat, since $(Qv)_i/v_i=1-v_i+v^tv$. The odds update is strictly increasing as a function of the old odds, by positivity of $\det Q$. Therefore the odds and $e_{js}$ strictly decrease at **every** repeat. Different labels also have distinct predictions, since staying has probability at least $1-t(1-t)\ge3/4$. Every age occurs with positive probability. Infinite ages have probability zero by the strictly positive lower bound $(1-t)x_j$ on exit.

Hence $(j,s)$ is the minimal predictive statistic of the observed past, defined by equality of conditional future laws. There are countably infinitely many predictive states and no finite Markov order. Their stationary probabilities and the entropy rate per attempt in bits are
$$
 \pi_{js}=\frac{1-t}{d}\mathbf1^t Q^{s-1}v,\qquad
 h=\sum_{j,s}\pi_{js}\big[H_2(e_{js})+e_{js} H((\tau_k/(1-t))_{k\ne j})\big].
$$
The first formula counts a change into $j$ followed by $s-1$ repeats. The second uses predictive sufficiency and the entropy chain rule. Both storage $H(\pi)$ and rate are finite by geometric tails. The rate is strictly below $H(Y_1\mid Y_0)$ by strict concavity and differing ages.

By contrast the Hankel rank of word probabilities is exactly $d$. The hidden chain gives the upper bound by conditioning at the cut. Let $g_u$ be the column of probabilities of seeing a word $u$ starting at the current hidden state. The one-letter $g_j$ are group indicators. The two-letter $g_{jk}$, $k\ne j$, are supported in group $j$ with entries $\tau_k v$. They and the indicators span all $d$ coordinates. By reversibility the word probability for reversed $u$ followed by $w$ is $g_u^t U g_w/d$. This Gram matrix has rank $d$ by positive definiteness. Thus $d$ hidden generator states are necessary and sufficient even though an exact predictor from the coarse history needs unbounded age.

A finite closed permutation advanced once per tick with a deterministic record would force a common finite period, impossible since $U^k$ is strictly positive for all $k>0$. This is the elementary periodicity obstruction in the spirit of [hidden-return 03 §5](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e2b188455170150bf7d3dfc0898a3c811b315d04/new/hidden-return/03/REPORT-03.md). Stationary reversal in law cannot reconstruct the actual prior name. Retaining actors permits undoing their F18 turns in reverse order. Neither statement identifies a requested turn with an attempt or a change of record.

A fresh dimension-bit letter costs $3\mathbb E N$ requested actor turns for the stated three-stream implementation. A disjoint fresh-through-match cycle costs $(1+d)3\mathbb E N$ in expectation, since inclusion of each next letter is decided before drawing that letter. This allows correlations between its cost and name. The cycle has mean $d$ attempts. Selector entropy, actor entropy, sign choices, auxiliary relabeling, actual edits and the entropy rate of the observed record are separate quantities. No claim of minimum execution cost is needed.

## 6. Verification

Run here with the matching native binary in `B`, Python 3.10+ and Lean with built Mathlib.

```sh
python3 -B check.py
python3 -B hierarchy.py
sh lean.sh /path/to/mathlib
```

* [check.py](check.py) uses exact fractions, a modular rank test and the prior [native runner](../../frames/native.py). It reverses every native judgment singly, decodes all 240 turn outputs, and separately propagates the subspace and axis distributions through six requests. [Log](check.log) · [ranks through 16](ranks.csv) · [exception matrix](exception.csv).
* The same script constructs positive witnesses from [deposited independent bases](../../structure/transport/endpoints.json), checks the exact target directly, and verifies both clock inversions against explicit matrix products. [Selectors](selectors.csv) · [return probabilities and age tests](clock.csv).
* [hierarchy.py](hierarchy.py) checks the rank using actual products of relation probabilities through three pairs and $m=6$. [Table](hierarchy.csv) · [log](hierarchy.log).
* [Lean](Selector.lean) checks scalar pricing, root existence, contraction algebra, clock identities, stability and the odds argument. [Axiom log](lean.log). The interval placement, arbitrary-rank hierarchy, probabilistic arguments and rank proofs are written mathematics. The isolated four-pair determinant is a finite exact computation. The existence of interior exact selectors additionally uses the prior computer-assisted attainment theorem.
