# Note on the prior thread (2026-10-31 to 2026-11-01)

Agent-written 2026-11-08. Billy pasted the thread saved in `SOURCE-prior-thread-20261031-to-1101.md` into the Raphael Rooms session without comment. This note says what in it is Billy's, what it adds to the model as filed, and where it differs. Nothing here is a ruling; the differences are for the reconciliation to settle under `RECONCILIATION-PROTOCOL.md`.

## Billy's words in that thread, verbatim

1. "let's say that there was one axis spanning the continuum from material to constitutive. i.e. something is just there (material) to something is just inherently the goal or the "ought" or just self evidently true without being substantiated by observation. if this were a geometric space, and an ontologically clean one, what would the two other continuum axes be?"
2. "well this is basically almost the exact framework that rang true to me conceptually that I have since formalize and only recently learned about the philosophical traditions and those sorts of things here."
3. "has anyone had success actually modeling this out to represent institutions or human social systems as emitting the same types of dynamics and cycles as non biological systems?"
4. "yeah elite overproduction is one of my hypotheses too. I wonder what these have yielded in terms of actually visualizing the models? "sociophysics" is literally exactly how I was thinking of it too lol."
5. ""social temperature" interesting. what I've landed on is that there are agientic cells that have some level of activation, which says nothing of the direction of their observance of the local axiom, only that they are highly activated and energized. and the space is quasi markovian I think"
6. "yeah human systems do definitely perform "egress" and things like that, in a way that it happens at the cellular level too. so yeah basically this can be mapped all with nodes and eigenvectors right?"
7. "I haven't been so lucky in actually pulling off proper simulations. I'm a conceptual reasoner and relying on LLM systems to do this is not so easy because I think they can't hold so many dimensions and facets in mind at once. I need to split things out but it's hard"
8. "the hard part is the sort of translation of semantic meaning into physical space. there is a singular point of translation or "representation" like the tip of a euclidian cone and then the rest of the space downstream, in my head, can be like computationally semantically defined. but I am not a machine learning expert. but essentially I'm trying to model a local axiomatic space starting with actual real things like in the us "self evident truths" or e.g. Black Lives Matter."
9. "interesting. so you're saying just a modular approach to experimentation. like I have a LOT of lean proofs and conjectures and like formal definitions of the whole framework. I have little in the way of real robust bounded experiments"

Everything else in the thread is the other model's and carries no authority here. Its reported simulation numbers (eigenvalue 16.19 to 7.53, gap 4.84 to 2.69, variance 0.0039 to 0.0135) are that model's output, unverified, with no code shown.

## What this adds to the record

- **The incoming repository will contain Lean.** Item 9: "a LOT of lean proofs and conjectures and like formal definitions of the whole framework." The reconciliation's Phase 1 inventory should expect `.lean` files and a `lakefile`, and the crosswalk in Phase 2 should pair each Lean theorem with the statement it matches in `../cone-model/FORMAL-MODEL.md` (S1 to S7, Lemmas, Theorems 4.2 to 4.6, 4A.1, 5.x, 6C.x), or record that there is no match. Item 9 also says what the repository lacks: "real robust bounded experiments". The Python tests in `../cone-model/py/` and the ml-pipeline record are the bounded experiments; that is what this side brings.
- **The cone was Euclidean in Billy's first statement.** Item 8: "a singular point of translation or "representation" like the tip of a euclidian cone." The ruling of 2026-11-07 is "Hyperbolic, cone" (RULINGS-cone-20261107.md). `IDEA-euclidean-core-hyperbolic-space.md`, option 1, is the reconciliation of the two: the hyperbolic plane is Euclidean to second order near the axis, so the first intuition is the near-apex limit of the ruled geometry, not a contradiction of it.
- **Activation is separate from direction.** Item 5: cells have "some level of activation, which says nothing of the direction of their observance of the local axiom." The wave facet (§6C) already carries this split: each cell holds a complex amplitude, whose modulus squared is the Born mass (activation) and whose phase is the direction. The facet was built on the ruling "Wave amplitude" of 2026-11-07 without this earlier statement in view; the two agree. Open: the facet's phase is per cell, not a stance relative to the apex. A stance would need a reference phase at the apex. Candidate for §8.
- **The space is "quasi markovian."** Item 5. The octant operator (§6B) and the wave facet are both first-order Markov on slice masses; the test on the BLM series found no operator beats stay-put (RESULTS-20261107.md). "Quasi" was not built. Hysteresis, a second-order chain, or a hidden state are the usual ways to add it; with 40 transitions in all (33 with a predecessor), none can be fitted honestly yet. Record as open.
- **Egress** (item 6) is mass leaving a structure. In the model that is a fact crossing the cone surface outward. Together with the restoration hypothesis in `IDEA-hoffman-deacon-levin.md` (candidate E8) this gives a two-sided test: inward restoration against outward egress, both measurable on the series as signed crossings of the cone radius.
- **Nodes and eigenvectors** (item 6). The model has no graph. The playground's octant chain has a spectrum (its stationary point is the leading eigenvector of the operator), which is the only spectral object on this side. If the repository has an adjacency matrix, the crosswalk must say what its nodes are in cone terms (facts, cells, or agents) before any spectral gap can be compared.
- **Elite overproduction** (item 4) is one of Billy's hypotheses. Nothing in the cone model addresses it. Record for the crosswalk; Turchin's variables would be facts in the space, not axes.

## Axis drift between that thread and the model as filed

The other model proposed, and Billy said was "basically almost the exact framework": axis 1 material to constitutive, axis 2 particular/localized to universal/omnipresent, axis 3 dependent/relational to absolute/autonomous.

The model as filed (HANDOFF-CAPSULE §2, item 1) has: x contingent to necessary, y material to constitutive, z one to many. Material to constitutive is common to both and is the depth axis of the cone either way. The other two pairs are not the same words:

| Prior thread | Filed model | Same thing? |
|---|---|---|
| particular to universal | one to many | Not obviously. Universal is about holding everywhere; many is about who bears the fact (part/whole). A universal can be borne by one. |
| dependent to absolute | contingent to necessary | Close. Absolute/autonomous is what stands on its own; necessary is what cannot be otherwise. Both measure how firmly a fact holds, from different sides. |

Which labels Billy's own formal definitions and Lean use is unknown until the repository is in. This is the first item for the crosswalk: the axes themselves, before any theorem. Do not assume the filed labels are the originals.

## Not in that thread

Hyperbolic slices, the count law, the depth theorem, the y = 1 reference pole, the apex-centred chart, the octant operator, the wave facet, the ml-pipeline test. All of these are from 2026-11-07 and later.

## Update, 2026-11-08 23:45: the crosswalk's first item is settled, in Obelisk's favour

The Three-axis session's version 8 (`../cone-model/THE-SPACE.md`, after research passes 3 and 4 and Billy's rulings of 23:07) redefined the axes: y is how much else rests on a fact (the constitutive a priori); the horizontal plane is the compass of the system's exchange loop with Obelisk's own poles, global, output, local, input; "how firmly a fact holds" and "who bears it" are retired. So the table above is history. Against the prior thread: material to constitutive survives as the vertical, now measured by presupposition rather than counts-as; the prior thread's "dependent to absolute" is the nearest earlier wording of the new vertical (what stands on its own against what inheres in something else); "particular to universal" has no axis in version 8, and the pass-3 synthesis flags generality as a possibly hidden fourth dimension. The Lean crosswalk, when Obelisk_real arrives, now starts from Obelisk's poles rather than from this folder's labels.
