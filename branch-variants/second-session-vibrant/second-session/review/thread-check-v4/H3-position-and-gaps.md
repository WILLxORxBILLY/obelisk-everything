# H3: the position (section 4), the gaps (section 7), section 6, section 2

Agent-written, 2026-12-23. I printed the 74 records of sections 4 and 7 and opened each source file that carries a claim. I read `main.md` from line 960 to 1135 and from 2550 to the end, the Drive reading copies, the maps of 20 December and both texts of 18 December. The writer's script passes.

## Verdict on the main statement

"Exact parts, one open join" holds: four texts of 20 to 23 December name the join as missing. "A loop that is exact at each step and is not yet closed on itself" does not hold as written. The record closes the loop inside each model. It leaves open where the model comes from.

## Faults, worst first

**1. High. "Step 6 is not done" (sections 1 and 4).** In the text of 18 December composition is reuse in a context, and the same file gives the closure: "When the contexts contain the identity and are closed under composition, this signature gives the coarsest reusable refinement of the original observation." (`Grand150/src/28`, line 10938). The audit of 12 December calls it "the classical behavior quotient" (`theorem-audit-2026-12-12/README.md`, line 15). On 21 December: "Preservation under `reuse` extends through arbitrary finite continuations: PROVED" (`main.md`, line 3229). So step 6 is done wherever the allowed continuations are given. By the document's own test: a work that never repeated the test, and a work with the exact closure in each model, get the same sentence.

**2. High. Missing: the record ran the loop on its own successor (sections 4 and 7).** `main.md`, line 2624: "take q to be the successor being tested." The comparison graph does not fix its successor; one bit repairs it [T-main-21]. Under one supplied rule it does: "The previous comparison graph determines the next interaction. That interaction creates the contact used by its successor." (line 3153). The study's limit: "A comparison must be supplied, and an enabled interaction must occur for the graph to advance." (`participation-trace/selector/README.md`, line 5). A reverse rule fits too: "The existing primitives do not choose between them." (line 3159). Section 7 names "one model in which one construction makes its own next admitted input" as the thing to find. It exists, under a supplied rule.

**3. High. "Each supplied" (gap 9; row 12 in section 4).** The answer of 21 December 00:40 withdraws the general need for a direction bit [T-main-23]. Under the transfer rule in place, direction follows from forced against free [T-main-24, T-main-25], and from strict containment of the sets of forced questions (line 3928, "Proved"). Step 3.11 has this; sections 4 and 7 contradict it.

**4. Medium. "Refuted for the static table only" (section 6; section 2 point 4; gap 7).** Also refuted for the comparison graph [T-main-21] and for the complete prior state of the runtime in place [WRITE-UP-Q24]. Not established: that every closed expression lacks a selector.

**5. Medium. "So every repair has a price in one unit" (section 4).** The record prices repairs in labels, bits, requests, paid steps and states. The newest account keeps them apart: "These three representations need not interconvert losslessly." (Spine, line 66).

**6. Medium. The Spine is made wider (section 4).** It speaks of "the overnight work" of five lanes, and gives "a coherent blueprint for" a language. "Forced continuation" names what the work reduces; it is not a name for the missing closure.

**7. Medium. Missing gaps (section 7).** [O-newest-022] lists four things to force: observation family, selection and persistence, weighting, joint realization. Persistence and weighting have no gap. Nor has the status-table row "among indistinguishable sufficient alternatives". Q22 is about two different admitted requests that no symmetry exchanges; gap 9 covers symmetric candidates only.

**8. Medium. The status table (section 7).** The bullets match its 14 rows. The heading does not: the table is titled "How far we've actually reduced A1 and A2", and it is a snapshot of 20:50 UTC. The answer of 00:40 changed its row "Which participant acts".

**9. Medium. Gap 3, "one against two": a condition dropped.** The source: "With the same charge section for both inputs and the output". With another convention "the quaternion prices drop to one and two".

**10. Medium. "Gaps 2 and 4 may join": the record has the exact bridge.** "Its fixed-axis controlled version gives the sign exponent xy. If the sign change is readable, that is a reusable Boolean product." (`grand-synthesis-1218-b/Synthesis.md`, line 38).

**11. Lower.**
- "Gap 7 has none." It has a one-bit repair of the record [T-occ-01] and demands that force a step (3.11).
- Gap 15, "The light cone is a cone of forms". Source: "Neither meaning determines a physical light cone."
- Section 4: "Each row has its collision and its least repair" contradicts the next sentences. The list "2, 5, 6, 7 and 10" omits rows 3 and 9.
- "Two directions" has two meanings (sections 1 and 4). "From 18 to 21 December": the sources are of 20 and 21.
- Gap 2: [ST-B111-003] holds "Under the projection incidence and ordered transfer conditions". [ST-B106-006] glues signs that are given; it grants none.
- Section 2 point 1: [ST-B119-004] speaks of another table. Section 6, memory row: 17 is 84 less 67.
- The design rule drops "whenever the finite problem is tractable". The three clauses are a recommendation ("What I would adopt").
- Known mathematics gives all six steps, not five. Gaps 6, 13, 14 and 16 are not "supplied" items.

## What holds

Both statements of 18 December and the tiers. The design rule as a proposal. The six layers. The bullets against lines 1012 to 1027. "No text shows that the stripped start gives back binary x sign" (`whole-29078/recovery.md`, line 10). Gaps 1, 4, 5, 6, 8, 10, 11, 12. Section 2, points 2, 3, 7.

## Not checked

[K-003] in its file. The list of 3.14. Tables two and three of section 6. Lean files. The Drive zips.
