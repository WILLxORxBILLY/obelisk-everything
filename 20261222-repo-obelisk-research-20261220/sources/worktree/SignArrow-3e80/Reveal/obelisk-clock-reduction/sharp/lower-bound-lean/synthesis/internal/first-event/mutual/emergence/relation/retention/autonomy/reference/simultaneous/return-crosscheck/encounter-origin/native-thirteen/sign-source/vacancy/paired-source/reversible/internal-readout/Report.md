# The price of keeping a choice alive

**Causal Boundary Rigidity · A finite, reversible model**

[Interactive proof](Readout.html) · [Lean conclusion](end/Probe.lean) · [Quantum rank proof](Rigidity.lean) · [Exact spectrum](evidence/spectrum.log) · [Audit](evidence/audit.log)

A device can keep both proposals reversible, choose between them reversibly and still have a beginning that its own equations cannot extend backwards. The reason is that a reversible selector preserves the preceding choice. Asking that same selector to remain sensitive in the recurrent part of the device makes dimensions add repeatedly. The least possible exponential rate is set by the golden ratio.

![Two inverse tests and the countdown to loss of sensitivity](Origins.svg)

Three questions have different answers.

| Question | Conclusion |
|---|---|
| Can the forward law hold from every microscopic starting state? | One sensitive comparison rules that out. There are two explicit places to look for the failure. |
| Can the two proposals keep changing future choices? | Yes, at exponential cost in carrier dimension. Below the Fibonacci bound, the last opportunity closes within four contacts. |
| Must a system actually make a contact? | The equations permit a stationary realization. They constrain every allowed continuation without selecting an execution. |

## 1. What the record forced

### The Reversible Selector Theorem

Write words in order of application. At a state x the alternatives are A and B. A Boolean function c chooses one of them. In a classical realization both proposals are permutations. The selected map sends x to its chosen successor. It is a permutation exactly when

$$
 c(A^{-1}y)=c(B^{-1}y) \quad\text{for every } y .
$$

Indeed, when these choices disagree, y has either two selected predecessors or none. Agreement gives exactly one. Consequently the current state reveals the **previous choice**, even after a proposal different from the chosen one was applied. If the two proposals act differently at every state, c itself can be read off from which proposal agrees with the selected map. Agreement of the incoming and outgoing selected labels is invariant under exchanging A and B or reversing all three maps.

In the quantum version A and B are fixed unitaries. The complementary sharp selectors are $P_A=P$ and $P_B=I-P$. The selected operation on the **whole** carrier is

$$
 F=AP+B(I-P).
$$

Here and below a choice at a reachable history is deterministic. No selector measurement or discarded ancilla is required to evolve. Expanding $FF^\dagger=I$ cancels the cross terms and gives

$$
 Q=APA^\dagger=BPB^\dagger,\qquad Q A=A P,\qquad Q B=B P.
$$

Conversely the displayed equality makes the two image sectors orthogonal and exhaustive, so F is unitary. The probability of the previous A choice is now the expectation of Q. These are algebraic consequences of the specified physical implementation. Merely extending the selected action on a finite list of inputs to some unitary is weaker.

**The contract for the word results.** From a designated preparation consider every finite word, with $s(w)$ the choice after w. The common-square law D requires, for every prefix p and suffix t,

$$
 s(p\,AA\,t)=s(p\,BB\,t)=s(p\,ABAB\,t).
$$

Initial sensitivity means $s(A)\ne s(B)$. One can take a sensitive state as the origin whenever the forward law holds there. These assumptions concern a single Boolean observable. They impose no equality of hidden states. A finite-horizon device is required to agree with a specified such law through H, including the choice at H. All retained degrees of freedom count. The proposals are also available separately for testing any word. No clock, growing transcript, auxiliary input stream or reset is free.

[Permutation proof and native connection](Rigidity.lean) · [Earlier 17-class normal form](../../../../release/Probe.lean)

### The Two Origins Theorem

There is a budget-independent obstruction. Let x be sensitive. In ordinary function notation take

$$
 u=A^{-2}x,\qquad v=B^{-4}A^2x,\qquad N=B^3 A^2 x .
