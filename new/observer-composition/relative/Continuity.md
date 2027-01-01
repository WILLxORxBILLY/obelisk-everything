# Eliminate the reference switch by compiling the path

[47](../REPORT-47.md) · [Switch the actual contacts](seam.html) · [Plate](evidence/seam.pdf) · [Exact test](seam.py) · [Compiler](bypass.py) · [Lean](formal/Seam.lean) · [Native schedules](complete-native.zip)

**A route can carry its own orientation.** The 17-call implementation of U loses it at three internal cuts. A 19-call implementation of exactly the same permutation loses it at none on the opening launch. With the six-call anonymous read, reverse read and reverse operation, the latter takes 50 attempts. Even a router with unlimited memory choosing a different one of the six contacts on every attempt cannot pass the local tests on that run unless all its choices agree up to one simultaneous relabelling. There is no need for a reset, a stable name, a bound on the number of routing states or a cross-time tap on that path.

There is a price. Replace the sparse two-bit view of [Custody](Custody.md) by a **local observation of the actual directed encounter in its role classes**. This is an explicitly different interface. Below we derive the exact additional evidence needed under this interface, and give a compiler for arbitrary finite words on a known launch.

## 1 · Local contract

Use the same two banks and F18. The fixed physical stock must behave as the eight-slot roster under actual attempts. Every reported step can be any of the six allowed contacts, including a miss. A physical substitution changing the stock outside this model, an intervening invisible operation or a fabricated report is a different adversary. The observation must be complete, correctly ordered and bound to the actual incoming actor and recipient. The router is otherwise unconstrained. No assumption of repeatability of its choices is made.

At one encounter distinguish the classes of two anchors, two moving slots and four remaining slots. These are precisely the three directed incidence types in the allowed menu. Observe which class the actual actor belongs to and the ordered attempt within this anonymous configuration. Observe only the comparison edges between classes. This costs $4+8+8=20$ scalar taps. Allow independent reordering within each class at each step, preserving the marked attempt. No individual name survives into the next view. Nothing in binary disagreement guarantees that the physical device exposes this observation.

Concretely put the actual recipient first among moving slots. If the actor is an anchor put it first among anchors, otherwise the actor is the other moving slot. Allow both orders of anchors in the latter case and all 24 orders of the remaining four throughout. The resulting set of 20-bit strings and the actor class are the local observation. Membership in the corresponding expected set is precisely equality of views, since the sets are permutation orbits. This explains how to evaluate the test on one actual display without choosing a global ordering.

## 2 · Exact ambiguity theorem

Denote by S the simultaneous exchanges 01, 23, 45 and 67 of slots in the opening chart. Lift this permutation by linearity on their eight grades. It preserves every opening comparison in either bank, by substitution. Relabel the current slots by S and transform the grades by that lift. This involution on cuts, written $\rho$, fixes the opening and intertwines the actual transitions with
$$ \sigma=(A\ D)(B\ C)(X\ Y). $$
The anonymous local view of $(v,a)$ equals that of $(\rho v,\sigma a)$. No honest protocol made only of those views can distinguish a simultaneous exchange of the whole execution. This is the unavoidable opening freedom. Normalize by the first attempted contact, which chooses between two descriptions of the same opening. This does not select a physical phase.

**Exact finite lemma.** For each of the 54 cuts v, the six local observations for the six possible attempts are all distinct except on the following six cuts. There the classes are exactly the three pairs of $\sigma$. These six cuts are exactly the fixed points of $\rho$. The entries below are the moving values in E coordinates. Apply the opening basis substitution to get U.

| Moving values | Colour | Letters that miss | Mutual comparison |
|---|---|---|---:|
| 4,8 or 11,7 | 10 | B,C | 1 |
| 7,11 or 8,4 | 01 | A,D | 1 |
| 5,10 or 10,5 | 22 | X,Y | 0 |

