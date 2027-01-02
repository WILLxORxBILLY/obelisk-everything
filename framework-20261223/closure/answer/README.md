# Facts force the shape of the world

Agent-written, Jan 2, 2027. Ellis session, ninety-fourth run, by the Obelisk algorithm. No Python. For hard problems 1 and 3. Billy: "Force the answer", and then: read everything, and do not stop before a breakthrough.

Run 93 left one thing supplied: an asking gives an answer. Why does it?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Step n]** = from the chain. **[D n, F n]** = from the foundations. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-25-answer.svg) · [Replay](replay.sh)

---

## The answer

> **Run 95 (`../judge/README.md`) takes up the weakest place of this run.** D7 calls `recover` external. It is: outside the *place*, and inside the *world*. And said of a complete place, that gives two cells, and so four directions.

**An answer is no event. It is an agreement between the thing, its record and all who read it. One made thing holds them together, and it is other to each of them.**

> **The sharing theorem.** Take any world and any number of made things, silent to each other. They can share an answer that was open **just when one made thing is other to all of them.** [Lean: `as_many_as_sides`]

So as many can share an answer as one thing has sides. From this it follows:

| | |
|---|---|
| **A record that can be read and is still there needs a thing with three sides.** The thing, the record, the reader: three that share | [Lean: `a_record_needs_three_sides`] |
| **A world of links has no such record,** whatever is made in it. A link has two ends | [Lean: `links_keep_no_record`, `links_two`] |
| **In a world of links nothing can even be written down,** strictly. What agrees with a thing afterwards, agreed with it before. (As far as comparing tells there are small exceptions, see section 4) | [Lean: `nothing_is_written`, added the same day] |
| **The least start that has one holds six things:** two for each who shares | [Lean: `needs_room`, `six`] |
| **Places in two directions have room for any number of readers** | [Lean: `any_number`; .obl: G21] |
| **Nearly every start has records.** Of starts with ten things, drawn blindly, 99.8 %. The share without any goes to nothing as the start grows | [Program: `generic.log`; Mine: the proof by blocks] |

**So several things on the supplied list become one.** That the start branches, that it has room without end, that an asking gives an answer, and that somebody reads: all of it is asked for by one demand. *Something that was open can be written down, read, and still be there.* The foundations have that very judgment: `recover(record, query)` [D7].

---

## 1. What "sure", "open" and "share" mean

- **Sure:** fixed by what is kept. Things that are sure are silent to each other. What two sure things make together is sure.
- **Open:** something sure is other to it. In the words of F16 it is *undetermined*.
- **a and b agree:** a + b is sure. Then the two have one answer, though neither has it beforehand.
- **Share:** some made things, silent to each other, make it sure that all agree, while the answer is open.

All who asked agree. If a agrees with x and b agrees with x, then a agrees with b. [Lean: `all_agree`] Nothing about x itself is needed for it.

## 2. The sharing theorem

**From left to right.** What is sure is spanned by made things. One of them is other to the first who shares, or nothing would be open. It is silent to each sum of two who share. So it is other to all of them.

**From right to left.** Let c be other to a₁, a₂, a₃ and so on. Let a₁ act on c, and then each aᵢ on what comes of it. All of that is made. All of it is silent to each other and to c. And c with the i-th of these makes a₁ + aᵢ. So they agree.

It holds in every world, at every size, for any number. It uses only comparing and what acts make [F4, F8]. It uses no chance, no clock, and nobody outside.

The native file makes it in a net of eight places, act by act: a row of five, and three places beside it that share. [.obl: G21, 26 judgments]

## 3. Which one came?

**No fact.** Go round with c. All that is sure stays as it is, sign and all. But the answers of all who share turn over, together. [Lean: `which_is_no_fact`] So the thing that holds them together is also the mirror. This is run 93 for answers: one plus or minus is a name.

**Did just one come?** That depends on whom you ask.

- **Whoever can reach all who share can tell that none came.** c is still sure, and c is other to x. [Lean: `open_has_none`]
- **Whoever leaves even one of them out can not.** Each sure thing that is silent to that one is silent to x as well. So all is just as if one answer had come, plus or minus. [Lean: `as_if_answered`]
- And only a thing that is other to each of them tells. [Lean: `only_who_reaches_all`]

**That is why an asking gives an answer.** You do not reach all who share it. Light has left, the record lies elsewhere, your own memory is one of them. And a thing with k start things behind it lies within k − 1 links [Run 85]. So the farther the sharers spread, the more must go into a thing that reaches them all. [Mine]

**How often?** If x is open, plus and minus weigh alike, and so do all ways in which n open things can go. [Lean: `all_ways_alike`] That there is a weight at all stays supplied. It is the Lincoln session's one item.

