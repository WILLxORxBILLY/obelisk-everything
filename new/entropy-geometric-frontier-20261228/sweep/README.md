# One binary test for the 512-to-one weights

[Reading copy](Sweep.pdf) · [Original report](../Report.pdf) · [The packet](../intrinsic/README.md) · [Weight obstruction](../weight/README.md) · [Exact commands](optimal/commands.txt)

**Obelisk can distinguish the desired weights from every alternative in a precise extension. Its admitted continuations alone do not select them.** A single question suffices. Did any early sign come out negative?

Evaluate that bit on a copy of the current state after a fixed word of permitted turns. Require the answer to survive erasure of the extra memory used on flats. For a repeated list of reversible exchanges with connected action on completions, the following are equivalent.

1. From every start, **no** such terminal word increases the fraction of yes answers.
2. From every start, the 4,096 early sign words occur equally often and each of the 286 flat words has **512 times** the frequency of one sign word.

The proof uses neither a sign law nor a crossing. It tests a one-sided inequality for a binary observation. The inequality is an extra requirement. [F15](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) decides which answers survive. It imposes no comparison of their frequencies.

### What can be attained?

In a fixed comparison, with one [F18 turn](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) per flat-to-curved exchange, the shortest repeated list giving every raw word positive frequency from every start has **4,096 positions**. An explicit list attains the ratio from every initial record, memory value and phase. Each signed word lasts eight ticks. No random choices enter execution.

Every shortest exact list loses exactness under at most seven adjacent interchanges of commuting turns, allowing cyclic rotation. A separate control keeps every successful action, the whole return map, sign fairness, pivotality and the crossing itself. Two individual weights still change.

