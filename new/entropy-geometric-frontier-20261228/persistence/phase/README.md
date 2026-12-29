# Can an interruption be predicted from the orbit alone?

[Previous execution theorem](../../execution/README.md) · [Lean](Phase.lean) · [Lean log](lean.log) · [Exact checks](check.py) · [Results](check.log)

**No.** Even without minimizing memory, knowing the autonomous orbit cannot suffice to predict which orbit resumes after a manual turn. The obstruction is the existence of idle points. At minimum controller memory we can also compute exactly how much additional information an observer must retain.

| Permitted future test | Least additional values per orbit over all minimum controllers | Bits | Values on the [572-actor ring](../../execution/ring.py) |
|---|---:|---:|---:|
| Any manual word, then report the resumed orbit | 14,112 | 14 | 75,264 |
| Interleave manual and autonomous ticks, then report the orbit | 18,816 | 15 | 75,264 |
| As above, with the autonomous actor name also observable | 75,264 | 17 | 75,264 |

The reported values count equivalence classes **within** one known orbit. They include the current visible name when it has to be recovered. Bits are minimum fixed widths. The first two universal minima allow different menus of single F18 exchanges. The ring column uses exactly the earlier menu. Tests observe the orbit after a word, without physically waiting an orbit between letters. The corresponding finite experiment can replay a prefix separately and observe autonomous operation for its full return.

## The idle-point obstruction

