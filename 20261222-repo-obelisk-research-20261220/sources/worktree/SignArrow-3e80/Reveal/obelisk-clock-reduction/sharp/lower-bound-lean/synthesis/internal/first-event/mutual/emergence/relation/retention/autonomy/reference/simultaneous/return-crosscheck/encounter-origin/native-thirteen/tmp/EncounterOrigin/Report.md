# The two distinctions that separate a beginning from a cycle

**Obelisk · Causal Boundary Rigidity · 18 December 2026**  
[Combined Lean proof](Probe.lean) · [Axiom inspection](Probe.log) · [Native checks](evidence/cuts.log) · [Replay instructions](Check.md)

The generated encounters can produce an exact quaternion observer that returns. They can also support an observer with a unique beginning. The same interactions occur in the same order on the entire sign circuit in both cases. The difference is whether the sites that generated the second encounter are left occupied, and whether their occupancy is part of the boundary. The smallest irreversible observer has nine futures. The smallest observer that exposes the beginning by distinguishing equal-length histories with the same quaternion product has thirteen.

## 1. What the record forced

Write $F_f(u)(t)=f(ut)$ for the future of a history. Equality of futures tests **every finite continuation**, including the empty one. Write $u\sim v$ for equality and $\epsilon$ for the empty history. For two commands $A,B$ put

$$
D:\quad pAA\sim pBB\sim pABAB\quad\text{for every }p,\qquad E=AAAA.
$$

A beginning is irreversible here when no nonempty word has the initial future. A faithful recurrent regime means that the futures after $E$ are exactly classified by quaternion multiplication, with $A\mapsto i$, $B\mapsto j$. The joint target includes $D$. Everything concerns available continuations. No word is presumed to occur.

