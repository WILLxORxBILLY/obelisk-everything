Taken as given from your note: equal pull across and down stays the baseline, the balance between them stays an open setting, and no across tilt is adopted.

Both checks are done, and so is the comparison of Join 1 with the repaired Join 2. Four checkers rebuilt the models blind, from a written definition only, and 74 of their 75 numbers matched mine. The 75th was the same slowly falling quantity read at a different time; the two codes agree at equal times. Two more checkers attacked the readings: five held, six held with corrections that are now in, and one failed as I had worded it and is corrected below. Everything here is an unapproved candidate. W-097 and W-098 are used and left open, `L2` is not computed from any of it, and S45's `L3` is untouched.

## The short answer

- **The hold was not a grid artefact.** With the pull's speed held fixed while the grid is refined, the across-only pull keeps half the amount inside distance 1 for about 690 units of t. The grid of 6 gave 16, so it understated the hold about 40 times.
- **It is still a trap that empties, not a bound state.** With no loss and an open exterior, no resting state can hold a share, whatever the pull. Every run at that pull speed ended on the same falling law as no pull at all.
- **A dense start only looks held.** The trap loses a nearly fixed amount per unit t, about 0.01, whatever it holds. The time to lose half therefore grows with the start, a little faster than in proportion.
- **The across arm holds by piling the amount toward `A`.** At that pull speed, three quarters of the inside amount sits in the 0.5% of the inside count nearest the centre line. That is the collision with W-099 your note names.
- **Balanced pull delays and never holds.** With the speed fixed the delay settles at about 4.8 times the no-pull time, where the grid of 6 gave 1.6.
- **Join 1 and the repaired Join 2 both settle under refinement,** at second order, to least gains 3.7504 and 8.643. My earlier "about 8.67" for Join 2 is withdrawn. Both have three rest states. They differ in how much amount they hold, in how sensitive they are to the loss, and in how their faint middle state depends on the surface next to `A`.

Two terms used below. **Pull speed** is the distance per unit t the pull would move amount at full reply: `θ` times the cells per unit distance times the ceiling of `g(b)`, which is 4 in these runs. Speed 24 is `θ` = 1 on the grid of 6; speed 240 is `θ` = 10 there. **Fitted rates** are a second way to put the same pull on a grid: the two rates on a link are set so the density ratio across one cell is exactly what that drift gives in the continuum, with the same net drift. The rule as written gives a ratio of 1 + `θ·g` per cell where the continuum gives e^(`θ·g`), which is why it is slow to converge.

## Check 1: pull speed fixed, grid refined

Time for half the start to leave distance 1, at pull speed 24, start density 50, no loss:

| Pull | Rule | Grid 6 | Grid 12 | Grid 24 | Grid 48 | Reading |
|---|---|---|---|---|---|---|
| None | | 0.123 | 0.122 | 0.121 | 0.121 | 0.121 |
| Balanced | as written | 0.198 | 0.277 | 0.369 | 0.461 | still rising |
| Balanced | fitted | 2.19 | 0.722 | 0.577 | 0.581 | about 0.58 |
| Across twice down | as written | 0.73 | 3.48 | 15.6 | not run | still rising |
| Across twice down | fitted | 93.7 | 82.9 | 85.1 | not run | about 85 |
| Across only | as written | 16.2 | 150 | 378 | 525 | still rising |
| Across only | fitted | 559 | 629 | 652 | 670 | about 690 |

- **Across only:** the fitted rule has nearly settled; the rule as written is climbing toward the same region and is not there at grid 48. A straight-line fit in cell size puts the two limits at about 690 and 670. That they share a limit is plausible, not shown.
- **Balanced:** the fitted rule settles at about 0.58, which is 4.8 times the no-pull time. The rule as written is still rising at grid 48. On the grid of 6 the rule as written understates the delay and the fitted rule overstates it (2.19).
- **Other tilts** (fitted, grid 24): across to down 4:3 gives 12, 4:1 gives 233. A pull tilted toward down empties faster than no pull: 0.075 at 1:2, 0.036 for down only.
- **A weaker pull, speed 6:** the balanced delay is 0.185, 0.235, 0.278, 0.308 as written and 0.257, 0.290, 0.314, 0.329 fitted on grids 6 to 48. The two close on each other and head for about 0.35, which is 2.9 times no pull.

