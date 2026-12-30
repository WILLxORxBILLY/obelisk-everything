# Obelisk 02 · What survives a dispatch?

**Hidden return research · Second report**

An observer has two readings of the past and a stop bit. Each reading, measured separately with the stop, reports independence. One lawful update later, one of those same instruments can tell the two extreme preparations apart with total variation $293/294$ under the blind-service optimum. That is almost the entire missing distinction. It vanishes completely if every dispatch is a fresh match.

The main result is a **sharp exchange between installed gates, delay and retained information**. With four pasts, two stops and a specified order-three turn, one binary setting at three successive ticks suffices for exact recovery whenever retention is positive. Its sharp amplification of error is
$$\max\{\rho^{-2},(1+\rho^{-1}+\rho^{-2})/2\}.$$
At $\rho=3/4$ this is $37/18$. Two settings bring it to $5/3$, three to $3/2$, five to $4/3$ and seven to 1. A single extra running bit reduces the unit-distortion requirement to three. Even the complete sequence of success flags cannot substitute for that bit.

![The controlled comparison and its eight-state realization](atlas/01.png)

**Reading guide.** Sections 1–3 specify the experiment and prove the closure and memory tests. Sections 4–7 separate conditioning, feedback, loss and reversibility. Sections 8–10 treat sharp design, geometry and verification. [Appendix A](STABILITY.md) gives the extremal proofs, including arbitrary finite response menus. The [offline instrument](atlas/index.html) replays all six dispatches.

No dispatch law, phase advance, occurrence weight, or service objective is inferred from the foundations. The numbers refer to the declared interfaces.

<!-- page -->

## 1. The clock and the first exposed cycle

Begin with the [returned prefix](../CYCLES.md) on one site. Restoring a display leaves $A=(U,V)$ and stop $K$ private to the controller. In this reconstruction each bit is available as a live comparison. The experimenter supplies the labelled cases and their weights
$$\mu_c(u,v,k)=\frac{1+c(-1)^{u+v+k}}8,\qquad -1\le c\le1.$$
For the probabilistic example admit the positive cells. Both margins are uniform and $K$ is individually independent of $U,V$. There is a separate full-table calibration problem in which all tables with those margins are candidates. Bounds for it allow interior perturbations in every circulation direction. The one-parameter family only illustrates one of those directions.

**One tick.** First read the requested output, for instance $Y=g(A)K$ by gated reuse on a restored zero. Undo the readout using the controls. When requested, pulse the held target by $K^*=K\oplus U$. Otherwise $K^*=K$. In the atlas the pulse option applies only after the read at time zero. Rotate the memory by $R(u,v)=(v,u\oplus v)$. At the held active name a visitor independently matches with probability $p$. Conditional on matching, the arriving bit $B$ is fair. Write $M$ for the match. Compare, return a command and enact
$$D=M(K^*\oplus B),\qquad K'=K^*\oplus D.$$
The next comparison uses this actual result. A mismatch consumes the attempt and leaves the sign alone. No arrival information is fed into $R$. A dispatch means one attempt throughout. Write $\rho=1-p$.

**Native realization.** On ports $a,b$ with mutual comparison 1 and silent diagonal, encode $ua+vb$. F18 by $b$ and then $a$ gives $(u,u\oplus v)$ and then $(v,u\oplus v)$. In a separate register $b+Ka$, F18 by $a$ toggles the bit. An idle word holds it. A supplied controller chooses the word using comparison, **other** and **change**. [Rotor](native/Rotor.obl) executes the three-step return. [Loop](native/Loop.obl) executes the service truth table. This realizes the binary action algebra. It does not compile a probability distribution, select a visitor or identify the memory register with the actual packet.

**Collision.** For any initial difference write $x_i=\Delta w_{i,1}=-\Delta w_{i,0}$ in lexicographic order. Then $\sum x_i=0$. The separate $U,V$ tests impose $x_{10}+x_{11}=x_{01}+x_{11}=0$, leaving exactly $(s,-s,-s,s)$. The missing direction is a linear combination of graph cycles. Neither surviving gate sees it, although each individual rectangle can be visible. After one passive update $V_1=U_0\oplus V_0$ and
$$P_c(V_1=1\mid K_1=1)=(1+c\rho)/2.$$
This follows by refreshing $K$ on a match. For opposite $c$ the selected display probabilities differ by $c\rho/2$, and the joint gate laws by $|c|\rho$ in TV. At $c=1,\rho=3/4$ the displayed probabilities are $7/16$ and $1/16$.

**Blueprint check.** The [existing probes](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4fe3fa1238b779ce1189952d8b1626b54ae260db/new/blueprint-probes/PROBES.md) on lengths $0,1,2,3$ read respectively $00,10,11,01$. Identify the pair with $U,V$. At $c=1$ conditioning on $K=0$ keeps the even lengths, at $c=-1$ the odd. Keeping $U=1$ then forces $V=1$ or $0$ respectively on the same restored display. [Collision](native/Collision.obl) checks both. This is an exact relabelling of the probe table. The auxiliary stop and subsequent service are supplied here. At $|c|<1$ both witnesses remain and neither conclusion is forced.

<!-- page -->

