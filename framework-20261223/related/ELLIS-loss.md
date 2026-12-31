**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`aa468d18…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_loss_3.pl`) were run here on `b06d63af…`; the result matches. First version `0c694568…`, corrected by `fix_loss.pl`. It was written at Billy's yes to "Shall I force whether what falls past the edge is lost?". Section 1 needs no lengths; the rest is about the added formulation, as it says at its head. Fixes to four earlier pages came with it and were run here: `fix_edge.pl` (EDGE, to `54de36db…`), `fix_empty_3.pl` (EMPTY, to `654719b6…`), `fix_price_6.pl` (PRICE, to `db853f93…`), `fix_short_40.pl` (SHORT, to `a8040750…`); each result matches.
- Lean: `checks/EllisLoss.lean` (the report's `Loss.lean`; Mathlib v4.15.0, stands alone). It is the second version (`3964e6ef…`), made here from `cb08e188…` by `checks/ellis/computed/fix_loss_lean.pl` (read first), which adds `net_goes_on` and `net_stops` (the floor on the net). It matches the session's sha256 and compiles (exit 0, no `sorry`, 14 theorems, standard axioms only; `all_of_it_out_here` and `not_yet` use none). `never_back` and `falls_back` are Friedmann's smooth law; `one_number` holds within the family of shells alike on all sides with one v.
- `.obl`: `checks/ellis/obl/fiftysixth/` holds `U1_fallen.obl` and its generator `gen_u1.sh` (the report's `gen.sh`), which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 6 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Programs: `checks/ellis/computed/room.lean` and `back.lean` (read first) were run here. `room.lean` gives smooth 0.3248 at 3/4 of the edge, and 0.392 at 3/4 for v = 5 (12 places); the curving table (3.58 million at 0.005) is as the report says. `back.lean` at 200 and 400 ticks gives the border 0.471936 both times (smooth law 0.444), and the stopping sizes 0.980, 1.057, 1.214, 1.286, 1.313 for k = 0 to 0.45; 0.5 goes on.
- **Note from the framework session (taken in by `fix_loss_2.pl`: 3/4 is the top in smooth space only): "the most room is at 3/4 of the edge" holds for fine shells only.** In `room.lean`'s own output, for v = 3 and 4 the room "grows all the way to the end", reaching 147 and 100 at 1.001 of the last shell. For v = 5 the top at 0.717 of the edge (0.394) is only a first top: at 1.001 of the last shell it is 42. Only from v = 5.9 up is the room near the end smaller than at 3/4. `room.lean` takes a from the a / speed law of `EDGE.md`; that law is now held by `exact.lean` and `Edge.a_is_speed` (see `ELLIS-edge.md`). `fix_loss.pl` adds that with decision 3 the end does not fit, as the price of line 4.
- Note from the framework session: in the chain, decision 2 with step 83 says that a firing adds an item and its target stays. "Kept out here at their places" goes further, since places are the added fifth line of `PRICE.md`; the report marks that as its reading (section 6). Step 54 is a result of the bare register (`PairLaw.no_last_step`). What section 4 strikes is a closed space that falls back under the added formulation, not a start of the register. So the floor 9m²k > 1 binds only if that formulation is kept to the end. This is the framework session's reading. (Taken in by `fix_loss_2.pl`: the floor binds only if the formulation is to hold for the whole run.) The net's floor 4A³/(27BM²) was computed here from `back.lean`'s store (A = 2π·720 − 6·600·arccos(1/3), B = 600·√2/12, M = 6π²): 0.4719351, as the report says; `back.lean` found 0.471936.

# Is what falls past the edge lost?

Agent-written, Dec 31, 2026. Fifty-sixth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after two reviews: answers 1 to 3, sections 2 to 4, 6 and 8.

The question left by `EDGE.md`: what falls past the edge of a black hole acts only a finite number of times, and nothing of it comes back. But items are kept (decision 2). Is it lost?

**The parts with lengths are about the added formulation (`PRICE.md`).** Section 1 needs no lengths. Whether to keep the formulation is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

| Lost to whom? | |
|---|---|
| To the whole | **No.** An item is kept, and to be kept it needs no act |
| To us out here: what it was when it fell | **No.** An item is its derivation, and all of that was made out here. [Lean: `all_of_it_out_here`] |
| To us out here: what became of it after | **Yes, for good.** Nothing out here ever rests on it. [Lean: `not_yet`] |
| Can it be read from the hole? | **No.** From outside a hole shows one number, its weight. [Lean: `one_number`] |

1. **I take back a clash.** `EDGE.md` said that "an item is kept, and there is no act that keeps it" does not fit. With decision 2 it does fit. What is kept does not change, and so by itself it has no time (`CLOCK.md`). **With decision 3 it does not.** By that decision, what is ready fires. Past the end two kept things can be other and so be ready, and the rule has no act for them. That is the price of line 4 in `PRICE.md`: elsewhere it slows a pair, and here it stops it.
2. **The hole stays for good.** By line 3 of the price, nothing carries less than nothing, so the edge never gets smaller. [Lean: `never_smaller`] (The gap at the edge hangs only on how many places a shell has. Places stay, so it is the same before and after.)
3. **Something comes out for the whole of space, but I first said too much.** If all of space falls back, all lines in it end, and by the added formulation nothing goes on at all. The register would go on (step 54: no step is the last). So the formulation cannot hold for the whole run of such a space. **If one asks that it does, and space is closed, then an empty cell must hold more than a certain amount.** [Lean: `net_goes_on`, `net_stops`, and `never_back`, `falls_back` for smooth space] The decisions alone do not ask it.

---

## 1. What was made out here

Say that an act is out here if something far away can rest on it. Then all that this act rests on is out here too. [Lean: `past_is_out`] A thing that falls in was made before it fell. So every act in its derivation, down to its first items, is out here. By decision 2 those items are still here.

- **So it can be made again,** from the same two parts. The new one reads as the old one does, to everything. [.obl: U1]
- **What it turned out here can even be turned back,** by the one made again. [.obl: U1] A turn done twice leads back, and so does every run of turns. [Lean: `turn_back`, `run_back`]
- **What had a part that was only inside cannot be told from here.** If g is silent to all out here, then f and f with g read alike, and so do the things that they turned. Inside they do not. [.obl: U1; Lean: `cannot_tell`]

## 2. The end never happens out here

- **For no act out here is the end in its past.** [Lean: `not_yet`] That is all that "has happened" can mean, since the register has no "now" (step 90).
- **There is always a cut that meets no end.** Take one shell m, between the edge and the last. Each line that falls in meets it just once. [Lean: `met_once`] So all that ever fell in can be laid out along the tube, at m, with every line still running.
- **There is room for all of it.** With each far tick the tube gets one row of cells longer. At 3/4 of the edge each far tick adds 0.325 times the area of the edge in fine shells, and 0.39 with 12 places on a shell. [Program] In smooth space that is the most. [Lean: `most_room`] On a net it is not: near the end the shells stay larger than nothing and the length a has no bound, so there the room grows again. M. Christodoulou and C. Rovelli found that for smooth space in 2015. By their count there is room for a million solar systems in the hole in the middle of our galaxy.

## 3. What the hole shows

Outside, length × gap is one number for all shells (`SHELLS.md`). Two bodies with the same number have the same ticks and the same lengths on each shell, whatever they were made of. [Lean: `one_number`] So the hole itself tells how much fell in, and not what. (This is for a hole that does not turn and is alike on all sides.)

## 4. The whole of space

A closed space with matter grows or shrinks (`EXPAND.md`). If it falls back, all lines in it end, each after a finite count of acts. Then nothing goes on.

I first wrote that "no step is the last" (step 54) strikes such a start. **That was too strong.** Step 54 is a result of the bare register, and the register would go on. It is the formulation that stops. It stops inside each hole too. The difference is only this: with a hole, the run as a whole goes on out here. With all of space, nothing is left that goes on. So this binds only if one asks that the formulation hold for the whole run. [Mine, after a review]

For smooth space, Friedmann's law says when. Let 2m be the size that a closed space with nothing in its empty cells would reach. Let k be the number that an empty cell holds. The space begins small and grows.

- **With 9m²k above 1 it never falls back.** [Lean: `never_back`]
- **With 9m²k below 1 it never gets past the size 3m.** [Lean: `falls_back`]

**On a closed net of equal cells** the border can be had just as well. Let A l be length × gap of all edges at rest, M the matter, and B l³ the content. The net goes on for good if 27 B M² k is above 4 A³, and stops if it is below. [Lean: `net_goes_on`, `net_stops`]

The 600 cells of `EMPTY.md` have 2m = 1. By the smooth law the border is at k = 0.444, and by the law of the net at 0.4719. The program finds 0.4719. With k = 0.45 the space stops at size 1.31, and with 0.5 it goes on. [Program] So that is why the table in `EMPTY.md` falls back for 0, and not for 0.5.

**So: if the formulation is to hold for the whole run, then either space is not closed, or its empty cells hold enough.** That is a floor, and not a value. It says nothing if space has no end.

## 5. Beside Ellis and nature

- **The hole stays: the same.** "Astrophysical black holes may radiate but they do not evaporate" is the title of his paper of 2013. There "the event horizon always acts as a sink for matter and information". But his reason is another one. For him a hole does shine, and most of the light falls back in. Here nothing makes it shine. Most physicists hold that a hole would go away in the end [Standard]. Nobody has seen either.
- **Is there loss? Against him.** He writes: "Is there information loss? Yes indeed." For him what falls into the end "is inevitably lost". Here it is kept.
- **Why they differ.** For him, what counts is the state. For Obelisk an item is its derivation. In nature an unknown state cannot be made again from outside [Standard], and an item can. So this is no answer to the puzzle that physicists have. That puzzle is about answers that two sides share (`JOINT.md`). If one side falls in, the other cannot read them alone. That stays so here. [Mine]
- **Space as a whole: fits.** Nature has 9m²k above 3 million, if space is closed at all. (With a curving of at most 0.005.) Far above the floor.

## 6. What is not shown

- That the kept items stay out here at their places is my reading of decision 2.
- A hole that turns, or one that is not alike on all sides.
- Whether the floor holds for closed space with unlike cells.

## 7. The next reduction

The hole stays because nothing makes it shine. In nature that shining rests on the size of the smallest act, and none of the five lines of the price has such a size. **So the question to force is: does the edge shine, and what would that cost?** (`SHINE.md`: not with these five lines. With the size of one act added, and places that fall in, it does. Then the hole does not stay for good.)

## 8. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Loss.lean`: 14 theorems. No gaps in the proofs, only standard axioms.
- One `.obl` file, 6 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `room.lean` uses the laws of `EDGE.md`. `back.lean` starts from the store of `EMPTY.md`, with 200 and 400 ticks for each unit of length, and gives the same border.
- Papers: G. F. R. Ellis (2013), arXiv:1310.4771, read in part. M. Christodoulou and C. Rovelli (2015), arXiv:1411.2854, read.

| File | Holds |
|---|---|
| `Loss.lean` | Sections 1 to 4 |
| `U1_fallen.obl` | What fell in can be made again out here |
| `room.lean` | The room inside |
| `back.lean` | When 600 cells fall back |
| `gen.sh` | Writes U1 |
