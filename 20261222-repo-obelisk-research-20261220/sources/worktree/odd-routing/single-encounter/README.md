# A crossed comparison from one encounter

[Step through the 94 writes](Encounter.html) · [Lean](Probe.lean) · [Axiom reports](proof.log) · [Exact replay](checks.txt) · [Native certificate](native.json)

**The first handoff makes its own reference.** The participant that receives the first result vacates its old site. The two sides of the boundary now differ in a way that the next interaction can use. From that point the system can compare two descendants of a single encounter and restore both initial registers and all twelve temporary registers. A common reversible completion leaves four physically distinguishable outputs. The question of agreement needs one bit.

This is a construction under the existing [three-label overlap rule](../../../obelisk-v7/core/ObeliskV6/Bridges/Participation.lean#L209) and [mixed-write reading](../../../obelisk-v7/core/Obelisk/Readings/MixedWrites.lean#L19). It supplies fixed wiring, two opportunities for a handoff to either field and access to visibly vacant registers. The fields do not have to start with a named orientation, a reference label, a clock register, a second specimen of the seed or an input history.

## How two encounters form

Let x be the initial label of whichever field receives first, y the other label and a = F(x,y). All three are distinct and active. F gives the third label on distinct active inputs, gives the same label on equal active inputs and gives zero when either input is zero. The diagonal matters.

The first handoff writes a into a vacant site in the receiving field. It retires x by three writes of F(a,y) = x. Each register update has fourth power identity and its visible coordinate adds the command by XOR. Thus the former site becomes visibly vacant even for an arbitrary starting hidden value. Its full state is restored at the end. [vacate](Probe.lean#L159) and [firstRecipient](Probe.lean#L895) verify that the vacancy identifies the receiver.

Call that receiving field L for the calculation and the other R. A handoff replaces one member of the current pair with its mixed result. The two paths share their first two handoffs. The shorter path can remain live while the longer path forms. Letters in the middle columns denote receiving fields.

| Second recipient | First path | Second path | Terminal pairs | Crossed answers |
|---|---|---|---|---|
| Same field | LL | LLLL | (x,y), (x,y) | a, a |
| Other field | LRRL | LRL | (x,y), (y,x) | x, y |

For example, start at A,C with A receiving first. The first result is B. At the pair B,C the second result is A.

* Sending A back to the first field produces A,C. Two further handoffs on that side produce B,C and then A,C in a different receiving site. The earlier and later encounters share C.
* Sending A across produces B,A. One successor uses C on the first side and yields C,A. The other uses C on the second side and then A on the first, yielding A,C. The two successors have the same available next labels. Their assignments are reversed.

In both cases compare F(L,R′) with F(L′,R). The program computes the actual two answers. [paths](Probe.lean#L235) proves the handoff identities and [actualCross](Probe.lean#L253) verifies the pulses that reach the output. There is no preloaded second encounter. Internal labels do recur. In particular two simultaneous matched pairs necessarily contain the same two visible values up to exchange. Prohibiting even that redundancy would rule out the literal two-pair experiment. [compactResult](Probe.lean#L455) gives a separate circuit for the predicate alone.

## What the circuit uses

The machine has two mirrored groups of eight registers. Each contains an original site, a receiving site, five auxiliary sites and an output. Two of the auxiliary sites of each group reside across the boundary. Every write uses opposite-field sources and a distinct destination. The twelve temporary registers and two outputs begin visibly vacant with arbitrary hidden values. Each original site starts at an arbitrary hidden value. The visible pair must be distinct and active. These are initialized visible vacancies, a stronger resource than wholly unknown borrowed registers. For background on that distinction see [Xu, Reversible Logic Synthesis with Minimal Usage of Ancilla Bits](https://arxiv.org/abs/1506.03777).

The first two physical receivers are inputs to the allowed transition relation. The first six writes realize them. After those writes **one and the same 88-write permutation** handles all four cases. It receives no earlier choices. This is a discrete circuit. Its wiring specifies the order of dependent gates. No independent time or phase variable is read. Neither latency-independent physical execution nor the emergence of the wiring is asserted.

For the active group the second result x arrives in t on the same side or u on the other. The original slot on the opposite field still holds y.

| Intermediate value | Same field | Other field |
|---|---|---|
| t, u after delivery | x, 0 | 0, x |
| w = F(t,y), e = F(a,u) | a, 0 | 0, y |
| t after adding F(a,e) | x | x |
| d after adding F(w,y) and F(a,u) | x | y |
| Two nonzero commands at the comparison | a, a | x, y |
| Output just after comparison | 0 | a |

[meet](Probe.lean#L62) interleaves the crossed writes with those intermediate updates. A zero input suppresses the unused terms. [release](Probe.lean#L88) uses the output itself to clear t and u. The unused group is silent even if its hidden coordinates differ. When restoring the old sites, the active group also writes its original x into its output by XOR. That output now shows x for agreement and y for disagreement. F(p,F(p,q)) passes q exactly when p is active. This clears the remaining receiving site and leaves the inactive one alone. [expanded](Probe.lean#L642) includes both temporary registers needed by this last operation.

[fixedInverse](Probe.lean#L659) proves an inverse of the shared completion on arbitrary states. [bothInv](Probe.lean#L671) covers each fixed pair of receiver choices. [total](Probe.lean#L779) proves exact return of the full non-output state. [reflected](Probe.lean#L791) exchanges the complete executions on the prepared domain, including hidden values. [mixedRead](Probe.lean#L913) reads agreement using crossed contacts with the restored roots. The proof applies even to the plain XOR register, which has no built-in cyclic labeling. The persistent control and marked quaternion register are separate checked instances.

## What has to remain

For a fixed initial ordered pair (x,y) the two visible output positions are

| Physical receivers | Left output | Right output | Agree |
|---|---|---|---|
| Left then left | x | 0 | Yes |
| Left then right | y | 0 | No |
| Right then left | 0 | x | No |
| Right then right | 0 | y | Yes |

The location reports the first recipient. The value identifies the second recipient relative to the restored input pair. Simultaneously exchanging fields preserves the answer.

* A reader interested only in agreement needs exactly two possible answers. Any extra record must distinguish every pair of routes with opposite answers. The Boolean comparison attains the bound.
* All four arrivals are physically distinct at the cut after the sixth write. A common injective completion restoring the same non-output state has to leave at least four distinguishable records. The table attains the bound for a fixed preparation. These are counts of distinguishable outputs, not a minimum number of wires or gates.

[binaryMinimum and fourMinimum](Probe.lean#L803) use [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L8) directly, as do the collision and repair arguments below. If the outputs too must return with no other trace, the question cannot be recovered after return. Any common deterministic continuation of the restored record still sees identical inputs.

## The quaternion result and its limit

As a separate observation, accumulate only the mixed commands from the second path Y, once per contact. [recorded](Probe.lean#L297) identifies the contributing gates. The optional history wire is separate from the 16-register construction. It never steers a gate. Fix its preparation and assume the v7 reusable [Machine](../../../obelisk-v7/core/ObeliskV6/Bridges/ExchangeSelectors.lean#L182) with [endpoint composition](../../../obelisk-v7/core/ObeliskV6/Bridges/TwoBoundaryReadings.lean#L93).

The two chronological words are **a x a x a** and **a x y a**. They differ by the substitution of a x for y between a common prefix and a common suffix. A machine equating that singleton and composition loses the comparison, even if given the starting pair. Varying the six ordered preparations tests all singleton and both-order comparisons. The [v7 classification](../../../obelisk-v7/core/ObeliskV6/Bridges/TwoBoundaryReadings.lean#L510) forces marked regular Q₈ × C₂. Conversely the regular machine reads word parity, hence the answer, from the endpoint alone.

[exactTest](Probe.lean#L365) proves both directions. [minimum](Probe.lean#L379) gives a binary repair for any nonregular candidate on this domain. [witness](Probe.lean#L878) checks A,C at zero preparation. BABAB and BACB both give (2,2) in the asymmetric control and give (2,3) and (2,1) in the regular machine.

The stronger storage demand fails. Swapping the first receiver takes a x a x a to a y a y a. In the regular machine these always agree. Thus no reusable sixteen-state machine's Y endpoint can be the sole residual record of all four alternatives for every preparation. [noFull and oneMore](Probe.lean#L945) prove this and the exact one-bit repair for the regular machine. The first receiver suffices. A reversible transfer of that bit into a particular microscopic memory would still have to be implemented.

The comparison circuit works on the nonregular control as well. Requiring the Y history alone to answer the comparison selects quaternion history. The interaction law alone does not compel that storage requirement.

## What the original law can select

[Access](Probe.lean#L499) proves a restriction on choosing the first receiver. If both participants apply the same predicate built from F, XOR, zero, equality and Boolean operations on the two current labels, their permission answers coincide. Liveness within this class permits both. An exactly-one selector invariant under the active label transpositions and reversing under field exchange is impossible. This excludes an anonymous deterministic choice on the isolated pair. It allows a relation of possible handoffs, or a choice using other existing differences. The first handoff creates a usable relational distinction after it occurs.

## Self-review and replay

**Verdict for the claim that the two fields alone force this experiment — conditional on a named input.** The missing implication is access to the two handoffs and the specified network of mixed writes. The prior [crossed comparison](../Probe.lean#L597) assumed two matched preparations. The circuit here supplies correlated descendants of one preparation. It does not prepare two independent arbitrary histories.

| Obligation | Result |
|---|---|
| One opening pair, actual crossed terms, matched descendants | Passed by paths, actualCross and physical |
| Arbitrary hidden loans, full inverse for each realized route, one common continuation | Passed by fixedInverse, bothInv and total |
| No preferred field on prepared runs | Passed by reflected |
| A unique first receiver from a neutral deterministic two-label rule | Refuted by noSelector |
| No borrowed phase register | Passed for fixed gate composition |
| Clock-free asynchronous hardware or no initialized visible sites | Outside this construction |
| Quaternion history as the complete reversible output | Refuted by noFull |

Run **sh replay.sh** here. The script uses the read-only cache, Lean 4.36.0 with a single job and warnings as errors, the pinned native engine and the local decoder suite. [check.py](check.py) checks all six input pairs, four routes, both register laws and six hidden patterns. The separate expansion initially tried to release u before e. The first failing case was AB, left twice. Releasing e while u still supplies its command fixes the order. The final 288 full-state replays and their inverses pass. The native finite decoder independently checks the exported history and repair tables in [native.json](native.json). It does not certify the circuit proof. The self-contained viewer uses the zero-hidden traces. Its interface test checks 384 rendered states with a JavaScript DOM stub.

This side study is outside the live v7 registry. Self-review covers Probe.lean SHA-256 a7d9bb464adc94ad406ffef8868cbbed7cfc179bc9cfc4b72624c5eedb8c9107 and check.py SHA-256 41c9db7b8c5de14c8685aaedfd8d64019daa7a4572af61a24eb45271315d1bd9.
