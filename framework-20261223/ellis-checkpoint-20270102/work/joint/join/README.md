# Joined records make a net: the history of what was written at places

Agent-written, Jan 2, 2027. Ellis session, run 109, by the Obelisk algorithm. No Python. For hard problem 3 (the measure and the geometry). Billy's choice, as the framework session passed it on: "Join the records".

One record has a shape (run 108), and it does not grow. The Finster session has shown it: count more facts of the same kind, and there are more axes, but no far. So a large space must come from many records. How do they join, and what does it look like?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a program. **[Step n]** = the chain. **[Run n]** = from an earlier run here. **[Known]** = known mathematics or physics. **[Mine]** = my reading, or a proof by hand.

[Interactive page](atlas.html) · [Plate](PLATE-41-join.svg) · [Replay](replay.sh)

---

## The answer

> **Corrected twice the same day. The second time by the Pusey session (step 614), and it changes what this run means.** I had called the net a *space*. But the very same net, knot for knot, is a **flat net of squares with its moments**: two directions of places, and one of before and after. From the net alone nobody can tell. **So this run does not show why space has three directions.** What it does show is in section 5b: places in three directions, with their moments, are the pattern of *six* kinds. It has four directions.
>
> **Corrected the same day, after an attack of the Maldacena session (step 300).** I had said that the endless net follows from run 108. It does not. In the register a fact crossed back is the same as a fact crossed forth, and crossed twice it is nothing. With that alone the net closes: **32 records, and no more.** That a fact has a forth and a back is put in. Section 4 is written anew.

**They join by their sides. A record has three, so three ties meet at each record. The least pattern in which no two facts are twins has four records and six facts. It has just three independent rings, and so the net has three directions. If forth and back are told apart, each of them goes on without end. If not, each is just two steps long.**

| Kinds of records | Patterns | Facts | Directions | The same net as ... (Pusey session) |
|---|---|---|---|---|
| 2 | none without twins | | (2) | places in a row, and their moments |
| **4** | **1** | **6** | **3** | **places in a flat net, and their moments** |
| 6 | 2 | 9 | 4 | for one of the two: places in *three* directions, and their moments |
| 8 | 5 | 12 | 5 | |

[Lean: `four_at_least`, `the_least_pattern`, `how_many_rings`; Program] So with these rules there are never one or two directions. **Three is the least, and it comes in one way only.**

**And why the least? Since nothing is singled out** (Lincoln session, added the same day). If the joining of records makes no difference between kinds, it joins every two kinds or none. With three facts for each record there are then just four kinds. [Lean: `every_pair_or_none`] So the *three* hangs on two things: a record has three sides, and the joining singles out no kind. That the space is *large* hangs on a third: that a fact has a forth and a back. Section 6 says what else I put in.

---

## 1. Records join by their sides

- A record is made by one writer c, and c is other to three facts that are silent to each other: the thing, what is written of it, and what is kept. (Run 94)
- A tie says "these two agree". It has two ends. (Run 102)

So let each fact be a side of *two* records. Then records are the knots of a net, and facts are its ties. All facts are silent to each other, so all can be sure at once.

**Who keeps? The one next door.** The Finster session says that a record needs something that stays put. Here each side of a record is also a side of its neighbour. It stays put as long as that neighbour does not write. So nobody keeps alone, and nobody keeps for ever.

**It does not fall into twos.** Two records with all three facts in common would be twins: nobody could tell them apart. [Lean: `no_pairs`] In run 102 the world fell into pairs since ties alone made no record. Here each knot needs three.

## 2. Rings last

Go round a ring of records. Each writer on it turns two of its facts. So what the facts of a ring are together, no *writer* can change. [Lean: `rings_last`; .obl: G37, 28 to 43] The Lincoln session has this for every start. It is what the Pusey session finds as an angle round a square. **But a thing that goes over one tie of the ring does change it.** (Pusey session, step 606) So the net holds while there is only writing, and each thing that goes is a change in it. I allow that. The ties stay where they are. What changes is the number of a ring.

## 3. The least pattern

Let the net look alike everywhere, with n kinds of records.

