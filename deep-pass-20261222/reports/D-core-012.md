# D-core-012

## What this pack is

It holds one file only: part 12 of 13 of `obelisk-v6/WALL.md`. It has no v7 text, although the task said it would have v6 and v7. The date is unknown. Speaker label: ai on every claim.

It is a list of Lean theorem names, their axiom lists and their statements. The head of the source file (outside the pack) says a script generates it from guard files and Lean's own output.

## What it says the algorithm is

Nothing. There is no statement of the algorithm, no steps, loop, start condition or finishing rule. There is no prose about Obelisk. Nothing here is an engine that runs.

## What it says is proved

I did not build or run any Lean. The axiom lists in the pack show only `propext`, `Classical.choice`, `Quot.sound`, or fewer. "Proved" below means the file says so.

**Cone.** For sizes 5, 6 and 7, if the finely pooled readout is zero at all times, the state is zero (003, 004, 005). The route is that two "sheets" share no nonzero eigenvalue (001, 002), checked by polynomial certificates (006). These are fixed sizes. Size 8 certificates start at the end of the pack. No general-size version appears here.

**Memory.**
- A four-state model for two named gates works exactly when 3a² ≤ 2 (010). Above that, at least five states are needed (011). Three states need 3a² ≤ 1 (012).
- Words up to length 2 fix all words (013). A general finite-length version is stated (014).
- Contact points form a regular polygon under a mirror condition (007). A second module drops the mirror condition and uses an edge condition with a ≤ Re η (008).
- Also: a 2k threshold (009), bits plus qubits for the Ising chain (015, 016, 035), and an existence result for a best carried factor (033).

**Circuits and "other".** A map obeying the "one law" leaves two values and is unique (017, 018). The source code, outside the pack, defines it as `s x = y ↔ x ≠ y`. It defines "other" as XOR and "change" as AND, matching the arithmetic in 019. AND of d bits needs d−1 change gates (020). Quaternion word programs cannot do AND of 5 (021). A5 programs can do AND of any size (022), and 3-clause satisfiability translates into A5 equations (023).

**Holonomy.** Quaternion sphere systems: closure (024), a twisted system with no solution (034), solvable after removing any face (025).

**Other.** A fusion multiplicity law (026), a pointed versus non-pointed dichotomy (028), a tunnelling rate (031), and a contrast constant (032).

## Cautions on names

- `conditional_stability_fifteen_primitives` states only that ε < 1/135 gives 8/9 < 1 − 15ε (027). It mentions no primitives and no stability.
- Several "joins" are separate facts joined by "and" under one name (029, 030). The name alone does not show a connection.
- The A5 existence statement gives no program size (022).

## Changes, corrections, contradictions

No withdrawal, retraction or failure is recorded in this pack. I saw no contradiction. The only visible step between statements is 007 to 008, where one hypothesis is replaced by another. The pack gives no dates for that order.

## What I did not read or could not settle

- I read all 8582 pack lines. The pack had already removed repeated paragraphs.
- Parts 1–11 and 13 of WALL.md are not in this pack.
- Most definitions behind the statements (sheets, gates, diamond, readout, "Carries") are not shown. So I cannot say what the statements mean for the algorithm.
- The head of WALL.md says some theorems elsewhere rest on cited hypotheses, external conjectures or outside certificates. I did not check whether any listed here do. The statements I quoted show their own binders only as far as quoted.
