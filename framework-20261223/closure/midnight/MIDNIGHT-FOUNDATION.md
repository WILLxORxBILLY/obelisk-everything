# The midnight foundation, restored: one theorem for direction, sovereignty, message and link, covers and causal games

Agent-written by the framework session, Jan 1, 2027. Branch `claude/obelisk-framework-walkthrough`. Lane 9 of
`new/joint-acquisition-frontier/NEXT-TEN-RESTORED-FRONTIERS-20270101.md` (branch `research/joint-acquisition-frontier-20261231`,
commit `e45d68db6`). Billy's words for the lane: "Restore the midnight foundation, including Force Logic as a foundation and not
just a consequence of record preservation."

Status labels used below:
- **[Lean]**: proved in `lean/MidnightLink.lean` (Lean 4.15.0, Mathlib v4.15.0, standard axioms only, no `sorry`; checked here).
- **[native]**: a judgment in `obl/`, run by the collected `obelisk-lang`; each judgment is refused when it is turned round alone.
- **[exhaustive]**: my own enumeration of the stated finite model, with the script and its log in this folder.
- **[written]**: a proof in this text only.
- **[source]**: stated in the quoted source and not rechecked here.
- **[mine]**: my reading.

## 0. Sources used, with pins

| Item | Pin | What it gives |
|---|---|---|
| The midnight foundation | `1-obl-language/20261222-repo-obelisk-obl-foundations/conversation/main.md`, message 8233, Dec 21, 00:40:38 UTC, lines 3270 to 3990 | the direction theorem, the minimum records, the 6,561-pair table, the open question on selection |
| Force Logic | same file, lines 2706 to 2741 (section IV) and lines 1496 to 1775 of `implementation.md` | four-way Force is unique; "**Force Logic is indispensable.** It supplies the semantics of inference." (`main.md`, line 1645) |
| Sovereignty | same file, lines 1786 to 1886 | "An expression's sovereignty over itself does not give it sovereignty over another expression." (line 1884) |
| The runtime | `house-29203/network/sovereign/Runtime.md` (same repo folder), line 11; `Admission.obl` | "An attempted restriction with empty support is refused." "Asking a question, sending an answer or recording a conjecture leaves support unchanged." `commit = change(change(change(allowed,shared),forced),accepts)` |
| Message and link | `obl-20261223/DERIVATION.md`, steps 12 and 20, branch `claude/obl-language-walkthrough` at `45883b4f5` (sibling, agent-written) | "Force decides which one a meeting is." (line 304) |
| Covers | `algorithm-20261223/ALGORITHM.md` at `4e55549d`, §4.1 step 2c, Drive item 5 (`drive:WITNESS-TO-AUTONOMY §2`) | "exact single answer admits a partition, shared legal choice can require a cover" |
| The forcing chain | same file, §1.20 | the algebra words are forced once a comparison separates; tables, dynamics, menus and weights stay supplied |
| Selection | `sources/spec/D7/text.md`, line 39 | "Selection must be a total function of the agent's record with a fixed, specified tie-break." |
| Force, Unknown | `sources/spec/F16/text.md`, lines 13 and 32 to 33 | Unknown "is a property of the checker" |
| Own past, sure of | `new/sure-of/` at Lincoln `4130f6902` (`Inside.lean`, `AuditInside.lean`) | from what a thing holds, "in step" can never be found wrong, found right, or made unlikely |
| Places | `closure/place/` at Ellis `1ffa33aad`, narrowed at `5f7378763` | a place needs room in the start; far is the least number of joining acts |
| What one past reads | `checks/turok/obl/Common_13_Past.obl` at Turok `6c61a28cd` | pasts of 5 to 7 things; at most one twin pair, always of round 1 |
| Framework head | this branch at `39a4cf3a1` | the audit sections 13 to 15 this report builds on |

## 1. Declared premises

Every premise below is used, and each is named where it is used. Nothing else is assumed.

