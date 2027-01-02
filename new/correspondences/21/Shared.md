# Did two readers use the same occurrence?

## 1 · Specify the counterfactual before testing it

A shared register s and k private readers start at zero. S flips s. Attempt $A_i$ adds the **current** s into reader i by XOR. Each uses the same s, including on misses. Any finite word is admitted, with no trusted order, bound on reader attempts, probabilities or clock. [Below](#4--actual-turns) these letters are compiled into original-bank F18 contacts. The assertion that a letter is a completed transaction is an explicit boundary. A duplicated complete letter is two occurrences.

For one **actual** S occurrence delete just that occurrence, holding every other attempted letter and its order fixed. Call it common if this changes every final private bit. This is individual but-for dependence under a fixed intervention. Mere shared ancestry, numerical agreement, equality of bearers, joint necessity of several events and physical authentication are different questions. Outcomes depend on the intervention: a reactive environment which replans after a deletion is outside this model.

**Derivative law.** Give each S the mask Q of readers attempted an odd number of times strictly later. Its deletion difference is Q, because the two source trajectories differ at every later attempt. It is common exactly at the all-ones mask U. Write $n_Q$ for the number of S occurrences of each mask. S increments $n_0$. Attempt i permutes the bins by $Q\mapsto Q\triangle\{i\}$. The ordinary source is the parity of their total and reader i is the parity sum over masks containing i. These laws include previously silent reader attempts: a deletion can make one positive.

Two readers A,B, mask order empty,A,B,AB, give the following actual collision.

| word | S count | A,B counts | source,A,B | histogram | common? |
|---|---:|---:|---|---|---|
| SSBSBA | 3 | 1,2 | 111 | 0,2,0,1 | yes, the last S |
| SASBSB | 3 | 1,2 | 111 | 1,1,1,0 | no |

Both have the same number of positive reader updates. Both yield the same full ordered three-grade exit. With both readers one, at least two source events are needed for disjoint support, and at least three when final s is one. Disjoint singleton masks require at least three reader attempts (the masks must change by distance two, then return from a singleton to zero). These words attain length six under this test. Even a perfect bare exit with all three issued counts fails F16. At the other extreme with at most one S, the two positive readers force a common event.

## 2 · Exact memory law for existence

Let $L=2^k$. The only required query is whether $n_U>0$, at any cut. Count all persistent controller and data states in the deterministic machine, with no external time or transcript. A reversible letter is injective on the state space. Its inverse need not be the same letter. Bound only the number of S by N and require correctness on all prefixes satisfying that bound.

**Theorem.** The exact minimum number of states of a reversible receiver is
$$\boxed{\binom{N+2^k}{2^k}}.$$
The answer in bits is the ceiling of its base-two logarithm. The histogram attains it by stars and bars: increment bin zero cyclically modulo $N+1-\sum_{Q\ne0}n_Q$ with the other bins fixed, and permute for each reader. No wrap occurs on a legal forward input. The source, readers and exact common count can all be recovered. This finite permutation completion also defines actions off the promised domain. It is not the original source toggle on overflow.

**Why even a yes/no receiver pays for every count.** Choose a fixed tour of masks $q_1,\ldots,q_L$ without repetition, ending at zero. Between S blocks j and j+1 issue exactly the reader subset with XOR $q_j\triangle q_{j+1}$. The word with $m_j$ copies in block j has exactly that histogram. For two different vectors let j be the last differing block. If terminal states agreed, cancel the identical suffix, including the smaller common number of S in that block, by injectivity. Now one prefix has positive count in bin zero and the other has zero there. Every earlier block lies at a nonzero difference $q_i\triangle q_j$. Append one attempt of every reader to test that bin without spending another S. This contradicts correctness. All prefixes and distinguishing extensions remain in budget. A reflected Gray tour costs L−1 reader attempts, optimal among tours visiting all masks by unit steps.

Consequences:

* Unbounded exact reversible detection needs unbounded storage. For fixed k the leading price is $2^k\log_2 N-\log_2((2^k)!)+o(1)$ before bit rounding. A count-aware isolated receiver can store L ordinary counters of $\lceil\log_2(N+1)\rceil$ bits plus a k-bit offset to lazily rename bins. S increments the addressed physical counter. A reader flips one offset bit. Query U by the offset address. A tightly packed enumerative code attains the state bound, with different arithmetic costs. A direct table of both directions needs at most $2(k+1)M\lceil\log_2 M\rceil$ data bits for M states. This is an existence construction for an interface, not free native actuation.
* If S must be an **involution on the entire retained system**, even unlimited space cannot do this for $N\ge2$. Compare no S with SS before attempting each reader once. The initial states coincide again, while two common events instead of zero exist. An extra retained counter with a directed update genuinely changes this law.
* If erasure is allowed and N unbounded, store only the support of the bins. Its $2^L$ states are necessary since every support occurs by the tour and any individual bin can be queried by reader suffix alone. This minimum concerns just the Boolean query.

## 3 · Sharp finite reversible alternative

For oddness of the number of common occurrences, the exact minimum is **L bits** even with erasure. All parity histograms are reachable and suffix-separable as above. Invertibly change coordinates to

$$z_D=\bigoplus_{Q\supseteq D}(n_Q\bmod 2).$$

Applying the same transform twice gives identity because a Boolean interval has odd size only when its endpoints agree. S toggles $z_\emptyset$. A reader i simultaneously performs

$$z_{D\cup\{i\}}\gets z_{D\cup\{i\}}\oplus z_D,\quad i\notin D.$$

Indeed toggling membership of i replaces the selected supersets by their complement among supersets of D. Each letter is now an involution. The required answer is $z_U$. The source and reader bits are exactly the empty and singleton coordinates. For two readers this adds **one bit**, and that bit is necessary even if the ordinary grades are already retained. The twin above attains both values over the same ordinary state. In general the extra price under binary storage is $2^k-k-1$. At a fixed ordinary endpoint all remaining assignments occur by invertibility. One positive parity proves existence. Zero may conceal two or more events. SSAB is the minimal cancellation example for k=2. There is no random assurance here.

**Reuse and the Dec 21 defect.** With only $z_U$ observed now, admitting future reader attempts refines a two-class partition into $2^L$ classes, each old fibre splitting $2^{L-1}$ ways. With all lower-order moments stored, the remaining one-bit ambiguity is exactly the alternating cube difference: toggling all parity bins leaves every proper moment unchanged, and is the entire kernel by invertibility. This derives a specific defect for this interface rather than importing a different rank formula. Future reader subsets can query each bin by its complement. One more reader doubles L. Counting these independent distinctions is not a Shannon entropy statement without a distribution.

## 4 · Actual turns

Represent any logical bit by grade 1 or 2 (zero or one) in either original chart. They pair positively. Source flip uses one prepared actor $3=T_1(2)$. Against probe 1 the bit reads literally. A controlled update with a single moving actor is impossible for these codes: even low 1 acts on target 2. Moreover an ordinary single write would need displacement 3 on the high rows. Instead fix the alphabet of eight unit actors plus the present control C, with **only the target changing**. The following words are shortest on that menu, earliest first.

| bank | word | issued turns per reader for k=2 |
|---|---|---:|
| E | C,1,4,C,32,2,C,32,4 | 18 |
| U | 4,64,C,4,1,C,64 | 14 |

Proof by finite exhaustion. Represent one word by its images of the four targets in order 00,01,10,11. Start at (1,2,1,2), require (1,2,2,1). Each letter acts componentwise with C fixed to 1,1,2,2. Each is self-inverse. Expand breadth layers alternately from the two tuples. Earlier intersections would give shorter words; any shorter path has a midpoint in the already expanded radii. [event.py](event.py) reconstructs the words. [E.obl](E.obl) and [U.obl](U.obl) check the resulting operations. A k-reader transaction issues $2^{k-1}$ disjoint controlled updates with unchanged sources. Every S costs one issued turn. At k=2 either twin therefore costs 57 E or 45 U turns forward, the same again for exact grade inverse. Distinct higher-level subsets are separate occupied sites. Install L mutable grades (8L raw bits here), the eight root roles and a separate grade 3 if using one-call S. Preparing that extra role from an additional copy of 2 takes one hit by 1. Abstractly the binary record costs L bits. An ordinary read of all live bits costs L addressed comparisons, the common parity costs one. Reversing a known schedule can consume an external log of at most length times $\lceil\log_2(k+1)\rceil$ bits, or use a separately provided inverse sequence. There is no claim of erasing the observer's records.

The price cannot be detached from correspondence to the actual reader. For k=2, A writes A from s and the extra bit from B. B writes B from s and the extra bit from A. Completed letters require agreement about which two updates belong together. They may run in either order within one transaction. An interleaving without this contract after S can perform both primary writes first, then both secondary ones. The reported bit toggles twice although SAB has one common event. Worse, omit only the last secondary update in SASBSB and the reported bit changes from zero to one with the bare exit unchanged. The individual controlled words reverse correctly at grade level even across many events, while arbitrary unguarded schedules on their acyclic wiring have the product closure of [Flow.md](Flow.md). In particular this fourth grade **cannot self-certify its coupling** by final comparisons. A conventional observer of faithful **completed attempts**, including misses, suffices. A record of hits alone does not: inserting a silent A after SS before AB changes the two common events into two B-only events while retaining exactly the same hit list. Excluding substitutions of a numerically identical physical occupant is a separate causal premise. Neither grade inversion nor the existence test supplies it.
