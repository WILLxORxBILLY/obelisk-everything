# second part of run 88: the growing register, and the five other numbers
s/No demand of its own\. In the core each act can be taken back\. So no row of acts on a finite register makes any reading grow \| \[Lean: `acts_never_grow`; \.obl: G15\] \|/No demand of its own. In the core each act can be taken back. So no row of acts on a finite register makes any reading grow. **From a finite start this holds though things are made without end** | [Lean: `acts_never_grow`, `Carried.beat`; .obl: G15] |/ or die 1;
my $new = <<'E';
**The register grows at each layer. Does this still hold?** The framework session and I both called this the weakest joint. It holds, and more simply than I had it. **Things are made without end, but meanings are not:** from a finite start only finitely many meanings can ever be made. [Lean: `Carried.few_meanings`] Each new thing is read by what it means. So:

- From some depth on nothing new is ever meant. [Lean: `full`]
- News that is at most e on all that is made up to there is at most e on all that is ever made, by any acts, other ones at each layer. [Lean: `small_stays_small`]
- Take one thing from each layer. If its news goes as z to the power of the layer, z has just the size 1. No fixed row of acts is needed and no fixed register. [Lean: `beat`] If the law holds only nearly, the news still does not grow. [Lean: `nearly`]

| Starts in a row | Nothing new from depth | Meanings in all | Things up to that depth |
|---|---|---|---|
| 4 | 3 | 10 | more than 100,000 |
| 8 | 4 | 36 | more than 10¹⁴ |
| 12 | 5 | 78 | more than 10³⁴ |

[Program: `full.log`]

**Where it ends, sharply.** The framework session asked for a reading that is carried unchanged into each larger register. That alone is not enough. Let a new thing mean what nothing old means. Then there is news that is 0 on all the old part, is carried unchanged, and is as large as you like on the new thing. [Lean: `new_is_free`] So **while the register still fills, or if the start is endless, nothing here holds news down.** By run 85 a large start fills after about as many rounds as its size has binary digits, and a few more.

**What is put in:** a finite start, and that the number on a link is a reading of what its ends mean.
E
s/\*\*What is put in:\*\* that the numbers on the links are readings of such a register, and that the step from layer to layer is a row of acts\.\n/$new/ or die 2;
s/each layer is settled by the ones before, and the numbers on the links are readings that acts shuffle \|/each layer is settled by the ones before, the start is finite and its register is full, and the numbers on the links are readings of what their ends mean |/ or die 3;
s/I take it that from afar the other five are settled by the rest\. Not proved\./The laws of run 87 hold the other five in place, for each of four metrics tried that are not square to the grid. For square ones they hold four, and do not see the fifth, the link along the long diagonal. [Program: `five.log`] Washburn and Allahyarov say the same for their metrics. [Read: [arXiv 2612.04409](https:\/\/arxiv.org\/abs\/2612.04409), 1 Dec 2026] For laws that reach farther it is not proved./ or die 4;
s/- The exact beat is for metrics square to this one grid\. For other metrics only long waves are treated\./- The exact beat is for metrics square to this one grid. For other metrics only long waves are treated. There the two kinds of waves may go apart when they are short: a companion paper to the one named below has that in its title. [Not opened]/ or die 5;
s/- `Time\.lean`: 8 main theorems, Lean 4\.15\.0 with Mathlib v4\.15\.0, exit 0, only the standard axioms\. It stands alone\./- `Time.lean`: 8 main theorems, and `Carried.lean`: 6. Lean 4.15.0 with Mathlib v4.15.0, exit 0, only the standard axioms. Each stands alone./ or die 6;
s/(\| `Time\.lean`, `Time\.log` \| Sections 1, 2, 3, 5 \|\n)/$1| `Carried.lean`, `Carried.log`, `full.mjs`, `full.log` | Section 1: the growing register |\n/ or die 7;
s/\| `beat\.mjs`, `exact\.log`, `signs\.log`, `speed\.log` \| Sections 2 and 3 \|/| `beat.mjs`, `exact.log`, `signs.log`, `speed.log`, `five.log` | Sections 2, 3 and 8 |/ or die 8;