| Name | Premise | Where it comes from | Status |
|---|---|---|---|
| P1 | A finite set X of cases and a finite bank Q of binary questions | F12 (`case`, `read`) | supplied, as in every formulation |
| P2 | An expression holds a nonempty support U, the cases still open to it | Runtime line 11; DERIVATION step 12 | supplied: it is the expression's state |
| P3 | Force on U is F16's four-way answer; K(U) is the set of questions forced on U | F16; midnight section VI | F16 |
| P4 | A send from S to R on q commits when S forces q to v and R accepts v (some open case answers v). The link is shared and the operator is allowed. | `Admission.obl` | `allowed` is supplied (the room capability); `shared` is a fact about the ports |
| P5 | A committed send restricts R to q = v and leaves S unchanged | Runtime line 11 | the runtime |
| P6 | A meeting writes `other(a, b)` across the port | DERIVATION step 20 | sibling derivation |

**Not assumed:** a clock, a rate, a weight or probability, that acts happen at the same time, a selector, a preferred order,
a new primitive, Euclidean or Hilbert structure. A run is a set of committed sends, built one send at a time. Nothing says when
a send happens, only which sends can follow which.

## 2. The common theorem

**Theorem (Force on a shared link).** Let two sovereign expressions hold supports A and B over one shared link (P1 to P5).

1. **Force is the foundation.** Record preservation (F15) is Force read at every record value: a record preserves q exactly
   when no value is Free. Force at one value is not a function of preservation. **[Lean]** `preserves_iff_no_free`,
   `ForceNotPreservation.both_fail`, `force_differs`.
2. **Direction.** A send gives a new answer exactly on the questions the sender forces and the receiver does not:
   productive(S to R, q) iff q in K(S) and q not in K(R). New answers go one way only iff one forced-question set strictly
   contains the other. **[Lean]** `productive_iff`, `one_way_iff`. **[exhaustive]** 0 exceptions in 6,561 pairs.
   **[native]** `M1_direction.obl`.
3. **Sovereignty.** A send never adds a case to the receiver, never changes the sender, and removes exactly what the
   receiver's own reading of q would remove. So a sender supplies only a reply to the receiver's own question.
   **[Lean]** `sovereign`.
4. **Refusal is disagreement.** If the supports share a case, no send is ever refused. A send is refused exactly when the
   receiver forces the opposite answer. **[Lean]** `accepted_of_common`, `refused_iff`. **[exhaustive]** 0 refusals in the
   2,401 agreeing pairs; every refusal is of that form. **[native]** `M1`.
