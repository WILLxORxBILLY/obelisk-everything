# Report J-extra-046

## What this pack is

One file: `works.csv` from the 20261220 paper-discovery folder, part 2 of 3. It is a table of "rows". Each row is one passage pulled out of a study (Lean theorem lines, `.obl` programs, study summaries, session reconstructions). Row numbers run from about 6602 to 11012. Dates are mostly not given. The text refers to 10 to 20 December 2026 sessions and to a 20 December 2026 research cut. So it is all after Thanksgiving. Almost all of it is AI-written. One quoted Billy message is in row 9619.

The rows are cut loose from their studies. Many are one-line theorem statements with no proof shown.

## What it says the algorithm is

- The "Obelisk Algorithm" is written as four steps (claims 009, 010): what is forced, what is supplied (colliding witness pairs), what is the minimum repair (a lower bound plus a computable decoder that reaches it), then the next irreducible reduction.
- The engine under it is one lemma, `recovery_iff_constant_on_fibres` (013, 014, 015, 016). A record can recover a target only if equal records always give equal targets. If not, add the fewest extra bits that split the collisions.
- A second wording of the procedure is in 011 and 012: name the legal operations, show two cases the record merges, find a later use that separates them, repair, test minimality.
- The language is described as signed comparison: `covers`, `force`, `derive`, `build`, `compile`, `reuse` (017, 018, 019, 020). The 32 words and price list are linked (`words.md`, `dict.json`) but not here.
- Memory is a quotient: two histories are the same if every allowed future gives the same traces (025, 026, 027, 028).
- Otherness: four rules (neither, is, isn't, both) come from two entries per Boolean question (003). One identity theorem says agreement of full comparison profiles is the only substitution-safe identity (029).

## What it adds, changes or corrects

- Original core (001, 002, 005, 006, 007): two instructions "the dualities emerge" and "it is just charge and otherness" are cited. The "exactly one other" premise is a construction from one thread, not the original axiom. Row 6959 gives the compact core: exchange X, sign Z, ZX = -XZ, (XZ)^2 = -I.
- Row 6959 also says 845 research functions were a mistaken reading of compiling the core (008).
- Corrections: purification gives D not 2D (038). A cost claim was overturned by a degree-two counterexample (037). Status lines in an earlier audit were superseded (039). Otherness alone forces no event or permission (031, 032). The checker's "Proved" verdict has gaps (044, 045).
- Latest memory-horizon statement: 18 writes are necessary and sufficient (058). Earlier horizons 5, 9 and 16 were revised along the way (057).
- Billy pushed the work toward things that run: force logic, agreement with real `.obl`, "must all compile and compose" (033, 034, 035). He also asked for "our own language" (053).

## Proof status

- Lean checks finite pieces only. Larger derivations are written or Python (036, 040, 041). Axioms are only the standard three (042). Runs were repeated with digests (043).
- P versus NP is not settled (048). A universal derivation of the corpus from one encoding is open (022). No computational advantage is established (060).
- Lorentz cone and complex response results are conditional (055, 056).
- Cone and notebook terms are author prompts needing their own assumptions (049, 050).

## Contradictions

- Memory horizons 5 and 9 versus 16 versus 18 (057, 058).
- A "32 laws" class appears in two places and agrees (046, 047).
- Row 10901 (read, not claimed) says 5 and 9 are sharp. Row 10808 says they fail. I took the later reading by row order only. Row order is not time.

## Not read or not settled

- I read every line of the pack. Many near-identical `.obl` and `theorem j_N_...` rows I only skimmed for content: rows 7203 to 7573, 7627 to 7762, 8827 to 8962, 9040 to 9100, 9253 to 9300, 10395 to 10635.
- Files named but missing here: `CANON.md`, `words.md`, `dict.json`, `Clock.obl`, `Form.obl`, `fundamental-9d56c052/examples/01..05_*.obl`, `cert*.json`, `Theorem.md`, `Rules.lean`, the Gemini register, `dialogues.txt`, `DICTIONARY.md`. These matter most for the algorithm.
- The "230 law" is named once (row 6826) and not defined here.
- Dates are unknown for most rows, so "latest" is judged only from text.
