# What one exchange can force

**Charge alone cannot distinguish two different ports bearing the same charge. The decisive question is whether the two ways of exchanging the same triple give the very same port.**

Start with three ports $i,o,e$, called *isn't*, *is*, *both* in this frame. Write $S_{ab}x$ for the response to $x$ when $a,b$ stay fixed. Compare

$$
u=S_{io}e,\qquad v=S_{ie}o.
$$

When both responses obey the missing-charge rule, each reads *neither*. There are two possibilities.

| Observation | Consequence under the exchange laws and charge compatibility below |
|---|---|
| $u=v$ | The third response $S_{oe}i$ is the same port. The three starting ports generate exactly four ports. |
| $u\ne v$ | The starting ports generate infinitely many distinct ports. The entire generated exchange structure is the harmonic projective line over the rationals, up to the unique relabelling that respects the starting triple. |

The equivalence of $u\ne v$ with nonrepetition is [Frame.decision](Decision.lean#L23). In particular **infinity need not be a premise**. Neither the yes nor the no answer to this comparison is fixed by the original four labels. Both models are constructed below.

A second version dispenses with a charge assignment to other ports. It uses a local exclusion expressed entirely by exchanges and otherness. It works over both the rationals and the reals. This matters because the stronger global charge assignment actually fails over the reals.

## What is assumed

Use one type of ports and one operation $S$. Its first two inputs are interchangeable. For distinct anchors $a,b$, the map $S_{ab}$ is self-inverse and fixes exactly $a,b$. The additional consistency law is

$$
S_{ab}(S_{cd}x)= S_{S_{ab}c,\ S_{ab}d}(S_{ab}x).
\tag{1}
$$

**Every exchange carries every other exchange along with it.** It must give the same response whether applied to a completed experiment or separately to all its inputs. We only generate points using distinct anchors. Taking $S_{aa}$ to be the identity provides one harmless totalization.

These are explicit hypotheses in [Carry.lean](Carry.lean). No addition, direction, shape, distance, field or order on the ports occurs in them. The labels $i,o,e$ refer to a chosen experiment. A relabelling moves that experiment with it. The laws include more than one condition. No minimality of an axiom string is asserted.

For the **charged version** add a readout into the four v6 names. When three inputs have pairwise different charges, their response has the remaining charge. No rule for repeated charges is needed. This requirement on overlapping triples goes beyond the repo's identification of otherness with the charge pairing. For the implication to nonrepetition it suffices to use it on the consecutive triples in the proof below. [Colours.lean](Colours.lean) states the stronger, convenient global hypothesis.

The [v6 derivation at the checked revision](../../../obelisk-v6/core/ObeliskV6/Bridges/ConstitutiveDistinctions.lean#L10) starts with two invertible linear swaps in a two-dimensional span to derive the harmonic fourth. The [response uniqueness theorem](../../../obelisk-v6/core/ObeliskV6/Forms/HarmonicResponse.lean#L16) uses covariance under every invertible rational projective transformation. Here the maps required to preserve the operation are the exchanges themselves. Everything below concerns the closure of **one triple**. Extra ports in the ambient system can carry more structure.

## Why the original charges do not settle the comparison

On [the native four names](Native.lean), for each pair of distinct anchors the only possible involution fixing exactly those anchors exchanges the other two names. This operation satisfies (1). The two reference exchanges recover precisely *is ↔ isn't* and *both ↔ neither*. With three different inputs the result is their fusion in the repository's Klein four-group. All three choices of the fixed pair give the same answer.

For comparison, give the three input ports temporary coordinates $\infty,0,1$. On a projective line over a field of characteristic different from two, send the two anchors to $\infty,0$, negate the probe and undo the change of frame. This is well-defined since the changes preserving that unordered pair have the form $x\mapsto cx$ or $x\mapsto c/x$, which commute with negation. The resulting harmonic exchange is a projectivity, is self-inverse, fixes exactly the anchors and obeys (1) by change of frame.

| Fixed | Probe | Rational answer | Four-name readout |
|---|---|---|---|
| $\infty,0$ | $1$ | $-1$ | neither |
| $\infty,1$ | $0$ | $2$ | neither |
| $0,1$ | $\infty$ | $1/2$ | neither |

These are [the three v6 responses](../../../obelisk-v6/core/ObeliskV6/Forms/BoundaryResponse.lean#L33). The numbers serve to verify the models. In characteristic three the three answers literally coincide. Over the rationals the three ports differ.

### Why the rational charges work, and why they are unique in this frame

Represent a rational port by coprime integer entries $[m:n]$, up to simultaneous sign. Reduce both entries modulo three. The four directions $[1:0],[0:1],[1:1],[-1:1]$ receive the names *isn't*, *is*, *both*, *neither*. [Residue.lean](Residue.lean) verifies the labels, the actions of negation and reciprocal, the fusion rule and the exact determinant test for a frame $a,b,a+b,a-b$ to have all four labels.

For any three distinct input labels, use primitive columns $a,b,c$ and write $[a,b]$ for their two-column determinant. A column representing the partner of $c$ is
$$
[c,b]a-[a,c]b.
$$
Modulo three the first two columns are independent and both coefficients are nonzero. Relative to that basis the two coefficients of $c$ have had one sign reversed, producing the unique fourth direction. The resulting column is nonzero modulo three, so reducing it to primitive entries preserves its label. This verifies the rule on **every** triple with distinct labels.

For uniqueness begin with $a,b,a+b$ representing $\infty,0,1$. Their exchanges give $a-b,2a+b,a+2b$. The latter two give the next triples with bases $(a,a+b)$ and $(a+b,b)$. Every step keeps determinant a unit and forces the new label. Every primitive $ma+nb$ with $m,n\geq0$ occurs. If $m>n$ rewrite it as $(m-n)a+n(a+b)$, and interchange the roles when $n>m$. The sum of coefficients decreases to a starting vertex. Use $a,-b,a-b$ for the other signs. Thus, once the triple is fixed, all the rational labels are forced.

### The forcing test on already named ports

There is a stronger failure of recovery than the existence of two different-sized models. On the **same rational port set**, let $\sigma$ exchange the following pairs and fix every other port.

$$
2\leftrightarrow-4,\quad -2\leftrightarrow4,\quad
1/2\leftrightarrow-1/4,\quad -1/2\leftrightarrow1/4.
$$

It fixes all four marked ports, preserves every charge and commutes with negation and reciprocal everywhere. Conjugate the whole harmonic operation by $\sigma$, including its input ports. The new operation obeys the same exchange and charge laws. Even the output charge of $S_{\infty,1}x$ agrees for every input in both descriptions. Yet $S_{\infty,1}0$ changes from $2$ to $-4$. [ColourTwin.lean](ColourTwin.lean) and [Test.lean](Test.lean) check the collision. The two structures are isomorphic. Recovery up to a change of names leaves room for disagreement about a particular preassigned port.

Following [Cohen’s finite conditions](https://www.pnas.org/doi/pdf/10.1073/pnas.50.6.1143#page=3), take finite assignments of pairs with identical records to independent copies. At a fresh copy choose identical descriptions for agreement, or the two descriptions above for disagreement. Each finite binary extension lifts without disturbing older assignments. [Cohen.lean](../Cohen.lean) proves the projection and countable dense-family result. A single collision suffices for failure of decoding. The infinite forcing argument additionally uses independent copies. It makes no claim of independence from ZFC.

## The derivation from exchanges

### Getting a progression without assuming addition

Write $i=\infty$ and $o=0$ as temporary names. Call all ports other than $\infty$ finite, regardless of the size of the set. Put $r_a=S_{\infty,a}$ and $\bar x=r_0x$. All maps compose right to left.

**Reciprocity follows.** If $S_{ab}$ trades $c,d$, then (1) and symmetry imply that $S_{cd}$ commutes with $S_{ab}$. Thus $S_{cd}$ preserves its fixed set $\{a,b\}$. It can fix neither member, so trades them. This proves both named exchanges from the first one in the given frame.

**There is a unique center.** For any finite $x,y$ there is exactly one finite $m$ with $r_m x=y$. If $x=y$ use $m=x$. Otherwise reciprocity gives $m=S_{xy}\infty$ in both directions. Call the center for $0,a$ by the name $m_a$. Define a displacement

$$
T_a=r_{m_a}r_0.
$$

It takes $0$ to $a$, and $T_0$ is the identity. If $T_a x=T_b x$ at even one finite port, uniqueness of the center taking $\bar x$ to this common answer forces $a=b$. Also $r_0T_ar_0=T_a^{-1}$.

**The powers behave as repeated addition within a progression.** Conjugating $r_{m_b}$ by $T_a$ gives another reference exchange by (1). Multiplying the result on the right by $r_0$ and evaluating at zero gives
$$
T_a T_b T_a=T_{T_a(T_b a)}.
$$
Define $[n]a=T_a^n0$. The displayed identity advances the formula $T_{[n]a}=T_a^n$ from $n$ to $n+2$, with immediate bases at zero and one. Consequently $[m]\big([n]a\big)=[mn]a$. Also $T_a^2=r_a r_0$ by conjugating $r_0$ by $r_{m_a}$. In particular $[2]a=r_a0$ is nonzero for $a\ne0$. Reversal by $r_0$ yields $T_{\bar a}=T_a^{-1}$ and the same powers formula for negative indices. We used no commutativity between unrelated displacements.

### The exchange that forces division

For $t\ne0$ put $J_t=S_{t,\bar t}$. By reciprocity this exchanges $0,\infty$. It fixes $t,\bar t$. Applying (1) gives
$$
J_t([2]t)=J_t r_t0=S_{0,t}\infty=m_t.
$$
Hence $J_t r_{m_t}J_t=S_{0,[2]t}=T_t J_t T_t^{-1}$, since $T_t$ takes $\bar t,t$ to $0,[2]t$. Rearranging gives
$$
J_t(T_t x)=r_{m_t} J_t(T_t(J_t x)).
\tag{2}
$$

Take $x\ne0$ finite and $y=J_t x$. The composite $J_t J_y$ fixes both $0,\infty$ and sends $y$ to $x$. Therefore it carries $T_y$ to $T_x$ and $[n]y$ to $[n]x$. In particular $x$ and $y$ have exactly the same return times to zero. We also have
$$
J_t([n]x)=J_y([n]y).
\tag{3}
$$

**Scaling lemma.** On a progression with no positive return, for each $n>0$,
$$
[n]\big(J_t([n]x)\big)=J_t x.
\tag{4}
$$
There is also a finite version. Fix a positive return count $M$. Among nonzero ports returning after $M$ steps let $p$ be the earliest positive return of any such port. For those ports (4) holds through $n=p$ whenever $[n]x\ne0$.

Here is the simultaneous induction. The case $n=1$ is immediate. Equation (3) reduces the successor step to the diagonal case with parameter and input both equal to some $a$. Put
$$
u=J_a([n]a),\qquad w=T_a u,\qquad v=J_a([n+1]a).
$$
The induction hypothesis gives $[n]u=a$. Hence $w=[n+1]u$ and $[n]w=[n+1]a\ne0$. In the infinite case $w$ still has no return. In the finite case $w$ still returns after $M$ steps since multiples and the $J$ maps preserve that property. Thus we may apply the hypothesis at $w$ to get $J_a w=[n]v$. Now (2) gives
$$
v=T_a r_0([n]v).
$$
Within the progression of $v$ we also have $T_{[n+1]v}r_0([n]v)=v$. Two displacements agree at this finite point, so $[n+1]v=a$. This proves (4). See [Displacements](Displacements.lean), [Progression](Progression.lean) and [Prime](Prime.lean).

### Why the charge comparison suffices

Write $x_n=[n]e$. Then $x_0=0$, $x_1=e$, $x_2=r_e0$. Transporting that last exchange by $T_e^n$ gives $x_{n+2}=r_{x_{n+1}} x_n$. By the fourth-charge rule, the readouts repeat *is, both, neither*. Thus any return of the actual port must be a multiple of three.

The two answers agree exactly when $r_e0=\bar e$, equivalently $x_3=0$ since $T_e\bar e=0$. If they agree, $r_{\bar e}0=e$ by (1), so reciprocity gives $S_{0e}\infty=\bar e$. Now each pair among the four ports exchanges the complementary pair, by reciprocity again. This accounts for the entire closed system.

If the answers differ, $x_3\ne0$. The first two steps of the scaling induction give $[3]J_e(x_3)=e$ even without assuming nonrepetition. Indeed $[2]a\ne0$ for every nonzero $a$, which is the only intermediate nonvanishing needed here. Suppose $3k$ is a first positive return. Then $[k]x_3=0$, so $[k]J_e(x_3)=0$ by (3). Applying $[3]$ gives $[k]e=0$, impossible by minimality. This is the descent checked in [Triple.lean](Triple.lean) and [Decision.lean](Decision.lean). It uses the charge rule only on the reference progression.

### Why there are just two kinds of generated system even without charges

**Finite return.** Let $M$ be the first positive return of $e$. In the finite version of (4), $p$ divides $M$, since a first return divides every return of the same port. If $p<M$, the port $[p]e$ is nonzero and returns after $M/p$ steps. Its image under $J_e$ does too. But (4) says $[p]J_e([p]e)=e$, forcing $e$ to return after $M/p$ steps. Thus $M=p$. A nontrivial factorization $p=ab$ would make $[a]e$ a nonzero port killed by $M$ and returning after just $b$ steps, impossible. So $p$ is prime. It is odd since $[2]e\ne0$. This is [prime_period](Prime.lean).

For $0<k<p$, (4) gives $[k]J_e([k]e)=e$. Since the image has period $p$, iterating with the inverse index modulo $p$ shows $J_e([k]e)=[k^{-1}]e$. Thus $J_e$ is ordinary inversion on this cycle, with zero and infinity exchanged.

**No return.** For any nonrepeating $x$ the port $D_n x=J_x([n]x)$ solves $[n]y=x$ by (4). Every solution $y$ is nonrepeating, and (4) at $t=x$ yields $J_x y=[n]x$. Thus the solution is unique even among all ambient ports. Represent $m/n$ by $[m]D_n e$ for integral $m$ and positive $n$. The equality $[k]D_{nk}e=D_ne$ follows from uniqueness. Passing to a common denominator reduces equality and addition to powers of a single displacement. Nonrepetition gives injectivity for signed indices. Equation (4) gives
$$
[m]J_e([m]D_n e)=[n]e
$$
for $m>0$. Unique division yields $J_e([m]D_n e)=[n]D_m e$. Negative signs follow since $r_0$ interchanges the anchors of $J_e$ and therefore commutes with it.

**Closure in both cases.** Adjoin $\infty$ to the constructed cycle or rational copy. On this set $T_a$ adds $a$, $r_a=T_a^2r_0$ acts by $x\mapsto2a-x$, and $J_e$ acts by inversion. Given two distinct finite anchors $a,b$, the composite $g=J_e T_{\bar a}$ preserves the set and sends $a$ to $\infty$. Equation (1) gives $S_{ab}=g^{-1}r_{g b}g$. This determines every exchange as the usual harmonic exchange and proves closure. Conversely every port we constructed was obtained from the starting triple using those same exchanges. That proves exact generation. An isomorphism fixing the starting triple fixes all its terms, which proves uniqueness of the identification.

As a separate check, [Root](Root.lean), [Recurrence](Recurrence.lean) and [Universal](Universal.lean) prove uniqueness on a preassigned rational line given the reference exchanges $r_a x=2a-x$, reciprocity and the other stated laws. This route also gives the ordinary formula for finite anchors. It starts from stronger data than the abstract derivation.

## A version using only exchanges and otherness

The charge-compatible theorem can be restrictive if more ports are allowed. Here is a different sufficient condition with no global labels. Write

$$
D=\{o\}\ \cup\ \{S_{x,S_{io}x}e\mid x\ne i,\ x\ne o\},\qquad
m=S_{o,S_{io}e}i .
$$

Require that

$$
\boxed{\quad S_{im}u\ne v \quad\text{for every }u,v\text{ obtained in }D.\quad}
$$

$D$ abbreviates possible responses. It adds no new operation or sort to the experiment. The two probes may be the same. This is an **additional exclusion** that can be stated before introducing geometry. It can be asked just inside the closure of the triple.

To verify it in a harmonic frame, take $i=\infty,o=0,e=1$. The responses in $D$ are precisely the squares including zero, since $S_{x,-x}1=x^2$. Also $m=-1/2$ and $S_{im}u=-1-u$. The exclusion therefore says exactly that $-1$ is not the sum of two squares. The numerical description is a consequence of evaluating the question in this representation. The question itself tests only whether an exchange can produce a given response.

Over every odd prime field there are $(p+1)/2$ distinct squares including zero. Two subsets of this size in $p$ elements must overlap, so $D$ meets $-1-D$. This witnesses failure even if the prime field sits inside a larger port set. Over the rationals and the reals the exclusion holds. [Gap.lean](Gap.lean) checks the equivalence in a full chart, the finite obstruction in any containing chart, and validity in ordered fields given the two displayed exchange evaluations.

**Consequently, under the exchange laws the exclusion on the generated closure is equivalent to that closure being the rational projective line.** Requiring it in the entire ambient system is sufficient, and can be stronger. This route avoids global charges and the assumption of an infinite set. It does not derive the exclusion itself from the original swaps.

## Why the charge readout has to be treated carefully over the reals

Assume the full missing-charge rule on a real harmonic line, with the four names at $\infty,0,1,-1$. Denote the names temporarily by those symbols. Reflection $2a-b$ and midpoint $(a+b)/2$ must each take the remaining finite name when $a,b$ have different finite names. Inversion swaps the labels $0,\infty$ whenever the input has one of these two labels.

* If $z$ has label $0$, reflecting $1,-1$ about $z$ gives opposite unit labels. Their midpoint $2z$ has label $0$. Taking instead the two midpoints of $z$ with $1,-1$, then their midpoint, shows that $z/2$ also has label $0$.
* If $r^2=2$, then $1/r=r/2$. Label $0$ contradicts halving and inversion. Label $\infty$ contradicts inversion followed by doubling. Replacing $r$ by $-r$ if necessary, its label is therefore $1$.
* The midpoint $z=(r-1)/2$ of $r,-1$ has label $0$. So $r-1$ has label $0$. Consequently $1/(r-1)=r+1$ has label $\infty$. But $-2$ has label $1$ by reflecting $0$ about $-1$, and reflecting $-2$ about $z$ gives $r+1$ with label $-1$. Contradiction.

[Obstruction.lean](Obstruction.lean#L79) checks this argument over the reals. The calculation already works over the rationals with a square root of two adjoined. The obstruction concerns the extra global rule. The two swaps in a chosen frame and the ordinary real harmonic exchange remain consistent.

## What this recovers for Obelisk

The two reference exchanges are reciprocal. A distinction between two responses of the same charge can force unbounded generation under the explicit compatibility hypothesis. In the version without a global readout, a test involving only exchange outputs excludes every finite branch. Either route yields a rational system of harmonic exchanges.

The separate [incidence study](../incidence/README.md) recovers separation on rational ports by repeated exchanges. With a full real harmonic line it identifies the positive cone of binary forms up to scale. The present proof supplies neither the real completion nor a physical metric. The real obstruction explains why extending the labels indiscriminately would break the construction. No claim is made that all v6 theorems follow.

For related work in a different setting see [Flórez on harmonic matroids](https://arxiv.org/abs/2202.09416). The argument here uses the exchange laws above and does not assume a matroid or a projective plane.

## Verification and scope

[Clean replay log](check.txt) covers 17 study modules plus [Cohen.lean](../Cohen.lean). Run `./check.sh /path/to/obelisk-v6` in this folder against a built v6 checkout at `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8` using Lean 4.36.0. The script writes compiled study modules to a temporary directory and treats warnings as errors. The archive includes the study sources, log, script and checksums. Links to the local v6 source and the earlier incidence study assume the working directory layout and are for reference only.

**Lean checked** the four-name model, the collision and forcing criterion, reciprocity, the displacement laws, scaling, the odd-prime return alternative, the comparison criterion, unique roots, equality and addition of nonnegative fractions, inversion including the signed case, and the real charge obstruction. Lean separately checked uniqueness with the full rational reference exchanges supplied, and the algebraic tests for the exclusion given their chart evaluations.

**Written arguments** supply the field models, existence and uniqueness of the full rational colouring, the assembly of signed progressions and prime cycles into closed projective lines, and the resulting abstract classification and application of the exclusion. Those last identifications have not been verified end to end in Lean.