$$

Compare the following words from the two indicated origins. The entries in the last two columns are the choices or their A probabilities.

| Origin | Words | First | Second |
|---|---|---|---|
| u | AAB and AAAABBB | $c(Bx)$ | $c(N)$ |
| v | BBB and BBBBBBB | $c(Ax)$ | $c(N)$ |

For the second row, $B^3v=B^{-1}A^2x$. The previous-choice identity gives $c(B^3v)=c(Ax)$. The other three entries follow by cancellation. In the common-square quotient each pair of words has the same class. For a direct check put $Z=AA=BB=ABAB$. It commutes with both letters. Replacing both ABAB factors in $(ABAB)^2$ gives $Z^2$, while $Z=ABAB$ also gives $ZB=ABA Z$. Thus $ZB=Z^3B$ by the chain $ABA Z=ABAABAB=ABZBAB=ZABBAB=Z^3 B$. Equivalently, the four words all reduce to row 15 of the checked table. The Lean proof uses the row equalities directly.

If both comparisons agree, x cannot be sensitive. In fact for the signed differences, second row minus first row gives exactly $c(Ax)-c(Bx)$. At least one discrepancy is at least half the initial gap. For deterministic opposite choices and deterministic $c(N)$, one discrepancy is exactly one. Even if the gate has defect $\|FF^\dagger-I\|\le\eta$ in operator norm, the sum of the two absolute discrepancies is at least the initial probability gap minus $\eta$. This follows by taking the expectation of the difference of the two transported projections.

In the verified 195,071-state device, x is slot 0, u is slot 195056 and v is slot 3. The first test returns A versus B and the second returns B versus B. Reversing the microscopic evolution is possible. Extending the same forward equations to every possible origin is impossible.

[Two word identities and obstruction](end/Probe.lean) · [Exact inverse-state replay](evidence/build.log)

### The Fibonacci Boundary Theorem

The earlier normal form identifies words modulo D with 17 rows. The first nine representatives are

$$
 \epsilon,\ A,\ B,\ AB,\ BA,\ ABA,\ BAB,\ BABA,\ AA .
$$

Rows 9 through 16 form the eight signed quaternion states. Every word of length at least five is in this recurrent part. Each of the eight rows has a representative of length at most six. The two transitions on these rows are right multiplication by $i,j$. Every binary labelling of the 17 rows gives a valid law, and distinct labellings give distinct word functions.

Call a history w **live** if some continuation t has $s(wtA)\ne s(wtB)$. This is a property that can be tested on the response function. Once false it stays false. If a word of length at least four is live, the two disagreeing children are recurrent. Following each by its matching letter brings both to the same row, since $AA=BB$. Call a destination a **fork** when its two recurrent predecessors choose differently. Thus late sensitivity gives a fork.

**Quantum lower bound.** For recurrent row j, let $V_t(j)$ be the span of states reached at j in at most $6+t$ contacts. For mixed preparations use the span of their supports. Equivalently one may follow any nonzero initial support vector, because every required choice has probability one. Put $r_t(j)=\dim V_t(j)$. All eight initial ranks are at least one. For the two predecessors p and q of j,

$$
 r_{t+1}(j)\ \ge\
 \begin{cases}
 r_t(p)+r_t(q)&\text{if j is a fork},\\
 \max(r_t(p),r_t(q))&\text{otherwise}.
 \end{cases}
$$

Each image embeds by a unitary. In the first case $Q$ separates the two images. No assumption that all eight rows are distinguishable has entered the proof. In Lean the linear argument only needs invertible linear maps, the expanded transported-projection identity and the exact action of P on reached vectors.

**Why Fibonacci appears.** Split the eight vertices into the two alternating classes $\{\pm1,\pm k\}$ and $\{\pm i,\pm j\}$. The four two-step predecessors of a vertex cover the other three in its class, one twice. On each class the predecessor pairs are the edges of a four-cycle on the opposite class. A binary colouring cannot disagree on only one edge of a cycle. Hence in any class with a fork, every vertex has a fork among its two-step predecessors, even when that vertex is itself a fork.

