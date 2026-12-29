# Which records survive an untimed turn?

[Reading copy](Persistence.pdf) · [Prior result](../execution/README.md) · [Original study](../Report.pdf) · [Verification guide](Replay.md)

**A reusable cyclic answer can force the 512-to-one ratio without minimizing memory, requiring a target visit, prescribing a delay or assuming a sign distribution.** The binary question is the same one used in the [terminal test](../sweep/README.md). Did any early sign come out negative?

At every tick, apply a fixed permitted word to a copy, then ask the question. Keep only the repeating answer string, forgetting where it started. Now interrupt the original machine once, at an unknown phase. Can the retained string determine the new repeating answer string? Test this separately for every word whose answer survives the erasure of flat memory.

### The sharp answer

In the reversible experiment below, success forces the raw weights on **each** autonomous return. With a controller blind to the hidden signs, the smallest successful implementation has **9,216 memory values**. The proof needs only one answer, two consecutive answers and a third answer at a variable delay. No common phase between different tests is available.

If one keeps the visible cycle and lets each profile count only its own visits, the minimum falls to **256**. Requiring every parity of the hidden signs to pass separately forces a hierarchy of nine timing scales. Asking two independent parities to pass together on one clock is impossible.

These requirements are decidable preservation questions. Which questions must pass is consequential. Even **all** translated readings of the historical comparison can pass, the pivotality identity and crossing can both hold, and the weights can still differ by a factor of two.

## What can move and what a clock sees

