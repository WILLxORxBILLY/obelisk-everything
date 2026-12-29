# Can Obelisk force the 293 tests?

[Reading copy](Obligation.pdf) · [Prior theorem](../persistence/README.md) · [Study](../README.md) · [Checks](Replay.md)

**No.** The algorithm forces a distinction to survive when a specified future answer needs it. If the proposed record loses that distinction, the algorithm can expose the collision and compute the extra memory. It cannot certify that the original record was sufficient.

Here the proposed record is a cyclic string of binary answers with its starting position forgotten. The desired test asks whether this string can predict its own replacement after a manual turn at an unknown time. Each question is tested separately.

### Four decisive results

* **One changed instruction can destroy all 293 passes.** The displayed names and historical signed comparison still agree after every word of manual and autonomous steps. A second construction attains a sharp disparity of 8,961 to one within the same comparison class.
* **Any one of the 293 can fail alone.** All raw weights can be exact. All other 292 reports can pass. Even the histograms of entire raw observation windows of any prescribed finite length can agree across starts.
* **Minimal prediction does not rescue the inference.** At the eight-bit controller optimum with full coverage, at most 11 of the 293 cyclic tests can pass. Eleven is attained. On the earlier 572-actor ring all fail.
* **Universal cyclic reuse contradicts composition.** Take any one of the 293 questions. Its own cyclic answer and seven pairwise XORs with permitted variants cannot all pass, even allowing a different phase for each. Passing the 293 original tests forces at least 1,016 distinct derived XOR tests to fail.

The positive result survives in its exact scope. The 293 **mean** tests force the weights and are minimal even among rational scalar mean tests of the raw output in the controller model below. This is a different question from the 293 cyclic tests.

## The experiment and the two records

