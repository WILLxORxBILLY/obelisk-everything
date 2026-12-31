**Saved by the framework session, Dec 31. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`5b675688…`), after the latest fixes from `checks/ellis/computed/` (read first; last `fix_void_2.pl`) were run here on `962d8f4b…`; the result matches. Earlier: `3a36271a…` by `fix_void.pl`. It was written at Billy's "Force the empty weight". Sections 1 to 4 are about the added formulation with the size of one act added; section 5 is about the bare register, as it says at its head. Fixes that came with it were run here: `fix_shine.pl` (SHINE, to `c57fb682…`, with `fix_shine_lean.pl` for `Shine.lean`), `fix_empty_6.pl` (EMPTY, to `d874f5a6…`), `fix_price_10.pl` (PRICE, to `d2dcaa03…`), `fix_short_42.pl` (SHORT, to `80accc3a…`), and `fix_content_9.pl` (CONTENT, to `2409193f…`); each result matches.
- Lean: `checks/EllisVoid.lean` (the report's `Void.lean`; Mathlib v4.15.0, stands alone). It matches the session's sha256 and compiles (exit 0, no `sorry`, 7 theorems, standard axioms only). `like_light` takes the share e / a as given, and `like_content` takes the number of places V / b³ as given.
- `.obl`: `checks/ellis/obl/fiftyeighth/` holds `Y1_new_place.obl` and its generator `gen_y1.sh` (the report's `gen.sh`), which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 6 judgments, and each, flipped, is refused as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/void.lean` (read first), compiled here with `leanc -O3`, gives the report's numbers: mean pace 2.387602 on grids of 20, 40 and 80; energy × link 1.000020, 1.000019, 1.000020 at links 2, 3, 4; the row's remainder −0.130954, −0.130900, −0.130900 against −π/24 = −0.130900; a link of at least 0.001909 m.
- Note from the framework session (taken in by `fix_void_2.pl`): the new places of section 2 keep the links' length, and those of section 5 do not: a made place is a short cut, so it makes some ways shorter (`short_cut`). So section 5 does not give section 2's places, as the report says ("not yet these"). Also, `like_content`'s push is minus the density, the way a cosmological constant behaves; under Einstein's law that weighs. It is unseen only under the law that leaves contents alone (`EMPTY.md`, Ellis and others 2011), so point 2 of the answer holds under that law only.

# What do empty cells weigh, if they are not still?

Agent-written, Dec 31, 2026. Fifty-eighth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: answers 2 and 3, sections 1, 2 and 5.

The question left by `SHINE.md`: a black hole shines only if empty cells are not still. Then each swing in them has a least share. There are very many swings. What do they all weigh? In smooth space physicists get a number that is wrong by 60 to 120 powers of ten.

**This is about the added formulation (`PRICE.md`), with the size of one act added.** Section 5 is about the bare register. Whether to keep any of it is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

It hangs on one thing: **do the places stay, or are new ones made while space grows?**

1. **If the places stay, the empty cells weigh like light.** Their weight thins out as space grows, and it pulls. [Lean: `like_light`; Program] Every law sees it, Ellis's as well. [Lean: `seen`] **Then nature strikes it,** unless a link is longer than two millimetres.
2. **If new places are made, so that links keep their length, the empty weight is content.** [Lean: `like_content`] By the law that leaves contents alone, nothing sees it, however much it is. [Lean: `unseen`] That is the law of Ellis and others of 2011. By Einstein's own law it would still weigh.
3. **So the size of one act, together with nature, forces new places.** They are of a kind that no turn makes (section 5, and `PLACES.md`). "Places stay" (`HEAVY.md`, `EXPAND.md`) cannot be kept beside it. The shine asked for the same (`SHINE.md`).
4. **What is seen in any case is differences.** Between two walls a small part is left that knows nothing of the link. [Lean: `row_sum`; Program] Nature shows that part.
5. **The bare register can make new places.** What two neighbouring places make is a place again. [Lean: `place_again`; .obl: Y1] But it is a short cut, and not a place in between. [Lean: `short_cut`; .obl: Y1]

---

## 1. If the places stay

On the plain net in three directions, the mean pace of a swing is 2.388 over the link. [Program] So each cell has the share 1.19 h over the link. When space grows and no place is added, all links get longer, and each share gets less. The number of swings stays.

So with N cells of edge a, the energy is N e / a, and the content is N a³. Then the energy goes down as content goes up, with a push of just a third of the density. [Lean: `like_light`] **That is what light does.** The program let the net grow to four times its size, with all swings running. Energy × link stayed the same to two parts in 100,000.

Does the law see it? In `EMPTY.md` there is a law that compares only such changes as leave each content as it is. Take two blocks with the same content. Their shares are the same only if the blocks are alike. [Lean: `seen`] So it is seen.

**Nature.** In the first minutes there was at most about 0.3 kinds of neutrino more light than we know of [Standard]. So a link would have to be longer than 1.9 mm, for one kind of swing that counts with a plus. [Program] (The sum is made with today's numbers. Both thin out alike, so it holds for all times. Kinds that count with a minus could take a part away, or all, if they match to 120 places.) But light with waves far shorter than that goes straight through space. So this is struck.

## 2. If new places are made

Let new places come as space grows, each with its least share, so that a link keeps its length b. Then the number of places goes with the content, and so does the energy. The density stays, and the push is just minus the density. [Lean: `like_content`]

Now take again two blocks with the same content. They have the same share, whatever e and b are. [Lean: `unseen`] **So by that law the empty weight drops out,** even if it is 10¹²⁰ times too much. What is left is the one number that the start gives (`EMPTY.md`).

This asks less of line 2 of the price, and not more: only changes that leave contents alone must cost nothing. But then "matter keeps its amount" must be said by itself, as in `EMPTY.md`.

## 3. Beside Ellis

**He was here before, for smooth space.** G. F. R. Ellis, H. van Elst, J. Murugan and J.-P. Uzan (2011) write that by the usual law the empty weight is "a blatant contradiction with observations". By theirs, matter enters "only in terms of the inertial mass density", which "vanishes for a vacuum". So "the vacuum energy has no gravitational effect".

**The net adds a condition.** That density is the energy and the push together. It is nothing only if the push is minus the energy. For places that stay it is 4/3 of the energy, and not nothing. So **his way out works on a net only if new places are made.** For smooth space one takes it as given, since there no one can tell that he is at rest. I have not found this said about nets in what I could read. That does not say that it is new.

They also write that this "does not solve" why the number has the value that it has. That stays so here.

## 4. What is seen: differences

Take a row of L links between two walls. All its swings together have an energy that can be had in closed form. [Lean: `row_sum`] It has three parts [Program, for 10, 100 and 1,000 links]:

- 2h/π for each link. That is content.
- −h/2 for the two walls.
- **−π h / (24 L). In it there is no link at all.**

So two walls pull each other, and the pull is the same for each net, however fine. That is what H. Casimir found in 1948, and it was measured [Standard]. So the shares are real, and still their sum need not weigh.

## 5. Where new places could come from

`HEAVY.md` took places as items of the start: other to their neighbours, silent to all things. But by decision 3, two that are other are ready, and what is ready fires (step 81 of the chain: only others make, and all of them do). So neighbouring places act on each other. What do they make?

- **A place.** It is silent to all that both are silent to, so to all things. It is other to both. [Lean: `place_again`; .obl: Y1] So turns make places all the time, and in the bare register that cannot be avoided. (I first wrote that they "cost nothing that is not there already". But they never make a plain net larger: see `PLACES.md`.) That places stay the same in number was put in by me. [Mine]
- **But a short cut.** In a row a, b, c the place made of a and b is next to c as well. [Lean: `short_cut`; .obl: Y1] So one gets from a to c in two links as before, and longer ways get shorter (35). It does not fill the link between a and b.
- **And too many.** If each link makes a place at each beat, places more than double each time. Nature needs one new place for each one in about 10⁶⁰ ticks, if a link is 10⁻³⁵ m. [By hand]

So the register gives places, but not yet these. (`PLACES.md`: the right ones must be in the start, each as an item of its own. From there they can unfold.)

## 6. What is not shown

- That space with new places keeps the law of the store. I took it as given that each new place comes with its least share, and that this costs what the push gives back. (`PLACES.md`: that holds if a place is born slowly. At one stroke it leaves about two units of energy. B. Foster and T. Jacobson found that in 2004.)
- Swings of matter. Some kinds count with a minus [Standard], and could take away a part.
- The swings of the lengths themselves.
- Which place is made where, and when.

## 7. The next reduction

Three things now ask for new places: the shine, the empty weight, and the count that keeps up with content (`CONTENT.md`). The register makes places, but they are short cuts, and too many. **So the question to force is: which new places does growing space need, and can the register make them?** (`PLACES.md`: independent ones, and no. It can only unfold them from the start.)

## 8. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. `Void.lean`: 7 theorems. No gaps in the proofs, only standard axioms.
- One `.obl` file, 6 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `void.lean`: grids of 20, 40 and 80 places in each direction; growth with ticks of 0.02.
- Papers: G. F. R. Ellis, H. van Elst, J. Murugan and J.-P. Uzan, "On the trace-free Einstein equations as a viable alternative to general relativity" (2011), arXiv:1008.1196, read.

| File | Holds |
|---|---|
| `Void.lean` | Sections 1, 2, 4 and 5 |
| `Y1_new_place.obl` | What two neighbouring places make |
| `void.lean` | The program for sections 1 and 4 |
| `gen.sh` | Writes Y1 |
