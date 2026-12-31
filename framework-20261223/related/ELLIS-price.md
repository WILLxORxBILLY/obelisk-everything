**Saved by the framework session, Dec 30. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`6de84571…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_price_26.pl`) were run here on `993633dc…`; the result matches. First version `70f8074d…`, corrected by `fix_price.pl` to `fix_price_3.pl`. The list is five things, not four; the fifth is where each thing is (fifty-first run). It was written at Billy's "Force the full price". It is about a formulation, against decisions 3 and 4, as it says, and it advises keeping that formulation beside the bare register and not in the chain.
- Lean: `checks/EllisPrice.lean` (the report's `Price.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, standard axioms only). `no_clock_shows`, `strength_is_unit`, `one_number_no_bend` and `plus_no_news` are short: what they say lies in their premises, as the report says of the first.
- `.obl`: `checks/ellis/obl/fiftieth/` holds `P1_tick_or_link.obl` and its generator `gen_p1.sh`, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 6 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Notes from the framework session: P1 shows on a strip of two places and two ticks that a turn of the ring takes links to ticks. [Mine] The same holds on every square or hypercubic net, which has a symmetry swapping a space direction with time, so no comparison on such a net tells ticks from links. Lovelock's theorem (four dimensions, a store of lengths only, at most second differences, a law that keeps its own sums) gives Einstein's law with one free number, as the report says; that a conformal factor alone bends no light is the known fault of Nordström's law. Line 4 is the coupling of matter to lengths (a clock reads the length of its own line); it is apart from lines 1 and 2, and it is the same statement as "matter's store is M times the length of its line". The papers were not read here.
- Then `checks/ellis/computed/fix_price_27.pl` (read first; run 73) was run here on `6de84571…`; the page below is the result (`797f4d49…`), which matches.

# What is the least that must be added?

Agent-written, Dec 30, 2026. Fiftieth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day by the fifty-first run (`HEAVY.md`) and after a review: **it is five things, and not four. One was hidden: where each thing is.**

Runs 41 to 49 built one added formulation, with a pull, news, and a space that grows. It goes against decision 3 ("only those two"). Its price stood in nine reports. This page puts it in one place, and makes it as short as I can. **Whether to keep it is Billy's to say.**

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The price: five things

| | What must be added | Goes against | Without it |
|---|---|---|---|
| **0** | **Where each thing is, once.** Each thing is at a place (51). Only the start must say where, and how fast it goes. From there on it follows (`MOVE.md`, 53) | Decision 3 | No comparing can say it. A place that is other to a thing would take away all weight [Lean: `place_no_thing`, `no_where` in `Heavy.lean`] |
| **1** | **Lengths.** A number for each link between places, ticks among them. On the plain net that is 13 for each place, if a cube is cut into five cells: then none is loose (`LOOSE.md`, 68). So they also say which things are places, and which are next to each other. That choice stood in the start before. It is moved here, and not saved (`CHOICE.md`, 61) | Decision 3 | Nothing in the bare register slows all clocks near a crowd (41), and nothing grows (35, 36) |
| **2** | **One store.** All lengths together have a store, and as they really run, a small change of any one of them costs nothing. The store is area × gap on the finest net that has lengths. On a coarser net it is what is left when the finer lengths have settled (`SCALE.md`, 64) | Decision 3 | Lengths do as they like. By chance alone, news smears like heat (43). That rule comes from no store [Lean: `smear_no_store`] |
| **3** | **News never carries less than nothing.** That is: a link from a place to itself (a tick) counts the other way (`BOX.md`, 67) | ~~Decision 4~~ Decision 3 only | A tick may count like a link. Then there are no waves [Lean: `plus_no_news`] |
| **4** | **Things go by the lengths.** A thing acts as often as its line is long | Decision 3 | No clock shows any of it [Lean: `no_clock_shows`] |

**The second and the fourth were never on my lists.** I used them from run 44 on without saying that they are supplied. That was a fault.

~~Why the third goes against decision 4:~~ It does not, as the sixty-seventh run saw (`BOX.md`). A place is an item that is kept, so at the next tick it is the same item. A tick joins it to itself, and nothing tells its two ends apart. A link joins two places, and something tells these apart. So the present comparisons tell the tick from the links. [.obl: U1, U3] That the tick counts the other way is still supplied. I had written: the law must know which edge is a tick and which is a link. In a strip of two places and two ticks nothing that compares can tell. [.obl: P1] Nor on the whole plain net: it looks the same with the ticks and a direction of space changed over. [Mine] It is only in how the things were made.

## What went off the list

| Was on the list | Why it can go |
|---|---|
| Places that stay | They are items of the start, other to their neighbours and silent to all things. Items are kept, so they stay (51) [Lean: `two_parts` in `Heavy.lean`]. But by decision 3 they also make new places (58), and if the size of one act is added, new ones are needed (`VOID.md`) |
| What each new value is made of | Follows from 2. The store fixes the next value from the neighbours, the value itself, and the one before. So each place waits for them [Lean: `made_of`, `act_of_news`] |
| That something is kept (43) | Follows from 2, with ticks that are all alike [Lean: `kept` in `News.lean`] |
| One strength | It is only the unit in which matter is counted [Lean: `strength_is_unit`] |
| That matter keeps its amount (48) | Follows from 2 for weak pulls, since the store does not feel a move of the places [Lean: `matter_unseen`, `amount_stays`] |
| At most two steps (44) | Not supplied, but the grounding rule: what reads more must have a reason [Mine] |
| What an empty cell holds (48) | Not needed for the pull, the news, or growth. By the grounding rule it stays out until something needs it. **Nature does.** And if space is closed and this formulation is to hold for the whole run, that needs it too (`LOSS.md`, 56) |

## What the start must give

- Two parts that are silent to each other: places, and things.
- Room for a net of three directions. With two there is no such news (44). Which net it is, the lengths say: the same things can be a cube and a row with a branch (61). Its boxes have right angles, since a lean would need a reason (`BOX.md`, 67).
- How much matter, and how fast space grows at some size.
- Many cells: about a million or more (47), and about 60,000 places round the sun at Mercury's distance (54).
- For nature also one number: what an empty cell holds. It may stand in the law or in the start (48).

## What you get for it

| | Beside nature |
|---|---|
| The pull falls with the square of the distance (42) | fits |
| Clocks go slow near matter, all alike (42, 46) | fits |
| Lengths stretch by just as much (45) | fits, to about two parts in 100,000 |
| News goes at one speed, and nothing seen outruns it (43, 46) | fits, to about one part in 10¹⁵ |
| It has just nature's two shapes (44) | fits; one number at each place is ruled out by about 10²³ |
| One direction of time (46) | fits |
| Space with matter must grow or shrink. By Friedmann's law: shown for equal cells only (47) | fits, with the number for the empty cell |
| Light from far away arrives stretched (47) | fits |
| Things go straight on, and fall near matter, by Newton's law (53) | fits |
| The orbit of Mercury (53) | fits on a fine net: 43 seconds in a century (`SHELLS.md`, 54). With 12 places round the sun it would be 53 |
| Inside the edge of a black hole (55) | nobody can see it. The rule goes on past the edge, and it ends after a finite count of ticks, as Einstein's law does (`EDGE.md`). Items are kept all the same (`LOSS.md`, 56). But there line 4 does not only slow a pair, it stops it. That is decision 3 broken at its sharpest |
| A black hole shines (57) | not with these five. It would take a sixth, the size of one act. (That sixth is now struck in both ways that are known: `VOID.md` and `SHORTS.md`.) Then line 3 holds only in the mean, and the places must fall in (`SHINE.md`). Nobody has seen it from a hole |
| Empty cells do not weigh much, though they are not still (58) | fits only if new places are made while space grows. If the places stay, nature strikes it (`VOID.md`). No turn makes them. The start must hold a spare item for each, or they are given from outside, and they must be born slowly (`PLACES.md`, 59). One rule says when: where a link has got too long (`UNFOLD.md`, 60). They go in by linked pairs, one pair on each link that is too long, and so cubes are cut in thirds (`THIRDS.md`, 69). A part can get finer by itself, the cells stay healthy at the seam, and the news goes through it (`BOUNCE.md`, 70). A cut needs a tick of its own. Then long news goes on. But each new place brings two numbers that no line settles (`MOMENT.md`, 71). ~~One rule settles them: a cut can be taken back at once (`SETTLE.md`, 72).~~ With that rule short waves grow at each cut. **The least gap** settles them, needs no number, and lets short waves die out (`SHORTS.md`, 73). But with acts of a size each cut makes waves out of nothing, 1.6 or more for each old one. So for a size of acts in the lengths this way is shut as well |

**None of this is new.** In fine nets it is Einstein's law. For smooth space D. Lovelock proved in 1971 that nothing else can come from a store that reads only lengths, by no more than two steps, in three directions and time: just Einstein's law, with one free number for empty space. That is lines 1 and 2, and it gives the same free number. New here is only the road.

**And so far it predicts nothing that Einstein's law does not,** but for what happens at the size of one link. That size is not given. `TRACE.md` (65) says what that is: short news lags behind (by an exact rule that follows from line 2 if the boxes of the net have right angles, `WAVES.md`, 66; the grounding rule says that they have, `BOX.md`, 67), and fast things must shed it. Rays from space then allow only links shorter than about 16 Planck lengths, or between 3 × 10⁻¹¹ and 5 × 10⁻⁵ metres, if acts have a size. Without a size of act only the second is left.

## Can it be had for less?

- **One number at each place, for all lengths and ticks there.** That would give a pull, news and growth. But then light is not bent at all. [Lean: `one_number_no_bend`] Nature bends it. This was G. Nordström's law of 1913. [From general knowledge]
- **Numbers for clocks only.** Then light is bent by half (45).
- **No store.** Then there is no law to speak of.

T. Clifton and others (2012) list what one must give up to have another law than Einstein's: only lengths, no more than two steps, four directions, a law that comes from a store, or that it reads only what is near. All five are kept here. [Mine: the match of the lists]

## What it does to the rest of the chain

- The lengths enter no comparison. So what is proved in the bare register stays proved. [Mine]
- **One step does not go with it: 146, acts by chance.** Here each place waits for its neighbours.
- It would take lines 5 and 6 off the short list. It does nothing for the others.

**What I would do:** keep it as a formulation of its own, beside the bare register, and not in the chain. By the grounding rule it is an added assumption. Its only reason is that nature has gravity. That is a good reason, but it is not a derivation.

## Beside Ellis

Ellis (2006) says that in cosmology "the distinction between laws and boundary conditions becomes blurred". Here that happens with one number: what an empty cell holds can stand in the law or in the start, and growing space cannot tell. For the rest the line is sharp: the five things are law, and the net, the matter and the speed are start.

## What is not shown

- That no shorter list does it. Each of the five is needed for what is named beside it, but another set might do as well.
- One act for all lengths together on the net. It is shown in pieces: at rest, small waves, and closed spaces of equal cells.
- What makes the waves.
- **What matter is.** Which made things carry how much is still a choice.

## The next reduction

By line 4 a thing counts by the length of its line. The register has things of many lines. **So the question to force is: how much does a made thing weigh?** (`HEAVY.md`: all weigh the same. A body weighs the count of its lines.) If each line counts the same, then it is a count of lines, and matter comes off the start as a free number.

## How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Price.lean`: 10 theorems. No gaps in the proofs, only standard axioms. Numbers in round brackets are earlier runs, which name their own proofs.
- `made_of` is about one number at each place, as in run 43. For all lengths together it is the same step, but not worked out.
- `no_clock_shows` is one line: what it says lies in what it is given.
- One `.obl` file, 6 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- Papers: T. Clifton, P. G. Ferreira, A. Padilla and C. Skordis, "Modified gravity and cosmology" (2012), arXiv:1106.2476, section 2.4.1, read in part; it gives Lovelock's theorem. G. F. R. Ellis, "Issues in the philosophy of cosmology" (2006), arXiv:astro-ph/0602280, section 7.1, read in part. D. Lovelock, J. Math. Phys. 12, 498 (1971), by its record.

| File | Holds |
|---|---|
| `Price.lean` | What went off the list, and why nothing cheaper will do |
| `P1_tick_or_link.obl` | By comparing, a tick and a link of one strip cannot be told apart |
| `gen.sh` | Writes P1 |