*Finite proof.* Generate the nine colour pairs and six ordered bases of the two-dimensional radical. For each, form the four anchor-to-moving comparisons and the four columns of comparison against the remaining four slots. Canonicalize by the orders of §1. Compare all 36 ordered letter pairs, including equal letters. [Exhaustive substitution](seam.py) obtains the diagonal and exactly the six off-diagonal ordered exchanges at each listed cut in each bank. It also checks $\rho$ and all 324 transitions per bank independently in the eight-grade chart. Deleting any one of the three whole edge classes adds 80, 120 or 192 ordered collisions, with the precise list in [the log](evidence/joins.log). This is irredundance among these three blocks. No global 20-bit optimum is claimed. Even restoring every within-class edge cannot break the listed exchanges because S preserves the full typed graph at its fixed cuts.

**Gluing theorem.** Take a nonempty intended word from the opening. Let k count its internal cuts in this table, including repeated visits. The histories with the same local views are exactly $2^{k+1}$ distinct directed words. Modulo the opening exchange there are exactly $2^k$. Each is obtained by independently choosing whether to apply $\sigma$ to the remaining suffix at each of those cuts.

*Proof.* At opening choose either orientation. Inductively the actual state is the intended one, or its $\rho$ image, in the transported orientation. Outside the table the local observation forces exactly the letter in that orientation. At a listed cut the two orientations describe the same current state. Both letters are allowed and force the indicated next states by intertwining. The next letter distinguishes the two choices as actual words since $\sigma$ fixes no letter. This proves necessity, sufficiency and the count, with no statistical assumption. At a nonsymmetric initial state specified in one orientation the extra factor two is absent.

Contract stretches with unique transport. To identify the **whole actual word** modulo opening exchange one needs at least k additional binary results in the worst case, by counting. Exactly k suffice. At each internal listed cut compare the *previous updated recipient* u with the *actual next recipient* v. If the two moving slots hit, $B(u,v)$ is precisely the bit for choosing different slots. If they miss, every one of the four remaining slots z separates them in either bank, as verified by the finite lemma. Use $B(u,z)\oplus B(v,z)$ for any single shared z. Subtract the intended different-slot bit by disagreement. This gives exactly the switch at the cut since $\sigma$ exchanges recipients. Without a shared operand the conclusion fails. The cheap case uses one scalar comparison, the other construction two. Counting fresh taps separately from evidence bits avoids a claim about optimal gate cost or reuse of jointly available probes.

The [nine Lean results](formal/Seam.lean) prove the abstract inverse maps between frame choices and adjacent differences, the two-element fibre, the endpoint parity law and the missing-bit obstruction. They take actual differences as inputs. The finite computations establish why these comparisons furnish those inputs here.

## 3 · A sharp price in the original experiment

Use U then `BABDCD` and reverse all 23 attempts. Internal exchanges are possible exactly after calls 3, 4, 16, 30, 42 and 43, all at the opening state. Thus **64 histories** remain after normalizing the first contact. The [atlas](seam.html) enumerates all of them. Every one restores every initial grade. The native diagnostic based only on anonymous counts returns positive on all of them.

Let $s_i$ be the six switch bits in chronological order. At cut 17 the actual moving grades are either those after Y on the opening or those after X. The latter is the reflection of the former and returns zero in the opening frame. Thus
$$ d_{17}=1-(s_1\oplus s_2\oplus s_3). $$
Exactly 32 histories answer each way. A single returned parity suffices and is necessary for this binary question. If only individual adjacent links are captured, all three of the early links are necessary, even adaptively. Flipping an unread bit changes the answer while preserving every other reading. Six links are necessary and sufficient for the full history. These are different tasks.

The `Switched` controls exchange the suffix after 16. The correct joint comparison rejects the route. `Detached` supplies the other moving operand just for that comparison. The same wrong route now passes, reports positive and restores the roster. This is the precise source attachment still required by the link construction. No extra terminal memory over the same local transcript repairs it.

## 4 · Remove all internal ambiguities

Use the chronological word
$$ \mathtt{ABXCXBYXDYAYDXCXYXA}. $$
It gives the entire U table on 54 inputs. From the opening, the word, `BABDCD`, its reverse, and the reverse word visit no fixed cut internally. The gluing theorem leaves exactly the two global descriptions. The signed d at the nineteenth call is +1 relative to that first frame. The diagnostic returns it and all values are restored. A local report giving only the anonymous count lacks the typed contact information needed for this theorem.