At $2n$ extra steps, every rank in that class is at least $F_{n+1}$, and each fork rank is at least $F_{n+2}$, where $F_0=0,F_1=1$. Initially both bounds are one. Over the next two steps one parent receives at least the larger bound, and the other receives at least the smaller one. A fork adds them. The other destinations retain at least the larger bound. This proves the induction.

For a device of dimension D exact through $H\ge 2n+6$,

$$
 \boxed{D<F_{n+2}\quad\Longrightarrow\quad
       \text{every history of length at least four has lost sensitivity forever}.}
$$

This conclusion about the entire law uses the stipulated all-word common-square property. Correctness of the hardware itself is guaranteed only through its test horizon. At $H=32\,512$, $n=16\,253$ and the least whole-qubit lower bound from $F_{16\,255}$ is **11,284 qubits**. This is a lower bound for keeping a recurrent choice sensitive. The paired device takes the other branch.

[Rank induction and complex subspace argument](Rigidity.lean) · [Numerical evaluation](evidence/build.log)

### The Remaining Choice Theorem

Under the preceding small-dimension condition define

$$
 \tau(w)=\max\big(\{0\}\cup\{1+|t|:s(wtA)\ne s(wtB)\}\big).
$$

It takes values from zero to four. Initial sensitivity gives $\tau(\epsilon)>0$. Every positive value drops on **either** next contact. Indeed, prepend that contact to any witness from the child. Zero is absorbing, and at a positive value at least one successor attains exactly the preceding value minus one. This also proves uniqueness by the recursion on the finite tree of live states. The value measures how long a choice can remain consequential. It may skip values on a particular run.

This is an internally readable quantity. If two present records determine identical future choices, every predicate $\tau>n$ agrees by the recovery-on-fibres criterion. In the quantum device two different values have a discriminating continuation of length at most four. Apply that common word to both states. Their final choices are opposite on at least one such word. The sharp projector separates them, and unitarity carries the orthogonality back to the present. Grouping all reachable supports by value gives one projective readout, valid simultaneously at all prefixes with four tests left. It preserves each definite-value support. A superposition of different values can instead be coupled coherently to an output register. A classical read of that output can destroy inter-value phase. No physical interrogation is presumed to have happened.

There is a matching restriction on the past. Say u is compatible if **some** law g satisfying D has $g(uw)=s(w)$ for every w. If $|u|\ge4$, both $uA$ and $uB$ are already recurrent. There appending $e=AAAA$ has no effect. Therefore $s(A)=s(Ae)=s(eA)$ and likewise for B. The commutation follows from the common square. The word e has length four so its two children agree, contrary to initial sensitivity. Thus **no compatible past contains four contacts**. No condition on the earlier controller's memory or local behaviour was used.

Both cutoffs are sharp. Choose B exactly at the four rows $\epsilon,A,BA,BABA$, and A elsewhere. The autonomous path BABA still has a sensitive pair at BAB, then closes at four. Its recurrent choices are constant. For the past, the first row of the table below admits BAB. Both laws have linear-size realizations by the construction below.

[Clock predicates, recovery and past bound](Rigidity.lean) · [Combined Lean statement](end/Probe.lean)

### The Seven Pasts Theorem

A different hypothesis forces a visible event in the choices themselves. Suppose there are **no three equal consecutive choices** along any two proposals, including proposals the controller would have declined. Equivalently, two edges on which the choice repeats cannot be adjacent. This local rule is additional. It is unnecessary for the Fibonacci result.

Encode A by zero and B by one. Derive a bit from the record by

$$
 m(w)=s(w)\oplus s(\epsilon)\oplus (|w|\bmod 2).
$$

It flips exactly on edges where the choice repeats. Under D and initial sensitivity the local rule is equivalent to m being permanent once set and being set on every word of length at least five. Consequently every continuation of length at least five contains **exactly one** repeated choice between successive states. The polarity of the initial choice is free. For either polarity the complete list is as follows. A word is blank exactly when it is a prefix of v.