## 2. Which record closes under future action?

Let $X$ be a finite set of complete live configurations, including any persistent controller and clock phase needed by the specified protocol. For action $e$ let $P_{e,o}(x,y)$ give the joint chance of reading $o$ and continuing in $y$. The sum over $o,y$ is 1. Disabled actions may be marked by an explicit failure symbol and an absorbing state. Use row beliefs, column questions. This is a finite representation hypothesis. It may be applied directly to a finite history tree. No claim of finite memory for arbitrary open histories is needed.

**Prediction theorem.** Start $W_0$ with the span of the constant 1 and all requested terminal response columns. Close it by
$$W_{j+1}=W_j+\sum_{e,o}P_{e,o}W_j.$$
It stabilizes after at most $|X|-\dim W_0$ strict increases. Two retained histories with beliefs $\alpha,\beta$ have all future response laws equal exactly when $\alpha-\beta$ kills this stable space $W$. Thus the **minimal predictive state** is the restriction of the belief to $W$. Over arbitrary full-simplex beliefs it needs exactly $\dim W-1$ unrestricted real linear coordinates. On a restricted family use the dimension of the image of its difference span for the minimum linear readout. On a finite history list the minimum alphabet is the number of distinct restrictions and its fixed-width binary cost is the ceiling of the base-two logarithm. These counts concern predictions under the stated menu. A physical controller may also require private controls to enact them.

**Proof.** The column $P_{e_1,o_1}\cdots P_{e_j,o_j}f$ is the unnormalized answer on the specified branch. With $f=1$ it gives its probability. Induction generates precisely their span. A finite adaptive policy only chooses the next action on each already specified branch. Equality therefore gives equal branch probabilities, equal definedness and equal normalized predictions on every attained branch. Conversely a differing branch is a test. After outcome $o$ the next restriction evaluates $f$ by $\alpha P_{e,o}f/(\alpha P_{e,o}1)$, determined by the old restriction. Any sufficient statistic must separate unequal restrictions. Linear dimension follows by rank and the known constant. For a single normalized question alone with fixed reference $\alpha_*$, test $(\alpha_*T)Y-(\alpha_*Y)T$ on the feasible differences, and test zero denominators separately. Requiring the evidence likelihoods removes that exception.

**Markov quotient.** For a deterministic live record $r:X\to L$, a controlled one-step kernel on $L$ exists for every initial law exactly when enabled menus agree and
$$\sum_{y:r(y)=b}P_{e,o}(x,y)$$
is constant over every input fibre for each $e,o,b$. Test point masses for necessity and sum over a conditional mixture for sufficiency. Repeatedly split blocks by these signatures, beginning with required terminal labels. Each split is forced for any refining quotient. The stable partition is the coarsest admissible one. On a fixed supplied law one only needs equal mixtures of the signatures for actual histories with the same record, at each relevant time. For a homogeneous quotient require agreement across times as well.

Predictive equivalence on individual states can be weaker than block closure. For example let states $a,b,c$ emit forever zero, forever one, or a fair choice of those two constant streams made on the first emission. Two extra states emit a start mark and then go respectively to $c$ or a fair mixture of $a,b$. They predict identically while their successor block probabilities differ. Attained posterior restrictions still update exactly.

<!-- page -->

## 3. Predictive classes and a minimal failure

For a table receiver with initial zero-margin difference space $C$, let $N$ be its subspace invisible to all stored bins. Write $F$ for any matrix of independent future likelihood columns from section 2, with a row per cell. **Failure of prediction is equivalent to $NF\ne0$**, meaning some $\delta\in N$ has $\delta F\ne0$. The least additional unrestricted linear information is $\dim(NF)$. Indeed one can take that many independent question columns on $N$. Fewer leave a distinguishing direction in their kernel, attainable about an interior point. This extends the finite-answer [Blueprint projection test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/0684b044db2d5810d23b7acfbcd871ebbc23e065/new/blueprint-memory/graph/OBSERVABLE.md) by computing the entire controlled suffix space. For a linear record stack including total mass, closure of that same stack under unnormalized steps on the full space is equivalently invariance of its null space under every $P_{e,o}$. For a restricted reachable family test its actual fibres.

The $U,V$ residual of section 1 is harmless for passive $K$ alone. It breaks closure for the next $V,K$ law precisely when $\rho>0$. Even at $\rho=0$ a same-trial conjunction before the update can expose it. Once the stop has been fully refreshed, a later read cannot recover it from these separate snapshots. A rule about identical fresh populations is weaker than permission to keep on one reading and ask the other.

### Complete eight-state model

Entries give both the minimal number of predictive classes on **point states** and the linear rank including the constant. The controlled Markov partition agrees here. Observations precede updates. All states are admitted as possible starts.

| Menu at every tick | No refresh | $0<\rho<1$ | Always refresh |
|---|---:|---:|---:|
| Blind, passive | 1 | 1 | 1 |
| $K$, passive | 2 | 2 | 2 |
| Product $V K$, passive | 4 | 7 | 6 |
| Pair $(V,K)$, passive | 8 | 8 | 8 |
| $K$, choose pulse or hold | 8 | 8 | 2 |

