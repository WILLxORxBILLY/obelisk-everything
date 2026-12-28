# Report: L-withheld-002

## What this pack is
- One Codex session (session 22, "Locate the Obelisk algorithm"), recovered from a saved .js file. Pack part 1 of 2.
- Dates: 2026-12-13 to 2026-12-18. Most of it is 2026-12-13 and 2026-12-17.
- It is a long back-and-forth. Billy (U) asks. The AI (A) answers. About 65 claims were kept (L-withheld-002-001 to 065).
- The last line of the pack stops mid-sentence. Part 2 is not here.
- I have no copy of the earlier "visible" text to compare against. "What it adds" below is judged from the text itself.

## What it says the algorithm is
- Plain first answer: given possibilities, an observable record and a wanted answer, decide whether the record is enough. If not, give a counterexample that shows the missing distinction (001).
- The AI later calls this the strongest idea: what a record lets you recover after a later operation (036, 037).
- Billy's core is one axiom. The AI quotes his words as "the axiom is the algebra. y = binary x sign" (009, 010). Billy wants it compiled so answers are repeatable and deterministic (008, 014).
- From binary x sign: crossing is AND, disagreement is XOR, so any finite Boolean function can be built (017). One sign bit plus composition recovers the whole one-cell algebra (011).
- Obelisk Core is a native executable with no Python (015). Every tool call runs twice and a mismatch is rejected (012).
- Measurement rules, transition laws and observations are explicit premises, not derived (016).
- Billy says the algorithm is the single procedure that reads both outcomes of P versus NP (030). Both routes start from the same rule, encoding and switch (028, 029).
- Force theorem: the switch is forced false exactly when the formula is unsatisfiable (026). Reading it in polynomial time is the unproved step (027, 031).
- Critical binomial exponent: the smallest width that keeps every distinction the allowed continuations can expose (021). It measures record size, not decision time (022, 023).
- Asymptotic orthogonality and the entropy chain turn P versus NP into whether any finite panel of polynomial-time tests decides every 3-CNF (025, 038).
- Curvature: one bit of entropy when flat and curved are both possible, zero when forced (033). A cubic-time case exists for finite group tables (034).

## Results claimed, and what happened to them
- 12-13: SAT reduces to the minimum-probe problem (006). Both P=NP and P not equal NP are exact equivalences, neither decided (019).
- The AI says it missed the asymptotic machinery in its own package (007).
- Native force procedures match direct evaluation on 4,161 formulas but need exponential work on a family (020).
- 12-17: bounded-AND-depth panels are proved to collide (040). Unrestricted panels stay open (041, 042).
- A last-survivor collision on a Petersen formula (045). Then direct formula access defeats that obstruction (046).
- Many invariants were built and each failed to reach a superpolynomial bound. Several of these failures are stated by the AI itself: 048, 049, 051, 052, 053, 054, 055, 056, 059, 060, 061, 062, 063.
- The AI says a superpolynomial result for every shared representation would imply NP not in P/poly. That is stronger than the uniform question (047).
- Final state in this pack: nothing is proved. P versus NP is open (065).

## Corrections and rejected versions (latest last)
- 12-13: Python is not part of the algorithm. The AI had mixed up "make the archive runnable" with "compile from the axiom" (013).
- 12-13: version 1.3 is not fully generalized (004). The universal derivation from the single axiom is still unproved at version 1.5 (the AI says so in the same message as 012).
- 12-13: Billy asks for a frozen copy. The AI gives a byte-for-byte copy of the old archive (035).
- 12-17: the AI finds that a Gemini-written escape theorem assumes an exhaustive list of panels that cannot exist for nonuniform circuits (043). It recommends the original countable, uniformly clocked programs instead (044).
- 12-17: the AI also corrected its own wrong Smolensky link (not quoted as a claim).
- 12-17: the epsilon method does not force accumulation (055). The "inefficiency" invariant fails (059).
- 12-18: a supplied continuation costs no more than the base survival problem (064).

## Contradictions
- Billy asserts a solution several times ("we have the correct algorithm", 030). The AI answers each time that P versus NP is not settled (019, 027, 031).
- The AI first says it used "the original algorithm" and then lists Python-based packaging as the work. Billy objects (013).
- Early messages treat 184 jobs and 25,000+ Lean declarations as the machinery. Later messages say the real core is binary x sign (014, 015).

## What I did not read or settle
- I read all 12,952 lines of the pack, in order. I did not run any code or check any Lean file or receipt. All maths is unverified here.
- The pack has no part 2.
- Some of Billy's messages are heated and contain slurs. I quoted only the usable parts (029, 032).
- Paths such as obelisk-core, obelisk-v7 and the Lean files are pointers to files not in this pack.
