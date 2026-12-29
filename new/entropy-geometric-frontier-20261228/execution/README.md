# What forces the 512-to-one ratio?

[Reading copy](Execution.pdf) · [Previous one-bit test](../sweep/README.md) · [Original study](../Report.pdf) · [Exact selector](ring.py) · [Checks](Replay.md)

**There is a finite execution task that forces the weights, with no frequency condition in its specification.** The permission to continue, even with reversible turns and a minimal representation of a given program, does not impose that task. The distinction can be exhibited on exactly the same 572 actors.

### The task

Take the reversible packet extension. Permit a tester to pause the controller, perform any permitted exchange and resume with the controller memory unchanged. At each autonomous tick the controller uses only the visible record and its memory. It chooses a single turn and updates its memory. Require the combined step to be reversible.

From every start the controller must eventually reach **one designated signed completion at each of the eight early profiles**. The tester can recognize these completions. The controller never reads their hidden signs. Minimize the number of controller memory values.

### The answer

The minimum is **256 values, or eight bits**. Every minimizing controller gives the same counts on its least return. Every one of the 286 flat words occurs 512 times. Each of the 4,096 signed words occurs once. In particular the previous one-bit test follows as a theorem. No probability on starts, counting rule over contexts, symmetry of weights, fair-sign hypothesis or crossing equation enters the proof.

At that minimum at least **572 distinct actors** are needed. A local construction attains both minima. It has no command tape or external phase. It still needs the granted exchanges, nine bits of reversible storage on flats, an order of names and a clock counting every autonomous command, including silent ones.

A second controller on the same actors has 512 distinguishable memory values. It meets the same return demands and even reproduces the crossing, but two flat counts become 510 and 514. This is the decisive obstruction to inferring the ratio from the admitted turns alone.

## Which parts come from Obelisk?

Use the [three-block packet](../intrinsic/packet/README.md). The visible record $i$ is a named flat or the three early profile bits $v_j=b_j\oplus b_{j+3}\oplus b_{j+6}$. Here $b$ and $a$ are minus bits on the nine $z$ and three $c$ glides. The six low $b$ bits and three $a$ bits form the hidden rank $u\in A=\mathbb F_2^9$. At a profile, $(v,u)$ recovers all twelve signs.