In the [three-block instance](../intrinsic/packet/README.md), a visible record $i$ is one of 269 aligned and 17 mixed indexed covers, or one of eight early profiles. For minus bits $b$ on the nine $z$ glides and $a$ on the three $c$ glides, the latter record is
$$
v_j=b_j\oplus b_{j+3}\oplus b_{j+6},\quad 0\le j<3.
$$
Together with $u=(b_0,\ldots,b_5,a_0,a_1,a_2)$ this recovers every sign. Write $I$ for the 294 names, $C$ for the eight profiles and $A=\mathbb F_2^9$. Reversible exchanges of whole fibres require [extra storage](../weight/README.md#the-missing-nine-bits) on flats. On $S=I\times A$ the raw read $D$ erases $u$ on flats and retains it on curves. There are 4,382 raw words.

### Interruption

Grant a transitive menu on $S$ of individual [F18 actors](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). Each exchanges a flat and a curve, adding a fixed XOR displacement to $u$, and fixes all other states. The [normal form and 312-dimensional implementation](../sweep/rank/README.md#normal-form-when-all-completions-communicate) justify this choice. Use the actual sign coordinates for the parity results.

Let the autonomous tick $P$ be a permutation. It chooses one actor and updates a finite memory $k$. Manual turns pause this update and leave $k$ fixed. Closure under them forces all of $S$ at each occurring $k$. Join memories whenever some tick goes between them. First consider a connected component containing at least one visible move. Count every pre-command tick, including silence, on a full return.

A **rank-blind** controller uses only $(i,k)$. Write $K$ for its number of memory values. The weight argument with all terminal words allows even rank feedback. Exact memory bounds below concern blind controllers. Neither an exchange of completed histories nor the permission to inspect signs follows from the [passive packet](../intrinsic/README.md).

## The consequence of forgetting the phase

A record $Q$ is unchanged by an autonomous tick. For every allowed manual turn $M$ ask the ordinary [F15 question](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md)
$$
Q(x)=Q(y)\quad\Longrightarrow\quad Q(Mx)=Q(My).
$$
A periodic answer string is represented by the least rotation of its primitive period. This forgets the starting phase and the number of repetitions. All equalities here are finite.

**Lemma.** In a moving component, such a record passes if and only if it is constant throughout the component.

**Proof.** Take a class of $Q$ containing two distinct visible names. One exists because a move occurs and $Q$ survives ticking. Any actor idle at one point of the class preserves the class pointwise in report value, by F15. If only two names are present, a connected visible graph on more than two names has an edge out of that pair. Its actor is idle at the other name. Applying it adds a third name to the class. Now every actor is idle somewhere in the class. [Lean proof](Moving.lean).

Transitivity fills every physical fibre over every memory touched by the class. Since $P$ is invertible and $Q$ is constant along it, the class spreads across memory edges in both directions. Conversely neither kind of step leaves the component. This also handles stationary runs inside a moving component. If a whole component has no visible move, the report of the unchanged visible name can update under swaps, yet no run visits all names.

### Counting with no prior on starts

Let $J$ be a common return length. If $Q$ determines the mean of a nonnegative integer read $b(s)$ on a run, then every start $z$ in that component satisfies
$$
|S|\sum_{t<J} b((P^tz)_S)=J\sum_{s\in S}b(s).
$$
Sum the equal left-hand run totals over all starts. For each $t$ the prefix permutes the component, so each physical state appears once per memory. Cancel the number of memories. [Lean proof](Restore.lean). This counts the same finite array two ways. Each individual run has the resulting mean.

## One historical question, many permitted words

Let $e$ be the unique all-positive early word. The OR of the minus bits is $q=[i\in C]-[s=e]$. It is zero on the empty word. A terminal word $W$ alters the **copy** only. By the [erasure test](../sweep/README.md#one-recoverable-question-forces-the-ratio), $D$ covers $q\circ W$ exactly when $W^{-1}e$ is on a curve. The resulting question has the form
$$
q_{B,v,w}=[i\in B]-[i=v,\ u=w],
\qquad |B|=8,\quad v\in B\cap C.
$$
Every such question occurs. First send $(v,w)$ to $e$. Correct the visible permutation on the other names using endpoint exchanges along paths that restore the intermediate fibres. This fixes the entire fibre of $e$. No tag is added to $q$.

**Theorem.** Ask that each recoverable question's cyclic binary answer pass the interruption test separately. Every full return gives mass $1/150528$ to each signed word and $512/150528$ to each flat.

**No progress assumption is needed.** In a wholly stationary component every physical state stays fixed, so the report for even one question is just its binary value. Both values occur on three or more names. Every actor is idle somewhere in each class, so F15 makes the bit invariant under all turns, contradicting transitivity. Thus every component must move.

**Proof.** Each question has $8\cdot512-1=4095$ positive states on $S$. By the lemma its mean on each run is $4095/150528$. With $B=C$, varying the excluded word makes every signed mass equal to some $b$. Replace one nonexceptional curve in $B$ by any flat. Subtracting the two means makes that flat's mass $512b$. Normalization finishes the proof.

### How little of this family suffices?

Use just $B=\{v\}\cup F$ for seven-element flat sets $F$. Swapping a single flat gives all flats a common mass $a$. Varying $w$ gives a common mass $b_v$ within $v$. Then $7a+511b_v=4095/150528$ for all $v$. Together with $286a+4096b=1$ these equations have the same unique solution. In the blind model **one excluded rank per profile** suffices. Translating the initial rank by any $r$ translates the whole trajectory by $r$, so the single test covers every excluded rank in the count and timing arguments.

## A smaller certificate using only permitted words

In the blind model **293 binary questions suffice to force the weights**. For the memory lower bound there is a larger finite reduction. The distinction matters because the first proof uses only means.

### Forcing the means

Choose a reference set of seven flats. For each profile take one exclusion with those seven flats. Choose a spanning tree of the complete bipartite graph between the seven chosen and the 279 remaining flats. At a fixed profile add one question per tree edge, swapping its two flat endpoints in the reference set. Keep the same excluded rank there. The counts give equality on all 285 edges and thus equality of flat masses. The eight initial questions give all the signed equations by translation. Every mask is realizable by a terminal word as above. [Explicit compilation](witness.py) on the optimal menu needs 7 to 18 individual turns per question. The [reduced matrix](witness.log) has rank 294 with normalization.

This is minimal for the resulting linear test on unrestricted positive raw laws when all starting translations are included. The differences between rank translates of each question see only within-profile contrasts. On laws already constant within each profile, 294 name masses remain. After normalization, fewer than 293 prescribed means leave a nonzero direction of perturbation through the positive target. This dimension bound makes no claim of minimality for cyclic reports or for realizable controllers.

### Certifying the timing argument

At each of the eight profiles it suffices to test seven-flat sets differing from the reference set in at most **two** replacements. Indeed the differences between two exclusions in the one-, two- and three-point sums are polynomials of degree at most two in the flat membership indicators. In the cubic, the degree-three term cancels because it is independent of the excluded rank.

Take a seven-set differing by at least three replacements. Pair three of its new elements with three missing reference elements. On the cube of undoing these swaps the third mixed difference is zero, since membership is affine in the swap bits. The other seven vertices have fewer replacements. Induction propagates the equalities to every seven-set. The argument propagates just the needed counts. It does not assume that rotational equivalence itself interpolates.

## Why individual cyclic answers cost memory

Assume rank blindness. The projected tick on $(i,k)$ is a permutation, since two projected preimages would send whole rank fibres onto the same fibre. One projected lap adds a constant XOR, so the full return takes one or two laps. [Prior proof](../execution/README.md#translation-and-the-two-lap-bound).

Let $n$ denote the number of visits to **one signed word** on this return. The weight theorem gives $512n$ ticks per name and $294\cdot512n$ ticks in total. Hence $512n\le 2K$. We prove $n\ge36$. Suppose $n\le35$.

### Consecutive answers determine edge counts

Fix a profile $v$. For a seven-flat set $F$ write the cyclic answer on this run as
$$
R_w(t)=[i_t=v,\ u_t\ne w]+\sum_{f\in F}[i_t=f].
$$
For fixed $F$ the 512 strings are rotations of each other. Indeed translating the starting rank changes the excluded word, and the interruption lemma makes the original report identical on the translated start.

Let $c_f(w)$ count adjacent pairs consisting of flat $f$ and signed word $(v,w)$ in either order. In the difference between the consecutive-one counts $\sum_t R_w(t)R_w(t+1)$ for two exclusions $w,w'$, all purely flat terms cancel. The result is
$$
0=\text{constant independent of }F+
\sum_{f\in F}\big(c_f(w')-c_f(w)\big).
$$
Swapping a flat shows that the signed coefficients are all equal. Their sum has absolute value at most $2n$, since each word has just $n$ visits. As $2n<286$, all coefficients vanish.

Thus $c_f(w)=c_{fv}$ is independent of $w$. The number of flats adjacent to $v$ is at most $\sum_f c_{fv}\le 2n$. In particular at least $286-2n\ge216$ flats never touch this $v$. Call these the remote flats for $v$.

## A third answer locates the edge in time

For each flat put $d_f=\sum_v c_{fv}$. Its $512d_f$ contacts delimit $256d_f$ maximal flat blocks, since a flat can move only to a curve. Every flat occurs. If $d_f\ge2$ everywhere, at least $286\cdot512$ blocks need preceding curve ticks, of which there are only $8\cdot512n$. This contradicts $n\le35$.

It remains to exclude $d_f=1$. Such a flat touches only one profile $v$, with **one** contact for each rank $w$. Let $t_w$ be the first tick of that adjacent pair, whichever direction it goes.

### Extract an oriented test from binary strings

Choose distinct remote flats $b,g,h$ and five filler flats disjoint from $f,b,g,h$. Complete the seven by choosing $f$ or $b$, and $g$ or $h$. For each choice and each lag $l$, the statistic
$$
T_w(F,l)=\sum_t R_w(t) R_w(t+1) R_w(t+l)
$$
is independent of $w$. Take the mixed difference of its four values, with signs $+,-,-,+$ in order $fg,bg,fh,bh$. Subtract the result for a different excluded rank. Write $Z=[i=g]-[i=h]$. What remains is precisely
$$
0=Z(t_{w'}+l)-Z(t_w+l).
$$

To see this, each surviving product must use all three changes, one per factor. The first two factors cannot both be the flat contrasts, since distinct flats are never consecutive. Neither $g$ nor $h$ can touch $v$, so their contrast must occur at the delayed tick. In the other two factors the $b$ term also vanishes. The remaining two orders count exactly the one contact of $f$ with the excluded word, anchored at its **earlier** tick. [Lean expansion and summation](Contact.lean) · [Exact controls](contact.log). The argument compares numbers of patterns within each binary answer. It never aligns the phases of two questions.

## The sharp bound and its attainment

For all $g,h$ remote the previous equality holds at every lag. The vector of differences distinguishes the remote names and takes a separate zero value elsewhere. Hence its entire future is identical from every contact start $t_w$.

Take a block of $L$ copies of $f$. The entry pair starts one tick before its first copy. The exit pair starts at its last copy. They cannot have the same rank, since each rank touches $f$ only once. Their start times differ by $L$. So the remote-name sequence has period $L$, forcing $L\ge216$. But $f$ has 256 blocks with total length $512n$ and average $2n\le70$. This rules out the last case. Therefore
$$
n\ge\left\lceil286/8\right\rceil=36,\qquad K\ge256n\ge9216 .
$$
Only the one-point, consecutive and delayed triple counts were used. Even retaining just these cyclic averages and demanding separate F15 updates of those records yields the same lower bound.

### A construction attaining equality

Use a visible cycle with 288 segments $j=0,\ldots,287$. Visit curve $j\bmod8$ once and then flat $j\bmod286$. Each name gets 36 ticks. Flats 0 and 1 split their ticks as 35 and 1 across their two blocks. All others dwell for 36. On a hold, choose a turn idle there.

Repeat this cycle 256 times in the projection. Use zero displacement except on the last step back to the first curve of the next cycle, when cycle $p$ adds $p\oplus(p+1)$ for $0\le p<256$ without reducing $p+1$. The second lap adds the same displacements. The 512 cycles consequently carry ranks $0,\ldots,511$ up to one global XOR. Name the successive slots of each visible record in the projected list by its own occurrence index. This defines the controller at every $(i,k)$ exactly once. The next slot and actor are table lookups. The 584 actors actually used already connect all states. The zero-shift edges connect the names, and the last shifts $1,3,7,\ldots,511$ span the ranks by consecutive XORs. [Construction](circulation.py).

## Why the controller passes and what can fool it

Each raw-permitted terminal question is a fixed eight-name mask with a single signed word removed. In the construction the removal changes one of the 512 cycles in precisely the same positions, whichever initial rank was supplied. Varying that rank just moves the exceptional cycle. Starting partway through a cycle rotates the whole string. Thus every answer passes and the minimum is attained.

There are 5,419,008 ticks per return. The 9,216 controller values require 14 fixed binary digits. The erased flat storage is separate. The earlier **256-value** controller already has exact weights, yet for one seven-flat test two different exclusions give 3,583 and 3,584 consecutive-one pairs. [Exact witness](contact.py). Correct frequencies alone cannot make a cyclic record reusable.

### Omitting even one exceptional profile

Keep the 36-visit visible cycle and use 1,536 cycles indexed by $t$. At every curve let the upper eight bits of $u$ be $t\bmod256$. At seven curves set the low bit to $\lfloor t/256\rfloor\bmod2$. At the remaining curve set it to $[\lfloor t/256\rfloor\bmod3=2]$. Preserve rank on entry to a flat and add the prescribed difference on its exit. The last exit wraps to the first curve. This again gives a permutation by occurrence indexing, with every start a rotation and translation of the list.

For an exclusion in any of the seven profiles, the exceptional cycles form one residue modulo 512. Every such test passes for every allowed mask. In the last profile the signed counts are **72 or 144**, compared with 108 elsewhere. All words occur. Choosing the omitted profile different from that of $e$ keeps the original unmodified question among the successes.

Even the comparison $Y$ after any fixed terminal word passes separately. Its dependence on the starting translation is only through $h=a_0\oplus a_1\oplus a_2$. Advancing 128 cycles flips $h$ at every position, including the pads, without changing the visible word. [Check](circulation.log). The construction works for any choice of the omitted profile. For a general blind implementation the exit shifts are fixed by the slot, never read from the physical rank.

## The same crossing with a hidden failure

The response $Y$ is zero on aligned flats, one on mixed flats and $\operatorname{parity}(v)\oplus h$ at a curve. On the stated wiring a single $c$-flip changes $Y$ exactly where early signs are present, acting trivially on flats. This gives pointwise pivotality on the same ticks. A response that ignores $c$ destroys that identity. The [packet proof and controls](../intrinsic/packet/README.md#the-weight-test) explain the distinction.

On both the successful controller and the failed one, every name has the same frequency and $h$ is fair within each profile. For $X=(-1)^Y$ the visible conditional means are $+1,-1,0$. Hence
$$
d=|\mathbb EX|=6/7,\quad U=\mathbb E\operatorname{Var}(X\mid i)=4/147,\quad
r^2=d^2+U=16/21,\quad 16U/3=r^4/4 .
$$
The whole visible compression defect for $X$ is the same. Conditional entropy is $8/294$ bits. Yet at the omitted profile the joint sign entropy falls from nine bits to $8+h_2(1/3)$. These are empirical quantities on individual returns.

### A geometric alternative when only one law is available

For a non-point-mass raw law, [4,382 specified translations](metric/README.md) of the one question have equal **global** compression defect iff the ratio holds. Project each signed answer to constants, so its defect is $4p(1-p)$ for yes mass $p$. The chosen supports contain disjoint witnesses that rule out the spurious complementary masses. Fewer equality tests of this type cannot suffice by linear dimension.

Changing the projector changes the result. The 294-name conditional defect of those questions tests the signed weights but misses flat imbalances. Once the signs have equal weights, 287 carefully chosen pair erasures suffice and are minimal in the stated comparison of normalized losses. Their reciprocal mass equations alternate on a graph. Each component needs an odd cycle. [Proof and counterexamples](metric/README.md#a-different-projection-changes-what-is-determined).

## If each profile has its own clock

Instead keep the unphased visible cycle on ticks and, separately for each $v$, the cyclic sequence of $[u=0]$ read **only at visits to that profile**. Forget all intervening waits and the starting visit. Demand that each report separately pass the interruption test.

A stationary component fails even the mark test, since the empty visit report is idle somewhere for every actor but a turn can enter the profile. The visible record gives equal name frequencies by the counting lemma. At any fixed projected start, changing the initial rank by $w$ turns the mark into $[u=w]$. The translated run has the same unphased mark sequence by the lemma. All ranks at $v$ have equal counts. This proves the ratio without any memory restriction. The two-lap bound gives $K\ge256$. The [earlier 572-actor ring](../execution/ring.py) attains equality. Each profile sees exactly one mark per full return, and the visible projection has a single cycle.

### Putting a mark on the visible clock

Ask instead for one unphased joint word $(i,[i\in C,\ u=0])$ on ticks. The same reasoning gives uniform weights. The minimum rises to 9,216. Here there is a shorter proof because the joint record retains relative timing.

Let $B$ be the primitive period of the visible word and $T$ the full return. Each visible period contains $m=B/294$ copies of every name. It needs at least 286 flat blocks, each preceded by a curve. Thus $8m\ge286$.

The 512 initial translations produce 512 distinct pointed joint strings by disjointness and positive occurrence of their marks. They are rotations of one string with the same pointed visible projection. Only $T/B$ rotations can preserve that projection. Therefore $T\ge512B$, while $T\le2\cdot294K$. This gives $K\ge256m$. The 36-visit construction passes because all marks move together. [Lean capacity lemma](Scale.lean).

The earlier binary-only theorem is stronger in one respect. Its lower bound survived removal of the visible clock from the reported answer, even with a different choice of starting phase for every question.

## When every parity can resume separately

Retain the visible cycle. Replace the visit mark by each separate nonzero linear bit $\chi(u)$ on the visit clock of a fixed profile. Ask that each unphased bit word pass. Under rank blindness, translation by any $b$ with $\chi(b)=1$ complements it. Hence the word is a rotation of its complement. In particular the bit is fair. All nonzero parities fair implies every rank has mass $1/512$, by expanding a singleton indicator as a product of nine binary indicators.

**Joint phase obstruction.** Two independent parities cannot pass as one unphased pair. Starting-rank translations can produce either individual flip while fixing the other parity. Rotation shifts acting by a constant pair of flips form a subgroup of the cyclic shift group, and the shifts map homomorphically onto the required flips. A cyclic group cannot map onto $\mathbb F_2^2$. Equivalently, of the two flip shifts an odd multiple of one is a multiple of the other, forcing the corresponding bit both to flip and to stay fixed. [Lean contradiction](Scale.lean).

### Nine different timing scales

Fix a return with $N=2^a m$ visits, $m$ odd. For each nonzero $\chi$ let $p_\chi$ be its least period and $l_\chi$ the exponent of two dividing $p_\chi$. A complementing shift is an involution modulo $p_\chi$, so it must be $p_\chi/2$. Thus $l_\chi\ge1$. The shift
$$
s_l=m2^{l-1}
$$
complements every character of level $l$ and fixes all lower ones. Indeed $p_\chi$ divides $N$, so its odd factor divides $m$ with odd quotient.

Two unequal levels give an XOR of the higher level. The product of the two signs has period dividing the least common multiple of their periods, and the higher shift complements it. Two equal levels give an XOR of strictly lower level or zero, since the same shift fixes it.

## The entropy carried by the visit phase

Include zero as the only character at level zero. The characters through each level form a subspace. At each occupied positive level its dimension increases by exactly one, since the sum of any two new characters lies below that level. A nine-dimensional space therefore has **nine occupied levels** with multiplicities $1,2,4,\ldots,256$. On a given cyclic rank sequence the condition is equivalent to having a basis of complementable bits with distinct levels. The highest selected basis bit supplies the complement shift for every nonzero combination. This equivalence concerns complementability along a run. F15 across different projected runs can require more.

### Revealing a phase one doubling at a time

At a fixed profile reveal the visit index modulo $m2^b$, $0\le b\le a$, with an origin fixed for the run. Write $j(b)$ for the number of occupied levels through $b$. Exactly those $j(b)$ basis bits are determined. Every other nonzero combination involving higher bits is balanced in each phase class, since its complementing shift stays inside the class. Thus the residual rank is uniform on an affine space, and
$$
H(u\mid t\bmod m2^b,\ v)=9-j(b)\ \text{bits}.
$$
[Lean counting lemma](Scale.lean) counts the suffix by successive flips that preserve earlier bits. In particular $h$ is completely hidden until its own level and then known. If the phase disclosures resolve $h$ on $8-c$ profiles, the new record has $U=H(Y\mid\text{record})=c/294$, with unchanged global depth. This moves the point toward the cone and leaves the original crossing as soon as one profile resolves.

At $K=256$ there are 512 visits, so the levels are exactly 1 through 9. The earlier ring enumerates binary ranks in order. Its $h$ has level 9. Whenever a bit has level $l\ge2$, the lag $m2^{l-2}$ makes two snapshots evolve as $(x,y)\mapsto(y,1-x)$. This is a quarter turn of the snapshot labels, with no physical rotation assumed.

## How short a record can predict the next comparison?

Here is a different task using just the historical $h$. In a moving component keep the visible-cycle test. On visits to each curve require $h_{t+256}=1-h_t$. On **each run separately**, require that equal signed words determine the same next 256 readings including the present one. This is an F15 test with the run fixed.

The [period lemma](../sweep/Return.lean) shows that the 512 phases have distinct 256-windows. Indeed such a window determines the entire future by reversal, and a smaller positive period cannot have the required power of two. Equal rank therefore implies equal phase modulo 512. All phases occur and there are only 512 ranks, so the correspondence is bijective and the weights follow. No bound on controller memory enters.

**Sharp worst case.** Use a square wave of 256 zeros and 256 ones twice. Give the low eight bits of $u$ the index modulo 256 and set the high bit to realize $h$. Replace rank 1 by rank 0 at just the first index 1. The first two positions share 255 readings. Every rank is still present, with two counts now 3 and 1. Translate the entire sequence by any fixed XOR and the control still passes at 255. To implement it, take 1,024 visits per profile cycling through the eight profiles, inserting flat $j\bmod286$ after the $j$th curve tick. Distribute 1,024 ticks per flat among its blocks, changing rank only on exits to the first profile. Slot indexing again gives a blind permutation.

**Across all starts** a single rank cannot even predict the next $h$ in this task. Every projected position admits every rank. The change in $h$ at each position is independent of rank by blindness. A global decoder from the present rank would thus make this change constant across positions, contradicting reversal after an even number of visits. Two consecutive ranks suffice in the construction next.

## Two full snapshots or ten consecutive bits

For the best designed half-reversing sequence, **ten** consecutive readings of $h$ are necessary and sufficient to distinguish all 512 phases.

If nine suffice, all 512 nine-bit words occur once. Their first two coordinates differ 256 times. The differences repeat in two identical halves, giving 128 changes in a half. Reversal requires an odd number. Fewer than nine fail by cardinality.

### A finite witness on 572 actors

Start with eight zeros. Append one if it makes a previously unseen eight-bit window, otherwise append zero. Stop after 255 additions, retain the first 256 bits and toggle bit 7 counting from zero. The resulting cyclic difference word has 129 ones and 256 distinct nine-windows. Starting at zero, accumulate those changes twice by XOR. The result reverses after 256 visits and has 512 distinct ten-windows.

For the low byte start at 1, double successively 254 times, taking XOR with 285 whenever the doubled integer exceeds 255. Append zero to the list. Use the same byte list in both halves and choose the high bit to realize the specified $h$. The 256 consecutive rank differences by XOR are distinct in the first half and repeat in the second. Therefore two consecutive ranks identify the position modulo 256 even after an unknown initial translation. Together with the present rank they determine every future rank **on this profile's visit clock**.

[Exact implementation](window.py) verifies the finite list claims and all 131,072 possible pairs. Give the eight successive curve-to-curve segments disjoint groups of $5,5,4,4,4,4,4,256$ flats. Rotate through each group. Each last-segment flat implements one of the 256 differences. Balance the dwell over blocks to give each flat 256 projected ticks. The two-lap list gives every signed word once. The menu connects all ranks. The first seven segment groups use zero shifts. Each last-group choice closes a tour with its own difference, and the differences span all ranks since their partial sums enumerate the translated list. In this construction the eight-bit memory and two actors per flat achieve the [earlier lower bounds](../execution/README.md#two-actors-per-flat-are-necessary-and-sufficient).

## What cannot be removed

**Communication.** A manual graph with a disconnected rank bit permits two copies of a passing construction on eight bits, with the ninth bit conserved. Reports can be perfectly reusable in each component while a run omits half of all words. Blindness is used for the one-exclusion reduction and the sharp clock costs. Invertibility is used to count starts. If only the eventual cyclic word is reported, use the successful construction with just eight segments, one curve and one flat per segment, and 256 projected cycles. Send each unused flat to the first curve with memory reset to zero. Every terminal mask still has the same eventual cyclic report at all starts, yet 278 flats disappear. All the physical turns remain involutions.

**The name of the orbit.** A report can be *too* precise to update from itself. Every blind projected lap sees at most two ranks at any fixed address $(i,k)$. The exact orbit label cannot be constant throughout the moving component. It therefore fails the interruption test. At minimum memory in the earlier return task, the [phase classification](phase/README.md) gives sharp costs of 14,112 supplementary values per known orbit for manual words, 18,816 if ticks may be interleaved and 75,264 if actor names are also observable. The first bound includes two finite covering cases checked exhaustively.

**An alternative local requirement.** Keep the incoming actor and the accumulated displacement. At each such node serve all other actors before repeating one. On recurrent visits this gives identical counts per outgoing actor. Bijection and connectivity force identical node counts. [Local proof and controls](ports/README.md) show how a one-visit relaxation fails. Seven displacement bits suffice for some local permutations. Nine are necessary for a guarantee over all of them. Exact runs hide a sign imbalance from every product of at most ten original signs in the aggregate, including when the extra total-parity mean is known.

**Decision.** The ratio is forced for the specified reusable answers. It is false that admission compels their reuse. The countermodel with one omitted profile and the successful controller can even use the same manual menu by taking the union. Neither the measured geometry, the XOR law of a turn nor an exhaustive list of permitted continuations decides which record has to survive.

## Source boundary and proof status

[Recovery and chronology](../history/README.md) · [Coordinate atlas](../atlas/Obelisk-atlas.pdf) · [Updated source snapshot](heads.txt) · [Reproduction](Replay.md)

The December chain led from comparison to the defect, then to the question of what survives the next turn. [F15](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) decides whether an answer factors through a record. [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) tests continuations in a formulation. [D6](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D6/text.md#L27) and [D7](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md#L25-L40) distinguish which choices have been supplied. The present theorem concerns an explicitly asked preservation question. No language rule has been added.

The [source review](../execution/sources/README.md#source-boundary) extends here to [framework steps 110–116](https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L539-L589), the [language derivation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9899f5fa88fb852c27964ecec98cdf0c667535d4/obl-20261223/DERIVATION.md#L162) and [next comparison](https://github.com/WILLxORxBILLY/obelisk-everything/blob/9899f5fa88fb852c27964ecec98cdf0c667535d4/obl-20261223/checks/Next.lean), the parallel [preservation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c075a0a0bc853caf306cd3041fc1bdbfb0e4271d/new/open-exploration-20261228/preserve/README.md) and [obligation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c075a0a0bc853caf306cd3041fc1bdbfb0e4271d/new/open-exploration-20261228/obligations/README.md) studies, and [crossed reports](https://github.com/WILLxORxBILLY/obelisk-everything/blob/e76903007e893ab1c372bd8063191adc24041e7f/new/report-parity/crossed/README.md). A fixed action or a charged construction still needs a specification of what is to be read after an interruption. None of those results is used as a theorem about our clock.

### Evidence

The proofs above combine mathematical arguments with Lean lemmas and finite constructions. [Lean](lean.log) checks the two-name escape, conservation argument, timing and contact lemmas. The reduction to seven-flat masks, whole lower-bound argument and equality construction are written proofs. [Contact checks](contact.log) test the cancellation and the earlier ring. [Circulation](circulation.log) counts by repeated segments. The [full replay](witness.log) also executes the optimal selector tick by tick. [Window checks](window.log) certify the stated finite list properties.

[Exposure.obl](Exposure.obl) tests the four-visit distinction and its translation. All 13 judgments pass and all isolated reversals fail. The archived evaluator setup lacks the unused StandardComplexity import required by raw certification. Lean checked a copy of the generated proof with just that import removed. [Log](native.log). No raw certification or physical realization is claimed.