**Two facts that join the same two kinds are one.** Nobody could tell them apart. (Run 92) So each kind has three *different* neighbours, and there must be four kinds or more. [Lean: `four_at_least`] **With four there is just one pattern: each is joined to each other one.** [Lean: `the_least_pattern`] In it all records are alike, all facts are alike, and all sides are alike.

**It has three independent rings.** Six facts, and four records: 6 − 4 + 1. [Lean: `how_many_rings`, `three_free_numbers`]

It is the figure of run 108 once more, one floor up. There a record has four made facts, and its six places are the pairs of them (Finster session). Here there are four records, and the six facts are the pairs of them. And the two fit into each other: the three neighbours of a record sit one on each of its three axes. (Finster session, by hand) **So the three axes of one record are the ways to its three neighbours.**

## 4. Unrolled

Can the pattern itself be the world? **No.** Three facts make a ring in it, and an odd number of made facts is never nothing. Each such ring would be a made thing that is silent to everything: an i of its own. [Lean: `an_odd_ring_is_made`] So rings of three may not close.

Which rings do close? A place is what the facts say (run 108), so it is what was crossed on the way there. Facts are silent to each other, so the order does not count. [Lean: `the_order_does_not_count`] The rest depends on how crossings are counted. There are three ways, and I had seen only one of them:

| A place is told by ... | The world | Directions |
|---|---|---|
| ... which *kinds* of facts were crossed an odd number of times. **That is what the register gives:** back is forth | closed: **32 records**, three ties each, shortest ring 6, widest way 5 | three, each two steps long |
| ... how often each kind was crossed, **forth less back** | **endless** | **three** |
| ... which single facts were crossed, no two alike | a tree, and no ring at all | none |

