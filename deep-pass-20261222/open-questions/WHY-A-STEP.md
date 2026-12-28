# Why does a step happen at all? (Dec 24)

Agent-written, 2026-12-24. Check: `../tools/step_check.py` (log beside it), on the four- and sixteen-point models of `3-studies/otherness/Otherness-Actuality/`. Quotes are Q273 to Q288 in `../claims/WRITE-UP.jsonl`, all exact. Where a sentence is my reading, it says so.

## 1. What is settled

- Nothing static forces a step. The two worlds, "frozen" (nothing performed) and "full", have the same comparison table, and "Even a unique allowed act can be left unperformed." (Q278). "Definability alone cannot pick a meaning for occurrence." (Q281). Reported Lean-checked in the Actuality study (`erase`, `frozen`); not rerun here.
- Any new principle must pass this test: "Produce an enacted transition requirement which an enabled-but-frozen expansion violates and independently audit its source, without assuming the obligation the proof was meant to derive." (Q279). The quick form: "The cheapest test of any proposed additional principle is substitution of E empty in this four-element model." (Q280).

## 2. Where the freedom comes from (corrected Dec 28, audit L1-01)

- D1 makes a query a capacity: "A query is something that can cause a computation relative to an argument." (Q273).
- D1 asked: "is a query's meaning its outcome (extensional) or its outcome plus the computation that produced it (intensional)?" (Q274).
- F13 answered: "Both, separated: a query's _profile_ is its meaning; its _derivation_ is its trace." (Q276). The decision table of the implementation edition (`obl-implementation-edition/Decisions.md`, not the register) adds: "Separate occurrence, extensional value, trace and construction." (Q277). (corrected Dec 28, audit L1-01)
- So a filled-in table and a computed one have the same meaning: "A prefilled table can have exactly the same entries as a returned table." (Q287). And to "Can a distinction exist without an act of distinguishing?" the study answers "**Yes in the current algebra.** An act means a test was performed." (Q285).

The register states this freedom itself. D6's amendment: "Execution still requires an actual law specifying what can happen. Autonomous execution additionally requires a selection mechanism. Neither is a consequence of static comparison alone." D7 lists the execution law (A1) and selection (A2) as admissions still to come. So the frozen countermodels are not a hole in the register: occurrence is not given there. The link to F13's split of meaning from derivation is my analogy, not the register's reason. (corrected Dec 28, audit L1-01)

## 3. The one place a step can enter without new structure

- F2 has three conditions. Two are universal (self-silence, symmetry). One is existential: witnessed positivity, "At least one distinction exists" (Q275).
- Read statically (some pair has comparison 1), it holds in the frozen world too. Checked.
- Read as performed (some comparison with outcome 1 was actually carried out), it fails in the frozen world and only there, and one performed comparison is enough. Checked, N = 4 and 16.
- The Actuality study's evidence result is the same condition in record form: a record carries evidence only through performed tests, and "For S empty it requires R to be constant." (Q286).

## 4. What follows if F2 is read as performed

- At least one step has happened.
- If what is performed must respect the comparison symmetries (the transvections), then every positive comparison is performed. The positive pairs form one orbit, so the only symmetric nonempty set is all of them. Checked: 6 of 6 ordered pairs at N = 4, 120 of 120 at N = 16. The study's line is stated under an added premise P: "Under P, every residual positive edge must be realized. Hence E(x,y) or E(y,z) or E(z,x). With the full symmetry and nondegeneracy above, every positive pair is realized." (Q284). Its symmetry-only result is the dichotomy: "For nondegenerate B these exhaust the invariant possibilities." (Otherness-Actuality README, line 16). (corrected Dec 28, audit L1-03)
- The last saved session left an alternative open (`q6-010`): that the whole set of available interactions is the result to be determined. Its next line says the construction "determines it". It does not say that every available interaction is performed. Performing every one of them is a further premise. (corrected Dec 28, audit L1-02)

## 5. How the other routes compare

All of these fail at "E empty", so all pass the quick test. Each needs its own justification.

| Route | Adds | Status |
|---|---|---|
| F2 read as performed (reading W) | adds occurrence (performance) to F2's existential condition; a reading, not forced and not adopted (corrected Dec 28, audit L1-04, M4a-10) | this note |
| P: every absent positive comparison is explained by one bit per point, combined by XOR | a restricted kind of explanation | "P is actually equivalent to nonemptiness of E" under symmetry (Q282); "The one-bit XOR restriction does real work." (Q283); without symmetry it forces at least 1 of 3 and 24 of 60 (checked) |
| B2: an unresolved question requires acquiring a distinction | an obligation | `q6-013` |
| Required handoff | a duty and a storage bound | conditional, Lean (`q6-006`, `q6-007`) |
| Enact one continuing interaction | a duty | 29 classes (`q6-008`) |

## 6. My position, and its limits

