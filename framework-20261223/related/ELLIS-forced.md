# Levels, turns and firings

Agent-written, Dec 26, 2026, by the Ellis session (second run). Rewritten Dec 27 by the Pusey session, because Billy asked for the Ellis files in Obelisk's own words and premises. The first version is in `not-obelisk/ellis/ELLIS-forced.md`. `ELLIS-grounded.md` lists what was removed and why.

**[Lean]** = proved for every size: `checks/EllisForced.lean` (core) and `checks/EllisFlow.lean` (Mathlib). **[.obl]** = decided by `obelisk-lang`: `checks/ellis/obl/E1` to `E8c`. **[Mine]** = a reading. Section 7 is a comparison with physics, and nothing in the chain rests on it.

---

## What is shown

1. If every meaning may turn, exactly three levels survive.
2. A level with its own law never shows what is outside it.
3. A turn merges nothing. A firing always does.
4. The charge fails to add over a fusion by exactly B.

---

## 1. Which levels are there?

A *level* is a record whose next value depends only on its present value. That is recovery (D4), asked of the next value. In `.obl` it is the word `reuse`. The least level that keeps a given question is `compile`.

- **If every meaning may turn, a level is one of three things:** each meaning by itself, "neither or not", or everything as one. [Lean, infinite frames too: `three_levels_only`] On one pair, any single question forces all four meanings. On two pairs, any of the 15 forces all 16. [.obl: E1, E2]
- **For one actor,** a set of questions is a level exactly when the actor is silent to all of them, or the actor's own question is recoverable from them. [Lean: `questions_level_iff`]
- **From a charged start only charged items are ever made** (step 61). If only charged items turn, more levels survive:
  - The charge is always a level. [Lean: `charge_is_a_level`; .obl: E8a, E8b, E8c]
  - With two charge planes, each plane is a level by itself, because every charged profile is on exactly one of them. [.obl: E8a]
  - One disclosure ends that: in step 59's frame any one question forces all 16 meanings. [.obl: E8b]
  - A third plane ends it too: one charged profile on all three is enough. [.obl: E8c] This is step 68: two planes give uncharged profiles, three give charged ones.

## 2. What is outside a level

- If a level has its own law, then two states that look the same in it look the same after any sequence of admitted actions. [Lean: `outside_never_shows`] If they ever differ, the level has no law of its own. [Lean: `shows_once_no_law`]
- For any question there is a least level that keeps it and has its own law. [Lean: `repair_exists`] It is F21's state.
- Put a second pair beside the first. While no turn by a profile on both pairs is admitted, the second pair never shows in the first. Admit any one of the nine, and it does. [.obl: E2]

## 3. A turn merges nothing, a firing does

- A turn done twice is nothing (F18). So at any level that has a law for it, a turn merges no two states. [Lean: `no_arrow_in_a_turn`; .obl: E3]
- `produce(a, ·)` always merges two states. [Lean: `a_firing_has_an_arrow`; .obl: E3]
- On two others, the turn and the firing leave the same meaning. They differ only on a silent pair: the turn keeps x, and the firing leaves neither. [Lean: `same_crossing_two_readings`]
- What the trace does not say is which of the two turned the other, because both orders leave the same trace. Keep one of the two items, and the other follows. [Lean: `no_reading_finds_the_maker`, `maker_repairs`; .obl: E3b]

This rests on decision 2 and F13: a trace is a new item. Read the same crossing by F19 only, and nothing merges. [Mine: that this difference is what Ellis calls an arrow]

## 4. Turns on a silent set

- Let f and g be uncharged and other. Firing them leaves f + g. It is charged, and its turn sends f to g. [Lean: `two_others_make_the_turn`] That is step 74.
- The turn does not say which pair it came from. [Lean: `turn_hides_g`]
- The sign of g comes from the order of f and g. If only the new sign is kept, the old sign of f is not recovered: exactly one bit. Keep the old sign, or keep the order, and it is. [.obl: E6b]
- With a second silent set on other planes, the turn by f + g + α keeps f + β as a member (step 76). A later turn that takes its α from a third set leaves both α's alone. One that uses the same α again sends g + α to f + α. [Lean: `second_set_profile_stays`, `silent_member_stays`; .obl: `E6_two_sets`]

## 5. The charge does not add

Fuse some items and take the charge, or take the charges and add them. The two agree for two items exactly when the items are silent. [Lean: `averaging_commutes_iff_silent`; .obl: E4] For any number of items they differ by the number of other pairs, by twos. [Lean: `gap_is_other_pairs`; .obl: E4b] A turn by a fixed actor has no such difference. [Lean: `turn_commutes_with_fusion`]

The fused item does not recover the difference. The least repair is one bit, the comparison itself, and it costs two paid changes. [.obl: E4]

The same identity holds for any quadratic form Q on real vectors: n·ΣQ(xᵢ) − Q(Σxᵢ) = ½ ΣΣ Q(xᵢ − xⱼ). [Lean: `back_reaction_all`] For the form 4·det it gives step 9's cone on the differences. [Lean: `back_reaction_is_the_cone`]

## 6. One centre or every centre

Colour a ring of places with two colours, and reflect about a place by step 5's rule y ↦ 2c − y.
- *Five places:* symmetry about one place leaves "all one colour" free. Symmetry about two neighbouring places forces it. [.obl: E7a]
- *Four places:* even symmetry about every place leaves it free. One comparison of two neighbours repairs it. [.obl: E7b]

## 7. A comparison with physics: the four real words as a flow

Everything here takes the words as the gradient of a flow of matter in a flat plane, with time. **All of that is supplied.** Obelisk has no flow, no time and no real numbers here.

Every plane gradient is one sum of the four real words. [Lean: `every_flow`] I is the expansion, X and Z are the shear, and J = XZ is the rotation. In the focusing equation, words with square +1 enter with one sign and J with the other: t′ = −½t² − ½(x² + z²) + ½w². [Lean: `raychaudhuri_signs`; .obl: E5] In any dimension the symmetric part focuses, the antisymmetric part resists, and they do not mix. [Lean: `sign_law`]

- Free paths never meet exactly when w² > x² + z², or when w² = x² + z² and t = 0. [Lean: `lasts_iff`]
- `.obl`'s word `line` is such a flow with two real ends. It always piles up, once before now and once after. [Lean: `line_is_two_ends`, `every_line_breaks_both_ways`]
- With no antisymmetric part and attractive gravity, an incoming flow lasts at most (dimension)/|expansion|. [Lean: `uncharged_alone_ends`] This is the known focusing step of the singularity theorems.

## Premises, removed in turn

- *Every meaning may turn* → only charged ones: the charge, and with two planes each plane, become levels.
- *Decision 2* (a trace is a new item) → nothing merges.
- *Nothing but neither is silent to everything* → `three_levels_only` is not proved without it.

## Limits

- E8b and E8c are finite: 16 and 64 meanings. The case of three or more planes is proved for every size in `EllisHalves.lean` (`no_level_between`).
- Files that use `compare`, `turn` or `produce` ran on the stand-in `obelisk-core`, as the chain's own files do.
- None of this is claimed as new mathematics. The matrix facts, the quadratic identity and the focusing step are standard.

**Checked again on Dec 27, after the rewording:** `EllisForced.lean` compiles here. All 15 `.obl` files pass, 633 judgments. `EllisFlow.lean` compiles with Mathlib.
