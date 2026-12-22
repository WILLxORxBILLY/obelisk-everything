# Decisions: Obelisk applied to enterprise forward-deployed engineering of AI

Will's answers, verbatim, one decision at a time. Only Will's words change a status. Everything not answered here is PROPOSED.

| ID | Decision | Asked | Will's words (verbatim) | Status |
|---|---|---|---|---|
| E1 | Scope: a real enterprise, or a reusable template first | 2026-10-12 | Not answered directly; see E2a: the unit is the project | PROPOSED (re-put after E2a) |
| E2a | At what level A is set | 2026-10-12 (raised by Will with E1) | "each project gets its own A. sure, every company should have one at the enterprise level. but a lot of this ai diffusion push will be at the project level. the A should be accommodative of that." | Answered; **reading put back to Will** (Q-E2a), not yet confirmed |
| E2 | A's wording, per project (Will states it) | not yet | | — |
| E3 | L1 | not yet | | PROPOSED |
| E4 | Layers (3–6) | not yet | | PROPOSED |
| E5 | Base axes in context | not yet | | PROPOSED |
| E6 | Reference grid: ideals and measurables per layer and direction | not yet | | PROPOSED |
| E7 | Records and windows | not yet | | PROPOSED |
| E8 | L2 | not yet | | PROPOSED |
| E9 | Gap measures (ι first, with a resolution near A; outer gap second) | not yet | | PROPOSED |
| E10 | How forward-deployed engineering uses the frame | not yet | | PROPOSED |
| H | Hypotheses (Will states them; frozen before any data) | not yet | | — |

## E1 as put to Will (2026-10-12)

**Question:** do we design this for one real enterprise now, or build a reusable template first and then run it on one enterprise?

**Options:**
1. **Recommended: template first, then a pilot enterprise.** The template fixes what is the same in every enterprise: the layers, what the two base axes mean, the list of measurables, what a record is, and the window rule. Each enterprise then fills in its own slots: its A, its L1 rule, the ideal values in the grid, the units, and the resolution near A. A pilot enterprise is named before anything is frozen for data.
2. **One real enterprise now.** Will names it and says what data we can get, e.g. workflow event logs, ticket or case systems, AI-tool usage logs, org charts and policy documents.
3. **A public enterprise from published sources only.** Workflow-level data is almost never public, so this reaches only the upper layers (strategy, stated principles) and not the workflows themselves.

**Why option 1:**
- The measurables we are most sure of are the same in every enterprise. Every workflow has a start and an end, steps, handoffs, durations and rework, and each step is done by a person, by AI software, or by both. Building these first is Will's order of work.
- Forward-deployed engineering is repeated across many enterprises, so a reusable frame is what the engineers carry.
- The template alone validates nothing. Only an application's results can ("the applications are what will validate it or not", Will, 2026-10-12). So the pilot is required, not optional.
- **Risk:** the grid's ideals depend on A, and A is per enterprise. **Mitigation:** the ideal values stay as slots until the pilot's A is stated.

**Formal version:**
- Template `T = (layer bounds 0 = b₀ < … < b_k = 1, axis meanings, measurables M, record schema, window rule, gap rules)`, declared once.
- Instance `I = T + (A, L1 rule, ideal(ℓ, d) values, units, ι resolution near A)`, frozen by hash before any data is read.
- Each instance is its own invocation on its own A's space (G06). A template on its own is no invocation and yields no reading.
- Two enterprises with different A are not compared number for number: cross-axiom comparison is deferred (G10). What can be compared is structure: verdicts, signs and laws of change.

**What follows, decided later (E2):** whether every enterprise takes its own A, or one A is shared by all, e.g. the ideal the forward-deployed engineering program itself serves. A shared A would put every enterprise on the same cone.

## Answers

### E2a: the level of A (Will, 2026-10-12, in reply to E1)

**Will's words (verbatim):** "each project gets its own A. sure, every company should have one at the enterprise level. but a lot of this ai diffusion push will be at the project level. the A should be accommodative of that."

**Reading put back as Q-E2a (PROPOSED, awaiting Will's yes):**
- The unit of application is the **project**. Each AI project is its own invocation, with its own A: the ideal that project serves (G06; S10, S23).
- The enterprise's A is a **separate** invocation on a separate space. The theory supplies no transfer of coordinates between spaces (S10 limits; G10: cross-axiom comparison deferred).
- **"Accommodative," read as nesting:** a project's A, as stated, is placed as an **expression** in the enterprise's space, as the 1977 statute was placed against the Fed's ideal (Fed D1). Its departure there reads how true the project's ideal is to the enterprise's. A project whose ideal cannot be placed in the enterprise's space at all is not applicable to it (S51 line 5).
- This is a placement, not a transfer: nothing measured inside a project's space is carried into the enterprise's space.
- **Effect on E1:** the template becomes the frame for any project; the pilot is one project.
- **Alternative reading:** "accommodative" means only that the frame must allow A at the project level, with no link to the enterprise's A.

**Formal version of the reading:**
- `inv_P = (A_P, moments)` for each project P; `inv_E = (A_E, moments)` for the enterprise; `space A_P ≠ space A_E` unless `A_P = A_E` (A1).
- The stated A_P is content in `space A_E`: an expression `e_P` with height near 1 and `departure(e_P) ≥ 0` (A13: not at the apex, which is reserved for A_E).
- `departure(e_P) = 0`: the project's ideal is fully compatible with the enterprise's (S51). No entailment is implied (S31).

## Will's remarks (verbatim; not rulings)

- **2026-10-12, on the base axes (bears on E5):** "as for the bottom two axes, i'm thinking along the lines of cost-benefit and single workflow-entire project. something along those lines. a measure of ROI, and then scale."
  - **Assessment given (PROPOSED):**
    - Both follow from the order's own words: "leveraged" (return on what is put in) and "across the enterprise" (scale).
    - **single workflow ↔ entire project → local ↔ global.** A clean fit: local/global is scope ("some vs all birds would be the same on the global-local axis", Will, Oct 1, S16). The global end is the project, matching E2a.
    - **cost ↔ benefit → input ↔ output.** A fit under Will's definition of input/output: "whether it is something the system starts from or ends upon when it does work" (Oct 1, S17). Cost is what the work starts from (time, money, compute, attention spent); benefit is what it ends on (value delivered). An application may translate the primitive pair, as the essay application did with means/ends (S17).
    - **Caution on "a measure of ROI":** an axis gives *direction*, i.e. what a piece of content is about (cost, benefit, or a blend). How good it is, i.e. how true to A, is *departure*, the distance out from the surface. ROI itself is a ratio of benefit to cost, so it belongs in the reference grid as a **measurable**, not as the axis. If ROI were the axis, "better" would be built into the direction, which the frame reserves for departure.
    - Pole placement (S49): global = entire project 0°, output = benefit 90°, local = single workflow 180°, input = cost 270°. At A's own level, poles half a turn apart oppose (RULES §E5): cost opposes benefit, and one workflow opposes the whole project.
  - **Status:** PROPOSED. To be put as E5 in its turn.
