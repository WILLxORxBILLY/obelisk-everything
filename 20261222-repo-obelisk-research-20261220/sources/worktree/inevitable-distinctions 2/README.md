# The shape of unavoidable differences

[Turn the cube](index.html) · [Remove observations](bits.html) · [Search for a witness](search.html) · [Reset or return](cycles.html) · [Flip one bit](sparse.html) · [Lean log](check.log)

**The six ordered Obelisk cycles force a Boolean cube on the evidence.** The eight vertices are the eight possible answers to “Which histories must differ from this one?” The order is determined by which groups of histories can reach which others by asking more questions. Each coordinate has a testable meaning. No dimension, metric, reversibility, symmetry, persistence or state budget enters the derivation.

There is a cost to the word “must.” It quantifies over all compatible explanations. A particular explanation can forget distinctions that another preserves. The cube summarizes what an outside observer can infer from the supplied trials. It need never reside inside the instrument.

## The experiment

Each run starts afresh from a single specified state. A question produces a binary answer and deterministically updates that state. Retain only the change bits between successive answers. Both 0100 and 1011 yield 110. We know the order and names of the questions. A history is any finite question string, including ε, the empty one.

| Questions from a fresh start | Observed changes |
|---|---|
| XX, ZZ, YY | 0 |
| XZYX, XYZX, ZXYZ, ZYXZ, YXZY, YZXY | 110 |

The trial schema and the temporal model are inputs. A bare symmetric, irreflexive relation alone does not give this experiment. “Repeatable” below means a second consecutive copy of a question always returns the same answer, after any history. It is optional unless explicitly stated.

Write Δᵤ(ij) for the change on ij after history u. Two histories have the same future **in a fixed instrument** if every common continuation gives identical changes wholly inside that continuation. No comparison to a preexisting answer crosses the cut.

Given evidence E, write D(u,v) if **every** compatible instrument distinguishes u and v on some continuation. The continuation may depend on the instrument. An absent edge allows equality in some explanation. It gives no guarantee that every explanation agrees.

## The Complete Invariant Theorem

