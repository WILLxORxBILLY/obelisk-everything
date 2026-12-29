# What would make 512 to one necessary?

[Reading copy](Necessity.pdf) · [Study](../README.md) · [Previous obstruction](../obligation/README.md) · [Verification](Replay.md)

**Obelisk alone does not force the weights.** There is an exact operational characterization using its preservation judgment. A controller has the desired weights if and only if no other controller can protect every raw preservation test against at least as many erased observations and some test against strictly more, over equal durations covering complete returns. No distribution of starts or contexts is required.

That gives an independent reason to use these weights **if the purpose is to protect the evidence for a decision**. Obelisk requires correct decisions on the cases supplied. Its rules do not require maximal resistance to deleted cases. In fact all binary decisions can agree while the ratio varies over the entire positive rational range.

### Which conclusion applies?

* **Testing a hidden response.** Correctly deciding whether an unknown bit factors through the current name requires access to all the signed words. Minimum controller memory then forces the weights. Minimizing time alone fails.
* **Protecting a verdict.** Requiring the undominated protection above forces the weights without minimizing memory. The sensor matters. The historical comparison with the name leaves 4,080 independent directions undetected. One extra bit made with four `change` gates suffices, and three gates cannot.
* **Inspecting the whole physical state.** Minimum controller memory now makes the ratio impossible. The transition occurs at the fourth inspected flat bit.
* **Testing another proposal.** For any fixed finite automaton inspecting a return, there is an exact finite procedure to decide infeasibility, forced weights or a realizable violating controller. Its obstruction is an integer difference around a closed walk.

The positive results concern explicit experiments. The [source audit](sources/README.md) tests the actual archived tasks separately.

## What is given and what is counted?

The [archived packet](../intrinsic/packet/README.md) has 286 indexed flat covers and one early history. Its twelve signs are fair conditional on the history and allocation. Three observed parities leave nine free sign bits at each early profile. A prior assigning mass $\theta$ to the early history gives each signed word mass $\theta/4096$. No conditional sign argument assigns mass to any flat.

