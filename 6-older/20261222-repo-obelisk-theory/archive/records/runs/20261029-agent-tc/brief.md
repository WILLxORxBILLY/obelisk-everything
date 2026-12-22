# Brief: change record for Will's agent ruling (tracker #101)

**Owner:** alpha-trion. **Reviewer:** starscream. **Branch:** claude/obelisk-head-2-a53011 (the head commits). **Run folder:** this one.

**Question.** Will answered core question 3 on 2026-10-29 (W-054, `theory/APPROVALS.jsonl`, verbatim "3"): an agent is whatever moves cells toward a target pattern (its reference configuration) and back to it when disturbed, and is not itself a cell, not one cell and not a cluster of cells. His W-008 definition keeps its form with cells in place of content and expression as the things worked on. D4 and D15 of TC-020 are answered. W-050 (same day) says the theory is silent on how cells move; W-053 leaves containment open; W-055 keeps L2 supplied.

**Deliverable.** A change record `theory/changes/TC-026-<slug>.md` on the TEMPLATE, drafted and NOT applied: for each carrier line that speaks of agents (CURRENT-POSITION §agent lines incl. the referent note and the "Agents may contain smaller agents" pending sentence; THEORY.md; RULES.md; CLAIMS.jsonl statements that mention agents, listed by id with the proposed new wording beside the old; `theory/proofs/lean/Obelisk/Core.lean` `Agents` and anything that depends on it; CLAIM-MAP.md entries), the exact old text, the exact proposed text, and the reason traced to W-054's words. State what W-054 does not decide (motion law, persistence across moments, whether an agent's target can change, how many agents a system has, whether an agent is observable). Flag every place where applying the ruling would change a proved statement or a test. Nothing in the carriers is edited by you; the register builder is not run; no CLAIMS.jsonl row is added or changed by hand.

**Inputs.** `theory/APPROVALS.jsonl` rows W-008, W-018, W-029, W-040, W-050, W-053, W-054, W-055; `theory/changes/TC-020-*.md`, `TC-025-*.md`, `TEMPLATE.md`; `theory/CURRENT-POSITION.md`, `theory/THEORY.md`, `theory/formalization/RULES.md`, `theory/CLAIMS.jsonl` (read only), `theory/proofs/CLAIM-MAP.md`, `theory/proofs/lean/Obelisk/Core.lean`.

**Boundaries.** Plain words first; Will's own words quoted where a ruling is cited; no new definitions supplied by applications; do not propose a motion law. If a consequence needs Will, write it as a plain-words question in a final section "Questions for Will", without labels he did not make up.

**Done when.** TC-026 drafted with every affected line listed, reviewed by starscream, committed by the head; applied to the carriers only in a later step on the head's word.

Cite `tracker #101` in what you write. End your report with one STATUS line.
