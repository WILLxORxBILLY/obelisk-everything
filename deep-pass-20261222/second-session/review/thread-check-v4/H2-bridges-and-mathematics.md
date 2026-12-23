# H2: the bridges and the mathematics of A1.md

Agent-written, 2026-12-23. I opened each cited file. The writer's script runs: 47 lines, all pass. My own checks: `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/h2_check.py` (22 lines, all pass). The structured result has the exact old and new text.

## Worst faults

**1. "One term, six places": the lead sentence is false for two rows.**
- "One product of two comparisons" fails for the pairing. No single product of a reading of one thing with a reading of the other gives it (check T1). It is the product in both orders, added. The pairing of two fully live things costs two paid steps on one cell (T4).
- With quarter turns, two factors i bring a second product, the carry (B6a). One product holds only for the eight real words (B6b). On n cells the source has one product for each cell.
- The parting at the third input is incomplete. A second turn read at a probe also gains a product of three (T3a). Sign tables and word products stay pairwise (T3c).
- A stronger true form exists (T2). Take t = left sign bit AND right exchange bit. The pairing is t in both orders. The sign table *both yes* and the carry are t of a word with itself. OR minus XOR is t on single bits. The paid step is t on two crossing axes. So "one form" is honest. No source says "one quantity".

**2. Free or paid: a needed condition was written as a sufficient one.**
- The source: "The product appears only because **both** operands depend on the same input x." The document: "It is the paid step when both depend on the input." Counter-example, in the register itself: `change(p,p) = p` (D5, line 33). On three bits, 28 products of two live readings are free (F1).
- The exact rule is the dictionary's: a paid step is a product that sums do not already give ("`a_m & b_m ∉ Aff`", line 42).
- The register has a second count: every `change` written costs 1, "not a function of the meaning" (D5, line 55).

**3. "`change` is the one paid step" is wider than the reference program.** `ForceDictionary.lean` line 754: "`1` for `change` and quadratic `compose`, `0` otherwise". `compose` joins two named lines and costs 1. So "named against live" fits `compare`, `turn`, `braid`, `produce`, `word` (products of fixed bits, cost 0) and `change`, with one exception. The reading does fit F9 and R1.

**4. Bridge 7 drops the source's limit.** The cited sentence is about these two closures. Its next sentence is "No general complexity separation follows." The document says "the record's form of P against NP". Also the second closure runs "inside a proposed final space". With enough paid steps every fixed answer can be built. The gap is a price, not a set of answers.

**5. Bridge 1: the test alone does not give the sign.**
- The equivalence is right. "Do not commute" is the Lean hypothesis (`nontriv`, plus no torsion). The exact exclusion is weaker: V is not plus or minus 1 (B1a, B1b).
- "One outcome" must be "each outcome" (B1c).
- The source: "O1–O2 alone keep κ free." k = 0 is a further demand, the fair coin.
- "The cone is round" holds with the two readings as axes. Stronger, my check B1d: for any k between −1 and 1, (V − kU)/√(1 − k²) is sharp and has the sign rule with U. The sign is present at every such k.

**6. Bridge 6.** "Twice the AND of two of them" does not say which two; the record calls that choice "decisive" [T-bs-01]. The source proves the rule on n cells. "One sum and one product, as the turn does" is the writer's step, exact only for real words. "Kernel-checked" should stand before it.

**7. Row 3 in full drops one demand.** The source counts things with equal comparisons as one and takes an actor that crosses something. If the actor crosses nothing, all 256 changes of that form keep every comparison (R3a). Stronger, in the record [T-fnd-01] and in my check R3c: the form follows from commuting with every turn that leaves the actor fixed.

## Smaller faults

- Bridge 2: "smallest possible" is right ("Four is the first possibility"). The model is missing. The title cannot be followed. Stronger and in the file: a least set of 2m cases carries the pairing on m − 1 cells (B2a). That part is a written proof.
- Bridge 5: 2^r counts record values: r bits. The horizon h is missing. The source is a program sheet (B5).
- Bridge 3: F9 says "geometric realization", so "can be built as".
- Three kinds of step: "live" is not defined. With actor and target each a named thing switched by one bit, the claim holds (L1). If the actor's own bits are live, a named target already costs a product (L2).

## What holds

- N13, N14, N15, N16, M1, N1, N2, N8 test what they are cited for.
- Bridge 3's formula is the source's. Bridge 4 matches the source's model.
- Turn and braid cost 0 in the dictionary. A swap flips the sign exactly when the two cross.

## On the main statement

No bridge composes two parts. Each is true in its own model once its conditions are back. "One term" leans toward "one thing" again; it stands as one form with an exact link. One fact bears on the open centre: the reference program prices `compose` as a paid step.

## Not checked

No Lean proof was run. The v7 `BinarySign.lean` is not in the collection at its cited path; I read the copy of 13 December. Steps 3.7 and 3.10 and the Rust code were not read. In the dictionary's quantum output a product of two live bits that lands in a sign may be free; the record does not settle it. No fact here comes from memory notes.