The proof builds on the earlier [17-row normal form](Probe.lean#L23) and [quaternion criterion](Probe.lean#L648). The new proofs start at [the physical seed](Probe.lean#L730). Throughout, the senses of equality, word order and reachability are fixed.

### The Generated Contact Theorem

Start with active, unequal visible charges $x,y$ in the mixed-write circuit. Take $A=(x,y)$. On the two borrowed vacant sites the first contact writes $a=F(x,y)=x\oplus y$ and $b=F(a,y)=x$. The second available contact is $B=(a,b)$. In the example seed, $(1,2)$ produces $(3,1)$. The contrasts are $x\oplus y$ and $y$, distinct and nonzero.

For **any** two unequal active pairs in this circuit the live sign signal satisfies $D$ **if and only if their contrasts differ**. Each square applies the same hidden sign $Z$. With different contrasts the products in opposite orders differ by $Z$, so the alternating square also applies $Z$. With the same contrast the two products commute, so the alternating square applies the identity. The observer distinguishes $Z$ from the identity. Equality of the bank after a prefix propagates to every suffix. These are identities of the actual mixed-write and flag computations. [Proof](Probe.lean#L877)

The constructed second contact therefore forces $D$ for this signal and its futures number exactly eight. Yet $A^4$ restores the complete tracked state for every starting bank and every following word. The observer sees how order matters while allowing a perfect return. [Fourth power](Probe.lean#L863) · [Exact quotient](Probe.lean#L900)

### The Two Distinctions Theorem

Now forget the circuit. Allow any deterministic output set and any family $P$ of **positive distinctions** $u\not\sim v$. This includes an infinite family. Assume $D$. Let $I(w)$ be the universal row in the 17-row table, and $q(w)$ its quaternion product. Let $U(w)$ preserve each of rows 0 through 8 and identify the four opposite pairs in the recurrent rows, $(9,13),(10,14),(11,15),(12,16)$.

First check consistency. No required distinction may identify two words with the same $I$. This condition is sufficient since $I$ itself is a sensor. For consistent demands the complete criterion is

$$
\boxed{\begin{aligned}
P\text{ forces the joint target under }D
\iff{} &\ \exists (u,v)\in P,\ q(u)=q(v)\\
 &{}\land\ \exists (s,t)\in P,\ U(s)=U(t).
\end{aligned}}
$$

*First witness.* If any positive word returns, $D$ implies that equal quaternion products have identical futures. Distinguishing two such words therefore forbids all returns. If no such pair is required, the eight-state quaternion product sensor satisfies every distinction and returns.

*Second witness.* If $E\sim EAA$, appending common suffixes identifies all four pairs of opposite recurrent signs. A distinction inside one such pair forces the sign to survive. That one surviving sign makes the recurrent action faithful. Conversely $U$ is a deterministic right quotient with the sign collapsed. It meets every demand outside those pairs.

The two witnesses cannot coincide in a consistent family. One requires equal products, the other opposite products. Even one arbitrary distinguishable pair, chosen after seeing a successful device, has a Boolean rival that distinguishes it **immediately** and fails at least one conclusion. [Exact criterion](Probe.lean#L1780) · [Consistency](Probe.lean#L1802) · [Binary rival](Probe.lean#L1664)

### The Four Encounter Theorem

The shortest common length permitting both certificates is four. Within each comparison the two trajectories even use the same counts of $A$ and $B$.

| Required difference | Universal rows | Products | Consequence under $D$ |
|---|---|---|---|
| $ABAB\not\sim BABA$ | 8 and 7 | $-1,-1$ | No return to the initial future |
| $AAAB\not\sim AABA$ | 12 and 16 | $-k,k$ | Exactly eight recurrent futures |

Across **all equal lengths**, the sole possible pair with equal products but different futures is $ABAB,BABA$, up to reversal of the comparison. The proof computes the row from length and product through length four with just one exception, $BABA$. All longer words have already reached the recurrent table, even in the maximally discriminating device. [All lengths](Probe.lean#L1923) · [Cost](Probe.lean#L1944) Positive equal-length demands through length three therefore always admit a returning rival under $D$. A current output difference suffices for either test. An equal current answer alone never certifies equality of futures in general. [Length bound](Probe.lean#L1711) · [Order test](Probe.lean#L1618) · [Joint conclusion](Probe.lean#L1634)

### The Twenty-Eight Futures Theorem

The joint target has exactly **28 equivalence relations on histories**. This counts distinguishability, not implementations or numerical choices of readout. Define $J(\epsilon)=\bot$ and $J(w)=q(w)$ on every nonempty word. The exact condition is that the future determines $J$ and is itself determined by $I$.

$$
I(w)\longrightarrow F_f(w)\longrightarrow J(w).
$$

Each arrow means exact recovery on the image. Appending $E$ projects any history into the recurrent part. Equality of two futures persists after this projection and hence forces equal quaternion products. The initial future is also separate. Conversely the left factorization gives $D$, and the right one precludes return and detects the recurrent sign. Every history of length at least five already has its recurrent future. [Interval](Probe.lean#L1334) · [Mature equality](Probe.lean#L1354)

Only five nonsingleton groups of rows can still merge. They are $\{1,6,10\},\{2,5,11\},\{3,16\},\{4,12\},\{7,8,13\}$. Within these groups are eleven possible pair comparisons. Equivalence and compatibility with appending either command leave 28 patterns. Lean proves coverage, uniqueness and attainment for the full word problem. The generated table is checked inside the proof. A Python enumeration independently partitions the five groups and tests all 500 combinations.

| Number of futures | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Joint target | 1 | 2 | 3 | 6 | 5 | 4 | 3 | 3 | 1 |
| Both four-letter distinctions | 0 | 0 | 0 | 0 | 2 | 2 | 2 | 2 | 1 |

[Lean classification](Probe.lean#L1568) · [Attainment](Probe.lean#L1586) · [Enumerated partitions](evidence/native/interval.json)

## 2. What it did NOT force

**Charge and otherness alone do not yield $D$.** The phrase supplies distinguishability. It does not identify two distinct histories. Indeed, start with *every* positive distinction compatible with $D$. The finite register $(I(w),\mathrm{last}(w))$ preserves all of them while separating $AA$ from $BB$. An arbitrary collection of distinctions with no $D$ assumption also admits the word itself as a register. The finite rival uses at most 34 states. The collision record here contains only the answers to the comparisons allowed to be positive under $D$. If one is allowed to inspect the extra distinction between $AA$ and $BB$, the rival is exposed. [Finite rival](Probe.lean#L1868) · [One-bit repair on this pair](Probe.lean#L1881)

**Unequal contacts do not imply unequal contrasts.** Reversing the original pair to $(y,x)$ gives another unequal pair with the original contrast. The same prepared seed and live sensor then violate $D$. The generated pair and this mirrored pair are alternative choices of routing. A binary label separating the two choices is necessary and sufficient on this pair for recovering the truth of $D$ from the seed. [Counterexample](Probe.lean#L904) · [Repair](Probe.lean#L916)

**Even the same generated contacts do not forbid return.** A command loads the frame if vacant, emits $B$ from those very sites when requested, executes the same tracked contact, then leaves the pair or uncomputes it. The rule uses only the command and prior visible occupancy. The output consists of visible occupancy and the visible flag. All 16 deterministic rules have the same bank, work kit and flag after every word. No hidden sign is supplied as an instruction. The visible preparations, borrowed sites, gate schedule, choice of command, occupancy selector, routing and choice of readout are supplied. The exposed branch after a merge is a logical operation that can discard information. The reversible component gates alone do not implement that discard on a closed system. [Machine](Probe.lean#L987) · [Identical work](Probe.lean#L1160)

- Always uncompute. The whole routed state after $Ew$ equals the state after $w$. There are eight futures.
- Always leave the pair. After the first command the frame stays occupied. There are nine futures, with one transient beginning and eight recurrent states. Hide occupancy and the flag alone has the same eight futures as before.

The distinction $ABAB\not\sim BABA$ is **impossible in this entire family when $D$ holds**. Thus the four-letter witness points to a stricter experiment than the occupancy device realizes. [Clean return](Probe.lean#L1156) · [Exclusion](Probe.lean#L1733)

### The Alternating Tour Theorem

The [closed feedback circuit](/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/unified/autonomous/ClosedLoop.lean) provides a stronger control for an internally chosen next contact. Its labels A and C are exactly the two ordered pairs used here. Its B adds the reverse of C. With only the two original contacts a tour visiting all eight quaternion products exactly once and returning in eight moves has just two possible words, $ABABABAB$ and $BABABABA$ in this study's notation. At any two opposite signs on either tour the chosen next letter is the same. The bit can be present without steering the tour.

The three-contact controller actually lets the sign affect a write. At updates 8 and 24 the ordinary visible coordinates agree and the selected contacts differ. Clearing the flag at 24 changes that next write. Still, the full circuit returns to its prepared state exactly at multiples of 64 updates. Its feedback wiring and repeated execution are supplied. The three-contact orbit and the two-letter space of all possible continuations are different experiments. No claim that all words occur on that orbit is used. [Two-letter proof](ContactTour.lean#L17) · [Contact identification](ContactTour.lean#L34) · [Actual feedback and return](ContactTour.lean#L44)

## 3. Exact minimum repair

### The Two Openings Theorem

Of 16 rules, seven obey $D$ and return, eight fail $D$ and return, and exactly one obeys $D$ and never returns. In this family no return by itself forces the always-retain rule. Two current vacancy tests give an equivalent condition. Start from the same preparation separately and check that the sites are occupied after $AA$ and after $BB$. A Boolean transition whose square sends 0 to 1 must send both inputs to 1. Apply this once for each command. [Rules](Probe.lean#L1072) · [Two tests](Probe.lean#L1123) · [No-return criterion](Probe.lean#L1135)

No experiment confined to one first letter certifies that conclusion across the 16 rules. For either first letter choose a rival that keeps on both occupied inputs and on that opening from vacancy, but clears on the opposite opening from vacancy. The initial state and **the entire machine after every continuation of the chosen opening** agree with always-retain. Therefore even the full branching experiment below one first letter fails. Two preparations suffice and are necessary for this experiment. This lower bound assumes the rule is unknown and there is no independent read of its program. [Collision](Probe.lean#L1188) · [Necessity](Probe.lean#L1198) · [Decoder](Probe.lean#L1208)

### The Predecessor Theorem

The always-retain device distinguishes $\epsilon$ and $E$. After either common next letter, their entire routed states coincide for all subsequent words. One bit is necessary and sufficient to recover which of these two predecessor futures held. A closed injective update on that same state cannot perform this merger. A reversible extension must leave a distinction elsewhere. This is a loss of access at the specified boundary. It does not establish absolute destruction or a thermodynamic arrow. [Collision](Probe.lean#L1216) · [Minimum repair](Probe.lean#L1222)

### The Thirteen-State Theorem

Without the equal-length requirement, nine symbols suffice and are necessary. $J$ itself attains the minimum. With the two four-letter distinctions, every reusable record sufficient for the future contains thirteen distinct values. There are nine admissible patterns with this property. Each contains an explicitly selected set of thirteen inequivalent histories. This is the branch in which an order effect can diagnose the beginning without comparing any history with idle.

The matching detector is particularly simple. Output 1 exactly on rows **3, 7 and 16**, and 0 elsewhere. Its current readings on $ABAB,BABA,AAAB,AABA$ are $0,1,0,1$. Merge row 10 into 1, 11 into 5, 13 into 8 and 16 into 3. Both right transitions respect the mergers, leaving thirteen states. This is pattern 10 in the zero-based catalog. The one-bit output and the thirteen-symbol reusable memory answer different questions. Both nine and thirteen require four bits in a fixed-length binary encoding. Neither is a bound on qubits or the number of physical sites.

[Exact nine](Probe.lean#L1252) · [Thirteen lower bound](Probe.lean#L1832) · [Binary attainment](Probe.lean#L1847) · [Native checks and receipts](evidence/cuts.log)

All decoder claims use the image formulation of `Obelisk.recovery_iff_constant_on_fibres`. A collision makes exact decoding impossible. An injective selection of histories gives a lower bound for every candidate record. The matching quotient supplies the decoder.

## 4. Next foundational reduction

The claim from bare otherness fails even after allowing all positive comparisons compatible with the desired equality. The extra content must constrain which distinctions can be **maintained**. The exact remaining physical question is whether a specified internally available architecture can keep the early difference between $ABAB$ and $BABA$, retain the recurrent difference between $AAAB$ and $AABA$, and enforce $D$ at every prefix. It requires at least thirteen future states. No rule using just the generated pair's occupancy alongside the present sign circuit does it. The 13-state construction proves abstract attainability, without claiming an autonomous mixed-write implementation or a compulsory first event.
