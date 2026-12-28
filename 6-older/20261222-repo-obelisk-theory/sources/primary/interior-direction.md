Will's order from the research session (2026-10-11): add the cone's interior, with its residual, to the theory. Work in ~/exports/obelisk-formalization-20261011/. Read GAPS.md, RULES.md and REVIEW.md first.

Will's words, verbatim, in order:
1. "3 ontological things: actual reality, observations of reality, and representations of reality, or the cone. observations (expressions) are outside the cone. that means actual reality must be inside the cone. this makes sense because actual reality cannot be observed directly, only approximated or constructed through some sort of interface or "thin client layer""
2. "the language is up for determination."
3. "the interior also has residual space. i'm wondering actually what all possible ways to theoretically map the interior space is.. it could be something like the space of resources, or non-natural or artificial things, idk, what is a proper ontology for this?"
4. "yeah, the interior with its residual vs the cone's total volume is itself something that needs to be accounted for in the theory. how do we add it?"

Status:
- Item 4 is Will's direction that the interior and its residual, measured against the cone's total volume, be accounted for in the theory.
- HOW to add it is not ruled.
- Items 1 and 3 are his explanation. Their wording is open (item 2).

What it touches. Each of these needs Will's word before it changes:
- A5 / G08 / S50: "the state space surrounds the cone" (cone ⊆ state space). This forces any interior residual to zero today.
- §2 (approved text): "No additional modeled interior is required merely because the reference cone has an interior."
- Older M21 (history): "We have no need to model the interior of the cone. It's all theoretical an imaginary."
- REVIEW item 4 (states and the gap) was APPROVED. This reopens it.
- G07/S47 and S13: expressions lie outside the cone; the apex is reserved for A (S49).

A geometric starting point, from the research session. It is PROPOSED, not ruled; see ~/exports/obelisk-research-20261011/PRIOR-WORK.md PW11 and lean-test/Obelisk/Research.lean:
- The gap is already a standard distance between regions: d(S, cone) = vol(S Δ cone) = vol(S \ cone) + vol(cone \ S).
- Today A5 forces the second term to 0.
- Candidate definitions:

      interiorResidual σ := cone \ S(σ)                        the part of the cone the state does not reach
      interiorResidualVolume σ := vol(cone) − vol(cone ∩ S(σ))  in [0, π/3]
      interior fraction := interiorResidualVolume σ / (π/3)     "vs the cone's total volume", in [0, 1]
      total gap := exterior residual + interior residual = vol(S Δ cone)

Questions to settle with Will. Ask one at a time, each in plain English, with the formal version, a plain gloss on every line, and a recommendation:
1. Structure. Which picture is right?
   (a) One state space, no longer required to contain the cone, so that it can leave part of the interior uncovered.
   (b) Two boundaries: the outer state space, as now, plus an inner region inside the cone. The interior residual is the cone minus the inner region.
   Either way, expressions are outside the cone, so say what in a state fixes the interior boundary.
2. Role. Does the interior residual enter L3 (one combined gap), or is it a separate quantity with its own reading? What is its sign when it shrinks?
3. Normalization. Is "vs the cone's total volume" the fraction of the cone uncovered, interiorResidualVolume / (π/3)? Is it a candidate, like the cylinder, or theory?
4. Wording. What replaces the §2 sentence and the "no modelled interior" history? The language of "reality / observation / representation" is open. "Observation" already names records (S25/S26). Keep the theory's words extendable to any system.
5. Interpretation. Resources, artificial things, reality, unexpressed content, the dual "tests" of PW2: keep these as application readings under §8, or does one enter the theory?

Rules:
- Will decides; record his answers verbatim in GAPS.md as new G-items.
- Label anything no ruling supplies as ADDED.
- Never use "feedback" in theory statements.
- Change RULES.md, SIGNATURE.md, ONTOLOGY and Lean only after his approval. Then rebuild, and confirm no sorry and no added axioms.
- Nothing goes to Hermes, the record or any repository without his order.