Write the augmented state as $(s,k)$, where $s$ comprises a visible record $i$ and a nine-bit rank $u$. The controller has memory $k$. Autonomous ticking is reversible, reads only $i,k$ and chooses one F18 actor. Each manual turn acts on $s$ and fixes $k$. Assume the [return task](../../execution/README.md#which-parts-come-from-obelisk), so every orbit visits all eight early profiles, the legal domain is a product and the manual action is transitive on physical states.

Let $Q$ be any function constant along autonomous orbits. Suppose $Q$ predicts its own value after each manual actor. Every actor leaves some point of every orbit unchanged, since it touches only one early profile. Therefore it fixes the value of $Q$ at **every** point. Transitivity gives $Q(s,k)=Q(t,k)$ for any physical inputs $s,t$. [Lean proof](Phase.lean).

This classifies all such records. Form the undirected graph joining memory values whenever an autonomous tick takes one to the other. Exactly the functions of its connected component survive. One direction follows by the preceding argument and constancy under ticking. Conversely the component cannot change under either kind of step.

The full orbit label cannot meet the requirement. If it did, one orbit containing a memory value would contain all 512 ranks at every visible name with that memory. In the [XOR normal form](../../sweep/rank/README.md#normal-form-when-all-completions-communicate) a projected lap adds one fixed displacement, so one orbit sees at most two ranks per address $(i,k)$. In particular imposing exact orbit predictability as an execution requirement would make this task inconsistent.

## A positive criterion without minimizing memory

**Theorem.** Give the tester a fixed ordering of the [separating terminal words](../../sweep/README.md#what-the-terminal-words-can-and-cannot-see) including identity. On the autonomous return, choose one word achieving the most yes answers, resolving ties by that fixed order. Retain only its name, with no counts. This record predicts its own update under each manual actor **if and only if** the raw weights hold from every start. The conclusion still holds with any larger family of recoverable terminal words identifying words that give the same answer table.

Each word is tested on a copy at each tick, with the same word used over the whole return. The additional requirement concerns the choice of test after restarting uninterrupted autonomous operation from the intervened state. It is a concrete version of F15, with an expressly supplied task of retaining a best test. The task does compare scores. It does not assume any values or equalities of scores. No rule in the packet requires this observer.

**Proof.** The chosen name is constant along each orbit. By the idle argument it must be constant on each memory component, whose state set is $S\times K'$ for its memory set $K'$. Autonomous ticking permutes this set. Use a common multiple of the return lengths for comparing scores. Each fixed test has the same total score summed over all starts in the component. At each tick the autonomous prefix permutes the component and the terminal word permutes its physical coordinate. Therefore a common maximizer ties every test at every start there. [Lean counting step](Phase.lean). Equality with the identity for the separating tests gives equal signed-word frequencies and the 512-fold flat frequency by the [terminal proof](../../sweep/README.md#one-recoverable-question-forces-the-ratio). Conversely the target makes every fixed recoverable test tie, so the tie-broken winner is a constant. The argument requires reversibility, a product domain, physical transitivity, and an idle point per actor per orbit. It needs neither a memory bound nor blindness of selection to rank.

The same reasoning applies to the entire raw histogram as a record. The identity of a best test requires much less information. Mere reuse of the bit “does any test improve?” can fail to discriminate. In the [512-slot split control](../../execution/README.md#countermodels-on-the-same-exchange-menu) **both** projected cycles admit an improving exchange, but they disagree on which flat carries the excess. That bit is constantly yes even on the biased runs. Reuse of the best name is strictly more demanding.

## The exact manual continuation classes

From now on use minimum memory $K=256$. The projected machine on $294K$ addresses has one cycle of length $L=294K$. A lap adds $\delta\ne0$ to the binary rank space $A$ of size 512. Write $B=A/\langle\delta\rangle$, of size 256, with addition written as $+$. Fix a reference run. Let $w(i,k)\in B$ be its rank modulo $\delta$ at that address. At every curved profile $v$, the function $k\mapsto w(v,k)$ is bijective by exact signed coverage.

The physical autonomous orbit label is
$$
o=\bar u+w(i,k)\in B.
$$
Indeed this quantity is conserved and each value labels exactly the two ranks at each address in one orbit. It is operationally detectable even if one sees only the cyclic raw report, with no marked origin. Align two runs at a common projected address. Their full ranks differ by a constant $\lambda$. If their raw reports agree after rotation by $m$ ticks, then along the first run each curved word at time $t$ recurs with its rank translated by $\lambda$ at $t+m$. Applying this twice gives the same signed word at $t+2m$. Its uniqueness in $2L$ ticks forces $L\mid m$, hence $\lambda=0$ or $\delta$ and the orbits coincide.

Fix a reference curve $v_0$. For each memory value set
$$
\beta(k)=w(v_0,k),\qquad T_k(j)=w(j,k)+\beta(k).
$$
Write $q$ for the number of distinct vectors $T_k$. The minimal [F21](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) record for orbit reporting after all manual words is precisely
$$
(o,i,T_k).
$$

**Sufficiency.** A word sending $i$ to $j$ with rank shift $d$ changes the orbit label to $o+T_k(i)+T_k(j)+\bar d$. The empty word reports $o$.

**Necessity.** Different visible names are separated by a manual word fixing the visible records and shifting only the first of the two names and a third name by a common vector outside $\langle\delta\rangle$. Such paired shifts follow from [tree conjugation and connectedness](../../execution/controls/README.md#exact-test-for-an-unknown-input). For equal initial names and orbits, testing all destinations $j$, including $v_0$, gives equality of the entire normalized vector. This last algebraic equivalence is also in [Lean](Phase.lean).

Each orbit visits every address. Hence $294q$ phase values are necessary and sufficient. On the existing ring, the last flat appears in exactly one contiguous block per projected lap, so its $w$ is constant. That coordinate of $T_k$ distinguishes every $k$, giving $q=256$ already with manual words alone.

## Why the universal lower bound is 48 normalized vectors

There are $8\cdot256=2048$ curved positions in a projected lap. Each maximal contiguous flat block follows one such position, and consists of one flat name with constant rank. Some flat $f$ occurs in at most $\lfloor2048/286\rfloor=7$ blocks. Its set of rank values $D=\{w(f,k):k\}$ has at most seven elements. Since $\beta$ is bijective, the identities
$$
\beta(k)=w(f,k)+T_k(f)
$$
cover $B$ by at most $q$ translates of $D$. The elementary cardinal bound gives $256\le7q$. The sharp translation bound is **48**.

Enlarge $D$ to seven elements if necessary and translate one to zero. Let $d$ be its span dimension, between 3 and 6. Each translate lies in one of $2^{8-d}$ cosets of that span. For $d=3,4$, volume alone requires at least $32\cdot2$ or $16\cdot3$ translates. The other two cases have small exact exhaustions in [check.py](check.py).

* At $d=5$ translate and change basis to contain zero and the five unit vectors. The last vector has weight 2 through 5. At even weight, translate by one unit vector outside its support and use the image of zero and the other four translated units as basis. This raises the weight by one. Thus there are only the weight-3 and weight-5 cases up to permutation. Normalize one center of a proposed five-translate cover to zero. In each case $\binom{31}{4}=31465$ choices give maxima of 29 and 28 covered points respectively. At least six translates are needed in each of eight cosets.
* At $d=6$ the set is a radius-one Hamming ball. In a proposed cover by eleven distinct centers, let the counts on the two parities be $a,b$. Then $a+6b,b+6a\ge32$ forces a split of five and six. Translate a member of the smaller side to zero. There are $\binom{31}{4}$ choices of its four even companions. Every odd point outside the five neighborhoods must itself be an odd center. Only 900 choices leave at most six such points, all leave exactly six, and at most 27 even points are then covered. A smaller cover could be enlarged to eleven. Thus each of four cosets needs at least twelve translates.

For equality use $D=\{0,1,2,4,8,16,31\}$ with translating centers $0,3,5,14,22,25$ in each of the eight high-bit cosets. The union is all 256 bytes. For each byte $k$ choose the first covering translate and write $r(k)$ for its offset in $D$.

## Attainment and interleaved operation

**A controller attaining 48.** For $k=0,\ldots,255$ visit the eight curves in order with memory $k$ and rank $k$. After each such visit insert a flat block, cycling the flat index modulo 286 across all 2,048 blocks. Each flat gets seven or eight blocks. Partition its 256 memory values into the seven nonempty sets of equal $r(k)$, splitting one nonsingleton if an eighth block is needed. Use one set per block, giving its members their common rank $r(k)$.

Every projected address now occurs exactly once. At that address store the next memory and select a flat-curve actor whose shift is the XOR difference of the two assigned ranks. Use a silent actor between consecutive occurrences of the same flat. Add the high bit to the last crossing's shift to enforce $\delta=256$. The result is a reversible local policy. Every start is a rotation and rank translation of the reference run. Every profile sees all signed words and the manual action connects all physical states. The normalized vectors are zero on curves and equal to $k+r(k)$ on all flats. Exactly 48 are used.

**Interleaved autonomous and manual steps.** At fixed $o$ the $294K$ projected positions form a single cycle. Any future equivalence for the expanded action set refines the manual classes and is stable under autonomous ticking. Thus its classes have equal size $d'$ by cyclic transitivity. They cannot cross visible names, so $d'\mid256$. There are at least $294\cdot48$ classes, giving $d'\le4$. At least $294\cdot64$ phase values are required.

To attain this lower bound, build four copies of a visible tour with 64 slots per record. In each copy list the curves as above using low slots $y=0,\ldots,63$. Cycle the flat index across those 512 blocks, dividing each flat's 64 slots into one or two nonempty blocks. Repeat the same divisions and ordering. In copy $p$ use memory $64p+y$ at every address, assign curved rank $64p+y$ and flat rank $64p$. Compile exactly as before, adding 256 only at the final wrap. Then $(o,i,y)$ suffices. The normalized vectors depend only on $y$, and every autonomous step advances the same visible and low-slot pattern while leaving $o$ unchanged. This gives exactly 64 classes per visible name.

**If the autonomous actor name is reported**, a class size $d'>1$ would be even. Autonomous ticking on the quotient repeats its full visible and actor sequence $d'$ times in a projected lap. The XOR shifts of those identical repetitions cancel, contradicting $\delta\ne0$. Thus all $294\cdot256$ projected positions must be distinguished. They suffice together with $o$ since two ranks differing by $\delta$ keep that difference under both kinds of transition and choose the same actors. This last test grants additional observation of selected commands, including silent ones.

## Verification

Using the [pinned environment](../../Verification.md#reproduce), run from this directory with Bash pipe failure checking enabled.

~~~bash
bash replay.sh | diff -u lean.log -
python3 -I check.py | diff -u check.log -
~~~

Both returned zero. The [five formal checks](lean.log) cover idle invariance, collapse under transitivity, common winner ties, the normalized difference identity and the generic covering inequality. The packet reductions, sharp classifications and constructions are written proofs with the two stated covering cases settled by finite enumeration. The program also computes a stable memory partition by refining the normalized vectors with the destination and next memory class at each visible name, optionally including the actor. Equal resulting keys suffice for all continuations by induction. The lower bounds above prove the reported minima. These questions concern prediction of an orbit after an intervention. None introduces an execution law.