| Last blank word v | Every compatible past | Linear slope for choice alone |
|---|---|---:|
| A | ε, B, AB, BAB | 2 |
| B | ε, A, B, BA, ABA | 2 |
| AB | ε, B, AB | 3 |
| BA | ε, A, BA | 3 |
| ABA | ε, B | 4 |
| BAB | ε | 4 |
| BABA | ε | 5 |

**Proof.** The defining equations preserve parity so m satisfies D. Its first two children disagree. The one already set forces the double row AA to be set. The other, blank, forces the next row AAA to be set on proceeding through the double. The local rule on the recurrent graph leaves only the two constant colourings for m. This finite step checks all 256 possibilities in the kernel. Thus all recurrent rows and AA are set. Any edge to a blank from a set row would be followed by a possible edge to AA or a recurrent row, a second adjacent change. This proves permanence. The converse follows immediately from permanence. The nonrecurrent rows other than AA spell the seven alternating prefixes and the empty word. Permanence and the disagreeing first children leave a single nonempty blank prefix chain.

For the past calculation, reduce u to its row i. Left concatenation sends a suffix row j to the row obtained by running its representative from i. A past is impossible precisely if two suffixes land in the same row with different required choices. This is the fibre criterion on the 17 rows. For every excluded i the kernel exhibits a collision with v. For every surviving i an explicit extension also obeys the local rule. The earlier law need not be initially sensitive. For rows below eight the previous spelling lemma proves the representative is the only word in that class.

[Local equivalence](Crossing.lean) · [Seven laws and all pasts](Boundary.lean) · [Independent enumeration](build.py)

### The Fifteen Growth Laws Theorem

Let $D_s(H)$ be the minimum complex dimension of a globally reversible selector correct through H on **choices alone**. For the 65,536 initially sensitive D laws, the following list is exhaustive. A linear entry L means $D_s(H)=LH+O(1)$. An exponential entry z means $D_s(H)=\Theta(z^{H/2})$. The constants can depend on the law. These counts treat different initial polarities and labelled proposals as distinct.

| L | Number of laws | z | Number of laws |
|---:|---:|---:|---:|
| 2 | 24 | $(1+\sqrt5)/2$ | 8,192 |
| 3 | 82 | 2 | 6,144 |
| 4 | 216 | $(1+\sqrt{13})/2$ | 16,384 |
| 5 | 338 | $1+\sqrt2$ | 8,192 |
| 6 | 260 | $(1+\sqrt{17})/2$ | 8,192 |
| 7 | 80 | $(3+\sqrt5)/2$ | 4,096 |
| 8 | 24 | 3 | 12,288 |
|  |  | 4 | 1,024 |
| **Total** | **1,024** | **Total** | **64,512** |

This is an asymptotic classification with matching quantum lower bounds and permutation upper bounds. It gives the exact least positive rate of linear growth in qubits for persistent sensitivity, $\tfrac12\log_2((1+\sqrt5)/2)$ per contact. A controller that chooses B only on the recurrent $+i$ row, with the required initial split supplied on the two single-letter rows, attains that rate. More simply, choose B exactly at signed charge $+i$ everywhere.

**Exponential proof.** On the eight rows let T be the vector update that uses addition at each fork and maximum elsewhere. For each fork pattern the certificate supplies a strictly positive vector v with $T^2v=zv$. The two-step map is order preserving and positively homogeneous. Trapping the all-ones vector between two positive multiples of v proves the matching exponential lower growth from the span inequality. Odd steps have the same rate.

For the upper bound, apply the packing construction in section 3 to all 17 rows. The first nine rows cannot recur and contribute bounded numbers of slots. On each recurrent row there is exactly one recurrent predecessor per letter. Grouping by preceding choice therefore gives T with a bounded additive perturbation. In two steps the perturbation stays bounded by subadditivity of maximum and addition. If the vector is bounded by $M v$, two steps later it is bounded by $(zM+C)v$ for some fixed C. For $z>1$ this grows as $O(z^{H/2})$. Completing the two permutations adds at most a constant factor.