## Check 2: trap or bound state

**No resting state can hold a share (a standard argument).** At rest the amounts would have to be a resting distribution of a walk that is the plain medium everywhere outside distance 1. Such a distribution has the same density all the way out, so its total is infinite. This holds for any pull of bounded strength and any grid. It shows there is no bound state; it does not by itself show every run empties.

**A pull held fully on only raises a constant (closed formula, checked).** If the across pull is held at its ceiling everywhere inside, the inside share times t tends to (2e^G − G² − 2G − 2)/(2G³), with G the pull speed. That is 1/6 with no pull and 1.752 at G = 6. The grids of 12 and 24 give 1.38 and 1.56, approaching 1.752 at first order.

**The pull as written switches itself off.** It is made by the amount inside, so as the amount leaves it weakens, and the share ends on the no-pull law: share times t tends to 1/6. For a start of 50, measured values at t near 900,000 are 0.166 to 0.168 at pull speeds 6 to 48 with either rule, and at speed 240 with the rule as written. The densest start, 5,000, is at 0.19 there and still falling.

- **The earlier strong case** (as written, `θ` = 10, grid 6, start 50) read 0.986 inside at t = 20. Half is gone at t = 2,450, nine tenths at 4,470, and then it follows the no-pull law.
- **Start density** (fitted, across only, speed 24, grid 12): the time to lose half is 0.23, 34, 629, 8,711 and 99,700 for starts of 0.5, 5, 50, 500 and 5,000. The loss in the held phase is about 0.012, 0.010 and 0.009 units of amount per unit t for starts of 50, 500 and 5,000, where a start of 50 holds 16.6 units.
- **Why the loss is fixed:** the pull exists only where the pile keeps the stores charged. At the edge of that zone the density sits where the stores stop charging, and an open exterior drains a region held at that density at nearly the same rate however much is piled inside. A checker confirmed it directly: the density just outside distance 1 is 0.041 for a start of 50 and 0.047 for a start of 5,000.
- **Where the amount sits** (fitted, grid 24, speed 24, near t = 5): the share of the inside amount within a sixth of the base radius of the centre line is 0.5% with no pull, 3% balanced, 23% at 4:3, 49% at 2:1, 66% at 4:1 and 76% across only. That region is 0.46% of the inside count.

The picture above shows the share still inside against time for these six pulls. Each holds for a while, drops, and joins the same falling line.

## Join 1 against the repaired Join 2

Loss 4 per unit t (1/9 per unit m on the grid of 6), open exterior, physical rates held fixed under refinement. Join 2 uses the surface speed and the reply conversion that equal the earlier run on the grid of 6.

| | Join 1 | Repaired Join 2 |
|---|---|---|
| Least gain, grids 6, 12, 24, 48, 96 | 3.7550, 3.7514, 3.7507, 3.7505, 3.7505 | 8.5669, 8.6237, 8.6381, 8.6417, 8.6426 |
| Limit, and how it is approached | 3.7504, second order | 8.6429, second order |
| Same, counting surface cells by their true share | 3.7504, second order | 8.643, first order |
| Rest states above the least gain | three | three |
| Lit state at gain 12: `U` | 6.698 | 23.50 |
| `U_core` | 2.775 | 10.63 |
| `M_core` (bare count: 0.375) | 0.3700 | 0.3714 |
| `M` | 0.7896 | 0.7692 |
| `Λ` per unit t | 15.69 | 51.47 |
| Surface taking per unit t | none | 10.08, of 104.07 made |
| Middle state at gain 12, total, grids 6 to 96 | 0.0277, 0.0199, 0.0168, 0.0157, 0.0153 | 2.815, 2.872, 2.887, 2.891, 2.892 |
| Least even start that lights at gain 12, grids 6 to 48 | 0.160, 0.125, 0.106, 0.098 | 6.30, 6.41, 6.44, 6.45 |

