# A reading that goes by meanings only, and names nothing, is everything, and flat

Lincoln session, round 53. Agent-written, Jan 1, 2027 (UTC). Two questions of the framework session, on hard problem 3, after [Ellis run 82](../../framework-20261223/closure/rings/README.md) and steps 322 to 330. Audited by a separate agent before it was published.

**Read first:** [plate](plates/readings.svg) · Lean: [Twins](Twins.lean), [AuditTwins](AuditTwins.lean) · [audit](audit/AUDIT-twins.md) · [native file](native/Ring.obl) · [replay](#replay)

*Twins* are [p, q] and [q, p]. *A reading* is a set of things that can be made; here it always has the makers of whatever it has. By run 82 a ring of made things has a sign only for one who holds one twin on each of its links. Who holds both on a link holds the ring as often plus as minus. There is no bend there.

## The two questions
**1. "Must a reading that has the parts of what it has hold both twins of a growing share of pairs?" No.**
- A reading can hold one of each two and leave no two others out [`Twins.a_pick`, any net]. Step 322 had a reading without twins already: a line of acts.
- How many twins a *typical* past holds is another question. It is a count, and by step 326 it does not grow.
- So "a bend needs a reader that is not closed under parts, such as a thread" does not hold. A thread does have the makers of all it has. And it has no ring, so no bend of this kind (step 322).

**2. "Is 'an experience reads its own past' testable?" It can be found wrong by what is read.**
- A past has one thing that all the rest went into. [x, y] and [y, x] and no more are nobody's past [`AuditTwins.not_a_past`].
- *Can one tell from inside that it is only a part?* If a world need only be lawful: no. Each past is all that is made in some lawful world [`Twins.a_past_is_a_world`]. If its acts go by depth, by size, or by the level of step 302: yes. No record of such a world is the past of a thing of two acts or more [`AuditTwins.no_past_goes_by_a_clock`]: the twin of its later maker is missing.
- It is no question about the end. And it is not like "counts by depth", which puts a weight on many who read ([round 52](../which-class/README.md)).

## What does force twins
Say that whether [u, v] is held hangs on what u and v *mean* only, and is the same for any two others. (That is what "what they mean only" and "no names", with the shared turns, give.) Then:
- with one thing made, both twins of all are held [`Twins.by_meaning_all_twins`];
- and the reading is **all** that can be made [`AuditTwins.by_meaning_it_is_all`].

So such a reading has no bend, and it is no part of anything. **To be a part, or to have a ring with a sign, a reading has to go by how things were made, or not treat any two others alike.** A thing's own past does go by how it was made.

The two conditions go together. A way round three (x before y, y before x + y, x + y before x) goes by meanings only and holds no twins; but it does not treat any two others alike [`new/own-past`, `AuditOnce`].

*No names, by itself, forces little.* Let a reading be the same under every renaming of the start items that keeps the comparisons. Then just those twins are forced whose two makers change places under such a renaming [`AuditTwins.no_names_any_net`, `change_places_both`; for one x and one y `Twins.no_names_pick`]. By program, for one x and one y: 2 of 2 made things after round 1, 2 of 6, 6 of 24, 14 of 224 after round 4.

## "In the whole there is no bend"
That rests on [p, q] and [q, p] being two acts (step 132). If each two are compared once, "it goes on" holds all the same, and there is a whole without any twins [`Twins.the_whole_can_be_a_pick`]. Each ring in it has one sign.

**But that bend is put in.** Which sign it is, is the choice of who goes first, and nothing else fixes it: for any two there is another choice, as good, with the other twin, and the same things apart from those made from it [`AuditTwins.the_choice_is_free`]. Over all choices it is as often plus as minus again.

## For the supplied list of hard problem 3
- "An experience reads its own past" gives up "what they mean only" *for the reading*. Billy's hypothesis is about the law of what is done. So this is no breach, but it has to be said. Without it there is no bend to read.
- Which way a link bends for one who reads its own past is a fact of that one (step 330). Here it is the same: the twin that was used is the sign.

Not a decision of Billy's.

## What the audit changed
I had "from inside nothing shows that it is a part" and "own past is not testable". Both are wrong as said, each in its own direction. And I had the bend in the whole without saying that it is then put in by hand. That a reading by meanings is everything, the version for every net, and the clock result are the auditor's.

**Old:** a line of acts without twins or rings (322); twins and rings in typical pasts (326, 330); both twins make a ring even (Ellis, run 82); each two once, for ever, for one x and one y (`Audit48.once_world`) and for other nets by a rule on meanings (`AuditOnce.led_world`). **New, as far as we found:** every such reading is a world; one of each two for any net and any choice; what no names forces, exactly; a reading by meanings is everything; that by a clock no past is the whole.

## Replay
```sh
framework-20261223/tools/setup.sh        # once: Lean 4.15.0 and obelisk-lang, in a folder outside the repo
OBL=/path/to/obelisk-lang LEAN=/path/to/lean bash new/twins/replay.sh
```
Under a minute. Last run: [logs/run.log](logs/run.log). Lean: 14 listed results in two files. Native: 6 judgments (a ring of four links, all sixteen picks).