There are 256 recurrent colourings and 64 distinct fork patterns. For each colouring there are 256 initially sensitive extensions on the other nine rows. [The certificate](spectrum.json) uses the signed order $1,i,j,k,-1,-i,-j,-k$. Its entries are $a,b$ and eight integer pairs $(p,q)$ representing $p+qz$ for the larger root of $z^2=az+b$. [The verifier](spectrum.py) checks positivity, every maximum, and every equality using integer arithmetic. For a comparison it checks the sign of $2p+aq+q\sqrt{a^2+4b}$ by signs and squared integers. No approximate eigenvalue enters the verification.

**Linear proof.** The four colourings with no forks are constant on each parity class. Quotient the 17 rows by identical future choice functions. Repeatedly refine the partition by the current output and both successor classes until unchanged. For these 1,024 cases this takes at most four distinguishing steps. The start has no incoming edge. For instance, a positive return could be iterated to create a compatible past of length four, already ruled out by the absence of forks. The recurrent quotient is a single state or a two-cycle with both letters advancing identically.

Apply the packing recurrence below to that quotient. Let v be its vector at depth eight. In each case [the exact calculation](evidence/spectrum.log) checks that two further steps add a vector supported on the recurrent classes, with equal entries there and total $2L$. This check proves all subsequent differences. Indeed, adding the same amount to each recurrent predecessor adds it to both letter demands in exactly the same previous-choice category at the destination, so it passes unchanged through the maximum. No other coordinate changes. The sums of the domain and range increments agree separately for each colour, because the recurrent update permutes the recurrent classes. Completion costs only a bounded number of extra slots.

The quotient states are perfectly distinguishable with at most four more proposals. At histories of length at most $H-4$ their support spans are therefore pairwise orthogonal. The same lower packing argument applies at $H-4$, proving the matching leading coefficient for choice alone. For reproducibility the seven local rows reduce to slopes $2,2,3,3,4,4,5$ in the order shown above. The finite classifications and construction proofs in this theorem use exact replay and the written arguments. The Lean file checks the uniform Fibonacci inequality directly.

## 2. What it did NOT force

### The Stationary Pairing Theorem

Perfect combinations alone allow the three perfect matchings of four objects to coexist as relations without any operation being executed. They also admit the following active counterexample. On the two-bit square let A flip the first bit and B the second. Choose by the XOR of the two bits. The selected map runs around a four-cycle. Every contact toggles the choice, D holds because AA, BB and ABAB act identically, and there is never a pulse. These are genuinely distinct pairings. In fact for any two involutions, reversible selection implies $c(Ax)=c(Bx)$ by applying the inverse-choice identity. The baseline axiom cannot force the initial split in this architecture.

For the converse construction, any two permutations on a finite carrier can be represented by three perfect pairings on a doubled set. One pairing R flips layers. Each of the other two joins $(x,0)$ to $(U_b x,1)$. Apply the chosen pairing and then R. The selected edges themselves form a matching because the selected permutation is bijective. This exhibits the extra structure used in taking an ordered composite. For the paired law even two fixed words in only two involutions cannot suffice. An odd-length word represents an involution, contradicting the change between the start and either double. Two even-length words commute, contradicting the different choices at AB and BA. Three generating matchings suffice for the finite-horizon construction at horizons at least two, with the choice rule and ordering supplied. The layer doubling is a representation cost outside the single-layer gate dimension.

Removing the no-triple rule lets the pulse recur. Take $s(w)=1$ only for the literal word A. This is a valid singleton class of D and the two first children differ. The autonomous choices begin A, B, A, A, A and then stay A. Removing the common-square law instead allows a blank branch forever. Take $m(w)$ to indicate that w starts with A, and let $s(w)=m(w)\oplus (|w|\bmod2)$. The initial split and no-triple rule hold, but every all-B prefix stays blank. Both tests concern allowed words and can be implemented through any fixed horizon by the finite tree construction of section 3.

A readable observable need never be measured. The finite order parameter $\tau$ neither assigns a duration to a contact nor forces a first execution. The underlying equations have no metric, source tensor or variational law. The same finite relations can be assigned to distinct points in flat or curved spaces without altering any equality tested here. No gravitational equation, spacetime dimension or universal physical arrow follows from this proof.

## 3. Exact minimum repair

### The Incoming Choice Theorem

