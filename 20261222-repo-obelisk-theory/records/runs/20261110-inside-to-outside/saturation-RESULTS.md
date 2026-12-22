# Does the room run out, event by event? (fact saturation)

Agent-written, 2026-11-10, by the Claude Code session `62d1a55c` (prover subagent). No tracker
issue (the lead's brief says so). Lean: `theory/proofs/lean/Obelisk/FactSaturation.lean`, outside
the build root, importing `Obelisk.InsideToOutside` unchanged. Axioms:
`theory/proofs/lean/check/FactSaturationAxioms.lean`.

## His question, verbatim

Ledger `dec-20261110-eventually-no-new-room-question`:

"wouldn't it be true that eventually there inevitably becomes no more room for new space to be
occupied? that it only ever becomes the same defined factspace being defined differently, not new
space being occupied? and i ask this question in the literal sense of "event"ually. notice i did
not ask "over time". what is your answers?"

Everything below this section is the agent's: the reading, the encoding, the answer. Nothing here
is adopted, and every Lean definition is an ADDED candidate encoding that adopts nothing.

## The picture first

Picture the cone inside Will's cylinder. Facts are dots placed inside the cone. Each dot, seen from
the point at the top, casts a flat cut through that top point: the outside places on its far side
are excluded, the rest stay admitted (this is the dual of the facts from the inside-to-outside
run, `factDual`, unchanged). Every new dot can only add a cut, so what stays admitted only shrinks.
No cut can ever reach into the cone itself: the cone and its surface stay admitted however many
dots arrive.

**Before:** one dot off the axis. A wedge of the ring between the cone and the cylinder is cut
away, on the side opposite the dot; the rest of the ring stays admitted.
**After many events:** more dots in more directions, and the admitted part of the ring is pared
down toward the cone's surface. The shape that survives is the cone plus a thinning collar.

The ring between the cone and the cylinder holds a fixed, finite amount of room, `2π/3` (the cone
is `π/3` of the cylinder's `π`). Everything the events ever cut away comes out of that one finite
store, and no room is cut away twice. So the cuts must, event by event, get small: name any amount,
however small, and only finitely many events can ever cut away that much. That is the precise sense
in which "eventually there is no more room": not that events stop, but that all but finitely many
events change the outside by less than any amount you fix, and the room all future events together
will still take tends to nothing.

But the places to occupy never run out. Countably many dots cover none of the cone's volume, and
any dot placed on the line from the top point through a dot already held casts the same cut: new
occupancy, no new constraint. That is his "the same defined factspace being defined differently":
it happens exactly when a new fact's direction from the top point is already covered by the old
facts' directions.

It is not inevitable, though, that events become *only* redefinition. The example in §4 has every
event, forever, cut away a positive amount of new room (shrinking amounts, adding up to exactly
`2π/3`). The end state, the outside pared down to the bare surface, is not reached at any event
*if* the dots are finitely many and all strictly inside the cone; in the example (infinitely many
dots per event, all strictly inside) it is reached only in the limit. Dots on the surface can reach
it: a cone full of dots, surface included, admits exactly the cone (`admitted_cone`).

**Short answer (the agent's).** His word "room" has two readings, and the yes and the no below
answer different ones; they are not one verdict.

- *Room as the outside region the facts still admit:* yes, in the event sense. All but finitely
  many events shrink it by less than any fixed amount, measured by volume. This is mostly generic
  measure theory; the Obelisk-specific part is that the cone is always kept, so the store is the
  ring of volume `2π/3`. It depends on taking Lebesgue volume as the measure of room, gives no rate,
  and says nothing about which places remain admitted.
- *Room as unoccupied places in the cone:* no. Places never run out.
- *"Only the same factspace defined differently":* not inevitably. Events can keep excluding a
  little new room forever. With finitely many facts, all strictly inside the cone, the bare-surface
  state is never reached at any event; with facts on the surface it can be.

## How "eventually" is read (the agent's)

Events are indexed by the natural numbers: event `n` is the `n`-th occurrence, with no clock, no
durations and no rates. "Eventually" means "at all but finitely many events" (`∀ᶠ n in atTop` on
`ℕ`, or a finite exceptional set; on `ℕ` these agree). At each event facts are only added, never
withdrawn: `F : ℕ → Set Point` is monotone, every fact lies in the cone. Withdrawal would break
monotonicity and every result in §1 to §2 (the stale-version witness in `InsideToOutside`,
`stale_excluded_current_admits`, already needs a withdrawal).

## Results, with Lean names (`Obelisk.FactSaturation`)

Encoding: `admitted F := cylinder ∩ factDual F` (what the facts admit inside the cylinder);
`limitFacts F := ⋃ n, F n`; `excluded F n := admitted (F n) \ admitted (F (n+1))` (the room newly
excluded at event `n`). Volume is Lebesgue volume in the true-scale coordinates of `Geometry.lean`.

1. **Shrinks, never below the cone.** `admitted_antitone` (monotone facts give decreasing admitted
   regions); `iInter_admitted` (what all events together admit is what the union of all facts
   admits); `cone_subset_limitAdmitted` (the cone, surface included, is always admitted in the
   limit); `admitted_cone` (facts filling the cone admit exactly the cone inside the cylinder).
2. **Finite room.** `measurableSet_excluded`, `pairwise_disjoint_excluded`, `iUnion_excluded`
   (everything ever excluded is the disjoint union of the per-event pieces),
   `tsum_excluded_eq` (their volumes add up to the volume ever excluded), `tsum_excluded_le`
   (`∑ₙ vol (excluded F n) ≤ 2π/3`, the bound by the room between cone and cylinder, not by the
   cylinder's `π`). Consequences: `finite_excluded_ge` (`{n | ε ≤ vol (excluded F n)}` is finite
   for every `ε ≠ 0`), `finite_excluded_gt` (the same with real `ε > 0` and `<`, as asked),
   `tendsto_excluded` and `eventually_excluded_lt` (per-event room tends to zero; below any
   `ε > 0` at all but finitely many events), and the stronger `tendsto_remaining` (the room admitted
   at event `n` but not in the limit, i.e. everything all future events will still exclude, tends to
   zero). Scope: everything in this item holds for any decreasing family of measurable sets
   inside a set of finite measure; the Obelisk content is `excluded_subset_room` (the cone is
   always kept), which makes the store `2π/3`. The measure of room is Lebesgue volume (the agent's
   choice); a measure giving the ring infinite mass would void the result. No rate, and no
   statement about which places remain admitted.
3. **Places never run out but stop mattering.** `volume_cone_diff_countable`, `exists_unoccupied`
   (countably many facts leave the cone's full volume `π/3` unoccupied). `factDual_insert_eq_iff`
   (exact test: a new fact `q'` changes nothing iff it pairs non-negatively with every place the old
   facts admit); `factDual_insert_ray` (a fact on the ray from A through a held fact changes
   nothing); `factDual_insert_comb` (nor does any fact whose direction from A is a finite
   non-negative combination of held directions); `exists_unoccupied_redundant` (finitely many facts
   in the cone, one of them other than A: some place of the cone holds no fact and occupying it
   changes neither the dual nor the admitted region; it needs only that one held fact lies in the
   cone, not `F ⊆ cone`); `excluded_eq_empty_of_factDual_eq` (such an event excludes nothing).
4. **Not reached, under a hypothesis.** `never_saturated` (*if* the facts are finitely many and
   all strictly inside the cone, they always admit a place strictly outside the cone, below A's height, inside the cylinder: a place
   where cells may sit); `never_saturated_events` (under the same hypothesis at every event, no
   event's admitted region is the cone). Without the hypothesis it can be reached: `admitted_cone`
   (the cone as facts, surface included, admits exactly the cone).
   The example `tiltFacts n` (all places of the cone below A within tilt `1 − 1/(n+1)`, strictly
   inside the cone, increasing): `tiltFacts_never_saturated` (no event saturated);
   `factDual_limit_tiltFacts` and `limitAdmitted_tiltFacts` (the limit admits exactly the cone,
   what full facts give, `admitted_cone`, and `outerDual_cone` in `InsideToOutside`);
   `admitted_tiltFacts_zero` (the first event admits the whole cylinder);
   `tsum_excluded_tiltFacts` (total excluded room exactly `2π/3`: the bound in 2 is attained);
   `volume_excluded_tiltFacts_pos` (every event excludes room of positive volume: in this example no
   event is ever pure redefinition).

## The connection to "the edges never meet" (the agent's reading, not adopted)

Will, T6 (Gemini thread, quoted in the inside-to-outside brief): "it can massively influence the
dynamics in a first order way. i just meant that the edges never really meet". Under the agent's
reading of "edges" in `InsideToOutside` (a fact's cut against the cone), a fact's cut touches the
cone below A's height exactly when the fact is on the surface (`edges_never_meet_iff`). The
never-reached result here needs that the facts be strictly inside, the "edges never meet"
condition, and also that they be finitely many. So, as the agent reads it, this is the inside's version of the same shape the outside
already has: the outside cells approach the surface (the slide) and the inside facts approach
filling the cone, the admitted outside approaching the bare surface, and (for the slide's rates
below 1, and for finitely many strictly interior facts) at no event does either arrive. If H1 is read as "the gap never reaches zero", this is a parallel on the inside, not a
statement of H1, not evidence for it, and not a change to it; H1 is not encoded or touched here.

## What this does not establish

- "Never reached" is proved only for finitely many facts, all strictly inside the cone, and for
  the `tiltFacts` example. With facts on the surface it is false in general (`admitted_cone`).
- Nothing is adopted. Facts as places in the cone, the dual as "what the outside may be", the
  cylinder as the domain, and Lebesgue volume as the amount of room are all the agent's encoding
  (the cylinder is Will's W-088 ruling; using its volume as "room" is the agent's).
- The volume bound needs the cylinder: outside it the admitted region is unbounded and no finite
  store exists.
- Facts are encoded by place only; contents are not read (inherited from `factDual`).
- The limit example uses infinitely many facts per event. A version with finitely many facts per
  event (directions becoming dense) is not proved.
- **Unproved expectation, not a result:** that finitely many facts never saturate even when some
  sit on the surface (a finite set of cuts leaves a many-sided shape strictly larger than the round
  cone). Not in the Lean; not part of the answer.
- **Unproved, not a result:** "covered direction" is proved only as the exact pairing test
  (`factDual_insert_eq_iff`) and for rays and finite non-negative combinations. That the test is
  the same as "in the closed convex cone generated by the old directions" is the bipolar theorem,
  not proved here; not part of the answer.
- Positive volume per event is proved only for the example, not in general; in general events may
  exclude nothing (point 3) or something.
- No dynamics: nothing here moves a cell. Whether facts influence the outside's motion is untouched
  (see `orientStep` in `InsideToOutside`, the agent's candidate law).
- No tent, drawing or drawn volume; L3, V, the State Law, H1 and activation are not mentioned in the
  Lean or redefined.

## How to check

```
cd theory/proofs/lean
lake build Obelisk.FactSaturation
lake env lean check/FactSaturationAxioms.lean
```

Review: `saturation-review.md` (pass with changes, none blocking); findings 1 to 5 applied to
this file and to the docstrings and header of `FactSaturation.lean` (no statement changed).

Every line of the second command should read `depends on axioms: [propext, Classical.choice,
Quot.sound]` (or report no axioms).

Not done (outside this run's write permission): no step for `check/FactSaturationAxioms.lean` was
added to `theory/proofs/reproduce.sh`; the lead should add one beside the `InsideToOutside` step.

## Build receipt

Rebuilt after applying review findings 1 to 5 (docstrings and header only; the declaration list,
re-scanned, is unchanged, so the axiom check file and its report hash are unchanged).

- Toolchain: `leanprover/lean4:v4.34.0` (Lean 4.34.0, arm64-apple-darwin24.6.0, commit
  `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), Mathlib pinned at `v4.34.0` per `lakefile.toml`.
- Repository: `HEAD` `ce12dcf22607995785521c5a3f7d67e3da3df00d` on `main`, with uncommitted and
  untracked changes in the working tree; `Obelisk/InsideToOutside.lean` is untracked, built from
  the file with SHA-256 `97a36c23f8f922f114b6aea3ca682194adff23b8ee0fb67cc380124c9f097dbd`.
- Command: `lake build Obelisk.FactSaturation` (from `theory/proofs/lean`): exit 0, "Build
  completed successfully (8953 jobs)". 43 warnings, none in `FactSaturation.lean`: 29 in
  `Interior.lean`, 9 in `Cells.lean`, 5 in `CircleSegment.lean` (deprecations and linter notes,
  pre-existing). Log SHA-256 `f48fb82e78c2d5a80a8514d52a640ddf253e46ccadec9aa37ba85df3ad6d6ad8`
  (log kept in the session scratchpad, not in the repository).
- Axiom report: `lake env lean check/FactSaturationAxioms.lean`: exit 0; 59 declarations (every
  non-internal name the module adds, from an environment scan, equation and match lemmas included),
  all 59 `[propext, Classical.choice, Quot.sound]`. Report SHA-256
  `4ba9ca455de2012b05d36b18d317d9cb6d460b5d507d2bbd3301c9f10c2dc068`.
- No `sorry`, `admit`, `sorryAx`, `native_decide` or `axiom` declaration in the module or check file.
- File hashes (SHA-256): `Obelisk/FactSaturation.lean`
  `7675a623f224c3e9923ab80b2cce592c79debcb15744c1b0e95d70d78c8e553e`;
  `check/FactSaturationAxioms.lean`
  `02abe22a496e80b67867462dea990a6b217a9424bd77abefb3f2eeb347a38e5b`.
