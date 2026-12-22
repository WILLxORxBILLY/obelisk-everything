# The model as you hold it now: draft 2, for your review

Agent-written draft, 2026-11-14, by the head session `b7231f99` (tracker #219). Revised on the nine-point review you forwarded. **Nothing here is applied, committed or pushed, and no file of the theory has changed.** Every quotation is a sentence you typed, copied as typed, unless marked otherwise.

**The rule, from the review you forwarded:** you define the intended meaning; mathematics determines what follows from the definitions; nature determines which proposed dynamics apply. So three kinds of statement are kept apart.

- **Yours:** what the thing is. Only your sentences.
- **Proved:** what follows by mathematics, each with the model it holds for.
- **Nature's:** how it behaves. Derived and then tested. Nobody picks these. Your words: "i'm not trying to create my own physics here i will be guided by the way things work in the natural world".

The question I put to you earlier (whether each point's cone lights the whole stretch of boundary between its arms) is withdrawn. It is nature's (3.1), not yours to pick.

---

## 1. Yours: what the thing is

1. **The space is fixed places.** "cell is "a fixed place"". "think about cells in an excel sheet. they never actually move". Calling them fixed is a convenience of coordinates: "in the physics sense yes we are doing coordinate transformation", and "what the coordinates fundamentally represent is gradients of energy."
2. **Nothing fills a place, and there is no content.** "who ever said fills?" "there is no more "content". Content is newtonian physics thinking. the space exists or does not. the space may have expression. what else is there to it?" A place is described by "the state of their expression. e.g. magnitude of expression, gradient" (you marked this as not a ruling). "its all gradients all the time."
3. **Expression says nothing about matter.** "the waves of energy emanating from each pixel can take the relative shape of a conical emittance without the pixels having to be some sort of point on the top of an object ... the expresssionspace says nothign about matter".
4. **The cone.** Unit height, base radius 1, 45° sides, the same for every A. (Your October remark, kept as history and not as a question: "the perfect angles have some meaning. i don't know what that meaning is yet. Maybe Pythagorus knew.")
5. **Inside and outside are two fields.** "what is spread over the system is an interior field of notional factspace with its own dynamics and quasi boundary (what you had been referring to as surface)." "the exterior is the expressionspace with its own dynamics." And: ""fact" and "expression" are just analagous langusge."
6. **The boundary is not an object.** "doesn't "surface" connote a physical object in space? are we just arbitrarily regressing to newtonian physics here considering something a "surface" rather than a field boundary?" It is the kind of boundary that forms by itself: "in systems wherever you look there are boundaries that form naturally ... natural pockets of pressure within a weather system. organelles in bio systems ... whirlpools. vortexes. the sound barrier maybe."
7. **The two right-angle arms.** In the approved text, in your words: "the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone."
   - *A what-if of yours (10 November), not a settled statement:* "what if we consider each cell itself to actually be a cone unto itself? ... and the region of the surface that its shadow casts to be the boundaries of its interpretation". It stays a what-if. What a point's sending does between its two arms is nature's (3.1).
   - *Left out of this column:* a message you sent on 13 November ("the arms are geometric reference angles / setpoints, not physical channels ...") is recorded as your message but not your wording.
8. **No outer wall.** "No cylinder. No need for it". What you meant by the cylinder: "i don't think i meant to impose the literal meaning of vacuum. i think i meant to just talk about the implicit outer boundaries of the localized system."
9. **A.** The top point, the reference the space is defined by. Your question of 13 November, not a statement: "is it cleaner to just say A measures whether the system has state or not?" (See section 6.)
10. **Activation.** Exactly as you gave it on 30 October. Untouched.
11. **L3.** "L3 is the measure of the state's departure from the cone surface boundary. if that departure is zero there is no state is it just a trivial imaginary geometry that is motionless." "maybe for L3 the better way to phrase it is "asymmetry relative to the conical boundary geometry" or something like that". "Smoothed" means calculus. A moment is not a time. These sit against the approved definition; see section 6.
    - *Left out of this column:* a message you sent on 13 November ("keep S45's canon shape ... with L2 external") is recorded as your message but not your wording; the advisor that drafted it calls it its own scaffolding.
12. **Research directions you have named. Not established identifications.** "think in higher dimensional spaces and ground to quantum field theory." "the cone enclosed in a cylinder perfectly folds down to a sphere with density perfectly distributed on one hemisphere. shannon entropy. a quantum bit essentially". "the obelisk x,y axis is now just a polarity in theory on an axle that allows for freedom of polarity rotation thus field waves essentially".
    - A hemisphere, a density, Shannon entropy and a quantum bit are not interchangeable without an explicit construction. One was proposed in an outside analysis in your Gemini thread on 14 November. It has not been checked here.
13. **Method.** "really what this all ought to be is a structure that proves itself and we can append human words or whatever semantics to it after the fact". And your sentence at the top of this page.

## 2. Proved, each with what it holds for

† marks a result about the instrument used so far (section 4), not about two fields.

1. **What the 45° is.** The cone's side is the diagonal between "straight down" and "straight across". Only at 45° are the two arms from every outside point the same length, do they meet the boundary at the same angle, does swapping them keep distances, and is the cone its own opposite.
   - *Holds for:* this arm geometry (one arm straight down, one straight across), with depth below A and distance from the centre line in one unit. In another unit for depth the same cone draws at another angle. Nothing here shows that nature requires 45° (3.9). *(Lean, in the repository; the equal-angle clause is plain geometry.)*
2. **The outer edge falls out of the cast.** Both arms reach the cone exactly for points within radius 1 of the centre line.
   - *Holds for:* the cast as written, on the cone of unit height. *(Lean, in the repository.)*
3. **No cast ends on the point A.**
   - *Holds for:* the cast as written and cells at heights below 1. *(Derived by hand; not in Lean.)*
4. **What one kind of boundary cannot see.** If every part of the boundary under a point's stretch receives that point's whole sending, the boundary is blind to exactly the patterns that circulate.
   - *Holds for:* the lattice in one flat slice, and that one way of landing. Other ways of landing are blind to other patterns. *(Lean, from last night; not yet in the repository.)*
5. **A round trip forgets.** One trip out to the boundary and back loses everything the boundary could not see.
   - *Holds for:* any step in which the sending acts only through what lands. *(Proved on the lattice; checked.)*
6. **† Two numbers per band are enough:** what arrives at each band and what it holds decide everything the boundary will see next.
   - *Holds for:* the instrument, in continuous time, with every place settling at the same pace; also with noise that depends only on those numbers. With unequal paces it fails, by a known amount. *(Proved; checked.)*
7. **The reflected share of one model boundary** is given by one formula. In it, more contrast reflects more, more thickness reflects less, and matched sides reflect nothing. With no thickness it is the squared contrast, (in − out)² / (in + out)².
   - *Holds for:* one wave in one dimension crossing one particular smooth step in its wave number. It is not a law of boundaries in general. *(Exact; checked three ways.)*
8. **One resting state, unless reflection falls steeply.** If the boundary never reflects less as the inside builds, there is exactly one resting state. Two need reflection to fall steeply enough, by a stated inequality. The plain squared-contrast rule with the inside entering directly does not; one hand-chosen law does, and gives two stable states and a loop.
   - *Holds for:* one stored quantity under a steady drive with linear loss. It says nothing about other systems, which can have several stable states for other reasons. *(Proved; checked.)*
9. **Winding empties the centre line.** A field that turns round the axis is zero along the whole axis, A included.
   - *Holds for:* a single-valued continuous field. Without winding, the lowest standing wave in the cone regions studied is not zero at A unless a wall holds it there. *(Standard; checked.)*
10. **† Hidden information** never rises in one flat slice when rates down and across are equal, and can rise round the axis.
    - *Holds for:* the instrument's lattice with places on the surface counted as half places. *(Lean, in the repository; approved yesterday.)*

## 3. Nature's: to derive and test, not to pick

1. **What a point's sending does between its two arms.** To be derived from a stated emission rule. That rule (for instance, sending evenly over the directions inside the point's cone) is itself a proposed construction, to be stated as an assumption and tested. No spread is adopted by preference; the three tried last night (even in angle, in length, in area) are comparisons only.
   - Known: landing on the two end points only makes an artifact of the grid next to A (the least gain that lights anything keeps falling as the grid is refined: 3.02, 2.98, 2.70, 2.50, 2.41, 2.35 on 6 to 96 bands). Spreading over the stretch removes it. The cone-wide threshold barely moves: about 3.01 against 2.92 to 2.98.
   - *Corrected 2026-11-14 (agent-written, alpha-trion, tracker #221; starscream's review, `records/runs/20261114-baseline-records/review.md`, finding 5).* The line above first said landing on the two end points "makes an artifact of the grid next to A". It is not an artifact of the grid. Landing on the two end points piles up without limit next to A in the continuum too: counted per unit of surface, the band next to A is landed on more and more heavily the closer it is to A, with no ceiling. The falling least gain is the grid resolving that pile-up, more finely at each refinement.
2. **How the boundary responds, and the energy balance.** To be derived from governing equations: what is reflected, what is transmitted, what is dissipated at the boundary, and what is stored. Your intended meaning of absorption, work done on the interior, is kept (section 5); the balance itself is derived, not stipulated.
   - Known: whether taking in energy makes a boundary reflect more or less is not settled by wave physics alone. It depends on how the inside answers.
   - Known, in scratch models: reflecting more as the inside builds gave one resting state from every start. Reflecting less gave a boundary that tips open band by band, outcomes that depend on the start, and, with a fast outside, flashing or cycling.
3. **How the inside moves, and how the outside moves.** Open.
4. **What gives memory.** In the models tested, two lasting states came either from the outside answering what comes back or from reflection falling steeply as the inside builds (2.8). Other nonlinear systems hold several states by other means. Which applies here is open.
5. **Whether the cycling is real.** A cycle of about 3 to 3.6 time units showed up with a fast outside. It has to survive finer time steps and grids before it counts.
6. **Whether places settle at one pace.** Not assumed either way. Where the band-level description stops being enough (2.6) is itself a thing to study.
7. **Rotation, and real against complex.** A turning absorber sends back more than it receives, as the textbooks say. Nothing yet connects that to the switch.
8. **The top point: three different statements.**
   - No cast ends on the point A (2.3), and a single point has no area, so no amount lands "on A".
   - How thickly the boundary next to A is landed on depends on the landing: without limit for two end points; finite or zero for the spreads tried.
   - Whether any field is zero at A is not derived. Winding would do it, or a wall through A.
9. **Why down and across count equally.** The 45° says depth and sideways distance share one unit (2.1). Whether anything in nature forces that is open.

## 4. The instrument used so far

Until last night the records studied one instrument: each place's sending lands on its two end points, and the boundary is a row of stores that fill and reply. Your yes on 13 November to "arrivals add", an even split between the arms, and stores per unit of surface belong to that instrument. So do three of the results approved yesterday. They are true as arithmetic about the instrument. They are not results about two fields meeting at a boundary.

## 5. The proposed changes to the approved text

Not applied. The exact diff is `PROPOSED-CHANGES.diff` in this folder (15 changed lines; built by `propose.py`, which reads the approved text and writes nothing in `theory/`). In plain form:

| Where | Now | Proposed |
|---|---|---|
| Section 2, on cells | "... one point per moment at which it is present." | "... the same point at every moment at which it is present." |
| Section 2, new paragraph | (none) | Your sentences 1.2, 1.5 and 1.6, quoted, as what the space, the inside, the outside and the boundary are; then: how they behave "is to be derived from how such things work in the natural world and then tested", with your sentence of today; "No law of either field or of the boundary is chosen." |
| Section 2, on agents | "an agent is whatever moves cells toward a target pattern ... toward which the cells it moves tend and return" | "an agent is whatever drives what is expressed across cells toward a target pattern ... toward which what it drives tends and returns" |
| Section 2, on agents | "Nothing here says how cells move" | "Nothing here says how what is expressed at cells changes" |
| Section 3, on departure | your October sentence on ditching fixity of height, then "Departure is still measured from the surface at the cell's current height" | the October sentence kept in place, dated and marked as history of the picture in which cells travel; then "Departure is measured from the surface at the cell's height" |
| The energy sentence | quoted, then "Its formal integration and its test remain open." | quoted, then: "This is his intended meaning of absorption, work done on the interior, and not a stipulated law ... The actual balance at the boundary, what is reflected, what is transmitted, what is dissipated there and what is stored, is to be derived from governing equations. Its formal integration and its test remain open." |
| The top-point line | the pasted sentence with "L1 > 0 approaching 0" and "strict vacuum state that nothing lands on or moves into" | "the boundary extends to A without an imposed cutoff. Whether the incident flux or any field vanishes at A remains to be derived. The State Law's L1 is not used in this sentence." The pasted wording stays in the approvals file as history. |
| Yesterday's items 1 to 3 | framed as results on the cone | one added sentence: they "are results about one instrument ... They are not results about two fields meeting at a boundary". |
| Section 12 | "... the withdrawal of height and azimuth fixity ..." among what the October rulings settle | taken out of that list and added at the end as history since your "a fixed place" |
| Section 12 | "The theory itself does not say how cells move." | "The theory itself does not say how what is expressed at cells changes." |

**"Surface" and "boundary".** "Boundary" is used only in the new sentences, where they say what the thing is. "Surface" stays in geometry and formulas, in every quotation, in the instrument's results and in all history.

**One approvals row would be written,** for the new paragraph and the three notes that cite it (shown in the diff as W-105, a placeholder): your typed sentences of 13 and 14 November, verbatim.

**Not in the diff, on purpose:** the State Law, the definition of L3, the lines on A, the 45° lines, and anything from section 1.12.

## 6. Unresolved, and not resolved by wording

**L3.** Two statements stand, and they cannot both hold.

- *Approved (your October ruling):* L3 over a window is the signed, normalized change in the leftover room between two records. It is zero exactly when the leftover room is the same at both. The approved text adds: "Zero net change is a valid reading. With positive L2, a measured V of zero corresponds to L3 of zero. It does not establish that no dynamics occurred."
- *Yours, 13 November:* "L3 is the measure of the state's departure from the cone surface boundary. if that departure is zero there is no state". Your 10 November sentences ("L3 is measured at a single moment"; "some reading of the relative positioning of charged expressionspace vs the cone surface ... we should wait") are in the ledger and lean the same way.
- *Where they part, exactly:*
  1. They are different kinds of quantity. One compares two records; the other is read off one configuration. A system whose departure is large and does not change has approved L3 = 0 and a departure that is not 0.
  2. The case "activation above zero, L3 = 0" is a valid reading of a system that has state under the approved text. Under your sentence it means there is no state.
  3. The approved L3 runs from −1 to 1. A departure is never negative on a valid cell, so a departure can be signed only as an asymmetry between two quantities, which you raised without fixing them.
- Both stay as recorded. The approved definition is unchanged, and nothing in section 5 touches it.

**A.** Your question whether A "measures whether the system has state or not" sits beside the approved L1, which is whether A is in force for the mapped space, and beside your remark that a State Law line about it "seems redundant". Recorded; nothing changed.

## 7. Held by you, not asked

What A is beyond 1.9. What the inside holds. The final form of L3.

---

## Sources, for agents

| Line | Where the words are |
|---|---|
| 1.1 | W-090; ledger rows 200, 186, 187 |
| 1.2 | W-090; session 6594689d transcript line 844 (2026-11-13T21:03Z); ledger row 185; `dec-20261110-346801cb-msg-2085` |
| 1.3 | `dec-20261111-d4e1903d-l377` |
| 1.4 | S49 |
| 1.5 | session 6594689d lines 3652 and 3722 (2026-11-14) |
| 1.6 | Gemini thread step 513 (2026-11-14T06:18Z); session 6594689d line 3652 |
| 1.7 | W-100 (CURRENT-POSITION line 269); `dec-20261111-cylinder-talk-typed-messages-backfill`; `dec-20261113-6594689d-msg-1862` (his message, not his wording; tracker #218) |
| 1.8 | W-092; Gemini thread step 404 (2026-11-14T00:20Z) |
| 1.9 | session 6594689d lines 802, 829 |
| 1.10 | W-082, W-083 |
| 1.11 | session 6594689d lines 885, 1297, 1350, 1314; ledger rows 168, 183; `dec-20261113-6594689d-msg-1697` (his message, not his wording; tracker #218) |
| 1.12 | ledger row 444; Gemini thread steps 443, 466 and 468 (the outside construction) |
| 1.13 | ledger row 336; this session, 2026-11-14 |
| 2.1, 2.2, 2.10 | `CastGeometry`, `FoldCondition`, `ConeMirror`, `RightAngleLaw.law_iff_cylinder`, `ArrowRate`, `Trunk` |
| 2.3 | `records/runs/20261113-repo-canon/IMPLICATIONS.md` 1.2 (branch `claude/repo-canon-7d3f4b`) |
| 2.4 to 2.9, section 3 | session 22fdf85b's run (being filed as `records/runs/20261114-foundations-onslaught/`, tracker #217): `01_…` S1 to S8, `02_…` E1 to E6b, `03_…` V3, `05_…`, `06_…`; session 6594689d's `f1/RESULTS.md` (being filed as `records/runs/20261114-interior-field-split/`) |
| 2.8, by hand | with Z = q0 + Q and absorbed share g(Z) = 4EZ/(Z + E)², g is concave for Z < 2E and decreasing for Z > E, so I·g(q0 + Q) − κQ, positive at Q = 0, has exactly one zero |
| section 5, cells | `records/runs/20261113-repo-canon/DECISIONS.md` decision 2 |
| section 5, top point | the same file, decision 1; `records/runs/20261113-cone-track-canon/HEAD-NOTE.md` K1 and K2; the review Will forwarded on 2026-11-14 (point 1) |
| the review | Will's message to this session of 2026-11-14 beginning "other agent:" (another assistant's text, forwarded by him) |
