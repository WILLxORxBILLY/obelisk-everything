# tracker #223: SYNTAX.md edits under TC-045 (W-105). Each pair is (old, new).
EDITS = [
# X1: title and status
("""# Obelisk — syntax (draft 1, PROPOSED)
""",
"""# Obelisk — syntax (draft 1)

**Status (2026-11-14, [TC-045](../changes/TC-045-carriers-restate-the-approved-text.md)):** Will approved the formal encoding in five items (S52, 2026-10-11), not ratified; the blanket PROPOSED label this page carried does not reverse that approval ([STATUS.md](STATUS.md)). This page types that encoding and adds no theory. Since W-090, W-093 and W-105: a cell is one fixed spot, the same point at every moment at which it is present; expression is what sits at a cell; there is no content. Rules that say otherwise are marked as history where they stand.
"""),

# X2: sorts
("""- `Content`, `Agent`, `Expression`, `State`, `Record`; since 2026-10-22 also `Cell` and `Label` (TC-020: the cell is the unit; `Content` and `Expression` are superseded as units and kept as history; the agent's referent is open, D4) [D4 answered 2026-10-29, TC-026, W-054: an agent is not a cell; it moves cells toward a target pattern]""",
"""- `Agent`, `Expression`, `State`, `Record`, `Cell`, `Label`: the cell is the unit of space, one fixed spot (W-093); an expression is what sits at a cell (W-093); an agent is not a cell and drives what is expressed across cells toward a target pattern (W-054, W-105). *History:* `Content` (no content, W-018, W-105); TC-020's reading of `Expression` as a superseded unit and D4's open referent."""),

# X3: T-Pl
("""For cells (TC-020): `Γ ⊢ c : Cell`, `Γ ⊢ s : Moment` ⟹ `Γ ⊢ place c s : {p : Point // p ∈ exterior ∧ height p < 1}`; a point level with A is not an occupant (W-020). |""",
"""For cells: `Γ ⊢ c : Cell` ⟹ `Γ ⊢ place c : {p : Point // p ∈ exterior ∧ height p < 1}`, the same point at every moment at which the cell is present (W-090); a point level with A is not an occupant (W-020); an expression's point is the point of the cell at which it sits (W-093). *History:* TC-020's form `place c s`, with a moment argument, let a cell's point vary between moments; the Lean `Cells` structure still has that form (LEAN.md §8). |"""),

# X4: T-Ray
("""**WITHDRAWN 2026-10-22 (TC-020, W-017, W-024, W-025): no such equation holds for cells; height and direction may differ between moments. Kept as history.** |""",
"""**WITHDRAWN 2026-10-22 (TC-020, W-017, W-024, W-025). History: there is no content (W-105) and no ray; the 2026-10-22 reason, that height and direction may differ between moments, is itself history since W-090.** |"""),

# X5: interior terms note gains W-103
("""they are no longer part of the theory and are kept as history, with their counterpart in `CURRENT-POSITION.md` §2a moved to [`history/CURRENT-POSITION-superseded.md`](../history/CURRENT-POSITION-superseded.md). The Lean names stay as mathematics.""",
"""they are no longer part of the theory and are kept as history, with their counterpart in `CURRENT-POSITION.md` §2a moved to [`history/CURRENT-POSITION-superseded.md`](../history/CURRENT-POSITION-superseded.md). The Lean names stay as mathematics. *Note 2026-11-14 (TC-045, W-103; agent-written):* one condition built on the pairing is back in the approved text among the proved results (the cone, continued without end below A, is its own dual under it exactly at 45°); for that one point W-103 sets aside W-091, and no meaning is given to the pairing. No rule below is restored."""),

# X6: GoalDirected gloss
("""`GoalDirected g` reads: the expressions of agent g's content together form a pattern with a reference configuration as an attractor, which the pattern tends toward and returns to when disturbed (G27). It is primitive; no test is given. (Referent open after TC-020, D4.) (Cell reading, TC-026, W-054: agent g moves cells toward its reference configuration and back when disturbed; still primitive, no test.)""",
"""`GoalDirected g` reads: agent g drives what is expressed across cells toward its reference configuration, an attractor, and back to it when disturbed (W-054, W-105). It is primitive; no test is given. *History:* G27's reading, "the expressions of agent g's content together form a pattern" (no content, W-105), and TC-026's "agent g moves cells" (reworded by TC-044)."""),

# X7: a closing note on what this grammar does not type
("""| `vol R` | Lebesgue volume of R (Mathlib `MeasureTheory.volume`) |""",
"""| `vol R` | Lebesgue volume of R (Mathlib `MeasureTheory.volume`) |

## 5. Not typed here (2026-11-14, TC-045)

The approved text's two fields and boundary (W-105), the surface conjecture (W-095), the cast (W-100), arrivals that add (W-097), the trunk choices (W-098), the top point (W-099, W-105), modal reachability (W-104) and the proved results (W-103) have no sort, term or rule on this page; see [SIGNATURE.md](SIGNATURE.md) §7. T-L3 types the approved $L3$, the change between the records at t′ and t; what $L3$ reads beside that definition is recorded as open in [GAPS.md](GAPS.md), not changed here."""),
]