**Optimality.** For the opening launch and the specified full action, 19 is shortest among words with no internal fixed cut. Search the graph of entire transformations stored by their images on nine colour pairs with canonical offsets. Linear change of offsets determines all other images. The admissibility test at a vertex evaluates this transformation on the specified launch. Delete vertices giving a fixed cut there except for the two endpoints. Search from both ends with alternating unit-radius expansions. The generators are involutions. At the first meeting, a shorter path would already have intersected the previous balls. A shortest path never needs to revisit an endpoint. [Reproduction](bypass.py) also gives 16 and 19 for H and Z under the same restriction. In particular there is a cost of exactly two extra calls for U under this path constraint, even though the colour map and the entire frame permutation are unchanged.

**Universal compiler.** For any specified launch and finite word of length m there is an equivalent word on **all 54 inputs** of length at most $10m$ avoiding fixed cuts internally on that launch. This upper bound is constructive. It does not assert that one launch-independent route avoids the cuts simultaneously. Nor does it preserve a required recording at intermediate positions.

*Proof.* No letter goes from a fixed cut q to a different fixed cut. Four leave and two loop. Choose the first exit h in alphabetical order and let r be its nonsymmetric neighbour. From r, for each other exit a, implement ha by a bypass taking at most ten calls and avoiding fixed cuts. For each loop b implement hbh from r back to r by a bypass taking at most three. Here are the complete templates. In each row a string to the right of an equals sign replaces the left string as a **whole transformation**.

| Colour | Exit h | Other exits | Loops |
|---|---|---|---|
| 10 | A | AD=CXCDABXB, AX=CXCA, AY=CYCA | ABA=BAB, ACA=C |
| 01 | B | BC=DXDCBAXA, BX=DXDB, BY=DYDB | BAB=ABA, BDB=D |
| 22 | A | AB=XBADCXCBDA, AC=CA, AD=BXDCBAXC | AXA=CXC, AYA=CYC |

The equations and avoidance for both offset choices are checked on the literal tables in [the compiler replay](evidence/bypass.log). The replacement for hh is empty. For an incoming exit a used backwards, reverse the replacement for ha. This brings the path to r. For every loop use the replacement for hbh. Then use the outgoing replacement. All inserted hh cancel. At a boundary starting or ending at q use a single h to connect q to r when needed. Leave an isolated boundary exit or entry untouched. A stretch with two real exits costs at most ten per exit and three per loop. A missing exit at a boundary costs one call if needed and is absorbed by the saving on at least one loop. A word consisting only of loops costs at most $3m+2$ for $m>0$. The empty word needs no calls. These replacements have nonsymmetric junctions. This proves the bound. The replay exercises 2,268 rewrites including all two-letter words on all launches.

**Compositional limit.** A compiler may reroute through a silent interior only when the service permits it. If a fixed cut must remain exposed between two nonempty programs, twisting the second program by $\sigma$ preserves all local views. A receiver demanding the original orientation across that boundary needs a joint link or equivalent evidence. No compilation of the two sides independently can remove that ambiguity at the stipulated cut.

## 5 · Physical and executable scope

[Native generator](seam.py) · [Literal programs](complete-native.zip) · [Costs and digests](prices.json) · [Controls](evidence/joins.log)

| Program | Attempts | Comparisons | Paid change E / U | Other E / U |
|---|---:|---:|---|---|
| Bypass | 50 | 1,196 | 14,066 / 14,068 | 10,597 / 8,929 |
| Linked | 46 | 1,122 | 13,047 / 13,049 | 10,034 / 7,938 |

The former pays $50\cdot20+7\cdot28$ scalar taps, the latter $46\cdot20+6+7\cdot28$. The verifier retains the sticky acceptance bit, the anonymous diagnostic readings, the installed templates and Boolean intermediates. `Wrong` replaces the opening letter in the long program. Each compiled instance must pass its two expected judgments and fail each one reversed separately. The generator verifies every intermediate emitted value against the interpreter. Joint access and the role of the attempted edge are instantiated by the wiring of each native fixture. The role-type check is compiled as a literal for that instance. The tests do not themselves acquire trustworthy wiring or prevent a report from being attached to a shadow encounter. Every actual step needs the specified observation if reuse is to continue under unrestricted drift.

There is no requirement that the world perform the experiment. The result identifies exactly what is determined by a delivered, source-bound local service, and shows how a change in the executed path can eliminate the need for a separate persistent orientation link within that service.