5. **Message or link: Force decides.** In the meeting b becomes `other(a, b)`. If side 1 is forced, side 2's question stays
   forced or free as before (a message). If side 1 is free and side 2 is forced, side 2 becomes free and only the joint
   question is forced (a link). **[Lean]** `meeting_message`, `meeting_link`. **[native]** `M2_message_link.obl`. A third
   case (added after the Lincoln session's audit): if both sides are free, side 2 ends forced exactly when `other(a, b)` was
   already forced, for instance a = b on every open case. Then the meeting turns an existing link into a forced answer, which
   is neither a message nor a new link **[written: b2 is `other(a, b)` itself]**.
6. **The shared link's end is forced; the act is not.** If the supports share a case, every committable send stays
   committable after any other sends. Any run after which every committable send is committed is the least fixed point of
   the send operator, whatever its order. Every run of productive sends that cannot go on ends in the same two supports.
   The least fixed point is the greatest jointly feasible set of local continuations, and some run attains it.
   **[Lean]** `avail_mono`, `maximal_run_eq_lfp`, `maximal_runs_agree`, `productive_end`, `exists_maximal_run`,
   `greatest_feasible`. **[exhaustive]** 2,401 of 2,401 agreeing pairs of the runtime; 58,975 of 58,975 over every support on
   three bits. In 1,888 of the 2,401 runtime pairs there are two or more productive first sends. So a unique forced end is
   not a unique act.
7. **Without a common case the order decides.** Then two sends can disable each other, and the end depends on the order.
   **[Lean]** `Disagree.q0_then_q1`, `q1_then_q0`, `ends_differ` (decided). **[exhaustive]** over three bits, 5,504 of the
   6,050 disagreeing pairs. In the runtime's own model (product supports, coordinate questions): 0 of 4,160.
8. **Lawful selection is a cover.** A selector that uses the record and k extra labels exists iff every record class is
   covered by k sets, each with a permitted act common to its cases. If two acts are permitted throughout, two different
   lawful selectors exist; choosing one is D7's "fixed, specified tie-break", a supplied choice. **[Lean]**
   `selector_iff_cover`, `two_lawful`.
9. **The own-past reader and the global reader part at the first move.** For a reader that knows no rule on who sends what
   (scope made explicit after the Lincoln session's audit), an expression can never certify from its own support and the
   link record that a send is productive. Its Force on "send q is productive" is never Is, for any bank, since some partner
   forces everything (`new/midnight-audit/`, `Link.never_sure`). It is Isn't for what is settled by what has crossed
   (`redundant_iff`), and Both for the rest. The global reader needs no labels. Lawful (productive) selection from the own past
   needs, in general, one more than the least number of questions that, together with what has crossed, settle all that A
   forces (`labels_iff`). For a bank of parity questions this is (rank of what A forces) − (rank of what has crossed) + 1,
   checked on all 1,537 states over three bits with seven parities. For the runtime's questions, where no answer settles
   another, it is (forced, not yet exchanged) + 1. The rank form is not general: on three cases with the questions "is it 0?"
   and "is it 1?", an A sure of case 0 needs 2 labels, not 3 (the Lincoln session's counterexample; checked here by my own
   enumeration). **[exhaustive]** `own_past.py`, items 1 and 2, for the runtime; `new/midnight-audit/replay.py`, item 3,
   for the general bank. **[native]** `M3_own_past_select.obl`. If the reader does know an order rule (whoever sends, sends
   the least question it forces that has not crossed), it can be sure in 2,544 of 5,136 cases, but never before the other
   side has sent: 0 of 432 (`least_tells`).

**What the theorem joins [mine].** The midnight result (strict containment decides direction) is part 2. Sovereignty is part 3.
"Message vs shared link" is part 5: the same Force that decides direction decides whether a meeting is a message or a link.
Permissible-action covers are part 8. The recursive causal game is parts 6, 7 and 9: which sends can follow which, played by
sovereign expressions that each read their own past. The one structure under all five is a monotone closure on supports,
whose least fixed point is the shared link's forced end. It is order-free exactly where the supports agree.

## 3. Proofs and evidence, part by part

### 3.1 Force is the foundation (part 1)

The charter says the midnight correction "placed Force Logic itself in the foundation, even when words admit more primitive
reductions" (`RESTORED-FOUNDATIONAL-CHARTER-20270101.md`). The two directions are not alike. F16 says "`R ⊢ q` iff no retained
value r is Undetermined" (quoted in ALGORITHM.md §1.2). So F15 follows from F16. The converse fails: on three cases with
q = (1, 0, 1), the record (1, 1, 1) and the record (1, 0, 0) both fail to preserve q, yet Force at the value 1 is Free for the
first and Forced true for the second (**[Lean]**, decided). So Force at one value carries what preservation forgets.
Direction (part 2) uses exactly this extra content: it needs K(A), the set of questions forced at A's one value, not a verdict
on a record.

### 3.2 Direction, sovereignty, refusal (parts 2 to 4)

The midnight proof is in prose (`main.md`, sections V and VI, lines 3582 to 3759). **[Lean]** `productive_iff` proves its core for any case type
and any question type. **[exhaustive]** `link_model.py` reproduces the midnight section VIII table exactly from the rule
(control): under the existing transfer rule "neither 81, A->B only 544, B->A only 544, both 5392"; requiring a new answer
"neither 625, A->B only 1776, B->A only 1776, both 2384" (`link_model.log`, item 1; the source table is `main.md`, lines 3836
to 3842).

### 3.3 Message and link (part 5)

In bits: after `b2 = other(a, b)`, if a is constant on the support, b2 is constant iff b is. If a is free and b is constant,
b2 is free and `other(a, b2) = b` is constant. **[native]** `M2` shows both in one file (support s = 0 is a message, s = 1 is
a link): `prove force(s, 0, other(b2, b), 1)` (side 2's new column is its old one shifted by the sent answer) against
`refute force(s, 1, other(b2, b), 0)` and `refute force(s, 1, other(b2, b), 1)` (no such shift exists in a link).

### 3.4 The forced end (part 6)

**[written]** Fix a common case x0. Every committed send carries ask(q, x0). Let avail(C) be the sends committable after the
set C of sends. Supports only shrink, and they keep x0, so a question forced once stays forced: avail is monotone. Let L be
the least fixed point of avail. Each send of a run is in avail of the run so far, which is inside avail(L) = L; so every run
lies inside L. A run C with avail(C) inside C is a pre-fixed point, so L is inside C. Hence C = L. If a run of productive
sends stops, every committable send is redundant; adding all of them changes no support, so the supports are those of L.
**[Lean]** all of this, for any case type and any question type (`productive_end` needs no finiteness; `exists_maximal_run`
needs finitely many questions).

**The recursive causal game, by intervention.** The runtime defines intervention as omission: "The intervention view omits each
attempted event and replays the later requests without adapting them" (Runtime.md). **[exhaustive]** Over the 2,401 agreeing
runtime pairs, forbid one send that is committable at the forced end and play every other productive send to the end: the end
changes for 5,488 such sends and not for 10,976 (`link_model.log`, item 7). So a send is causally necessary exactly when no
other route carries its answer; the forced end does not depend on the order, but it does depend on which sends are possible.

### 3.5 The order-dependent countermodel (part 7)

A = {0} forces q0 = q1 = 0. B = {1, 2}, with case 1 answering (0, 1) and case 2 answering (1, 0). Sending q0 first leaves B =
{1}, and then q1 is refused. Sending q1 first leaves B = {2}, and then q0 is refused. **[Lean]** decided. This is the one place
where order is a real choice: it needs disagreement. Over three bits with parity questions, 5,504 of the 6,050 disagreeing
pairs depend on the order (`link_general.log`). In the runtime's own model (product supports, coordinate questions) none do
(0 of 4,160, `link_model.log`, item 4).

### 3.6 Backreaction (compare part 6)

The charter asks to keep "the receiver's backreaction". In the algorithm's first sense, "a write changes later admissibility"
(ALGORITHM.md §1.14). A received answer does change which sends are productive later. It can turn the direction round:
over three bits, in 7,140 of the 14,924 pairs where only A could give a new answer (`reversal_check.log`).

**Proposition (backreaction needs a product).** If the receiver's support is affine (a subcube, or a coset carrying parity
links), one received answer never turns the direction round. **[written]** For an affine support V = x + W the forced parities
are W⊥. After q = v the support is x' + (W ∩ q⊥), whose forced parities are W⊥ + span(q) = span(K(B) and q). Before the send
K(B) was inside K(A), and K(A) contains q; forced parities of any support are closed under `other`; so the new set is still
inside K(A). **[exhaustive]** 0 of 190 subcube receivers, 0 of 112 affine receivers that are not subcubes, 7,140 of 14,924
receivers that are not affine (`reversal_check.log`). So the receiver acts back on the direction only through a `change`
(a product). In the runtime, where supports are products of observed coordinates, it never does (`link_model.log`, item 6).

### 3.7 Covers and the own past (parts 8 and 9)

`selector_iff_cover` is algorithm §4.1 step 2c made exact: a lawful selector from a record plus k labels exists iff each
record class has a k-cover whose pieces share a permitted act. F24 is the case where each case has one permitted act (then
the cover number is the number of distinct answers behind one record value; ALGORITHM.md §1.19 row 2 proves that alphabet
form in Lean).

For the link, the permitted acts of A are its productive sends, which depend on B. The own-past reader of A knows its support
and the link record H (the questions exchanged so far), and no rule on who sends what. Its partner family is every profile that
shares a case with A and agrees with H; the Lincoln session's audit confirms this is what A can be sure of under that scope
(`new/midnight-audit/`, joint 1). **[exhaustive]** over all 81 runtime supports and all link records (2,500 checks): Force on
"send q is productive" is Both for every q in K(A) not yet exchanged, Isn't for exchanged q, and never Is. The least number of
labels for lawful selection is exactly (forced, not yet exchanged) + 1 in every one of 625 states: 81 need 1, 216 need 2, 216
need 3, 96 need 4, 16 need 5 (`own_past.log`, item 2). These two statements use that the runtime's questions are independent.
For a general bank, "exchanged" must read "settled by what has crossed" (`redundant_iff`), and the label count is one more than
the least number of questions that, with what has crossed, settle all that A forces (`labels_iff`). For parity questions that
is (rank of what A forces) − (rank of what has crossed) + 1; over three bits with seven parities the runtime formula would be
too high in 1,212 of 1,537 states (Lincoln's program, run here). The rank form does not hold for every bank: with the questions
"is it 0?" and "is it 1?" on three cases, 2 labels suffice where the rank gives 3. So the own past and the global reader part at the very first move,
and the gap is counted exactly.

## 4. What own-past counts can and cannot determine (register world)

The charter asks for "Ellis/Lincoln own-past vs global clock/reader/measure" and the lane asks how own-past ring and geometric
counts bear on action, time and measure. **[exhaustive]** `register_reader.py`, in the bare frame of Turok's Common_13 (start
x, y; every act of two things that are other, both orders, each once; things to depth 3: 2, 4, 12 and 92). Two lawful orders
make the same things: R, in step, and S, a fixed-seed shuffle of ready acts.

| Question | Answer | Evidence |
|---|---|---|
| Where do the two readers part? | At depth 1 for 48 of the 80 things of depth 3; at depth 2 for the 32 whose past holds the depth-1 twin pair | item 1; matches Common_13's count of pasts holding a twin pair |
| Time: does a thing's own past fix when it was made? | No. The same thing, with the same past, is made when a different number of things exist in 79 of 80 cases | item 2 |
| Measure: does the own past fix the experienced share? | It fixes its own share (the same in both orders). It does not fix the global share at its making, which differs in 80 of 80 | item 3 |
| Does the ring count fix the share? | No: 4 different own-past shares occur with no twin pair, 2 with one; one share occurs with both counts | item 4 |
| Action: does the own past fix what happens next? | It fixes the meanings the thing can join (by F18's comparison). It does not fix which partners exist: the count differs in 79 of 80 | item 5 |
| Geometry (Ellis run 85: far is the least number of joining acts) | Of 1,136 pairs inside one past, 144 are farther inside the past than in the world, and 704 are not joined inside the past at all | item 6 |

This agrees with the rechecked results it rests on. Lincoln: from what a thing holds, "in step" can never be found wrong,
found right, or made unlikely (`Inside.in_step_never`, `both_ways`, `AuditInside.same_things_either_way`). Turok: no held
comparison reads the order sign, and the pick and the share do not fix each other. Ellis: places need room in the start, and
pieces come with the size of a region, not with depth.

**What the own past does fix [mine, from the above]:** its own depth, its own share, and the order of its own making (which
twin it holds). **What it cannot fix:** the moment, the global share, or the next act. Those are exactly the items parts 6 to
9 price: the next act is not forced (part 6), selecting it lawfully costs labels (parts 8 and 9), and in disagreement the order
even changes the end (part 7).

## 5. Deadlock against completion: the weakest added condition

**Global completion never deadlocks in agreement [Lean + exhaustive].** If K(A) and K(B) differ, some send is productive (part
2) and accepted (part 4), so a run can always go on until K(A) = K(B). The forced end is then reached (part 6).

**An obligation can fail at the forced end.** Let the obligation be that both expressions derive the rule (force all four
questions). It is met at the forced end in 1,296 of the 2,401 agreeing runtime pairs (`own_past.log`, item 5). In the rest no
send can close the open questions: the link has given all it can. **Repair [corrected after the Lincoln session's audit].** At
the end 864 pairs have one open question, 216 two, 24 three and 1 four (`own_past.log`, item 7). On each open question the
joint support still answers both ways. With one open question, the archived `Boundary.oneBit` (proved in Lean for every type,
ALGORITHM.md §1.19 row 94) says a one-bit addition works exactly when it is the open question itself, up to complement. With k
open questions of the runtime (independent coordinates), the repair is F24's K over them, 2^k distinct rows, so k bits. So one bit is too few in 241 of the
1,105 unmet cases. The content of the repair is forced (the open questions themselves); who supplies it is not.

**Local play from the own past does not deadlock [corrected after the Lincoln session's audit].** My first version said it
did, and that one of two added conditions was needed. That was wrong. The deadlock came from a demand I added, that a send
must first be certified productive. P4 makes no such demand. Under P4 as it stands:
- each side may send any question it forces (a redundant send is committed and changes nothing; the runtime says "Repetition
  records another occurrence even if nothing further is learned"). Sending every forced question again and again reaches the
  forced end in all 2,401 agreeing pairs, in at most 16 sends;
- better, each side sends each forced question that has not crossed the link yet, by its own link record, and reads no reply.
  All 2,401 agreeing pairs reach the forced end, in every order, in at most 4 sends (`own_past.log`, item 4; the Lincoln
  session, `local_play_ends`, 111,393 runs).
- A reply such as "already forced" could not certify anything even if it were read: with every reply told, some partner with
  the same replies forces everything (`AuditMidnight.even_with_replies`). My first script did not read such a reply either.

So neither of my two conditions is needed, and neither follows from "each two once". What is still supplied is that the
expressions send at all, and go on. In Lincoln's sorts (audit 16a) that is of the kind no thing can find wrong.

**Comparison with the original refusal and backreaction results [mine].**
- The runtime's refusal ("An attempted restriction with empty support is refused") carries the disagreement bit, not the
  productivity bit. By part 4 it never fires in agreement. A redundant send is committed silently, and that silence is what
  lets local play end without any test.
- Backreaction in sense 1 (a write changes later admissibility) is what local play runs on: each received answer enlarges the
  receiver's K and so its later sends. By §3.6 this can turn the direction round only through a product; in the runtime it
  never does.
- "Already forced" is something that is there, so it could be shown; "productive" says that something is missing, and that
  never shows from inside (the Lincoln session's remark; a likeness to its rounds, not a theorem).
- The archived Direction-Probe theorem (ALGORITHM.md, "The exact statements behind items 1, 3 and 8") says complete present
  data reads the direction only if all enabled actions share it, and a record repairs it exactly when it separates enabled
  actions of different direction. Part 9 is that theorem for the own-past reader of a link, with the separating record
  counted: (forced, not yet exchanged) + 1 labels.

## 6. The 32-word dictionary and the recorded discrepancies, reconciled without changing the canon

Nothing here edits a canonical file. For each recorded disagreement the table gives the readings and the one this report uses.

| Item | Recorded readings | Source | Reading used here |
|---|---|---|---|
| Force names | Is, Isn't, Both, Neither (Dec 21); Forced true, Forced false, Undetermined, Infeasible (F16); `ForcedTrue`, `ForcedFalse`, `Free`, `Infeasible` (dictionary word 20) | ALGORITHM.md contradiction 1; §1.2 | F16's meaning with the built names: Forced0, Forced1, Free, Infeasible. The profile names of F5 are not identified with them ("the names must not be identified", `mp-peer-005`) |
| Unknown | F16: a checker status under a budget; "Status is a five-valued result {..., Unknown}" in the same file; the dictionary calls a budget-capped result `Undetermined` | F16 lines 13, 32 to 33; DICTIONARY.md §1 item 6; contradiction 2 | Unknown is a checker event, never a fifth answer. Every run here is exhaustive, so Unknown never occurs. Free is never written Unknown |
| Minimum repair | frozen supplement ⌈log₂ K⌉ (F24, `covers`); re-encoding; fewest probes from a menu (Core); the register keeps only the coarsest record | ALGORITHM.md §1.4, contradiction 3 | Two repairs are computed and named. Lawful selection: the label count of a cover (part 8), which is F24's K when each case has one permitted act. Obligation: the one-bit `Boundary.oneBit` repair (§5) |
| Least collision order | Rust `covers` (first index, then second) against v8 and Core (arrival scan) | contradiction 4 | Not needed: no witness order is reported here, only verdicts, which agree across engines |
| The constant 1 | available (D5) or assumed (F4, F17) | contradiction 5 | Declared where used: the native files use an all-one column (`unit`) as data, not as a derived constant |
| 31 or 32 words, `model` | Billy ordered `model` out; the built dictionary keeps 32 words with it; the blueprint keeps it as file scope | contradiction 8; DICTIONARY.md §4 | The 32 built words. `model` is used only as file scope, as the reader needs it to open a file (ALGORITHM.md §4.2) |
| Is a selector needed? | "No selector is needed above the expressions" (sibling) against "the firing is supplied" | contradiction 13 | Both, made exact: the state fixes which sends can happen and the forced end (part 6); it does not fix which send happens (parts 6, 8, 9). D7's tie-break is the supplied item |
| `produce` price | 0 in the dictionary; Billy ruled 1 on Dec 30 | contradiction 18 | Not used here |

The words used in the native files are all dictionary words: `model`, `case`, `read`, `other`, `change`, `covers`, `force`,
`prove`, `refute`. No retired token is used.

## 7. The four sections (algorithm §4.1, step 8)

1. **What is forced.** Direction of new answers from forced-question sets; that a send is a reply to the receiver's own
   question; refusal exactly at disagreement; message or link from the sender's Force; the shared link's end, whatever the
   order, when the supports agree; the greatest jointly feasible set of continuations (the least fixed point). Smallest
   premises: P1 to P5 (P6 for part 5). Certificates: the Lean theorems, the native judgments, the exhaustive logs.
2. **What is supplied.** The room capability (`allowed`); the cases and questions (P1); the supports (P2); which productive
   send comes next (part 6: 1,888 of 2,401 runtime pairs have two or more); D7's tie-break for it (part 8); in disagreement,
   the order itself (part 7); that the expressions send at all and go on (§5); for an unmet obligation, the open questions
   themselves, one bit each (§5). Collision witnesses: `Disagree` for the order; `M1`'s `refute covers([fA], prodAB)`
   for the own past; the obligation failures in `own_past.log`, item 5.
3. **The minimum repair.** For lawful selection from the own past: one more than the least number of questions that, with what
   has crossed, settle all that A forces (`labels_iff`). For the runtime's questions this is (forced, not yet exchanged) + 1,
   attained and necessary in all 625 runtime states (`own_past.log`, item 2); for parity questions it is (rank of what A
   forces) − (rank of what has crossed) + 1, in all 1,537 three-bit parity states (`new/midnight-audit/`). For an unmet
   obligation: one bit for each open question (F24's K; with one open question, `Boundary.oneBit`). For the order in disagreement: at least one bit separating the two ends (the countermodel
   has exactly two ends).
4. **The next irreducible reduction.** The theorem leaves this implication open: for all sovereign expressions and all
   supports, if K(A) and K(B) are incomparable, does some property of the two constructions, and not a supplied tie-break, fix
   which productive send is enacted next? The midnight answer left the same question ("When several distinctions can be
   supplied, does the expression's existing construction force which one is enacted next, or is the complete collection of
   available interactions itself the required result?", `main.md`, line 3976). Part 6 answers its second half in full: the
   complete collection, and its end, are forced. *Its first half is now answered* (`closure/symmetry/SYMMETRY-LAW.md`, and the
   Lincoln session's `new/who-acts/`): a property of the constructions fixes the next send just when one productive send is
   kept by every symmetry of the state. Under the runtime's full symmetry (768 maps) that is 1,136 of the 2,320 agreeing
   states with a productive send, and 704 of the 1,232 whose sure sets are incomparable; the other 528 need a supplied name
   (with the sides named: 704 forced, 432 a law's choice of side, 96 a name). This needs the weaker reading of decision 3;
   under P2 only "all of it" is left.

## 8. Adversarial controls

- The rule reproduces the midnight 6,561-pair table exactly, in both forms (`link_model.log`, item 1).
- Every native judgment is refused when turned round alone (29 of 29).
- Order-independence is tested against its own failure: it holds in all 2,401 and 58,975 agreeing pairs, and fails, as
  part 7 says it must be able to, in 5,504 disagreeing pairs over three bits.
- The backreaction proposition is tested on all three receiver classes, including the two where it must give 0.
- The own-past count is checked on every support and every link record, not on a sample.
- The register test uses two different lawful orders that provably make the same things, so any difference is order, not
  content.
- The Lean file prints the axioms of all 22 theorems; none uses `sorryAx`.
- An independent native model of part 6 (the Turok session, `checks/turok/obl/Common_16_Forced.obl`, at `1275fa7e5`;
  rechecked here: 15 judgments satisfied, each refused when turned round alone; its generator `gen18.py` rebuilds it byte for
  byte). 19,970 cases, each one run of productive sends in one order: every run of the runtime pairs with two or more first
  sends, the three-bit pairs with no common case, and the `Disagree` model as the control. It proves that in agreement the
  end is forced and the first send is free (8,544 of 12,480 runs start elsewhere), that in the runtime's disagreements the
  end is forced too, and that over three bits and in `Disagree` the end is free.
- An independent audit (the Lincoln session, `new/midnight-audit/`, draft pull request 13, replay ALL PASS here: `Link.lean`
  6 and `AuditMidnight.lean` 3 theorems, `Pick.obl` 4 judgments, its program) broke three claims of the first version: the
  local deadlock and its two conditions (§5), the one-bit repair of an unmet obligation (§5, §7), and the generality of part
  9's label count. It also added the both-free case of part 5. All four are corrected above. It found nothing against parts 1
  to 4 and 6 to 8, without searching them.

## 9. Replay

`bash replay.sh` from this folder, with `OBL` set to the collected `obelisk-lang`, and optionally `LEAN_BIN` and `MATHPROJ` for
the Lean file. It reruns every script against its log, regenerates the native files and the plates byte for byte, runs every
native judgment with the flip test, compiles the Lean file, checks the page in a browser if Playwright is present, and checks
`SHA256SUMS`.

## 10. Files

- `link_model.py`, `link_model.log`: the runtime, exhaustively (parts 2, 4, 6, 7; the section VIII control; intervention).
- `link_general.py`, `link_general.log`; `reversal_check.py`, `reversal_check.log`: every support on three bits (parts 6, 7;
  §3.6).
- `own_past.py`, `own_past.log`: the own past, lawful selection, deadlock and completion (part 9, §5).
- `register_reader.py`, `register_reader.log`: the register world (§4).
- `lean/MidnightLink.lean`, `lean/MidnightLink.log`: 22 theorems.
- `gen_obl.py`, `obl/M1_direction.obl`, `obl/M2_message_link.obl`, `obl/M3_own_past_select.obl`: 29 native judgments.
- `plates.py`, `PLATE-1-direction.svg` to `PLATE-4-own-past.svg`; `atlas.html`, `check_page.cjs`: the page.
- `replay.sh`, `SHA256SUMS`.
