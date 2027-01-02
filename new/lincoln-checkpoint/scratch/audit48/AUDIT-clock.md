# Audit of Clock.lean and class/CLAIMS.md (Jan 1, 2027 UTC)

`Clock.lean` rebuilds to the same bytes, and `replay.py` runs. All nine theorems are right. Own check: `AuditClock.lean` (no `sorry`, standard axioms), `clock48.py`, `clock48.txt`.

**In one line: claim 4 does not hold as written.** The class question is answered by the premise, and not joined to the other. And when the order is settled, a choice of class is still left.

## Is it empty?
- `every_run_has_a_clock` is "a run is a list". Its clock numbers the acts 1, 2, 3. It shuts out only the runs that leave something out. With `by_is_all` it says: all of it is made just if the run goes on and goes by some clock. That is "all of it" in other words.
- `class_is_order` is not empty: for a clock given beforehand it says what the record holds at the end of each class.
- A clock is not an order. Inside a class any order will do. And one run goes by many clocks.

## Claim by claim
**1. Too strong.** No record refutes it: right. Every thing is in every clock's classes from some n on, so no single thing refutes it either. But "no record bears on it" is not so for a thing that reads how it was made. It holds its own depth and size. Ask "is one of my two makers a start item?". In the bare frame, counted by size, 48 to 63 in 100 say yes (sizes up to 60, 61). Counted by depth: 3 in 10 million up to depth 6, 2 in 10^14 up to depth 7. Things of size 48 have mean depth 19.8 counted by size; things of depth 9 have mean size 300. So one thing gives odds as great as one likes. That is how every weight is tested: never refuted, but made unlikely.
Also: 14a asks what ONE reader reads ("a reader that counts a depth class of things"). Claim 1 speaks of a weight on many readers. That is step 318's question. They are two. For 14a there is a plain answer: what one thing has behind it is never a class of depth or size, for its twin [v, u] is as deep and as large and is not in it (`no_past_is_a_class`). Step 318 saw that up to round 3.

**2. The theorem is right. The sentence is not.** "What counts is what is there, each thing once" is an answer to "which class?": all that is there. So it is not a smaller assumption in place of the weight. It is one weight, and it is supplied, of the same kind as "each way once". It leaves out the class that the audit and step 318 care about most, a thing's own past.

**3. Right, for a finite start.** "By size" is lawful, and there is such a world. The price is that of "in step", for every clock: each act waits for acts of strangers. That gives up "only those two" and "what they mean only". It needs the whole record. Left-out acts stop it as soon as in step, up to size 3.

**4. Broken.** Every run in step goes by depth and also by when each thing came, and these have other classes (`one_run_two_clocks`). The shares differ too. Four in a row, in step, in each round first all acts that make x1: at the ends of rounds its share is 0.1056, 0.0912, 0.1073, 0.0952 and goes to 1/10. After the first lot of rounds 4 to 9 it is 0.99 and more. One world, one order: even by the one clock, no limit by the other. So "at which moments does one look?" is left. To get rid of it one must ask for every moment. Then the order needed is finer than depth: that is step 302.

**5. Right, and it can be made stronger.**
- *Proved now* (`by_size_swings`, `last_half`): in every net where comparing adds up and each start item is other to some start item (`near_start`), from any finite start, the last size is at least half of all there is. So the share of even sizes is at least 1/2 at even n, at most 1/2 at odd n, and moves by at least 1/4 at each step, for ever. It does not settle.
- For meanings one needs that the meaning tells if the size is odd or even. In the bare frame it does (`bare_size_tells`); there the share of x + y goes to 3/4 and 1/10 in turn [by hand; 0.7487 and 0.1008 at sizes 200, 199].
- "The start items add up independently" is enough, and more than is needed. It is enough that whenever some start items add up to nothing, their number is even; or that the number of other pairs among them is even (that is step 318's square) [by hand].
- Otherwise the shares can settle, and at uneven values: four in a row with x1 + x2 as a fifth start item, 0.652 to 1.174 times even at sizes 99 and 100 alike [computed]. With x, y, x + y they are even throughout.
- Because the last size is at least half of all, going by size gives no even share on the way either.

**6. Too strong, and the sentence on meanings can be read the wrong way.**
- No clock hangs only on meanings, for [[x, y], y] means x (`no_clock_from_meaning`). So "what they mean only" is *given up* with every clock. It does not "go with" it.
- Something does tell depth from size. Step 176: "If a formulation wants one moment for all, it supplies it. With nothing waiting it can only be the depth". With a shared beat, "only those two" asked at each beat gives depth and not size. Without a beat it gives no clock.
- "No names" does bear: it shuts out the clock "when each thing came" wherever the start has a renaming, for [x, y] and [y, x] look alike (step 314) [by hand].
- A third clock is in the repository already: the level of steps 302 and 314, 1 + i(i+1)/2 + j (`shape_is_a_clock`). It names nothing, and by it the shares are even at every later moment, on five starts. So the list "depth or size" leaves out the one that does the work.

**7.** Add: at which moments one looks; and that the reader reads all there is, and not its own past.

**8. Right, at the ends of rounds only.** And it shows that the class is not gone: things made last, each reading its past, is a weight on readers again.

## What is old
Clocks, depth the least, size another, "how common the kinds are depends on what one counts by": step 176, `Settled.least_clock`, `Now176.two_clocks`. Uneven by size: step 176 and `TwoCountsScan.py`, where both values for 199 and 200 stand; step 318. A rule from a number that makers give: `levels_rule`, steps 302 and 314. "It is not which rule orders the acts": audit 14a says the two are two. New: `class_is_order`, `by_is_all` and `by_world` for any clock.

## Wording
- **2 and 4:** "Say that a reader counts all that is there, each thing once. That is supplied, and it answers 'which class'. Then a rule on the order settles the count at the ends of its classes: by depth, 'in step'; by size, 'the smallest first'. It does not settle the count in between. So the question of the order is left, and with it at which moments one looks, unless one asks for every moment."
- **1:** "No record can refute it. But one who reads how it was made can find it unlikely."
- **5:** "By size it never settles, in any net where each start item is other to some start item: each size moves the share of even sizes by a quarter or more."
- **6:** "No clock hangs on meanings only. With one beat for all and nothing waiting it is depth (step 176). Else nothing of Billy's picks one. The level of step 302 is a third."