For the pair, $V_0,V_1$ determine $U_0,V_0$ and the first $K$ is explicit. With pulses at ticks zero and one, the observed three-sign word gives $K_0$ and two differences equal to $U_0,V_0$ through independent bit errors with contrast $\rho$. Their tensor channel is invertible for $\rho>0$. At zero retention all post-action signs are fresh. The blind and sign rows follow directly.

For the product, past $00$ never opens. Each nonzero past opens exactly two phases of the three. At interior retention, requiring ones at both open phases at positive times isolates that past. Its probability depends on the starting sign through the factor $(1\pm\rho^j)/2$ at the first such time $j$. The remaining transition probability is positive and independent of the start. Shifting the whole pair three steps gives a second independent row. These six rows and the constant attain rank seven. At full refresh future pairs isolate the past but only currently open gates reveal the old sign, giving $4+2=6$. With no refresh all closed-forever streams coincide, leaving three nonzero periodic streams and the zero stream. Distinct finite prefixes separate these deterministic classes. In each case the stated mergers preserve the one-step signatures. [Exact partitions](data/classes.csv) include the intermediate ranks.

<!-- page -->

### How many records must the observer distinguish?

Fix the independent prior $c=0$ and give the receiver the tick $t$ for free. Ask just after $t$ completed dispatches, before reading the next output. Count distinct predictions of **all** future words under all permitted actions, across all positive transcripts of observations and known action choices. These are minimal exact observer alphabets. They need not equal the number of physical classes. Initially each menu needs one record. The blind menu stays at one. At $t\ge1$ the passive sign needs two for $\rho>0$ and one at zero. For the passive pair multiply this by two at $t=1$ and four thereafter. The first observation fixes one memory bit, the first two fix both, and the last sign predicts the next with contrast $\rho$. All those combinations occur.

**Switch theorem.** Read the sign each tick and choose hold or the $U$ pulse before each service. For $0<\rho<1$ and $t\ge1$, let $n_j$ count the indices $0,\ldots,t-2$ congruent to $j$ modulo three. The exact observer alphabet has size
$$4(2n_0+1)(2n_1+1)(2n_2+1).$$
Thus the minimum fixed-width record grows as $3\log_2 t+O(1)$ bits, even with a supplied clock and only eight physical states. At six ticks it takes 300 records or nine bits. Keeping the last observation and the last policy alone cannot suffice.

**Proof.** Each completed observed difference $K_i\oplus K_{i+1}$ on a pulse is one noisy read of the initial character $U,V$ or $Z$ determined by $i\bmod3$. A hold contributes no information about the memory pair. For each character let $d_j$ count observed zeros minus ones on its pulses. Conditional on known choices, up to a common normalizer the likelihood at $a$ is
$$\exp\left(\tfrac12\log\frac{1+\rho}{1-\rho}\sum_j d_j(-1)^{g_j(a)}\right),\qquad(g_0,g_1,g_2)=(U,V,Z).$$
This follows by multiplying the binary channel probabilities. Policy factors depending only on observed history cancel. The three signs are independent as real functions modulo constants, so all different count triples give different posterior laws. Every integer $-n_j,\ldots,n_j$ occurs by choosing which ticks to pulse and filling the rest with holds. All error strings are possible. The starting bit is free, so the last observed sign can be either value for each triple. At the last, still unobserved transition, sign and action give four distinct conditional sign profiles on the full-support memory posterior. The resulting beliefs are all distinguished by the full-rank switch test. This proves necessity and sufficiency.

With $\rho=0$ the switch retains one predictive record. With $\rho=1$ let $d=\min(3,t-1)$. The exact count is
$$4+8d-4[\,t\ge4\,]+8[\,d\ge2\,].$$
A noiseless observation can leave the initial pair uniform on the whole plane, one of two lines per available character, or one of four points if two characters were available. All arise. There are four sign and action profiles per such support, reduced to two when the last character is constant there. This happens on points and, once $t\ge4$, on the two lines of the most recent character. Thus the count stabilizes at 32. Arbitrarily small positive refresh makes exact storage unbounded in time.

| Completed dispatches | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 9 | 12 |
|---------------------------------|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Switch, interior retention | 1 | 4 | 12 | 36 | 108 | 180 | 300 | 980 | 2268 |
| Product, interior retention | 1 | 2 | 4 | 7 | 11 | 14 | 14 | 15 | 15 |
| Switch, no refresh | 1 | 4 | 12 | 28 | 32 | 32 | 32 | 32 | 32 |

The finite entries are reproducible by [enumerating normalized integer beliefs](checks/memory.py). An exact statistic can update from the clock, three signed counts, the last observed sign and the last action. Transcripts with the same predictive restriction can be merged at every tick by the update theorem.

<!-- page -->

### The product reader has a different memory law

Read $VK$ passively at every tick from the same independent prior. For $0<\rho<1$ the exact count at each $t\ge9$ is **16 if $t\equiv2\bmod3$, otherwise 15**. With a supplied absolute tick, a bounded alphabet suffices for all time. Without a clock a homogeneous exact observer needs infinitely many states. In particular there is no uniform identification of physical memory, observer memory and clock memory.

