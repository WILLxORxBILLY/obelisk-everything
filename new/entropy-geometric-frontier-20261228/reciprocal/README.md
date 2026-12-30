# 17 · Does Obelisk require blind reciprocal service?

[Reading copy](Report.pdf) · [Offline atlas](atlas/Atlas.html) · [Static plates](atlas/Plates.pdf) · [Verification](Replay.md) · [Preceding study](../enact/README.md)

## 1. What is forced

**The service objective is independent of the cited obligations.** There is an exact operational substitute. Hold the same receiver for two fresh requests. Ask a single question.

> After an address hit, is the chance of another address hit at most the chance of a successful reply after an address miss?

That weak inequality is sufficient and necessary for the unrestricted optimum. There is no target probability, chosen name, comparison with another policy or order over possible moves in the question. It can be read on a completed trace. All requested moves are those of the [existing dispatch](../enact/Dispatch.obl).

The proof shows why a previous match might help. It favours more common addresses. In addition, after a miss the next request can reach its address and still be blocked. **These effects have the same sign.** The test rules out both at once. With positive support it forces every active word to pivot and every name to have mass $1/294$. The counted point follows. Applying the test to the set of all possible continuations as a *pathwise* equality would be incorrect.

This is a reduction of the extra premise, with a uniqueness theorem for a specified one-bit observation class. The register supplies neither that premise nor an imperative to optimize. Under any one fixed equal-odds counter menu in section 2.2 the condition is even impossible. With four supplied slots one can meet it or violate it.

The same distinction persists over time. Ordinary reciprocal service leaves name masses unchanged. Repeated conditioning on address mismatches has a unique attracting positive law. Conditioning on failed service instead can attract an incorrect law. A single fresh stream also gives the counted weights exactly among receivers waiting through a first name hit. The incoming law stays free. Sections 4.3–4.5 prove this and an equivalent test comparing sustained replies with first-attempt hits.

### 1.1 The formulation at the Fork

