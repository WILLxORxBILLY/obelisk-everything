# Tracker issues quoted for the brief (tracker #14)

Copied 2026-10-22 from https://claude.ai/artifact/KFp4UZV8JZ3UPdazM7515U so the agent has stable inputs.

## #8 Decision: the drawing rule for L3 (shadow vs sector vs Minkowski vs fin) — owner will, p1, open

Will's decision. After TC-020 the drawing rule is still unselected (D6). The fan/conic rule is excluded because its gap is constant along rays from A (R6, W-021); the convex hull is dropped as an L3 candidate because it counts the bridge between two cells (D16, W-028). Remaining field: shadow (union of per-cell hulls; the viewer's current rule; recommended by the independent Letta envelope report), sector (direction from A plus distance from A cubed; FINDINGS §11; the only candidate with a two-routes law under free azimuth and a replacement for T28), Minkowski sweep, fin family. S54 forbids promoting the shadow rule on a candidate's merits.

## #9 Decisions: the questions TC-020 leaves open (D2, D4, D5, D8, D11–D15) — owner will, p1, open

D2 must the drawn state space contain every cell? ("Idk yet"; reopens A6, Will's by Q14, REVIEW item 4 and W-010; Lean's StateSpace never encoded it.)
D4 what is an agent now that content and expression are not units? ("Unsure"; W-008 is the live definition with no referent; Agents in Core.lean left as is.)
D5 is L2 supplied (S44, G14, Q10b, S48) or may it be computed from cells by a declared aggregation? ("Unsure"; the aggregation characterization in evidence/aggregation-characterization.md applies only if computed.)
D11 carry coverage beside L2, or Unsigned only? ("i'm not sure on 2")
D12 activation as directedness toward A (meg.py) or intensity (viewer a_i gate)? (not asked)
D13 is a cell with activation 0 present in the configuration? ("i don't know these things.")
D14 do cells have a size or capacity of their own? (same)
D15 agent form: what works on cells, a cluster of cells, a graded predicate with faction as the noun, or retired? (same)
Also open: D8 two cells at one point ("unclear"); R2 reading (c), departure along the ray from A.

## #10 Straight-line test separating shadow from sector (external result, verified) — owner lead, reviewer starscream, p1, open

Simplest plain-language property one of shadow/sector satisfies and the other violates: "moving a cell straight toward a point of the cone cannot increase the gap." Shadow satisfies it (per-cell hulls nest); sector violates it, because distance from A enters as a cube. Example p=(1/4,0,7/8) -> q=(5/8,0,7/16)=(p+B)/2: shadow gap 0.02854 -> 0.00624 (shrinks), sector gap 0.001185 -> 0.002220 (grows). Minkowski also satisfies the property (per-cell sweeps nest), so it separates sector from the convex-type rules rather than singling out shadow.