**Proof.** A one in the output is a hit. Each nonzero past opens exactly two residue classes of ticks, with a different excluded phase for each past. All-zero observations leave one posterior. Hits in two phases fix the past, and the bit at the most recent opening is known. This gives six possibilities because the latest open sign is free for each of three pasts and propagates to a nonzero bias. Hits in all three phases are impossible.

Suppose only phase $i$ had hits. Two pasts remain. They open again either one or two ticks after each phase-$i$ observation. Let $h_0,\ldots,h_l$ be the entire observed string at that phase, including zeros. Put
$$a_v=(1+(-1)^v\rho)/2,\qquad b_v=(1+(-1)^v\rho^2)/2,\qquad R_v=a_v/b_v.$$
Inside an interval between two phase-$i$ observations the other opening must read zero. The likelihood ratio for the two pasts on that interval is
$$\frac{a_{h_j}b_{h_{j+1}}}{b_{h_j}a_{h_{j+1}}}=\frac{R_{h_j}}{R_{h_{j+1}}}.$$
The product telescopes. Let $r=(t-1-i)\bmod3$ be the number of trailing ticks. Including the observations before and after those intervals, the posterior odds are a product of one entry from each row below.

| Factor | Index 0 | Index 1 | Index 2 |
|---|---:|---:|---:|
| Beginning, indexed by $i$ | $R_{h_0}$ | $1/b_{h_0}$ | $1$ |
| End, indexed by $r$ | $1/R_{h_l}$ | $b_{h_l}$ | $1$ |

For the beginning, the extra likelihood ratios before the first such observation are $1,1/a_{h_0},b_{h_0}/a_{h_0}$. Stationarity of the fair sign and the forced intervening zeros give these factors. At the end they are $1,a_{h_l},a_{h_l}/b_{h_l}$. This proves the table. For $r<2$ at least one candidate's latest sign is $h_l$, so its two values remain distinguishable even if the odds tie. At $r=2$ each latest opening read zero. For fixed last bit, changing the first gives distinct odds exactly at $i<2$. Every endpoint combination is feasible because at least one intermediate hit is available by $t=9$.

Consequently with $e=(2,2,1)$ there are $7+\sum_i e_i e_{(t-1-i)\bmod3}$ records. Distinct past supports and conditional biases here are distinguishable by section 3. Along the all-zero history the posterior mass of past $00$ increases strictly at every tick, since it never generates a hit and some surviving other past always can. This proves the homogeneous obstruction. At $\rho=0$ the count stabilizes at seven by tick three, distinguished by the seven possible past supports. At $\rho=1$ the four deterministic streams are distinguished by tick two. The [exact enumeration](data/memory.csv) gives the shorter prefixes too.

<!-- page -->

### Static sufficiency needs a complete state

If the current law of a truly complete state is recovered, and the same supplied kernel applies, dynamic insufficiency is impossible by the product formula. The smallest hidden omission has two admitted alternatives. Give both the same displayed value and the same stop zero, and retain one unreported actor bit $L$. A mandatory next turn by the zero actor or $a$ according to $L$ on target $b$ gives opposite answers. The current table on the singleton visible pair is recovered exactly. One omitted bit, two alternatives and one later binary inquiry are necessary and sufficient for this failure. If the common visible state must itself be nonconstant, append any common second visible value. Report 01 realizes the binary actor distinction by a returned excursion.

There is a stronger stochastic failure even if the **entire one-step kernel on the visible variable** was measured correctly at every tick. Start with independent fair $K_0,L$. Use $K_{t+1}=K_t\oplus L$ twice. Compare fresh independent fair masks on the two ticks. Each current margin is fair and each consecutive pair uniform in both processes. The retained-mask law gives $K_2=K_0$ surely, the fresh law only half the time. The compressed rule fails on the third read. Two symbols and two steps are minimal for a difference of joint laws agreeing on all adjacent pairs. One persistent bit beyond the current bit repairs prediction after the first transition. This comparison changes the hidden mechanism. It cannot refute sufficiency given one fixed complete kernel.

## 4. Observing an actual sequence

In the six-dispatch experiment condition on $U_0=1$ and then $K_6=1$. Denote the full step by $P_t$. Let $f_0$ be the initial distribution restricted to $U_0=1$ and normalized. Put
$$f_{t+1}=f_tP_t,\qquad b_6=[K=1],\qquad b_t=P_tb_{t+1}.$$
The posterior is $s_t(x)=f_t(x)b_t(x)/(f_tb_t)$. Its edge law is $f_t(x)P_t(x,y)b_{t+1}(y)/(f_tb_t)$. These identities follow by splitting the weighted path product at the named state or edge. The first read leaves $K_0$ fair. The optional pulse is then a known flip. Hence $f_tb_t=1/2$, the joint evidence has mass $1/4$, and
$$P(K_t=1\mid U_0=1,K_6=1)=(1+\rho^{6-t})/2$$
except that the pulse complements the answer at zero. The forecast given the first reading alone stays $1/2$. At the terminal tick assimilating its reading gives the smoothed endpoint. In the atlas the forecast line stays pre-assimilation there.

![Forecast and posterior computed on the same admitted paths](atlas/02.png)

<!-- page -->

## 5. Four different ways back

