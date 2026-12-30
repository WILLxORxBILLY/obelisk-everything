# What it takes to enact the December reflection

[Reading copy](Enact.pdf) · [Actuator proof](Theorem.md) · [Verification](Replay.md) · [Previous criterion](../selection/README.md)

### 1. What is forced

**The reflection has an independent operational characterization.** A sender dispatches one fresh occurrence without knowing the receiver's record. The receiver must reproduce the arriving answer on its own matching record, using either its current state or one prescribed intervention. Maximize the worst chance of success over possible held states.

The optimum is $1/294$ per dispatch. Attaining it forces the intervention to change every active answer and forces each flat word to have 512 times the mass of each active word. Thus the counted crossing follows. No rate, counting convention, curvature flag or sign flip appears in the objective.

**Obelisk does not mandate this service.** Even insisting on reusable private control permits alternatives with different weights. Even equal odds at every ready packet comparison fail on any fixed menu of counters. Four equally likely preliminary choices of menu suffice under the routing conditions proved in section 3b.

Preserving the ordered product during the move gives a separate obstruction. A fixed braid with sign-independent private words at both ends cannot change even one answer in the charge model below. Adaptive crossings can. Their minimum private resource depends on what the observer can learn about the apparatus.

## The actual input at the Fork

Follow [steps 0–10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9253f88470f7ace843a2fb365b26ddf6df435c53/algorithm-20261223/ALGORITHM.md#L1224-L1266). The [history](../history/README.md), [December geometry](../fork/README.md) and [last question](../selection/README.md) distinguish a literal command from the real operator that describes a comparison. Probabilities, minimax costs and groups below are adjacent mathematics. The executable vocabulary is unchanged.

Use the [indexed covers](../intrinsic/packet/README.md) of the [three-block construction](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/hardness.md#L5-L37). Grant the stronger named observer. Its record $R$ identifies a flat cover or records the three parities on $z_j,z_{j+3},z_{j+6}$ for $j=0,1,2$ in the early history. All 36 unit hits agree. The original passive hit record alone cannot do this.

There are 269 aligned positive flats and 17 mixed negative flats. Conditional on the early history and fixed allocation, the twelve glide signs are fair and independent. Each visible word $v$ has 512 completions. The active sign $X=(-1)^{W/2}$ at signed sum $W$ is total minus parity. Hidden sign reversal pairs its 256 positive and 256 negative words. The [two-moment argument](../selection/Endpoint.lean) forces this nonconstant endpoint partition if disclosure must preserve prediction, up to polarity.

Let $p_i$ be the name masses. Conditional fairness gives a common mass $b$ on all eight active names. The flat masses $a_f$ and active mass $\theta=8b$ are initially open. A fresh occurrence has this same law independently of the held word.

## The operator to be enacted

On real $L^2$ let $T=M_X$, $P$ be conditional expectation given $R$, and $J=2P-I$. With $K=\operatorname{ran}P$, $m_i=E[X\mid i]$, $\delta_i=1-m_i^2$,
$$
D=PT(I-P)TP=L^*L,\quad L=(I-P)TP,\quad D|_K=M_\delta .
$$
Each active block is balanced, so $\delta_i=1$ and $JT$ is a quarter turn on the minimal comparison plane. The flat blocks commute. This says nothing yet about a physical sequence.

For an independent occurrence $y$ define
$$
Gf(x)=E_y[{\bf1}_{R(y)=R(x)}f(y)],\qquad
\alpha=\sum_i p_i^2,\qquad J_g=2G/\alpha-I .
$$
Here $Gf=p_i Pf$ on record $i$. The proposed physical identity for a record-preserving intervention $S$ is $X\circ S=J_gX$. The same definition works with private states included in the held word and the public record left unchanged.

On a flat the equation requires $p_i=\alpha$. On an active word it requires reversal. From $\sum_i p_i(p_i-\alpha)=0$ and the common $b$, all masses must then equal $\alpha$. Conversely those two conditions imply the identity. [Proof](../selection/Coincidence.lean). On the optimum $J_g=J$. A measure-preserving involution then acts by pullback as $J$ on $K+TK$. The intervention itself need not act as the quarter turn $JT$.

## The operational problem

**Cases.** A held raw word, including any supplied controller state, and a fresh occurrence $y$. The sender's law is the population law under examination. It has no access to the held state. Test every held word and every admitted private state. A dispatch costs one attempt, including failures.

**Readings.** Record equality and the binary comparison between the held and requested answers. Equality uses `other` on each name bit, complement against a declared one and `change` over the coordinates. The sign comparison itself will come from the star pairing. A request for another name fails. This requires retaining the address, as a future identity request could verify.

**Permitted actions.** Keep the current word or apply one fixed, record-preserving map $S$. The map can contain an internal controller. It is specified before the fresh occurrence, so it cannot choose a different target for each incoming word. Receipt of a disagreement can call it. Copying the visitor as the new state is outside this interface.

**Target.** At the original address the receiver must now give the visitor's answer. Any permitted choice doing so suffices. Maximize the minimum success probability. This task governs one dispatch and does not count internal steps as independent dispatches.

The [native test](Dispatch.obl) proves that keeping on agreement and calling on disagreement succeeds whenever either option can succeed. It uses a cover of the permitted answers. The switch uses just the disagreement. The columns for movement and success audit the outcome. They are unnecessary for choosing the action.

## Sharp dispatch theorem

For a held word $x$ of name $i$ let $s(x)$ be its best probability of successful service. The calculation uses only independent arrival and the attained signs,
$$
s(x)=p_i
\begin{cases}
1,&\text{forced, or the move changes the answer},\\
1/2,&\text{both answers possible and the move keeps this one}.
\end{cases}
$$
At a varying name either answer arrives with probability one half conditional on a match. On disagreement the alternative reply is uniquely determined. This is exactly where the binary hypothesis enters.

For $N$ names, $\min_x s(x)\le\min_i p_i\le1/N$. Equality forces $p_i\ge1/N$ for every $i$, hence equality for each, and every varying word must change answer. These conditions suffice. There is a feasible sender under the packet sign restriction, and a single hidden leaf turn supplies the receiver. Therefore
$$
\boxed{\quad \min_x s(x)=1/N\quad\Longleftrightarrow\quad X\circ S=J_gX.\quad}
$$
[Service](Service.lean) proves the all-size optimum criterion and [Criterion.link](Criterion.lean) connects it to the previous operator theorem. A zero-mass name has guarantee zero and cannot improve the solution when that name is tested.

The worst-case competition is essential. Requiring only eventual service with independent retries allows every positive prior under perfect moves. Optimizing average success under a held law identical to the sender instead rewards $\sum_i p_i^2$ and favors concentration. If the sender can read the held name it can always match that name. None of these variants forces the same conclusion.

## Why this gives the counted geometry

There are $N=294$ **attained** names. At optimal service their common mass is $1/294$. An active word has mass $1/(294\cdot512)$. For $d=|EX|$, $U=E\delta$, $V=\operatorname{Var}m$, $t=r^2=d^2+U$,
$$
d=6/7,\qquad U=4/147,\qquad V=5/21,\qquad t=16/21.
$$
At $k=4/\sqrt3$, $4k^2U=t^2$. The [December return](../fork/ReturnRead.lean) with two independent record roots and two independent conditional signs each gives $M=t/2=8/21$ and gated $Z=U^2/4=4/21609$. The packet coefficient $\mathcal J_i=16c_i/3$ agrees locally with $16\delta_i/3$ and with $16/3$ times the actual answer derivative. Its mean is $M^2$. The equation compares population quantities. The derivative is a pointwise event.

With $g(a)=h_2((1-a)/2)$ the spectral and axial entropies are $g(r)$ and $g(d)$, whereas $H(X\mid R)=U$ bits here. The balanced equilibrium at $r^2=1/2,d=0$ solves a different optimization. The [area map](../Geometry.md) supplies no occurrence prior.

The [literal compression test](../fork/README.md#when-is-the-chart-a-literal-compression) still fails since $E[m\delta]=0\ne dU$. Realizing the local reflection on the minimal carrier and reproducing the counted scalar geometry do not remove that third-moment obstruction.

## What a further question costs

If a particular actuator misses at least one word at each of $B_0$ varying names, a guarantee $t_0$ requires twice that mass on each such name. Hence $(N+B_0)t_0\le1$. This bound is sharp when those masses may be set separately. If all eight active masses must agree, a miss on just one active word doubles the required minimum on all eight. The best possible rate then falls to $1/302$, attained even by the idle actuator at optimized weights.

There is a sharper test of the public question. Keep $R$ fixed but require the receiver's **whole response** to agree on $r_0$ independent binary linear questions on the nine remaining active coordinates. Include the original sign. A fresh response is uniform on $2^{r_0}$ values at a matched active name. Two local options cover at most two. The hidden reversal produces two different values for every word, attaining this bound if the decision can inspect the needed comparison. Taking the matching option on agreement with the original sign already suffices.

Thus the optimal rate and raw ratio are
$$
t_0=\frac1{286+8\cdot2^{r_0-1}},\qquad
\frac{a_f}{b/512}=\frac{512}{2^{r_0-1}} .
$$
The first additional independent question cuts the ratio to 256. With all nine the ratio is two. [Exact check](packet.log). For general future observations the local criterion for serving every matched arrival is that the two reachable views cover all attained future classes at that name. Marginal agreement on individual answers is insufficient.

## Which operation is physically allowed?

In the [star register](../selection/Choice.obl) write an active profile as $x=s+\sum w_i e_i$. The leaves commute, $B(s,e_i)=1$, and extra probe ports read the individual leaf coefficients. Extend the three hidden leaves to the full twelve by the same incidences. For two active words,
$$
B(x,y)=\bigoplus_i(w_i+w'_i)=[X(x)\ne X(y)] .
$$
The sum inside the XOR is binary. In particular the sender need not announce either absolute answer.

A nonidentity [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) move $y=T_a x=x+B(a,x)a$ inside the bank necessarily has $B(x,y)=1$. **Every effective single turn pivots.** Any fixed hidden leaf is an available such actor in this formulation. Flat representatives pair to zero with that leaf. Two successive hidden edits can move the word without changing the answer.

Private extra coordinates matter even for a single turn. In a direct sum let the actor be a nonempty public leaf edit $t$ and a private component $u$. Its pairing with a flat augmented by $m$ is $B(u,m)$, and with an active word it is $\operatorname{parity}(t)+B(u,m)$. Require flat inertia and active motion. If even one private state is shared by these supports, the edit must be odd. Otherwise a private comparison can already be carrying activity.

[Bypass](Bypass.obl) uses a private pair $h,z$ with $B(h,z)=1$. Flat state zero and active states $z,z+h$ admit the single actor $e_1+e_2+h$. It moves every active word, changes the private bit and never pivots.

## 2. What is supplied

The [D6 amendment](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md#L27), [D7](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) and [F20](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) separate static comparison, legal operations and the actual selector. The algorithm [explicitly locates weights among premises](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9253f88470f7ace843a2fb365b26ddf6df435c53/algorithm-20261223/ALGORITHM.md#L1419-L1424). The [record-turn source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e65967346882f4f7ce365983a12b5acb0cb35a70/obl-20261223/checks/RecordTurn.lean#L82-L92) divides by each local count. It does not require a shared success clock.

Even the [one-weight theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c242d66abcf4e85403602243f63d50cd860b8102/framework-20261223/checks/OneWeight.lean#L193-L201) leaves the initial weights as arguments. Its construction trees are a different domain. Granting a product rule on firing identities would still leave the ratio open. Give each early identity weight $z>0$ and late identity weight one. Products scale the unique early history by $z^{12}$ against every all-late cover. The fair conditional signs survive every choice of $z$.

The dispatch objective is an independently stated task in the sense of D7. No source requires this task of the packet. Its original [prediction problem](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/prediction.md#L19-L37) maximizes over placements and averages only over glides. The [least favorable law](../necessity/sources/README.md) has zero flat mass.

## The physical obstruction survives private control

Give each flat $a$ units per unit active word, so $\theta=4096/(286a+4096)$. Keep the hidden leaf flip, public reads, controls and every deterministic successor fixed. The choices $a=1,512,4096$ all give the same answers to support and permitted-future tests. The residual $64U-3t^2$ is respectively positive, zero and negative. The prior [experiment](../selection/experiment.log) checks these cases against the returned sign.

This extends to **any** added private apparatus whose operation preserves $R$. If its conditional law at each $i$ is stationary and satisfies a stipulated privacy test within $i$, reweighting the whole fibres preserves these facts. Indeed the transition kernel is block diagonal. For each block the stationarity equations on both sides acquire the same factor. Even a common independent auxiliary returned in product with the word stays independent. Conditional privacy given the name takes no account of its prior.

Thus the adaptive physical constructions below admit all three laws when run on their own. Preserving the transformation, being able to intervene, returning the private law and keeping the answer private cannot by themselves force a clock **between** terminal histories. The dispatch game couples them through a common blind sender.

A response to unequal names, service frequency or clock observation can break this invariance. A controller choosing the sender distribution from a known held address would break the dispatch theorem instead. These are experiments with different permitted information.

## Three meanings of private

**At the port.** Fix which future commands and readings can be demanded, including refusals. Two internal states are indistinguishable when all these agree. In the bypass, any actor $u$ silent to $h$ obeys $T_u(x+h)=T_u(x)+h$. A silent probe cannot separate the two forms after any such word by induction. [PrivateTurn](PrivateTurn.lean) proves this, assuming the same availability. [Native compilation](native.log) gives five classes, increasing to nine with the private probe. This is the [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) question.

**In distribution.** A private snapshot can be independent of the current sign given $R$, or satisfy the stronger condition of independence from the entire word given $R$. In each case ask for the same property after the move, and if specified, the same law. Such independence by itself gives no secrecy against future access to internal trajectories.

**In exact state.** If the actual private transformation must be restored while the packet remains the last factor, [F19](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) gives
$$
C T_x=C' T_y,\qquad C'=C\ \Longrightarrow\ T_x=T_y\ \Longrightarrow\ x=y .
$$
For a nonzero profile the image of $T_x-I$ is its binary line by nondegeneracy, which determines $x$. Zero gives the identity. No pivot is possible. This holds even if the written private word may change. Moving the target into a different slot changes the equation.

## What two snapshots reveal

Suppose the private apparatus can be queried just before and just after a successful pivot on a fixed active name. Write
$$
\Delta=C^{-1}C'=T_xT_y .
$$
Allow evaluation of this relative transformation on supplied probes with full profile output. Access to both transformations and the inverse of the first suffices. This is stronger than ordinary public service.

Choose any hidden leaf $g$. Then $B(x,g)=B(y,g)=B(x,y)=1$. Consequently
$$
\boxed{\quad \Delta g=g+y,\qquad \Delta^2g=g+x.\quad}
$$
Indeed the first action adds $y$ and the next is silent. Repeating from $g+y$ first removes $y$ and then adds $x$. Two adaptive applications reconstruct both words. [Snapshots](Snapshots.lean) · [Every oriented opposite pair](packet.log).

Two are necessary in the worst case of an unknown pair. For fixed input $z$, $\Delta z-z$ can only be $0,x,y,x+y$. At one record the possibilities lie in zero and three cosets of the 256-element space of even differences. At most 769 outputs cannot identify $2\cdot256^2$ possible ordered pairs. With a known deterministic partner permutation, the first application already recovers the new word, hence the old one too.

Thus even when either snapshot alone reveals zero bits, their joint record in a deterministic perfect realization exposes all nine remaining raw bits, including the sign. The original active block loses its whole unit of defect for that observer. The actuator has a precise boundary of permitted observation.

## A three-cycle that survives arbitrary branching

Restrict the star span to the centre and leaf sums. Quotient by the even leaf differences. The three nonzero charges are the two answer colours and their sum. Opposite signs act by different transpositions on these three points. Their product is a three-cycle.

This obstruction works even for private transformations outside that span. Let $q$ be the partial three-colour map, undefined off the span or over zero, and let $A$ be its domain. For each private transformation $C$ choose one point of $C(A)$ by a fixed rule on **sets**. Define $\phi(C)$ as the colour of its inverse image under $C$.

On a positive-to-negative pivot, $C'=C T_xT_y$. The set $C(A)$ is unchanged. Inverting the two turns moves the selected colour by one step, independently of all raw ranks and the private branch. Opposite orientation subtracts one. [Catalyst.phase_shift](Catalyst.lean).

Require a permutation of raw words and $h$ equally weighted private states, with the initial product law. At a given name let $n_i$ count private states of phase $i$. A perfect reversal needs $256 n_i=256 n_{i+1}$, so $3\mid h$. Otherwise a descending edge of phase counts misses at least 256 positives and an ascending edge misses at least 256 negatives. Thus
$$
\Pr(\text{pivot}\mid v)\le 1-1/h\qquad (3\nmid h).
$$
This allows the new target and controller to depend jointly on the old ones. No fixed finite block of fair binary seeds can give a perfect independent controller.

## An invariant of an entire crossing schedule

Now allow an arbitrarily long **fixed** list of adjacent crossings. For this theorem the private factors live in the star span. Remove any factors of zero projected charge. They just exchange positions with neighboring charges upon projection. Conditional on their layout, a fixed schedule induces a fixed invertible braid on the nonzero colours.

Index those colours by $\mathbb F_3$, with answers $1,2$ and the third colour $0$. Colour zero here is a nonzero charge. On these coordinates crossing sends $(a,b)$ to $(2a-b,a)$, including when colours agree. This is linear on the colour labels.

Read lists from the target backwards and follow two differences simultaneously. Each slot now holds $u\in\mathbb F_3^2$. Adjacent steps send $(u,v)$ to $(v,2v-u)$. With empty values zero set
$$
\lambda(u::w)=u-\lambda(w),\qquad
A(u::w)=u\wedge\lambda(w)+A(w),
$$
where $u\wedge v=u_1v_2-u_2v_1$. Both are invariant. For a leading pair the preserved quantities are its difference $u-v$ and determinant $u\wedge v$. The remaining tail terms are unchanged. Induction puts the step at any position. [Reciprocity.preserved](Reciprocity.lean).

Take one unit difference of the target input with private inputs fixed. Take the other from a unit difference of the target output with private outputs fixed, running backwards. Denote their resulting target coefficients by $a,b$ in the forward and inverse directions. The two tail areas vanish. The conserved alternating sum is $(1,1)$. Comparing areas gives $b-1=1-a$.

## Fixed control cannot move the answer privately

Assume a fair sign independent of the private word before the move and a fair sign independent of the resulting private word afterwards. Every attained private word on either side admits both target colours. The target must remain in its original answer bank, meaning the union of the two colour classes at that name.

For each fixed private input the two output colours have difference $a$. If $a=1$ the sign stays, if $a=2$ it reverses, and if $a=0$ the result is constant and reverses half the inputs. The same alternatives hold backwards with $b$.

The coefficients are common throughout the layout because the projected schedule is linear. The inverse has the same actual pivot rate on the pushed-forward distribution. For a fixed layout the output layout determines the input layout by the slot permutation. Therefore the conditional forward and inverse rates coincide. But
$$
a+b=2\ \text{in }\mathbb F_3
\quad\Longrightarrow\quad
(a,b)\in\{(1,1),(0,2),(2,0)\}.
$$
Only $(1,1)$ gives equal rates. **No pivot occurs.** [Lean arithmetic and invariant](Reciprocity.lean).

This proof needs only sign privacy at each boundary, not private restoration as a written word. A branch chosen using private comparisons changes the linear map across inputs. A fully unrelated auxiliary charge space need not have this projection. The previous divisibility test still applies to a finite independent private register under its own hypotheses.

## 3. The minimum repair

Take one opposite pair at a fixed name. Write its profiles as colours $1,2$ and their sum as colour $0$. For example pair by a named hidden reversal. Any two opposite profiles span this exact [F8 plane](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F8/text.md). Use two private factors and a target. For target colour $s=\pm1$ and a private phase $j\in\mathbb F_3$ present the word
$$
(j,-j,s)\ \longmapsto\ (j+s,-j-s,-s).
$$
Use the following forward crossing schedules. Indices zero and one act on the first or last adjacent pair.

* If both private factors compare positively with the target, then $j=0$. Use $1,1,0,0$.
* If the first comparison is silent, then $j=s$. Use $1,0$.
* If the second is silent, then $j=-s$. Use $0,1$.

Substitution into the crossing formula verifies the three cases and both signs. [Passage](Passage.obl) actually braids all six registers and tests all three resulting slots. The paths are shortest forward paths to the specified tuples by [exhaustion](packet.py).

The map squares to identity. A uniform phase is uniform again given the new sign. At fixed pair the number of equally likely private states is minimal by the three-cycle. The schedules are selected by comparisons alone. For an unknown uniform phase even observing the schedule leaves both signs possible with equal probability. Revealing both private snapshots is a different observation.

## What that construction keeps private

Consider applying the same intervention repeatedly to the same opposite pair. The public schedule identifies $u=j/s$, whose next value is $-u-1$. Its whole future depends only on $u$. Negating $j$ and $s$ together leaves this trace fixed. Thus the initial fair answer remains hidden from every such schedule observation. A marked comparison to a named plane axis can break the symmetry.

For the full active bank choose the unordered pair containing the current word under a specified involution. Conditional on either sign, the unordered pair has the same law. Hence the private factors and retained pair can be independent of the sign. They are generally informative about the other eight bits. The controller may prepare this pair from the word and the named edit, or retain a split pair from the [return](../selection/README.md#where-the-december-return-supplies-a-partner). The latter selection by itself drops the flats. Neither gives an apparatus independent of the entire word at setup.

**Two private factors are necessary** in this serial model under sign privacy at both boundaries. With one, a nontrivial positive orbit on $(t,x)$ consists of $(t,x),(t+x,t),(x,t+x)$. A pivot sends the private slot from an opposite-answer profile to a sum profile, or from a sum to the old answer. The first possibility fails on another input with that same private factor and its own sign. Then the pair is silent and cannot pivot. The second leaves the private output identifying the old sign. If every input pivots this discloses the new sign too. Zero private factors cannot act.

## Returning an apparatus independent of the entire word

Now require the private actuator law to be independent of each raw input and returned independently of each raw output, at fixed $v$. Fix a deterministic permutation $x\mapsto y$ reversing all answers. With $C$ the product of private turns, F19 forces
$$
C'=C T_x T_y .
$$
The output word determines the input. Thus the private distribution must be invariant under every indicated right multiplication. Its least support is the order of their generated group, denoted here by $\Gamma$.

Each bank is an affine copy of an eight-dimensional even-difference space $E$. With one pivot as origins write them as $s+E$ and $s+g+E$. The plane spanned by $s,g$ is nondegenerate and orthogonal to $E$. The ambient probes dual to the differences are retained in the transformation equality. Allow all factors from the three nonzero plane cosets of $E$ and all their adjacent crossings.

The [group proof](Theorem.md) shows that the lower bound is **attained by actual finite words of the same length**, after common private padding. It includes the need to turn equality of products into paths of legal rewrites. The design stores one word per group element and selects a path based on the current private state and target. This is an existence theorem. It does not minimize word length or the internal clock.

Keeping the public interface to matching and terminal responses makes the internal state invisible to every subsequent public request. A fixed raw target permutation and its inverse work independently of the selected private representative. The observer permitted to inspect intermediate crossings has a larger interface.

## Nonlinear choice saves twenty bits

For arbitrary $m=\dim E$, orient the two ends of every permitted pivot from the positive to the negative bank. Choose origins on one such edge and denote the coordinates by $(w,v)$. In $E\oplus E$ span the vectors $(w,v)$ and $(w+v,w)$. Let $I$ consist of horizontal coordinates in that span. Write $2k=m-\dim I$.

The exact minimum support for this permutation is
$$
|\Gamma|=3\cdot2^{\,2m+\binom m2-k(k+1)} .
$$
With $c$ available `change` nodes for computing the next raw profile in affine coordinates, the best $k$ is $\min(\lfloor c/2\rfloor,\lfloor m/2\rfloor)$. These costs exclude acquiring the command and executing the controlled braid.

At $m=8$ every affine response, including a fixed hidden sign flip, costs $3\cdot2^{44}$ private transformations. Eight `change` nodes suffice to reach $3\cdot2^{24}=50\,331\,648$. Even a perfect pivot can therefore have profoundly different costs at the same entropy. The construction pairs coordinates by a linear map of order three on one sign half and its inverse on the other. See [the exact count](Theorem.md) and [selector bound](SelectorBound.lean).

Arbitrary branching of the **target** on the apparatus is beyond this particular permutation theorem. The three-cycle divisibility obstruction still holds. A stronger public question closes that gap for the next model.

## If the conserved transformation is observable

Let a public port read the full product $F=C T_x=C'T_y$. Suppose the private product has a common distribution $\mu$ independent of the raw word, restored in product with the updated fair word. Allow the target to depend arbitrarily on the apparatus. Require every answer to reverse.

Additionally protect the original coordinate prediction problem after disclosure of $F$ **and** the answer. Use the rich placement menu in the [loss theorem](../intrinsic/loss/README.md). At fixed $v,X$, all four triple products are known. Each nonconstant restricted character has a representative of degree one, two or four, since one can replace a singleton by the complementary pair on each of its occupied triples. The score test and character inversion therefore force uniform raw words at fixed $(v,X,F)$. This gives the same conditional law of $F$ within each sign, as in the [previous repair argument](../selection/README.md).

The two sign-conditioned laws of $F$ also agree. On the same trial $F$ is conserved while the sign reverses. The product law at the two boundaries is the same. Hence $\mu T_x$ is identical for every $x$ at this name. This forces invariance under **all** $T_xT_y$, in particular the fixed hidden reversal family. It needs at least $3\cdot2^{44}$ transformations.

Conversely that full even subgroup contains every such product. Its uniform distribution makes $F$ independent of the entire word. The fixed reversal construction reaches the bound. Thus this added observation and prediction demand erase the twenty-bit saving, even allowing arbitrary hidden branching. Simultaneous exposure of $F$ and $C$ would reveal $T_x$ and is excluded.

## Repeated service and the source of the clock

On a matching request the receiver can act on disagreement and stay on agreement. On every such branch in the full independent construction, the private product is updated by a permutation of its uniform support, with the chosen target determined without that product. Conditional on the raw inputs, requests and terminal actions, the private law remains uniform. Induction proves this for arbitrary finite service histories whose next choice has no access to private state. This is a statement about restoring an apparatus. Overwriting the answer with the requested one can lose the previous answer. Reversing that entire transaction would require retaining additional information.

The source of randomness still matters. A fixed number of fair bits cannot choose 294 names exactly because $294\nmid2^n$. Nor can it initialize a uniform phase of order three. With an explicit independent stream one can draw nine bits until the result is below 294, and then use nine fresh bits for a rank only when active. Alternatively four possible pairs of bits can be retried upon the fourth outcome to obtain a uniform phase. These procedures terminate almost surely, with no bounded worst-case duration. An auxiliary source, its access and its concealment remain supplied.

For the sign-only port the success flag at optimal service is just the name match. It is independent of the held sign. The public history must still be specified. Disclosing both the incoming answer and the decision to move would identify the previous answer by XOR. Declaring that decision hidden is an access restriction.

## 3b. Equal odds at the actual counters

On recheck [framework step 146](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6ec073851257ca2c7fc2203966d5410d72dab19/framework-20261223/CHAIN.md#L809-L820) adds a relevant constraint. If chance chooses one ready comparison at a time, positive odds read only the two comparisons, multiply along chains and are invariant under shared turns, ready comparisons are equiprobable under its transitivity hypotheses. A turn interchanges a pair with its image, so their odds are their own reciprocal. Apply this along a path of turns. The [made-kinds version](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6ec073851257ca2c7fc2203966d5410d72dab19/framework-20261223/checks/EqualOdds.lean#L87-L110) asks for closure and connectivity.

Grant equal odds in full. The crucial choice is what is ready **before** the terminal history exists. We test the following direct realization on the packet. It is a supplied scheduling interface, with no claim that step 146 chooses it.

* Present any fixed nonempty subset of the 36 counters and all indexed packets. Use the bipartite incidence matrix and its transpose as the cross blocks of a symmetric alternating comparison. Both diagonal blocks vanish. Every positive comparison is one packet hitting one presented counter. Counting both orders doubles every multiplicity.
* Select one such comparison by chance. Commit the packet to the history. Finish with any compatible history, preserving conditional sign fairness. No restart or rejection. We even allow an arbitrary routing law after the first comparison.
* At a matched active name a ready edit between the target and **any** of its three hidden leaves pivots by the star calculation. We grant the best intervention in testing the source.

With all counters ready there are 930 edges, three at each of 310 packets. The early share is $36/930=6/155$. The equal odds premise works exactly. The resulting occurrence law already misses $4/147$.

## What the first hit commits

[Incidence](Incidence.obl) evaluates the 36 comparisons for each of the 26 distinct packet profiles. The packet is early precisely when the parity of its $R$ hits differs from that of its $T$ hits. For $(x,z,c,b)$ these two bits are $(0,0),(1,0),(0,1),(1,1)$. Each alone has a collision. This is an actual `derive` on the individual packet. Identity of a packet at a chosen hit is additional information relative to the passive final record.

Write $(a,p,m,b)$ for counts of first hits requiring the early history, an aligned history, a mixed history or allowing either late kind. Restore the indexed copies. The full set of contributions per selected counter is

$$
\begin{array}{c|r|rrrr}
\text{counters}&\#&a&p&m&b\\\hline
R,S,T,\ E_{6,7,8}&30&1&0&0&1\\
E_{3,4}&2&1&1&1&0\\
E_5&1&1&1&17&0\\
E_2&1&1&269&1&0\\
E_{0,1}&2&1&269&17&0
\end{array}
$$

Indeed $012,345$ occur together, as do $015,234$. The common $678$ occurs in every flat, as do all nine packets of type $b_i$. See the [actual covers](../intrinsic/packet/README.md). For example a hit at $E_2$ can select $z_2$, any of 269 copies of $012$, or the one $234$.

Sum the selected rows and put $n=a+p+m+b$. Then
$$
U=a/n,\qquad d=|p-m+2v-b|/n,\qquad 0\le v\le b,
$$
where $v$ units of flexible flow go to aligned histories. These bounds are sharp. Within each compulsory kind, uniform completion averaged over its indicated packets spreads equally across its histories. Each flexible hit permits every late history.

## Why no fixed menu can reach the shell

Assume rational final probabilities, including any finite fair branching and almost surely terminating finite-state routing with rational transitions. For the latter, restrict to reachable transient states. Powers of their transient matrix tend to zero, so the linear absorption equations have a unique rational solution.

Here is the obstruction for the **whole** first shell. On $64U=3t^2$, $t=d^2+U\le1$, both
$$
(3nt/8)^2=3an,\qquad (3nd)^2=3n(8H-3a),\qquad H=3nt/8
$$
are integer squares in succession, since a rational square root of an integer is an integer. Also $64a\le3n$. With $J=3nd$ the first hit forces
$$
3p\le3(m+b)+J,\quad 3m\le3(p+b)+J,\quad J\le3(p+m+b).
$$
[Ready](Ready.lean) checks both square reductions and exclusions in the kernel over $31\cdot3\cdot2\cdot2\cdot3-1=1115$ nonempty multiplicity profiles. They cover all $2^{36}-1$ subsets.

There is a short explanation using the [rational parametrization](../crossing/README.md#which-rational-rim-directions-actually-realize-a-finite-law). The least two distinct denominators of positive shell $U$ are 147 and 961. In the notation there, $L=E^2/\tau$. For slope denominator at least two, $E\ge64$ and $\tau\le3$. For integral slope, even slopes give $E\ge67$, odd slopes $9,11,13$ give $L=147,961,1849$, and higher ones give $E\ge57$. Both first values are attained.

Thus $n\le930$ leaves only $U=4/147$. Just one counter profile gives this, namely $(16,540,20,12)$. Here $d\ge508/588=127/147>6/7$. Even **real** routing cannot give the December point. For other shell points rationality matters. The [independent check](panels.log) finds 81 profiles whose continuous depth interval meets the shell.

## Exact cost of the failed first comparison

For any real routing let $s$ be the worst service probability. Even with an ideal pivot the four capacities imply
$$
s\le\frac1n\min\left\{\frac a8,\frac{p+m+b}{286},
                       \frac{p+b}{269},\frac{m+b}{17}\right\}.
$$
Each term is the mass available to a group divided by its size. These are all the restrictions. The flexible flow can first cover the deficits $(269ns-p)_+$ and $(17ns-m)_+$. Their sum is at most $b$ by the last three bounds, separating the cases of zero, one or two positive deficits. Spread any surplus within the late groups. Every split can be realized by the preceding completion argument.

The exact best fixed menu gives
$$
\boxed{\ s_*=\frac{881}{259116}=\frac1{294}-\frac{17}{12696684}\ } .
$$
[Ready.upper](Ready.lean) and the kernel enumeration bound every menu. The [independent optimizer](panels.py) finds just one maximizing profile. Select 21 common counters, $E_5,E_2,E_0,E_1$. Then $(a,p,m,b)=(25,808,52,21)$ and $n=906$. Send $5/286$ of each flexible hit to the mixed group. This gives every flat $s_*$ and every active name $25/7248>s_*$. The code checks all individual cover masses.

**Smallest rejection probability.** If restarting is permitted after a failed attempt and the accepted output must serve optimally, every name must get the same accepted mass per attempt. Thus at most $294s_*$ can be kept. At this optimum discard only an early output, with conditional probability $51/3575$. The minimum total rejection probability is $17/43186$. This counts one fixed-menu trial at a time. Repeating changes the one-attempt cost and the observed clock.

## The minimum preliminary choice

Allow one preliminary uniform choice of $q$ slots, each specifying a fixed nonempty subset of counters, with repetitions allowed. Then choose one hit by equal odds and keep it. Permit any compatible completion as above. Keep the original minimax objective. **Four slots are necessary and sufficient to reach its unrestricted optimum.** This counts equiprobable choices at the preliminary stage alone.

In the order of the five counter groups displayed earlier, use the selection sizes
$$
(7,0,0,0,2),\quad(15,0,0,1,1),\quad
(15,0,0,1,1),\quad(9,0,1,1,0).
$$
Their hit counts are $(9,538,34,7)$, twice $(17,538,18,15)$ and $(11,270,18,9)$. In each slot split the flexible hits with fraction $87/149$ to mixed. Spread evenly within each group. The mean early fraction is $4/147$, the mean flexible fraction is $149/6468$, and mixed needs $29/2156$ beyond its compulsory share. Hence every flat and every active name has probability $1/294$. A different split of one half preserves $U$ and misses the shell.

For necessity divide each profile by its own total. Index them by the resulting early fraction. Enumerate nondecreasing prefixes of length $q-1$ and fetch every last profile with early fraction $4q/147$ minus the prefix sum, enforcing the same order. This exhausts the possibilities. For $q=1,2,3$ exactly $1,6,7$ multisets survive. Each sends too much compulsory mass to at least one late group. [Exact proof by enumeration](panels.py).

The fractions above certify **attainability**. Uniformity over terminal names and pivotality follow from optimal service once the guarantee is attainable. Equal odds alone select neither the menus nor the routing. Every rational split can use repeated independent fair choices with rejection of unused random codes before making that internal choice. The selected first hit is always retained. This requires a source of those comparisons.


## 4. The next irreducible reduction

The foundational question has two precise answers.

**Can an independent operation enforce the December identity?** Yes. Optimal blind service for one binary comparison is equivalent to it. The resource can be an effective star turn. Under full ordered-product preservation one can instead use adaptive private crossings with a returned distribution. Exact restoration, a fixed schedule in the charge model or independent bounded fair binary memory each fail under the hypotheses proved above.

**Must Obelisk perform that operation?** No. The same actual apparatus, available words and public answers work on both sides of the crossing. Every requirement invariant under reweighting complete name fibres, including privacy and reversibility within them, admits these countermodels. Even the independent task changes the optimal weights when extended to the next unresolved question.

Even the new equal-odds result concerns the ready menu. No fixed counter menu reaches the December point. Four equiprobable preliminary slots suffice with compatible routing.

The physical issue is now a specific choice of public access and objective. Does an actual source have to serve every possible receiver blindly on one clock, with exactly one unresolved answer, at optimal worst-case rate? And which actuator snapshots are accessible to that receiver? If both are available through relative transformation queries, the private solution fails by direct reconstruction. The geometry alone cannot supply the missing restriction.

[Group proof](Theorem.md) · [Checks and sources](Replay.md) · [Original atlas](../atlas/Obelisk-atlas.pdf)
