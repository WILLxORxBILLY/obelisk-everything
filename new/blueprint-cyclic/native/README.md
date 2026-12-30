# Native cyclic controls

Run from the study directory with Python 3.10 or later and the archived evaluator from the December replay.

```sh
python3 -B native/check.py /path/to/obelisk-lang
/path/to/obelisk-lang run native/Pack.obl
```

The first command checks 40 native judgments including 10 expected refutations. It uses standard Python libraries, verifies source and receipt digests, and independently computes all evaluated columns, occurrence counts, decoder tables, first collisions and Force witnesses. The second command prints a single receipt. The general capacity arguments are separate from these finite controls. All letters, clock labels, initial populations and receipt interfaces below are supplied explicitly.

## Two letters and an extra predecessor

Use three displays x, y and z. The pair of indicators (Y,Z) encodes them as 00, 10 and 01. Letter 0 sends x, y and z to x. Letter 1 sends x and y to y and is disabled on z. To implement the reset on legal rows, flip Y when it differs from the requested letter and flip Z when it is set. The controller must have the old indicators for these commands. An inverse receives the supplied letter, clock stage, next code and one digit D. It has no access to either old indicator or command.

For a stationary implementation with receipt radix two, the two necessary inequalities are

    x + y + z ≤ 2x
    x + y     ≤ 2y

Here the letters x, y and z in the inequalities stand for copy counts. Adding forces z ≤ 0. Initializing z requires z ≥ 1, so no finite stationary capacity exists.

The finite controls use **public stages and admission of a new original start at every stage**. Every stage has at least one copy per display. Number each letter's eligible old copies in order x, y, z, then by increasing local copy. The encoded integer k splits into the next copy floor(k/2) and the digit D = k mod 2. Each destination requires the ceiling of its incoming count divided by two. Starting at one copy per display gives the following trace.

| Stage before dispatch | x, y, z copies | Sources for 0 | Sources for 1 | Next x, y, z | Padded pair |
|---:|---|---:|---:|---|---|
| 0 | 1, 1, 1 | 3 | 2 | 2, 1, 1 | x copy 1, D=1 |
| 1 | 2, 1, 1 | 4 | 3 | 2, 2, 1 | y copy 1, D=1 |
| 2 | 2, 2, 1 | 5 | 4 | 3, 2, 1 | x copy 2, D=1 |

The stages expose a growing minimum with this admission policy. A fixed initial population alone supplies no z to the second stage. With only those reachable codes and a clock the width vector would evolve through (2,1,0) and (2,2,0), staying there. The distinction matters when interpreting a clocked simulation.

[Pack.obl](Pack.obl) uses the clock bits first, mid for stages 0, 1, with neither bit for stage 2. The current local copy is C. The next copy is 2 hi + lo. Of 24 calls, 21 are enabled. Disabled rows retain the old display with zero index outputs and enabled = 0. They contribute no transitions. Dropping D merges the x and y origins on stage-zero letter 0. At stage one both copies of x also collide without D even if the flip commands are saved. Dropping clock information merges the initial y copy at stage zero with x copy 1 at stage one.

[Unpack.obl](Unpack.obl) enumerates every allocated next code, both letters and both digits at each stage. It checks the target, rejects padding, decodes the old display and copy, checks availability, and replays the interval split. The old registers are inert on a rejection. The independent checker confirms a bijection between the 21 enabled rows and exactly 21 of the 60 inverse proposals. The other proposals contain 36 wrong endpoints and three padding digits. It then follows and reverses all 35 legal words ending at stage three from fresh starts at stages 0, 1 and 2, using the actual evaluated wire tables.

## A nonbinding entrance and a correlation test

[Separate.obl](Separate.obl) moves z's only edge into a third letter E. The unlabelled graph stays the same. Each repeated target letter has two sources and the new letter has just one. With a single copy per display and one receipt bit, D = Y and the identity of the external letter supply the old indicators on every enabled call. Erasing that identity makes z on the external call collide with x on ordinary letter 0. In particular, the union graph alone misses the difference between the two controllers.

[Couple.obl](Couple.obl) applies actual native turns on a target register using an unchanged actor. In the four supplied initial cases the measured bits are X,Y. One turn gives (X, X XOR Y) and a second turn restores Y. Under equal row weights, keeping Y=0 before the turn gives support {00,11} afterwards. Keeping Y=1 instead gives {01,10}. Both separate marginals are fair. Reusing the held X on the fibre X=1 forces opposite target readings in the two cases. The delayed read depends on the joint constraint. Retaining the pair in its original coordinates suffices through both turns.