Use the [reversible extension](../persistence/README.md#what-can-move-and-what-a-clock-sees). Each state $s=(i,u)$ in the physical set $S$ consists of a name $i$ and a rank $u\in A=\mathbb F_2^9$. The names are 286 indexed flat covers and eight early profiles $v$. The [packet instance](../intrinsic/packet/README.md) has 269 aligned and 17 mixed covers. With the profile, the nine free signs recover all twelve early signs. Flat rank is extra storage for reversibility. The raw output $D$ forgets it on flats.

Grant a transitive menu of [F18 exchanges](../sweep/rank/README.md#normal-form-when-all-completions-communicate). Each swaps a flat and a curve, adds a fixed XOR on crossing, and fixes all other points. Manual turns leave controller memory $k$ unchanged. Every start is legal by closure at every occurring memory. Autonomous $P$ chooses an actor and the next memory from $(i,k)$ alone, and is a permutation on the augmented domain. Count the current state before each tick, including holds. Counterexamples can all use the full menu.

### One bit on a copy

For each chosen terminal word $W$ apply it to a copy and ask whether any early sign is negative. The [293 words](../persistence/witness.py) give bits of the form
$$
q_{v,F}(s)=[i\in F]+[i=v,\ u\ne0],\qquad |F|=7
$$
with seven flat names. The positive states number $7\cdot512+511=4095$. With $Z=\{0,\ldots,6\}$ take all eight $(v,Z)$, then at profile zero exchange one flat in $Z$ for an outside flat along each of 285 edges of the [specified tree](independent/README.md#which-tests).

For any bit $q$ write $Q_q(x)$ for the periodic string $q(P^t x)$ up to rotation, using the physical part at each tick. Use the least rotation of its primitive period for equality. Write $m_q$ for its fraction of ones. The cyclic test is $Q_q\vdash Q_q\circ M$ for each manual actor $M$. The mean test uses $m_q$ in both places instead.

## What the algorithm actually forces

The [algorithm, steps 1–9](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9ea0203c592980a6cfab96628d921b46f5e56571/algorithm-20261223/ALGORITHM.md#L1184-L1226) asks for the target and admitted operations, strips premises, looks for twins, repairs failures and repeats the test after composition. A witnessed failure is a legitimate outcome. [D7](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md#L19-L40) makes recovery an external judgment. [F15](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) specifies its truth condition.

Fix a view $V$. Write $wx$ for executing a word in listed order. Define the full response row
$$
R_V(x)(w)=V(wx).
$$
The empty word recovers $V$. Prepending any command updates $R_V$. If another record updates under the same commands and recovers $V$, induction on $w$ shows it recovers $R_V$. This is the [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) and [F22](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F22/text.md) minimum. For a total action alphabet,
$$
V\text{ updates itself}\quad\Longleftrightarrow\quad V\vdash R_V.
$$
[Lean proof](Future.lean). The reverse recovery $R_V\vdash V$ always holds. The cost of the gap is the maximum number of distinct response rows over one value of $V$. Distinct rows need distinct supplements. Indexing rows separately inside each fibre suffices.

### Smallest direct refutation

On the three nonzero points $a,b,a+b$ in a binary alternating plane, let $P$ be the turn by $a$ and read comparison with $b$. The cyclic answers are constant one at $a$ and alternating 01 at both others. The turn by $b$ fixes $b$ but takes $a+b$ to $a$. The two equal reports now disagree. Three states suffice and fewer cannot, since every partition on two points is constant or discrete. [Triangle.obl](predict/Triangle.obl) refutes reuse and compiles the three-state repair.

## A single immediate question already forces the full fibre

There is a positive consequence stronger than merely retaining all the visible names. Freeze a memory slot. Classify all records that update under every manual word.

If a class touches two names it contains a point of a third. Use an exchange out of the pair, idle at the other member. Its updated report must agree there and at the moving member. Now every actor fixes the class in report value because it is idle somewhere in the class. Transitivity fills the entire domain. [Escape lemma](../persistence/Moving.lean).

Thus any nonconstant reusable record distinguishes the visible names. Within each name, equality of ranks in the record transports to every other name under **every common translation**. To send $(i,u)$ to $(j,u+d)$ use transitivity. The same word sends $(i,u')$ to $(j,u'+d)$. The rank differences identified anywhere consequently form a single subgroup $H\le A$. Equivalently the record is
$$
(i,u+H).
$$
All such records update. [Lean subgroup proof](Future.lean). This extends the [comparison-profile classification](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b7869dd8bf09c96df9f442204578389d762461bc/new/open-exploration-20261228/obligations/Components.md#L9-L30) to the extra rank coordinates of this packet.

### One excluded word destroys every nonzero kernel

Any one instantaneous $q_{v,F}$ distinguishes zero at $v$ from every other rank. Hence $H=0$. Its minimum manual predictor keeps **150,528** physical states. Over its zero answer this takes **146,433** supplementary values. Adding all the other instantaneous questions costs no more states on this fibre.

This observation also explains the price of forgetting flat storage. The raw output $D$ answers every one of the 293 instantaneous questions. On two copies of the same flat with different pads a manual word can move the distinction onto the exceptional rank at a curve. A future predictor cannot keep just $D$.

## What happens when autonomous steps are admitted too?

For either one instantaneous question or all 293, the minimum joint predictor has an explicit product form. Write the projected controller table as
$$
(i,k)\longmapsto(j(i,k),d(i,k),k'(i,k)),
$$
where $d$ is the actual displacement, zero on a hold. On the memory set take the coarsest equivalence $\simeq$ whose equivalent entries give the same $(j,d)$ and equivalent next memories for every visible input $i$.

**The full predictive state is $(i,u,[k]_\simeq)$.** Different physical states have a separating manual word independent of memory. If $(s,k)$ and $(s,l)$ have equal full response rows, manual transitivity transports that equality to $(t,k),(t,l)$ for every physical $t$. Ticking now forces equality of the successor physical states and equivalence of the next memories. Conversely the displayed product recovers the immediate answer and updates under every step. If actor names are observable, include the selected name in the table comparison.

### Why selecting the next turn cannot supply the missing implication

Any unphased report is constant on each autonomous orbit. If the next actor were determined just by all such reports and the current name, each orbit would follow a fixed map on names. A periodic trajectory of that map is a simple cycle or a stationary point. A moving simple cycle alternates sides, visiting at most eight flats. This contradicts the required coverage of 286 flats. Extra information must determine which departure occurs.

The [next-act result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9899f5fa88fb852c27964ecec98cdf0c667535d4/obl-20261223/checks/Next.lean#L11-L24) fixes the action once behaviour is supplied. The [crossed-reading study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9de415df26419dd20e6240ad8db14ff43e0b9bda/new/report-parity/crossed/live/README.md#L13-L29) distinguishes a carrying hypothesis from a special realization. Neither identifies the complete behaviour with an arbitrary unphased projection.

## One changed entry breaks every test

Start with the [9,216-value controller](../persistence/README.md#the-sharp-bound-and-its-attainment). Here is the whole schedule. A layer has 288 segments indexed from zero. Segment $j$ visits profile $j\bmod8$ once, then flat $j\bmod286$. Each name receives 36 ticks per layer. Give flats 0 and 1 blocks of 35 and 1 on their two visits, and every other flat one block of 36. Choose idle turns during holds.

The projection cycles through 256 layers. Every projected address occurs exactly once by numbering the visits at each name. Only the final exit of each layer changes rank, by $p\oplus(p+1)$ in layer $p$. The last increment uses 256. A second lap adds 256 throughout. Thus the 512 layers carry ranks $0,\ldots,511$ up to a common XOR. Each question removes the same positions in one layer. Changing the initial rank moves just that layer, giving a rotation. All tests pass.

### Replace one actuator choice

In layer zero, change the displacement on the **first** departure from profile 7 to flat 7 from zero to one. Keep the projected table identical. The lap displacement is now 257. On the first lap the first visit to each profile precedes the edit. All later visits have the low bit toggled. The second lap translates these counts by 257. At **every** profile the counts on the reference run are
$$
37\text{ at }0,257,\qquad 35\text{ at }1,256,\qquad
36\text{ everywhere else}.
$$
Every signed word still occurs. The 293 tests all fail even as mean tests. Take starts at the first visits to profiles 0 and 1 in layer zero with rank zero. Their reports agree because they are on the same orbit. The manual exchange of profile 0 with flat 0 adding one puts the first start on the translated orbit and fixes the second. The number of excluded hits changes from 37 to 35 on **every** question. The programs differ at just one projected address out of 2,709,504. [Exact replay](paired.log).

## How much bias can the comparison hide?

Let $h(u)$ be the XOR of rank bits 6 through 8. The historical response $Y$ is $\operatorname{parity}(v)\oplus h$ on curves, zero or one on the two flat types. Compare programs with identical projected transitions and identical displacement modulo $\ker h$. From any identical start, the name, controller memory and $h$ agree after **every** interleaving of ticks and manual turns. This follows by induction, including terminals on copies. [Lean proof](Blind.lean). The one-entry edit has this property.

Even comparisons with any fixed vector in the legal span agree by the [rank normal form](../sweep/rank/README.md#normal-form-when-all-completions-communicate). The statement concerns this observation family. Selected actor names and raw signs may distinguish the programs.

### Achieving the sharp full-support limit

Each profile has 9,216 visits per $h$-class in a full return. Each class contains 256 signed words. If all occur, an individual count is bounded by $9216-255=8961$. The bound is attained simultaneously in every class.

Write $p=(a,b)$ in two four-bit halves and $\sigma(p)=(b,a\oplus b)$. Both $\sigma$ and $p\mapsto p\oplus\sigma(p)$ permute the bytes. Use slots $k=36p+j$ with $0\le j<36$ for the visits to each name in a layer. On the first visit to each **curve** replace $p$ in this slot formula by $\sigma(p)$. This only renames projected addresses. Define
$$
f(36p+j)=p\oplus256h(p).
$$
On an edge from slot $k$ to $l$ add $f(k)\oplus f(l)$ to the former displacement. On holds this is zero because the flat stays within the same layer. On crossings it is another allowed actuator. The adjustment is invisible to $h$ and telescopes. For the reference start, the new rank at a slot is the old rank XOR $f(k)$.

## What the crossing can and cannot certify

On 35 visits per layer at each profile the adjusted rank is either 0 or 256. The second lap interchanges them. At the remaining visit the low byte is $p\oplus\sigma(p)$. These visits over two laps include every rank once. Hence the two large counts are $35\cdot256+1=8961$ each and the other 510 counts are one each. The same manual witness changes the yes counts to 147,455 and 138,495. [Paired programs](paired.py) · [Stepwise audit](paired.log).

With $X=(-1)^Y$, all three programs, on every orbit, have the same flat masses, profile masses and conditional biases. Therefore
$$
d=6/7,\qquad U=4/147,\qquad r^2=16/21,\qquad
16U/3=r^4/4 .
$$
On the [given response](../intrinsic/packet/README.md#what-the-sign-readings-preserve) flipping one $c$ sign changes $Y$ exactly on the curved side. This pivotality identity survives too. It depends on which response is wired to the flip.

### A loss of information even at the same point

In each curve and each $h$-class the eight remaining bits have entropy eight in the passing program. For the extremal program their conditional entropy in bits is
$$
h_2(255/9216)+(255/9216)\log_2 255.
$$
The observed bit $h$ is still fair. Its compression defect at a curve is still one. The signed words that the compression cannot distinguish are distributed quite differently. Even a comparison protocol choosing its next permitted action from the preceding visible and $Y$ readings will see identical answers starting at the same input.

## What is actually minimal about 293?

For the original questions, every moving connected memory component has the [interruption property](../persistence/README.md#the-consequence-of-forgetting-the-phase). An orbit-constant report that updates under each manual turn must be constant throughout the component. Its class at a visible move absorbs all names by the idle argument, then spreads to all slots over the connected tick edges. In a wholly stationary component the mean is the current bit. If it updated, each manual involution would permute the two values. Every actor has an idle point, so its permutation would be the identity. Transitivity contradicts the presence of both values.

Take a common return length. Summing the yes counts over all starts at each tick counts each physical state once per memory, since the tick permutes the product. If the mean test passes, every run in the component therefore has yes frequency $4095/150528$. Translating the initial rank translates every rank in the run. At each $v$ varying the resulting exception makes all signed masses equal within that profile. The tree swaps give equality of every flat mass $a$. The eight equations $7a+511b_v=4095/150528$ give one common signed mass $b$ and normalization gives $a=512b$. Conversely those weights make all 293 means constant.

### Lower bound inside the actual controller class

Even arbitrary lists of fewer than 293 fixed **rational-valued scalar reads of $D$** cannot force the target by self-update of their return averages. Restrict to laws uniform within every profile. Each mean is one rational linear functional of 294 name masses. Including normalization, there is a nonzero integer null vector $d$ with zero sum. The next construction realizes the perturbations as **runs**.

Consequently, replacing the mean test by a question that already encodes the entire histogram, a real number with independently weighted coordinates, or an update of a longer record changes the minimization problem. The bound concerns one scalar rational average per test.

## A realization lemma for the linear lower bound

Fix any integer vector $d$ from the previous page. Choose an integer $M\ge36+\max_i|d_i|$. Form two projected cycles. In the first, name $i$ receives $M+d_i$ ticks per layer. In the second it receives $M-d_i$. Each layer has $294M$ ticks. Use the same 288 segments as before, allocating each curve its quota among its 36 appearances and splitting each repeated flat quota into positive blocks. All other flats get one block. Holds use idle commands.

Repeat each layer 512 times with rank equal to the layer index, changing it only at the final exit and wrapping to zero. The projected cycles jointly use $1024M$ slots per name. Allocate disjoint slot numbers at each name by occurrence indexing. Put slot zero in the first cycle at profiles 0 and 1 and in the second cycle at flat 0. This makes every address legal, and manual crossing connects the cycles. Each projected lap has zero net shift. On every translated lift the signed words within a profile are uniform, because each layer carries one rank and the name quotas are unchanged.

Every specified mean agrees across the two cycles and all starts. So it certainly updates under every manual intervention. Both cycles have wrong name masses. For the actual 293-question list, removing any one leaves a nonzero null vector. Every such vector changes the missing equation, since the full matrix with normalization is nonsingular. The two starts and one actor at slot zero therefore witness failure of the omitted mean.

[Integer construction](means.py) checks all 293 deletions, with no approximate rank decision. The large common budget in the [output](means.log) gives existence only. The proof does not propose that a controller should be built at that size.

**Conclusion for averages.** These mean obligations are individually independent and exactly characterize the raw weights in the stated model. Taking them as the missing primitive obligation would therefore put back precisely what was to be derived.

## The 293 cyclic judgments are independent too

The linear construction controls means. A much stronger test compares entire cyclic strings, including run lengths and relative timing within a string.

**Theorem.** For each of the 293 prescribed questions there is a controller that fails exactly that cyclic test. All 293 controllers have the same full manual menu, the same memory size and the correct raw weights on every orbit.

### How the independent failure is made

Use two projected cycles of equal length. Keep an identical layer template except for a short stretch of one flat whose name varies with a six- or seven-layer list. A question sees the binary membership string of this list. Independently it sees the one omitted signed word at its profile. For list length $g$ use $d=2$ if $g=6$ and $d=1$ if $g=7$. The profile's reference rank in layer $t$ is $\lfloor(t-\epsilon_v)/d\rfloor\bmod512$. The delay depends only on the cycle and profile.

A rotation matching the two lists by $k$ layers must also place the removed words at the same positions. These conditions admit a common shift precisely when $k$ agrees with the delay difference modulo $d$. Every initial rank translation contributes a multiple of $d$ and so drops out. A long run of one of the question's own seven flats forces any putative match of the failing strings to align layer starts.

The [five cases and proof](independent/README.md) realize every deletion with this mechanism. The [compressed enumeration](independent/check.log) tests 85,849 controller-question pairs, with 85,556 passes and 293 isolated failures. One fixed actor separates the failed pair in every case.

Even the histograms of **all length-$h$ raw windows** can agree across starts for any preassigned finite $h$. The construction matches adjacent raw pairs. Stretch each tick by a factor $h$ using holds. Every window now spans at most two original ticks, yet any matching rotation must still line up change boundaries. The controller depends on $h$. [Details](independent/README.md#arbitrarily-long-local-records-can-still-miss-the-failure).

## Why a minimal controller cannot supply the obligation

Return to the [earlier task](../execution/README.md). At minimum memory with all signed words present, the projected cycle has $L=75,264$ ticks. A second lap flips a fixed nonzero rank increment. Each signed word appears once. There are 256 distinct autonomous orbits.

A binary question on one orbit is two copies of the projected name mask $E$ with one bit turned off. OR with its translate by $L$ recovers the intact mask. Hence two reports agree up to rotation exactly when their deleted positions coincide modulo the primitive period $p$ of $E$. Across all orbits the missing tick occupies all 256 projected positions of the chosen curve.

### A packing obstruction

If the test passes, all those positions must agree modulo $p$. Then $L/p\ge256$ divides both $L$ and the 2,048 positive positions of the mask. Thus $p=147$ or $294$. Every passing membership bit repeats at lag 294. Each label seen only on flats in a selection of such masks costs at least 256 flat blocks. The entire cycle has at most 2,048 blocks because each requires a preceding curve tick.

The [forest and interval count](predict/README.md#universal-bound-for-tree-certificates) sharpens this to at most **eleven** passing masks. An [equality construction](predict/README.md#equality) gives all eight base tests and three tree swaps. This is sharp for the actual list. All mean tests pass throughout.

### All 293 fail on the original ring

[Exact period enumeration](predict/check.log) gives $p=L$ for every one of the 293 masks on the 572-actor ring. Thus **each cyclic binary answer by itself identifies the whole autonomous orbit**. Predicting its replacement after arbitrary manual words requires exactly 75,264 supplementary values per known orbit. The [full proof](predict/README.md#what-one-deleted-tick-discloses) gives 19,267,584 predictive states. Even after the minimum repair has been performed, the unaugmented report still fails.

## Could ordinary composition force the tests?

Consider the strongest natural shortcut. A fixed permitted word produces another answer to the same question. XOR of two answers is already a primitive operation. If the cyclic self-update property were automatic for every such question and closed under this operation, would the extra demand disappear?

**Impossibility theorem.** In the blind reversible model, a single seven-flat mask with a single profile already gives a contradiction. Choose a three-dimensional binary subgroup $H$ of the ranks. For each of its eight elements $r$ allow the excluded rank to be $r$ instead of zero. Require cyclic self-update separately for every XOR of **one, two or three** distinct such bits. No finite controller passes.

All eight single questions are obtainable from one of the 293 by a fixed preliminary manual word on the copy. To change only the exclusion, carry the desired rank to zero at the same profile by transitivity. Undo the permutation of the other names using endpoint swaps along simple paths. Walking a path forward and then reversing all but the last edge exchanges the endpoints and restores every intermediate point, even when the path passes through the chosen profile. Every resulting answer survives flat erasure. No extra rank sensor has been added. The different continuations on copies are specified operations. Combining their answers uses only [other](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md#L4-L24).

### First proof with fifteen tests

An initial rank translation changes the excluded labels by a common XOR. It commutes with autonomous and manual motion. Tests in the same translation orbit therefore have the same verdict. For subsets of the eight labels there is one singleton orbit, seven pair orbits indexed by the difference, and seven triple orbits. A triple has no nonidentity translation stabilizer since translation by a nonzero element partitions the labels into pairs. Thus $1+7+56/8=15$ representatives suffice.

These are **derived** questions. They need not belong to the original 293. Those 293 are jointly consistent. The stronger rule of automatic preservation under permitted substitution and composition is what fails. A second [eight-test proof](pairs/README.md) removes every triple test.

## Why a rotation forces a planar constraint

Suppose the fifteen tests pass. On one return write $B(t)$ for membership of the seven flats or the profile, and $D_r(t)$ for the event that this profile has rank $r$. These indicators are disjoint over $r$. With $\epsilon_T=|T|\bmod2$, the ordinary real-valued formula for XOR is
$$
X_T=\begin{cases}
 B-\sum_{r\in T}D_r,&\epsilon_T=1,\\
 \sum_{r\in T}D_r,&\epsilon_T=0.
\end{cases}
$$
The [interruption lemma](../persistence/README.md#the-consequence-of-forgetting-the-phase) makes $X_{T+a}$ a rotation of $X_T$ for each $a\in H$. The singleton test equalizes counts of the removed words by initial rank translation. For visitation use **the pair test**. It is nonzero only at that profile and has positive mean by the permutation count. The stationary case was excluded by the singleton test. Thus the eight pulses are nonempty.

Fix any Fourier frequency of this finite return. Write $b,z_r$ for the coefficients of $B,D_r$. A rotation multiplies a coefficient by a root of unity. Hence the powers
$$
|b-z_i|^2,\quad |z_i+z_j|^2,\quad |b-z_i-z_j-z_k|^2
$$
are invariant under common translation of all distinct indices in a test.

### Recovering the real Gram matrix

Sum the three singleton and three pair powers on a triple, subtract the triple power and $2|b|^2$. The result is $2\sum |z_i|^2$ over that triple. So for each fixed translation the changes of the diagonal terms sum to zero on every triple. Swapping one index makes the changes equal and therefore zero. The pair powers now give invariance of $\operatorname{Re}(z_i\overline{z_j})$. [Lean identity](Split.lean).

## The arithmetic of three simultaneous exclusions

The eight complex coefficients $z_r$ are vectors in a real plane. Invariance of their Gram matrix makes translation an orthogonal action on their span. Indeed every vanishing linear combination still has squared norm zero after translation. Commuting orthogonal involutions are symmetric and simultaneously diagonalizable. There are at most four distinct vectors, obtained by signs on at most two coordinates. Each occurs equally often by transitivity.

If $b\ne0$, fixed distances from 0 and $b$ allow at most two vectors. If $b=0$ and there are more than two, both sign coordinates vary independently. The four vectors consist of two antipodal pairs, each vector occurring twice.

### A root-of-unity lemma

If $z,w$ are roots of unity and
$$
w(2+z)=1+2z ,
$$
then $z^2=1$ or $z^3=1$. Put $x=z-w$. This is an algebraic integer and $2x=wz-1$. Thus $4x(x+1)=(wz)^2-1$. Every conjugate of $x(x+1)$ has modulus at most $1/2$. A nonzero algebraic integer has a conjugate of modulus at least one, by its nonzero integer norm. Therefore $x=0$ or $-1$. Substitution gives $z^2=1$ or $z^2+z+1=0$. [Lean proof](Bound.lean).

In the four-vector case, normalize one value to 1 by division, and choose a nonreal ratio $z$ to a different value. It is a root of unity by singleton rotation with $b=0$. Take two labels of the first value and one of the second. Translating to exchange the two values gives the lemma's equation by triple rotation. The same argument applies to $-z$. Both cannot be nonreal cube roots of unity. This excludes the four-vector case.

## Eight distinct rotations cannot fit in six slots

At a frequency with two coefficient values $p,q$, there are four labels of each type. A translation either exchanges the two types or preserves both. For an exchanging translation, mixed and homogeneous triples give rotation factors $u,v$ satisfying
$$
u(b-2p-q)=b-p-2q,\qquad v(b-3p)=b-3q .
$$
Neither source can vanish, since its mate would vanish too and force $p=q$. Write $c=2b-3(p+q)$ and $x=p-q$. The two equations become
$$
u(c-x)=c+x,\qquad v(c-3x)=c+3x .
$$
Eliminating $c,x$ gives $(-v)(2-u)=1-2u$, or equivalently $u(2+v)=1+2v$. The lemma applied in both forms gives $u^6=v^6=1$. [Lean reduction](Split.lean). In the one-value case translations leave the coefficient unchanged.

### Return to the time domain

Fix any triple $T$. For each $a\in H$ choose a shift $s_a$ carrying $X_T$ to $X_{T+a}$. At every frequency with nonzero coefficient the multiplier of that shift has sixth power one. The other coefficients remain zero. By finite Fourier inversion the shift $6s_a$ fixes $X_T$. Modulo its primitive period there are at most six such shifts. [Lean capacity bound](Split.lean).

But the eight translates of $T$ are distinct. The eight corresponding words are distinct as pointed strings because their removed pulses are disjoint by label and every label occurs. Eight cannot fit into six. This proves the impossibility for arbitrary finite memory and period. No Fourier experiment or uniform prior on starts was introduced. The transform only reorganizes entries of one actual return.

## Removing all the triple tests

The [stronger theorem](pairs/README.md) needs just the original question and its seven XORs with the other exclusions in the subgroup. Only the first of these eight tests is one of the 293. The pair requirement can even be weakened to invariance of all cyclic two-point counts at each lag, because those counts determine the squared Fourier magnitudes by direct expansion. This leaves the singleton cyclic requirement in force.

The idea is to recover the off-diagonal entries of a different Gram matrix, classify what can be missing on its diagonal, then use the cyclic clock to make the remaining exceptional cases impossible. The [plane lemma](pairs/README.md#the-plane-at-one-frequency) and [clock argument](pairs/README.md#rotations-on-the-clock) give the proof. See [Pair.lean](Pair.lean) for formal checks of the scalar and counting steps.

### What is forced to fail?

If the chosen original report passes, all of its rank translates pass separately. Then **at least one pair** of individually passing questions has an XOR whose cyclic answer fails. For some pair let $Z$ denote its XOR. Even the fraction
$$
\frac{1}{J}\sum_{t=0}^{J-1} Z(P^tx)\,Z(P^{t+\ell}x)
$$
must vary under some interruption at some lag $\ell$, where $J$ is a common return length. Otherwise the idle and transitivity lemma would equalize these counts, giving the forbidden squared magnitudes.

This applies separately to every choice of the starting question and of the three-dimensional direction space. It is a sufficient eight-test contradiction. No minimum number of inconsistent tests is asserted.

## How many distinct XOR tests must fail?

Suppose the 293 original tests pass. Fix a profile and one passing flat mask for it. For each nonzero direction $h$ the XOR of the two singleton questions with excluded ranks $0,h$ is exactly
$$
Z_h(i,u)=[i=v,\ u\in\{0,h\}].
$$
The seven flats cancel. Let $E$ be the set of directions for which at least one cyclic two-point count of $Z_h$ changes under some manual interruption. This already refutes cyclic self-update, because the count is determined by the unphased word and is constant along ticks.

By the eight-test theorem, $E$ meets every three-dimensional binary subspace. Put $T=E\cup\{0\}$. If $4|T|<512$, choose
$$
a\notin T,\qquad b\notin T\cup(T+a),\qquad
c\notin T\cup(T+a)\cup(T+b)\cup(T+a+b).
$$
Each choice is possible by size. No nonempty subset sum lies in $T$. Since $0\in T$, the three vectors are independent. Their span avoids $E$, a contradiction. Thus **at least 127 directions fail at each profile**. [Lean count](Directions.lean).

The eight profiles have disjoint supports. Consequently at least $8\cdot127=1016$ different binary questions with the zero exclusion fixed must fail. We do not multiply by 293 because each flat mask at the same profile gives the same XOR. Allowing arbitrary excluded pairs gives 256 unordered translates per direction, hence at least **260,096 distinct failing binary questions**. These are counts of questions. The lag, actor and witnessing starts can vary.

### An exact comparison on the passing controller

On the 512-layer clock the two marked layers for initial translation $x$ have indices $x,x\oplus h$. The cyclic gap determines the report, since the same 36 ticks are marked in both layers. Conversely the two-point counts at whole-layer lags recover the gap. It is fixed for all $x$ exactly when the low eight bits of $h$ contain at most one set bit.

Indeed the signed gap modulo 512 is a sum of the set powers of two with independently chosen signs. The sign of 256 is immaterial. With two or more low bits set, negating just the smallest power $2^j$ changes $h$ to $h-2^{j+1}$, which is neither $h$ nor $-h$ modulo 512. Thus exactly **17 directions pass and 494 fail** per profile on this controller. [Enumeration](closure.log). The universal bound of 127 is not claimed sharp for cyclic clocks.

## The boundary is sharp in binary dimension

In the original passing 512-layer construction use the four excluded ranks $0,128,256,384$. Every subset works, including all their XORs. An initial rank translation moves these four labels to a coset. On the ordered four positions it acts by two-bit XOR. Singletons and triples move by rotations as sets. A pair remains adjacent or remains opposite, so it too moves by a rotation. The remaining low bits shift the coset as a whole. Rotating by whole layers keeps the visible template fixed. [Exhaustive check](closure.log).

This gives a sharp boundary of **two versus three independent rank directions** for this universal XOR requirement. The positive case is existential. The negative case holds for every three-dimensional subgroup and every blind controller satisfying the stated assumptions.

### A concrete failure of the primitive operation

On the same counter use the eight multiples of 64, in units of 64. Two individual questions exclude 0 and 3. Each updates perfectly. Their pointwise XOR marks two pulses. Translating the starting rank by one unit sends the pair $\{0,3\}$ to $\{1,2\}$. The shorter separation changes from three units to one. No rotation can accomplish that change.

The [native table](Gaps.obl) restricts to offsets 0 through 3 and two current names at the same slot. A single actor toggles the offset at one name and is idle at the other. The cyclic separation was the same and now differs. The missing bit is whether that turn acts. [Judgments and controls](native.log).

For a fixed phase-aware record the usual preservation of a derived XOR is intact. The failure arises from identifying two separate strings up to **independent** rotations before trying to recover the XOR string. Rotating two inputs together commutes with XOR. Independent rotations need not.

## Decision and proof status

**Forced.** A required view has a unique coarsest predictor up to relabeling. A single instantaneous exceptional-word question forces the whole physical state on a memory fibre. Specifying the 293 mean updates forces the raw weights. The stronger cyclic updates suffice as well.

**Supplied.** The original passive history does not supply reversible exchanges of finished histories, the erased storage, the controller, the clock, or the demand that a cyclic answer be its own predictor. Even granting the first four does not imply the last. The [D6 amendment](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md#L27) separates the execution law from static comparison. The [framework](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L539-L589) distinguishes demanding that a reading last from deriving results after the demand. [Current pins](heads.txt).

**Minimum repair.** Compute the response rows behind each retained value. The exact supplement is the largest number of such rows in one fibre. On the three-point native example it is two. On the 572-actor ring it is 75,264 for each cyclic question. Making that repair leaves the original collision true.

**Remaining implication.** To make these tests obligatory in an application one must establish that the relevant individual cyclic answers themselves must be usable after an unscheduled turn, with no supplement. That requirement fails in the permitted controllers above. Extending it automatically to all permitted substitutions and XORs is inconsistent even for the eight specified tests.

[Verification ledger](Replay.md) separates the written proofs from Lean lemmas, exact controller replays and the compressed finite checks. Both native files pass their judgments and isolated reversals. Raw certification still stops on the archived setup's absent StandardComplexity import. Lean checked copies with only that unused import removed. No new language rule or physical interpretation has been adopted.
