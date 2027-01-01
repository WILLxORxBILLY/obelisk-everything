# What could anyone inside ever find wrong? Only who may act with whom

Lincoln session, round 55. Agent-written, Jan 1, 2027 (UTC). Billy: "keep going, rigorously, forcibly answer the next open question". The question, over all three hard problems: which of the lines that are put in can anyone inside the world ever test? Audited by a separate agent before it was published.

**Read first:** [plate](plates/five-sorts.svg) · Lean: [Caught](Caught.lean), [AuditCaught](AuditCaught.lean) · [audit](audit/AUDIT-caught.md) · [native file](native/Any.obl) · [replay](#replay)

## Answer
*Evidence from inside* is a thing that is there, with all that went into it. Or some such things together, if those who read compare notes.

1. **From inside one is caught out only by something that is there and should not be. What is missing never shows** [`Caught.only_forbids_things`, `nothing_missing_shows`; with notes: `AuditCaught.notes_forbid_too`].
2. **So if a rule leaves room for all of it, then all that those inside can ever find wrong of it, one or many, is who may act with whom** [`Caught.all_leaves_the_law`, `AuditCaught.just_the_law`]. "All of it", "it goes on", "each two get compared", "in step", going by any other clock, first come first served: none of them adds anything that could be caught [`none_of_these`, `nor_first_come`].
3. **Who may act with whom can be caught, also by one who does not know the start.** All acts behind a thing have to fit one comparison that adds up [`from_any_start`; every start in which comparing adds up: `AuditCaught.every_adding_net`]. So, whatever the start:
   - *nothing ever has behind it x with y, x with z, and x with [y, z]* [`never_the_sum`];
   - nor [u, v] with [v, u], nor a thing with itself [`never_twins`, `never_itself`].

**That is what Obelisk can be caught out on from inside: an act where there must be silence.** It is not one claim but three together: an answer is one bit, comparing adds up, and nothing is other to itself. The first find above, x with y, x with z and x with [y, z], needs only the first two; twins that meet, and a thing with itself, need the third as well. With two bits for an answer, one thing can have x with y, x with z and x with [y, z] behind it [`AuditCaught.two_bits`]. By step 184 the adding up follows from: what [u, v] is to w hangs only on what u and v are to w, the same way everywhere, and the first made thing is new. That others *do* act, and both ways, can not be tested from inside.

Not a decision of Billy's.

## It is a sharp test
With n start items at most n(n − 1)/2 of the acts behind a thing are free. Each further one has to agree with the rest [program].

| In Obelisk, four start items in a row, each thing of that depth with the same chance | Acts behind one | Had to agree |
|---|---|---|
| 4 deep | 10 | 5 |
| 6 deep | 31 | 25 |
| 8 deep | 99 | 93 |
| 10 deep | 300 | 294 |

Against a world where any two different things may act ("blind"), from four start items: after 12 acts there is no fault in 44 of 100 such worlds if each thing is looked at by itself, and in 16 of 100 if all are looked at together. A blind world is the weakest opponent. One in which u acts on v only if u's meaning comes first in some list is never caught, for it only leaves acts out.

## The lines of the three hard problems, by what anyone inside can find out
| | Lines |
|---|---|
| **Some thing can find it wrong** | who may act with whom; who goes first, once a choice is given. And by what is read: "it reads its own past" ([round 53](../twins/README.md)) |
| **It can be found wrong, but it may take two that compare notes** | each two are compared only once [`AuditCaught.once_needs_notes`]; all things fit one start [`start_needs_notes`] |
| **It can be found right, never wrong** | both orders happen (it may take two: `both_orders_needs_notes`); this thing gets made; these two are other |
| **Neither** | all of it [`all_of_it_is_never_seen`, `none_of_these`]; it goes on; in step, and any other rule on the order that leaves all of it possible; one moment for all; makers come first [`makers_first_never_shows`]; each act once; that the start has an end |
| **Not about which things there are** | how much each reader counts; when one looks; that a gap is a count of ring signs; next to is other; how rings of four and six weigh; the identities of lengths; that the sign is read as an outcome |

- Only the theorems cited are in Lean. Where a line has none, its place is by hand.
- *The last sort is not beyond all evidence.* How much each reader counts can be made unlikely by what one thing holds ([round 52](../which-class/README.md)). But any likelihood needs a weight on things, and that is put in.
- *"Leaves room for all of it" is a condition.* Rules that do not can be caught: "it stops after five acts", "each act uses what was made last".
- **Hard problem 2's act between silent things** (step 256) is of its own kind. If it ever left a thing, one could see it, and it would break the one law that can be caught. The control that is supplied there need not leave one.

## What it takes
That one can read how a thing was made (decision 2). By comparing alone one who does not know the start can test no rule on acts that lets nothing happen (round 46, `Audit46.comparing_tests_nothing`).

## What the audit changed
I had "each two only once" and "both orders happen" as things that one thing by itself can always settle; it may take two. I had 48 acts that had to agree, ten deep; it is 294 (my things were drawn from too small a pool; recounted here with other code than the auditor's). I had "comparing adds up" as the one thing that can be caught; it is that, one bit, and nothing other to itself, and only the half that forbids. And step 256 stood as 252.

**Old:** that what can be tested only forbids (round 46, `Happen.a_test_only_forbids`; Alpern and Schneider 1985 for runs); twins never meet (Ellis, run 83); the sum (F8, step 184). **New, as far as we found:** that with room for all of it only who may act with whom is left; that one who does not know the start can test just that the acts behind a thing fit one comparison; the counting of acts that had to agree.

## Replay
```sh
framework-20261223/tools/setup.sh        # once: Lean 4.15.0 and obelisk-lang, in a folder outside the repo
OBL=/path/to/obelisk-lang LEAN=/path/to/lean bash new/caught-out/replay.sh
```
Under a minute. Last run: [logs/run.log](logs/run.log). Lean: 21 listed results in two files. Native: 6 judgments (three start things, all eight ways in which they can be other or silent). Program: every blind thing with up to four or five acts behind it, blind runs, and things of Obelisk by lot.
