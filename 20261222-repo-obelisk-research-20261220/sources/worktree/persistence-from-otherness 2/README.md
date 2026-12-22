# What does it cost to erase a difference?

[Compare four and five states in 3D](fifth.html) · [Reconstruct the minimum](index.html) · [Watch the invariant](charge.html) · [Verification](check.log)

**A distinction can be real, measurable and erasable.** Bare otherness cannot force persistence. In the three-question Obelisk experiment, however, the smallest possible deterministic realization has to preserve every observable distinction. Erasing one costs at least one extra reachable state. One suffices to erase them all.

These claims concern a model of trials. No physical measurements were made. The two patterns below are inputs drawn from the native Obelisk rule and verified for it in [Lean](Fifth.lean#L76). They are stronger than the existence of otherness.

## The Fifth State Theorem

[Comparison](fifth.html) · [Lower bound](Fifth.lean#L26) · [Cost of loss](Fifth.lean#L60) · [Witness](Fifth.lean#L68)

Begin every trial in one specified state. A question produces a bit and then updates the state deterministically. Retain only the differences between consecutive answers. For example, 0100 and 1011 both give 110. No initial answer label is known. Two histories have different **observable futures** if some common continuation gives different change records. Count changes wholly within that continuation. An old log of the two histories is unavailable.

Take three names X, Z, Y. Supply just nine records.

| Fresh trial | Observed changes |
|---|---|
| Each of XX, ZZ, YY | 0 |
| Each of XZYX, XYZX, ZXYZ, ZYXZ, YXZY, YZXY | 110 |

Ask three different names in order and then repeat the **first**. The [selector](index.html) computes each trial.

The number of reachable internal states is unrestricted. No symmetry, injectivity, return, binary invariant or persistence condition is imposed.

| Result | Reachable internal states |
|---|---|
| Any instrument fitting the nine records | At least four |
| Smallest realization | Exactly four, unique up to state names and a common answer flip |
| Any realization that can merge two different observable futures | At least five |
| Any realization whose persistent binary comparisons fail to separate all observable futures | At least five |
| A realization in which a single word erases every distinction | Five suffice |

The count is of raw states reached from the start. The proof exhibits injections into the reachable states. Both examples also have distinct observable futures at each of their states. No bound of four was supplied to the lower bound. **Selecting the smallest realization is an additional modeling choice.** It would be circular to infer that every physical system has selected it.

Take the four-state rule proved below. Add a state E that answers every question with 0 and stays at E. Change one instruction. Asking the current active name now leads to E. Previously it led to the origin. E and the origin both answer 000 on the three separate questions. They respond differently to sequences.

| Trial from the origin | Four-state changes | Five-state changes |
|---|---|---|
| All words of length at most three | Identical in both | Identical in both |
| XZYX and all its renamings | 110 | 110 |
| **XXZX** | **001** | **000** |

The first two X questions reach the origin in one model and E in the other. The final ZX reads the difference. The two raw records are 0001 and 0000. This is a [shortest distinguishing trial](Fifth.lean#L114) between this pair of instruments.

**XXZX also resets the entire five-state instrument.** Its possible states shrink from all five to {X,Y,Z,E}, then {Y,Z,E}, then {X,E}, then {E}. In the four-state instrument the same word exchanges 0 with Y and X with Z. The [five-state rival](Fifth.lean#L94) even repeats its own answer immediately after every question. The reset destroys the ability to distinguish starts by future experiments. It cannot alter an answer already obtained.

## The First Layer Theorem

[Interactive derivation](index.html) · [Inputs](Layer.lean#L18) · [Lower bound](Layer.lean#L131) · [Forced update](Layer.lean#L205) · [Conservation](Layer.lean#L237)

Allow any set of at least three question names, including an infinite one. Require $ii$ to give 0 for every name, and $ijki$ to give 110 for every ordered triple of distinct names. Use $s$ for the origin, $s_i$ for the state after $i$, and $s_{ij}$ for the state after $ij$. Call $s$ and all $s_i$ the first layer.

**First, every first question costs a distinct state.** Write $b_i$ for the unobserved first answer to $i$. At $s_i$ the answer to $i$ is $b_i$. The answer to any different $j$ is $1-b_i$. If $b_i=b_j$, the states $s_i,s_j$ differ on question $i$. If the initial answers differ, any third question separates their raw answers. Also $s_i$ cannot be the origin. The continuation $jki$ after $i$ gives 10 while $jki$ at the origin gives 11. This proves the lower bound for any number of names.

**Second, a crossing has only one possible old destination.** The raw answers on $ijki$ are necessarily

$$b_i,\quad 1-b_i,\quad b_i,\quad b_i.$$

At $s_{ij}$ the continuation $ki$ therefore gives change 0. At the origin it gives 1. It also gives 1 at any $s_r$ with $r$ different from $k$ and $i$, by looking at the middle change of $rkir$. At $s_i$ the answer to $k$ would be $1-b_i$, contradicting the required third answer. We have proved

$$\boxed{s_{ij}=s_k\quad\text{or}\quad s_{ij}\text{ is outside the first layer}.}$$

With a fourth name $r$, the very same state $s_{ij}$ would have to be both $s_k$ and $s_r$ if it were old. Thus every crossing must reach new memory in that case. Nothing here forbids four or more questions in a larger machine.

**Third, suppose every pair lands inside the first layer.** This is where the extra condition enters. For three questions the four mandatory states already fill any smallest realization, since the explicit four-state model works. For an infinite question set, counting cardinalities alone cannot justify this condition.

There are exactly three names. Every crossing reaches the third. Reading $k$ at $s_k$ gives $b_k$, so the displayed raw answers force $b_k=b_i$. All first answers agree. Call their common value 0. The fourth answer requires $s_{kk}$ to answer 0 to both names different from $k$. Within the first layer only the origin does that. Thus

| Current state | Ask $i$ | Next state |
|---|---:|---|
| Origin | 0 | $s_i$ |
| $s_i$ | 0 | Origin |
| $s_j$ with $j$ different from $i$ | 1 | $s_k$, the remaining name |

This derives every reachable transition and answer. Rename the four states $0,X,Z,Y$. Two separate future trials give a complete coordinate

$$C(p)=(\operatorname{change}_p(XZ),\operatorname{change}_p(ZY)).$$

| State | XZ | ZY | YX |
|---|---:|---:|---:|
| 0 | 1 | 1 | 1 |
| X | 0 | 1 | 0 |
| Z | 0 | 0 | 1 |
| Y | 1 | 0 | 0 |

The last column helps display the states in 3D and is determined by the other two. X, Z, Y respectively add 10, 11, 01 to the first two columns by XOR. Each operation adds the same bits to both preparations. Hence for every common continuation $w$,

$$\boxed{C(pw)\oplus C(tw)=C(p)\oplus C(t).}$$

These are exactly two independent, observable binary comparisons. They distinguish every pair of different futures. The earlier [separation criterion](input/Cut.lean) is now a [conclusion](Layer.lean#L266). Applying a word twice returns the original reachable state. No part of the proof defines a difference to be one that lasts.

## The Four-Question Theorem

[Rotate the coordinates](charge.html) · [Single trial](Charge.lean#L225) · [Relative invariant](Relative.lean#L125) · [Sharpness](Sharp.lean#L101)

There is another way to trade assumptions for observations. Specify a state space consisting of the origin and one state per question. Every transposition of names carries the update and answer rules along with it, fixing the origin. The number of names is still unrestricted. Supply three distinct names X, Z, Y and **one** observation of 110 on XZYX. This forces exactly those three names, the preceding rule and its persistence, up to a common answer flip. Immediate repetition is derived.

Symmetry allows X at the origin to reach only 0 or X. The first change excludes 0. The second transition cannot return to 0, since the last change would then equal the first. Any active destination other than Y would give identical second and third answers by symmetry. Thus Z from X must reach Y. A fourth name could swap with Y while fixing X and Z, an impossibility. The last change now forces Y at Y to reach 0.

| Number of names | Normalized candidates | After 1 | After 11 | After 110 |
|---|---:|---:|---:|---:|
| Three | 64 | 16 | 6 | 1 |
| At least four | 48 | 12 | 4 | 0 |

No single shorter word suffices under these assumptions. The rival can depend on the chosen word. Three fresh trials XZY, XZX and YYX collectively suffice, using changes 11, 10 and 00. [Proof](Sharp.lean#L246)

## The Finite Horizon Theorem

[Construction](Sharp.lean#L111) · [Arbitrary depth](Sharp.lean#L237)

For any finite depth, one symmetric, immediately repeatable machine fits the native records on **every** trial through that depth and admits a word resetting every start. Store a vector of answer bits and a remaining budget $N$. While the budget is positive, question $i$ flips every answer except its own and decrements the budget. At zero, retain only the asked coordinate and clear all others. A word of $N$ copies of one question followed by two distinct questions clears the entire vector. The construction agrees through $N+1$ questions from the zero vector with full budget.

Thus XXZX distinguishes the displayed four- and five-state models. No finite battery by itself certifies persistence when hidden memory is unrestricted.

## The Silent Erasure Theorem

[Partner experiment](matching.html) · [Distinguishability](Matching.lean#L110) · [Erasure](Matching.lean#L144)

Return to bare otherness, a symmetric relation $D$ with false diagonal. It gives no motion law. Even granting every name exactly one partner, and using only the relation to update, gives a counterexample.

Arrange at least two pairs. Answer $D(q,p)$ on asking $q$ at $p$. Stay at $p$ on 1 and adopt $q$ on 0. Asking the same question immediately repeats its answer. A question followed by one from a different pair sends every start to the second name. Every state can therefore return to itself after any history by a suitable continuation.

Use partners A, a and B, b. Starting at B, prepare A or a by asking its name. From A the fresh trial aB answers 10. From a it answers 00. The change distinguishes the histories. On fresh copies ask B alone. Both answer 0 and both become B. The previously measurable distinction is gone. Each pair of starts has a silent eraser and every persistent observable comparison vanishing on identical inputs is zero. The Lean witness calls these four names A, B, C, F in the same order.

## The Single Destination Theorem

[General lemma](Destination.lean#L25) · [Endpoint rules](Destination.lean#L54) · [Vanishing](Destination.lean#L82)

For any deterministic instrument, suppose all points moved by a given question have the same destination. Points allowed to stay may do so. If two starts can reach a common target by separate routes, a single shared word merges them. Delete from the first route any step at which the first point stays. The second point either stays throughout or joins the first at its first move. In the former case perform the same construction on the second route.

Apply this to any expression built from two names, the current state and the question, using arbitrarily nested tests of their otherness and selecting between them. With every name askable, symmetry gives an explicit way back by supplying earlier names in reverse order. [Construction](input/Terms.lean#L46) No inverse operation is supplied. A common word of length at most $|u|+|v|$ merges any histories $u,v$ from one start. Every finite collection can be brought back together.

The restriction to those two possible outputs matters. Obelisk sends two different active names to the third. A rule with only the two endpoints cannot implement that step.

## The Missing Triangle Theorem

[All eight tables](fork.html) · [Criterion](Fork.lean#L97)

In the same two-endpoint language, impose only immediate answer repetition. When do all such rules preserve the raw relation? Precisely when

$$D(p,q)=D(q,r)=0\quad\Longrightarrow\quad D(p,r)=0.$$

When this holds, a move to the question name must stay within the same equivalence class of “not other”. Every answer row stays unchanged. From a fixed start all histories then have identical futures. Preservation here is vacuous for visible distinctions between histories.

When it fails, start at the middle name $q$. Use the adoption rule from the partner example. Prepare $p$ and $r$. The trial $pq$ gives changes 0 and 1 respectively. The single question $q$ merges both, with answer 0 in each case. This proves necessity. Exactly three of the eight symmetric three-name tables fail, those with one edge.

## The Disagreement Balance Theorem

[Identity](Balance.lean#L13) · [Binary specialization](Balance.lean#L40)

There is an unconditional identity for two trials of a common word. Write $g_t$ for the XOR of the two raw answers at position $t$, and $e_t$ for the XOR of the two recorded changes from $t$ to $t+1$. Then

$$e_t=g_t\oplus g_{t+1},\qquad g_1=g_n\oplus\bigoplus_{t=1}^{n-1}e_t.$$

The middle terms cancel. If the states have merged before the last read, the parity of the differences in the records equals the initial raw gap. This is a bookkeeping identity. The raw gap itself need not be available to the observer.

If every question reads the same binary partition up to complementation, write $D(p,t)$ for that raw gap. Two starts have identical future change records **if and only if** their raw gap stays constant along every common word. In this special case, seeing a difference in the changes from a raw-separated pair requires losing its original gap somewhere. In the native experiment different questions read different partitions.

## The Three-Name Theorem

[Classification](Names.lean#L117) · [Binary obstruction](Names.lean#L187) · [Order](Names.lean#L254)

A different reading identifies otherness with ordinary inequality and asks every state name as a question. Allow any update commuting with exchanges of names and require immediate answer repetition. Motion forces exactly three names. A question fixes its own name and exchanges the other two. Indeed, a moved state cannot land on the question. Swapping it with its destination while fixing the question forces the reverse move. A fourth name would let the destination move while both inputs remained fixed.

Every observable distinction survives, yet every persistent observable **binary** comparison is zero. Each question fixes some reachable state, so a conserved binary test cannot flip there or anywhere else. Starting at 0, the word 0110 restores 0 while 0101 ends at 1. Pairwise survival and completeness by binary comparisons are different requirements.

## The Permanent Residue Theorem

[Min–max equality](Residue.lean#L145) · [Quantifiers](Residue.lean#L166)

Suppose some common word leaves just finitely many possible observable futures over all histories. The ambient instrument may be infinite. The smallest attainable number of such futures equals the largest size of a family of histories whose futures stay pairwise different under every common continuation.

Choose a finite image of least size. If two of its members could merge, appending their merging word would produce a smaller image. Determinism prevents a previously identified pair from splitting. Thus one representative per remaining future gives a permanent family. Conversely any permanent family fits injectively into every image.

This exchanges “for every word some pair survives” with “some fixed pair survives every word”. The first assertion is still input. The conclusion gives a pair and need not give a nonzero conserved binary comparison.

## The Escaping Pair Theorem

[Infinite experiment](infinite.html) · [Counterexample](Escape.lean#L201)

At level $n$ on the natural numbers, X reads parity and adds two. Z reads 1 just at 1 and 2. Its destinations on 0, 1, 2, 3 are 0, 1, 1, 0 respectively. Above 3 it subtracts one. Both questions immediately repeat their answers and every level can reach every other. All levels have different observable futures.

Every finite group through level $B$ merges under XX followed by $B+2$ copies of Z. Yet each fixed word $w$ sends $|w|+3+n$ to $3+3\#X(w)+n$. Infinitely many distinct futures remain. In the viewer, choosing “Merge this pair too” changes the starting pair even if the displayed final levels remain 9 and 10. The two quantifiers genuinely differ without a further condition.

## Reproduce the work

Run `./check.sh` here with Lean 4.36.0 and Python 3. The optional `--workspace` flag compares the eight copied files under `input` with the adjacent earlier packages. Every Lean module is built in a fresh temporary directory, warnings are errors, and the script checks the printed dependencies against the standard Lean axioms. [Build log](check.log) · [Finite checks](verify.py)

The independent checks enumerate the minimum-size three- and four-name candidates without symmetry, the symmetric rule families, the shorter single trials, matching experiments and 300 table–rule combinations. The three-name minimum has two labeled solutions exchanged by a common flip. The four-name minimum here means the attempted five-state first layer. No such realization passes. This does not exclude larger ones.

All six interactive figures work offline. Drag or use arrow keys to rotate. The SVGs retain vector detail at any magnification. [Browser checks](reader.log) can be repeated using `ART=prints node test-viewers.cjs` with Playwright and Chromium installed. PW_PATH and CHROMIUM may specify their locations.

| Figure | Interactive | 7,920 px wide | Vector |
|---|---|---|---|
| Four versus five | [Open](fifth.html) | [PNG](prints/fifth.png) | [SVG](prints/fifth.svg) |
| First layer | [Open](index.html) | [PNG](prints/index.png) | [Answers](prints/index.svg) · [Changes](prints/profile.svg) |
| Relative charge | [Open](charge.html) | [PNG](prints/charge.png) | [SVG](prints/charge.svg) |
| Silent erasure | [Open](matching.html) | [PNG](prints/matching.png) | [Pair](prints/matching.svg) · [Reset](prints/reset.svg) |
| Missing triangle | [Open](fork.html) | [PNG](prints/fork.png) | [SVG](prints/fork.svg) |
| Escaping pair | [Open](infinite.html) | [PNG](prints/infinite.png) | [SVG](prints/infinite.svg) |

These results concern deterministic experiments with repeated preparations and ordered questions. They establish no quantum probability law and use no assumption about P versus NP. No pooled statistic or finite sample estimate is substituted for these exact change records.
