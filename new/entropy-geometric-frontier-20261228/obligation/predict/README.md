# The 293 tests at the exact eight-bit optimum

[Construction and audit](check.py) · [Counts](check.log) · [Three-state test](Triangle.obl) · [Native replay](native.log)

**At least 282 tests must fail.** On the specific [572-actor controller](../../execution/ring.py), all 293 fail. Each individual cyclic answer there identifies the whole autonomous orbit, yet predicting that answer after arbitrary interruptions requires exactly **75,264 supplementary values** per known answer. A minimal predictive machine therefore has $256\cdot75264=19,267,584$ states. The weights already have their required ratio.

The bound 282 is sharp for the [previous list](../../persistence/witness.py). It concerns the full unphased binary reports. The mean-only versions all pass in this experiment.

## What one deleted tick discloses

Assume a blind reversible controller with 256 memory values, product domain, connected manual action, and all raw words present on every orbit. The [two-lap argument](../../execution/README.md#translation-and-the-two-lap-bound) gives one projected cycle of length $L=294\cdot256=75264$, with a nonzero XOR on completing one lap. Each signed word appears once over the full return of $2L$ ticks. There are 256 autonomous orbits, each containing two ranks at each projected address.

Take a name mask of seven flats and a profile $v$. Let $E$ be its binary indicator around the projected cycle, with least positive period $p$. The terminal question removes one signed word at $v$. Its pointed string on each orbit is two copies of $E$ with **one** bit removed, meaning changed from one to zero. OR with the string shifted by $L$ reconstructs the original mask. Therefore two such strings agree up to rotation exactly when their removed positions agree modulo $p$. Necessity follows by reconstructing the mask, which forces any matching rotation to preserve $E$. Sufficiency follows by aligning the removed positions. This also works when only the primitive cyclic word was stored, since the return length is fixed.

Across all orbits the removed positions modulo $L$ are precisely the 256 distinct projected positions of $v$, one per orbit. Indeed each of those positions admits the exceptional rank, and each orbit removes it exactly once. The number of cyclic answers equals the number of residues these positions occupy modulo $p$. By the [idle-point argument](../../persistence/phase/README.md#the-idle-point-obstruction), the cyclic answer predicts its own value after any manual turn iff this number is one.

On the 572-actor ring the exact period test gives $p=L$ on **every** one of the 293 supports. Thus the cyclic answer of even a single question is in bijection with the orbit. The [manual continuation classification](../../persistence/phase/README.md#the-exact-manual-continuation-classes) gives the claimed supplement. In brief, at a fixed orbit distinct current names are distinguished by a word translating just one of them and a third name. For the same current name, the vector of rank differences to all destinations in the current memory slot, modulo the lap XOR, determines and is determined by all manual answers. Its contrast between profile zero and the last flat takes all 256 values because the profile sees successive ranks and that flat occurs in only one contiguous block. All $294\cdot256$ projected addresses therefore remain distinct. The orbit and current address suffice also for interleaving ticks and turns, since the two remaining ranks differ by the lap XOR forever. All these states are reachable by ticking and applying manual words.

## Universal bound for tree certificates

Use eight base questions with the same seven flats $Z$, one for each profile. Use the other 285 questions at a fixed profile $v_*$ by replacing a member of $Z$ by an outside flat along each edge of a spanning tree between the two sets. Ranks of the exceptions do not affect the argument.

If a question passes, $L/p\ge256$ because the 256 positions coincide modulo $p$. Also $L/p$ divides the number $8\cdot256$ of positive ticks of $E$. Hence $L/p$ divides $\gcd(75264,2048)=512$ and is at least 256, forcing $p=147$ or $294$. **The projected membership bits of all passing masks repeat every 294 ticks.**

Suppose twelve questions pass. Keep any twelve, consisting of $b$ bases and $t=12-b$ swaps. Label names by their vectors of membership in these twelve supports. Every nonzero label occurring only on flats requires at least 256 maximal flat blocks in the projected cycle. Indeed its occurrence pattern repeats every 294 ticks, and each run of this label lies on just one flat because distinct flats cannot be adjacent. There are at most 2,048 blocks altogether, one per preceding curve tick at most.

The twelve row vectors of the supports are linearly independent. Coefficients of base profiles other than $v_*$ must vanish by their profile columns. In a vanishing combination the coefficients sum to zero by row size. Subtracting the fixed base row for $v_*$ from all remaining rows leaves oriented edge differences of a forest, independent by deleting leaves. So there are at least twelve distinct nonzero column labels. If $b\le1$ there are at most two nonzero curve labels, leaving at least ten pure flat labels, impossible.

For $b\ge2$ let $c$ count distinct omitted flats and $d$ distinct added flats among the $t$ swaps. Then $c+d\ge t+1$ by the forest property. The nonzero flat labels comprise
$$
r=c+d+[c<7]
$$
classes. The omitted members have distinct nonempty sets of omissions, members never omitted give the last class, and the added flats have disjoint nonempty inclusion sets and no base bits. No curve can match a core flat because a core flat has at least two base bits. The only possible mixing is $v_*$ with an added flat, requiring all swaps to add the same flat and no passing base at $v_*$.

Even then one can separate $v_*$ by a 294-periodic bit. Two swaps with the same added flat have supports differing by the exchange of two omitted flats. If neither mask had period exactly 294, both periods would divide 147, since $L/p$ is a power of two. Their positive set difference would repeat every 147 ticks, impossible for a singleton name with just 256 ticks. For the mask of period 294 all visits to $v_*$ coincide modulo 294, so that residue consists precisely of visits to $v_*$. After separating it, the same $r$ flat classes require 256 blocks each.

Thus $r\le8$. If $r\ge7$ then $d\le8$, so at most 15 flats have nonzero labels. We would need at least $7\cdot256+286-15>2048$ blocks counting the other flats too. Hence $r\le6$. This forces $c<7$, $t\le4$ and therefore $b=8,t=4,r=6$.

All curves now have separate, nonzero labels and occupy one residue each per 294 ticks. Between them at most eight nonempty flat intervals fit. Six are needed by the nonzero flat classes. The remaining $279-d$ zero-label names need at least three. Indeed two intervals would have lengths $x\ge y$ totaling $279-d$ between 275 and 278, each length repeated 256 times. A single interval already exceeds the per-name budget 256. With two, $x>128$ so 256 distinct names must take one $x$ each. If $x<256$, each also needs a $y$, exhausting all intervals before the remaining names appear. If $x=256$, $y$ is between 19 and 22 and cannot divide 256, again impossible. This proves the upper bound of eleven passes.

## Equality

In the earlier tree take all eight base tests, and the swaps adding flat 7 while omitting 0, 1 or 2. Repeat a 294-tick layer 256 times in the projection. Visit profiles in order, each followed by one flat block. The lengths are
$$
1,1,1,1,4,256,21,1 .
$$
The first four use flats 0, 1, 2, 7. Split the 256 length-four blocks equally between flats 3 through 6. The length-256 blocks serve flats 8 through 263 once each. Of the last 22 names, give 21 each twelve length-21 blocks and four singleton blocks. The last gets four length-21 blocks and 172 singletons.

Each name has exactly 256 projected slots. Assign memory by occurrence index, and give all positions in layer $j$ rank $j$. Change rank only on the last exit, by XOR with $j\oplus(j+1)$, without reducing 256. Use idle actors for holds. A second lap flips the high bit so each signed word occurs once. Allow a connected manual menu containing all these actors. The eleven masks have constant membership within each designated block across layers. Their supports repeat every 294 and the profile positions have one residue, so all eleven pass. The exact enumeration checks all 293.

## A minimal native example

[Triangle.obl](Triangle.obl) uses the three nonzero vectors of a binary alternating plane. The autonomous turn by $a$ fixes $a$ and exchanges $b$ with $a+b$. Reading comparison with $b$ gives the constant one at $a$, and the unphased cycle 01 at both other starts. The XOR of the first two readings codes these cyclic reports exactly. A manual turn by $b$ fixes $b$ but sends $a+b$ to $a$. The two equal reports thus demand unequal resumed reports. The program rejects reuse and compiles a three-state predictor. One additional comparison suffices and is necessary. A smaller deterministic example cannot have this failure because a partition on two points is constant or injective, both stable for total actions.

Run the commands below in this directory using the [prepared evaluator](../../persistence/Replay.md). The [Lean lemmas](Mask.lean) check reconstruction by OR, the matching criterion under a rotation commuting with the lap, and the period arithmetic. [Strict replay](lean.log) uses the same Mathlib and WORKDIR settings as the preceding study. The extremal argument is a written proof with exact finite period and construction checks. The native fixture verifies 11 judgments with 11 isolated reversals. Raw certification exits 2 on the absent StandardComplexity module. Lean checks the copy omitting only that unused import.

~~~bash
set -eo pipefail
bash replay.sh | diff -u lean.log -
python3 -I check.py | diff -u check.log -
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
~~~
