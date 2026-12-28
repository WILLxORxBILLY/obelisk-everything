# Obelisk research: session brief

Prepared 2026-10-11 by the formalization session, on Will's order. Read this file in full before anything else.

## Will's order (verbatim)

> i want to launch another session in claude that will be to explore both prior scientific work that obelisk touches on as well at potential extensions of the theory and new hypotheses

## Goal

Three separate products. They must never blur into one another:
1. **Prior work:** what existing science already says about the structures Obelisk uses, and exactly how it corresponds.
2. **Extensions:** candidate additions to the theory. Each is stated formally, with what it would add and what it would cost.
3. **New hypotheses:** testable claims the theory suggests, with what would count against them.

Will's standing rule (Oct 3): "Do not present your added laws as my theory." Every extension and hypothesis stays PROPOSED until Will says yes.

## Sources, in order of authority

1. **Will's rulings**
   - `~/exports/obelisk-record-20261007T2248Z/RULINGS.jsonl`, S1–S52. `answer_verbatim` governs.
   - **This session's rulings** in `~/exports/obelisk-formalization-20261011/GAPS.md` and `REVIEW.md` (2026-10-11). They are RULED, not ratified. **Hermes has recorded them as S44–S52** in RULINGS.jsonl (2026-10-12 00:37 UTC), verified word for word. They are not yet incorporated into CURRENT-POSITION.md; Hermes has opened pending text questions PTQ-01 to PTQ-09 for that.
2. **The approved theory text:** `~/exports/obelisk-record-20261007T2248Z/phase2-content-review/CURRENT-POSITION.md`.
3. **The approved formal theory:** `~/exports/obelisk-formalization-20261011/`. Start with README.md, then:
   - RULES.md: axioms, definitions, the State Law, theorems;
   - SIGNATURE.md;
   - ONTOLOGY.json;
   - LEAN.md and the `lean/` project, which builds clean with no `sorry` and no added axioms.
4. **History only:** `APPLICATIONS-AND-SOURCE-HISTORY.md` and the older edition (`canonicle-desk/oversight/research/obelisk/MODEL.md`, `proofs/`). Read them for what was tried and set aside. Nothing there is current theory unless sources 1–3 say so.

**Out of scope:** everything OS: SYSTEM-BOUNDARY, MERIDIAN, agents in the OS sense, Hermes, the mandate.

## What the theory currently is, in one screen

