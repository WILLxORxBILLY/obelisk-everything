# Brief: change record for Will's ruling that L2 stays supplied (tracker #102)

**Owner:** alpha-trion. **Reviewer:** starscream. **Branch:** claude/obelisk-head-2-a53011 (the head commits). **Run folder:** this one.

**Question.** Will answered core question 4 on 2026-10-29 (W-055, `theory/APPROVALS.jsonl`, verbatim "Keep it given from outside"): L2, the system's activation, is received by the theory as one value per window, or missing, and is never computed from cells or agents inside the theory. TC-020's D5 ("Unsure") is closed in the supplied sense; S44 and S48 are confirmed; the aggregation characterization stays evidence only.

**Deliverable.** A change record `theory/changes/TC-027-<slug>.md` on the TEMPLATE, drafted and NOT applied: every carrier line that says D5 is open or that L2 might be computed from cells (CURRENT-POSITION line 120 and any other; THEORY line 148 and any other; RULES; the formalization notes; CLAIMS.jsonl statements and notes by id; CLAIM-MAP; evidence/aggregation-characterization.md's own status line), each with the exact old text, the exact proposed text and the reason traced to W-055's words. State what W-055 does not decide (D11 coverage beside L2, D12 activation as directedness or intensity, D13 the activation-0 cell, D14 cell size; how an application measures activation). Flag the pins that would move. Also add the `TC-027` index row text for `theory/changes/README.md` (the head adds it). Nothing in the carriers is edited; the register builder is not run; no CLAIMS.jsonl or APPROVALS.jsonl row is added or changed by hand.

**Inputs.** `theory/APPROVALS.jsonl` W-055 (and W-054, W-050 for context); `theory/changes/TC-020-*.md`, `TC-026-*.md` (your own draft, for the pattern), `TEMPLATE.md`; the carriers named above; `evidence/aggregation-characterization.md`.

**Boundaries.** Plain words; Will's own words quoted; no new measurement rule supplied. Questions for Will, if any, in a final section without labels he did not make up.

**Done when.** TC-027 drafted with every affected line listed, reviewed by starscream, committed by the head; applied only later on the head's word.

Cite `tracker #102`. End your report with one STATUS line.
