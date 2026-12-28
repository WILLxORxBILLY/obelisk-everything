# Full silent sets of two and four planes, read as maps

Agent-written, Dec 26, 2026, by the Ellis session (fourth run). Rewritten Dec 27 by the Pusey session, in Obelisk's own words and premises, at Billy's request. The first version is in `not-obelisk/ellis/ELLIS-frame.md`.

**[Lean]** = `checks/EllisFramePlace.lean`, `checks/EllisFrameSign.lean`, `checks/EllisFrameMembers.lean` (Mathlib). **[.obl]** = `checks/ellis/obl/fourth/G1` to `G4`. **[Scan]** = every case counted once. **[Mine]** = a reading. Words are signed and written as real matrices, as in `ELLIS-two-halves.md`, section 3.

---

## What is shown

1. Two planes with a full silent set have four directions, and these are the four meanings of F5: neither, is, isn't and both.
2. Charged words give the form t² + x² + y² + z². Uncharged ones give step 27's form, t² − x² − y² − z².
3. Four planes in two pairs have four kinds of full silent set. Each fixes a different map from one pair to the other.
4. A pair that has a full silent set inside has no member across. That is step 68.

---

## 1. One pair of planes

Take two planes with a full silent set (step 66), and let u be the direction that it leaves alone. Apply each meaning of the first plane to u:

| Applied | Result | Matched members that change |
|---|---|---|
| neither | u | none |
| is, isn't, both | three new directions, at right angles | two of the three |

These four directions are the whole space. [Lean: `directions_are_meanings`; .obl: G1]

- "Neither or not" is a level under every turn. No single charge is. [.obl: G1] That is `three_levels_only` in `ELLIS-forced.md`.
- Let the two planes turn together, so that the set stays. Any symmetric form that those turns leave alone has two numbers: one for neither, and one shared by the three charges. [Lean: `two_numbers`] If the turns of one plane alone keep it too, the two numbers are equal. [Lean: `charged_make_them_equal`]

## 2. The sign is the charge

Take a number t of neither, and numbers x, y, z of three words that are other to each other.

- If the words square to −1, the product of (t + word) with (t − word) is t² + x² + y² + z².
- If they square to +1, it is t² − x² − y² − z². [Lean: `sign_is_the_square`]

Both live on one pair of planes. The three charges of the first plane square to −1. Keep one charge J of the second plane, and each charge of the first plane with J is uncharged and squares to +1. [Lean: `second_plane_supplies_the_i`, `two_measures`; .obl: G4] So J does the work of step 62's kept item. Which charge is kept is supplied.

**J and the full silent set do not go together.** J is silent to one matched member and other to the other two. [Lean: `i_or_full_set`; .obl: G4] This is step 68: two planes joined by all three meanings have no kept item.

*The cone.* t + n·x is at least 0 for every unit direction n exactly when t ≥ 0 and x² + y² + z² ≤ t². [Lean: `never_negative_is_the_cone`] For a pool of replies against ports, step 78 shows that the count is never below 0. That is done for one pair only.

## 3. Two pairs of planes

Four planes have full silent sets with four independent members (step 66). Read a set as a map F from the directions of one pair to those of the other: "P here is matched with Q there, with sign s" is one equation on F. This reading is a construction.

There are 270 full silent sets, signs apart. [Scan] They come in four kinds:

| Where the members are | Sets | The map that is fixed | Directions carried |
|---|---|---|---|
| Each plane joined to one plane of the other pair, first to first | 36 | the whole map, up to one number | 4 |
| The same, first to second | 36 | the whole map, as a mirror image | 4 |
| Each pair joined inside | 36 | u goes to u, and nothing else | 1 |
| All four planes use one meaning | 162 | u and one more direction | 2 |

[Lean: `members_across`, `members_crossed`, `crossed_is_a_mirror`, `members_inside`, `one_shared_meaning`]

- For any matchings across, if one map fits, every other is a multiple of it. [Lean: `frame_is_unique`] One always fits, because the 24 matchings are made of quarter turns. [Lean: `turns_make_twenty_four`, `a_turn_is_a_frame`]
- With both pairs matched inside, a match across at one plane gives the match across at the other: three members multiply to a fourth. [Lean: `three_make_the_fourth`; .obl: G2]

## 4. Inside or across

A member inside a pair and a member across it at the same plane are silent only when they use the same meaning there (step 68). [.obl: G2] So a pair that is joined inside by all three meanings has no member across. As maps, the two together leave nothing. [Lean: `inside_or_across`]

## 5. Which direction can be pointed to?

By step 77, a thing is fixed by a set if the turns that keep the set also keep it.

- With no member inside a pair, no direction is fixed. [Lean: `no_direction_without_a_member`]
- With a full silent set inside, exactly one is: u. [Lean: `only_neither_is_pointed`]
- One member fixes two directions together. [Lean: `one_member_names_two`]

**When all four planes use one meaning,** three of the four members are on two planes each, and the fourth is on all four. The shared meaning is silent to the first three, so it is a kept item (step 68). It is other to the fourth. Without the fourth, the map is open by one turn, and the shared meaning makes that turn. [Lean: `three_members_leave_a_turn`; .obl: G3]

## 6. What is supplied

1. Four planes in the start, and which of them are called a pair.
2. Which silent set is taken, the signs of its members, and which charge is kept.
3. The numbers that scale the maps.

## 7. Next to physics (a comparison only)

- That a shared state can be read as a map is standard (Jamiołkowski 1972, Choi 1975).
- That a full match shuts out all others is called monogamy of entanglement (Coffman, Kundu and Wootters 2000).
- Joining pieces of space by shared states is known in loop quantum gravity (Baytaş, Bianchi and Yokomizo 2018; Van Raamsdonk 2010).
- The first version called u "time", the three charges "space" and the map "the frame". The algebra has one direction that differs from three alike. The rest is a name.

**Checked again on Dec 27, after the rewording:** G1 to G4 pass, 42 judgments. They use `compare`, so they ran on the stand-in core. The three Mathlib files compile. The 270 sets and their four kinds were counted again here, with separate code: 36, 36, 36 and 162.

## Sources

Records checked by the Ellis session on OpenAlex; not read, except one abstract.

- B. Baytaş, E. Bianchi, N. Yokomizo, *Phys. Rev. D* 98, 026001 (2018), arXiv:1805.05856.
- M. Van Raamsdonk, "Building up spacetime with quantum entanglement", *Gen. Relativ. Gravit.* (2010).
- V. Coffman, J. Kundu, W. K. Wootters, "Distributed entanglement", *Phys. Rev. A* 61, 052306 (2000).
- A. Jamiołkowski, *Rep. Math. Phys.* (1972); M.-D. Choi, *Linear Algebra Appl.* (1975).
