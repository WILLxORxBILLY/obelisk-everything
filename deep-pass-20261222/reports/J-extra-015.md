# J-extra-015

## What this pack is
Printed Lean definitions from the guard files of the v6 core in the 2026-12-22 repo copy (`core/Guardrails/Obelisk/...` and `core/Guardrails/ObeliskV6/...`). The guard files hold `#guard_msgs` checks, so each block is the expected printout of a definition or structure. All of it is AI-era repository text. I saw nothing typed by Billy. No passage carries a date. I ran no Lean, so I cannot say whether these checks pass.

Repeated text was removed from the pack. What is left is mostly definition bodies. It has almost no prose and almost no theorem statements.

## What it says the algorithm is
It does not state the algorithm. There is no loop, no start condition, no stopping rule, no list of 32 words, and no language. It should not be read as a procedure.

What it has are formal building blocks that may be readings of parts of it:

- **A component with an interface.** A state has allowed actions, an update and an output (001). A forbidden action does nothing (002). What a state shows is its output plus what it permits (003). Two states are the same if no sequence of actions ever tells them apart (004). Maps must keep all of that (005), and states can be collapsed by that sameness (006). Components pair with an environment (007) or wire into a network (008). There is also a two-bit loop-consistency pair (009).
- **Memory and closure.** Divisibility of a table process (010), whether coarse labels have their own law (011), a turn-rotation requirement for a hidden-state memory model (012), and sufficiency of a label (013).
- **Locality.** Disjoint supports are assumed to commute. This is built into the structure as an axiom (014). A guard model shows the axioms also admit a trivial instance where every bracket is zero (015).
- **Cone and admissibility.** A cone membership test (016), a slope cell (017), a ratio window for values (018) and a legal swap (019).
- **Contact between excitations.** Shared, linked or unlinked, by the sign of a resultant (020).
- **The four distinctions.** Is, is-not, both, neither as four vectors with two maps: one swaps is and is-not (021), the other swaps both and neither (022). They are also coded as a two-bit group (023). There is a "constitutive remainder" matrix (024) and a "no preferred word" condition (025).
- **A chart.** Conditions on reading radius and depth (026) and the chart (k·depth, k·radius) (027).

Other items: a four-state exchange giving meet and join (028), a Majorana-style adaptive protocol with a teleport example (029, 030), Ising charge labels and a diagram rule (031, 032), one scalar identity (033), a Bayes posterior (034) and a two-port agent (035).

## Adds, changes, corrects
- Adds only exact definitions. These are useful for checking what a named theorem elsewhere actually means.
- I found no retraction, correction or comparison between versions. Nothing here is marked as the latest statement.
- Guard files point to a `Guardrails.lean` for rules (036). A file of that name is at the top of the v6 repo copy. I only looked at its opening import lines.

## Cautions
- "Teleport", "agent", "policy", "game" and "memory" are names of small finite definitions. A name is not evidence about the Obelisk idea.
- Printed definitions prove nothing by themselves. Theorem results need the statements and their checks, which are mostly not here.
- Several structures are repeated in near-identical copies under different namespaces (locality algebra, Pauli operators, depth-ratio admissibility). That is duplication, not independent support.

## Contradictions
None found within this pack. The admissibility and legal-swap definitions differ in form between namespaces. I did not check whether they are equivalent.

## What I did not read or settle
I viewed the whole pack. The long mechanical stretches (diagram rewrite rules, path-coordinate terms, type signatures, matrix and cocycle helpers) were skimmed, not studied. I did not open the source Lean files behind these definitions, apart from the head of one guard file and of `Guardrails.lean`.