**Conditional adjoint.** For an input law $\mu$, stochastic step $P$ and $\nu=\mu P$, use
$$B(y,x)=\mu(x)P(x,y)/\nu(y)$$
on $\nu(y)>0$. Then $\langle f,Pg\rangle_\mu=\langle Bf,g\rangle_\nu$ by the common edge weight. This sends the smoothed law at $t+1$ to that at $t$ using $\mu=f_t$. The backward likelihood in section 4 uses $P_t$ acting on columns. These formulas compute different objects. On positive support the adjoint of a composite reverses the order when each intermediate law is used. The reverse for an impossible output is unspecified.

**Stochastic inverse.** The sampled old input is recovered surely by this conditional reverse iff each positive output has exactly one positive predecessor. Otherwise its conditional law is mixed on a set of positive probability. Two-sided inversion on support further requires deterministic forward rows, hence a bijection. In the stationary uniform passive model $B=P^\top$. The composition $PB$ fixes $A$ and multiplies the conditional sign contrast by $\rho^2$. This follows by cancelling the permutation and squaring the symmetric binary channel. For $0<\rho<1$ an algebraic inverse exists but the two-state inverse has off-diagonal entry $(1-1/\rho)/2<0$. At $\rho=0$ even the linear inverse fails.

**Enacted inverse.** Retain $D$, invert the service flip by the same controlled XOR, undo $R$ in the reverse actor order, and undo the pulse using the recovered $U$. Even with the visitor and match known, a matched result has forgotten its input without the move or equivalent evidence. Repeating a policy that recomputes $D$ generally fails to undo the original command. Such a repeat tests the new sign.

**Physical reverse.** A process using the computed reverse kernel would require its own preparation, access and clock. Under the uniform law the order-three component has directed edges with no opposite edge under the forward protocol. The stationary edge KL divergence from its transpose is infinite even at $\rho=1$ where the apparatus has a word inverse. A separately enacted inverse permutation changes that comparison. No physical entropy production is identified here.

### A causal comparison on the same inputs

A passive keep on $U_0=1$ gives a posterior. An authorized pulse after the read changes the target on exactly those histories. Before service the sign bias conditional on $A_0$ changes from $c(-1)^{U_0+V_0}$ to $c(-1)^{V_0}$. Consequently
$$P(V_1K_1=1\mid\text{pulse policy})-P(V_1K_1=1\mid\text{hold policy})=-c\rho/4.$$
Both policies give the same marginal law of $K_1$. The contrast follows by averaging over the two inputs with $V_1=1$. It is an intervention comparison because the initial case and visitor law are held fixed across the two words. Smoothing does not send this command.

<!-- page -->

## 6. Blind service puts a price on memory

The [entropy service result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/4196d5410fe2a08c924e58bcc371895f6eded6e2/new/entropy-geometric-frontier-20261228/enact/README.md) has 286 forced names and eight active names, with fair signs on each active name. Each visible word has 512 completions. The 269 positive and 17 negative flats and the active share $8/294$ give the counted packet's $d=6/7$, $U=4/147$, $V=5/21$, $r^2=16/21$. Our external memory is **additional**. The loop follows one fixed active name across dispatches. The ensemble over that name is fair before conditioning on our external bits.

For $N$ names with sender masses $p_i$, a match is necessary for success. The worst held-state success is at most $\min_i p_i\le1/N$. Equality requires uniformity, and every matched response must succeed on positive possibilities. On an active disagreement an effective pivot is necessary. On agreement hold suffices. With the specified name-preserving pivot and mismatch idle rule, the next held sign is exactly the visitor sign on a match. The blind optimum therefore forces $\rho=293/294$ **on this erased-receipt active-sign channel**. It does not force our choice of memory rotation. If the dispatch is prescribed to be fresh and independent at each attempt, the chance of no match in $t$ attempts is $\rho^t$. At a clock that counts matches, the old sign disappears on its first tick.

### Sharp service–retention inequality

Fix a name with $p>0$, fair matched visits, no moves on misses and no persistent private state in the sign channel. Permit randomized decisions on a match. Demand success at least $s\in[0,p]$ for **each** initial sign on this attempt. Let $\eta$ be TV between the two output rows. Then
$$\eta\le\min(1,1+p-2s).$$

**Proof.** Let $y_k$ be the mass of a match and output one from input $k$. A correct match contributes the visiting bit. Mismatched answers change its one-mass by at most the total matched error, so $|y_k-p/2|\le p-s$. The row difference is $1-p+y_1-y_0$ in the one column. Take absolute values and cap by 1. Idling attains 1 through $s=p/2$. Above that threshold flip on disagreement with probability $2s/p-1$ and hold on agreement. This attains the displayed bound exactly. The randomization in this interpolation is an extra control, unnecessary at the optimum.

Binary stochastic steps multiply signed row differences. Thus the product of the bounds is sharp for any fixed sequence of such memoryless channels, with exogenously specified parameters per step. A controller retaining old signs can restore dependence later. A uniform per-sign guarantee alone cannot justify iterating the bound through such a controller.

