**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`edb0600f…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_crowd_2.pl`) were run here on `e7e6c7fa…`; the result matches. It was written at Billy's "Force the crowd".
- Lean: `checks/EllisCrowd.lean` (the report's `Crowd.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/fortieth/` holds `K1_same_clock.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 6 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/two.lean` (read first) was run here; with 0 extra items it gave 0.93, 0.96, 10.8, 10.8 as reported (the other two sets, with 4 and 6 extra items, did not finish within 20 minutes each here while another long run used the machine; they were not rerun).
- Notes from the framework session: the two kinds of clock are cases of one rule, a clock ticks next with chance (the acts that count as its ticks)/R, so "open" (the crowd) and "keeps to itself" (2) are the ends and any rule of partners lies between. `runs_out` takes R ≥ c n² as given; the Pusey session's `OutsideClock.ready_many` (step 150) proves R grows at least like N√N in every finite frame, which already makes Σ 2/R finite. "Deepest difference from Ellis" is the session's reading. Whether any of it enters the chain is Billy's decision.

# What does a crowd do to a clock?

Agent-written, Dec 30, 2026. Fortieth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: sections 1 and 3.

The question left by `CLOCK.md`: a program showed clocks that ran faster in crowded places. In nature clocks near a great mass run slower. General relativity is a theory of how matter changes the pace of clocks. So what does a crowd do to a clock here?

The **crowd** round a thing: the acts that are ready and in which it takes part. That is, the things that are other to it, each counted for both orders.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **To a clock that keeps to itself, a crowd does nothing.** Such a clock is a pair: its last thing fires with its own partner, again and again. The law looks at the two things that are compared, and at no third. Billy was asked "Should whether two things get compared depend only on those two things?" and said "Yes, only those two" (Dec 29, decision 3; reported by the Maldacena session). A crowd is a third. [Lean: `no_crowd_felt`; .obl: K1; Program]
2. **An open line goes faster in a crowd.** It goes on with whoever comes, and so it ticks in proportion to the crowd round it. [Lean: `faster_in_a_crowd`; Program] This is what `CLOCK.md` had measured. There I said it of all clocks, and that was wrong.
3. **Neither is like gravity.** Near a mass every clock slows, and all alike. Here no clock slows, and what happens depends on how the clock is built.
4. **One act at a time, a clock that keeps to itself runs out.** The rest of the world grows so fast that its turn hardly ever comes. [Lean, in every finite frame: `clock_runs_out` of step 150; Program]
5. **So for a crowd to slow a clock, the law must read a third thing.** Decision 3 shuts that out of the bare register. It would have to be supplied.

---

## 1. Two kinds of clock

A line is a row of things, each made from the one before (`CLOCK.md`). At each act somebody has to say how the line goes on. There are two plain ways:

- **It keeps to itself.** The last thing h fires with its partner y, and with nobody else. Other acts of h do not count: h is kept, and it stays ready for y.
- **It is open.** The first act in which h takes part takes the line further, with whoever it was.

They are the two ends of one rule: the chance of a tick is (the acts that count as ticks)/R. For the first kind that is 2 acts, for the second it is the whole crowd. Any other rule about partners lies between them.

**All at each depth.** If all ready acts are done at each depth, both kinds tick once at each depth. The crowd plays no part at all (`CLOCK.md`, `ticks`).

**One act at a time.** Step 146 says: if how readily two things are compared depends on those two only, then all ready acts are equally likely. Let R be the number of ready acts.

| | The chance that it ticks at the next act | |
|---|---|---|
| Keeps to itself | **2/R**, the same for every such clock, at every place | [Lean: `own_is_two`, `no_crowd_felt`] |
| Open | **(the crowd round it)/R** | [Lean: `open_line`, `faster_in_a_crowd`] |

## 2. The test

Two places, joined by a way of two items. Place A has some more items that are other to its clock, and place B has none. At each place stand one clock of each kind. The numbers are ticks per run: counted, and in brackets the sum of the chances from the table above. [Program]

| Extra items at A | Keeps to itself, at A | at B | Open line, at A | at B |
|---|---|---|---|---|
| 0 | 0.93 (0.94) | 0.96 (0.94) | 10.8 (10.9) | 10.8 (10.9) |
| 4 | 0.60 (0.60) | 0.61 (0.60) | 11.8 (11.8) | 6.9 (6.8) |
| 6 | 0.55 (0.49) | 0.50 (0.49) | 11.2 (11.3) | 4.8 (4.9) |

The first kind ticks alike at both places, crowd or not. The second kind ticks about twice as often in the crowd.

## 3. A clock that runs out

Look at the small numbers of the first kind. It ticks less than once in a whole run, on the mean. After the world has 200 things, the two such clocks together tick only about 0.03 times more. In 251 to 597 of 2,000 runs neither of them ever ticked.

*Why.* There are always two acts that take it further. But the number of all ready acts grows faster than the number of things. With N things at least about N√N are ready, in every finite frame and from every start (step 150, `ready_many`). So its chances add up to a finite sum, however long the run goes on. [Lean: `clock_runs_out` of step 150; for growth like the square also `runs_out`] For an open line they grow beyond every bound, about like a logarithm. [Lean: `goes_on`] That sum needs two things. The ready acts grow no faster than the square: that is always so, for there are no more pairs. And the crowd round the line keeps pace with the number of things: that I have from the program only.

**So the two ways to order the acts do not agree on time.** All at each depth: a pair ticks for ever. One at a time, with even chances: it stops, and only open lines go on. In nature clocks that keep to themselves do go on. [Mine]

## 4. Beside nature, and beside Ellis

**Nature.** Clocks at different heights differ by the difference of the gravitational potential, and "The structure of the clock plays no role whatsoever" (Will 2014). A rocket flight in 1976 found this right to 2 parts in 10,000, and clocks of different kinds agree with each other to about one part in a million.

| | Nature, near a mass | Here, in a crowd |
|---|---|---|
| A clock that keeps to itself | slower | unchanged |
| An open line | slower | faster |
| All kinds alike? | yes | no |

That a crowd is like a mass is a guess of mine. But no other likeness would help: whatever stands round a clock is a third thing.

**Ellis.** For him "The metric tensor determines the rate of change of time" (2006), and matter shapes the metric. In the bare register nothing can play the part of the metric, since the law reads the two and nothing else. **This is the deepest difference from Ellis so far, and it comes straight from decision 3.** [Mine]

## 5. What would have to be supplied

A law that reads a third thing. The nearest one I see: not each *act* is as likely as any other, but each *thing*. First a thing is picked, all alike, and then one of its acts. In a crowd a thing then has many acts to choose from, and its own partner's turn comes less often. So a clock that keeps to itself would run slower there. That is the right way round. But an open line would hardly change, so not all clocks would slow alike. [Mine, by hand; not worked out] (`THIRD.md`: this law reads by comparing, and so it cannot slow all clocks alike. The least I find is one that reads how many things are near.)

This is outside the bare register. How likely two things are compared would then depend on how many others there are.

**On the short list,** line 5 holds what stretches the light. Each way on it is either a disclosure or a law that reads more than the two. So what is missing there and what is missing here is the same: **something that lets a third thing count.** [Mine]

## 6. The next reduction

**What is the least that a law must read of a third thing, so that every clock slows near a crowd, and all alike?** This is a question about a formulation, and not about the bare register. Its answer would say what gravity costs. It is answered in `THIRD.md`.

## 7. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Crowd.lean`: 6 theorems, no gaps, only standard axioms. `open_line` and `no_crowd_felt` hold for any finite set of things and any ready acts. That all ready acts are equally likely is taken from steps 132 and 146. Step 146 says that this reading of Billy's answer is still his to confirm.
- One `.obl` file, 6 judgments, all satisfied. A planted false judgment was rejected. My first planted one was true by accident, so I planted another. It ran on the stand-in core.
- The program: 2,000 runs up to 1,500 things with 0 and with 4 extra items, and 800 runs up to 1,200 things with 6.
- Paper, read in part: C. M. Will, "The Confrontation between General Relativity and Experiment" (2014), arXiv:1403.7377, section 2.1.3. Ellis (2006) is arXiv:gr-qc/0605049.

| File | Holds |
|---|---|
| `Crowd.lean` | Sections 1 and 3 |
| `K1_same_clock.obl` | A clock in a crowd answers itself as a clock alone does |
| `two.lean` | The test of section 2 |
| `gen.sh` | Writes K1 |