Use the [algorithm, steps 0–10](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1d0cc87f79ae78a1c7ab60a92695bef7c55ef0e8/algorithm-20261223/ALGORITHM.md#L1225-L1267). The reconstructed [December return](../fork/README.md), [actual covers](../intrinsic/packet/README.md) and [enact study](../enact/README.md) fix the following formulation.

* **Cases.** There are 269 positive aligned and 17 negative mixed singleton names. On the early history keep the three parities on $z_j,z_{j+3},z_{j+6}$ for $j=0,1,2$. Each of the eight names has 512 completions of the twelve signs. At signed sum $W$, $X=(-1)^{W/2}$ reads total minus parity. The three other leaves are hidden. A hidden reversal pairs the 256 signs of each polarity. There are 4,382 public raw states. Include any declared private state in the held case $x$.
* **Readings.** Grant these names $R$, beyond the passive vector of 36 unit hits. Let $p_i>0$ be the incoming mass at $i$, summing to one. Grant fair independent early signs given the early history and fixed allocation. Thus each varying name has a common mass $b$ and fair sign. The flat masses and the early share are open.
* **Task and admitted actions.** The guest is blind to the held state. At an address hit, keep on agreement and attempt the already prescribed name-preserving map $S$ on disagreement. Count a success exactly when the address matches and the resulting sign is the request. Keep on a miss. A tick is one offered request. No actuator is synthesized by the diagnostic.
* **Observation cost.** Use the first address flag and the second status, distinguishing miss, blocked and served. Count output bits, then distinct `change` gates with those status bits supplied. Probability is adjacent mathematics. The programs certify the observation and collisions. They do not draw a law.

For any held state, let $s(x)$ denote its chance of success in one tick. On a flat $s(x)=p_i$. On a varying name $s(x)=p_i$ if it pivots, and $p_i/2$ otherwise. Therefore $\min_x s(x)\le\min_i p_i\le1/294$. Equality throughout requires equal masses and reversal on every varying state. Both suffice, and a hidden leaf realizes the reversal in the public star.

### 1.2 Two live arrivals give a positive decomposition

Let $\rho_i>0$ be any initial receiver name law with positive conditional mass on every admitted held state. Use independent guests of law $p$, independent of that receiver. Denote the two address flags by $A,B$ and the second success by $Y\le B$. The actual intervening move can change the held state on the first hit. Its address must stay fixed. On a first miss it suffices that the second loss at that name has the same conditional mean as at preparation.

Let $\ell_i=E[p_i-s(x)\mid i]$ be the blocked probability at $i$, including the probability of reaching $i$. Put
$$
\alpha=\sum_i\rho_i p_i,\quad z=\sum_i\rho_i p_i^2,\quad
L_0=\sum_i\rho_i(1-p_i)\ell_i .
$$
Read the following bit after the second dispatch, using XOR and AND.
$$
K=Y\oplus\big(A\land(B\oplus Y)\big).
$$
It is $B$ after a hit and $Y$ after a miss. Hence $AK=AB$ and $\Pr(AK=1)=z$. Also $E K=\alpha-L_0=:\kappa$. These follow by conditioning on the initial name. For example after the first miss at $i$ the service contribution is $\rho_i(1-p_i)(p_i-\ell_i)$. No claim of independent successes has been used.

**Theorem.** The two-bit table has determinant
$$
\boxed{\Delta=z-\alpha\kappa
=\sum_i\rho_i\left[(p_i-\alpha)^2+\alpha(1-p_i)\ell_i\right].}
$$
Consequently
$$
\Pr(B=1\mid A=1)-\Pr(Y=1\mid A=0)
=\frac{\Delta}{\alpha(1-\alpha)}\ge0.
$$
Expansion proves the first equality. For the second, subtract $(\kappa-z)/(1-\alpha)$ from $z/\alpha$. Since $0<\alpha,p_i<1$, a nonpositive contrast forces each square and each loss to vanish. Normalization determines the common mass. Full support promotes zero average loss to pointwise reversal. Conversely the unrestricted optimum makes both terms vanish. [General receiver proof](Redraw.lean) · [Statewise link](Feedback.lean) · [Contrast](Probe.lean)

### 1.3 The operator, the crossing and its limits

On the population law, $T=M_X$, $P=E[\cdot\mid R]$, $J=2P-I$, $m_i=E[X\mid i]$ and $\delta_i=1-m_i^2$. With $L=(I-P)TP$,
$$
D=PT(I-P)TP=L^*L,\qquad D|_{\operatorname{ran}P}=M_\delta.
$$
On each varying minimal block the sign and the constant are orthogonal, $T$ swaps them and $J$ negates the sign. Thus $JT$ is a quarter turn. For fresh coincidence $Gf=p_i Pf$ and $C=\sum p_i^2$, the [criterion](../enact/Criterion.lean) gives
$$
\Delta=0\iff X\circ S=(2G/C-I)X .
$$
Indeed on flats the latter forces $p_i=C$, on varying names it forces reversal. The common $b$ and $\sum p_i(p_i-C)=0$ finish the converse. Here $C$ uses the incoming population even if $\rho\ne p$. The pullback of a measure-preserving pivot involution realizes $J$ on the minimal comparison space. The physical move and $JT$ play different roles.

At zero contrast, $d=|EX|=6/7$, $U=E\delta=4/147$, $V=\operatorname{Var}m=5/21$, $r^2=d^2+U=16/21$. Raw weights are $1/294$ and $1/150528$. For $k=4/\sqrt3$,
$$
4k^2(r^2-d^2)=r^4,\qquad
E[(16/3)\mathbf1_{\rm pivot}]=(r^2/2)^2.
$$
The local derivative of the prescribed intervention equals $\delta$ pointwise. At these same weights the idle move has derivative zero with the identical counted crossing. This distinguishes a population equality from an event.

The [December mean and gate](../fork/README.md#inverting-the-return-on-the-same-law) on two independent roots with independent conditional replicas give $M=r^2/2=8/21$ and $Z=U^2/4=4/21609$. Those measurements survive the idle counterexample. The new program also uses the **tied** evaluation $out(a,b,a,b,1,1)=[a=b]$ to check a reply. That intervention is a different use of the same reconstructed circuit.

### 1.4 What the coordinates remember

In the [original cell](../Geometry.md) put $h=1-d$ and $s=\sqrt{r^2-d^2}$. At fixed azimuth the positive domain is $0<d\le r\le1$. The two cone feet are $(d,h)$ and $(r,1-r)$. At fixed depth $s\,ds=r\,dr$. The wall $r=1$ maps to $s^2+d^2=1$. There the spherical area element $s\sqrt{1+(ds/dd)^2}\,|dd|\,d\theta$ equals $|dd|\,d\theta$ away from the pole, hence the cylinder and sphere agree in area. This geometric equality contains no probability assignment to the indexed covers.

For $g(u)=h_2((1-u)/2)$, the spectral entropy is $g(r)$ and the axial entropy is $g(d)$. On the closure they peak respectively at the centre and throughout the top disk $d=0$. The top equilibrium circle $r^2=1/2$ balances the two variances $U=V$ at total variance one. It lies away from the counted point. Conditional entropy $E g(m_i)$ equals $U$ bits for this forced-or-balanced packet only. Its one-bit maximum requires balance everywhere. Joint entropy adds $H(R)$. The aggregate chart still fails the [literal compression test](../fork/README.md#when-is-the-chart-a-literal-compression) at the counted point since $E[m\delta]=0\ne dU$.

**Quantitative version.** For each name
$$
|p_i-\alpha|\le\sqrt{\Delta/\rho_i},\qquad
\Pr(\text{nonpivot}\mid i)\le
\frac{2\Delta}{\alpha\rho_i(1-p_i)p_i}
$$
with the second bound on varying names. Keep just the corresponding term of the decomposition. At equal name masses for both sides, with $h_0$ equally weighted private states per active raw word and $B_0$ bad active atoms, the determinant is exactly
$$
\Delta=\frac{293 B_0}{1024\cdot294^4 h_0}.
$$
This is an equality for the specified defect count. Arbitrarily small atom weights preclude a uniform approximate test of universal reversal.

## 2. What is supplied

[Decision 6](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md) separates execution and selection. [Decision 7](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) admits additional constructions, operational requirements and stated assumptions. Its external recovery judgment asks whether a reading determines an answer. It supplies no obligation to publish a flag or make one useless.

* [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) gives $T_a x=x+B(a,x)a$. In the public star $B(x,y)=[X(x)\ne X(y)]$. Every effective single turn inside that bank pivots since $B(x,T_a x)=1$. If every disagreement must enact such a turn, idle service is excluded. This extra requirement still leaves weights open. Allowing two distinct hidden edits permits real motion with no sign change.
* [F19](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F19/text.md) preserves ordered product at a crossing. It supplies an identity conditional on an interaction. Its private obstruction is below.
* [F20](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) makes a trace ordered. Both an empty internal trace and permitted extensions have semantics. The registered law does not turn all histories into equiprobable arrivals.
* [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) compares every common admitted suffix, with availability retained. Even at optimal service, take two different held names and supply a common next guest matching just the first. The hit flags differ. Either retain that distinction for this question or lose sufficiency. F21 neither identifies the two histories nor demands equality in law across prior hit and miss.

Thus each model below can keep the entire legal history for recovery. Nothing must be discarded. A test that mandates a particular coarse record, an intervention or a probabilistic invariance is additional. These are countermodels to entailment under the stated obligations, with explicit experimental assumptions.

### 2.1 What equal odds actually enforces

Grant [Claude step 146](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0f651d04116610799c27e762943cd75a79d460eb/framework-20261223/CHAIN.md#L809-L824) and [HowReadily](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0f651d04116610799c27e762943cd75a79d460eb/framework-20261223/checks/HowReadily.lean#L136-L151). If chance picks one ready comparison, the stipulated positive, compositional, pair-local and turn-invariant odds are even. A turn exchanges a comparison with its image, so their odds equal their reciprocal. Transitivity finishes the argument. This fixes a law **on the ready set**. It leaves the choice to use chance, the presented menu and the map from acts into completed records to the formulation.

Use the [36-counter packet interface](../enact/README.md#3b-equal-odds-at-the-actual-counters). Present all viable unused indexed packets and uncovered counters. A packet is viable if it extends the committed hits to some actual cover. Pick a positive incidence at equal odds, commit its entire packet and repeat until complete. Every viable packet has exactly three available legs. Counting both orientations doubles each multiplicity.

Of 310 packets, twelve require the early history. Its probability is $36/930=6/155$. The other 298 commit a late history. Among them ten are common, the nine $b_i$ and $678$. Until a deciding packet appears these are disjoint from all 288 deciders. There are 270 aligned deciders (269 copies of $012$ and one $345$) and 18 mixed (17 copies of $015$ and one $234$). Conditional on late, the first decider is uniform among the 288 by exchangeability, giving $15/16$ aligned. Within a class the copies are symmetric. Thus per name, in aligned, mixed and varying order,
$$
p=\left(447/133424,\quad149/42160,\quad3/620\right).
$$
Every name is positive. Grant even perfect actuation. The worst success is $447/133424$, below $1/294$. This counterexample uses the retained-hit completion interface. Admissibility by viability is supplied. It is distinct from the growing process retaining every thing.

For D7 determinism a finite input tape can hold uniform ranks from $0$ to $\operatorname{lcm}(1,\ldots,930)-1$ per step. Read each residue against a fixed ordering of the currently ready incidences. Twelve steps suffice, each rank is consumed once. This realizes the existing chance experiment with explicit input and no tie ambiguity. The uniform tape and fresh sign inputs are supplies. Equal odds refer to the law before that rank is revealed. There is no autonomous random command in `.obl`.

### 2.2 The same first acts permit different futures

Write $(a,p_+,p_-,f)$ for the numbers of early, forced aligned, forced mixed and flexible hits. The [fixed-menu certificate](../enact/Ready.lean) and [indexed enumeration](../enact/panels.log) give the sharp fixed-menu ceiling $881/259116$, a deficit $17/12696684$. The witness has counts $(25,808,52,21)$ with $5/286$ of flexible hits going to mixed. No fixed nonempty menu reaches the rational positive counted shell with compatible completion.

Four equiprobable slots suffice, with counts
$$
(9,538,34,7),\quad (17,538,18,15)\ \text{twice},\quad
(11,270,18,9).
$$
Their average early probability is $4/147$, their flexible share $149/6468$. After compulsory hits the mixed deficit is $29/2156$. The necessary average fraction of flexible flow to mixed is therefore $87/149$. Using that fraction at each slot with symmetric completion attains the unrestricted law. The [lower bound](../enact/README.md#the-minimum-preliminary-choice) exhausts one, two and three equiprobable slots under this interface. It counts preliminary slots, with repetitions allowed.

**Same slots, different lawful completion.** Keep every first hit and split flexible traffic in half. Per name one gets
$$
\left(11861/3479784,\quad241/73304,\quad1/294\right).
$$
Now $U=4/147$ but $d=5569/6468$ and the shell fails. Both routes use compatible completions, with the routing distribution explicitly supplied. The stronger demand that every subsequent viable incidence be equiprobable restricts this freedom. With all counters initially ready it gives the preceding counterexample itself.

**Same preparation, different intervention.** Keep the four-slot target law but hold on a disagreement. The floor is $1/588$. Requiring an internal nontrivial trace alone does not suffice in the star, since two hidden edits can also fail. If the permitted schedule consists of one mandatory effective public turn on every disagreement, this example is excluded, but the all-ready counterexample remains. A deterministic rule with an explicit seed, a common record and positive opportunity at every name do not imply the service condition.

### 2.3 What private return permits

In the serial F19 formulation let $C_0,C_1$ denote the private transformation products before and after a target $x$ becomes $y$. Product conservation forces
$$
C_0T_x=C_1T_y,\qquad C_0^{-1}C_1=T_xT_y.
$$
If the exact private transformation returns, $T_x=T_y$. Then $T_y x=T_x x=x$. An opposite pair compares positively, so this is impossible on a pivot. Exact restoration therefore excludes the optimum. The [fixed braid obstruction](../enact/README.md#fixed-control-cannot-move-the-answer-privately) also applies with sign-independent private words at both ends under the stated charge hypotheses.

Now fix an opposite pair. With target colour $s=1,2$ and a uniform private phase $j$ independent of the sign given that pair, the [three-phase construction](../enact/README.md#3-the-minimum-repair) realizes
$$
(j,-j,s)\longmapsto(j+s,-j-s,-s)\pmod 3.
$$
For $j/s=0,1,2$ the words are respectively $1100,10,01$. Each digit applies $(u,v)\mapsto(2u-v,u)$ on the indicated adjacent slots. This restores the private phase law. The exact controller is inherited unchanged. It can accompany the successful and the nonuniform sources alike.

One endpoint alone hides the initial fair sign. Simultaneous negation preserves the full repeated schedule, since $j/s$ updates to $-j/s-1$. Both phases together reveal $s$ by subtraction. With access to the relative transformation and a probe $g$ comparing positively to both opposite words, its first and second evaluations give $g+y$ and $g+x$. Hence two applications recover both words. This is stronger access than the schedule. A pair-dependent initialization hides the sign but can disclose the other bits. For the entire-word independence requirement the support is governed by the [larger transformation group](../enact/Theorem.md). Neither privacy contract selects name masses.

[Witness.obl](Witness.obl) replays all six start states. Joint endpoint observations recover the sign. Restricted observations have concrete collisions. The [interactive auditor](atlas/Atlas.html#phase) distinguishes access to the complete path from the selected public disclosure.

### 2.4 Even uniform generated kinds cannot do the job directly

There is a stronger possible objection. Perhaps [uniform growth of kinds](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0f651d04116610799c27e762943cd75a79d460eb/framework-20261223/CHAIN.md#L750-L764) supplies the missing distribution without a first-hit history. Grant that limiting theorem on its own retained, connected frame. The [count and proof](Kind.md) on the actual all-counter incidence give binary rank 24, a 48-dimensional profile space, and
$$
K_0=2^{23}(2^{24}-1),\qquad D_+=2^{23}(2^{23}-1)
$$
generated kinds and positive partners per kind respectively. The asymptotic ready ordered pair law is uniform on $K_0D_+$ pairs, since used pairs are at most linear in the population while potential pairs are quadratic.

Each of $K_0$ and $K_0D_+$ contains only one factor of seven. Neither a fixed total read of a single kind nor one of a positive interacting pair can realize uniform masses or $4/147$. Bounded independent fair-bit decorations cannot help. The odd denominator argument in the appendix rules out **every rational positive point on the first counted shell** when the observed active share equals $U$ and depth is rational. This is an impossibility even with arbitrary deterministic decoding. It says nothing against more observations or a history-dependent read. In fact $294\cdot512$ divides $K_0^2$.

For unrestricted partitions of $n$ equally likely atoms, the best possible minimum class share is $\lfloor n/294\rfloor/n$ by the pigeonhole principle and nearly equal classes. With perfect matched service the deficits for a kind and a positive pair are respectively
$$
1/328387453255680,\qquad 1/69324629803769770442741514240.
$$
These bounds concern the partition question alone. The extra packet constraints could cost more. [Steps 148–158](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0f651d04116610799c27e762943cd75a79d460eb/framework-20261223/CHAIN.md#L828-L940) also distinguish acts, rounds, counting runs, a possibly explosive external clock and a supplied homogeneous infinite net. None requires a map from those observations to the terminal packet names.

## 3. The minimum repair

**Logical strength.** Fix the preparation and observation assumptions of sections 1.1–1.2, including positive support. Any further obligation sufficient for the unrestricted guarantee implies the displayed two-tick test, since optimal service passes it. Conversely that test suffices. Thus it is weakest in the implication order on this class, up to equivalence. This is a statement about strength. It supplies no unique reason to demand it. In particular, the hypotheses include the availability of independent second requests.

There is also a version needing no composite report. Require simply that the next **successful reply after a miss** be at least as likely as an ordinary first **address hit**. Indeed
$$
\Pr(A=1)-\Pr(Y=1\mid A=0)
=\frac{\operatorname{Var}_\rho(p_i)+L_0}{1-\alpha}.
$$
This is the same zero test, with another positive coefficient. It uses a marginal as reference. It asks that following a miss the service process lose no opportunity relative to ordinary address reachability. Neither statistic chooses an act. Both can be false.

**Stripping assumptions.**

* Drop full receiver support. A defect at an omitted word is invisible. A held law supported exclusively on one flat even passes at arbitrary positive incoming masses. Zero arrival mass also makes some failure questions vacuous. With $\rho=p$ one may be uniform only on a strict subpopulation.
* Drop fresh independence. For the nonuniform all-ready law, place the names on consecutive intervals of their probabilities in a unit circle. Use a uniform point for the first address and its antipode for the second, independently of the receiver, with fresh fair conditional signs. All intervals are shorter than a semicircle. Both margins are correct but $AB=0$ always. The weak inequality passes strictly despite suboptimal service.
* Redraw the receiver independently between ticks. With perfect pivots the two flags are independent for **any** law. Allow a hidden repair of the held state after a miss and a defect at initial preparation may also evade the test. For example move a bad state to a good one in its own name after each miss, with all masses equal. This is a change to the hold rule.
* Without fair active signs, a nonpivot's loss is the probability of the opposite sign at that name. Positivity of both signs still detects it. The common active mass, the raw ratio and the balanced geometry then need separate justification.

### 3.1 A sharp uniqueness theorem for a single disclosure

Keep only $A$ and one Boolean report computed from $A$ and the second status. Ask for a fixed truth table such that **nonpositive covariance** with $A$ is equivalent to the optimum for all the admitted laws and maps. The test uses no numerical target or auxiliary marginal reference. The rows for $A=0,1$ and columns for miss, blocked and served are
$$
\begin{pmatrix}a&b&c\\d&e&f\end{pmatrix}.
$$
Among the 64 tables exactly one works.

1. At the optimum the covariance must be zero. Strict negativity would persist on nearby nonuniform positive perfect laws by continuity. For example transfer a small mass between two aligned flats. With perfect service and equal names, the two rows must then satisfy $293a+c=293d+f$, giving $a=d,c=f$.
2. On a nonuniform perfect law the covariance is now $(c-a)\operatorname{Var}_\rho(p_i)$. Exclusion requires $c>a$.
3. With uniform names and the idle actuator the second status is independent of $A$ and blocking has positive probability. Exclusion then requires $e>b$.

Thus the two rows are exactly $001$ and $011$. Section 1 proves sufficiency. This derivation uses the full positive family. For the opposite covariance convention complement the report. A constant report cannot discriminate. With $A,B,Y$ given, one `change` suffices. On the face $Y=0$ the report is $A\land B$, so no affine expression suffices. [Probe.lean](Probe.lean) checks the finite uniqueness implication, the affine impossibility and the diagonal wiring.

[Feedback.obl](Feedback.obl) applies `covers` to the reachable status types. Removing $A$, $B$ or $Y$ gives collisions $(9,25)$, $(16,25)$ and $(8,9)$ in the five-bit ordering. All six statuses occur across the admitted models. Given the three flags, `derive` returns a one-gate formula. No assertion of minimality across arbitrary instruments, other inequalities, or preset numerical rates is needed.

### 3.2 Where the missing association goes

In [hidden-return, report 01](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c74024b8a0eddb84790939ca2e4752069780094c/new/hidden-return/REPORT-01.md#L100-L112) the association of a past bit with a returned bit governs prediction and a conditional resampling cycle. Here the **induced** table of $(A,K)$ is
$$
\begin{pmatrix}
1-\alpha-\kappa+z&\kappa-z\\
\alpha-z&z
\end{pmatrix}.
$$
The gate $AK=AB$ measures its joint entry independently of the actuator. Only the margin $\kappa$ changes when a block is introduced at fixed preparations. There is no imported example prior. Arbitrary tables with those margins have a free association, but our product experiment forces its sign. When $\rho=p$ and the cardinality is known, the numerical conditions $\alpha=1/294$ and $\kappa=\alpha$ would themselves suffice. The operational test avoids those prescribed numbers.

For the signed report $1-2K$ the gain in explained variance from learning $A$ is
$$
\frac{4\Delta^2}{\alpha(1-\alpha)}.
$$
Both report outcomes have positive probability because $z>0$ and $\kappa\le\alpha<1$. Under the separately declared redraw $K\to A\to K'$ using the two conditional rows from this very table, the difference of the return probabilities of 1 is
$$
\lambda_K=\frac{\Delta^2}{\alpha(1-\alpha)\kappa(1-\kappa)} .
$$
This follows by multiplying the differences of the two conditional probabilities in each direction. Marginal preservation gives the $n$-cycle contrast $\lambda_K^n$. Thus **one redraw erases all dependence on the starting report exactly at optimal service**. The sign of the underlying association is fixed before squaring. [Redraw.lean](Redraw.lean) checks the factor and the zero criterion.

In contrast the sign-to-name-to-sign cycle retains $\lambda_X=V/(1-d^2)=35/39$ at that same point. Its redraw changes a sign with probability $U/2$, while perfect intervention changes it with probability $U$. The [projection proof](Runs.md#4-what-hidden-return-can-tell-us-about-the-law) also exhibits seven free directions with only name and sign margins, and a transfer between two aligned flats that preserves every equilibrium sign-chain statistic while halving the service floor.

### 3.3 If the address is hidden

An honest failure mode of a weaker proposal is **perfectly memoryless service at the wrong rate**. Hold on every request. Give each flat mass $1/302$ and each varying name mass $2/302$. Each active raw word has $1/(151\cdot512)$ and the flat to raw ratio is 256. Every held state succeeds independently at rate $1/302$ for the entire future. All names have equal success probability. No correction occurs. The law is stationary even with the full raw receiver retained. At the correct masses with the same idle actuator the worst rate is only $1/588$.

There is a second, sharp way to resolve this ambiguity if the **initial name** remains available. Take a deterministic name-preserving map with no fresh internal randomness on calls. Retain its full resulting state. Test the whole binary flag distribution through $n$ ticks at each initial name for a common independent Bernoulli law of unknown parameter. Also require a witness of one successful correction on disagreement.

If one varying bank has fewer than $2^n$ possible initial states, these conditions force the optimum. In particular ten ticks suffice on the unaugmented 512-word banks. Nine can fail even with a permutation. The [full proof and construction](Runs.md) invert the triangular observation law at each call depth and fit a balanced cyclic sequence to the actual 4,096 words. The disguise has name masses $3/890,3/890,4/890$ by class and common observed rate $3/890$ through nine ticks. At ten ticks the population all-success probability falls short by $32/890^{11}$.

The sharpness is for this distributional test on the specified permutation class. A single observed streak is insufficient. The separate uninterrupted-run test uses $q=b/2$, a deterministic persistence bound $L$ and the moments through $2L$. Additional private memory can delay detection. These distinctions matter if the controller itself is retained.

## 4. The next irreducible reduction

**Can the original process reach the optimum on its own?** Under the name-preserving service dynamics it cannot correct a wrong occurrence law. The invariant is stronger than stationarity. Each held name is constant along its entire path. If both parties enact reciprocal changes within their own names, even the multiset of names is unchanged. A swap only permutes it. Randomizing the order or elapsed time of these actions cannot change this pathwise invariant.

For an explicit live clock take one independent incoming occurrence per tick. At a varying held name of mass $b$ and a prescribed opposite-pair involution, the two held words follow
$$
\begin{pmatrix}1-b/2&b/2\\b/2&1-b/2\end{pmatrix}.
$$
A mismatch or agreement holds and a disagreement calls the pivot. The two eigenvalues are $1,1-b$. Hence sign contrast in a pair decays as $(1-b)^n$ while arbitrary allocations among pairs and names persist. For the three-phase controller each call is also an involution on $(j,s)$ since $(j+s)+(-s)=j$. The same analysis holds within each augmented two-state orbit. Idle service has the identity kernel. With two fixed partners and synchronous reciprocal correction, unlike signs simply exchange on an address match. Repetition can then be periodic. The one-guest clock is a substantive choice.

There is another useful check. With $\rho=p$ the expected wait to the first name match is always $\sum_i p_i/p_i=294$, even for unequal masses. The time to first success dominates that time. It has equal expectation exactly if no first matched request can fail, since all held states have positive mass and misses hold. Even this complete no-delay condition forces only the actuator. The first waiting-time identity cannot supply the weights.

### 4.1 A contraction if the clock is changed

Ask about the **conditional population** of an endpoint after two independent draws from the same law disagree on their names. To repeat this operation, both draws must be independent copies from the last conditional population. No dispatch is changed. One generation of this analysis is distinct from one more request to the original receiver.

For $N\ge 2$ names and $C=\sum p_i^2$, the two conditional laws given mismatch and match are respectively
$$
F_i=\frac{p_i(1-p_i)}{1-C},\qquad H_i=\frac{p_i^2}{C},
\qquad (1-C)F_i+CH_i=p_i .
$$
The mixture identity explains why the effect disappears on the ordinary clock. The same formulas within a name preserve its conditional distribution. A zero mass stays zero. With positive masses the order is preserved by $F$ since
$$
(1-C)(F_i-F_j)=(p_i-p_j)(1-p_i-p_j)
$$
for distinct names. Write $m=\min p_i$, $M_*=\max p_i$, $R_*=M_*/m-1$. Direct division gives
$$
R_*'=R_*\left(1-\frac{M_*}{1-m}\right)
\le R_*\,\frac{N-2}{N-1}.
$$
Indeed $1-m\le(N-1)M_*$. Equality at each generation is attained by one smaller name and $N-1$ tied largest names. This is possible with one exceptional flat in the packet. The bound iterates, and each coordinate differs from $1/N$ by at most $R_*/N$. The tangent multiplier at uniformity is also $(N-2)/(N-1)$ by differentiating on $\sum dp_i=0$. The unique interior fixed point attracts every positive preparation. For 294 names the sharp factor is $292/293$. A good actuator remains necessary.

By contrast the match branch squares every ratio. At generation $n$ the law is proportional to $p_i^{2^n}$, converging to equal mass on the original maximizers alone. Uniformity is unstable, with tangent multiplier two. [Drift.lean](Drift.lean) · [Two independent clock series](atlas/clocks.json)

### 4.2 Which limit is actually observed?

* Conditioning repeatedly on **failed replies** with the idle actuator is the mismatch recurrence on the 302 attained $(R,X)$ cells, since service then means precisely cell agreement. With fair conditional signs and positive masses it converges at sharp factor $300/301$ to the wrong law of section 3.3. Its active share is $8/151$. Calibration by failures has changed the objects being equalized.
* Keep the arrival law fixed instead and watch a receiver initially drawn from $p$ survive $n$ consecutive address misses. Its posterior weight is proportional to $p_i(1-p_i)^n$. It concentrates on the original minimizers. This experiment also supplies no universal equilibration.
* On the sign and record projection clock, stationarity is built from the chosen joint distribution itself. Iterating the conditional redraw recovers that prior. The two-bit report has the separate memory factor of section 3.2. Neither analysis executes a new selection.

**Latest rounds test.** [Step 162](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e360ec34212473a848da9a5ce19248a8e7a0676f/framework-20261223/CHAIN.md#L962-L975) strengthens the uniform-kind premise of section 2.4. The actual profile frame meets the [EveryRound hypotheses](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e360ec34212473a848da9a5ce19248a8e7a0676f/framework-20261223/checks/EveryRound.lean#L575-L605). Its initial incidence graph is connected, and each new positive sum is adjacent to both makers, so the generated set stays joined. Silence fails to be transitive already on $E_0,E_1,z_0$. Indeed $E_0$ and $E_1$ are silent, as are $E_1$ and $z_0$, but $E_0$ hits $z_0$.

Thus the cited theorem gives equal limiting shares for the all-retained round schedule as well. Positive pair counts have the same product limit in this model. Earlier used pairs number at most the current population and that population grows without bound, since a new positive sum meets a parent and makes a further fresh pair. The one-kind and positive-pair exclusions survive this strengthening. There is still a supplied beat and a choice of what is read at that beat.

**Delayed inquiry.** For the [separate observation problem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d75782c440fa0a946f8f545b700b55d2266d6fb7/new/hidden-return/02/STABILITY.md#L3-L16), the difference of the induced table from the product of its margins is $\Delta$ times the alternating two-by-two array with positive diagonal. Its total variation is $2\Delta$. Keep the original $A$ and run $n$ independent conditional cycles from $K$, using fresh intermediate bits. The contrast is multiplied by $\lambda_K^n$, so the total variation at lag $n$ is exactly $2\Delta\lambda_K^n$. This is loss on a specified observation protocol. It leaves the underlying service experiment unchanged.

### 4.3 A single-stream clock that gives the raw ratio

There is a stronger positive result. It requires no recursion over conditional populations. It does require a precise convention for when a receiver starts and when an observation counts.

Parse one independent occurrence stream in order. The first word of a block is the receiver. Count the subsequent guest attempts through and **including** the first matching name. The following fresh word starts the next block. Keep the receiver on misses, as before. Count guest ticks, excluding the separate receiver initialization. Every word is consumed once. This is an analysis of a supplied sequence of fresh starts, with no rejection, feedback choice of guest or new actuator. It differs from keeping one receiver forever.

**Occupation theorem.** Write $T_M$ for the number of attempts in a block. Conditional on the receiver name $i$, it is geometric with parameter $p_i$. Thus
$$
E T_M=N,\qquad
\Pr_{\rm tick}(R=i)=\frac{p_i E[T_M\mid i]}{E T_M}
=\frac1N.
$$
Indeed the finite blocks are independent and identically distributed by independence of fresh tails. The strong law applied to accumulated attempts and to attempts at $i$ gives the ratio almost surely. The unfinished block is negligible since the tail is bounded by $(1-\min p_i)^t$, summable at any linearly growing cutoff. A particular starting word at $i$ has the same conditional duration as every other word there. Hence at pre-attempt observations the conditional raw law is unchanged.

On the actual fair packet this gives the full $512$ to one ratio, $d=6/7$, $U=4/147$ and the counted crossing for the **waiting population** from every positive incoming law. No knowledge of $N$ was used to parse the stream. Even idle service gives this result if the block ends on an address hit. If the closing hit is omitted the weights instead scale as $1-p_i$. Counting the initialization too gives weights proportional to $1+p_i$. If fresh starts have another law $\rho$, tick weights scale as $\rho_i/p_i$. Retaining the closing guest as the next receiver would freeze the name. These controls locate the source of the cancellation.

The arriving population still has law $p$. An actual comparison on a tick is between a time-weighted receiver and an independent incoming guest. Its conditional probability of address success given held name $i$ remains $p_i$. Substituting the waiting law for both sides without an independent preparation would be an error.

### 4.4 Exact stability and the spectrum of this clock

From one attempted guest to the next the receiver name follows
$$
W_{ij}=(1-p_i)\mathbf1_{i=j}+p_i p_j .
$$
A miss holds. A hit closes the block and the next name is fresh. The matrix is strictly positive, symmetric and stochastic. Its unique stationary law is uniform. On the space perpendicular to constants in ordinary Euclidean coordinates,
$$
x^\top(I-W)x
=\sum p_i x_i^2-\left(\sum p_i x_i\right)^2
=\min_c\sum p_i(x_i-c)^2 .
$$
This lies between $(\min p_i)\|x\|^2$ and $(\max p_i)\|x\|^2$. The lower bound uses $\sum x_i=0$ and the upper uses $c=0$. Thus Euclidean error on the guest clock contracts by at most $1-\min p_i$ per tick. It is sharp when two names attain the minimum, by subtracting their coordinate vectors. Equality requires a nonzero mean-zero vector supported there, so the bound is strict for a unique minimum.

For completeness, if $a_1<\cdots<a_h$ are the distinct masses with multiplicities $m_j$, the nonzero eigenvalues of $I-W$ are $a_j$ with multiplicity $m_j-1$ and one root in each gap of
$$
\sum_{j=1}^h \frac{m_j a_j}{a_j-\theta}=0 .
$$
Indeed outside those values the eigenvector equations give $x_i\propto p_i/(p_i-\theta)$. Orthogonality yields the equation, and the stated vector solves the equations by normalization of $p$. The sum increases strictly between successive poles from negative to positive infinity. At the poles the within-group zero sums supply the remaining eigenvectors. This gives the exact rate even with a unique smallest mass.

Starting all-ready, the sharp factor is $132977/133424$. With idle service and a clock that waits for a *successful reply*, repeat the derivation on the 302 attained cells. The limiting active share is $8/151$, with factor $1237/1240$. [Exact grouped matrices](atlas/occupation.json) · [Occupation checks](occupation.log) · [Plate 8](atlas/08-occupation.svg)

### 4.5 A throughput criterion with no composite report

Now end each block at its first **successful** reply. Call its duration $T_S$. Include all unsuccessful attempts and the final success. Use the actual resulting state after any failed call. The conditional chance of replying at the next tick is at least $p_i/2$, so durations have finite mean. Fresh starts again give independent blocks. Define
$$
e_i=E[T_S\mid i]-1/p_i\ge0.
$$
Couple the first hit and first success using the same block prefix. Until the first hit the word is unchanged, and a block delayed by a failed first match costs at least one extra attempt. Thus $e_i=0$ precisely when every held word there answers every matched request, using positive start support and both signs on varying names.

The rate of completed replies per attempted guest is $1/E T_S$ by the same strong law. The probability that the **first** attempt in a block reaches its address is $C=\sum p_i^2$. Both are directly measurable on these blocks. Then
$$
\boxed{C\,E T_S-1
=N\sum_i(p_i-1/N)^2+C\sum_i p_i e_i.}
$$
Expand the square and use $E T_S=N+\sum p_i e_i$. [Wait.lean](Wait.lean) checks the duration algebra, decomposition and equality criterion. Therefore the single rate comparison
$$
\text{completed replies per attempt}\ \ge\
\text{first-attempt address hit probability}
$$
is necessary and sufficient for optimal blind service. It specifies no number and uses no conditional resampling. For all-ready perfect service the product gap is $7248193/1406288960$. At the counted preparation with idle service it is $4/147$.

Equivalently, on this experiment require the distribution of starting names to agree with the distribution at attempted ticks through the first hit, and require that replacing the closing hit by the first successful reply introduce no extra mean wait. The first clause alone allows idle service. The second alone allows every positive law with perfect pivots. Their conjunction is exactly the scalar test. These are additional operational contracts. There is no requirement to prefer either clock in F20 or F21.

### 4.6 Boundary of the result


**How special is the waiting clock?** Suppose a completed name-return block of length $n$ receives a nonnegative total exposure $a_n$ depending only on its length. Require finite positive mean exposure for all positive name laws. Among these clocks, exposure proportional to duration is the only one making the observed name distribution independent of the incoming law on the full packet family.

Indeed two flats can have arbitrary masses $p,q>0$ with $p+q<1$, and their masses can be exchanged at fixed remaining preparation. Independence of the observed distribution from that exchange requires the same observed weight for both. Thus
$$
f(p)=p^2\sum_{n\ge1}a_n(1-p)^{n-1}
$$
takes equal values at $p$ and $q$. Any two values in $(0,1)$ share a sufficiently small third mass, so $f$ is constant, say $c>0$. At $z=1-p$, uniqueness of power series in the unit disk gives
$$
\sum_{n\ge1}a_n z^{n-1}=c/(1-z)^2,\qquad a_n=cn .
$$
Conversely these weights work by the occupation theorem. Arbitrary positive flat masses and an unchanged length prescription across names are essential here. Invariance to changing the source is an extra demand, and even this clock theorem selects no actuator.

**Conclusion under the existing rules.** We have models on the same packet with both outcomes for the zero-contrast requirement. Even with chance at every supplied ready incidence, actuality of all names, effective reversals and private restoration in law, the all-ready completion violates it. Exact private restoration prevents its realization. No cited rule excludes every countermodel while admitting the optimum.

The remaining question for a particular application is precise. Does it independently oblige an address miss to leave the next successful reply at least as likely as ordinary address reachability, on this held-receiver experiment? If yes, the minimax law follows without optimization. If the application requires only the registered continuations, the answer is negative by the witnesses above. Recursive conditioning provides a sharp convergence theorem under its own clock. It does not enact that obligation or add a foundational rule.

[Proof boundaries, source pins and replay](Replay.md) · [Run appendix](Runs.md) · [Growth appendix](Kind.md) · [Exact distributions](atlas/records.csv)