[Joint merger criterion](Invariant.lean#L10) · [Equivalence](Invariant.lean#L37) · [Underlying construction](input/Conflict.lean#L91)

Two evidence sets allow exactly the same collections of simultaneous future equalities if and only if they have the same D. To test a collection, close it under equivalence and under appending each common next question. The entire collection is possible exactly when this closure contains no D edge.

Necessity follows by applying the updates of any realizing instrument. For sufficiency, a contradiction would need two opposite observed changes on one ordered pair at joined histories. Those two histories would already be a D edge. The construction labels each remaining comparison consistently and propagates the current answer row by XOR. This recovers a deterministic implementation.

This theorem identifies the precise scope of D. The original observed bit values, the size of a raw implementation and the behavior on unmeasured questions can vary even when D agrees.

## The Fifteen Distinctions Theorem

[All histories](Graph.lean#L124) · [Switch to forced differences](index.html)

For three names these are **all** the unordered D edges, including when arbitrary long histories are allowed.

| Histories | Count | A common continuation that witnesses the difference |
|---|---:|---|
| ε and i | 3 | jki |
| ε and ij | 6 | ki |
| j and ij | 6 | ki |

Here i,j,k are three distinct names. For example, the first two changes of ZYXZ give 11 on ZYX from ε. The last two changes of XZYX give 10 on ZYX after X. Thus ε and X must differ. No history of length three or greater has a forced neighbor. Neither does any double ii.

## The Eight State Theorem

[Exact lookup](Profile.lean#L102) · [Lower bound](Profile.lean#L141)

Store one value per history so that comparing any two stored values recovers D exactly. If two histories have different rows of D, some third history demands opposite decisions. Therefore they cannot use the same value. Conversely, the row itself suffices. The fifteen edges give exactly eight rows. Appending the same question respects row equality in this experiment. Even the stronger test comparing the rows after every future update gives [exactly the same grouping](Cube.lean#L24).

## The Boolean Cube Theorem

[Order proof](Cube.lean#L67) · [Intrinsic coordinates](Cube.lean#L111) · [Bijection](Cube.lean#L132) · [7,920 px print](prints/index.png)

Begin with the row groups. Direct an arrow downward when a continuation takes one group to another. The bottom group has no forced neighbors. Immediately above it are three groups, the distinct pairs ending in X, Z and Y. These are the atoms of the order. Mark an atom 1 when it can still be reached, allowing zero further questions.

| Histories | Reachable atoms in X, Z, Y order |
|---|---|
| ε | 111 |
| X, Z, Y respectively | 011, 101, 110 |
| ZX or YX | 100 |
| XZ or YZ | 010 |
| XY or ZY | 001 |
| XX, ZZ, YY and all longer histories | 000 |

Every pattern occurs. From a given pattern, a second pattern is reachable **exactly when all its 1s occur in the first**. This is the inclusion order on all subsets of a three-element set, the Boolean lattice. For example, ε → X → XZ → XZY traces 111 → 011 → 010 → 000. A repeat can skip a level. The twelve cover relations drawn on the cube and the fifteen forced differences answer different questions.

## The Eighteen Bits Theorem

[Remove individual readings](bits.html) · [Necessity and sufficiency](Bits.lean#L196)

The three observations on ii are dispensable for D. Every one of the eighteen individual changes on the six longer trials is necessary. For distinct i,j,k, the edge ε–ij requires the 1 on ki from ε and the 0 on ki after ij. The edge j–ij requires the 1 on ki after j and the same 0 after ij. Deleting any required bit breaks at least one edge.

## The Twelve Choices Theorem

[Free choices](Bits.lean#L229) · [Completeness](Bits.lean#L248)

For each ij one can independently choose whether ε–ij and j–ij survive. Keep the six terminal zeros and select the twelve earlier ones accordingly. The edge ε–i survives exactly when at least one associated j–ij edge survives. This gives 2¹² = 4,096 possible relations across all subcollections. The [independent enumeration](verify.py) checks all 262,144 masks on the cycle observations. The eighteen indispensable observations can share dependencies even though each is necessary to keep the full graph.

## The First Name Theorem

[Four or more](Many.lean#L172) · [Row classification](Many.lean#L311) · [First-letter criterion](Many.lean#L341)

Change the menu to q ≥ 4 names and supply the analogous trials on every distinct ordered triple. For a crossing ij, the single r must differ from it exactly when r ≠ i. There is now a question k outside r,i,j. Its comparison ki witnesses the separation. The double histories group by their **first** name. The 2q + 2 groups form q chains sharing their start and bottom. At q = 4 that is ten groups and 52 forced pairs. The three-name result depends on having exactly those three choices.

## The Blank Cone Theorem

[Blank histories](Flat.lean#L44) · [Bounded evidence](Flat.lean#L99) · [Repetition](Flat.lean#L137)

Suppose one history and all its extensions have no observations. It can share a future separately with any history. A coarsest explanation, meaning one that realizes every individually possible merger at once, can then exist only if all histories can share one future. Equivalently each ordered pair has at most one recorded value globally. The converse also holds. Every bounded observation program has this limitation.

## The Single Row Theorem

[Raw equality](Raw.lean#L120)

For bounded evidence, a single instrument can realize every individually possible **internal state** equality precisely when a single fixed answer row c works, so that every recorded Δᵤ(ij) equals c(i) XOR c(j). This holds with or without the universal repetition requirement. This condition is stronger than having just one observable future.

## The One Bit Theorem

[Explore sparse observations](sparse.html) · [Proof](Sparse.lean#L144)

On X and Z, after every history u allow an arbitrary finite wait g(u). Record the change ZX after u followed by any m ≥ g(u) further Zs. Set it to the parity of the full prefix's Z count. Also record XZ at ε as 1 and after X as c. These are selected comparisons. Intermediate changes are left open.

With c = 1 the coarsest explanation has two futures, even and odd Z count. With c = 0 no coarsest explanation exists. In both cases, opposite observations occur below every history. Access to every branch is insufficient to make all possible mergers compatible.

## The Reset or Identity Theorem

[Run both instruments](cycles.html) · [Reversible extension](Cycle.lean#L143) · [Erasing extension](Erase.lean#L113) · [Common word](Fork.lean#L35)

Fix any reference instrument, a horizon H ≥ 2 and distinct questions X,Z. Two deterministic extensions match **every raw answer** through H and inherit immediate repetition if the reference has it. Both have finite reachable memory for finite menus.

The first stores histories through H−1 and closes each chain of repeated copies of one question into a cycle. Each question is a permutation whose cycles have lengths at most H. The second keeps the same short histories, then holds the latest answer until a different question sends it to an absorbing state. Choose T = H! or the least common multiple of 1 through H. The very same word Xᵀ Zᵀ restores every state of the first and resets every state of the second. The formal common-word proof uses H!. The viewer uses the shorter common multiple and checks every reachable start. At H = 4 it shows 40 states restored and 47 states taken to one.

## The Common Record Theorem

[Two-model proof](Fork.lean#L50) · [All models](Fork.lean#L81)

Suppose F assigns a value to each history and can be read from the present internal state of every compatible instrument. Allow a different decoder for each instrument. For the common word w above, the returning instrument requires F(wu) = F(u). The erasing one requires F(wu) = F(w) for every u. **F is constant.** This uses a bounded horizon, at least two names, consistent data and unrestricted compatible implementations.

The observer can still compute the cube from the supplied history and the evidence. The proof rules out recovering a nonconstant label of every past from the present state alone across all explanations.

## The Ten State Theorem

[Eight-state implementation](Eight.lean#L39) · [Repetition cost](Ten.lean#L175) · [Ten-state implementation](Ten.lean#L98)

As a separate design target, require that identical observable futures correspond **exactly** to identical cube vertices. Eight internal states suffice without global repetition. Requiring every immediate repeat to agree raises the sharp minimum to ten.

For each question q, two reachable histories in the bottom group give opposite raw answers to q by the cycles and repetition. If there were just two bottom states, the current q answer would identify which one. After asking q from a pair group, the successor is in the bottom group. Repetition would force it to match the successor from a bottom state with the same q answer. Every subsequent change would then agree, collapsing that pair group's future into the bottom group. Hence the bottom needs at least three states, in addition to the seven other groups.

An [alternative direct implementation](Realize.lean#L104) reaches fifteen states. These costs concern a deliberately selected future partition. The original nine records by themselves still admit the four-state rule.

## The Prefix Overlap Theorem

[Disjoint histories](Overlap.lean#L175) · [Nested histories](Overlap.lean#L189) · [Finite witnesses](Overlap.lean#L342)

When neither history starts with the other, a forced difference has a single common continuation witnessing it in every explanation. For nested histories u and ur, a forced difference occurs exactly when there are opposite observed bits for one ordered pair after uw and after u followed by n positive copies of r and then w. Some adjacent step must differ. Its location may vary with the instrument. The n possible adjacent tests form a finite suite.

## The Universal Search Theorem

[Find the distinguishing test](search.html) · [Upper and lower bounds](Universal.lean#L99) · [One-bit feedback](Adaptive.lean#L79) · [Total fixed cost](Search.lean#L326)

A probe sends one common continuation to two freshly prepared histories. The goal is to **actually obtain** differing change logs. For records whose longest measured prefix before its final pair has length m ≥ 1, the exact worst-case probe costs over data and forced pairs are as follows.

| Access after a probe | Probes |
|---|---:|
| Fix all words before observing any reply | m |
| Adapt using only whether the two change logs differ | m |
| Adapt using both change logs | ⌈log₂(m+1)⌉ |

For sharpness, set b(k) to the change on ZX after k copies of X. Supply b(0) = 0 and b(m) = 1. Compare ε with X. A probe Xᵏ ZX reads b(k) and b(k+1). A mismatch wins. If both equal 0 search to the right. If both equal 1 search to the left. Only unequal endpoints are needed, with no monotonicity condition.

For the lower bound there are m repeatable finite witnesses with a single switch. An arbitrary word succeeds on at most one switch and gives identical paired logs within each side of that switch. A depth-d adaptive tree can handle at most 2ᵈ−1 switches. With only the mismatch bit every miss has the same reply. The fixed optimal list uses m(m+4) individual questions counting both runs and the extra X preparation on each second run. This total is specific to the witness family. The logarithmic bound is expressed in probes. Individual questions have a separate cost.

## Verification

Run `./check.sh` here with Python 3 and the pinned Lean 4.36.0 toolchain. It rebuilds 19 new modules and 17 copied dependencies, checks proof reports, then runs the finite cross-checks. The optional flag `--workspace` also compares the inputs against the preceding local package. The [verification log](check.log) lists the dependencies of every reported theorem. The [visual checks](reader.log) can be repeated with `node test-viewers.cjs` using Playwright and Chromium. Set `ART=prints` to regenerate the [full-resolution figures](prints/). The five readers are self-contained and offline.

This study formalizes deterministic binary experiments. It makes no claim that physical states form a cube or that a quantum law or a computational complexity equality follows. No assumption about P versus NP is used.