A flat has only the empty word. The [reversibility obstruction](../weight/README.md#the-missing-nine-bits) requires 512 physical states there for an exchange of whole fibres. These nine extra bits are erased by the raw report $D$. They are separate from controller memory. The tester sees $D$. The actual [passive counters](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/hardness.md#L5-L15) do not. Completed histories cannot be connected by appending firings.

### The intervention and the autonomous tick

Grant single [F18 turns](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) legal on the entire extended packet $S$, each projecting to one flat-to-curve transposition. Assume each $s\in S$ is an admissible physical input with some controller memory. Let $R(s,k)$ mean this pair is possible. Pausing must permit each turn with $k$ fixed, leaving a possible pair. This is an availability condition. No frequencies are attached to interventions. All counts concern uninterrupted operation.

Require eventual arrival at $(v,0)$ for every $v$ from every possible pair. The choice zero is arbitrary. Any fixed reference rank at each profile works. The actuator receives no success flag. Reversibility here means the next combined state determines its predecessor. It need not repeat the same actor on the next autonomous tick.

**The product is forced.** Freeze $k$ and replay the physical actors of a successful run as manual turns. This carries any possible pair to the same designated physical state while leaving its memory fixed. Reverse a second run's actors there. Since each actor is an involution, every physical state now admits every occurring memory. The action connects $S$. [Lean proof](Interrupt.lean).

The [D6 amendment](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md#L27) and [D7](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md#L25-L40) leave the law and selector to the formulation. The [source audit](sources/README.md#source-boundary) checks the later developments too.

## How one target forces 512 different answers

In the [single-turn theorem](../sweep/rank/README.md#normal-form-when-all-completions-communicate), connected action on completions forces translation coordinates on each fibre. An idle turn fixes every state there. A closed visible walk adds a binary displacement, of order at most two. All comparisons with the legal span are blind to this displacement. In the explicit construction the rank coordinates are the actual nine sign bits. A change of coordinates can relabel ranks without changing their counts.

Write $K$ for the number of memory values and $x=(i,k)$ for the controller's available information. A controller without hidden-rank feedback must have the form
$$
P(x,u)=(g(x),u\oplus s(x)).
$$
If two different $x$ have the same $g$-image, their entire rank fibres have the same image. Reversibility therefore makes $g$ a permutation. Reversibility of the individual turns alone does not suffice.

### Translation and the two-lap bound

Fix a start $(x,u)$ and a desired rank $r$ at $v$. The start $(x,u\oplus r)$ follows exactly the same projected path with every rank translated by $r$. When the latter hits $(v,0)$, the former hits $(v,r)$. Thus the single return demand at $v$ is equivalent here to visiting every rank there. The product just proved makes all these alternative starts legal.

Consider a cycle $J$ of $g$. A lap adds the XOR $\delta_J$ of its shifts. The full return uses $t_J=1$ lap if the shift is zero and $t_J=2$ otherwise. If $n_v$ slots in this cycle have profile $v$, then
$$
512\ \le\ t_J n_v\ \le\ 2n_v\ \le\ 2K .
$$
In particular $K\ge256$. At equality each such cycle contains **all** slots of $v$. Two disjoint cycles cannot do so. There is exactly one projected cycle, and the full return takes two laps.

A single designated profile already forces the visible multiplicities at this minimum. To force the signed multiplicities, apply the same argument at the other seven. Each has 512 visits for 512 different ranks. [All-size Lean proof](Force.lean) · [Dependency log](lean.log).

## The terminal inequality is now a conclusion

At equality, a return from any start has $2\cdot294\cdot256=150528$ ticks. Each flat appears twice per controller value. Each signed word appears once. The extended states themselves need not all occur. At a fixed visible record and memory, a run sees only two ranks.

Let $C$ be the eight curved records and $e$ the all-positive signed word. As in the [terminal test](../sweep/README.md#one-recoverable-question-forces-the-ratio), ask whether any early sign is negative,
$$
q(s)=[i(s)\in C]-[s=e].
$$
On a copy at every tick apply the same manual word $W$ before reading $q$. Its visible permutation is $\pi$. The query becomes
$$
q(Ws)=[i(s)\in\pi^{-1}C]-[s=W^{-1}e].
$$
By [F15](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md), $D$ recovers the answer exactly when $W^{-1}e$ is curved. An excluded flat rank would split an erased fibre. Every allowed test therefore gives the same number of yes answers,
$$
8\cdot512-1=\boxed{4095}.
$$
[Answer.lean](Answer.lean) checks the count from the return conditions and the displayed form of the read. This proof does not assume a no-increase inequality. It derives equality on **each** orbit separately.

### Why the proof is sensitive to the optimization

For general $K$ with the same return requirements, every projected cycle uses at least 256 slots per profile. For $256\le K<512$ there is still just one cycle, forcing equal visible frequencies. But equal signed multiplicities require $512\mid t_J K$, impossible for $257\le K<512$.

More generally every exact cycle uses a multiple of 256 slots per visible record. Summing over cycles gives $256\mid K$. Disjoint copies of a minimum controller show sufficiency for existence. [Larger controllers](selector/README.md#exactly-what-the-minimum-buys) can also violate the ratio at every larger multiple. This is a theorem about minimizing the actual number of memory values among policies meeting the task. Reducing a given policy by future equivalence is a different operation.

## Two actors per flat are necessary and sufficient

At minimum memory every signed word occurs just once. Consider any maximal flat block in the cyclic run. A silent step never moves the physical state. If the exit used the same actor as the entrance, its involution would return the preceding curved signed word unchanged, duplicating it. There are 4,096 curved ticks, so these are different tick positions. Every flat needs two distinct actors and an actor is incident to just one flat. Thus **572 are necessary**. [Lean counting and reversal lemmas](Interrupt.lean).

### A local construction attaining both minima

Use the [312-dimensional comparison](../sweep/README.md#why-a-single-turn-restricts-the-hidden-state). A command $(f,v,d)$ means the actor $r_f+r_v+\sum d_jp_j$ and exchanges the two records with rank XOR $d$. Number the profiles $0,\ldots,7$ cyclically. Divide the 286 named flats into eight successive groups of sizes
$$
40,\ 40,\ 40,\ 40,\ 39,\ 39,\ 39,\ 9 .
$$
Each flat in group $j$ has one edge to profile $j$ with zero shift and one to $j+1$ with zero shift except in group seven. There the second edge of local flat $b=0,\ldots,8$ has shift $2^{b+1}-1$.

At profile $j$ with controller byte $t$, choose local flat $t\bmod m_j$ in a group of size $m_j$ for $j<7$. At profile seven choose the number of trailing ones of $t$. Call the resulting flat $F_j(t)$. A slot $t$ is marked for flat $f$ when $F_j(t)=f$.

Enter the chosen flat just after its **previous** marked slot, cyclically. At an unmarked slot perform a turn on another flat, silent here, and increment the byte. At a mark exit to the next profile, retaining the byte except for an increment at the last segment. The exit is at the original $t$. All decisions use only the current record and byte. [Code](ring.py) · [Native gate](Gate.obl) · [Shift circuit](Mask.obl).

The group sizes and name order are construction choices. The theorem did not assume them.

## Why the selector works without a tape

The selector is expressible using D7 with constant one. Each output bit is the XOR of the disjoint products testing its accepted input rows. The arithmetic description avoids listing that table. No gate minimum is claimed.

At a given flat, the cyclic intervals from just after one mark through the next mark partition all byte values. Every interval is used once as $t$ runs through its marks. On the curves the projected motion simply advances the profile, then increments $t$ on wrap. Thus the projected update is one cycle of $294\cdot256$ addresses. This certifies invertibility of the full update.

Starting at profile zero with byte and rank zero, the shift at the end of segment seven is precisely $t\oplus(t+1)$, where the sum on the right retains the ninth bit. It is the mask of ones determined by the trailing ones of $t$. The first lap sees rank $t$ at every profile in layer $t$. The second sees $t\oplus256$. Rotation and constant rank translation cover all starts. Every sign target is reached. As every record occurs and one curve reaches all ranks, paths of exchanges connect all physical states.

The transition from profile seven into the last flat occurs once per projected lap. A rotation preserving the entire visible sequence must preserve that occurrence. Consequently the byte on this run is recoverable from one projected lap of visible history. The byte is real predictive memory. No choice of a distribution for its initial value is needed.

### The earlier 4,000 actors also suffice

The [previous command list](../sweep/optimal/commands.txt) gives a second existence proof with no new permitted turns. Keep the successful moves of a 147-period visible lap. There are 256 departures per curve and 1 to 18 per flat. Fill out each flat to 256 slots with silent commands from the same menu. Name the slots of each record by order of visit and store the chosen actor and next slot at each address. The replay verifies all 75,264 addresses, the lap XOR 256 and all raw counts. [Compiler](reuse.py) · [Check](reuse.log).

These are two different resource questions. The previous 4,096 lower bound counts positions in a repeated, predetermined list. Here the controller may branch on the current record. Its 256 memory values do not bound the size of the combinational decision table.

## The exact price of being able to resume

Remove the demand that an arbitrary physical intervention can be followed by resumption with unchanged memory. Compress every flat block of the ring construction to its single exit tick. On entering a flat keep byte $t$ and immediately use its marked exit next. Only its marked slots are now legal.

This controller is still invertible on its reachable domain, still blind to rank and still visits every signed word once per return. It uses **the same 572 actors in the same order on every successful exchange**, including the extended inputs. The maximum number of memory values per record is still 256.

| Quantity | Resume after any turn | Compressed |
|---|---|---|
| Projected states | 75,264 | 4,096 |
| Ticks per return | 150,528 | 8,192 |
| Moving turns | 8,192 | 8,192 |
| Visits per sign word | 1 | 1 |
| Visits per flat | 512 | 2 to 256 |
| Curved mass | $4/147$ | $1/2$ |

**Explicit failure.** At profile zero with byte 1, manually take the entrance actor of flat zero. Its memory value 1 is not marked at that flat. The compressed controller has no such address. The full one can resume. This distinction is an availability test, visible before any frequencies are computed. [Side-by-side replay](ring.log).

**Sharpness in the reduced model.** Keep all ranks possible at every installed address. The translation argument still requires 4,096 different curved words in one full return. Each entry can cover just one, since silent turns leave the rank unchanged. At least 4,096 flat ticks must precede those entries. A projected lap accounts for at most two visits per address, hence at least 4,096 projected addresses are needed. The compressed controller attains this bound. At equality every tick moves and the mass is necessarily $1/2$.

Thus even a prescription to minimize memory needs an explicit statement of which continuations must remain available. The two minima yield different geometry.

## Countermodels on the same exchange menu

The following controls retain the very same set of 572 legal actors and allow every physical interruption. They isolate the role of memory size and rank access. [Same-menu replay](same_menu.py) · [Counts](same_menu.log) · [Feedback replay](ring.log).

**One extra memory value.** Insert a silent tick just before slot zero at each record. Each of the 294 records now has 257 memory values, and each still has the same total frequency. Of the 4,096 signed words, 4,080 occur once and 16 occur twice. A single extra slot defeats the conclusion about signed weights.

**Twice the memory.** Take two copies of the original controller. Move one silent slot of aligned flat zero from the first projected cycle to the second and one of aligned flat one the other way. Link the neighboring addresses around each transfer. The update is still a permutation and every start still sees every signed word exactly once.

| Visits | Flat 0 | Flat 1 | Every other flat | Each sign word |
|---|---|---|---|---|
| Minimum controller | 512 | 512 | 512 | 1 |
| First cycle | 510 | 514 | 512 | 1 |
| Second cycle | 514 | 510 | 512 | 1 |

All successful exchanges agree after aligning the initial rank and rotation. Each projected cycle still has the unique transition into the last flat. The cycles have different named flat counts. Thus no two projected positions have identical infinite visible futures. [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) cannot merge away the difference. An exchange of the overweight flat with a nonexceptional curve raises the terminal yes count by two.

**One extra input bit.** Let the controller see $[u=0]$. Exchange a 16-tick and a 40-tick visit to flat zero in two physical orbits by interchanging entrance memory updates and exit memory updates at four states. The orbits have the same signed words. Flat zero now receives 536 and 488 ticks respectively. All physical turns and the combined update remain reversible. The projection to record and byte no longer determines the update.

## How much of the task is necessary?

### One designated completion per profile

There is no condition on the order, deadlines or number of successful returns. The tester need only demand eventual access to the specified word at each requested profile. Within this class of per-profile requirements, omitting even one profile loses the general guarantee.

For example, in the ring change the shifts on entering and leaving profile one at byte 1 by XOR with 1. These are two changed actor choices, granted in this control. The second change undoes the first. All slots and every other profile are unchanged. At that profile alone, ranks 0 and 256 occur twice while 1 and 257 are missing on the reference run. Every other target still works from every start. [Check](ring.py).

### Reversibility of the selected step

Each allowed F18 command is individually an involution. A selector can nevertheless map two addresses to one. The [merge control](selector/README.md#exactly-what-the-minimum-buys) removes one flat slot from the projected cycle and sends it into that cycle by an idle turn. Every start eventually sees every signed word, yet the repeating count of that flat falls to 510. The extra state is transient. This control changes the combined update, retaining individually reversible turns.

### Which hypotheses have now been separated?

* A single attainable target from every start plus manual resumption forces the product domain. It gives no clock or cost criterion.
* At minimum memory, one profile's return task suffices for equal visible weights. It cannot certify the internal signed law at another profile.
* The selected update must retain enough information to forbid a merge in this theorem. The hidden rank must remain outside the selector's input. The observer may have more access than the controller.
* Counting moving turns alone always alternates the two sides. The full command clock is part of the result.

These are sharp failures of the corresponding weakened universal statements. A particular controller might satisfy the ratio without one or more hypotheses.

## A new entropy distinction at the crossing

Use the [original response](../intrinsic/packet/README.md#what-the-sign-readings-preserve). Aligned flats give zero, mixed flats one. A curved answer is $Y=\bigoplus_j v_j\oplus h$ with $h=a_0\oplus a_1\oplus a_2$. A hidden flip of one $c$ sign is pivotal exactly on the curved side. For $X=(-1)^Y$, the forced counts give
$$
d=|\mathbb EX|=6/7,\qquad U=\mathbb E\operatorname{Var}(X\mid i)=4/147,
\qquad r^2=d^2+U=16/21.
$$
Hence $16U/3=r^4/4$. Both projected cycles of the 512-slot counterexample have these coordinates. Their incorrect flat weights cancel in the aligned total.

### All or nothing for the comparison

In the canonical sign coordinates a minimum controller has one fixed nonzero lap shift $\delta$. At every fixed early record and memory value, the two ranks are $u$ and $u\oplus\delta$. Consequently
$$
H(u\mid v,k)=1,\qquad I(u;k\mid v)=8
$$
on the early side. For the comparison, however, the two signs differ precisely when the linear hidden parity $h(\delta)$ is one. Averaging over the whole run gives
$$
H(Y\mid i,k)=\mathbb E\operatorname{Var}(X\mid i,k)
=\frac4{147}\,h(\delta).
$$
There is no intermediate value in this encoding. The equalities of variance and bit entropy here use only deterministic and fair binary fibres. A nonlinear relabeling of physical rank within each profile need not preserve this dichotomy. A particular hidden flip may also leave the observed two-rank support. Its algebraic pivotality alone cannot determine the refined defect.

The ring has $\delta=256$ and the comparison stays fair inside each curved address. Exchange coordinates zero and eight of all shift masks, leaving the readout fixed. Then $\delta=1$ and the comparison is fully determined by the address. The raw law, the intervention targets and the original crossing all survive. For the observer retaining memory the squared radius becomes $36/49$ instead of $16/21$. [Exact replay](observe.log).

## Every extra signal can change the terminal test

The preceding no-gain result fixes **one word for all ticks**. Allow the tester to choose between the identity and one other recoverable word after seeing a label $L$ on the tick. The operation is on a copy. Even this limited form of feedback has a different answer.

**Theorem.** On any least return of the minimum controller, no such choice increases the yes count if and only if $L$ is constant on that return. One Boolean question about $L$ suffices whenever an improvement is possible. The decision rule may be designed for the particular return.

**Proof.** The all-plus word $e$ occurs once. If some other curved signed word $w$ has a different label, use the terminal word moving the excluded atom from $e$ to $w$ only when the label equals that at $e$. This gains the yes at $e$ and avoids the only loss, at $w$. Such a word exists by the [path and transitivity argument](../sweep/README.md#what-the-terminal-words-can-and-cannot-see).

Otherwise all curved ticks have the same label. A nonconstant label must then differ on some flat. Only at that different label, exchange this flat with a nonexceptional curved record. The gain on the flat has no offsetting loss. Conversely a constant label makes a fixed choice, already covered by the count theorem. [Lean proof](Observer.lean) of this general finite argument.

### A bit independent of the answer still helps

In both ring realizations the low bit of controller memory is independent of the **joint pair** $(i,Y)$. At every individual record, the two bit classes have the same answer histogram. Yet this bit separates the unique all-plus occurrence from another curved atom. The tester obtains **4,096** yes answers in place of 4,095. [Replay](observe.py).

Even knowing all eight controller bits cannot improve this last count further on this orbit. At a fixed memory value every record occurs twice. Any recoverable terminal test chooses eight records and removes one curved atom. There are at most sixteen yes ticks per value and hence at most 4,096 overall. Two branch values suffice and one cannot work. There is no claim that the branch must have one bit of Shannon entropy.

## A separate route through observable futures

There is also an exact execution task with an unknown initial state and no minimum-memory requirement. The [full proof and controls](controls/README.md) use the same manual actors as the terminal experiment.

### Minimal transition testing

For a prefix $g$, record whether $D$ recovers $q\circ g$ and, when it does, the recovered truth table. Leave all future words open. The minimal [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) states are the cosets $gH$, with $H$ the permutations in the generated group preserving $D$. The reason is that recoverable questions separate every two raw reports. [Lean equivalence](controls/Predictive.lean).

Allow selectable input preparations, each itself a word. For every preparation the tester can ask for the same table. Each exposes eight visible records. The remaining ambiguity consists of rank shifts supported off their union, with total XOR zero. Thus exposing 293 of the 294 records suffices to eliminate it. The minimum is **37 preparations**.

Require a closed execution exercising every pair of predictive state and next actor in the fewest commands. Euler traversal uses every pair once. With no remaining ambiguity every group element occurs equally often, so transitivity forces the weights for every initial input. If two or more records are unexposed, an [interchange of two closed subwalks](controls/README.md#why-36-can-fail-even-with-perfect-transition-coverage) gives two shortest tests with different signed counts. This is a sharp universal threshold for this task. The resulting group computation is enormous. The proof uses no physical execution claim.

### Why finite command statistics fail

For each fixed horizon $k$, even testing every state and command block with positive frequency can miss a transfer between two aligned flats if their names are merged. Retain full successful exchanges. If $p$ is the fraction of commands idle on both flats, the sharp supremum of the hidden excess at one flat relative to the uniform state-and-block reference is $p^k/294$. Only blocks silent on both can hide it. [Euler constructions](controls/README.md#a-sharp-obstruction-for-each-finite-horizon) approach the bound and can give one exact and one biased start on the very same command stream.

## Limits, proof status and decision

### Exhaustion without a probability rule

A third operational task is to traverse the full tree of command prefixes to depth $n$ and return, in the fewest tree steps. Both directions use the same involution. For $m$ available actors this takes $2\sum_{k=1}^n m^k$ steps. Averaging the **counts** of children defines a symmetric matrix $P$. Level $k$ contributes the operator $P^{k-1}(I+P)/2$. Undo cancels the possible alternating eigenmode. Connectivity makes the other nonconstant modes decay.

The [proof](sources/README.md#a-shortest-traversal-theorem) gives convergence on all prefixes of successive optimal traversals. No fixed finite depth works universally. One extra trial per node can spoil the limit despite complete coverage. On the earlier 4,000 actors just two modified visible rows give flat 66 twice the desired mass relative to a sign word. [Exact control](sources/verify.log). A separate [overlapping word theorem](controls/README.md#asymptotically-efficient-word-testing) handles asymptotically shortest command-block tests.

### Evidence and conclusion

[Reproduction instructions](Replay.md) separate the written proofs, exact Python checks and Lean statements. There are 23 printed dependency reports in the [root log](lean.log) and [future-class log](controls/lean.log) together. The [native checks](native.log) accept 24 judgments and reject each of 24 individual reversals. The stand-in evaluator's raw certificate still fails on the missing unused import. Lean checked copies omitting that import without changing any proof. The small tables verify local gates. The large controller is composed and tested in Python.

**Decision.** The passive packet has no exchange of completed histories. Even with the exchanges granted, no observation-based equivalence rule picks the shorter controller. The 512-slot counterexample already has distinct observable futures at every projected position. Therefore the unconditional inference is false. For the stated reversible, interruptible, rank-blind return task, eight bits are forced, all minimum solutions give the crossing, and the fixed-word inequality is proved. Applying that result to an actual experiment requires evidence that the experiment performs this task on this clock. No such requirement has been adopted as a rule of Obelisk.
