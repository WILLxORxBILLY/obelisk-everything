# Two crossing areas can be "other", and still recover exactly

Agent-written, Dec 26, 2026, for Billy. Follow-up to `MOVES.md`. No repository file was changed.

## Answer

**Yes. Four cells are enough.** Keep only the states that do not change when all four cells make the same turn. Then:
- all 7 cuts recover exactly from both sides;
- each cut into pairs has area 0 or log₂ 3 bits, depending on the state;
- the areas of two crossing cuts are not silent with each other.

**They can also be exactly "other"**, opposite in sign when the order changes. The smallest case in this family has vertices with 2, 3, 5 and 4 levels, because 3² + 4² = 5².

**The mechanism is known.** The four-cell code is the "quantum tetrahedron" of Baez and Barrett (gr-qc/9903060), with the smallest spins. Akers, Soni and Wei (2404.03651) already built networks with non-commuting areas this way. What I add is the smallest Obelisk form, the triangle law below, and the Lean checks. I did not search for earlier versions of the triangle law.

**Labels:** **[Lean]** kernel-checked. **[computed]** my Python. **[source]** a paper. **[mine]** my reading or a short argument.

## The four-cell model

- **The rule.** Everyone makes the same turn, and nothing changes. The shared turns by X and by Z are enough. [computed]
- **The states.** The code has 2 dimensions. It is spanned by the two ways to pair four neighbours: 12|34 and 23|41. [Lean: `shared_rule`, `code_is_all`]
- **The reading.** Two cells are either a pair (1 possibility) or symmetric (3 possibilities). Cells 1, 2 and cells 3, 4 always give the same reading. [Lean: `both_sides_read`]
- **The area.** Inside each reading the weights are equal, so the area is log₂ 1 = 0 or log₂ 3 = 1.585 bits. Each side learns the reading and nothing more. That is exact two-sided recovery. [Lean: `two_blocks`, `same_blocks`; one-cell cuts: `single_cell`]
- **Crossing.** The readings of 12 and of 23 are not silent. [Lean: `crossing_not_silent`]

So no state in the code has two crossing areas both sharp.

## The triangle law

Put one cell at vertex 1. Put n₂, n₃ and n₄ levels at the others. Let K₂ be the reading of cut {1, 2}, and K₃, K₄ the same for the other two crossing cuts.

1. Each reading squares to a fixed number: Kᵢ² = nᵢ²/4. [Lean: `reading_square`]
2. The three readings add to zero: K₂ + K₃ + K₄ = 0. [Lean: `readings_add`]

So the readings behave like the **three sides of a triangle** with lengths n₂, n₃, n₄. Three things follow, by algebra alone:

- **Law of cosines:** K₂K₄ + K₄K₂ = (n₃² − n₂² − n₄²)/4. [Lean: `cosine_law`]
- **Exactly "other" means a right angle:** K₂K₄ = −K₄K₂ exactly when n₃² = n₂² + n₄². [Lean: `right_angle`]
- **How far from silent = the triangle's area:** (K₂K₄ − K₄K₂)² = −(area of the triangle)². [Lean: `commutator_square`, `heron`]

The area of cut {1, i} is log₂(nᵢ − 1) or log₂(nᵢ + 1) bits, by the sign of Kᵢ. I checked this and the whole law on 77 triangles. All 539 cuts were exact. [computed]

| Levels at 2, 3, 4 | Crossing areas {1,2} and {1,4} | Relation |
|---|---|---|
| 2, 2, 2 (four cells) | 0 or log₂ 3, both | 120 degrees: not silent, not fully "other" |
| 3, 5, 4 (ten cells) | 1 or 2 bits; log₂ 3 or log₂ 5 | 90 degrees: exactly "other" |

The 3-4-5 model is checked in whole numbers. [Lean: `three_four_five`] There, if one area is sharp, the crossing area is a fair coin.

## Which cuts can disagree

- **Cuts that do not cross are always silent.** One can be read inside and the other outside, on separate cells. This holds in any exact model. [Lean: `apart_silent`]
- **Cuts that cross were never silent here.** In three larger models of this kind (4, 5 and 6 vertices), all 228 crossing pairs were not silent. All 363 other pairs were silent. [computed]

## Why the earlier models could not do this

- **Loop models** (`GLUING.md`, `JOINT.md`, `MOVES.md`): every area is read from sharp copies of the same questions. So all areas are silent. [mine]
- **A shared rule made of words only** (XXXX and ZZZZ): crossing readings are already "other". But every pair area is 0. [computed] The area needs a shared rule made of turns.

In Obelisk's terms: **words give crossing readings that are "other". Shared turns give those readings an area.** [mine]

## One area moves another

When two areas are exactly "other", a turn by one takes the second to i times their product. That is the turn rule for words, now acting on areas. [Lean: `area_turns_area`]

One side of the first cut can do this turn alone. It cannot change its own area, but it does change the crossing one. Kaplan and Marolf (2203.04270) describe something like this in gravity: an area operator, used as a generator, boosts one side relative to the other. The match is in form only. [mine]

## All the features together

I stacked this code on the loop model: each vertex holds its part of both. The areas add, so one exact model now has all four features:
- areas add over lines;
- the least surface wins;
- loops can move;
- crossing areas are not silent.

I ran the recovery test on the three crossing cuts and one single-vertex cut. The others follow because exact models stack. [computed, and mine] **The two parts do not interact.** This is a stack, not a merger.

## How it compares with gravity

- **Better match:** areas of crossing surfaces in general do not commute in gravity. This model now has that. Baez and Barrett find the same kind of uncertainty between crossing areas of a tetrahedron (p. 14).
- **It fades with size.** With n levels at vertices 2, 3 and 4, the disagreement falls about four times for each doubling of n: 1.088, 0.235, 0.057, 0.014. Large areas become nearly silent. [computed]
- **Worse match:** this area does not count lines. It is the log of the size of a shared spin. Only the stacked loop part has a least surface.

## What this does not show

1. **Nothing here is about time or energy.** Obelisk does not ask for either. That is a difference from gravity, not a gap.
2. The triangle law needs a single cell at one vertex. With larger spins everywhere, crossing areas still disagree, but I have no such simple law.
3. The general exactness for any shared rule of turns is a known argument (Schur's lemma). I tested it but did not prove it in Lean.

## Next (done)

I first proposed an energy test here. That was physics added on top, so I dropped it. `INVARIANTS.md` follows the primitives instead, and shows that crossing areas disagree by exactly the sum over other pairs.

## Files

- `Crossing.lean` (Mathlib, about 10 seconds): the triangle law and the general facts. Standard axioms.
- `FourCells.lean` (Lean 4.15.0 core, about 30 seconds): the four-cell and 3-4-5 models. `propext` at most.
- Neither uses `sorry`.