My position: reading F2's witnessed positivity as "a distinction has been witnessed" is the smallest change that answers why a step happens at all. It reuses the one existential condition the register already has and adds no reader, measure, record size or duty. F13 says when its split of meaning from derivation starts to matter: "The distinction becomes operational only once 𝒜 includes interactions that consume, disclose or alter permissions (A1)." (Q288). It does not say that occurrence enters there. Reading Q288 as the place where occurrence enters, and F2's witness as the first such interaction, is my reading. (corrected Dec 28, audit M4a-22)

Limits:
- It is a reading (reading W), not a derivation. (corrected Dec 28, audit M4a-09) .obl does not force it either. "There Is Only State" and invariant 2 concern line states (a line needs two distinct ends), not comparison outcomes, and they do not say that an act happens. The collection calls a rule that requires an occurrence "an extra premise" (`obl-a1-a2-derivation/Findings.md`, l.7). (corrected Dec 28, audit M4a-09) It puts occurrence into a primitive, and the test in Q279 asks for a requirement "without assuming the obligation". It does not pass that strict form, and I do not think any route can: anything that forces a step must be false in the frozen world, so it must speak of performance somewhere.
- It undoes part of F13: positivity would be witnessed by a derivation that occurred, not by the profile alone. Profile equality as meaning can stay.
- It gives at least one step, and with symmetry every positive comparison, as a set. It says nothing about order, repetition, or a next step after now. With nothing adopted, a next step is Free (D6): the register fits both a model that stops and a model that goes on. (corrected Dec 28, audit M4a-02)
- A result that uses this reading names it: reading W. (corrected Dec 28, audit M4a-10)

## 7. Reading W (Billy's Dec 24 chat answer, "Adopt that reading", is history) (corrected Dec 28, audit M4a-10)

Reading W: F2's witnessed positivity is read as "a distinction has been witnessed": at least one comparison with outcome 1 was actually performed. It is an ingredient, not an adopted law, and each result below that uses it names it. (corrected Dec 28, audit M4a-10) The register files in the collection are not changed; this is recorded here and in the write-up.

What reading W gives, with the checks above (corrected Dec 28, audit M4a-10):
- At least one step has happened.
- Not from reading W alone: if, in addition, the performed set must be fixed by the transvections (a session premise), in a finite space (finite U is open, F4 OF.2) where every nonzero meaning is an item (a session choice), every positive comparison is performed: 3 at N = 4, 60 at N = 16 (one orbit, checked). That is an execution law, which the register leaves open (A1). (corrected Dec 28, audit L1-05, M4a-10)

Where continuation now sits (my reading; partly tested: kept witnesses in `HOW-A-WITNESS-HAPPENS.md`, ordered single acts in `SEQUENTIAL-TRACES.md`) (corrected Dec 28, audit M4a-20):
- In a fixed finite space, with each pair performed once (a session choice, S4 in `../PREMISE-LEDGER.md`), this gives a finite set of performances, and then nothing more. Performing x against y gives x + y, which is already in the space. If a pair may be performed again (F20's free monoid permits it syntactically), acts need not end, but a repeat adds no new meaning. (corrected Dec 28, audit M4a-18)
- With each pair performed once, more steps are forced only if performing adds new items. (corrected Dec 28, audit M4a-18) F21 makes a trace a query over continuations: "The trace now defines a query." (Q289). Whether a trace is also an item, compared through a profile, is reading I, not F21. (corrected Dec 28, audit L1-06, M4a-10) Suppose each performed comparison adds its trace as a new item that can act later (reading I with enlistment). Suppose also that the performed set must be fixed by the symmetries (the symmetry premise, a session premise, with the Blueprint line read as "perform the whole invariant set"). Then, with reading W, the new item's positive comparisons are forced too, and so on without end: the run never stops. (corrected Dec 28, audit M4a-19)
- So the open point is now narrow: do the traces F21 makes count as new items of the same comparison space, with positive comparisons in the one family that is already performed? `HOW-A-WITNESS-HAPPENS.md` tested kept witnesses (each is a copy of its actor, or zero), not trace items: no new meaning, and only raw traces grow. A trace item's profile x + y is an old meaning too, where every nonzero meaning is an item. So whether a trace counts as a new item is reading I, not a test result. (corrected Dec 28, audit M4a-21)
- Under reading I, P1, premise P2, the Blueprint line read as performing the whole invariant set, and a session-built round law, every round forces a later one. (corrected Dec 28, audit L1-07, M4a-10) With nothing adopted, execution is Free (D6): the static model, where nothing is enacted, and any model that executes both fit the register. Under particular supplied rules, endless runs occur: under the session rule of `SEQUENTIAL-TRACES.md`, 52 of 202 starts never stop, each repeating one act. "No last step" has two senses. "Never stuck" (some act is always admitted) holds if repetition is admitted or derived items are enlisted (reading I). "Never stops" (an act at every step) needs, in addition, a law of enactment (A1), a selection with D7's fixed, specified tie-break (A2), and a progress obligation. Given those, there is no last step (`OBL-TIEBREAK.md`, result 1). The sources alone do not force it. (corrected Dec 28, audit M4a-02)
