# Plan for one more arm: the product form with the gate held for the moment a persuaded cell passes its message on

Agent-written 2026-11-09 about 16:10 CST, before the run. No data; nothing fitted.

**Why.** The wider gate check (`PLAN-3-wider-gate-check.md`, `runs/wider-gate-check.json`) found a cost I had declared would not be there: with no load, the product form shortens the trigger's own front (β = 20: 153 and 148 moments against the additive form's 170 and 159, and 181 with no gate; intervals below zero in three of the four no-load cases at β = 20 and 10). It cuts stray firings at every setting and lengthens the front under load.

**The reading to be tested [R].** Under the product form a cell that fired on persuasion has, in the moment it is lit and passing its message on, usually no lit neighbour of its own (the one that persuaded it has gone dark), so its gate relaxes in exactly the moment it is sending. Under load there is slack to spare; with none, a tired front dies of it.

**The arm.** One change to the product form: a cell counts as excited by a neighbour that is lit now **or was lit one moment ago**.

E = (max(lit neighbours now, lit neighbours one moment ago) + outside event) × (1 + κ_π·newly read)

A persuaded cell keeps its gate for the moment it sends. A stray cell had no lit neighbour then or now, so its gate stays at the baseline. It uses only the cell's two neighbours, one moment back: still inside the cone.

**Seen before this plan.** The two gate checks. Nothing has been run with this arm.

## What is run

As `PLAN-3`, same protocol (trigger at the first moment; a run ends at its first dark moment or at 300), on fresh seeds 7100 to 7199. Arms: no gate; additive slow and fast; product slow and fast; hold slow and fast. β = 20, 10, 6, 4; load 0 and 0.3. Bootstrap as before, generator seeded 20261114.

## Declared expectations

- **H1.** With no load, at β = 20 and 10, the hold arm's front survives no shorter than the additive form's at the same rate (the interval of the difference does not lie below 0).
- **H2.** At every setting the hold arm has no more stray firings than the additive form at the same rate.
- **H3.** At β = 20 with load 0.3 the hold arm's front survives longer than the additive form's (interval above 0).
- **H4.** The hold arm's stray firings against the product form's: reported, no expectation. Holding gates open a moment longer may let more through.
- **H5.** A stray firing between two cells at baseline is still not passed on at zero noise, at either load, and the trigger's front runs 290 cells: checked before the run as a test, not as a result.

Every arm and setting is reported, pass or fail. Output: `runs/hold-variant.json`.

## Not run (note added 17:31 CST, 2026-11-09, after the checksum; the checksum is of the text above this heading)

Billy ordered this session to stand by at about 16:10, before the run started. At about 17:20 the theory session's instruction, relayed by him, was: do not run it (`ORDER.md` section 9). Only the two zero-noise properties of H5 were checked, before the order: a stray firing between cells at baseline is not passed on, and the trigger's front runs 290 cells, at both rates and both loads. The arm's code stays in `py/for_theory.py` (`ProductHoldField`), unused.
