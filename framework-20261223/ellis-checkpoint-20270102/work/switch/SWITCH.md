# The law comes and goes by itself

Agent-written, Dec 27, 2026. Seventh run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `ELLIS-net.md`: can charged profiles alone, chosen by no one, do the round that puts the law on?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Computed]** = a compiled Lean program, not a proof. **[Mine]** = my reading.

---

## The answer

**Yes. And the net does not stop there: it takes the law off again.**

1. **Eight charged turns do what the 24 uncharged turns did,** one for each place. One firing makes each of them.
2. **Nobody has to pick them.** Start with one charge on each line, and the places. Let the lines act, then the places, and so on. After three layers each place has its three loops. After seven it is bare again.
3. **So the bit is not supplied. It is a count:** how many layers have acted.
4. **The price:** the law is not a lasting state. In every eight layers the places are bare for two, have the law for two, and are neither for four.
5. **The limit:** this needs a turn to change its target, and it needs a special net. With three lines at each place, the cube is the only one that shows it. An endless square or cubic grid does not pass.

---

## 1. Admissible

- **The start.** Each line needs something other to its places, or nothing fires (F2). One charge for each line is enough. Call the places' meaning x, and let the line bring j.
- **The move.** The turn, `T_a(x) = x + B(a, x) a` (F18). The actor stays as it is and the target changes (F19).
- **No one singled out.** The lines are silent to each other, so they act as one layer, in any order. [Lean, every net: `any_order`] The same holds for the places.

## 2. What survives

Write A for the table of shared lines: A(v, u) is the number of lines that v and u share, by twos.