The result applies to the specified controller and clock. The [passive packet](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/hardness.md#L5-L15) supplies neither the exchanges, the memory, the sign readout nor this controller. In the original experiment a completed history stays on its own side.

## The records and the allowed experiment

Use the [indexed exact covers](../intrinsic/packet/README.md) on three blocks. Every flat chooses its own copy of $012$ or $015$. The only early history has nine $z$ and three $c$ packets. Write their minus bits as $b_0,\ldots,b_8$ and $a_0,a_1,a_2$. The visible record $R$ is the flat name or the three bits
$$
v_j=b_j\oplus b_{j+3}\oplus b_{j+6},\qquad 0\le j<3.
$$
At fixed $v$, rank $u=(b_0,\ldots,b_5,a_0,a_1,a_2)$ recovers the remaining three signs. Use little-endian integers. Write $h=a_0\oplus a_1\oplus a_2$ for the hidden bit in this chapter.

| Visible record | Number | Raw words per record | Comparison bit $Y$ |
|---|---|---|---|
| Aligned cover | 269 | 1 | 0 |
| Mixed cover | 17 | 1 | 1 |
| Early profile | 8 | 512 | $v_0\oplus v_1\oplus v_2\oplus h$ |

For $X=(-1)^Y$, flipping one $c$ sign changes $Y$ exactly on the early side, taking the empty operation on flats. Thus the derivative equals the curvature indicator there and on flats. This uses the stated response. The [countermodels](../intrinsic/packet/README.md#the-weight-test) show why its wiring matters.

### Three distinct readings

The passive reports are unit hits. The raw report $D$ retains an indexed empty word or a full signed word. The extended state $s$ also retains nine bits on flats, erased by $D$. Reversible exchanges of whole fibres require this much added space [by injectivity](../weight/README.md#the-missing-nine-bits). Thus $|S|=294\cdot512=150528$ and $|D(S)|=4382$.

Grant a menu of fixed single turns, each legal on all of $S$ and projecting to a flat-to-curved transposition. Repeat a fixed nonempty list. Count the state **before every command**, including a silent one. Successful moves alone alternate sides and would give half the time to each. Frequencies below are empirical over a complete return. A product of permutations always returns, and every phase is reached by a bijective prefix.

The [one-shot constraint](../weight/README.md#what-can-actually-move) forbids appending firings to connect completed histories. The [D7 text](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md#L25-L40) separates the permitted actions from selection. All positive constructions here explicitly grant both.

## One recoverable question forces the ratio

Let $C$ be the set of eight early records. Let $e$ be the unique all-plus word and $v_*$ its profile. The query
$$
q(s)=[R(s)\in C]-[s=e]
$$
asks whether any early sign is negative. It is the OR of the minus bits, zero on an empty word. OR is built from XOR and product. Grant the raw readout and a menu acting transitively on $S$. A fixed terminal word $P$ is evaluated **separately** on a copy at each tick. It never changes a later tick.

If $P$ induces $\sigma$ on records, then
$$
q(Ps)=[R(s)\in\sigma^{-1}C]-[s=P^{-1}e].
$$
The [preservation test](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) $D\vdash q\circ P$ holds exactly when $P^{-1}e$ lies on the curved side. Otherwise exactly one pad value of a flat is distinguished from the other 511. The test concerns the final answer. The intermediate turns may use extended states.

### Theorem and proof

For every start $x$, require the time average of $q\circ P$ to be at most that of $q$ for every word passing this test. This condition is equivalent to the target in the opening statement.

**First turn the inequality into equality.** Fix the starting phase. Take a common return length $L$ by using the order of the period permutation times the list length. Each prefix $U_t$ permutes $S$. For fixed $P$,
$$
\sum_{x\in S}\sum_{t<L}\big(q(PU_t x)-q(U_t x)\big)=0 .
$$
At each tick the same finite set occurs twice. Every inner sum is nonpositive, so all are zero. No probability on starts was used. [Lean proof](Terminal.lean).

**Single-run variant.** For one start, ask that neither answer becomes more frequent. This gives the same equality directly. Everything below then works on that run alone, even for a supplied finite raw distribution with no dynamics at all. One-sided testing at a single start lacks the sum argument.

**Move the excluded word.** For any curved word $w$, send $w$ to $e$ by transitivity. Correct the visible permutation afterwards to preserve the curved side while fixing the whole fibre of $v_*$ pointwise. This is possible by the path swaps on the next page. The read becomes $[R\in C]-[s=w]$. Equality of the yes counts forces $w$ and $e$ to have equal counts. Call this common frequency $b$ in the run.

## What the terminal words can and cannot see

**Compare each flat.** Exchange $f$ with one fixed $v\ne v_*$ in $C$, leaving the exceptional fibre untouched. The change in the answer is
$$
q(Ps)-q(s)=[R(s)=f]-[R(s)=v].
$$
Hence every flat has frequency $512b$. Normalization gives $b=1/(294\cdot512)$. Conversely at these weights each record has mass $1/294$ and every allowed excluded atom has mass $b$. Every recoverable terminal word has yes frequency $8/294-b$. This proves the equivalence for the entire menu of words.

**Path swaps.** For a simple path of edges, perform all its swaps and then undo all but the last in reverse order. This conjugates the last exchange. It swaps the two endpoint fibres and fixes every other state by the idle property proved below. Thus arbitrary permutations of records other than $v_*$ can be made while fixing its fibre. To correct the image of $C$, match the other seven image records to $C\setminus\{v_*\}$ and the remaining records to flats.

### A finite test and its limits

[Construction](terminal.py) and [check](terminal.log) build 4,095 sign tests and 286 flat tests from the actual commands. The words have lengths 1 to 119. Each sign test moves just the excluded atom in the formula. Each flat test replaces one whole record. These 4,381 equality differences are independent on raw masses. Each flat has its own coefficient, then the remaining differences are a star on 4,096 sign words. This is minimal for homogeneous linear equalities on otherwise arbitrary normalized raw laws, by dimension and positivity at the target. It gives no lower bound on tests of a restricted family of controllers.

**Why erasure matters.** Drop the recovery restriction. The extra tests can now exclude any one pad atom by transitivity. Once the visible masses agree, the same argument forces every pad atom to have mass $b$. This is impossible at the shortest length. A full return then has only 4,096 entries into flats, far fewer than $286\cdot512$ pad atoms. The [sample run](terminal.log) has eight pad values at flat zero. Excluding one absent value gains eight yes ticks. [Probe.obl](Probe.obl) checks the factorization and its failure on two identical raw reports.

With the conditional sign law already known, even the curvature bit suffices as the terminal question. One cross swap per flat tests the same displayed difference.

## Why a single turn restricts the hidden state

Take arbitrary distinct legal binary vectors with alternating comparison $B$. Let $T_a x=x+B(a,x)a$ be the [F18 turn](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). Suppose each actor preserves legality and induces one visible transposition, and these transpositions connect the records. For fixed legal $z$, moving $x$ preserves the following bit.
$$
B(x,z)\oplus[R(x)=R(z)].
$$

**Proof.** On the exchanged records $B(a,x)=1$. Propagate outwards along paths. Across an edge $b$ from a known record to an idle neighbor of $a$, the pairing $B(a,b)$ is one if the two swaps share just the known endpoint. Otherwise the turns would commute while their projections do not. For disjoint swaps it is zero, since a positive pairing gives the braid identity $T_a T_b T_a=T_b T_a T_b$, false on projecting disjoint swaps. Crossing back by $b$ now gives zero on the idle neighbor in either case. Thus every idle state is fixed. On moving $x$, its pairing with $z$ changes exactly when one of the two endpoints is $R(z)$. This proves the invariant.

**Consequences.** A closed visible walk displaces a state by a vector in the radical of the legal span. With connected action on completions, choose representatives $r_i$ by tree transport. The loop shifts form a binary subspace $H$ of dimension nine and each fibre is $r_i+H$. The representatives have off-diagonal pairings one and self-pairings zero. Their matrix is invertible since 294 is even. Each extra edge provides at most one independent shift. In a nondegenerate ambient space the nine radical directions also need nine independent dual directions outside the span. The [full proof](rank/README.md) gives sharp minima of **302 actors for connectivity** and **312 dimensions**.

Adjoin nine symplectic pairs $p_j,q_j$ orthogonal to the representatives. Write a legal state as $r_i+\sum u_jp_j$. The actor
$$
r_f+r_v+\sum_j s_jp_j
$$
exchanges exactly $f,v$ and adds $s$ by XOR on both crossings. The $q_j$ allow rank probes when supplied. No pairing against the legal span alone distinguishes ranks. The signed question requires its stated inputs.

### Why the original comparison alone is weaker

In this XOR encoding give each flat mass $1/294$ and each curved word mass $(1+\epsilon(-1)^{b_0})/(294\cdot512)$ for $0<\epsilon<1$. The comparison $Y$ remains fair at each profile. Any word taking a flat to a curve fails $D\vdash Y\circ P$, because the translated flat ranks realize both parities. Every remaining word permutes flats among themselves and translates ranks between curves, preserving comparison fairness and the overall answer frequency. Thus on this raw law even exact invariance of $Y$ under **all** its recoverable words misses the bias in $b_0$. The excluded atom of $q$ detects it.

## A sharp lower bound on the command period

Let $T$ be the length of the repeated list, $P$ its visible product, and $m$ the number of cycles of $P$. Require that **every** start visits all 4,382 original raw words. This already implies a connected action on completions. Any run reaches every rank at one curved record and paths of bijections carry them to every other record.

For a cycle of length $\ell$, one lap of $\ell$ periods adds a fixed XOR shift. A second lap suffices to return. At a given command position, the prefixes take the members of this cycle to distinct input records. Over all cycles, taking one lap of each, these inputs partition the records. Only one input enters the curved endpoint. Thus summed over cycles there are exactly $T$ curved entries in one lap each.

A silent turn never changes a rank. Count cyclically, so a curved block initially in progress also has an entry. Each cycle needs at least 4,096 entries in its full return. Therefore
$$
4096m\le 2T .
$$
If $m=1$, both endpoints of every command occur once in the lap and the two identical shifts cancel. Already one lap returns exactly, so again **$T\ge4096$**. [Counting lemma](Cost.lean) · [Reduction to command positions](optimal/README.md#why-no-shorter-list-can-work).

### Equality forces blocks of eight

At $T=4096$, one 294-cycle has the wrong parity for an even number of swaps. Thus there are two cycles. Both must take two laps, and every curved sign word is entered just once per complete return. If the target holds, the count of each sign word is
$$
\frac{2\ell\cdot4096}{294\cdot512}=\frac{8\ell}{147}.
$$
Both lengths must be multiples of 147 summing to 294. Each is 147, giving eight consecutive ticks per word. Every command accepts a curved arrival from some start, so the next occurrence of its curved endpoint is exactly eight commands later. The endpoint list repeats one permutation of the eight profiles.

This bound counts command positions. It does not count distinct actors, gate complexity or return time. In particular the complete 2,288-edge menu, once per period in any order, fails on raw words even though [a visible order](native/README.md) works.

## Attainment by a fixed list of 4,096 turns

[Exact commands](optimal/commands.txt) · [Derivation](optimal/README.md) · [Builder](optimal/build.py) · [Independent replay](optimal/check.py) · [Counts](optimal/check.log)

Number flats $0,\ldots,285$, aligned first, and curves $286,\ldots,293$ by profile. The supplied list uses 1,359 visible edges and 4,000 distinct actors. It was designed for equal occupation and found with a finite search for a [half-list](optimal/flat.txt). Execution uses the table. No frequency distribution is supplied to it.

**Visible part.** At position $t$ touch curve $286+(t\bmod8)$. The first half has visible product $A$ with cycles of sizes 196 and 98. Color each alternately and carry the colors through the swaps. After the half each location has the opposite color. Flats 127 and 168 have the same starting color, lie on different cycles and have identical first-half color counts. In the second half interchange these names by $s$. The product $sAsA=s(AsA^{-1})A^2$ splices the like-colored cycles of $A^2$ into two cycles of size 147. Corresponding slots have complementary colors up to $s$. Each location sees each color 2,048 times. Following one start for 147 periods samples exactly one color at each slot.

**Ranks.** In each half prescribe arriving low bytes $\lfloor t/8\rfloor$ using local slots, exchanging entries 563 and 571. For a flat reference byte $u$ and target byte $z_t$, use shift $u\oplus z_t$. The returning flat byte becomes $u\oplus z_t\oplus z_{t-8}$ with cyclic indices. The exchange clears the residual XOR at the two relabeled flats. All reference bytes return at the period boundary. Opposite colors at corresponding slots supply all 256 bytes at each profile per lap. Toggle the high bit only at position zero. Its endpoints have opposite colors, so each lap flips that bit once. A second lap completes all ranks.

**Full return.** Over $294\cdot4096=1{,}204{,}224$ ticks each flat occurs 4,096 times, each signed word eight. Only 2 to 22 pad values occur at a given flat. A whole-period rotation and a constant rank XOR cover all starts in either cycle. Bijective prefixes cover all phases. [Direct 312-bit replay](challenge.py) independently applies the pairing turn by turn.

## A universal failure under commuting turns

**Theorem.** In every shortest list attaining the target from every start, a cyclic rotation followed by at most seven adjacent interchanges of disjoint swaps destroys exactness for some start. The interchanges preserve the entire extended period map at the chosen cut and every successful exchange, including its input state.

**Proof.** Color the two visible cycles differently and transport the colors through the list. This coloring returns after one period. At any phase, the records bearing one color are precisely the positions visited at that phase over one lap of the corresponding cycle. Exactness requires each flat to have each color for 2,048 slots. Thus each flat changes color at least twice on the cyclic list.

A flat changes color only when its command exchanges opposite colors. Call this a switch. If a switch has a disjoint neighbor, interchange them. The joint action agrees because the supports are disjoint. At the one changed intermediate tick, membership of the switched flat in the chosen color changes. Its count over two laps changes by two, breaking exactness. The same argument applies if either of the two commands is a switch.

Some flat occurs at most $\lfloor4096/286\rfloor=14$ times. Split its appearances into maximal cyclic runs of consecutive commands naming it. If every switch were preceded and followed inside its run by at least seven commands, two switches in the same run would require at least 16 occurrences. In separate runs they would require at least 30. Choose a switch within seven positions of a command just outside its run.

Slide that outside command towards and past the switch. Its flat differs and the curved endpoints within these eight positions are all distinct. Every interchange is disjoint, and the colors at the chosen switch are unaffected until it is passed. If a previous interchange already breaks exactness, stop there. Otherwise the last one does. Rotate first to keep the whole segment away from the cut. This proves the claim.

### The concrete list needs only one

Interchanging positions zero and one changes the flat counts at 31 and 87 by $+2$ for start 3 and the profile counts at 286 and 287 by $-2$. [Exact check](rigidity.log). This control can change individual sign frequencies. The next one preserves them all.

For arbitrary list lengths even robustness under **all orderings** is impossible. The [ordering theorem](tree/README.md#arbitrary-multiplicities) forces a tree with odd multiplicities and a one-cycle product. Then $T$ is odd, one lap returns and the required $T/512$ visits per signed word are impossible.

## What even the crossing cannot recover

Let $\theta$ be the time fraction on the early side. With equal empirical frequencies of the 4,096 sign words, each $v$ hides a fair comparison. Thus for the visible record $R$,
$$
U=\mathbb E\operatorname{Var}(X\mid R)=H(Y\mid R)=\theta,\qquad
d=|\mathbb EX|,\qquad r^2=d^2+U .
$$
The entropy is in bits. The first equality with entropy uses only deterministic and fair fibres. It is the lower boundary of the [general range](../Realization.md). In the exact list $d=252/294=6/7$, $U=8/294=4/147$, $r^2=16/21$. Hence $16U/3=r^4/4$ follows.

### Same sign law and same crossing

Interchange the first two disjoint commands in every block of eight. The full product and the multiset of successful turns with their extended inputs agree. Every signed word still occurs eight times. [Exact counts](challenge.log) over a return follow.

| List and start | Flat 127 | Flat 168 | All other flats | Each signed word |
|---|---|---|---|---|
| Original, either | 4096 | 4096 | 4096 | 8 |
| Commuted, 0 | 4094 | 4098 | 4096 | 8 |
| Commuted, 3 | 4098 | 4094 | 4096 | 8 |

Both flats are aligned. Neither $d,U,r^2$ nor the local pivotality test detects this transfer. Yet on start zero a five-turn terminal word exchanging flat 168 with profile 287 gains **two** yes ticks. It uses the [original actor indices](terminal.log) $1352,0,409,0,1352$. Relabeling this example defeats any report merging two aligned names. A [larger transfer](optimal/control.log) gives 858 and 7,334 ticks.

### Same sign law and different curved mass

Change just 12 commands by [redistributing three aligned names](challenge.py) and correcting the shifts. The two cycles have lengths 148 and 146. Each sign word still occurs eight times, yet the two runs give
$$
(U,d)=(1/37,127/148)\quad\text{or}\quad (2/73,125/146).
$$
Both miss the crossing. The menu connects all completions, every word is visited, and the controller is still shortest. Those facts do not imply the terminal inequality.

## How much timing can the signs tolerate?

Fix one complete orbit of a shortest exact list. Sample its ticks empirically and condition on the early side. The full sign word has twelve bits of entropy. Given $v$, the remaining rank has nine. Let $\phi$ denote the position in the 4,096-command list.

**Full phase.** At a fixed phase a given profile occurs at most once in a visible lap, since the prefix permutes the distinct starting records of its cycle. In the second lap the rank differs by the nonzero return shift. At an occupied $(v,\phi)$ exactly two equally frequent ranks survive. Therefore
$$
H(u\mid v,\phi)=1,\qquad I(u;\phi\mid v)=8.
$$
In the displayed construction the difference is precisely $a_2$. The hidden parity remains fair even though eleven of the twelve signs are known. A single $z$ sign is now fixed. The [protected moment tests](../intrinsic/packet/README.md#what-the-sign-readings-preserve) need the original conditioning. At any list length in this single-turn model, at most two ranks survive a fixed occupied profile and phase on one orbit.

**Sharp bound.** Let a timing label preserve the uniform law of the whole signed word conditional on each attained label. Each word occurs eight times. All labels must occur on every word, so there are at most eight, with entropy at most three bits. If eight are used, each occurs exactly once per word. The phase modulo eight achieves equality because each word lasts eight successive ticks. [Lean bounds](Clock.lean).

### A reusable clock is even more rigid

Let the timing label be a fixed function of the phase, and disclose its entire future under unit advances. Two phases then agree exactly modulo the least period $p$ of that function, with $p\mid4096$. For $p\le8$ every block has the same residue counts. For $p>8$ the support of a block is an eight-element interval on the residue circle. Such an interval uniquely determines its start as the only member whose predecessor is absent. All sign words would have to begin at the same residue. This is impossible since two different profiles begin in different classes modulo eight.

Thus the largest reusable phase information preserving the entire early sign law is **exactly phase modulo eight**, up to equivalent readings. The theorem concerns phase-only reports with future advances. It does not claim independence between successive sign words.

## A return test for the hidden bit

At one profile count **entries**, taking one reading per block. In the constructed orbit all 512 ranks appear once. Advancing 147 periods flips $a_2$ and advances exactly 256 entries of this profile. With $S$ the next-entry permutation on this orbit, $h(S^{256}x)=1-h(x)$. This entry permutation can depend on the orbit.

**General theorem.** Let a deterministic return $S$ have exactly $2M$ available states including all future-relevant memory, with $M=2^k$. If one bit satisfies $h(S^M x)=1-h(x)$ everywhere, then $S$ is one cycle and the first $M$ readings separate all states. No injectivity assumption is needed.

**Proof.** If a tail has positive period $b$ with $2M\nmid b$, write $b=2^j t$ for odd $t$ and $j\le k$. Advancing by $Mt$ preserves the bit by periodicity and reverses it by an odd number of complements. Impossible. Equality of two length-$M$ windows extends to the entire future by complementation. Thus the first $2M$ windows on each orbit differ, exhausting the state set. This forces one cycle and proves separation. [Lean](Return.lean). A 511-cycle plus a fixed point with the high bit read fails the half test at only two states, 255 and 511. [Exact table](Half.obl).

### Two snapshots and the full future

For $M=256$ the pair $(h,h\circ S^{128})$ advances by $(a,b)\mapsto(b,1-a)$ every 128 entries. Each pair occurs 128 times. The signed coordinates undergo $(x,y)\mapsto(y,-x)$ and have zero correlation. This is a time shift on observations. No operator identification with the [compression quarter turn](../history/proofs.md) is assumed.

The two snapshots disclose two bits. The full future distinguishes 512 predictive states, giving nine bits on this orbit. Even the real linear span of shifts of $(-1)^h$ has dimension 256. The rational shift polynomial divides $X^{256}+1$, irreducible by Eisenstein after $X\mapsto X+1$. Since the signal is nonzero its minimal polynomial is that whole factor. Ranks of rational matrices agree over the rationals and reals.

## What a stronger memory update buys

The [tree theorem](tree/README.md) says that any fixed order of 293 connected swaps gives a 294-cycle. Each phase sees every record once in 294 periods. But for fixed bijective matchings on tree edges, transport back to the root gives a conserved rank. One start sees just **one** word per profile. A new operation is required to make the signs fair at a fixed phase.

### Use the same mixed-cover predicate

Use identity rank matchings on the tree. Encode the nine bits with $h$ as the high bit, retaining six $z$ signs and $a_0,a_1$ to recover $a_2$. After each tree sweep, increment this rank modulo 512 if the resulting cover is mixed. The increment is a ripple of the half-adder in [Carry.obl](Carry.obl), with XOR sum and product carry. Access to the rank bits and this conditional update is expressly granted. It lies outside the single-turn model.

After 294 sweeps the rank has advanced by 17. More generally the high bit complements after 256 laps exactly for an odd increment, since $256m\bmod512$ is then 256. The one-bit test forces the entire extended orbit. Every fixed phase sees **all 150,528 states once** in that many sweeps, because its prefix is a permutation. [Combined Lean proof](Combined.lean) · [Direct replay](rigidity.py). Incrementing on all 286 flats instead gives 75,264 states and half the ranks.

### Nine chosen reading times or 256 fixed ones

At the same reference record, after $t$ laps the high bit reads whether $u+17t\bmod512$ is in the upper half. Any desired half-circle can be queried at a future lag because 17 is invertible. The first query halves the candidates. Each subsequent query bisects the surviving interval. Nine adaptive binary reads suffice and are necessary by counting.

A fixed list of $k$ read times cuts at most $2k$ adjacent rank pairs around the circle. Separation requires all 512 cuts, so $k\ge256$. The return theorem attains 256 with consecutive readings. Waiting time and the controller's own storage are excluded from these query costs. The [finite check](rigidity.log) recovers every initial rank by both methods.

## Proof ledger and remaining implication

### What can be tested without sign resolution?

With fair signs on each run, the target is equivalent to start independence of the histogram of the **identity** of the hitter at [counter $E_0$](../../../3-studies/gravity-and-charge/earlier/gravity-complexity/hardness.md#L19-L37). Each flat has its own indexed triple there. The early branch always has $z_0$. The prefix count over all starts has 512 preimages per flat identity and 4,096 for $z_0$ per tick. If each run gives the same histogram, these totals fix it. Fairness divides the last entry equally. The converse follows by normalization. [Lean counting identity](Frequency.lean). The actual passive report is always one. It supplies no such observation.

Even a fully symmetric selector cannot name a first exchange from a curved start fixed by all permutations of aligned and mixed copies. The [symmetry argument and source pins](native/README.md#can-symmetry-choose-the-sweep) give a minimum invariant connected menu of 405 edges and distinguish symmetry of a menu from that of a chosen order.

### Verification

* [Root Lean log](lean.log), [tree log](tree/lean.log) and [rank log](rank/lean.log) give 52 distinct dependency reports across ten files, counting the repeated tree build once. Lean 4.36.0 with the [pinned Mathlib](../Verification.md#reproduce) checked the stated lemmas. The reductions to those lemmas, dimension argument, commuting bound and word construction include written proofs.
* [Native log](native/check.log) and [probe log](certificate.log) give 56 accepted judgments and 56 individually reversed controls rejected at their intended positions. The archived evaluator uses the v8 stand-in. Raw certification stops at the missing [StandardComplexity import](../native/README.md#additional-raw-import-attempt-with-the-full-mathlib-cache). Lean checked copies omitting that unused import, with proof bodies untouched.
* [Run instructions](Replay.md) include the independent finite checks. The large list is a mathematical construction with Python replay. The four small tables are the native tests. Search was used for the witness. The lower bound is a proof.

The remaining implication is precise. To derive the weights from a particular execution one must show why its actual permitted turns connect the completions and why no recoverable terminal word can raise the one-bit rate from any start, or give another sufficient law. Neither permission, optimal length, fairness, the crossing nor the observed quarter turn implies this. No execution law has been added to Obelisk.