| Element | Statement |
|---|---|
| A | A local axiom. It defines a local space; if A changes, the space changes; the model never selects or sets A. |
| L1 | Whether A is operative, 0 or 1, at each moment. |
| Cone | Right cone, unit height, base radius 1, 45° sides, the same for every A. The apex is A, and no expression sits there. |
| Height | A true scale, from 0 (material end, base) to 1 (A, the constitutive end). |
| Direction around the axis | The local/global and input/output mix: global 0°, output 90°, local 180°, input 270°, true scale. |
| Departure | Distance beyond the cone's surface, along the content's ray. |
| Content | What occupies the space. It fixes the ray (height and direction). |
| Expression | How content manifests relative to A at a moment: a point on its content's ray, on or beyond the surface. |
| Agent | A cluster of content whose expressions together form a pattern with a reference state as an attractor: the pattern tends toward that state and returns to it when disturbed. Agents may nest. |
| State | The expressions present at a moment. |
| Residual space | The state space minus the cone. Residual volume is the gap; it is never negative. |
| L2 | The expression of the state of the content filling the space: a system-level number from 0 to 1. It is received per window and never computed by the theory. |
| L3 | n(gap at start − gap at end), in [−1, 1]. Positive when the gap shrinks. n is unselected; it must give 0 for no change and rise strictly. |
| V | L2 × L3. |
| State Law | Contradictory windows are flagged. Otherwise each window gets one verdict: Absent, Inoperative, Unsigned or a reading. |
| Compatibility | Falls with departure. It is not entailment. |
| Hypothesis H1 (Will) | "the surface is an asymptotic limit". |
| Open | Governing dynamics; normalization formula; how the state space is drawn; stigmergy; internal motion; measurement; the cross-axiom frame; receptor scope (§12); what the 45° angles mean (Will's open remark). |

## Deliverables

All files go in `~/exports/obelisk-research-20261011/`.

1. **PRIOR-WORK.md:** a map from each Obelisk element to existing science. For every entry give:
   - the source, verified, with a URL or DOI;
   - what it actually says, in brief;
   - **the kind of correspondence:** *same structure* (provably equivalent under a stated mapping), *analogy* (similar shape, different object), or *inspiration* (historical influence only);
   - **where it differs**, which is required;
   - whether it is already in the Obelisk record, citing the S-number or M-number.
2. **EXTENSIONS.md:** each candidate extension with:
   - a plain statement;
   - a formal statement in the theory's own terms;
   - what it would add;
   - what it would require, such as new primitives or a selected law;
   - conflicts with any ruling;
   - status PROPOSED.
3. **HYPOTHESES.md:** each new hypothesis with:
   - its statement;
   - which part of the theory it comes from;
   - what observation would count against it, and in which kind of system;
   - status HYPOTHESIS.
4. **QUESTIONS.md:** the decisions only Will can make. Put them to him one at a time, each with a recommendation.

## Seed areas

These are starting points, not conclusions. Check each one; drop it if it doesn't hold up.

- **Attractors and the agent definition:** dynamical systems (Lyapunov stability, basins of attraction), homeostasis and allostasis, teleonomy (goal-directedness without purpose), complex adaptive systems (Holland), autopoiesis.
- **Stigmergy:** Grassé's original work, and the later swarm and collective-construction literature.
- **Geometry of meaning:** Gärdenfors' conceptual spaces (quality dimensions, regions), and measurement theory (Stevens' scale types, representational measurement) for the true-scale rulings.
- **The gap, work and energy:** thermodynamics of computation (Landauer), dissipative structures (Prigogine), the free-energy principle (Friston), and the work required to reduce uncertainty.
- **Reference states and departure:** distance-to-reference measures, information geometry, and order cones.
- **The 45° cone and right apex angle:** any known meaning, for Will's open remark. Report candidates only.
- **The domains §7 names as roots:** theoretical physics, thermodynamics, neural systems, collective consciousness, quantum mechanics, system architecture.

## Rules for this session

- **Will decides.** Only Will's words change a status. Explain in plain English, give the formal version with a plain gloss on each line, recommend, and ask one question at a time.
- **Keep the three products apart.** Prior work is evidence about other theories; it is never Obelisk's theory. §7 applies: an origin in another discipline does not show that its laws apply unchanged. S31 also applies: an analytical law added for a construction does not enter the general theory, and compatibility is not entailment.
- **Theory language must extend to any system** (S28 item 5).
  - Use geometric terms where they are optimal; classical physics terms are fine.
  - Never use people, participants, receptors, beliefs, text or corpus in theory statements.
  - **Never use "feedback"** in theory statements: it borrows the input/output axis words (Will, 2026-10-11). Literature terms may be quoted as the source's own vocabulary and then mapped into the theory's words.
  - The theory's "agent" is not the OS's agents.
- **Web:** public scientific literature only. Never put Obelisk, Canonicle, Hermes or Will's words in a search query. Verify every citation before listing it; mark anything unverified UNVERIFIED.
- **Write nothing elsewhere without Will's order.** Nothing goes to Hermes, a repository, the record, `canonicle-desk`, or the formalization folder; read those, never write to them.
- **Lean** is installed in `~/.elan` (v4.34.0 with Mathlib). Don't modify `~/exports/obelisk-formalization-20261011/lean/`. To test an extension, copy the project into this folder first and say so.
- **Every assumption no ruling supplies is labelled ADDED.**

## Suggested order

1. **Read sources 1–3**, the formalization folder first, so the current theory is clear.
2. **Draft PRIOR-WORK.md**, one Obelisk element at a time, with verified citations.
3. **Draft EXTENSIONS.md and HYPOTHESES.md** from what the prior work shows. Start with the open items: the governing dynamics, stigmergy, internal motion, H1, and the drawing rule for the state space.
4. **Bring Will the first question.**