**Relation to the latest dispatch work.** The [entropy run test](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2fcae083999bebdb43c15e7b3137de775f6842e1/new/entropy-geometric-frontier-20261228/reciprocal/Runs.md) uses uninterrupted successes and a bound on actuator memory to diagnose pivot failures. Its flag and [two-dispatch probe](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2fcae083999bebdb43c15e7b3137de775f6842e1/new/entropy-geometric-frontier-20261228/reciprocal/Probe.lean) have different objectives from retaining a particular old sign. At perfect service the success flag is exactly $M$. Even infinitely accurate success statistics give no sign information by themselves at a fixed active name. The next section quantifies what they buy jointly with the current gate and sign.

<!-- page -->

## 7. The receipt theorem

Assume passive perfect service, exogenous independent attempts and a fixed active name. At one tick the categories miss, matched agreement, matched disagreement have conditional probabilities $\rho,p/2,p/2$ for every live sign. Hence the sequence of categories is independent of the starting pair. The move parity $L_t=D_0\oplus\cdots\oplus D_{t-1}$ satisfies
$$K_t=K_0\oplus L_t,\qquad E(-1)^{L_t}=\rho^t.$$

**Theorem.** For a receipt $J$ obtained from the category sequence, possibly by independent randomization, the separate snapshot law of $(J,g(A_t),K_t)$ transmits exactly the following fraction of the corresponding initial cut discrepancy on every zero-margin difference:
$$w_t(J)=\sum_j|P(j,L_t=0)-P(j,L_t=1)|=E|E[(-1)^{L_t}\mid J]|.$$
The initial cut here is $g\circ R^t$. With no receipt $w_t=\rho^t$. With **every match flag retained** it is still $\rho^t$. With one running parity bit $w_t=1$. Unit transmission occurs exactly when the receipt determines the move parity on support. Whenever both parities occur, a binary receipt attaining this is unique up to relabelling on support.

**Proof.** At fixed $j$, even moves leave the initial signed column unchanged, odd moves negate it. The signed coefficient is their probability difference. Sum absolute values over the disjoint receipt bins. Given the match flags any match makes parity fair, whereas no match forces zero. Equality in the bound $w_t\le1$ requires no cancellation in any bin. The single live update $L\leftarrow L\oplus D$ realizes the criterion. The bit is necessary also for worst-case pathwise restoration of the old sign when both inputs are possible at a fixed past and both parities can occur. On a promised deterministic table the past itself might already give the sign. Parity alone need not recover the visitor sequence, the times of moves, or the full packet word.

**Quantitative version.** If the best decoder of the parity has error $e$, then $w_t=1-2e$ by summing the smaller mass in each bin. This is also the exact multiplier to use in the gate design calculation. At horizon $H$ the effective weight of a particular cut is the largest $w_t$ among its measured occurrences. At a full reset the erased channel has weight zero after a single tick. The parity-assisted channel still has unit weight. This explains why a bit that is marginally independent of the original state can be decisive jointly with the present sign.

### What is irreversible?

Without receipts, undo known rotations and pulses after $t$ ticks. The error of simply taking the resulting sign as the initial sign is $(1-\rho^t)/2$. For a fair initial sign with only that final sign available this is Bayes optimal. For a downstream observer who also knows a predictive past, the best error can be smaller. The discarded command parity has entropy $h_2((1-\rho^t)/2)$ bits. It is supplied to the controller when retained. These are information costs with no energy assignment.

<!-- page -->

## 8. From one cycle to a sharp installation count

Let a perturbation of the initial table have first signed stop column $x$ and opposite column $-x$. Under passive service it evolves as $\rho^t R_*^t x$. Every initially ambiguous direction therefore contracts in TV **exactly** by $\rho^t$ at the current table. On the three-dimensional zero-sum space the characteristic polynomial of the step is $\lambda^3-\rho^3$. Indeed the three moving singletons relative to the fixed one form a cyclic basis. This describes initial ambiguity given only passive propagation. A new read can annihilate it, and selection on rare outcomes can amplify a normalized discrepancy.

**Single-gate criterion.** For $\rho>0$ three times suffice exactly when the three pullbacks span the dual of the zero-sum space. At $\rho=0$ only the initial cut survives without receipts. With parity receipts the same span test works even at zero. In general for a fixed finite homogeneous step $P$ preserving a difference space $C$, stack the outputs of $P^t$ up through $t=\dim C-1$. By Cayley–Hamilton all later rows lie in that span on $C$. Its null space is the largest invariant invisible subspace. Over the complex numbers failure is equivalent to an invisible eigenvector there, because a nonzero invariant subspace contains an eigenvector. For several actions use the closure in section 2. Eigenvalues alone do not test which modes the menu sees.

![Optimal error constants and the individual cut signals](atlas/03.png)

[Appendix A](STABILITY.md) proves the entire four-past frontier. A single moving singleton requires amplification $1+\rho^{-1}+\rho^{-2}$, twice the pair value when the second term in the maximum dominates. A fixed singleton alone never suffices. With parity and three lags, $U,a,b$ attain unit distortion. With no receipt and $\rho<1$, all seven instantaneous settings are necessary for that same bound. For summed errors the costs can differ even at time zero. The three pairs have sharp constant 1 in the sum norm, since $h(x,y,z)\le |x|+|y|+|z|$ with equality on a pure pair. A data table lists both budgets.