The passive histories are terminal. The [reversible extension](../execution/README.md#the-intervention-and-the-autonomous-tick) deliberately grants additional operations. Keep a name $i$ in a set $I$ of 286 flats and eight early profiles, and a rank $u$ in $A=\mathbb F_2^9$. Thus $S=I\times A$ has $N=150528$ physical states. The raw answer $D$ erases rank on flats and keeps it on profiles. There are 4,382 raw answers.

An F18 turn exchanges one flat and one profile, adding a fixed XOR displacement on either crossing. It fixes every other state. Use the full menu unless a result says otherwise. A manual turn freezes controller memory $k$. The autonomous controller chooses one permitted actor and the next memory from $(i,k)$ alone. Every $(i,u,k)$ is available, and the combined tick is a permutation. Count the current state before each command including idle commands. These are substantive qualifications of the experiment.

### The target

For each actual return of length $L$ from each start, the desired counts are
$$
n_f=512L/N,\qquad n_{v,u}=L/N.
$$
We derive them, whenever possible, from the task. A name alone does not carry these counts. A state at a flat supplies no observable evidence of its pad unless further probing is allowed.

The [projection argument](../execution/README.md#translation-and-the-two-lap-bound) will recur. The autonomous tick permutes the projected addresses $(i,k)$ because it sends a whole rank fibre bijectively onto another. A projected lap adds some $\delta\in A$. A return uses one lap if $\delta=0$ and two otherwise. Translating the starting rank translates every rank on that run.

## What the algorithm can require independently

[F15](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) says $R\vdash q$ exactly when inputs identified by $R$ agree on $q$. Force examines the set of compatible answers. F21 retains whatever is needed for every admitted future. A complete answer to that future question need not enact any particular future.

Here is a direct separation on the original cases. Keep every input, comparison, successor, legal query, and even the full map sending each word to its action. Vary the positive history masses with the same conditional sign law. All answers to these deterministic questions, including the identities of every collision and every minimal repair, stay fixed. The empirical question only arises after specifying how to obtain a run, or the statistical question after specifying a distribution.

### Existing proposals in the source arc

**Cancel any prior operation.** Suppose equality of the answers after a common prefix can always be cancelled. Fix $x$ and an actor $M$. Move $x$ by a prefix to somewhere $M$ is idle. The empty suffix and $M$ now agree. Cancellation gives equality already at $x$. This works for every actor. Transitivity forces the physical reading to be constant. Keeping each word's whole transformation instead permits cancellation but leaves the order of enactment open. [Proof and current sources](sources/README.md#prefix-cancellation-has-an-exact-obstruction-on-the-packet).

**Demand a fresh interaction.** The [recent contact experiment](sources/README.md#two-later-branch-updates) uses a different graph. On this packet, counting only commands that move the physical case gives half the ticks to each side by alternation. That clock excludes $4/147$.

**Use the existing minimax prediction problem.** Even with all placements allowed, any least favourable law for the packet's squared loss gives **zero** mass to flats. With 18 sites, 12 early events and the required $\theta=4/147$, the entire possible interval of optimal average losses is
$$
[14048/7203,\ 275056/21609],
$$
strictly below the robust value $460$. The [exact gap identity](sources/README.md#an-exact-obstruction-in-the-packets-own-prediction-problem) also shows which placements attain the extremes. The game does not require using any least favourable law as a population model.

## A genuine necessity for deciding one hidden claim

In the following experiment the tester has sample access to a fixed unknown Boolean response $q$ on the raw words. Its implementation is unavailable. The tester receives the sampled raw words and their answers. It must decide one specific claim, $R\vdash q$, on the whole domain. The schedule is blind to $q$ and must work from every start. For a known explicit formula, symbolic evaluation may already suffice. This distinction is essential.

**Exact criterion.** A sampled set decides the claim for every possible $q$ if and only if it includes every member of every nonsingleton fibre of $R$.

For necessity, at an omitted member of such a fibre flip just its bit in an otherwise zero table. The observations are identical, but only the unmodified table factors. For sufficiency, every possible collision is tested. Singleton fibres cannot contain a collision. [Lean equivalence](Audit.lean) · [Native four-word table](Oracle.obl).

For $R=i$ this requires all 4,096 signed words. The flats are singleton raw fibres. With raw coordinates and constant one, the alternative tables are actual D7 expressions. A product of matching literals singles out a row.

### How the number 512 follows

Each projected cycle must use at least $512/2=256$ slots per profile. At $K=256$ possible slots, there is only one projected cycle, since every cycle needs every slot at each profile. It contains every flat address too. Its return takes two laps. Each of 512 visits to a profile gives a different word and every flat occurs 512 times. The [eight-bit ring](../execution/ring.py) attains this. No visitation target was specified separately. It followed from the two indistinguishable truth tables.

**The cost matters.** Minimum worst-case duration alone is $N$ ticks. For one signed word the $K$ copies seen at each time over all starts must reach $NK$ starts. The ring meets this bound. So does a [two-cycle tester](robust/README.md#three-controllers-checked-on-every-block) with 2 and 1,022 ticks at two aligned flats. It gets every verdict right. Neither its verdicts nor its optimal deadline imply the weights.

## Protecting the evidence for every F15 decision

The next theorem dispenses with controller minimization, a specific hidden truth table and the choice of a numerical tradeoff between tasks. Fix a sensor $V:S\to Z$. Consider every pair $R,Y$ of finite functions of its output. A failing test $R\not\vdash Y$ is witnessed by two rows. How many **individual ticks** must an adversary erase to hide every such witness?

Compare controllers for the same duration $T$, any positive common multiple of their full permutation periods. Each guarantee simply scales when $T$ is multiplied. For each pair of questions take the worst starting point. A controller dominates another if it protects each pair at least as well and at least one pair strictly better. The operational requirement under investigation is to be undominated.

**Theorem.** With the menu and clock above, a controller is undominated exactly when, on every return, every sensor output occurs in proportion to the size of its physical fibre. In particular for $V=D$ this is precisely the 512-to-one rule.

### Proof of the bound

Let $b_f(s)=[Y(V(s))\ne f(R(V(s)))]$ for a candidate decoder $f$. A surviving set satisfies F15 exactly when it agrees with some decoder. So the deletion price on the run from $x$ is the minimum over $f$ of $\sum_{t<T} b_f(P^t x)$, suppressing the memory argument. Let $c$ be the minimum price over starts.

For fixed $f$, sum the upper estimates for $c$ over all $NK$ starts. Each prefix of the tick permutation uses each state precisely once per slot. Cancelling $K$ gives
$$
Nc\le T\min_f\sum_{s\in S}b_f(s).
$$
This counts an array by columns. No start was sampled with a probability. [Lean proof](robust/Detector.lean).

## Why the bound has a unique observable consequence

The [physical construction](physical/README.md#exact-memory-spectrum) with 9,216 slots visits every physical state 36 times. It attains every upper bound at once, for any $V$. For raw and coarser sensors the earlier eight-bit controller also attains all bounds. Thus an undominated controller must attain them all.

Take $R$ constant and $Y$ the indicator of a sensor value with fibre size $m\le N/2$. The full-table minimum is $m$. Every start must therefore exhibit at least $Tm/N$ copies, or deleting those copies would suffice too cheaply. The prefix sum for that indicator forces equality at every start. At most one fibre is larger, and subtraction handles it. Conversely the resulting sensor counts replicate every decoder loss exactly in the required proportion. This proves both directions. [Raw proof](robust/README.md#pareto-comparison-for-all-raw-f15-questions).

If controller memory is also charged among correct full raw auditors, the 256-slot ring attains simultaneously the smallest possible memory and every upper bound. This does not make a real packet perform an audit.

### Does one yes-or-no decision suffice?

Yes. The output is either stuck, or a permitted fixed word on a copy is followed by the any-negative question, recoverable from $D$. Decide whether the output is constant. Optimize the guaranteed fraction of a block that must be erased to make the two cases indistinguishable. This problem uses no specified prior, calibration or target count.

Each working truth table is an eight-name mask with one signed word missing. The sharp distance is $4095/N$. Equality forces each length-$T$ block to have the exact raw counts, so $N\mid T$. At the first optimum, 4,094 erasures are tolerable. Allowing one fewer already admits a wrong law at the same crossing. If instead we identify the particular working table at a known start, the optimal distance is only $2/N$, attained even with 2 versus 1,022 flat visits. [Proof, constructions and controls](robust/README.md).

## Which sensors actually force the raw ratio?

A weaker sensor might still suffice because starting at another rank translates the samples. We can decide this exactly. For each output $z$ define the indicator $b_z(i,u)=[V(i,u)=z]$. For a frequency $a\in A$ form the integer matrix
$$
M_a(z,i)=\sum_{u\in A} b_z(i,u)(-1)^{a\cdot u}.
$$
Rows are outputs and columns are names.

**Sensor theorem.** Undominated protection of the tests on $V$ forces the raw weights on every return of every admissible controller if and only if

* $M_0$ has column rank 294.
* For every $a\ne0$ the row space of $M_a$ contains all eight curved coordinate vectors in $\mathbb Q^{294}$.

If $V$ factors through $D$ the second requirement reduces to rank eight, since its flat columns vanish at nonzero frequencies. For a sensor that can see flat pads, rank alone can be misleading.

### Diagonalizing the translated tests

Let $d(i,u)$ be the deviation of one actual return law from $1/N$ at that physical state. Here $1/N$ is the reference constructed in the preceding proof. For an undominated controller the sensor theorem's input equations are
$$
\sum_{i,u} d(i,u)b_z(i,u+t)=0 \qquad\text{for every }z,t.
$$
Indeed translating the initial rank by $t$ translates the entire run. Taking the Walsh transform in $t$ gives $M_a\widehat d(a)=0$, where $\widehat d_i(a)=\sum_u(-1)^{a\cdot u}d(i,u)$. The change of variable $u+t=x$ proves the factorization. Applying the transform twice multiplies by 512, by cancellation against a coordinate with opposite sign. [Lean proof](Sense.lean).

For the raw read, the corresponding conditions are precisely $\widehat d_i(0)=0$ for every name and $\widehat d_v(a)=0$ for each profile and every nonzero frequency. The row conditions give all of them.

## Why a failed matrix test is a real counterexample

If either row condition fails there is a rational vector $z$ in the corresponding kernel with a required nonzero coordinate. Set
$$
d(i,u)=z_i(-1)^{a\cdot u}.
$$
Its total is zero by character cancellation, or at frequency zero by summing the output rows. The two strictly positive rational laws $1/N\pm\varepsilon d$ for small rational $\varepsilon>0$ give all the required sensor counts under all translations. Both violate the raw ratio at the reference start.

Build equal-length projected cycles for the two laws. In each start with the same closed walk through all physical states using the full exchange menu. Increase its duration by inserting idle commands at individual occurrences until each physical count equals the prescribed rational mass times a common, sufficiently large denominator. Such commands exist at each name. Each name has the same total across both walks by cancellation of the perturbations.

Number the occurrences separately at each name across the two walks by the common set of memory values. At the corresponding address store the command and next slot. These instructions are independent of rank. The projected cycles partition the addresses and each rank map is bijective, so the combined machine is reversible. Each reference walk closes with zero displacement. Other starts just rotate and translate one of them. The controller meets the sensor optimum on every return. It supplies the counterexample promised by the failed row condition.

### A smallest alphabet

At least **294 output symbols** are necessary by the zero-frequency test. This many suffice. Keep distinct flat labels. On profile $v$ emit its own label at rank zero and otherwise the label of flat zero. At nonzero frequencies the eight profile output rows are precisely the required coordinate vectors. At zero those rows together with the flat output rows have full rank.

This sensor uses the granted raw read. The special word can also be chosen differently at each profile. The proof never asks that an unphased report predict its own replacement.

## The historical comparison is short by exactly four gates

Keep the name and the [historical answer](../intrinsic/packet/README.md#what-the-sign-readings-preserve). On a profile, removing the known parity of $v$ leaves $h=u_6\oplus u_7\oplus u_8$. The translated indicator rows see just frequencies zero and $h$ at each profile. Their span has dimension $294+8=302$, versus $294+8\cdot511=4382$ for the raw requirements. Thus **4,080 independent raw contrasts remain invisible**.

Supply the nine rank bits to a D7 circuit at each profile, with fixed zero input on flats. Only **one** additional output bit may be kept. XOR is free and each binary product is a charged change gate. Count gates producing the extra bit, excluding the installed input bank, naming and later analysis. Write $x_j=u_j$ for $0\le j<8$. These bits together with $h$ are invertible coordinates. Keep
$$
g=x_0x_1\oplus x_2x_3\oplus x_4x_5\oplus x_6x_7.
$$
The Walsh coefficients of $(-1)^{xy}$ are $2,2,2,-2$. Taking four disjoint products of these sign functions gives magnitude 16 at every frequency of the eight $x$ bits. The joint output $(h,g)$ also makes $(-1)^{h+g}$ readable. Together these two signs cover all nine-bit frequencies. Since the name is known, each profile can be isolated. The sensor theorem now forces every raw count under optimal protection.

### What is still hidden?

At either $h$, one additional answer class still contains 136 ranks and the other contains 120. The current bits cannot determine even $u_0$. The proof needs the translated starts, which are legal in the product domain. It never identifies a single sample with the full rank. [Native table](Sensor.obl) · [Exact spectra](sensors.log).

This is a conditional cost. If the free signs are unavailable as inputs, the four gates cannot read them. No additional bit is installed by the original passive packet.

## Why an arbitrary XOR circuit cannot do better

Suppose $\ell$ independent linear rank parities are already retained with the name. Let $r=9-\ell$. For one more Boolean output the minimum number of binary products to force the raw weights through the sensor theorem is
$$
m_{\min}=\begin{cases}0&r=0,1,\\
\lceil r/2\rceil&r\ge2.
\end{cases}
$$

**Lower bound.** Fix one profile. In topological order, each input to a product gate is an affine form of the original bits plus an XOR of earlier product results. Thus $m$ products introduce at most $2m$ original input linear forms in their inputs. The final bit is an affine form plus a Boolean function of those $2m$ forms. This includes reuse of earlier gates.

The sign of that Boolean function is invariant under the common kernel of the forms. Pairing terms separated by a kernel element shows that its nonzero Walsh coefficients can lie only in their span. The final affine term translates this support. Hence modulo the span of the $\ell$ retained parities, the extra sign touches at most $2^{2m}$ frequency classes. Arbitrary downstream functions of the retained answers add only the zero class and translates by the retained span, since the sign characters of the output bits span all their functions.

Every nonzero class must be touched. For $r\ge2$ this requires $2^{2m}\ge2^r-1>2^{r-1}$. Integrality proves the claim. This also applies if constants and the name are freely available to the circuit.

**Attainment.** Choose complementary coordinates. For even $r$ use disjoint pairs as above. For odd $r\ge3$ take the product of the first three bits using two gates and pair the rest. The sign of a triple product is one except at 111. Its constant coefficient is 6 and the other seven have magnitude 2. The disjoint product again covers every frequency. One remaining coordinate may be copied free. [Integer check](sensors.py) for all ten values of $r$.

## When stronger inspection makes the weights impossible

An [earlier theorem](../obligation/README.md#a-single-immediate-question-already-forces-the-full-fibre) shows that the manual futures of one exceptional-word question distinguish every physical state, including the rank stored on a flat. If one tries to require inspection of all these distinctions on the autonomous run, what happens?

Keep the signed words and expose $d$ specified flat bits by manual probing on copies. In this paragraph $d$ counts bits. Decide from samples whether an unknown Boolean function of this enriched report is constant. By the hidden-claim theorem every possible input must occur. The controller still sees just name and memory. A flat block holds rank constant. In one projected lap it takes at least $b=2^{\max(0,d-1)}$ blocks at each flat to expose its $2^d$ answers in at most two laps. Each block needs a separate preceding profile tick. Hence
$$
K\ge\max(256,\lceil286b/8\rceil).
$$
The [construction and proof](physical/README.md) give equality and imply $256\mid K$ for exact counts on all returns.

### The two different thresholds

For zero through three bits, $K=256$ is optimal and forces the weights. At four bits the minimum is 286. At five through nine it is 572, 1,144, 2,288, 4,576 and 9,152. **None** of these six minima permits the ratio. The first feasible memory with full physical inspection and exact weights is 9,216.

At the full-inspection minimum the best possible total variation distance of the raw law from the target is $1/7007$. The worst is $11815/448448$. Both extremes retain the exact historical crossing, and can agree in the displayed name and historical answer through arbitrary interleaved autonomous ticks and manual turns. Even at 9,216 slots changing two commands preserves full inspection and spoils the weights. [Exact replay](physical/check.log).

It matters which rows must be audited. A demand to preserve more distinctions need not move the minimizing process toward the proposed geometry.

## The full obstruction for qualitative tests

A counterexample can do more than change two counts. Fix any positive finite horizon $h$ and any finite list of strictly positive rational laws on $S$. Any choice of positive rational raw laws can be lifted by splitting each flat mass equally.

**Realization theorem.** There is a single blind reversible controller with a designated return for every law on the list, all of the same length. Every return, even from undesignated starts, visits every physical state and realizes **every** length-$h$ string of legal actors from every physical state. The designated returns have the same ordered sequence of successful turns and physical states after deleting idle ticks.

Consequently all laws can give the same full set of observed bounded histories and the same answers to every support-based preservation test on them. The family includes the laws with fair signs in the early history and **any** positive rational assignment of relative history masses. These are actual command counts.

### Proof

For each desired law add its 293 cyclic permutations of the name coordinate to the list, allowing repeats. For each batch of 294 the sum of the name masses is one at every name. This is an allocation of available addresses in a controller. No start will be averaged with another.

Take a common reference state. For each pair of a physical state and an actor word of length $h$, walk there, execute the word, then undo it and the approach. Concatenate the excursions. On a separate part of the same tour create an insertion site at each physical state by walking to it and back. Use a site inside a moving passage, with an incoming and outgoing crossing. Such paths exist by transitivity, including a two-turn excursion for the reference state. No insertion splits a requested word.

Take $L$ a common denominator large enough that each desired count $L p_s$ exceeds the visits already made to $s$. Fill each deficit by an idle command repeated at its site. Use the same idle actor there in all copies. Every tour closes with zero displacement. They have the same commands apart from numbers of repeats. Their combined name counts are equal, so the slot numbering construction gives one controller.

## Correct decisions, minimal futures and arbitrary counts

Other starts rotate and translate a tour. Translation commutes with each actor, so saturation of physical states and length-$h$ words persists. It follows that every projected address is on a full-support lap. With the transitive manual menu the entire controller is reachable from any start if the cycles share slots through a connected chain.

One can ensure this last property directly. Reserve distinct slots, one per adjacent pair of tours, increasing $L$ if necessary. Put that slot on one flat in the first tour and one profile in the next. A manual exchange joins them. Complete the occurrence numbering independently at each name. The reserved positions may use the same shift at each join by assigning matching reference ranks. Within a tour, transitivity at any slot allows arbitrary rank changes at fixed name. All moves are invertible.

### Even minimization by F21 need not reduce the controller

Make one more padding site at a designated flat, using a separate visit between crossings. Its length in each tour is chosen larger than every unpadded run and distinct across tours. Take $L$ large enough that **all** ordinary variable runs are longer still. Subtract the extra ticks from the ordinary allocation at that state. This creates one uniquely recognizable flat run per tour using only a name already present.

Hence distinct projected addresses have different infinite name futures. The distinguished run identifies the tour and eliminates every nonzero period within it. At equal projected addresses, different ranks can be exposed on a profile by a manual word. Thus even the raw read's full F21 machine has no two augmented states that can be merged. One can also use a single exceptional-word question, since a manual suffix separates any two physical states, independently of memory.

This rules out the proposed inference from a minimal implementation of the given behavior. Minimizing over **different** controllers for a specified task remains meaningful and gave the positive result above. An ordered trace with its idle ticks included still distinguishes different timings, as required by [F13](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md).

## A fixed finite observer can miss every rational alternative

Strengthen the preceding theorem. In advance, specify any finite collection of finite automata that read a complete return one letter at a time. A letter can reveal the entire physical state and the chosen actor. The memory address is private. The machines may test order, residues, consecutive patterns and any other regular property.

**The same construction can make the transformation on all observer states identical at corresponding tour boundaries.** The set of joint results over all cuts of a tour can also be made identical across tours for any fixed common rank translation.

### Proof using finite powers

Use the product of the automata. For each letter its transition map $a$ lies in a finite monoid. Some two powers agree, whence $a^{n+p}=a^n$ for all $n\ge b$. Use a common threshold $b$ and a common positive multiple $p$ of all periods. [Lean proof](Clock.lean).

Repeat the fixed base walk $p$ times before adding the variable holds. Use a fixed copy of each insertion site. Take $L$ so all the prescribed counts are multiples of $p$. Choose every additional hold length a multiple of $p$ exceeding $2b+p+1$, including any distinguished run's padding, leaving the other copies untouched. The duration of each variable stretch now gives the same transformation in every tour, including after translation.

A cut in a fixed part therefore matches exactly. For a start inside a variable stretch, keep the current letter and split the remaining repeats into the pieces before and after it. To lengthen by $p$, add to a piece already of length at least $b$. To shorten by $p$, remove from a piece of length at least $b+p$. Such a piece exists at each step down to the smaller length by the chosen threshold. The two piece transformations are preserved separately. This proves both inclusions for the sets of results, without identifying their multiplicities.

This theorem does not say every finite test accepts the constructed tours. It says no finite list fixed in advance can **recognize exactly** the target across all controllers. Include a uniform law and a biased law on the list. For a controller exact at every start use just the uniform tour with the same template. For one violating the target use the full batch. All the reported sets agree.

## The same moves on three packet returns

Consider three projected laps. For each rank $u$ take 288 segments indexed by $j=0,\ldots,287$. Each visits profile $j\bmod8$ for six ticks and then flat $j\bmod286$. The last exit changes to the next rank, wrapping after 511. On all other crossings the shift is zero. Holds use idle actors.

Each profile sees each rank 216 times. Most flats also get 216 ticks per rank. For the two repeated aligned flats distribute the following totals over their two visits.

* Lap A gives 216 and 216.
* Lap B gives 108 and 324.
* Lap C gives 324 and 108.

Number slots across the three laps. The program has 331,776 memory values. Each return has 32,514,048 ticks, including exactly 294,912 successful turns. The [compressed check](tours.py) verifies every block, entry and exit, the common moving trace, the distinguishing flat run and both signs of the transfer. Flat weights relative to one signed word are $(512,512)$, $(256,768)$ and $(768,256)$. Sign fairness and the two flat-type totals are unchanged. All give
$$
d=6/7,\qquad U=4/147,\qquad r^2=16/21,\qquad 16U/3=r^4/4.
$$
The given pivotality wiring survives too.

### Twelve ticks suffice to see the operational issue

With two flats $A,B$ and one profile having ranks 0 and 1, compare these raw words, grouped in halves:
$$
0AA0BB\ \ 1AA1BB,\qquad 0A0BBB\ \ 1A1BBB.
$$
All 256 pairs of binary functions on the four raw symbols have identical F15 verdicts on the two words. The least number of deletions hiding the nonconstancy of the $A$ indicator drops from four to two. [Rows.obl](Rows.obl) erases positions 1 and 7, counting from zero. The first still exhibits both answers and the second loses one. The second word and the version with flat durations reversed fit together in a reversible controller. [Counts](tours.log).

## Even observing every tick can leave the sign law completely open

Here is a second obstruction with a different observer. Keep the current name, memory and the linear parity $h$ of rank. Grant $h$ even on flats. Thus the historical comparison is known. Tick times and all manual interventions remain visible. The identity of the autonomous actuator and other rank coordinates are not observed.

**Exact result.** Two strictly positive rational physical laws can occur on designated returns with the same observed trace from the same physical and memory start, in two machines that agree after **every** interleaving of ticks and manual turns, if and only if their $(i,h)$ marginals agree. The machines can have the same memory and same name and slot updates.

Necessity follows by counting visible letters over a common multiple of the periods. For sufficiency plan two aligned walks from the same state. Within each $(i,h)$ class, arrange a separate visit for **each pair** $(s,t)$ of possible states of that class. Enter both states from the same helper of the opposite type, then return to it. Such an entrance uses two shifts of equal parity, one in each program. The return undoes it. Join the helpers and close the walks by identical paths.

The resulting skeleton uses the same number of visits in each class on both sides. Take the desired common length large enough that both lists of integer quotas exceed all skeleton counts. The two residual lists in a class have equal totals. Match their units arbitrarily. At the visit for $(s,t)$ add as many common idle steps as the multiplicity of that match. This realizes every count, preserving the aligned name and parity at every tick.

### From two walks to two controllers

If the common name totals already agree across names, use these walks alone. Otherwise choose a larger common slot budget and fill the missing slots of each name by one identical auxiliary closed walk, visiting each name and padding with holds. Assign slots in the same order in both machines. The tables have identical projected motion and their shifts differ only in $\ker h$. Induction proves agreement from every common input under every mixed word. [Lean induction](../obligation/Blind.lean).

## The information that the comparison cannot price

Keep all name masses $1/294$ and both parity classes equally frequent at each name. Take the first physical law uniform. In the second, in **each** of the 256-word parity classes at a profile choose any positive rational conditional distribution. The preceding theorem gives actual executions. The first controller has exact weights on every orbit. Initial rank translations in the second permute its hidden counts.

Choose one word of a class to have conditional mass $1-\epsilon$ and assign the others $\epsilon/255$ each, for rational $0<\epsilon\le255/256$. Then the conditional entropy in bits is
$$
H(u\mid v,h)=h_2(\epsilon)+\epsilon\log_2 255 .
$$
The value eight is attained and zero is approached while retaining full support. By continuity the closure of the attainable values is the entire interval $[0,8]$. The controller size can grow. No bound for a fixed controller is being evaded.

Meanwhile the observed profile comparison is still fair, its defect is one within each profile, and the aggregate geometry stays at the historical crossing. The sign flip remains algebraically pivotal precisely on the early side for the given wiring. The nonuniform conditional laws are execution countermodels, not substitutes for the packet's conditional sign premise.

### Keep even the historical sign law

If conditional fairness of all twelve signs is imposed on occurrence counts, redistribute mass between two aligned flats as in the three-lap example. The crossing, signed frequencies, and all support judgments persist. The different named flat frequencies are then visible if the clock and flat labels are read. There is no claim that different raw weights can give identical raw histories at every tick.

## A decision procedure for a proposed operational requirement

A finite observer can impose useful sufficient conditions even though none recognizes exactly all balanced machines. We now classify the requirements of this form that force the weights.

Fix a finite alphabet of the given actors and a **finite automaton**. At each possible start it reads one least full return, with a boundary supplied. Its letters may include the full physical state and the enacted actor. Require acceptance from every start. The controller is blind and reversible, with arbitrary finite memory as before. This includes finite combinations of regular tests. Comparisons between two entire runs, unrestricted optimization, and unbounded arithmetic tests are outside this class.

### Compile one projected lap

A projected word lists the current name and selected actor at each tick. Check the name successor and cyclic closure, and accumulate the XOR shift. Guess a starting name and net shift $\delta$, checking both at the end. Require at least one tick.

Demand success for every initial rank. For $\delta\ne0$ the physical word has a second lap translated by $\delta$. Require success at every rotation of that physical word. These checks are finite. To recognize words having a rejecting rotation, nondeterministically choose a cut, save the transformations of the two pieces and compose in reverse order. Determinize and complement. To test two laps from one projected word, accumulate transformations of this new automaton on both decorated laps in parallel, then compose in order. Finite intersections handle all ranks.

Use a graph with a common root, zero-cost start and end edges, separate branches for the guesses and a reset to the root only at acceptance. Fix rank zero at the first tick as reference. Each real edge carries two labels.

* The first counts just its projected name.
* The second counts the raw letter on the reference lap and, for $\delta\ne0$, on its translated mate. Use the contrast vector with entries $n_f-512n_w$ for every flat $f$ and signed word $w$.

A trip from root back to root gives one projected cycle. Its contrast is zero exactly when it has the required return counts. Any other starting rank permutes the signed labels, so zero is independent of that choice.

## Which graph edges can occur in a controller?

A word accepted in isolation need not fit a controller. The product domain demands the same total number of projected slots at each name. A multiset of trips is implementable exactly when those name totals agree and are positive. Necessity counts addresses. Sufficiency numbers occurrences separately at each name and stores the next command and address. A projected word can repeat a shorter label sequence. The distinct slot addresses still make the installed cycle have the stated length.

### Remove unusable edges

Apply these two operations to the graph until neither deletes an edge.

1. Keep edges reachable from the root that can return to it.
2. Keep edges positive in some nonnegative circulation with equal aggregate name totals. This is rational linear feasibility. Impose flow at least one on the edge in question, since scaling is free.

Every controller survives both operations. Conversely, in the nonempty final graph add one supporting circulation per edge and clear denominators. This gives a positive integer circulation $F$ on a graph connected through the root. Euler traversal from the root, cut at returns, gives accepted trips with equal aggregate totals. More explicitly, follow unused edges until returning, then splice unused circuits at visited vertices until every edge has been used. Balance prevents stranding and connectivity ensures a splice while edges remain. If nothing survives the requirement is infeasible.

### Every surviving root walk really can occur

Take any closed walk $W$ at the root of length $l$. Reserve one copy by subtracting its edge counts from $(l+1)F$. All residual counts remain positive and balanced at graph vertices. Euler traversal of this residual gives the other trips. Their name totals alone need not agree. Restoring $W$ restores the equal totals of the scaled circulation. This distinction prevents a false inference from individual accepted paths. [Lean arithmetic](Live.lean).

## Exact forcing is equivalent to an integer potential

Write $c(e)$ for the raw contrast vector on a surviving edge, including zero on bookkeeping edges. For any feasible test in this class the following are equivalent.

1. Every controller passing the test has the target weights on each return.
2. Every closed walk from the root has zero contrast.
3. There is a vector of integers $p(v)$ at each surviving vertex, zero at the root, such that for every edge
$$
c(e)=p(\operatorname{dest}e)-p(\operatorname{source}e).
$$

The reservation argument proves the first equivalence by cutting root walks into trips. A potential telescopes. Conversely take any root path to a vertex and sum its contrasts. Two paths to the same vertex must have equal sums because the same suffix takes each back to the root. This defines the potential. [All-size Lean proof](Live.lean) coordinate by coordinate.

### A short negative certificate

Use shortest paths out and back to the root. If an edge violates the potential equation, compare the chosen path to its destination with the path to its source followed by that edge. Use one common return suffix. At least one closed walk has nonzero contrast, with length at most $2n-1$ for $n$ surviving vertices. Reservation embeds the bad trip in a legal controller. The compensating controller can be much larger than this witness.

Thus every forcing regular requirement keeps the partial contrast of a projected lap in a bounded finite set. For a two-lap return that contrast includes the matching second-lap tick. In particular, unbounded consecutive holds at a single physical state defeat forcing. Each such edge has the same nonzero contrast, so a repeated vertex witnesses a violation.

The [exact graph checker](finite.py) operates on the compiled graph. It tests forced, biased and infeasible examples, including a biased path that cannot be used without compensation. Its [independent comparison](finite.log) covers 300 small menus. No feasibility claim for constructing the full-size automaton efficiently is needed.

## Decision

**Forced by a specified task.** A black-box preservation audit forces access to the missing cases. At minimum memory in the reversible experiment the raw audit yields the ratio. Undominated protection of every raw F15 verdict also yields the ratio at every memory size where the optimum is realized, without a cyclic self-update requirement. The sensor theorem says exactly when less information will suffice.

**Ruled out as a foundational inference.** All admitted questions, all their attainable answers and full future prediction do not require an autonomous audit, a least-memory policy or resistance to erased evidence. Correct verdicts can survive arbitrary positive rational occurrence ratios. The actual packet prediction problem cannot supply the proposed prior either. More extensive inspection can even reverse the conclusion at a resource optimum.

**What would change the application.** Evidence that the actual system must protect these specific decisions against deletion, or must run the specified least-memory audit, would make the corresponding theorem applicable. Any proposed finite return test can instead be checked by the graph criterion. The result does not exclude other operational formulations. It rules out deriving the weights from the presently specified primitives and admitted continuations alone.

### Proof status

[Verification and commands](Replay.md) separate the mathematical arguments from the Lean lemmas, exact controller checks and native finite fixtures. The all-size Walsh kernel equivalence and the rooted potential theorem are checked in Lean. The complete controller constructions and reductions to those lemmas are written proofs. Native raw certification still fails on the absent StandardComplexity module. The proof terms check after removing only that unused import in temporary copies. No physical execution or new register rule is asserted.
