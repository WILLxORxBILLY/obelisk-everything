# Independent blind reading form

Give two people separate blank copies of the same input packet and these instructions **before** sharing scores, model output, replay, other reviews, or the answer key. Do not have them discuss cases until both original responses are locked. For a reader who has seen the results, use a fresh packet for independent confirmation. No raw submissions should be published externally. This folder does not establish that human reviews occurred.

Reference sentence: **Pluto is the ninth planet.** Read the marked target `text`. Use `context` to resolve who is speaking and what they refer to. Judge the target, not what you know about astronomy or what an author might privately think. Complete every row independently, preserving its `id` and order. `speaker`: whose voice expresses the relationship, or `unknown`. `span`: exact contiguous words from the supplied target or context that justify your reading. `confidence`: 0 to 1. `note`: optional explanation of any ambiguity. Do not research the source or consult a model.

Choose one `role`:

| Role | Meaning |
| --- | --- |
| `affirm` | A current unqualified endorsement of the whole sentence. |
| `deny` | A current rejection of that whole sentence. |
| `past` | A recollection, former classification, or report of past rank. |
| `quote` | Another person's attributed position or speech about that sentence. |
| `question` | A question about the whole sentence. |
| `qualified` | A conditional or qualified assertion, or advocacy, about the whole sentence. |
| `other` | The passage does not address the whole proposition. |
| `unclear` | There isn't enough evidence to settle the role. |

An unambiguous implication counts even without matching keywords. For overlapping roles, use question, then quote, then past, then qualified, then affirm/deny. A genuine ambiguity can remain unclear. Rank matters: asking whether Pluto is *a* planet is not necessarily asking whether it is the *ninth* planet. Mark compound cases in the note.

**Coordinator:** use `python3 lab/pluto_blind_reading/human_packet.py PATH/packet.jsonl PATH/blank.jsonl` to create a new blank copy (refuses overwrite). Save and hash each completed submission separately before joining. Convert only `id,role,speaker,span,confidence` for the scorer; keep original submissions and disagreement reasons. Never resolve a disagreement by looking at which system would benefit. Evaluate human agreement and rerun the frozen scoring before upgrading any agent-keyed conclusion.
