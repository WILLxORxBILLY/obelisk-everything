# TC-039 The surface: an open conjecture

```text
id: TC-039
status: applied
from: [TC-037, TC-038]
touches: [CURRENT-POSITION.md (new subsection after "Stigmergy — open conjecture", four lines inserted before "### Internal motion"; no existing line changed); claims-bindings.json (section_approvals: the new subsection bound to W-095); APPROVALS.jsonl (W-095)]
level: core
ruling: W-095 (Will, 2026-11-11, typed in the Claude Code session e13cf057), verbatim below
tracker: #158
```

Agent-written 2026-11-11 by the Claude Code session `e13cf057`. Applied the same day on Will's typed word. Every sentence here is agent wording except his words in quotation marks.

## Will's ruling (verbatim)

Shown the exact lines below and asked whether to add his surface statement to the approved text as an open conjecture, he typed a reply that opens: "yes add it". The rest of that reply directs the session to explore and add the mathematics and physics behind it; it is in the session transcript (line 4173) and is carried by tracker #160.

## The change, exactly

Inserted in `theory/CURRENT-POSITION.md`, in the section "Retained theory statements and open conjectures", directly after the subsection "Stigmergy — open conjecture" and before "Internal motion — unproved implications":

```
### The surface — open conjecture

Will, 2026-11-11: "i think, just broadly speaking, the "rule" would be something like a tie in to the conservation of energy: whatever energy the cone doesn't reflect, it absorbs. and absorbed energy is work that then changes the interior structure" Its formal integration and its test remain open. [W-095]
```

The quoted sentence is his, typed 2026-11-11 (ledger `dec-20261111-d4e1903d-l1133`). The closing sentence copies the one under Stigmergy, with "test" for "proof". No existing line changes; every line from the old line 261 on moves down by four.

## What it is and is not

- It is an open conjecture of the theory. It is not a law of the theory, and the text says its formal integration and its test remain open.
- In this session's reading (agent-written, not his words), it is the cone's own form of the Stigmergy conjecture already in the text ("Work changes a shared object or environment, and that change affects subsequent work.").
- It does not conflict with the approved sentence that the axiom defines the space: the axiom and the space stay as they are, and what changes is structure inside the space. Will, typed 2026-11-11: "the axiom determines what space is being modeled." (ledger `dec-20261111-axiom-determines-the-space`)
- It says nothing about how much is sent back or in what form, gives no measure or unit of the interior's structure, and touches neither activation nor any held item.

## The claims list

Tested on a scratch copy before applying. With the subsection bound to W-095, `claims_register.py check --statements` goes from 62 to 63 differences: the new line is listed as one more line the builder refuses because it carries a ruling tag, the same known limit that applies to his other recent rulings (tracker #132, #48). No other row changes. The register was not rebuilt and no pin was moved.

## Formal development

The mathematics behind the conjecture (the surface balance, the medium, the cast geometry, the loop and the interior's store), with what is proved in Lean and under which assumptions, is tracker #160: `theory/conjectures/` and `records/runs/20261111-formal-edition/`. Earlier record of why the sentence was first held out of section 5: `records/runs/20261111-surface-rule-change/SURFACE-RULE-RECORD.md`.
