# Audit of mid/CLAIMS.md: the findings against the midnight foundation (Jan 1, 2027 UTC)

`Link.lean` compiles with exit 0, and `replay.py` gives the numbers as said. All six theorems are right. Own check, coded apart: `midnight48.py`, `AuditMidnight.lean` (3 results, no `sorry`, standard axioms). `Pick.obl` was read and not rerun.

**In one line: the findings stand. Three of them need a fairer sentence before they are sent, and one can be made stronger.**

## What the text says itself, and should be granted
- Section 1, "Not assumed: a clock, ... a selector, a preferred order". So its "never" is for a reader who knows no order rule. Part 9 does not repeat that, and part 8 brings D7's tie-break in.
- Section 5 begins: "**If** a send must be certified productive before it is made". So the text says that the deadlock hangs on that demand. And it says of a redundant send that "the runtime commits [it] silently". It does not draw the line to P4.
- Section 3.7 says "over all 81 supports", and the label [exhaustive] means "of the stated finite model". But part 9 is one part of a theorem for P1 to P5, and it does not name its model. Part 7 does name its model.
- The code calls W2 "transported refusal", and the text counts "attempts" and not sends. So W2 can mean: a redundant attempt bounces and is not committed. That is a meaning the code does not use, but grant it.

## Claim by claim
**1. Right.** The family needs that the reader knows that it agrees with the other side. It can not know that. It makes no difference for "never": a larger family still has the partner that forces everything.

**2. Right, with one limit that must be said.** The rule gives nothing before the other side has sent. Of the 2,544 cases none is among the 432 in which A has seen no send of B (848 of 2,032 after one, 1,696 of 2,672 after two or more). So under the demand of section 5 nobody can make the first send, and the deadlock stays, rule or no rule. The reading of D7 is possible, but it is not the text's: there the tie-break is among productive sends, which a side can not see. Yours is the one that a side can follow. It is consistent that A knows B's rule and not B's support. With questions that depend on each other, `least_tells` holds for the moment of B's send. Later answers may make B force q1 without A seeing it.

**3. Right.** Same labels as theirs. No other labels do better: a label with one act that is right for all it covers can be replaced by that act (`any_cover`), and "stop" is always needed. The general form is `labels_iff`. The rank formula follows from it with known linear algebra, and is computed here; say so. Add: part 9's "Both for every q it forces and has not yet exchanged" fails for the same reason. It is "Isn't" for a question that follows from what has crossed (`redundant_iff`).

**4. Right, and stronger** (`even_with_replies`): let every reply of W2 be told. Still some other side, for whom all replies are the same, forces everything. So W2 never lets A certify a send. It too only drops the demand. At most 4 sends holds always: each question crosses once. A uses only its link record, which the text gives it. Say what the bit does buy: the sender learns afterwards if its send was new.

**5. Right.** W1 is P4 without the "If". Two things stay supplied: that they send at all, and that each goes on until all it forces has crossed.
*Where they do not agree:* A does not know it. Then a refused question never crosses, and the play would repeat it for ever. Let a refused question count as done: in the runtime's model all 4,160 such pairs end, each in one end, with at most 4 sends. In general the end hangs on the order (part 7).

**6. Right.** "Forced" stays once it is so, "productive" does not. That is why the one can be shown. Call it a likeness, not a theorem.

## One more break, seen on the way
Section 5 and section 7, item 3: "for an unmet obligation: one bit". The obligation there is to force all four questions. At the forced end one question is open in 864 agreeing pairs, two in 216, three in 24, four in 1. So 241 of the 1,105 unmet pairs need two to four bits.
Smaller: part 5 leaves out the case that both sides are free. If a = b on all open cases, b becomes forced, and it is neither of the two.

## Wording to send
- **2:** "'Never' holds as long as no order rule is known, as your section 1 has it. Say so in part 9. With a known rule A can be sure after B has sent, never before. So it does not lift the deadlock."
- **3:** "The count is right for questions that do not depend on each other, as in the runtime. Part 9 is stated for any bank."
- **4:** "The reply is not read in own_past.py, and it can not certify anything. What ends the play is that no question is sent twice."
- **5:** "Your own 'If' makes the deadlock. By P4 redundant sends are there. So W1 takes the 'If' back, and W2 does the same."
