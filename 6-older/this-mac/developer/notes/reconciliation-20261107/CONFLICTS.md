# Conflicts and overlaps between the cone model and Obelisk

Agent-written, 2026-11-07. Preliminary, from `CROSSWALK.md` version 2; the private repository `Obelisk_real` was not reachable. Each item gives both sides in their own words, what each side has behind it, and the options. No recommendation is made unless Billy asks for one; the protocol's ranking rules (ruling over proof over argument, and so on) are noted where they decide nothing on their own.

Backing labels: **ruling** (Billy's words, dated), **proof**, **record** (an empirical or synthetic run), **agent construction** (an agent's definition or wording, not ruled), **unknown** (in `Obelisk_real`, not seen).

## C1. Which axes span a slice (crosswalk rows 7, 8, 16)

- Cone model: x contingent to necessary, z one to many, Cartesian in each slice; distance from the axis is derived. Behind it: Billy, 2026-11-07, "presuming that x y and z represent a perfectly clean set of ontological dimensions" (a ruling that the axes are clean; the definitions themselves come from earlier research passes and are not quoted as his words in the handoff).
- Obelisk: local/global and input/output carried by one angle (poles at 0°, 90°, 180°, 270°), plus departure from the surface as its own true scale. Behind it: Billy, S13, 2026-10-09, "Quite literally in the formal model we are mapping the coordinates across three axes"; the pole layout and departure are THEORY.md text (owner approval status per section unknown; the preview says "approved sections").
- Shared: material/constitutive is the height on both sides, same direction, same scale.
- Options: (a) keep Obelisk's horizontal; (b) keep the cone model's horizontal; (c) keep both pairs, a five-axis model (height, x, z, angle, departure) or two applications of one geometry; (d) treat one pair as an application reading of the other. Which axes are primitive is Billy's decision.

## C2. Can a point lie inside the cone (rows 11, 13)

- Obelisk: no. "'Expression' is the fundamental unit within the geometric space that is being filled outside of the theoretical cone" (Billy, S13, 2026-10-09). The record of 2026-09-30: "Inside the cone is impossible because the surface is optimal; Will named the alternative 'negative scaffolding' and rejected it." The interior is accounted, not occupied (dual interior, adopted).
- Cone model: facts may lie anywhere; the page reports inside, outside, beyond. Behind it: agent construction (Corollary 2.2 and SPEC §4). Billy's rulings of 2026-11-07 say what the surface is ("the imaginary representation of what follows from the axiom") and what the width counts ("the number of representations of the axiom itself"); none says where actual facts may lie.
- Ranking rule: a ruling stands over an agent construction. On that rule Obelisk's position stands unless Billy rules otherwise.
- Options: (a) facts only on or outside the cone; the cone and its interior are ideal, which S4 already says of the surface; the count law then counts ideal representations, not occupied positions; (b) allow facts inside and retire "negative scaffolding"; (c) keep both as two readings.

## C3. The metric of a slice (rows 14, 15)

- Cone model: hyperbolic, curvature −1. Billy, 2026-11-07, asked "Which geometry for the firmness-bearer plane?": "Hyperbolic, cone." Also "at the material level it is exponentially covering of more space." Proof: Theorems 4.2 to 4B.4.
- Obelisk: Euclidean, unit 45° cone. Billy, 2026-09-30: "okay what i had in my head is that it is a perfect right cone, where the two acute angles are each 45 degrees." Lean results depend on the Euclidean inner product and the self-duality of the 45° cone.
- Both are rulings of Billy's from different dates. Per the protocol, both are shown and he decides.
- Finding (crosswalk note A): the shape is compatible. A 45° straight cone in H² × R is the cone model's cone with κ = 1. Only the metric differs. A hyperbolic choice would leave Obelisk's three Lean statements, the dual interior and the drawing-rule volumes needing redefinition and new proofs. A Euclidean choice would leave the count law at quadratic growth (Theorem 4.3), which contradicts "exponentially covering".
- Options: (a) hyperbolic with κ = 1 (both rulings' shapes kept; Obelisk's interior and drawing constructions re-proved); (b) Euclidean (Obelisk's proofs kept; the cone model's count law becomes polynomial); (c) the slice metric declared per application.

## C4. What the unit is (rows 9, 10)

- Cone model: a fact, a bearer having a property; a content line keeps identity over time. Agent construction from the earlier passes; Billy's 2026-11-07 ruling uses "facts" only in the question "well you sais the space is just facts. so which is it?"
- Obelisk: an expression, "how content manifests relative to A at a moment"; content fixes a ray that stays the same across moments; later called a cell. Billy, S13: "Expression is a good word because it travels well across formal do[mains]" (cut in the source). Ray rule from THEORY.md.
- Overlap: content line and content ray are the same idea; fact and expression are near. The ray rule (height and direction fixed, only departure moves) has no counterpart in the cone model, where a content line may move on every axis (the BLM trajectories do).
- Options: (a) adopt expression and the ray rule; (b) adopt fact and free motion; (c) both, with the ray rule as a hypothesis the cone model's data can test.

## C5. Society vocabulary in the general theory (rows 1, 28)

- Obelisk: "Theory language must extend to any system. Obelisk is not to have language implying human contexts that doesn't extend to any context in the universe" (Billy, S28, 2026-10-11); "obelisk applied to canonicle type stuff takes on a human social system property" (S13).
- Cone model: "a perfect cone that represents the ideal imaginary shape of a localized social system" (Billy, 2026-11-07); Oikos, Polis, Hieron, Scholē; the BLM case study.
- Both are rulings from different dates; shown for Billy to decide.
- Options: (a) general theory in system-neutral words, social readings as an application; (b) the cone model's social vocabulary in the theory itself.

## C6. Agents and the reference (row 23)

- Obelisk: "An agent is a cluster of content whose expressions form a pattern with a reference state as an attractor" (THEORY.md).
- Cone model: an agent is a fact carrying an amplitude (Definition 6C.1, agent construction); the playground proves a goal-directed system's reference fact has y = 1 (proof, from agent definitions).
- Not a conflict in substance yet: both centre goal-directedness on a reference. Options: (a) adopt Obelisk's agent definition and connect it to Theorem 6B.1; (b) keep both definitions and their different jobs.

## C7. How proofs are kept (row 26)

- Obelisk: Lean 4, 26 modules built 2026-10-29, AI-agent review per record.
- Cone model: hand proofs checked numerically; Python and browser tests.
- Options: (a) carry the cone model's theorems into Lean; (b) keep hand proofs plus tests; (c) Lean for the shared core only. Depends on C3.

## C8. Readings over time and the drawing rule (rows 18, 19, 22)

- Present only in Obelisk: drawing rules and the gap, the State Law (L1, L2, L3, V), ruled by Billy in S27 and S28. Present only in the cone model: the wave facet over octant cells, Billy's "Wave amplitude", and a null result against stay-put.
- Not conflicting. Each would need restating in the other's space once C1 to C3 are decided: the gap's volumes depend on the metric (C3), and the octants depend on the horizontal axes (C1).

## C9. Obelisk's own editions

- [O-oct] says expression, HULL and SHADOW, ι. [O-pre] says cell, tent, sector, sweep, fin, iotaE. Which is current, and whether the State Law still stands in the cell era, is in `Obelisk_real` only.
