# Why does a step happen at all? (Dec 24)

Agent-written, 2026-12-24. Check: `../tools/step_check.py` (log beside it), on the four- and sixteen-point models of `3-studies/otherness/Otherness-Actuality/`. Quotes are Q273 to Q288 in `../claims/WRITE-UP.jsonl`, all exact. Where a sentence is my reading, it says so.

## 1. What is settled

- Nothing static forces a step. The two worlds, "frozen" (nothing performed) and "full", have the same comparison table, and "Even a unique allowed act can be left unperformed." (Q278). "Definability alone cannot pick a meaning for occurrence." (Q281). Reported Lean-checked in the Actuality study (`erase`, `frozen`); not rerun here.
- Any new principle must pass this test: "Produce an enacted transition requirement which an enabled-but-frozen expansion violates and independently audit its source, without assuming the obligation the proof was meant to derive." (Q279). The quick form: "The cheapest test of any proposed additional principle is substitution of E empty in this four-element model." (Q280).

## 2. The freedom comes from a choice the register already made

- D1 makes a query a capacity: "A query is something that can cause a computation relative to an argument." (Q273).
- D1 asked: "is a query's meaning its outcome (extensional) or its outcome plus the computation that produced it (intensional)?" (Q274).
- F13 answered: "Both, separated: a query's _profile_ is its meaning; its _derivation_ is its trace." (Q276). The decision tables add: "Separate occurrence, extensional value, trace and construction." (Q277).
- So a filled-in table and a computed one have the same meaning: "A prefilled table can have exactly the same entries as a returned table." (Q287). And to "Can a distinction exist without an act of distinguishing?" the study answers "**Yes in the current algebra.** An act means a test was performed." (Q285).

My reading: the frozen countermodels are not a hole in the register. They follow from F13's decision to keep occurrence separate from meaning.

## 3. The one place a step can enter without new structure

- F2 has three conditions. Two are universal (self-silence, symmetry). One is existential: witnessed positivity, "At least one distinction exists" (Q275).
- Read statically (some pair has comparison 1), it holds in the frozen world too. Checked.
- Read as performed (some comparison with outcome 1 was actually carried out), it fails in the frozen world and only there, and one performed comparison is enough. Checked, N = 4 and 16.
- The Actuality study's evidence result is the same condition in record form: a record carries evidence only through performed tests, and "For S empty it requires R to be constant." (Q286).

## 4. What follows if F2 is read as performed

- At least one step has happened.
- If what is performed must respect the comparison symmetries (the transvections), then every positive comparison is performed. The positive pairs form one orbit, so the only symmetric nonempty set is all of them. Checked: 6 of 6 ordered pairs at N = 4, 120 of 120 at N = 16. The study states it: "With the full symmetry and nondegeneracy above, every positive pair is realized." (Q284).
- That is the alternative the last saved session left open (`q6-010`): the result is the whole set of available interactions, so nothing needs to be selected.

## 5. How the other routes compare

All of these fail at "E empty", so all pass the quick test. Each needs its own justification.

| Route | Adds | Status |
|---|---|---|
| F2 read as performed | nothing new; changes the reading of an existing condition | this note |
| P: every absent positive comparison is explained by one bit per point, combined by XOR | a restricted kind of explanation | "P is actually equivalent to nonemptiness of E" under symmetry (Q282); "The one-bit XOR restriction does real work." (Q283); without symmetry it forces at least 1 of 3 and 24 of 60 (checked) |
| B2: an unresolved question requires acquiring a distinction | an obligation | `q6-013` |
| Required handoff | a duty and a storage bound | conditional, Lean (`q6-006`, `q6-007`) |
| Enact one continuing interaction | a duty | 29 classes (`q6-008`) |

## 6. My position, and its limits

My position: reading F2's witnessed positivity as "a distinction has been witnessed" is the smallest change that answers why a step happens at all. It reuses the one existential condition the register already has and adds no reader, measure, record size or duty. F13 itself expects occurrence to enter through interactions: "The distinction becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions (A1)." (Q288). F2's witness is the first such interaction. That last join is my reading.

Limits:
- It is a decision, not a derivation. It puts occurrence into a primitive, and the test in Q279 asks for a requirement "without assuming the obligation". It does not pass that strict form, and I do not think any route can: anything that forces a step must be false in the frozen world, so it must speak of performance somewhere.
- It undoes part of F13: positivity would be witnessed by a derivation that occurred, not by the profile alone. Profile equality as meaning can stay.
- It gives at least one step, and with symmetry every positive comparison, as a set. It says nothing about order, repetition, or a next step after now. Continuation stays open.
- Whether to read F2 this way is Billy's call.

## 7. Decision (Billy, Dec 24, in chat): "Adopt that reading"

F2's witnessed positivity is read as "a distinction has been witnessed": at least one comparison with outcome 1 was actually performed. The register files in the collection are not changed; this is recorded here and in the write-up.

What it gives now, with the checks above:
- At least one step has happened.
- With the comparison symmetries, in a finite nondegenerate space, every positive comparison is performed: 3 at N = 4, 60 at N = 16 (one orbit, checked).

Where continuation now sits (my reading, not yet checked):
- In a fixed finite space this forces a finite set of performances, and then nothing more. Performing x against y gives x + y, which is already in the space.
- More steps are forced only if performing adds new items. F21 says a performed trace becomes one: "The trace now defines a query." (Q289). If each performed comparison adds its trace as a new item, and the new items keep positive comparisons with old ones in the same symmetry family, the adopted reading forces those comparisons too, and so on without end.
- So the open point is now narrow: do the traces F21 makes count as new items of the same comparison space, with positive comparisons in the one family that is already performed? Tested in `HOW-A-WITNESS-HAPPENS.md`: no on the side of meaning; only raw traces grow. (The conclusion drawn there, that continuation must come from A1, held only under reading E and is withdrawn; under reading I, with premises P1 and P2, every step forces a later one: `ROOTS.md`, `SYMMETRY-PREMISE.md`.)