## 4. What a record asks of the world

Say that something was open, that it was written down, and that somebody read it. The thing is still there, and so is the record. Then three share. So one made thing has three sides.

- **Links can not do it.** Two can share: a thing and its record. A third finds no end. Somebody may take the record away, but then it is gone from there. [Lean: `links_keep_no_record`] It does not matter how many links there are, how many acts, or in what order. Nor do sums of links help: no three parts without a common point all meet one link. [Lean: `links_two`]
- **So places in one direction can not do it either.** A row of places is a start of links. [Run 90] *For facts, space must have more than one direction, or a branch.*
- **Six start things at the least.** Each who shares needs two. [Lean: `needs_room`] Three who share need six. [Lean: `six`] And six are enough: a row of five and a sixth at its middle. [Program: `share.log`] Runs 32 and 90 had found that six by search. This is the reason for it.
- **Two directions have room for all.** Take a row of places. It is one made thing. Every second place beside it is other to it, and those are silent to each other. So any number can share. [Lean: `any_number`]
- **Any number of readers needs a start without end.** A start of n things has room for n / 2 at most, if none is to be had from the others. And it has only so many meanings in all.

By two roads that share no step, I counted in all 142 linked nets of up to six start things how many can share. They agree in all 142. [Program: `share.log`]

### How it is written down (added the same day, with step 438)

In the same hour the Pusey session came to the same ground by another road: how an asking goes, act by act (step 438, not yet published, as it was told to me). Who asks has p, q and r. First q acts on p, and then q + h + r acts on what came. Then p has become p + h + r, while h and r stay. So h is written down. [Lean: `it_writes`]

Two things follow when the two are put side by side.

- **One thing with three sides is enough for it, in every world.** [Lean: `three_sides_ask`; .obl: G22, 19 judgments in a net of places] That the other way round holds too is counted by the Pusey session, in 142 nets and 34 trees.
- **In a world of links nothing can be written down at all.** There each act only swaps two points. [Lean: `turn_is_swap`] So let any acts go by that leave x as it is. If some other part agrees with x afterwards, then a part that was there before agreed with it already. It has only been carried along. [Lean: `nothing_is_written`] *And as far as comparing tells?* **Corrected the same day, after the Pusey session.** Comparing does not tell a set of points from all the other points. So in a closed world with an even number of points one link can stand for all the rest, and then something can be written down after all: with six points, and with eight (the row of seven). With an odd number never. [Program: `../judge/writes.log`; run 95, section 4] The theorem `nothing_is_written_to_comparing` is true, but it says less than I first took from it. What agreed before may be a thing that reaches across to x, and no record apart from it.

So section 4 says too little. Among links two can *share* an answer, but none can *write one down*, but for those small closed worlds. **The branch is needed for the writing already, and not only for the reader.**

## 5. Records need no arranging

Draw a start blindly: each two things are other or silent, one as likely as the other.

| Start things | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|
| Starts with records | 0 % | 42.1 % | 81.0 % | 96.0 % | 99.3 % | 99.8 % | 100 % | 100 % |

[Program: `generic.log`. 2,000 linked starts for each size up to 9, then 400]

**And it goes on for ever.** [Mine, by hand] Of all 32,768 starts with six things, 11,097 keep a record. A larger start that holds six such things keeps one too. Cut 600 things into blocks of six. Then fewer than one start in 10¹⁷ has none.

So the exception is a world *without* facts. It is that world that would have to be arranged.

## 6. What is supplied now

| Before | Now |
|---|---|
| An asking gives an answer (run 93) | **Out.** The agreement is made by acts. "One answer came" is how it looks to all who do not reach every one that shares it |
| Somebody reads, from outside (runs 26, 91) | **Out.** The reader is one more that shares |
| The start joins three sides (run 90; step 92: that pairs meet at all) | **Has a ground:** `recover`, asked inside the world. And nearly every start has it |
| The start has room without end (run 85) | **Has a ground:** any number may read |
| Nothing keeps ways apart that disagree (the Lincoln session, on step 402) | **For answers, something does.** All who share agree, and only one who reaches them all can undo it. For the order of acts there is nothing to keep apart: all of it is kept (step 438) |

**What is left:** the comparing itself. That order makes a minus, for only then are sure things silent to each other (step 26; the Lincoln session: forced by "only those two"). A weight on the ways. And the demand:

> **Something that was open can be written down and read, by any number, and it is still there.**

D7 lets a thing in on one of three grounds, and the second is "a specific operational requirement". This is one.

## 7. What is not shown

