# F-outside-027

## What this pack is

- One file: part 2 of 4 of `obelisk-v7/WALL.md`, copied from the research repo snapshot. The pack gives no archive date.
- It is a list of Lean theorem statements with the axioms each one uses, plus names of "locked" definitions. There is no prose, nothing typed by Billy, and no dates. All claims are labelled `ai`.
- The visible axiom lists name only the standard three (propext, Classical.choice, Quot.sound) or none. I did not build or check any Lean.
- The head of the source file (outside my pack; I looked at it) says the file is generated, and that the build fails if a statement or axiom list changes. It also says some theorems elsewhere in the wall assume cited facts, conjectures or outside certificates.

## The algorithm

- The pack never states the Obelisk algorithm. It gives no steps, loop, questions, start condition or finish rule. It does not say how the algorithm was used on any item. So "how the algorithm was used" is **not stated** for every item below.
- What bears on the core ideas:
  - A one-law "other": every element is itself or its other (001, 002).
  - From it come the X and Z matrices and a determinant, and that determinant decides whether a point is a cell (003-005).
  - The three-place One operation, restricted to two points, gives this unary other (006).
  - Forcing: a map that keeps X and moves Z is one of two quarter turns (007). Dropping the sign condition gives a counterexample (008).
  - The definitions themselves are not printed (039).

## Items, with result and status

"Status" means: listed on the wall as a theorem. The names of the outside problems are **my reading of the statement shapes**. The pack does not name papers or open problems.

1. **Three-operation machine and its tests** (internal, not an outside problem). Many conditions all come down to the machine being "Regular" (009, 010, 014, 037). Some also need the gluing to match the twist (011). Least memory is 16 states if Regular, else 32 (013). The extra cost of a swap is 1, 2 or 4 (015). A fixed open-loop word never does the swap (016). If the machine has no visible involution, plans that read and then branch can realise every map (036). The pack does not say these 16/32 counts are the "32 words".
2. **Relay and local-test variants.** The relay returns after seven ticks (018). With the extra step, parity cannot be read from the port state (019). Local tests alone allow a collapsing rule where composition fails (020). When not Regular, any added tag that reads parity must separate two words (038).
3. **Nine-matching (Temperley-Lieb style) dependence.** A nonzero solution forces d squared = 2 (017).
4. **Parity common information (Wyner).** A unique tangent point exists for n at least 3 (023). Per variable, the value tends to |lambda| log 2 (022).
5. **Exact-correlation detector games.** With central operators, dimension is at least 128^k (024). This was first proved under a named assumption, "SeedAlternative" (025), which is then proved (026). That discharges the condition. Non-central realizations are smaller, 64^k (027). So the bound depends on the central condition.
6. **Noisy reads (minimax).** The two sixth-read risks differ by p(1-2p)(1-p)^4 (028). Adaptive two-question asking matches full information for monotone payoffs (029).
7. **Clifford/fermion hypercontractivity.** A fourth-moment bound holds for even Hermitian inputs (030). The rates are sharp: r^4 at most 1/3, and 1/2 for the cubic form (031, 032). It is stated only for even inputs.
8. **Indivisible quantum-style processes.** Some repeated relay processes are indivisible (033). The monitored one is divisible (034).
9. **Index of a monitoring inclusion.** The least index is 2 (035).

## Changes and corrections

- The pack records no retraction, failure or later correction. It has no dates, so no statement can be ranked as latest.
- The only visible "upgrade" is 025 to 026.
- Counterexamples that limit results are built into the statements (008, 020, 027).

## Contradictions

I found none. Theorem statements alone cannot show whether the definitions mean what the names suggest.

## Gaps and limits

- I read the whole pack. After about line 1500 I read it in a compressed view: long namespace names shortened and wrapped lines joined.
- I did not read parts 1, 3 and 4 of the wall, or the Lean definition files.
- Source line numbers jump widely (about 81,670 to 91,590, and 91,670 to 125,140). Those lines are not in this pack.
- The pack ends partway through an entry (`IndexEntropy.indexFormula`).
- The quotes are formal statements. The plain-English readings of names like "Regular", "Reuse", "Binary" or "central" are limited, since those definitions are not in the pack.