The lit-state rows are limits extrapolated from grids 24, 48 and 96.

- **Three rest states, both joins.** Silence, an unstable middle state and a stable lit state. Nudged up 3% the middle state goes to the lit state; nudged down 3% it goes silent. The lit state is reached from the top, from itself doubled or cut to 0.6, and from just above the middle state, to 8 digits. A checker's search from 200 to 300 starts per case found no other rest state. Those tests are on grids of 12 or less.
- **The diagonal cell correction.** Both share rules reach the same limits. For Join 2 the file's half share converges at second order and the true share only at first order, because Join 2's arrival and taking are tied to the amount in the surface cell. A checker confirmed the reason: rescaling the surface speed cell by cell restores second order and the same limit.
- **The faint middle state is where they differ most.** In Join 1 the across arm brings a whole level layer onto a ring that shrinks to nothing at `A`, so arrivals per unit of surface grow like 1 over the distance from `A`. The stores next to `A` then fill at any density and reply to the whole top layer. So Join 1's middle state and its least start need a fine grid: the least start at gain 12 falls from 0.160 to 0.098 and is still falling. Join 2 takes its arrivals from the surface cell itself and has no such growth. Least gains and lit states are not affected. This bears on W-099, where the surface runs all the way up to `A` with no cutoff.
- **Amount.** At gain 12 Join 2 holds 3.8 times Join 1's amount inside distance 1. Inside distance 1 both stay spread almost like the bare count.
- **Sensitivity to the loss.** With the loss at 1, 4 and 16 per unit t the least gain is 3.364, 3.750, 4.958 for Join 1 and 4.944, 8.643, 19.63 for Join 2. My reading, not separately tested: the loss is Join 2's only sink in the bulk, where Join 1 also gives amount up everywhere inside.
- **Join 2's own constant.** Surface speeds of 1, 4 and 12 times the baseline give least gains 8.643, 3.776 and 2.545.
- **The split between the arms (W-098, left open).** All down, even, all across gives 3.894, 3.750, 2.818 for Join 1 and 10.83, 8.64, 11.60 for Join 2.
- **Unchanged from before:** both budgets hold to rounding, and the exterior profile is the same function in both joins.

## What is not settled

- **The rule as written has not converged at grid 48** for the balanced and across-only pulls at speed 24. Its limit is extrapolated, not reached.
- **At pull speed 240 the hold time in the continuum is not established.** It is 2,450, 4,690 and 6,650 as written on grids 6, 12 and 24. With fitted rates the grids of 6 and 12 still hold more than 99% in single cells at t = 900,000, which is a grid too coarse for that speed; grid 24 gives 7,180 and a checker's run on grid 48 gives about 12,800.
- **That every run empties is shown by the runs, not proved.** The argument above rules out a resting state only.
- **Join 1's least start at high gain is not converged,** and no limit should be quoted for it.
- **Uniqueness of the lit state is not proved.** The searches were on grids of 12 or less.
- **The exterior is a slab,** with nothing flowing through the top or the bottom. That is my added choice, as before.

The run code is scratch only, at `/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad/j3.c` and `/private/tmp/claude-501/-Users-will-Developer-obelisk/6594689d-5c8a-40be-a9cc-7d0156db8cfa/scratchpad/rest.py`. It will not survive a cleanup, and nothing was written to the repository.

## One question

My pick: the travelling amount carries on undiminished, which is Join 1, kept as the baseline with the repaired Join 2 beside it. Your earlier words were that the arms are "geometric reference angles / setpoints, not physical channels jumping across empty space". My reading of that: a store filling by the arms is a reading, and a reading removes nothing. Join 2 instead makes the surface a real taker and needs two constants of its own.

When the surface stores part of what reaches it, is that part removed from the amount that is travelling, or does the travelling amount carry on undiminished?
