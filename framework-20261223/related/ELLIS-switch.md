**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 the session gave (`0a5d46a3…`). It replaces the first version of Dec 27 ("The law comes and goes by itself", `493858fd…`, never saved here), after `CHAIN.md` step 83.
- Words, as in `ELLIS-grounded.md` section 1: this page's *line* is an **edge** (a charge plane that places share); a *place* is a charged profile on three edges; *charged* and *uncharged* are step 23's. The Lean and `.obl` files keep their own names; old names are mapped in `ELLIS-grounded.md` section 7, and a *layer* in them is one crossing (F19).
- Lean: `checks/EllisSwitch.lean` and `checks/EllisCrossing.lean` (Mathlib v4.15.0), `checks/EllisCubeSwitch.lean` and `checks/EllisCubeStarts.lean` (core). All match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only). `checks/ellis/computed/Computed.lean` is a program, not a proof. First saved without a rerun; rerun here on Dec 28 (`lean --run`, 55 s): it prints "mixed orders: 1000; came back: 1000; law seen: 4", as the report says.
- `.obl`: `checks/ellis/obl/seventh/` holds K1 to K4 and the two generators. `gen.sh` and `gen3.sh` (read before running, text only) rewrite K1, K2 and K3 byte for byte; K4 is by hand. `obelisk-lang run` decides all 82 judgments, and a planted false judgment in each file is rejected (exit 2). They use `turn`, `compare` and `produce`, so they ran on the stand-in core.
- Results for "every net" hold at all sizes; the cube results are for the cube only. The net must have each two places sharing an even number of neighbours (with three edges at each place: the cube or the tetrahedron, a hand proof not in Lean), so not an open grid. The first headline holds only in a formulation that supplies replacing and acting on all at once. "The crossing picks the law out" is the session's reading. Whether any of it enters the chain is Billy's decision.

# The law and no law are one total

Agent-written, Dec 27, 2026. **Corrected Dec 28** after step 83 of `CHAIN.md`. This page replaces the first `SWITCH.md`, "The law comes and goes by itself". By the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `ELLIS-net.md`: can charged profiles alone, chosen by no one, do the round that puts the law on?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Computed]** = a compiled Lean program, not a proof. **[Mine]** = my reading.

---

## What is taken back

The first version said that the law comes and goes by itself, and that the bit of `ELLIS-net.md` is a count of layers. **Neither holds in the bare register.** Both need two added assumptions:

- **A turn overwrites its target.** By step 83, as corrected on Dec 28, a firing in the bare register adds an item and leaves its target. A formulation may supply replacing (F13, F18).
- **An actor acts on everything it is other to, at once.** Let one line act on only one of its two places. Then the line and the two places are three items other to each other. [.obl: K4] From there, step 83 finds that replacing needs an order, or merges items.

In a formulation that supplies both, the first version stands as it was: every theorem still holds. In the bare register nothing is switched off, and there is no cycle in time. The rest of this page is about the bare register.

## The answer

1. **Yes, charged profiles alone do the round.** Eight charged turns, one for each place, do what the 24 uncharged turns did. One firing makes each of them.
2. **Firing makes the law, and the bare places stay.** On the cube both are there, and they are silent to each other. Their sum is the loops.
3. **The bare places and the law are factors of one and the same total.** Turn by all the bare places, then by the lines. Or turn by the changed lines, then by the places with their loops. Every profile ends the same.
4. **So "law or no law" is not a switch.** It is two ways to write one transformation.

---

## 1. One total

F19 is `T_a T_x = T_(T_a x) T_a`: pass a through x, and the factors change but the total does not.

- **It holds for whole lists.** Let the list a be silent inside. Pass it through any list b. [Lean, every frame: `Crossing.crossing`]
- **Pass three times,** the lines through the places, the places through the lines, and the lines through the places. The total is still the first one. [Lean, every net: `Crossing.same_total`; .obl: K3, all 24 ports of the cube]
- **On the cube the places are then the places with their three loops.** [Lean: `CubeSwitch.comes_and_goes`; .obl: K2]

The loops have the third meaning, the one that neither the place nor the line brought. [Lean, every net: `law_in_the_third_meaning`]

