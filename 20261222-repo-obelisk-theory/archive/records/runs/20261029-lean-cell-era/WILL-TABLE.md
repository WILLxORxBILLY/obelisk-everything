# The oldest proofs, updated to what you have said since

For Will. (For the record: tracker #107, change record TC-030; the full list of every proved statement is `THEOREMS.md` beside this file.)

**In short.** The seven oldest proof files no longer assume that each thing keeps one height and one direction for ever, no longer say that an agent is a cluster, and no longer call themselves "proposed". Every result that was proved using the old fixed height and direction is still proved, but it now says so at its start: "if every placed point of each thing stays on one fixed line out from the axis…". The originals are kept, byte for byte and dated, beside the updated files, and nothing was deleted.

No shape changes. The cone, the cells, the drawn region around them and every reading are as they were; the proofs now describe the same pictures you have been describing since 22 October.

## (a) What the old proofs said, what they say now, and which of your words made the change

| # | What the old proofs said | What they say now | Your words | For the record |
|---|---|---|---|---|
| 1 | Every placed point of one thing sits at that thing's own height and direction, at every moment. This was built into what counted as a placement at all. | A placement no longer has to do that: two points of one thing may sit at different heights and face different directions. The old rule is kept as a named condition, "the older fixed-height picture", which a result must state if it uses it. | 22 Oct: "we're ditching the fixity of the height when measuring the departure ray."; "Different heights at different moments"; on direction: "Can change" | Geometry.lean `Placement`, `OlderEncodingFixedRay`; W-017, W-025, W-024 |
| 2 | Two points of one thing that are equally far out from the cone's surface sit at the same place. | The same, but only "if the older fixed-height picture holds". Without it the statement is false: a point at height 0.2 and a point at height 0.6 can both be 0.2 beyond the surface and still be in different places. | as row 1 | `same_content_place_eq_iff` |
| 3 | An agent is a cluster of content whose expressions form a pattern that returns to a reference state when disturbed. | An agent is whatever moves cells toward a target pattern and back to it when disturbed. It is its own kind of thing: nothing makes it one cell or a set of cells. It has a target pattern at each moment, kept separate from where the cells are now, with no rule for how the target changes. Agents may still contain smaller agents, with that meaning not yet said. | 29 Oct: "3" | Core.lean `Agents`; W-054 |
| 4 | Content has a state only through an expression present at that moment; content not expressed has none. | The same statement, now labelled as about the older units: content and expression are no longer units, cells are. Whether a cell with activation 0 is present is still not said. | 22 Oct: "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units." | Core.lean `stateless_of_unexpressed`; W-018 |
| 5 | Nothing sits inside the cone or at its top point. | Unchanged, and now pointed to as what your ruling says. | 22 Oct: "no, nothing can be placed inside the cone." | `Place.Outside`; W-016 |
| 6 | Activation is received for each stretch of time, or missing. | Unchanged; the file now notes that you confirmed it. | 29 Oct: "Keep it given from outside" | StateLaw.lean; W-055 |
| 7 | Each file's heading said "Status: PROPOSED encoding". | Five of the seven say the encoding is approved, not ratified (Interior states its status part by part; Coverage has no status line) (your approval of the formal encoding in five items), and which later rulings were applied. The old headings stay in the dated copy. | 29 Oct: "Update them" | S52, W-071 |
| 8 | Only the seven old files were checked by the one build command; the nineteen later files were checked one by one. | One build command checks all twenty-six files. | 29 Oct: "Update them" | `Obelisk.lean` |

## (b) Results that now hold only for the older fixed-height picture

Each is still proved, with the same conclusion, and now opens with "if the older fixed-height picture holds". For cells, whose height and direction may change, they are not claimed; for the four marked *, the cell examples recorded on 22 October show the claim fails for cells.

1. Only each thing's outermost point affects the room inside the cone (for finitely many points).
2. *The room inside the cone can shrink only if something ceased or moved in, and grow only if something appeared or moved out.
3. *Under a drawing that respects "further out on the same line", the gap outside can shrink only if something ceased or moved in, and grow only if something appeared or moved out; the same read on a stretch of time.
4. *The two residuals (outside and inside) move in opposite directions only in a stretch where something grew and something shrank.
5. *With no shrinking in a stretch, neither residual falls; with no growing, neither rises.
6. Two points of one thing equally far out sit at the same place (row 2 above), and the supporting steps behind 1 to 5.

## (c) Results that never used the fixed height: unchanged

Their statements did not change. They never used the fixed height, so they were already true of any set of places, including cells' places at a moment, as recorded on 22 October; this update does not newly show anything for cells.

1. The room inside the cone is untouched exactly when every point sits on the surface, and some is carved exactly when some point is beyond it.
2. For finitely many points, under the two drawings these proofs were written for (the hull, now kept only as a test case, and the shadow), the gap outside is zero exactly when every point sits on the surface, and positive exactly when one is beyond; the inside room agrees.
3. Under those two drawings, for finitely many points at each moment, "the gap never reaches zero" holds exactly when "the inside room is never untouched".
4. The bookkeeping of what appeared, ceased, persisted, and each thing's outermost point, as definitions.

Unchanged and true as before, for any placed point: one point carves at most half the cone, a point further out on its own line opposes at least as much, the direction certificate orders the inside room with no drawing chosen, the cone's volume and the cylinder's, and the whole State Law (every stretch gets exactly one verdict; only a reading carries a number).

## (d) Not decided here; your call when you want it

1. What a target pattern is made of: positions for cells in general, positions for the very cells the agent moves, or something else.
2. Whether a target may change over time, or is fixed. The proofs allow both and pick no rule.
3. What one agent containing another means, now that an agent is not a set of cells.