For the [paired source](../../Report.md), the [existing native implementation](../../PairedSource.lean) gives a signed quaternion charge and a bit blank exactly at $\epsilon,B,BA$. Its control choice is the BA row above with initial B. The two relevant comparisons happen at different moments.

| History | Next choice | Remaining depth | Visible mark | Just set |
|---|---|---:|---|---|
| ε | B | 2 | blank | — |
| B | A | 1 | blank | no |
| BA | B | 0 | blank | no |
| BAB | B | 0 | set | yes |
| BABB | A | 0 | set | no |

Define the record on a nonempty history $wa$ as the signed charge and mark after $wa$. The target asks whether $s(w)=s(wa)$. On AA and BB the record is the same $(-1,\mathrm{set})$. The previous choices are B and A respectively. The current choice is A in both cases. Thus AA has no pulse, while BB has one. Even the full common-square row identifies the two histories. By [the recovery-on-fibres theorem](Rigidity.lean) any sufficient extension of the record must distinguish them. Appending the previous choice suffices for all words, since the current choice follows from the record. The exact repair is **one bit**, already present as Q in the full gate. On exact reachable histories P and Q have definite values, so their equality can be read without disturbing a definite history. Global commutation of P and Q is unnecessary.

The seven [native runs](evidence/native.log) test all 34 directed transitions or all 17 rows, as appropriate. They check the collision, the previous choice, the repair, three levels of access to sensitivity, and the collision even with the full row. The Boolean liveness flag requires one bit beyond charge alone. It requires zero extra bits beyond the paired signed record.

### The Reversible Packing Theorem

Take any finite deterministic labelled transition system $G(i,a)$ with a single initial label o having no incoming edge. The visible label is required exactly at each possible stop through H on undisturbed word evolution. The choice $f(i)$ is a function of that label. Both proposal unitaries and the full coherent selector are required. This contract includes no readout of the path or free measurement memory.

Start with $v_0(i)=[i=o]$. For each destination j and previous choice b, put

$$
 r_{h+1}(j,b)=\max_{a\in\{A,B\}}
   \sum_{i:\,f(i)=b,\ G(i,a)=j} v_h(i),
 \qquad
 v_{h+1}(j)=[j=o]+\sum_b r_{h+1}(j,b).
$$

Set $r_0=0$, $D_b=\sum_{i:f(i)=b} v_H(i)$ and $R_b=\sum_j r_H(j,b)$. The minimum dimension for classical permutations and complex unitaries is the same,

$$
 \boxed{\sum_b\max(D_b,R_b)} .
$$

**Lower bound.** Span the reached supports for each visible label through h. Distinct labels are orthogonal even for a general exact POVM, since they lie in the one and zero eigenspaces of the effect for a given answer. Under a fixed letter a, the images from the distinct predecessor labels in the sum remain orthogonal. Taking the better letter gives the maximum. Images of different preceding choices are orthogonal by the transported projector. The initial label contributes separately. This proves the recursion as a lower bound by induction. The present selector sector has dimension at least $D_b$ and its transported sector has dimension at least $R_b$. They have equal rank. Summing the larger demand for each colour proves the bound.

**Attainment.** Use a basis slot for the start and ordered pools of slots for each pair $(j,b)$. Process slots by first reachable depth. For each fixed letter separately send the next available source of colour b and destination j into the lowest slot of that pool unused by this letter. Create it if necessary. The two letters can use the same pool in different ways. By induction the pool sizes are exactly r, since each letter uses an initial segment. All required edges at depths below H are now fixed, including edges reached a second time by longer words.

Give each reached slot its prescribed present colour. Enlarge each domain colour to $\max(D_b,R_b)$ with spare slots. Assign the initially uncoloured range slots, including the start, to make the range colour counts identical to the domain counts. This is possible since the remaining deficits sum to the number of uncoloured slots. For each proposal independently match the unused domain and range slots of the same colour. Each proposal is a permutation, and the selected action is a permutation because each colour maps bijectively to its own range colour. Linear extension gives the required quantum gate.

### The Cost of Closing the Selector Theorem

