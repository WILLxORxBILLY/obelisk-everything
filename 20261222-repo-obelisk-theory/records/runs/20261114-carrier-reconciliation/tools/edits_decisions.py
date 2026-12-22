# tracker #223: theory/decisions.md edits under TC-045. Each pair is (old, new).
EDITS = [
("""| [Author-confirmed approval record](../sources/primary/later-approvals.jsonl), lines 128–129. Distinguish typed author clarification from confirmed assistant wording. |""",
"""| [Approval record](APPROVALS.jsonl) W-082, W-083 (the frozen copy `sources/primary/later-approvals.jsonl` holds them at lines 128–129). Distinguish typed author clarification from confirmed assistant wording. |"""),

("""| [Approval record](../sources/primary/later-approvals.jsonl), including line 123 for W-077. No instrument or equation thereby adopted. |""",
"""| [Approval record](APPROVALS.jsonl) W-055, W-077 (the frozen copy `sources/primary/later-approvals.jsonl` holds W-077 at line 123). No instrument or equation thereby adopted. |"""),

("""| W-088, 2026-11-10 | The cylinder is an invariant of the model.""",
"""| W-088, 2026-11-10 | *History (replaced by W-092).* The cylinder is an invariant of the model."""),

("""| W-099, 2026-11-13 | The top point:""",
"""| W-099, 2026-11-13 | *History since W-105 (TC-044) for its wording: the approved text no longer carries the pasted sentence; the boundary extends to A without an imposed cutoff, whether anything vanishes at A is to be derived, and L1 is not used there.* The top point:"""),

("""*Row W-105 added 2026-11-14 (agent-written; an alpha-trion subagent of the head session `b7231f99`, tracker #219), in the same form.""",
"""*Note 2026-11-14 (agent-written; an alpha-trion subagent of the head session `b7231f99`, tracker #223, [TC-045](changes/TC-045-carriers-restate-the-approved-text.md)):* the evidence of the W-082/W-083 and W-055/W-077 rows now points at the live [approval record](APPROVALS.jsonl); the frozen copies under `sources/primary/` stop at W-084 and are kept as sources. The W-088 and W-099 rows are marked as history where a later ruling ended them.

*Row W-105 added 2026-11-14 (agent-written; an alpha-trion subagent of the head session `b7231f99`, tracker #219), in the same form."""),
]
