# TC-037 No cylinder

```text
id: TC-037
status: applied
from: [TC-033]
touches: [CURRENT-POSITION.md line 69 (W-088 replaced by W-092); history/CURRENT-POSITION-superseded.md (appended block)]
level: core
ruling: W-092 (Will, 2026-11-11, typed in the Claude Code session 62d1a55c), verbatim below
tracker: #135
```

Agent-written 2026-11-11 by the Claude Code session `62d1a55c` (lead). Applied in the same step as the ruling, because the change is his ruling replacing his own earlier ruling on the same line and adds no words of the agent's to the theory text.

## Context

On 2026-11-10 Will ruled the cylinder an invariant (W-088, TC-033). Later that day he said, as a statement: "there is no cylinder. there is only the law that the points in expressionspace are cones which must cast a 90 degree angle straight down and straight across to reach two points on the cone" (ledger `dec-20261110-no-cylinder-only-right-angle-law`). The Lean module `RightAngleLaw` (outside the build root) proves that, for a point on or outside the cone, both arms reach the cone exactly when the point lies in the cylinder of radius 1 between heights 0 and 1. Asked whether his statement replaces W-088, he ruled:

> No cylinder. No need for it

## What changes

- Line 69: W-088's sentence leaves the text, archived word for word; his words of 2026-11-11 stand there with `[W-092]`.
- Not changed by this record: his statement of the right-angle law stays a statement (it is not in the approved text); whether a cast may land on "nothing" stays unruled (`dec-20261110-cast-landing-on-nothing-not-ruled`).

## Downstream (not done in this step)

Carriers that name the cylinder as a candidate or invariant (RULES T10, LEAN.md, CLAIM-MAP e7c, CONNECTED-RESEARCH:308, THEORY.md, TC-033's own record), and the Lean modules that impose the cylinder as a requirement on cells and call it his ruling (`CylinderModel`, `Expressionspace.WallCells`, `FixedCells`, `DepartureMeasures`, `InsideInfluence`). Results that used the cylinder as a hypothesis stay true as mathematics.