For the paired source, labels 0 through 7 are marked charges in the order used above. Labels 8 through 10 are the three distinct blank states. Here is the full input to the recurrence.

| j | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 4 | 7 | 2 | 5 | 0 | 3 | 6 | 1 | 10 | 6 |
| B | 2 | 3 | 4 | 5 | 6 | 7 | 0 | 1 | 9 | 4 | 1 |
| Choice | A | B | B | A | A | B | B | A | B | A | B |

For $H=0,1,2$ the exact full-gate dimensions are 1, 3, 8. For $H\ge3$ the answer is

$$
 D_{\rm gate}(H)=6H-c_{H\bmod4},\qquad (c_0,c_1,c_2,c_3)=(1,2,3,2).
$$

For an all-horizon proof, let e be one on the eight marked slots and zero elsewhere. The recurrence sends $v+3e$ to the update of v plus $3e$. At a marked destination both letters have one marked predecessor each, and these two predecessors have the same colour. Hence both terms in that colour's maximum increase by three. No other maximum changes. Direct evaluation gives $v_6=v_2+3e$. Thus both domain and range demands increase by 12 per colour every four steps starting at depth three. The values at depths 3 through 6 are 16, 23, 28, 33. See the [first eighteen ledger rows](evidence/study.json).

For comparison, the [earlier exact bound](../Report.md) for the signed output with separately commanded proposals is $3H$ for $H\ge1$. It persists if the selected map need only match the demanded action on the reached slots strictly before H and may be independently completed elsewhere. Drop the previous-colour partition in the slot construction. The selected partial map is injective. The only destination reached by both selected letters is label 1. The selected B edge from label 10 uses the first slot there. The A edge from the initial label has already used that slot for A, so every selected A edge from label 0 uses a later slot. Complete the selected map arbitrarily to a permutation.

| H = 32,512 | Exact dimension | Whole qubits | AA and BB slots |
|---|---:|---:|---|
| Independently completed selected action | 97,536 | 17 | 3 and 3 |
| Full in-place reversible selector | 195,071 | 18 | 3 and 6 |

[The constructor](build.py) checks both incoming colours on the whole carrier, all three permutations, 195,068 reachable slots and 390,122 required edges in the larger device. Three additional slots balance the two colours. A breadth-first traversal verifies the word contract because each transition depends only on its current slot and letter. The hashes in [the replay](evidence/build.log) cover the complete little-endian 32-bit permutation arrays.

## 4. Next foundational reduction

### The Inverse Consistency Test

The premise that matters can be tested at two states, without asking for a preferred starting moment. Given a reversible selector and a candidate sensitive x, pull back to u and v from the Two Origins Theorem. If the same two word identities hold there, sensitivity at x is impossible. If sensitivity is observed, at least one pullback witnesses precisely where the forward law stops applying. The obstruction persists with unlimited memory. The countdown requires the additional resource bound. These two conclusions answer different questions about a boundary.

The exact regime is restrictive. Removing full in-place control removes the transported selector argument. Removing all-word testing permits a controller specialized to a single trajectory. Permitting fresh entropy sinks changes the rank problem. None of these stronger demands is a consequence of the existence of perfect pairings. A causal restriction on valid origins follows once a reversible feedback mechanism is sensitive. An unconditional command to perform the first observation remains absent.

**Verification boundary.** The [Lean audit](evidence/audit.log) checks the local equivalence, past classification, native choice, one-bit repair, linear transport and rank separation, Fibonacci induction, countdown predicates and two-origin obstruction. The general slot construction, the complete asymptotic spectrum, finite dimension formula, uniform projective readout and probability-error estimate are written proofs with exact computational checks where indicated. They are outside the Lean claims. The [local and core receipts](evidence/pins.json) certify finite recovery instances. They do not certify the analytical proofs.

All work is in this study. The parent study was [replayed read-only](evidence/prior.log). [The replay script](check.sh) verifies pinned dependencies and local SHA-256 sums. Its default mode rechecks the four Lean files one at a time under Lean 4.36.0 with warnings fatal. The receipts-only option reruns the integer, native and visualization checks and audits the saved compiler logs. No Lake build is needed.
