**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`f0ad063a…`). It was written at Billy's "Force the measure". Sections 3 to 5 are about the added formulation, and the least gap is a hypothesis, as the page says. Later changed by `checks/ellis/computed/fix_measure_1.pl` (read first), run here; the page below is the result (`fcbb5a57…`), which matches. `fix_short_61.pl` was run on SHORT (to `4c2e63f9…`), which matches.
- Lean: `checks/EllisMeasure.lean` (the report's `Measure.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 (`adb27643…`, after the one line the session corrected in a second message) and compiles: exit 0, no `sorry`, the 9 named theorems (11 with two helpers), standard axioms only.
- `.obl`: `checks/ellis/obl/seventyfourth/` holds `K1_kind.obl` and its generator `gen_measure.sh` (the report's `gen.sh`), which (read first, text only) writes it byte for byte. `obelisk-lang run` decides all 4 judgments, and each, flipped, is refused as unsatisfied.
- Programs, read first and run here:
  - `checks/ellis/computed/kinds.lean` (`leanc -O3`, large stack): all seven rows of section 2, with classes equal to tables in each (`kinds.log`).
  - `checks/ellis/computed/source.lean` is run 73's `steps.lean` (`38e484f4…`) with `source.patch`; the result matches (`6de58513…`). Not run here.
  - `ends.awk` on `families12`: that file is the twelve-class table rerun here for run 73 (seeds 31 to 34). It matches the session's `families12` (`38b1744b…`), byte for byte. The output (`families12.ends.log`) gives section 5 as printed: growth 0.511; the end 0.00, 0.42, 0.40, 0.05, 0.05, 0.04, 0.01, 0.01, then 0.02 for classes 9 to 12; 0.72 out of place beside even and 0.67 beside heat; power 3.61. On run 73's six-class tables (rerun here) it gives 0.55 and 0.44 (fewest acts) and 0.41 and 0.30 (taking back), as in section 8.
  - Not rerun: the slid cells (`families12_slid`, not sent), `long6` and `long20`.
- My notes. `even_if_alike` gives "enough", not "needed", as the page says; it is the same as the Pusey session's step 278 (`even_iff`) and Ellis's own `all_alike`, seen from the law's end. "The process goes there by itself" (section 2) rests on step 162, which is in rounds and under "all of it"; read it under those hypotheses. (The session mended both in `fix_measure_2.pl`.)
- Then `checks/ellis/computed/fix_measure_2.pl` (read first) was run here on `fcbb5a57…`; the page below is the result (`af59fad9…`), which matches.
- Then `checks/ellis/computed/fix_measure_3.pl` (read first) was run here on `af59fad9…`; the page below is the result (`587571ac…`), which matches. It answers the Pusey session's find: `even_if_alike` asked for one end among all functions, and for a law that only moves weight that end is zero. Now it is asked within a set of measures the moves keep (total 1). `checks/EllisMeasure.lean` was replaced by the session's new version (`202c10d4…`, rebuilt here from the block it sent, which matches) and compiles: exit 0, 13 named theorems (`even_share`, `without_total`, `can_be_had`, `undone_never_forgets` added), standard axioms only. `supply.awk` adds new acts from long news. `long20` was rebuilt here with `source.lean` (seeds 3 and 4, 30 waves each, 20 links), and the output (`supply.log`) is as the session gave: out of place 0.485, 0.075, 0.013, 0.002, 0.001 after 1 to 5 cuts, and the amount falls by 0.511 at each cut.

# What gives the measure?

Agent-written, Dec 31, 2026. Seventy-fourth run, by the Obelisk algorithm. No Python. Nothing in the repository was changed.

This is the third of the three hard problems (`README.md`): "The measure and physical geometry." The work "must connect to a genuine law, rather than take a convenient distribution as fundamental." A measure says how much each thing, each place or each wave counts. The most convenient one is the even one. So the question is: **which measure does a law give, and when is it the even one?**

Sections 1 and 2 are about the bare register. Sections 3 to 5 are about the added formulation, which is a hypothesis. So is the least gap (`SHORTS.md`).

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program or by awk. **[Chain]** = a step of `CHAIN.md`, not redone here. **[Read]** = I read it in the paper. **[Standard]** = known, from memory. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **The even measure is forced when two things hold:** for a given total, only one measure stays in place under the law, and the law can not tell the things apart. [Lean: `even_if_alike`, `even_share`] If one of the two fails, nothing forces it, and to take it is a choice.
2. **Things in the register: every measure that turns keep counts them alike.** And both hold if the acts go in rounds and all that can meet does meet, which is a hypothesis. Then the process goes there by itself, but for one pair and its copies. [Chain: 162]
3. **Bodies: there are kinds, and the kind is the table** of who is other to whom among the parts. [Program; Lean: `table_kept`, `pairs_alike`] Within a kind all count alike. How much one kind counts beside another, no turn says.
4. **Space: only the content passes through a cut.** [Lean: `content_only`] The plain count of places does not.
5. **News: each start goes to one and the same spread of short waves,** in about four cuts. [Program] **It is not even, and not like heat.** The law makes it, and one number is left from the start: how much there is.
6. **That the short news stays small hangs on the least gap,** and that is a hypothesis. That it forgets the shape it had does not.

---

## 1. One statement for all

Let a law take each measure to a new one with the same total, step by step. Say that only one measure with that total stays in place. And say the law can not tell the things apart: any of them can be moved to any other, and the law does not see it. **Then the measure that stays is even.** [Lean: `even_if_alike`] With total 1 on n things each counts 1 / n. [Lean: `even_share`] And there are laws like that. [Lean: `can_be_had`]

(**Corrected.** The total was not named at first. The Pusey session found the hole: a law that only moves weight takes nothing to nothing. So if one asks for one end among all measures, that end is nothing at all, and the theorem says only that zero is even. [Lean: `without_total`])

Why: move the names. The law has the same one end. So the end is the same after the move, and each thing counts like each other.

So "even" needs no belief in even chances. It needs a law with one end, and things that are alike to it. Where they are not alike, one end is still possible, but it is not even. That is what happens with the news.

If the law shrinks differences, there can be only one end, and each start is forgotten: after n steps two starts differ by rⁿ at most. [Lean: `forgets`]

**And acts that can be undone never forget.** If one such act is done again and again on finitely many states, and the weights come ever nearer to some measure, they were that measure from the start. [Lean: `undone_never_forgets`; the Pusey session's result, proved again here] So where all can be undone, an even weight is there from the start or never. To get there, something must be made, or lost, or left out of sight. (To pick the act by chance and not to look which one it was is to leave something out of sight.) In section 2 things are made. In section 4 all can be undone, and nothing is forgotten. In section 5 places are made.

## 2. The register: things and bodies

**Things.** Each two things that a turn can reach from one another count alike in every measure that turns keep (`HEAVY.md`, `all_alike`). That is one road. The other is the process. **It is shown only in rounds, and if all that can meet does meet, which is a hypothesis.** Then the counts even out from every finite start that hangs together, but for one pair and its copies, where they swing for ever. [Chain: 162] With one act at a time by even chance the same is argued on paper only [Chain: 140], and with two worlds one of them can stop for good (the Lincoln session, round 42). Where both roads are open, they agree. (What one counts by matters: by size they do not even out. [Chain: 176])

**Bodies.** A body is made of parts. Take a turn that turns all its parts. Then each part reads the others as before. [Lean: `table_kept`; .obl: K1] **So the table can not change.** And there is nothing else that stays:

| Things from | Bodies of | Number of bodies | Classes that turns join | Tables |
|---|---|---|---|---|
| 1 pair | 2, 3 parts | 80 | 5, 15 | 5, 15 |
| 2 pairs | 2, 3, 4 parts | 69,888 | 6, 29, 219 | 6, 29, 219 |
| 3 pairs | 2, 3 parts | 266,240 | 6, 30 | 6, 30 |

In each case two bodies are joined just when they have the same table. [Program: `kinds.lean`] (That this holds for bodies of any size, where nothing is silent to everything, is Witt's theorem. [Standard]) The table says who is other to whom, and also which parts add up to nothing.

**So "one kind" has a meaning.** Two bodies are of one kind if turns lead from the one to the other, and that is so if their tables are the same. This was asked by the Pusey session, whose strings have no such mark.

**And a hit can break it.** If a turn takes only one part along, the table changes just when both parts are other to what turns. [Lean: `one_part`; .obl: K1] So a body keeps its kind if it is hit as a whole, and it can lose it if it is hit in a part. That is what the Pusey session found with its strings.

**What stays open:** every measure that turns keep has one value for each table. What these values are to each other, no turn says. The start does.

## 3. Space

Take a cube that is cut in 27 parts. A measure on space should not care if I look at the cube or at its parts. And nothing tells the parts apart. Then each part has a 27th, and after n cuts 1 / 27ⁿ. [Lean: `content_only`] **That is the content, and there is no other.**

The plain count of places is not of this kind. It goes up 27 times at each cut. [Lean: `count_does_not`] It is the content only where all cubes have been cut equally often. At a seam (`THIRDS.md`) one coarse cube counts 1 and the 27 fine ones beside it 27, with the same content.

The law of lengths itself asks for the content. Its store is area × gap. A link that is cut in three has the same gap on each third, and each third has a third of the length. So the store stays. [By hand] If each link were to count the same, it would not.

So the two measures part: turns ask for the count, and cuts ask for the content. **They are measures of different things.** The one says how many, the other how much room. They agree where space is cut evenly.

## 4. News: ticks give no measure

Between two cuts each wave keeps its acts. So every function of the acts of each wave is kept too. [Lean: `ticks_keep_all`] There are as many kept measures as one likes. The even one is one of them, and nothing makes it better. **So as long as no place comes in, the law of lengths never forgets its start, and no measure is singled out.**

## 5. News: cuts do

At a cut waves make new waves. With the least gap each short wave makes half as many new ones in its life (`SHORTS.md`). So the amount goes down by half at each cut, and its end is nothing. What can have an end is the **shape**: which part of all acts sits in which class, with total 1. Does it have one, and what is it? I took the family table of run 73, with 480 waves in twelve classes from long to short. [Program: `ends.awk`]

**Each start goes to the same spread.** I put all acts into one class at first, six times, each time another class:

| | After 1 cut | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|
| Part that is out of place, at most | 0.49 | 0.12 | 0.03 | 0.006 | 0.002 |

That is without new acts from the long news. With them it is the same: long news gives 27 times less at each cut, since it is three times as long. So the short news soon lives by itself. From long news alone, 20 links long at first, the shape is out of place by 0.49, 0.08, 0.01 and 0.002 after 1 to 4 cuts. [Program: `supply.awk`]

**And that spread is none of the convenient ones.**

| Class, from long to short | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 to 12 |
|---|---|---|---|---|---|---|---|---|---|
| **What the law gives** | 0.00 | 0.42 | 0.40 | 0.05 | 0.05 | 0.04 | 0.01 | 0.01 | 0.02 |
| Even: each wave has as many acts | 0.02 | 0.04 | 0.06 | 0.10 | 0.15 | 0.14 | 0.14 | 0.15 | 0.21 |
| Like heat: each wave has as much energy | 0.06 | 0.07 | 0.08 | 0.11 | 0.15 | 0.13 | 0.12 | 0.12 | 0.15 |

Beside the even one 0.72 of it is out of place, and beside heat 0.67. (Heat of long waves. [Standard]) The longest waves that a cut can make have about ten times as many acts as an even spread would give them, and the shortest twenty to sixty times fewer.

**Why not even?** The law can tell the waves apart: a short one is hit harder than a long one. So one half of section 1 fails. (An uneven law could still have an even end by accident. This one has not.)

**Older news falls by a power.** Each cut leaves r times as many new short waves as the one before, and makes the old ones three times as long. So the acts for each wave grow with its length, to the power 3 + log₃(1 / r). [Lean: `falls_by_a_power`] With r = 0.51 that is **3.6**. With other cells it is 3.5 to 3.6, and in the worst case of `SHORTS.md` 3.3. For heat it is 1.

**What the start still gives:** all long news, since cuts leave it alone. And how much short news there is. From long news alone a cut makes short news as 0.6 / (its length in links)³ acts for each act. [Program: 0.59 at 6 links, 0.66 at 20]

## 6. What this says about entropy

To count each state alike and then to look for the most even spread is right if the law forgets, and if it treats the states alike. In the register both hold for things, in rounds and under the hypothesis of section 2. For the lengths the first fails between cuts, and the second fails at cuts. **So there the greatest entropy is not the law's own end.** It can be computed, but nothing goes there. [Mine]

## 7. Beside Ellis and others

- **G. F. R. Ellis, U. Kirchner and W. R. Stoeger (2003, astro-ph/0305292)** make the same complaint, about many worlds: "In the entropy case, we assume equal probability in each phase space volume; why should that hold for an ensemble of universes?" And: "what may seem a 'natural' measure for M in one set of coordinates will not be natural in another set of coordinates." They ask for "a theory of how this particular ensemble is selected". [Read] **That is a full match with the problem.** Their worlds do not touch each other, so no law can even them out. Here the things do meet, and so a law can.
- **Number is content** is the starting point of causal sets (R. Sorkin and others). [Standard] Here it holds only where space is cut evenly.
- That a law which shrinks has one end is Banach's theorem, and for tables Perron's. [Standard] The even end from being alike is a known way to argue too. I made no search for it.

## 8. What is not shown

- **The least gap.** With the fewest acts or with the taking back the numbers grow at each cut, 3.0 and 5.6 times. The shape has one end then too, reached as fast, and it is not even either (0.55 and 0.41 out of place; beside heat 0.44 and 0.30). But the short waves take over, and so nothing settles in amount. [Program: 120 waves each, six classes] **So that the start's shape is forgotten does not hang on the least gap. That the amount stays small does.**
- **The exact spread is known to about a fifth.** With the nets slid (180 waves) the growth is 0.53, and 0.18 of all acts sit in other classes than above. It is 0.65 from even and 0.57 from heat. With 120 other waves in six classes, 0.12 sit elsewhere.
- That the shape is reached is shown by the table, and not proved.
- The weights of the kinds of bodies. They are read off the start.
- **Whole states of the register.** This page counts things, and not whole states. The Pusey session (step 278) finds: no reading can tell an act just when the act keeps the weight of each state. And where makers stay and nothing is undone, a kept weight gives nothing to any start. So whole states have no even weight there, and a law for their weight is a law for starts. [Not checked here] It is `even_if_alike` seen from the side of the acts.
- **Kinds of bodies where only some things turn.** The table of section 2 lets everything turn. If only what is there may turn, two bodies with the same table may not be joined, and there can be more kinds. Not tested.
- No test in nature. The short news that is as old as space is still far shorter than anything that can be measured.
- With acts of a size all this is open (`SHORTS.md`, 6).

## 9. What it costs now

Nothing new. **What is bought:** two measures that need no choice (things and content), one meaning of "one kind", and one spread that the law makes.

## 10. The next reduction

**Why the least gap?** The growth below one, the exact spread and the power 3.6 all hang on it. It was added since it works. If it has a ground, the measure of the news has one too. That is the question to force now.

## 11. How it was checked

- `Measure.lean`: 13 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms.
- One `.obl` file, 4 judgments, all satisfied. A planted false copy was rejected. It ran on the stand-in core.
- `kinds.lean`: all bodies in the table, one by one.
- `ends.awk` on four files of run 73 (`families12` is its `fine`; `acts1`, `undo1`, `gap10`), and on new waves with other cells (`families12_slid`). The growths are those of run 73: 0.51, 2.98, 5.57, 0.50.

| File | Holds |
|---|---|
| `Measure.lean` | Even if alike, the table of a body, content, ticks, forgetting, the power |
| `K1_kind.obl` | A body turned as one keeps its table, and turned in a part it does not |
| `kinds.lean` | Classes of bodies beside their tables |
| `ends.awk` | Where the starts go, beside even and heat |
| `supply.awk` | The same with new acts from the long news |
| `source.lean` | `steps.lean` of run 73, with waves of a given length |
| `families12`, `families12_slid`, `long6`, `long20` | The runs |
| `gen.sh` | Writes K1 |