<!-- page -->

### More than four pasts

For $m\ge4$ pasts and two stops let a known permutation act on cuts modulo complement. With lag weights $w_t\le1$, a desired bound $1\le C<(m-1)/(m-2)$ holds **iff every cut occurs with weight at least $1/C$**. Use equal positive and negative masses within opposite shores. Every different cut has strictly less than $1/C$ of its maximal signal by the omission bound in A2. Conversely the positive shore of each signed column attains the full TV. If qualifying lags form the prefix $0,\ldots,h$ and every cut can be installed, the sharp minimum is
$$\sum_{\mathcal O}\left\lceil\frac{|\mathcal O|}{h+1}\right\rceil$$
over permutation orbits of cuts. Each installation covers at most $h+1$ consecutive members. Equally spaced starts at intervals $h+1$ until the cycle is covered attain the sum. For non-prefix weights use the exact shifted-set cover, or A1 at any precision.

**Eight active labels.** In the entropy packet the 286 forced rows have no unknown split once their margins are supplied. The eight active rows have seven directions at fixed margins **if their conditional fairness is withheld**. At the prescribed fair law all seven are already fixed. To test deviations with two stop values, use a supplied three-bit copy of the active label. Apply the reversible map $(a,b,c)\mapsto(b,c,a\oplus b)$ to this copy. It fixes zero and cycles the other seven. This is a readout schedule realizable by XOR and reindexing. The held service name remains fixed. The perturbations concern the held preparation, with the visitor still fresh and fair on a match. Condition on the active cohort or leave the known flat rows fixed. A service apparatus need not choose this schedule.

Represent each cut by the shore excluding zero. Of 127 nonconstant cuts, only the entire nonzero orbit is fixed. The other 126 form eighteen cycles of length seven. Therefore the counts for unit weight through lags zero to six are
$$127,\quad73,\quad55,\quad37,\quad37,\quad37,\quad19.$$
These are sharp at unit distortion with move parity, or at any tolerance below $7/6$ whose qualifying prefix ends at the indicated lag. At the erased blind optimum unit precision requires 127. A single moving singleton at seven lags already suffices for finite amplification, since the missing zero entry is supplied by the margin. The exact constant is $\sum_{i=0}^6 \rho^{-i}$ for positive retention by taking all seven moving entries at their bounds with the same sign. [Checked installation lists](data/eight.csv) give masks in numeric label order.

**Conditional limit.** For two measures of TV $\delta$ and the same evidence event of positive mass, their normalized restrictions differ by at most $\min(1,\delta/\max(P(E),Q(E)))$. In the larger-mass normalization the common submeasure has mass at least $1-\delta/\max(P(E),Q(E))$ by restricting the positive difference. The bound is attained by moving mass within an evidence set. Even with both margins fixed take two rare rows of mass $\epsilon$ each with opposite deterministic assignments to the two stops and swap them. Keeping those rows gives disjoint conditional tables with TV 1 from original TV $2\epsilon$. Thus no finite unconditional amplification guarantee alone controls all rare keeps.

<!-- page -->

## 9. Entropy, return and the comparison plane

For $A_t$ uniform, write $f_t(a)=E[(-1)^{K_t}\mid A_t=a]$ in this section. Along a known memory trajectory its magnitude is $|c|\rho^t$. The optional pulse changes the phase of the sign. Thus the table TV between opposite preparations is $|c|\rho^t$ and
$$H(K_t\mid A_t)=h_2((1+|c|\rho^t)/2),\qquad I(A_t;K_t)=1-H(K_t\mid A_t).$$
Here $h_2$ denotes binary entropy in bits with the endpoint convention $0\log 0=0$. For $0<\rho<1$, mutual information decreases strictly whenever the contrast is nonzero. In fact $I_{t+1}\le\rho^2 I_t$ sharply near zero. Expanding the derivative of the binary entropy difference by the geometric series and integrating gives
$$1-h_2((1+x)/2)=\frac1{\ln 2}\sum_{j\ge1}\frac{x^{2j}}{(2j)(2j-1)}.$$
All coefficients are positive and the endpoint follows by monotone convergence. This gives a spectral loss bound with an observable direction and a sharp small-signal limit.

![Intervention contrast and loss without command receipts](atlas/04.png)

**A return with memory.** The passive $U,K$ and $V,K$ separate laws return identically at times 0 and 3, including all margins. The memory phase is also back. Yet $P(VK=1)$ on the following tick is $(1+c\rho)/4$ versus $(1+c\rho^4)/4$. This distinguishes the visits precisely when $c\ne0$ and $0<\rho<1$. With the same planned readout phases, a receiver keeping those present bins alone cannot be time-homogeneous on this history. This is a measurable dependence on prior visits under a projected protocol. It vanishes at both endpoints for different reasons. At one endpoint there is a true return, at the other a complete reset. This test supplies no thermodynamic hysteresis law or geometric holonomy.

<!-- page -->

### A chart justified by a signed comparison

