# Check 5, key P-B1: the 37 changes of the last round in part B1 (3.7, 3.8)

Agent-written, 2026-12-23. For every entry I printed its records, opened the source file at the cited line and read around it. 23 entries hold. 14 carry a fault; they make 13 faults, since entries 16 and 24 share one. The exact old and new texts are in the structured result. Each old text occurs once in the part, and no two overlap.

## Faults, worst first

**F1, high, wrong status (entries 24 and 16).** Three changes with the same old text were applied one after another. The sentences of entry 24 ("The study gives the exact test ..." to [ST-B077-009]) now end the bullet "Agreement is not truth (v4, 8 December; kernel-checked ...)". A reader takes "the study" to be the v4 file, so the rule on *must differ* gets a wrong source, date and status. It belongs after [ST-B077-006], the bullet before. In the same span, "rules out every assignment of values to points" lacks "whose differences give the step values" (the source: no potential with α = d⁰φ).

**F2, medium, wrong mathematics (entry 9).** "So no function of the two values bounds the whole at that order." A collision shows that the two values do not fix the whole. It cannot show that no function bounds it; a large enough function always does. The dossier says only that no function "tightly" bounds it (ruling CJ04). The repair holds only for orders above 1 and for one definition (CJ07). "Claimed." is not the source's status: the dossier marks it proved.

**F3, medium, contradiction (entry 11).** The new bullet stands under "The closed cone is the force table". In the Fork chart the cases that occur have d ≤ r ≤ 1, and the open ones lie off the cone at r above d; the file calls that region the exterior. The three bullets above put the free cases inside and say that nothing can lie outside. The text does not say that the two pictures differ.

**F4, medium, wrong mathematics (entry 2).** "A content b is the set E_b of the situations that fit the axiom". In the file Ω_A is that set, and E_b is a subset of it. As written, "Entailed" holds always, and Ω_A is never explained. The file also calls the model a proposed candidate.

**F5, medium, unclear (entry 35).** The sentence on [ST-R020-004] landed at the end of the bullet on the hyperplane. "For every finite order read this way" now points at the wrong model. It belongs after [ST-R018-003].

**F6, low, unclear (entry 36).** The sentences on noise landed at the end of the bullet on the Sibson collision, straight after its status word. They need their own bullet.

**F7, low, unclear (entries 14 and 4).** The part gives one result twice as two older results: 2n − 1 numbers kept, in 3.7 (12 November) and in 3.8 (v5, 4 December). The v5 file says that the older version proved it first.

**F8, low, a condition dropped (entry 13).** The row of "exactly when" needs T symmetric; the spine says so. The bullet is titled with the quarter turn and never shows it; the record has the last step.

**F9, low, unclear (entry 18).** The note of 17 December is cited beside a claim that it does not touch. None of its five errors is in the sphere claim, and the stored paper carries the repairs that I looked up (B1, B2, B3, B5).

**F10, low, unclear (entry 20).** The colon makes the quote look like the ground for equal weights. "r" is not explained, and "fixes its region" needs the given height.

**F11 to F13, low, unclear.** Entry 10: "collides on 14 cases" reads as if all 14 collide. Entry 37: "equal counts on every cut" is weaker than the source's identical histograms. Entry 5: "Positive tables" is not what the file says (no mixture gets a negative value).

## What holds

- Every quote in the 37 entries is exact, and each stands inside the stored quote of its id.
- Numbers that I recomputed: 7/16, 13/16 and 5/16 against 1/4 (entry 1); r² = 3 − 6q (20); the transversal of the XOR table (33); the entropy of a line of m points, 2 − 2^(1−m) (35); the algebra of D and of the anticommuting pair (13).
- Statuses match the sources in entries 4, 5, 6, 10, 12, 15, 16, 26, 33 and 35.
- Entries 1, 3, 6, 7, 8, 12, 15, 17, 19, 21, 22, 23, 25 to 34: the file says this, in this model, under these conditions.

## Not checked

- No proof was rebuilt and no Lean was run. Lean statuses are the sources' own.
- Entry 7 also cites FOUNDATIONS.md line 53; I did not find that file at the stated path. The other source carries the claim.
- Entry 9: I read the dossier's master document, not its Lean modules or the paper.
- Entry 1's second case comes from a compressed session summary; I checked the arithmetic and the date only.
- The writer's own scripts (checks A to F) were not rerun.
- Sentences of B1 that the last round did not change.
