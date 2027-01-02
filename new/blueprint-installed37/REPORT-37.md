# Blueprint 37 · Can a resident make the encounter inevitable?

**The unconditional answer is no. There is a constructive conditional answer.** A local expression can arrange that every effective move leaves exactly one possible next effective station on a common resident. When there are separate residents, any continuation that keeps taking effective moves must reveal the split. The same computation gives an exact count of the residents reached, in any order, even when silent offers and repetitions are mixed in.

Neither conclusion requires a fair choice between simultaneously effective alternatives. Some actual engagement is indispensable. After one hit, the original dictionary also permits an indefinite sequence of silent requests at that same station. All of those replies can agree. The distinction between an available change and a delivered attempt is material.

## 1. Start at the primitives

Under [F18](../blueprint-transfer/pins/spec/F18.md) the turn is $T_a z=z+B(a,z)a$. [F20](../blueprint-transfer/pins/spec/F20.md) admits an empty trace. [F22](../blueprint-transfer/pins/spec/F22.md) defines states by future tests and explicitly leaves enactment open. [D6](../blueprint-reuse29/pins/D6.md) distinguishes the execution law. The language has a binary comparison and profile algebra. Its proof of `force` concerns an answer on the admitted cases.

The natural first proposal fails. For a fixed actor, $B(a,T_a z)=B(a,z)$. A legal positive contact remains positive at the same site. Repetition can keep one occupied copy active indefinitely. Even banning repetitions and visiting every ordered pair leaves [the 14-call return](../blueprint-obligation36/REPORT-36.md). The issue is whether a station can make its *own* next contact ineffective and another one effective by using its actual changed operand.

Following the [algorithm §§2.2–2.4 and 4.1](inputs/method-ALGORITHM.md), fix the cases, surviving information, question, operations and charges.

* There are $m$ station names. A fixed unknown partition connects names in the same block to one mutable grade. All blocks start at the same charged grade $x$. No route changes, hidden writes, disposal or other state update occur. A station has a fixed list of held profiles and receives only the current grade of its own block. It uses the same profile term at each offer. There is no mutable controller, global index or stored launch in this term.
* An **offer** evaluates the term on that version and applies one final turn to that block. A hit makes the offer **effective**. The other case leaves the state unchanged. These are descriptions of operations already in the language. A demand that only effective offers be taken, or that another one eventually be made, is an extra execution condition, never an interpreter instruction.
* Retain only the hit and one local comparison of the actual actor. Neither the latent partition nor the control path is a decoder input. We also test the weaker record of hits, and the stronger record of full touched operands. Signed return requires its own convention.
* The tasks are to decide whether all names share one resident and to count distinct residents contacted. The data paths are versioned according to a supplied installation. An experiment with copied profiles and substituted routes tests the limit of that assumption.

## 2. Derive the expression

Choose charged grades $x,a_1,\ldots,a_m$ with every distinct pair hot. Indices are cyclic. Write
$$d_i=x+a_i,\qquad d=d_i,\qquad v=d_{i-1}.$$
The equivalent commissioning procedure first finds a hot clique $x,d_1,\ldots,d_m$ and sets $a_i=x+d_i$. Both cliques are hot by bilinearity and self-silence. A station sees just $d,v,z$ where $z$ is its actual current input. The two probes $p=B(d,z), q=B(v,z)$ have four possible joint answers on this set.

| Current input | $p$ | $q$ | Required behaviour |
|---|---:|---:|---|
| Launch $x$ | 1 | 1 | Move to $a_i$ |
| Predecessor $a_{i-1}$ | 0 | 1 | Move to $a_i$ |
| Current tag $a_i$ | 1 | 0 | Stay |
| Any other tag | 0 | 0 | Stay |

Section 4 proves why the ring structure and this clique occur at the optimum. [synthesize.py](synthesize.py) rediscovers the ambient form from ten case columns with `change` and parity, checks 120 charged grades and 6,720 ordered hot pairs, and closes the two root banks by positive `produce`. It searches the comparison columns for a hot clique. Swift Core finds the unique single head in the seven-head menu that isolates each requested launch and tag support. The test uses native readings, including the refusals.

Then the interpreter measures all three binary operators on all 64 ordered pairs of coefficients for each of four independent triples. Each output is read against the eight actual roots. [E tables](native/TablesE.obl) and [U tables](native/TablesU.obl) supply the operation tables, including zero and the silent products. On these tables the compiler enumerates distinct response signatures of profile expression trees over `d,v,z` with binary `other`, `produce` and `turn`. The target concerns only the **final effect** on the four rows. It does not supply the actor.