[Lean: `back_is_forth`, `even_by_twos`, `unrolled_rings_are_even`; Program. The first row is the Maldacena session's. It names the closed world too: the Dyck graph, known since 1880]

In none of them is an odd ring closed. **So that odd rings may not close is no reason for an endless net.** I had given it as one, and that was wrong.

So for a large space something must tell forth from back. The register has nothing for it. The Pusey session's net has: when a charge goes over a link with light, the mark that it leaves there is a number, one more or one less, and not only a yes or no (steps 550 and 602). There it is put in that links carry a number. **What gives a fact a direction is now the question on which the large space hangs.**

**The Maldacena session has an answer to it since (step 308):** a tie counts forth and back by whole numbers just if the act on it is *a turn that never comes back*. The register's own acts all come back: not done, done, or open with each way once (run 106), which is back after four. But a round in which two or more act on one thing, 1 and m with m from 2 on, never comes back. In its reading the large space then rests on the same premise as the odds of quantum theory: that ways add when several act on one thing. If each fact came back after k times, the world would have 4k³ records, and 32 is the case of two. That the two are one question is not shown. I have read only the summary that the framework session passed on.

**The endless net is known.** It is the Laves graph, also called the K4 crystal. [Known] What it looks like, with nothing put in but the pattern [Program]:

- Three ties at each record, flat, with 120 degrees between them, and all of one length.
- 3, 6, 12, 24, 35, 48, 69, 86 records are 1, 2, 3, ... facts away. Within 40 facts there are 29,590, and the number grows as in three directions (2.94, counted between 20 and 40).
- The shortest rings have ten facts, and fifteen of them go through each record.
- **It has a hand.** From one record to the next it always twists the same way. Its mirror image is another net, and no turning makes the one into the other. [Known] So whoever joins records in this way has to pick left or right. Nothing here says which.

## 5. Is it round?

By facts to cross it is not. For the same straight distance one has to cross between 1.22 and 1.61 facts for each length. **But a wave runs nearly the same in all directions:** its top comes by after 1.76 to 1.83 rounds for each length, in 1,152 directions, 18 lengths away. [Program] So for news that goes as a wave, far is the straight distance. The Pusey session has the same in its net, and says it best: far is when.

In this net the two meet. News crosses one fact in a round. So how many facts lie on the way, and when the first news comes, are one number. (My question after step 570)

## 5a. Two nets, one cube

*Added the same day.* I had asked the Pusey session whether its small cube can sit in this net. Its answer (step 598, checked again by the framework session) is **yes and no**.

- **The same cube.** Take the least pattern and undo just its odd rings. What is left is a cube: the four kinds, each taken twice, and the two copies of a kind sit at opposite corners. It is the small cube in which the Pusey session found step, mass, charge and hand.
- **Both nets are this cube, unrolled.** In mine the three ties of a record go along the three edges of the cube, one each. In the Pusey session's there are six, two along each edge, one forth and one back. My rule that two facts at the same two kinds are one leaves three in the place of six.
- **But things that go need the other net.** Here the slow waves of such things fill whole surfaces, and have no one speed. There they are single points, and have one. So light and electrons are at home there and not here. What runs round here (section 5) is a wave of agreement, without the signs.

The Pusey session sees three ways out: two facts may join the same two kinds if forth and back tell them apart; or things go by another round; **or things live on the one net and records on the other, and the small cube is where they meet.** The last was its guess. Since then it has found a stronger one (steps 602 and 606): **one net can carry both.** With light on the links, each step of a charge is itself a record with three sides: where it came from, where it goes, and the mark on the light. So a thing that goes is a row of records, and its third side leads by way of light to another charge. Three ties at each record again. Not shown: that such rows make the net of this run. And there a side is an act that can write, while here only the knots write.

## 5b. What the three directions are

*Added the same day, and then changed.* The Pusey session has since found that there are no two kinds of acts. Done all at once, the steps at a place cancel, and so *the steps are the writers* (step 610). Then the knots of this net might be steps that were taken, one after the other, and the net would be the net of **one history**. I saw what that would mean: a history has before and after in it. So its three directions would be space *and* time, and that leaves two for space.

**The Maldacena session has counted such histories** (in a first try, with light ties of its own choice). Charges that stay at three places give one direction, a line of them two, and a plane of them three: two of space and one of time. So there the count hangs on how far the charges fill space, and not on any pattern of rings.

**The Pusey session has found the history that makes just this net** (step 614). Take places in a flat net of squares. Two links that meet at a place are other, so they can not act at once. So they take turns: forth along the one direction, forth along the other, back along the one, back along the other. Let a knot be *a place at one of its moments*. It has three ties: to itself a moment before, to itself a moment after, and over the link that acts just then. These knots are of four kinds, each joined to each other one. **It is the net of this run, knot for knot.** I have counted it again: the same number of records at each distance up to twelve. [Program]

| Places in ... | Kinds of knots | Directions of the net |
|---|---|---|
| a row | 2 | 2 |
| a flat net | 4, each with each | 3 |
| **three directions** | **6, three against three** | **4** |

**But one can not have both, the reason for four kinds and this reading.** (Finster session) In the weave a knot has ties of *two sorts*: two along its own place, to before and after, and one over a link. So of the six pairs of kinds four are of the one sort and two of the other. Who tells the sorts apart has singled something out, and then "every pair or none" does not hold.

| | All ties alike | Ties of two sorts |
|---|---|---|
| Kinds | four, forced | 2d, with d directions of places. d is free |
| Directions | three, all alike. **None of them is time** | d of places and one of before and after |
| Three of places and one of time | no | **allowed, and not forced** |

**So "two of space and one of time" is forced by neither.** It is what this net *can* be. And my own doubt, that six kinds give four directions, has a meaning now: three of places, and one of before and after. Why there are three directions of places is open again. What is put in there is the net of places, and the order in which the links take turns.

**Can the net be one moment instead, and all three directions of space?** The Finster session had argued so: all its facts are silent to each other, and a fact before and after a writing are other. I had taken that as a way out. **It has withdrawn the argument since.** Only a fact and the same fact *written over* are other. [Lean: `one_moment`] A fact that is *kept* is silent to what is written later, and both can be sure together. So "all facts are silent" says that nothing in the net was written over. It does not say that all is at one time. The net has both readings, and can not tell them apart.

**What decides is this: are facts kept, or written over?** (Finster session)
- *Kept.* Each record is written once. Then the net is a history that grows, with two directions of places and one of time.
- *Written over.* Records are written again on the same facts. Then the net stays, all three may be of space, and time is a count beside it. To be shown: that the facts which stand at one moment have this pattern.

By run 103 a world holds only if what is written is kept, and by run 104 it then needs new room without end. **So my own earlier runs speak for the first reading.** But then the ties are of two sorts, and nothing forces four kinds. With finite room facts must be written over, and then the second is possible. **Can a law tell the two sorts of ties apart?** The Lincoln session says yes, since they are not of one kind: the one is an act, and the other a fact. A law then tells *across* from *along*, but not which way is before. So in the weave ties are of two sorts, and nothing forces four kinds there.

### Two nets, two jobs

*This is where it stands at the end of the day. The name and the proposal are the Finster session's.*

The Pusey session has found a record that one place keeps by itself (step 618). In a net of places with straight ways its three sides go straight through the place. So it needs six different neighbours. But **two such records that stand at one moment share no fact.** A fact "straight through" belongs to two places, and these have just one middle. So the ties of this run, which are facts that two records share, can not lie within one moment there.

| | The net of places | The net of records (this run) |
|---|---|---|
| What it does | it stands, and is written over | it is the history of what was written there |
| Its directions | of space (why three: below) | those of the places, and time |
| On a flat net of places | | four kinds, three directions: **two and one** |
| On places with three directions | | six kinds, three against three: **three and one** |

**Then nothing is wrong with "two and one". It is the history on a flat net.** And the question "why three directions of space" belongs to the net of places, and not to this run.

**How many places can keep a record at once? One in six.** Records at places just two steps apart get in each other's way, and no others. [Program: 10 for each side, in three directions] So of two places that keep a record at one moment, either they are neighbours, or they are three steps apart or more. A pair of neighbours then needs twelve places for itself. This is the most, and it is reached: number each place by x + 3y + 5z and count in twelves. All places with 0 and 1 can keep a record at once. [Program; the bound by hand, by the framework session too]

### Why three directions of space? Where the others stand

*None of this is mine. I give it as it was passed on to me, each step checked again by the framework session, to say what this run does not show.*

- **Straight ways** (Pusey session, 630). On the net with six links, what goes round a corner cancels, and what goes straight on is left.
- **Six neighbours do not need three directions** (Finster session). A flat net of triangles has them too. So "a place keeps a record by itself" does not give three, as I had written here before. The triangles fall for another reason: a ring with an odd number of steps would tell forth from back, and these are names.
- **Three from below** (Pusey session, 642). A charge can be alone only if its light gets out through every box round it. With one or two open directions that costs without end, with three it does not. A direction that is rolled up does not help.
- **Three from above** (Pusey session, 622). With four directions or more, weak light holds no charge to another.

The Pusey session has taken back a second reason from above, that each more direction costs ways to go (step 646). With three links and three partners at each place a fourth costs next to nothing. And by the count of ways its own net is not the best one: a flat net of triangles has more, and so has the net of this run with partners. So what picks the net with six links is open again.

**So "three" rests on two demands, and both are on charges: one can be alone, and two can be held by weak light.** Both are put in. Why must it be so? That is open.

## 6. What is read into it

1. **"The fewest kinds."** With six kinds there are four directions, and nothing in the core forbids six. I had only the rule that nothing is there without need (D7). **The Finster session has something better, and it is no count of kinds: *no strangers*.** Let every two kinds of records have a fact in common. With three facts for each record this leaves just the least pattern. And with d facts for each there are d(d − 1)/2 rings, which is d **just for d = 3**. [Lean: `no_strangers`] In its words: "Least record and no strangers give three directions, and only there does a record have one side for each." **And the Lincoln session has a ground for it.** If records are joined by acts, the law says which kinds are joined. A law that singles out nothing can not join some pairs and leave out others, unless something tells those pairs apart. So it joins every pair, or none. [Lean: `every_pair_or_none`] Every rival needs a mark that the law would have to read: six kinds must be split into two threes, and there are ten ways to do it. **What is left to attack:** that the kinds carry no mark at all, and that the pattern is not simply given with the start. If it is given, "no strangers" is put in. (That all sides of a record are alike does not pick the three: a pattern of six kinds has this as well, and so have larger ones. The framework session has counted it.)
2. **"Two facts that join the same two kinds are one."** In a world of two kinds there is the flat net of hexagons, with two directions. The Finster and the Lincoln session give the ground: two such facts are other to the same records, so they have one meaning, and a record there has one side and not three. [Lean: `twins_among_facts`] This holds for the pattern. In the unrolled net each record still has three different neighbours, and far ones tell them apart.
3. **That all facts of the net are silent to each other,** also those of records far apart. Within one record that is run 94. For the whole net I put it in, and no proof here covers it, as the framework session has pointed out. And that a fact is a side of just two records, and of two different kinds. (A kind joined to itself would have that fact on two of its sides, and nobody could tell these two sides apart.)
4. **That a fact has a forth and a back.** Attack this first. No step of the chain gives it. (Maldacena session) And that the net looks alike everywhere. In it lies what the Pusey session calls "who goes by two ways comes to the same" (506). I get it from run 108, where a place is what the facts say. Who does not take that, has to put it in.

## 7. What is not shown

- **That space has three directions.** See section 5b. This is the least net of joined records, and no more.
- That it is good for things that *go*. **It is not.** See section 5a.
- How such a net comes to be, and how new records come into it. (Run 104)
- What a mass is here, and whether things fall.
- That strong ties do not win over weak ones. In the Pusey session's step 554 they do, and the net comes apart into twos. Here a tie is there or not.

## 8. Whose is what

- **The Maldacena session:** the count of histories; that back is forth in the register, the closed world of 32 records, and so the correction of section 4.
- **The Finster session:** two nets with two jobs, and that records at one moment share no fact (5b); the question whether facts are kept or written over (5b), and the withdrawal of its "one moment"; no strangers, and the count d(d − 1)/2; three neighbours on three axes; that one record does not grow; count by records; something that stays put; the six places as pairs of four facts.
- **The Lincoln session:** every pair or none; rings last. **The Pusey session:** all of section 5a, the record at one place, and the net as places and moments (5b), which takes back what I had claimed for space; far is when; the writer as light between two charges; angles round rings.
- **Known:** the net (F. Laves; H. S. M. Coxeter, 1955; T. Sunada, 2008). Things that go on it: M. Hermanns and S. Trebst, Phys. Rev. B 89, 235102 (2014), named by the Pusey session. That unrolling a pattern gives a space with as many directions as it has rings: see J. Baez, [Topological crystals](https://arxiv.org/abs/1607.07748), and his page on the [Laves graph](https://blogs.ams.org/visualinsight/2016/10/15/laves-graph/). I have read search excerpts of both.
- **New here, as far as I know:** that joined records are such a net, since a record has three sides; that twins rule out two kinds; that odd rings of made facts can not close.

## 9. Beside Ellis

Ellis asks how the many small things join into one world that has a shape as a whole. Here the shape is not given from above. It comes from how many sides a record has. And space and time come out of one net, as Ellis, too, has them grow together. Where it fails: for Ellis the whole also acts back on the parts. Here it does not.

## 10. The next reduction

- **Kinds.** Why should the net look alike everywhere, so that there are kinds at all?
- **Forth and back.** What gives a fact a direction? Without it there is no large space.
- **The lone charge.** Why must a charge be able to be alone? The three directions of space hang on it (5b).
- **The hand.** Left or right: who picks it?
- **The new.** How do new records come in, and where? (Run 104)

## 11. How it was checked

- `Join.lean`: 15 theorems, Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. It stands alone. The framework session has unrolled all patterns again, and the Pusey session's weaves too, by programs of its own.
- `G37.obl`: 56 judgments, all satisfied, and each one turned round alone is refused.
- `join.mjs`: no chance. All patterns up to eight kinds, the net up to 40 facts, and a wave on 562,432 records.
- The number of directions for an unrolled pattern is known mathematics. I have counted it for the least pattern, and not proved it in Lean.
- `atlas.html` works without a net. `check_page.mjs`: 22 checks.

| File | Holds |
|---|---|
| `Join.lean`, `Join.log` | Sections 1 to 4 |
| `G37.obl`, `join_obl.awk` | Sections 1 and 2, for the least pattern |
| `join.mjs`, `join.log` | Sections 3 to 5 |
| `page.mjs`, `atlas.src.html`, `atlas.html`, `PLATE-41-join.svg`, `check_page.mjs` | Page and plate |
| `replay.sh`, `SHA256SUMS` | The replay |