By F14 the two are "mechanically equal as transformations, but differ syntactically and in trace" (F19's own words for its identity). So a question about the total cannot tell law from no law. Only the way it is written can.

**What this gives that the last run lacked.** Firing alone does not pick the law out: it also makes every place with any single loop in j. [Computed, the cube] The crossing does pick it out. Pass whole lists through each other, single out no item, and the law is what the third crossing leaves. [Mine] To *carry out* a crossing still needs an admitted interaction (F19). The equation does not.

## 2. Before and after

- Firing makes the law's profiles from the lines' charges and the places alone. [Lean, every net: `law_is_made`]
- A place before and a place after are silent to each other exactly when what was gained is made of loops. [Lean, every net: `before_and_after`]

> **Curvature at a place is the sum of the place before and the place after.** [Mine, for the name]

Firing never makes a loop alone. But both items stay, so the record holds the loops as their sum. This needs the items kept (step 83).

## 3. Where it fails

**The net.** What is gained is made of loops exactly when each two places have an even number of neighbours in common, for a net with an odd number of lines at each place. [Lean, every net: `closes_iff`, `neighbours`]

- The cube passes.
- With three lines at each place, only the cube and the tetrahedron pass, and on the tetrahedron the gain is nothing. [Mine, by hand, section 6. Not in Lean.]
- Endless square, cubic and honeycomb grids fail. Two places on either side of a third share only that one. So this is not yet about open space.

**The start.** It needs one charge on each line that is not the places' own meaning x. On the cube, with x and j on each line, passing the lists round and round never gives the law with loops in j or y. With all three, it depends on the order in which the lists pass: 4 orders of 6 give it. [Lean: `CubeStarts.lean`]

**The lists.** Whole lists must pass. If the 20 items pass one at a time in a mixed order, 4 orders of 1,000 reached the law. [Computed]

## 4. What this changes in `ELLIS-net.md`

- Section 5 says that whether the round has happened is one supplied bit. With items kept, there is no such bit: both are made and both stay.
- Section 7: eight charged turns do what the 24 uncharged ones did.
- What is still supplied: the net, and one charge on each line. Also, that lists pass whole, if the law is to be picked out.

## 5. How this fits step 83

Step 83 first said that adding is forced and that replacing contradicts the register. I attacked four of its reasons, and the Pusey session had found four at the same time. The step now says: adding follows from the least added distinction, and from a collision once three items are other to each other. I agree with that.

Two points of mine for that step:

- **The start of a net has no three items other to each other.** Lines are silent to lines, and places to places. If each actor acts on all at once, there never are three, because no comparison changes. [Lean, every net: `Switch.layer_keeps`] The collision comes only if acts are done pair by pair. [.obl: K4]
- **Replacing at the same moment does not always merge.** On the cube the 20 items stay 20. [Lean: `CubeSwitch.nothing_merges`] The merge in step 83 is for one pair with step 58's counts.

So on a net, when each actor acts on all at once, that collision does not rule replacing out. Only the least added distinction does. The order still decides which items are left (section 3), even though it changes no comparison. [Mine]

## 6. Three lines at each place: the proof by hand

Each line joins two places, and two places share at most one line. Take a connected net where each place has three neighbours, and each two places share 0 or 2 neighbours.

- *Some neighbours a, b of v are neighbours of each other.* Then v and a share b, so they also share the third neighbour c. So a is next to b and c. In the same way b is next to c. That is the tetrahedron.
- *No two neighbours of v are.* Then a and b share v and one more place, and so do a and c, and b and c. If two of these three places were one, a would have a neighbour z left over; z and v share a, so z is next to b or c too, and that pair would share three. So they are three different places. Any two of them share one neighbour of v, so they share one more, and it is the same one for all three. That is the cube.

## 7. What is known

- That a crossing keeps the product is the standard action of braids on lists of factors (Hurwitz).
- Repeated turns like these are Clifford cellular automata: Schlingemann, Vogts and Werner (2008), arXiv:0804.4447.
- Nets where each two places share 0 or 2 neighbours are (0,2)-graphs: Mulder (1979), *Discrete Mathematics* 28, 179–188; Brouwer (2006), *J. Combin. Theory A* 113, 1636–1645.
- Tying a place to its loops is flux attachment (see `ELLIS-net.md`, section 8).

## 8. How it was checked

- Lean 4.15.0. Four files, 45 theorems, no gaps, only the standard axioms where printed. `Switch` and `Crossing` use Mathlib v4.15.0. `CubeSwitch` and `CubeStarts` are core only.
- Four `.obl` files, 82 judgments, all satisfied. A false judgment was planted in each, and all four were rejected. They ran on the stand-in core.
- `Switch.lean`, `CubeSwitch.lean`, `CubeStarts.lean`, `Computed.lean`, K1 and K2 are unchanged since Dec 27. Some comments in them, and some theorem names, still say "comes and goes", "cycle" and "layers". Read each layer as one crossing.
- Step 83 was read as corrected on Dec 28 (`deee48ab`). Its files were not rerun.
- Not rechecked: steps 57, 68 and 75. The Hurwitz action is named from memory.

| File | Holds |
|---|---|
| `Crossing.lean` | Section 1, every frame |
| `Switch.lean` | Sections 1 to 3, every net |
| `CubeSwitch.lean`, `CubeStarts.lean` | The cube |
| `Computed.lean` | The two counts marked [Computed] |
| `K1` to `K4` `.obl` | The eight turns; the three crossings and the way back; one total; one act on one place |
| `gen.sh` (Dec 27), `gen3.sh` | Write K1 and K2; K3. K4 is by hand. |