Use $X=(-1)^{g(A_t)K_t}$ and the record $A_t$. To avoid confusion with the first bit, write $\mathcal U$ for mean conditional variance. The conditional sign is $m(a)=1-g(a)+g(a)f_t(a)$. On the actual weighted occurrences put $T=M_X$, $P=E[\,\cdot\mid A_t]$, $J=2P-I$. Compression gives
$$PT(I-P)TP=M_{1-m^2},\qquad \mathcal U=E[g(A_t)(1-f_t^2)],\qquad
d=|Em|.$$
Indeed $T^2=I$ and the compressed $PTP$ multiplies by $m$. On a positive record fibre with $|m|<1$ use its normalized constant and the normalized residual proportional to $X-m$. On their span
$$T=\begin{pmatrix}m&\sqrt{1-m^2}\\\sqrt{1-m^2}&-m\end{pmatrix},
\qquad J=\operatorname{diag}(1,-1).$$
Multiplying shows that $JT$ is a quarter turn exactly at $m=0$. Closed gates and deterministic signs have no residual plane. For our display the quarter turn occurs on open gates at zero remaining contrast. The operational service flip has its own truth table. Its selection is not the linear operator $JT$.

The [Report 01 chart](../REPORT-01.md) now applies pointwise. Variance decomposition gives $1=d^2+\mathcal U+\operatorname{Var}m$. Set $r^2=d^2+\mathcal U$, $h=1-d$ and fold to $s^2=r^2-d^2=\mathcal U$. Hence $d\le r\le1$ and $s^2+d^2\le1$. The atlas projects $(r,0,h)$ or $(s,0,d)$ on a user-rotatable frame. The meridian is conventional. At $c=1,\rho=3/4,g=V$ the first passive step has $d=1/8,\mathcal U=7/32,r^2=15/64$. At tick zero the two extreme signs share the same $V$-display coordinates yet disagree on the next read. The chart loses information relevant to control.

![The assigned cell and its fold for the measured sequence](atlas/05.png)

The points are the measured statistics of the declared questions. No azimuth, interpolating orbit, crossing mechanism or equality with the full packet's coordinates has been inferred.

<!-- page -->

## 10. Verification, limits and a test to try

**Independent computations.** [Python](gates.py) collapses repeated cuts to their earliest effective weights for the maximum norm. It intersects signed independent triples of bounding planes. For summed errors the objective and denominator are linear on each cone defined by the cut signs, so it suffices to test intersections of two cut planes in three dimensions. Include all seven cuts to ensure pointed cones, even when a weight vanishes. The separate [Rust implementation](checks/menus.rs) retains every tick and uses integer determinants with overflow checking. It verifies rank, upper bounds and attainment for all 127 nonempty menus at three horizons and seven retentions. [General solver](design.py) handles arbitrary finite linear snapshots. The proofs in Appendix A apply between sampled parameters.

[Path calculations](process.py) use fractions and an explicit tree of misses, agreements and flips for selected controls. The online receiver propagates eight entries. It is compared with enumeration after both keeps. The [record audit](checks/receipts.py) tests every binary report on two dispatches and all seven sizes of the eight-label cover. [Closure controls](checks/closure.py) include the lag-three recurrence and the adjacent-pair countermodel. The [browser audit](checks/browser.py) compares the displayed model arrays against 3,920 exact state rows in 70 laws to absolute tolerance $10^{-12}$. The entropy source values are exact rational arguments of $h_2$. Plots, view rotations and rounded captions are numerical illustrations. No theorem depends on a fitted or rounded value.

**Proof boundary.** [Lean](proof/Feedback.lean) checks the cut inversion, box bounds, attaining constructions, collision, retention inequality after clearing denominators, period, service and arbitrary-length XOR undo. [Native programs](native/) check the wired equations and coverage judgements. The archived compiler's raw certificates import an unavailable StandardComplexity module. The untouched generated files and diagnostics are retained. [The adapter](checks/native.sh) deletes exactly that unused import in separate copies and checks them with Lean. The replication uses the same isolated archived evaluator and stand-in core as Report 01. This does not certify the compiler, external apparatus or the manuscript's general theorems.

**Boundary of the loop.** The blind-service objective and supplied policy turn a comparison into a real command. The primitives also admit holding forever or serving only on selected attempts. The passive conditional law cannot itself choose among those operations. The latest [kind-count obstruction](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2fcae083999bebdb43c15e7b3137de775f6842e1/new/entropy-geometric-frontier-20261228/reciprocal/Kind.md) supplies an independent reason to avoid inferring the dispatch law from uniform growth. No universal return rule follows here.

**Reproducible falsification.** In the atlas choose $c=1,\rho=3/4$ and the single $U$ cut. At lag one a direction remains invisible. At lag two the worst ratio is $37/18$. Add all success flags and it stays there. Replace them by one parity bit and it becomes $3/2$. Repeat at zero retention to see the change from infinite to finite. For the projected return use the passive $V$ display and compare ticks 1 and 4 after identical bins at 0 and 3.

**Next problem.** Find the sharp gate and receipt costs when the actuator has a bounded hidden phase and can occasionally fail to pivot. Then the move history can depend on the initial state, so the scalar weight in section 7 can fail. The suffix test remains applicable to any specified finite machine. A uniform guarantee over unknown machines would require a further argument.