There are 3, 10, 46 and 273 new signatures at tree sizes 0 through 3. No one of them works. A four-node actor works, including the stronger requirement that all actors stay in the hot two-reference plane. Substituting a smaller identical child signature would shorten a purported minimum tree. This proves the four-node minimum in this exact tree model, before the final turn. It is not a lower bound on arbitrary shared circuits or different output contracts.

~~~text
w = other(v,turn(d,z))
h = produce(z,w)
u = other(d,h)
out = turn(u,z)
~~~

The operative [E program](native/StationE.obl) and [U program](native/StationU.obl) instantiate this literal formula with profile expressions. Lowercase letters above denote inputs and temporary values, with no new word for the station or for activation.

To see why it works everywhere, $w=v+z+pd$ and $B(z,w)=q+p$. The native binary product returns $(p+q)(v+pd)$. Thus
$$u=d+(p+q)(v+pd),\qquad B(u,z)=q.$$

| $pq$ | Actual actor | Hit | $B(d,u)$ | Fresh |
|---|---|---:|---:|---:|
| 00 | $d$ | 0 | 0 | 0 |
| 01 | $d+v$ | 1 | 1 | 0 |
| 10 | $v$ | 0 | 1 | 0 |
| 11 | $d$ | 1 | 0 | 1 |

The final grade is $a_i$ on both successful arrivals. The actual actor is always charged because $d,v$ are charged and hot. The transient algebra is profile algebra. An intermediate value is never cast to a physical Port. [Gate.lean](lean/Gate.lean) checks the formula for arbitrary alternating forms. The two response columns give the fresh bit
$$f=\text{hit}\,(1+B(d,u)).$$
Core finds a collision for hit alone, repairs with that single additional probe and executes the decoder. The extra bit also distinguishes the two possible successful predecessors needed to reverse the contact. Computing a fresh flag and retaining an inverse receipt are separately priced.

## 3. The counting invariant and forced delay

**Theorem.** On every prefix of every sequence of offers, including repeated or silent ones,
$$\sum_t f_t=\#\{\text{distinct resident blocks offered at least once}\}.$$
The sum here is an ordinary integer. A first visit necessarily finds $x$ and succeeds. From then on the resident stays among the tags. Every later offer at that same resident has fresh bit zero. This proves the invariant separately on each block, with no scheduling assumption. Reordering the offers can change the final grades, even though it preserves the count for the same visited set.

There are two ways to use this fact.

**An arbitrary covering sequence.** After each station has been attempted at least once, the sum is exactly the number of residents. To expose a split it suffices to see a second fresh event. No common order between the two installations is required. A covering pass costs at least $m$ offers in this single-site model. Otherwise an unvisited name can be a separate untouched copy. One offer per station in any order attains $m$. The prior [Blueprint 36](../blueprint-obligation36/WIRING.md) needed a centre visit and a specific order to obtain membership by hits alone. Here the extra local read buys order independence and the count. The count by itself does not recover the membership relation.

**An arbitrary maximal effective execution.** Consider only positive edges and require continuation while one is available. There is no priority or fairness between enabled edges. After the first contact at $i$, the only positive station on that block is $i+1$, if that name belongs to the block. Every as-yet untouched block still has all its names positive. Hence while the record agrees with sharing, the effective contacts must follow the cyclic run in the first block. On a proper split let $L$ be the longest cyclic run of consecutive names of the same block. After at most $L$ effective calls one must contact a new block. That call reports the second fresh bit. This gives the exact worst-case delay
$$D=1+L\le m.$$
Start at the beginning of a longest run and follow it to attain the bound. There is no deadlock before exposure because an untouched block is available. The common resident instead continues around the ring indefinitely. On a proper split, each block can only advance through one run, so the entire positive episode has at most $m$ effective calls. An attempted but disabled command may still be issued afterward.

For seven names the exact distribution is as follows. The one remaining partition is the shared case.

| Deadline in effective calls | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|
| Split partitions | 162 | 469 | 175 | 49 | 14 | 7 |

**Weakest progress for this construction.** If silent offers are also allowed, a split can agree forever exactly by never visiting a second block after launch. All such infinite runs eventually have only silent offers. Conversely after an effective visit, repeating the same station is silent forever. To upgrade the productive conclusion it suffices to exclude a permanently stalled prefix while a positive opportunity remains before exposure, and to rule out voluntary termination there. For this ring those are also necessary exclusions on agreeing split histories. No wall-clock bound follows. A mere requirement of infinitely many events still admits the silent counterexample.

**Limits of observation.** A first traversal in cyclic order can be completely hot even on a split. The 63 proper partitions into consecutive linear intervals give exactly that trace. A same-value mirror with unauthorized extra writes can also hide the difference. The [controls](native/ControlsE.obl) include an actual fresh offer, the already-advanced substituted operand, a silent repeat and a fixed-actor reversal. Equality of an exposed reply alone never proves the origin of its operand.

