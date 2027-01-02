# When does otherness force a return?

[Replay in 3D](replay.html) · [Three-name obstruction](witness.html) · [Silent question](index.html) · [Lean verification](check.log) · [Portable run](portable.log)

**A bare symmetric distinction does not force return. Two laws stated entirely in disagreement bits do force observable return.** Under the previous Obelisk premise that every finite experiment fits some reference start, just one of those laws remains to be checked. It is both necessary and sufficient.

Start in [Replay](replay.html) and try X Z twice. The three coordinates are second changes in XZX, ZYZ and YXY. The path is

$$000 \xrightarrow{X} 101 \xrightarrow{Z} 011 \xrightarrow{X} 110 \xrightarrow{Z} 000.$$

The counter advances from 0 to 4. Select **Rival start**. All experiments individually fit Obelisk, but the starting profile is 100. It never occurs again.

## The Replay Theorem

[Definitions](Triangle.lean#L11) · [Increment](Triangle.lean#L53) · [Identical replay](Triangle.lean#L106) · [Reverse order](Triangle.lean#L112)

Use an arbitrary deterministic instrument. Each question reads a bit and updates the state. Hidden states and questions can be infinite. The same question names can be used again. A history $u$ is a finite list of questions from one fixed starting condition. Two states count as **observably equal** when every continuation gives the same sequence of adjacent disagreement bits. **Exact return** additionally requires the same internal state.

After any history $u$, ask $i,j,i$. For answers $a,b,c$ keep the two changes

$$A_u(i,j)=a\oplus b,\qquad C_u(i,j)=b\oplus c.$$

The change of the outside answers is $E_u(i,j)=A_u(i,j)\oplus C_u(i,j)$. All three quantities are unchanged by flipping all the answer labels. The proof needs two testable identities.

1. **Stable outer change.** Each ordered pair has the same outside change after every history, $E_u(i,j)=E(i,j)$.
2. **Binary difference.** At every history and for all ordered triples, including repeats,
   $$C_u(i,j)\oplus C_u(j,k)=C_u(i,k).$$

The second identity says exactly that there are bits $b_u(i)$ with $C_u(i,j)=b_u(i)\oplus b_u(j)$. To see this, choose an anchor $r$ and set $b_u(i)=C_u(r,i)$. An empty question set is vacuous. No answer labels or reference states are used to find these bits. This condition goes beyond symmetry and a zero diagonal. Three mutual differences are impossible for binary answers.

**Proof.** The second change in $i,j,i$ is the first change in $j,i$ after asking $i$. Therefore $C_u(i,j)=A_{ui}(j,i)$. Substitute the stable outer change to obtain

$$C_{ui}(j,i)=C_u(i,j)\oplus E(j,i).$$

Take the XOR of this equation for $j$ and $k$. Binary difference at $u$ and $ui$ gives

$$\boxed{C_{ui}(j,k)=C_u(j,k)\oplus E(j,i)\oplus E(k,i).}$$

The contribution of $i$ has lost all dependence on the current state. Repeating a word contributes each bit twice. It cancels. This restores $C$, hence $A=E\oplus C$. Every continuation follows the same update equation, so **every future disagreement record is restored**. Only changes wholly within the continuation are compared.

For every history $u$ and every finite word $w$, the histories $uww$ and $u$ have the same observable future. The second pass may use the same order, reverse order or any permutation. More generally, two histories with the same question counts modulo two have the same observable future. No question has been assumed invertible. No old state needs to be supplied as a question.

The hypotheses compare alternatives from the same history. They require a well-defined response for each continuation. An isolated anonymous bit or a pool of unrelated trials does not supply that link. Testing a finite selection of histories alone cannot establish either universal identity.

## The Triangle Criterion Theorem

[Transfer of the outer law](Fit.lean#L30) · [Native Obelisk equivalence](Fit.lean#L74) · [Original common-representative proof](input/Return.lean#L88)

The earlier question was how to pass from a **possibly different** reference start for every experiment to **one** start for all experiments. Keep exactly the premise

$$\forall w\ \exists p_w,\qquad \text{changes from the hidden start on }w
=\text{changes from }p_w\text{ on }w.$$

The reference reads $\chi_B(i,p)$ and updates by $p\mapsto p\oplus i$. Its outer change is $\chi_B(i,j)$, independent of $p$. Its second change is $\chi_B(i,p)\oplus\chi_B(j,p)$. Apply the premise to each history followed by $i,j,i$. This supplies the stable outer change even if the fitting reference changes from trial to trial. The second changes across different trials may still conflict.

Under this premise the following four statements are equivalent.

- The second changes obey the binary triangle identity after every history.
- Every experiment has some continuation restoring the original observable future.
- One reference start explains all experiments.
- Repeating each experiment in the same order restores the original observable future.

The first implies the last by the Replay Theorem. Replay supplies a return. A return lets us concatenate tests eliminating failing reference candidates, using only the finite closed **reference** pool. The resulting common start supplies the triangle identities everywhere. [Observable elimination](Record.lean#L72)

There is no size bound on the instrument. The reference has four charges in the native specialization. The general replay proof uses no reference at all. The equivalence also works for a general finite closed reference pool with stable outer changes common to the pool and binary second changes at all its states, as formalized for a reference with these identities everywhere. X, Z and Y suffice as the question menu in the native case. No zero question is required.

## The Independent Laws Theorem

[Two counterexamples](Against.lean) · [Try the rival](replay.html)

| Retained law | Missing law | Failure |
|---|---|---|
| Binary second changes | Stable outer change | At a Boolean state $s$, asking $q$ reads and sets $q\land s$. Every second change is zero. From true, asking false destroys the possibility of ever seeing the initial change on true, false. |
| Stable outer change | Binary second changes | A fresh entry mimics the X reference on X-first words and the 0 reference on the others. It then stays in the usual charge system. XZX has second change 1 and ZXZ has second change 0. The entry cannot be restored even observably. |

Both machines immediately repeat the answer to the question just asked. The second machine satisfies the per-experiment fit premise at every length. Outside that premise, the two laws are sufficient together and neither can simply be dropped. Some other returning systems can violate them.

## The Third Witness Theorem

[Rotate all eight tables](witness.html) · [General alternative](Witness.lean#L47) · [Sharp example](Witness.lean#L80)

Now interpret otherness in its bare relational sense. Let $D$ be symmetric with $D(p,p)=0$. Give the names **any** legal moves. If a path from $p$ to $t$ has no path back, then at least one of the following holds.

- Some third name $r$ distinguishes them, $r\ne p,t$ and $D(r,p)\ne D(r,t)$.
- Exchanging $p$ and $t$ preserves the entire table but sends a legal move on the route to a forbidden move.

In the absence of a third witness the transposition preserves every comparison. Apply it to the whole path. Its image starts at $t$ and ends at $p$. If every step were still legal we would have a return. This proof uses no symmetry assumption on the moves. If they do respect all table symmetries, the second possibility disappears.

**Three names suffice** for the first failure. Let the sole positive pair be X and Z, with 0 isolated. Write $N(p)=\{r:D(r,p)=1\}$. Move to the question only when its set strictly contains the current set. From 0, asking X moves to X because $\varnothing\subsetneq\{Z\}$. Every future move preserves Z as a member, so 0 is lost. The adjacent change in 0,Z permanently switches from 0 to 1. Every table symmetry is respected and questions immediately repeat their answers. This is a counterexample to unconditional return with no hidden memory.

## The Deletion Theorem

[Partial experiments](Deletion.lean#L11) · [Legal restoration](Deletion.lean#L78) · [Local failure witness](Deletion.lean#L91)

Initially a question may be unavailable and its effect may be any state. Supply the following consistency law for a rule defined on comparison tables. Keep only the participants in an encounter, give them arbitrary fresh names, apply the rule there and translate the result back. Availability and outcome must agree with the full table. This is an extra restriction on what a rule can consult.

On the isolated two names, exchanging their roles leaves the comparison table unchanged. The rule must consistently decline the encounter, keep the current state or adopt the questioned name. A move that changes state therefore makes the old name a legal next question and asking it goes back. If the state stays put, repeating that encounter is legal. A legal run of length $n$ admits a legal return of length $n$. Failure implies that at some encounter in the actual run one orientation fails this restriction test. The ambient system may have any size. Even a menu allowing only positive comparisons satisfies the law when it adopts the questioned name.

## The Two-Endpoint Return Theorem

[Syntax and reduction](Terms.lean) · [Previous common-representative result](Terms.lean#L68)

Build a rule from the current state and question using arbitrary nested comparisons and selections between subexpressions. There are no additional names, hidden registers or quantified variables. By induction every such rule chooses between its two inputs according to the one bit $D(p,q)$. When the old name is available, $F_p(F_q(p))=p$. If the first step moved, symmetry gives the same decision in the other order. If it stayed put the two inputs now coincide. Even overwriting the state by the question meets this conclusion.

## The Question Access Theorem

[Exact criterion](Access.lean#L53)

Let the permitted questions name an arbitrary subset of states. In the two-endpoint language, a start admits exact return after every experiment **if and only if** every question fixes it or its name is available as a question. Once displaced, an absent name can never reappear because all outputs are current or supplied names. For an available name, the one-step rule restores the earlier states in reverse order. Existence by itself gives no method for finding an erased name.

## The Uniform Inverse Theorem

[Quantifier order](Uniform.lean)

A single restoring word for all start states after each word is equivalent to having realizable two-sided inverses. In the two-endpoint language only the identity update permits this. A genuine change merges the old start with the questioned name. The Replay Theorem supplies a uniform return for the observable future, which can coexist with such hidden loss.

## The Silent Question Theorem

[Run X, 0, Z](index.html) · [All-length agreement](Neutral.lean) · [Reduction to inclusion](Boundary.lean)

Use the native table $D(q,p)=1$ exactly for distinct nonzero names. Both rules read the bit first. One adopts the question on zero and otherwise stays put. The other adds the test that some row must give a one for the question before it can be adopted. This extra test may consult the whole table. Both rules merge 0 and X when asked X. They agree on all answers and terminal states of every experiment restricted to X, Z and Y, from every start.

| From 0 | After X, 0 | Answers to X, 0, Z | Adjacent changes |
|---|---|---|---|
| Compare the two participants | 0 | 000 | 00 |
| Consult another row | X forever | 001 | 01 |

No shorter trial from 0 separates them. The zero question always reads zero. Removing it prevents even the first rule from returning to 0 after X. The table is shared with the native reference, while these update rules are separate examples. They are not claimed to match the nine-question data.

## The Neighborhood Inclusion Theorem

[Inclusion and permanent detector](Third.lean)

For the rule adopting $q$ exactly when $N(p)$ is strictly contained in $N(q)$, exact and observable return at $p$ are each equivalent to maximality of $N(p)$ under inclusion. A newly gained $r$ persists. Testing the old name and then $r$ gives a changed disagreement bit after **every** attempted restoration. On the native table this rule equals the rule consulting another row above.

## The Growing Neighborhood Theorem

[Infinite 3D example](growth.html) · [Symmetries and successor](Growth.lean) · [Same table with two outputs](Boundary.lean)

Take names $L_i,R_j$ for integer indices. Opposite sides are other exactly when $i+j\geq0$. Same-side comparisons vanish. Opposite shifts of the indices and a swap of sides carry any point to any other. Nevertheless the table has strictly growing neighborhoods. Inclusion alone identifies the next larger set with no set between. The viewer advances to that successor on a yes. The inclusion rule above instead advances when asked a strict enlargement. For each rule every start has an escape that cannot be repaired, even in all future disagreements. Neither construction depends on a hidden clock or preferred origin.

## The One-Question Return Theorem

[Try a merge](names.html) · [Proof](Names.lean)

If otherness is ordinary inequality of the entire states, and the family of experiments is closed under every renaming, any actual move between distinct states supplies a move between every ordered pair of distinct states. Rename the source and target. At most one question then suffices to return from anywhere reached. The returning question can depend on the start. The renaming law is a premise about the menu of experiments.

## The Order Obstruction Theorem

[Equivalence for arbitrary question menus](Order.lean)

Require the family of experiments to respect all table symmetries. Relabeling a question must transport its effects and answers uniformly over the states. Every such system admits exact return from every state if and only if there is no nonempty strict partial order invariant under all symmetries of the table. One-way reachability produces such an order. Conversely, an invariant order can be implemented using questions indexed by pairs of names. The converse permits arbitrary menus.

## The Row Criterion Theorem

[Restricted menus](Rows.lean)

When only the table rows can be asked and immediate answer repetition is required, a proposed move from $p$ to $r$ under $q$ is realizable exactly when $D(q,p)=D(q,r)$ and every symmetry fixing $q,p$ fixes $r$. Universal return fails precisely when an invariant strict order contains such a possible move.

## The Finite Symmetry Theorem

[Optional finite case](Finite.lean)

For a finite table and arbitrary symmetry-respecting menus, universal return is equivalent to transitivity of the symmetry action. The growing-neighborhood example shows why the finite qualifier matters here. This result is independent of the replay proof.

## The Ordered Drift Theorem

[Integer counterexample](Drift.lean)

For ordinary inequality on the integers, fix the asked integer and advance every other integer to its successor in the complement. Each map is a bijection and repeats the answer. Two distinct questions in sequence force strict progress. The allowed moves cannot return, even observably. This rule uses an orientation of the integers that breaks full renaming symmetry.

## The Silent State Theorem

[Native comparison](Silent.lean)

The v6 shift and a rule erasing the state to zero on any zero answer both preserve immediate answers and respect the same table symmetries. XZY restores every start for the shift and erases every start for the second rule. Active two-question disagreement tests still separate all states of the erasing system.

## The Permanent Record Theorem

[Exact and observable criteria](Record.lean)

A start admits return exactly when no yes-or-no fact preserved once true can switch from false to true along a run from that start. If some reached point cannot return, take the fact of being reachable from that point. For observable return, restrict to facts depending only on the complete future change profile. Such a fact need not be computable or identifiable by one finite test.

## The Unread Clock Theorem

[Adaptive experiments and hidden states](Clock.lean) · [Watch the counter](replay.html)

Attach an unread counter incremented by every question. Every answer is identical to the original for every finite experiment, including adaptive choices. No nonempty word can restore the exact full state. One unread flag already suffices to lose the initial state. Even bijective hidden updates can drift if the counter is integer-valued. Exact physical return cannot be inferred from these observations alone.

## The Finite Horizon Theorem

[Extend the earlier nine-question experiment](horizon.html) · [Proof for any finite horizon](Horizon.lean)

For any $N\geq2$, run a reference instrument for $N$ questions and then repeat its last answer forever. Every word of length at most $N$ has exactly the same raw answers as before. If some two-question change was possible at the start, no observable return is possible after the timer expires. Immediate answer repetition is preserved when the original has it. The viewer offers sample horizons 2 through 18.

## Scope and verification

These results concern deterministic records with known question order. No distribution of hidden starts, quantum probability law, physical reset, complexity assumption or computational cost bound is inferred. The geometric disagreement probability from independent preparations is a different observable. The starting relational definition and the prior return lemma are in the workspace at ../otherness/OTHERNESS.md and ../change-question/Return.lean. A copy of the latter is included in [input](input/Return.lean).

Run the following in this directory with Lean 4.36.0 and Python 3.

~~~sh
./check.sh --portable
~~~

The [portable log](portable.log) covers 21 research modules plus two inputs. The [native log](check.log) covers those 21 plus the earlier return lemma and imports the built Obelisk v6 refinement table. The native command is ./check.sh /path/to/obelisk-v6 in the original workspace layout. It also compares the earlier return lemma and the eight [portable definitions](input/Native.lean) against their workspace sources. The driver treats Lean warnings as errors, rejects proof holes and additional declarations of axioms, and checks 178 reported dependencies against the standard Lean axioms.

[Independent checks](verify.py) enumerate every deterministic two-question machine with one to three states. Of 46,916, the 3,820 satisfying both laws globally pass the replay checks. Among machines satisfying just one law, 912 with stable outer changes alone and 6,604 with binary second changes alone fail even a one-question replay. These counts use all states for each hypothesis. The theorem needs only histories from the selected start. Other controls cover 1,099 symmetric irreflexive tables through five labeled states and 118,096 active-only runs through length nine.

All six viewers work offline. Drag to turn, use the sliders to zoom and export vector figures. The [optional reader tests](test-reader.cjs) use Node, Playwright and Chromium. Run node test-reader.cjs to check the pages. PW_PATH and CHROMIUM may point to a local installation, and ART=prints regenerates the exports. [Browser checks](reader.log) cover widths from 320 to 1440 pixels and 29,520 replay examples. The diagrams display selected models of the theorems.

| Experiment | Interactive | Full page at 7,920 px wide | Vector |
|---|---|---|---|
| Identical replay | [Open](replay.html) | [PNG](prints/replay.png) | [Closed path](prints/replay.svg) · [Rival start](prints/entry.svg) |
| Third witness | [Open](witness.html) | [PNG](prints/witness.png) | [SVG](prints/witness.svg) |
| Silent question | [Open](index.html) | [PNG](prints/index.png) | [Step two](prints/step-2.svg) · [Step three](prints/step-3.svg) · [8K PNG](prints/step-3.png) |
| Renaming | [Open](names.html) | [PNG](prints/names.png) | [SVG](prints/names.svg) |
| Growth | [Open](growth.html) | [PNG](prints/growth.png) | [SVG](prints/growth.svg) |
| Hidden memory | [Open](horizon.html) | [PNG](prints/horizon.png) | [SVG](prints/horizon.svg) |
