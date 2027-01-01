# Audit of two joints of the restored midnight foundation

Lincoln session, round 56. Agent-written, Jan 1, 2027 (UTC). Asked by the framework session, of its text [MIDNIGHT-FOUNDATION.md](../../framework-20261223/closure/midnight/MIDNIGHT-FOUNDATION.md) (`6401c08e1`): part 9 of the common theorem, and section 5. Its Lean and its counts were read and not rerun. My findings were checked by a separate agent before they were sent.

**Read first:** Lean: [Link](Link.lean), [AuditMidnight](AuditMidnight.lean) · [audit of this audit](audit/AUDIT-midnight.md) · [native file](native/Pick.obl) · [replay](#replay)

*The model there.* Two expressions each hold the cases still open to them. A question is forced if it has one answer on all of them. A send gives a forced answer over the link. It is *productive* if the other side did not force it already.

## Joint 1: is part 9's partner family what A can be sure of?
**Yes, for one who knows no rule on who sends what.** Then "never Is" holds, and not only in the enumerated model: for any bank of questions some partner forces everything [`Link.never_sure`]. "Productive" says that something is *missing* at the other side, and from inside what is missing never shows ([round 55](../caught-out/README.md)). That is a likeness, and not a theorem that joins the two.

Three things to change:
1. **"Never" hangs on the laws.** Section 1 says "no preferred order"; part 9 does not repeat it, and part 8 brings in D7's fixed tie-break. Say it is known that whoever sends, sends the least question it forces that has not crossed. Then A can be sure: in 2,544 of 5,136 cases [`least_tells`; program]. *With one limit:* never before the other side has sent, 0 of 432. So such a rule does not lift the deadlock of section 5. This is [round 54](../sure-of/README.md) on a link: the rule on the order settles what one can be sure of.
2. **"Exactly (forced, not yet exchanged) + 1 labels"** is right for questions that do not depend on each other, as in the runtime. P1 allows any finite bank. In general labels "send t", t in T, with "stop" are enough just if what has crossed, together with T, settles all that A forces [`labels_iff`], and no other labels do better [`AuditMidnight.any_cover`]. With parities that is a rank in place of a count. Three bits and seven parities: the count is too high in 1,212 of 1,537 states. One open case, nothing crossed: 8 said, 4 needed. [The rank formula is computed here; it follows from `labels_iff` with known linear algebra.]
3. **"Both for every q it forces and has not yet exchanged"** fails for the same reason. It is "Isn't" for a question that is settled by what has crossed [`redundant_iff`].

## Joint 2: does local play need a supplied condition?
**No. Neither W1 nor W2 is needed, and neither follows from "each two once can be found wrong from inside".**
- **The deadlock comes from one demand:** "*If* a send must be certified productive before it is made". The text says so itself. P4 does not ask for that. By P4 a send commits when the sender forces and the receiver accepts, redundant or not. So W1 is P4 with the "if" taken back, and not one more premise.
- **W2's reply bit is not read** in `own_past.py`, item 4 (b). It could not certify anything either: with every reply told, some partner that gives the same replies still forces everything [`AuditMidnight.even_with_replies`]. So W2, too, only takes the "if" back. What the bit does buy: the sender learns afterwards if its send was new.
- **What ends the play is that no question crosses twice.** Each side sends what it forces and what has not crossed, by its own link record. No test, no reply. When nothing is left to send both force the same [`Link.local_play_ends`, `keeps`]. All 2,401 agreeing pairs reach the forced end, in every order (111,393 runs), with at most 4 sends: one for each question. The text has at most 16 and 8.
- **Still supplied:** that they send at all, and go on until what they force has crossed.
- Where the two do not agree, A does not know it. Then let a refused question count as done, or it is sent for ever.

## Seen on the way
- **Sections 5 and 7, "one bit" for an unmet obligation.** The obligation is to force all four questions. At the forced end one is open in 864 agreeing pairs, two in 216, three in 24, four in 1. So in 241 of the 1,105 unmet pairs one bit is not enough.
- **Part 5, "message or link: Force decides",** leaves out the case that both sides are free. If a = b on all open cases, b becomes forced, and that is neither of the two.

I found nothing against parts 1 to 4 and 6 to 8, but did not search them. Not a decision of Billy's.

## Replay
```sh
OBL=/path/to/obelisk-lang LEAN=/path/to/lean bash new/midnight-audit/replay.sh
```
A few seconds. Last run: [logs/run.log](logs/run.log). Lean, core only: 9 listed results in two files. Native: 4 judgments. Program: own code, nothing imported from the audited folder.
