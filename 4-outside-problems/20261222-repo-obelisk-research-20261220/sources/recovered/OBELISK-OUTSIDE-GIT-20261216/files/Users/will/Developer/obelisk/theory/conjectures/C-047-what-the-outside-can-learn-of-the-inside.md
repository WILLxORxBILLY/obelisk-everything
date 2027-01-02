# C-047 What the outside can learn of the inside

```text
id: C-047
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/FieldReadings.lean, Obelisk/ConeField.lean]
assumptions: [the inside is a finite set of weighted points in the cone; the field at an outside point is the sum over those points of a positive kernel of separation; the outside reads the field only at its own places]
```

Agent-written 2026-11-11 (Claude Code session `e13cf057`, tracker #160; module of tracker #145). `proved` means the statements below are Lean theorems under the stated assumptions. The kernel form is an encoding choice; nothing here is adopted.

## His words it formalizes (statements, not rulings)

- "the shape of the cone is fixed as we know. but the field it generates (as in physics) is very much determined by its innards" (ledger `dec-20261110-field-determined-by-innards`)
- "we should leave the door open to there being at least some sort of feedback mechanism between interior and exterior dynamics." (ledger `dec-20261110-door-open-interior-exterior-feedback`)

## Statement

1. **The field is felt everywhere outside.** With a positive kernel and non-negative weights not all zero, the reading is strictly positive at every outside place. (`reading_pos`)
2. **Hidden by counting.** If the inside has more weighted points than the outside has reading places, there is a change of the weights, not all zero, that leaves the reading at every one of those places exactly as it was. The change is signed: this does not by itself give two insides with non-negative weights and the same readings. (`exists_hidden`)
3. **What is hidden has no net sign.** Any change to the inside that leaves all readings unchanged must add weight somewhere and remove it somewhere else; a change that only adds can never hide. (`hidden_has_both_signs`)
4. **A slice cannot see across itself.** Places lying in one half-plane read exactly the same field from an inside and from its mirror image across that plane, and so undergo exactly the same collecting dynamics. (`mirror_reads_same`, `slice_cannot_tell_mirror`, `slice_same_collectRate`)

In plain words: the inside determines the field, but with fewer reading places than inside points the readings do not pin down the inside's weights. The outside can tell that the inside gained, and cannot tell how it is arranged beyond what its places and directions resolve.

## Why it matters for tests

This sets the limit on any attempt to infer the interior's structure from outside records. Item 2 says how many independent readings are needed before the question even has one answer. Item 3 says pure growth of the inside always shows outside. Item 4 says records taken along one direction only can never distinguish left from right of that direction: a design that wants the arrangement needs places in more than one direction.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/FieldReadings.lean`, outside the core build, 17 declarations, no gaps, only the three standard axioms; independent review in `records/runs/20261111-lattice-and-law/review.md` (pinned before some renames; rebuilt clean since).
- Not proved: that the weights can be recovered when there are enough well-placed readings. Small numerical cases suggest they can; that is evidence, not proof. Even where they can, nothing here says how reading errors grow: without a chosen profile that cannot be stated, and in an exact two-point example a reading error of δ moves the recovered inside by a whole unit however small δ is (C-051, cautions; *added 2026-11-12*).
- This record is for an inside that does not change. If the inside changes by a known linear law, readings at several moments can determine what one moment cannot (C-051 item 10). No record supplies such a law.
- The mirror result is label by label: it shows the mirrored inside differs as an arrangement of labelled points, not that it differs as an unlabelled pattern.
- An inside that acts on outside places through space is one of two possibilities. The surface conjecture (C-040) has the inside acting only through the surface. Whether the coupling is through space, through the surface, or both is open and his; the older module `ConeField.lean` encodes the first.