- **After three layers, place v has gained the sum over u of A(v, u) times (u's lines in y).** Here y = x + j is the third meaning. [Lean, every net: `three_layers`, `law_in_the_third_meaning`]
- **On the cube that gain is exactly the three loops at v.** [Lean: `comes_and_goes`; .obl: K2] So this is the law of `ELLIS-net.md`, and the loops' meaning is not chosen. It is the one that neither the place nor the line brought. If the lines bring y, the loops are in j. [Lean: `the_third_meaning`]
- **Four more layers take every place back.** [Lean, every net with A A = 0: `and_back`; .obl: K2] On the cube the lines are back too after 16. [Lean: `whole_cycle`]
- **Who begins does not matter.** Lines first, places first, or all at the same moment: the law comes each time. [Lean: `comes_and_goes`, `the_third_meaning`, `at_the_same_moment`; every net with A A = 0: `together`]

| Layers done | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|---|
| Places | bare | – | – | **law** | **law** | – | – | bare | bare |

**The eight turns.** The turn for a place is j on its three lines. The place, and the same place after the lines have acted, are other to each other, and their firing leaves exactly that profile. [Lean, every net with an odd number of lines at the place: `turn_is_made`; .obl: K1] One round of the eight equals the round of 24 on everything. [Lean, the cube: `eight_charged_turns`]

## 3. What the net can tell about it

- **From inside, nothing.** Each layer is one shared turn, so no comparison changes. [Lean, every net: `layer_keeps`, `still_a_net`; .obl: K2] By step 75, no question about the net as it stands can tell law from no law.
- **From before to after, something.** A place before and a place after are silent to each other exactly when the gain is made of loops. [Lean, every net: `before_and_after`] So both can be kept, and their sum is the loops at that place.

> **Curvature at a place is the difference between the place before and the place after.** [Mine, for the name]

This fits the last run. Firing never makes a loop alone. But a record that keeps both items holds the loops as their sum.

## 4. Where it fails

**The net.** The gain is made of loops exactly when A A = 0. [Lean, every net: `closes_iff`] With an odd number of lines at each place, that means: **each two places have an even number of neighbours in common.** [Lean: `neighbours`]

- The cube passes: any two places share 0 or 2.
- With three lines at each place, only the cube and the tetrahedron pass, and on the tetrahedron the gain is nothing. [Mine, by hand, below. Not in Lean.]
- An endless square, cubic or honeycomb grid fails. Two places on either side of a third share only that one.

So at this point the result is about a closed net of eight places, not about open space.

**The start.** On the cube: [Lean: `CubeStarts.lean`]

| Each line brings | Does the law come? |
|---|---|
| j, or y | yes |
| j and y | yes, in both meanings, one after the other |
| x and j | never |
| x, j and y | in 4 of the 6 orders. Never when x acts between j and y. |

If x is on each line alone, the places are only sums of what is already there (step 68: a joint profile says more only when its parts are not there). So one charge that is not x is the least start. [Mine] **`ELLIS-net.md` started with all three charges. With that start, the order decides.**

**The order.** If the 20 items act one at a time in a mixed order, the law mostly does not come. Of 1,000 mixed orders, 4 reached it at the end of a round. All 1,000 came back to the start. [Computed]

**The reading.** Decision 2 says that a trace is a new item. If firings only add items and nothing changes, the law's profiles are still made, from the lines' charges and the places alone. [Lean, every net: `law_is_made`] But so is every place with any single loop in j. [Computed, the cube] Then nothing picks the law out. **So section 2 rests on the turn changing its target.** F18 and F19 say that it does. How that fits with decision 2 is open in the chain, and it is Billy's.

## 5. What this changes in `ELLIS-net.md`

- Section 5: "So this bit is supplied." With one charge on each line, it is not. The number of layers sets it.
- Section 7: the turns of that round need not be uncharged. Eight charged ones do the same.
- "Matter and curvature move together" holds only while the law's profiles are the ones kept. The net's own firing does not keep them.

## 6. What is supplied now

1. The net: which lines meet at which places.
2. What each line brings. One charge that is not x is enough, and it is the least.
3. That a turn changes its target, instead of only adding an item.
4. That everything of one kind acts together.
5. The names matter, curvature and law.

**The next reduction is item 1.** On an endless grid the gain at three layers is not made of loops. The question to force is: what does firing do there, and does anything on it close?

## 7. Three lines at each place: the proof by hand

Each line joins two places, and two places share at most one line. Take a connected net where each place has three neighbours, and each two places have an even number in common, so 0 or 2.

- *Some neighbours a, b of v are neighbours of each other.* Then v and a share b, so they also share the third neighbour c. So a is next to b and c. In the same way b is next to c. That is the tetrahedron.
- *No two neighbours of v are.* Then a and b share v and one more place, and so do a and c, and b and c. If two of these three places were one, a would have a neighbour z left over; z and v share a, so z is next to b or c too, and that pair would share three. So they are three different places. Any two of them share one neighbour of v, so they share one more, and it is the same one for all three. That is the cube.

On the tetrahedron every A(v, u) is 1, and each line is counted from both ends, so the gain is nothing.

## 8. What is known

- Repeated turns like these are **Clifford cellular automata**: Schlingemann, Vogts and Werner (2008). That they return after a finite time on a finite net is ordinary.
- Nets where each two places share 0 or 2 neighbours are studied as (0,2)-graphs: Mulder (1979), Brouwer (2006).
- Tying a place to its loops is flux attachment (see `ELLIS-net.md`, section 8).
- One short search did not find this on-and-off cycle. That is weak evidence.

## 9. How it was checked

- Lean 4.15.0. Three files, 40 theorems, no gaps. `Switch` uses Mathlib v4.15.0. `CubeSwitch` and `CubeStarts` are core only. The axioms of 24 main results were printed: only the standard ones.
- Two `.obl` files, 53 judgments, all satisfied. Two false judgments were planted, and both were rejected. They use `turn`, `compare` and `produce`, so they ran on the stand-in core.
- Mixed orders were looked at only at the end of each round of 20 acts.
- Not rechecked: steps 68 and 75, taken on `CHAIN.md`'s word. The records of the sources were checked on OpenAlex. I read the abstract of the first only.

| File | Holds |
|---|---|
| `Switch.lean` | Sections 1 to 4, every net |
| `CubeSwitch.lean` | Section 2, the cube |
| `CubeStarts.lean` | Section 4, the table of starts |
| `Computed.lean` | The two counts marked [Computed] |
| `K1`, `K2` `.obl` | Sections 2 and 3 |
| `gen.sh` | Writes K1 and K2 |

## Sources

- D. Schlingemann, H. Vogts, R. F. Werner, "On the structure of Clifford quantum cellular automata", *J. Math. Phys.* 49, 112104 (2008), arXiv:0804.4447.
- H. M. Mulder, "(0,λ)-graphs and n-cubes", *Discrete Mathematics* 28, 179–188 (1979).
- A. E. Brouwer, "Classification of small (0,2)-graphs", *J. Combin. Theory A* 113, 1636–1645 (2006).