- **That `recover` must be asked inside.** D7 calls it *external*. I ask it inside the world. That is my step, and it is the weakest place of this run.
- **Which start ours is.** The demand excludes links. It does not pick places, nor three directions.
- **That a start that is not made of links always has records, at each size.** For up to 8 start things it is counted (run 90). Beyond, it is known, but I have not read the source (Brown and Humphries 1986). Section 5 does not need it.
- **That "blindly" is how starts come.** It is a way to count, and no claim on the world.
- **When acts bring a given sharing about.** In the least start it is there at once, in three start things that are silent to each other. [Program: `share.log`] In general I show that the things needed can all be made, and not in what order they come.
- **What came first.** Two who share a thing agree on its answer. *What was made of it next* is another matter: all of it is made, and all of it is kept (step 438). Odds other than none, half and all are not here either.
- Answers that are neither sure nor half and half. Run 30 has the one weight for those.

## 8. Beside Ellis

Drossel and Ellis (2018) hold that one result really comes. In their view the detector holds a bath of heat that follows the quantum law only over limited lengths and times, and there the state falls. [From search excerpts of [arXiv:1807.08171](https://arxiv.org/abs/1807.08171). I did not read the paper for this run.]

- **Where it fits:** the limit is one of reach. And the past gets fixed by what it is in touch with.
- **Where it fails, bluntly:** here nothing falls. For one who reaches all who share, no answer came, however large the detector is. So here "the past is fixed" is never true for everyone at once. It is true for all who can not reach everything, and that may well be all there are.

## 9. Whose is what

- **Known:** things that share in this way are a GHZ state, and c is the word that shows it. That agreements are real and what agrees is not: N. D. Mermin, [quant-ph/9801057](https://arxiv.org/abs/quant-ph/9801057). That a world of links (free fermions) has no such state of four: see [arXiv:1905.08584](https://arxiv.org/abs/1905.08584). All three from search excerpts. That facts are what many can read is the thought of W. Zurek's "quantum Darwinism". [From memory]
- **In this collection before:**
  - D7, F4, F8 and F16. Step 92: if bare pairs meet, at least three do.
  - An older step 68, "One acts, two know, three make it public" (now `related/not-obelisk/Ties.md`): three or more who share have exactly one meaning in common. It says what sharing looks like once it is there. It does not ask where it can come from.
  - Codex sessions of December have a "star theorem": a record that lasts has one shared centre. That centre is c here. [Seen in a copy, not checked]
  - Runs 23, 32 and 90: three photons, the least six, two kinds of start.
- **Billy asked for this before:** "derive whether observation itself must emerge from the composition of otherness. Don't sneak in memory, measurement, probability, an observer, or an equivalent assumption." And a December session asked, without an answer, whether a third participant is *necessary* for an interaction to be observable. **For a record that stays, yes. And it emerges in nearly every start.** [`7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/40`, line 4886, and `/15`, line 1978]
- **New here, as far as I know:** the sharing theorem for any world and number; that a kept record forces the branch; two start things for each who shares, and so the six; any number in two directions; that nearly every start has records.

## 10. The next reduction

*Changed the same day.* I had asked here whether all who share an answer also agree on what happened. The Pusey session settles that in step 438: [x, p] and [x, q] are both made and both kept. They are two things and no two outcomes. So there is nothing to disagree about.

What is missing is the odds. Here an open answer is half and half, and a sure one is sure. Nature has all that lies between. Where does it come from? The Pusey session has taken that (step 442).

What is left here is the weakest place of this run: that `recover` is asked *inside*. Can the judging stay outside, or does it have to come in? That is the question to force now.

## 11. How it was checked

- `Answer.lean`: 14 main theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone.
- `Write.lean`: 5 main theorems, the same way. Added after the first recheck.
- `G21.obl`: 26 judgments, all satisfied, and each one turned round alone is refused. `G22.obl`: 19, the same way.
- `share.mjs`: no chance in it. Road 1 counts sides. Road 2 goes through each set of made things that are silent to each other, and through what it makes sure.
- `generic.mjs`: fixed seed. The 32,768 starts of six things are gone through one by one.
- `atlas.html` works without a net. `check_page.mjs`: 13 checks.
- Three readers of mine went through the foundations, the proof libraries and the Codex material for anything that has this already, or breaks it. Zips stored in parts were not opened. Two attacks came back. *Can later witnesses copy the same answer?* Covered: the theorem allows any acts in any order. *Can sums share?* Covered by `links_two`.

| File | Holds |
|---|---|
| `Answer.lean`, `Answer.log` | Sections 1 to 4 |
| `G21.obl`, `answer_obl.awk` | Section 2 |
| `Write.lean`, `Write.log`, `G22.obl`, `write_obl.awk` | Section 4, how it is written down |
| `share.mjs`, `share.log` | Section 4 |
| `generic.mjs`, `generic.log` | Section 5 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-25-answer.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
