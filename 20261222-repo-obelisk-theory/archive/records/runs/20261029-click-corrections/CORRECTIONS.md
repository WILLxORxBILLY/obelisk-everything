# Corrections: seven older rulings and how they reached the session (tracker #104, W-074)

Will's words, 2026-10-29 (W-074): "Yes. Append dated corrections identifying each as a button click, with the actual button label and exact message where verifiable. Preserve the original entries and what they decided. If any detail cannot be verified, record the uncertainty rather than reconstructing it. This authorizes corrections to the records only."

Method: `find_clicks.py` (read-only) went through the two head sessions' transcripts, found the user message that carried each ruling, and the next-step box shown just before it; `clicks.json` holds the raw result (no account e-mail). Seven correction rows are appended to `theory/APPROVALS.jsonl`; the original rows are unchanged.

**What could be verified and what could not.** For every one of the seven, the box shown just before and its buttons' labels and messages are in the transcript, so the label and the drafted message are verified. What the transcript does not record is whether Will clicked or typed: in five cases (W-036, W-045, W-048, W-057, W-058) the text that arrived is exactly the button's short label, in two (W-031, W-046) exactly the button's long message. So each correction says the text matched a button and leaves click-versus-typed as not verified. Two original rows (W-045, W-048) quote in their verbatim field the long drafted message, which did not itself reach the session; their own scope notes already said so, and the corrections now say it in the row history.

| Ruling | Arrived (UTC) | Text that reached the session | Button label | Button's drafted message | Arrived text equals |
|---|---|---|---|---|---|
| W-031 | 2026-10-26T20:31:35Z | Keep the tent as the working default; let a test on real motion decide the drawing. | Keep as default | Keep the tent as the working default; let a test on real motion decide the drawing. | the message |
| W-036 | 2026-10-28T03:31:38Z | Leave it | Leave it | Leave it: no rule either way on whether a single cell reaches the surface. Next item. | the label |
| W-045 | 2026-10-28T20:48:35Z | Second reader | Second reader | Run the same frozen plan once more with the mid-size Claude model on my subscription as a second reader, then show me both. | the label |
| W-046 | 2026-10-28T22:38:12Z | Restore the missing line so the second reader sees exactly the boilerplate the first reader saw, re-review the changed plan, then start the gate again from scratch. | Restore the line | Restore the missing line so the second reader sees exactly the boilerplate the first reader saw, re-review the changed plan, then start the gate again from scratch. | the message |
| W-048 | 2026-10-29T01:58:03Z | Merge | Merge | Yes, fast-forward main with the real-text check, the second-reader attempt and my decisions W-042 to W-047. Consolidation only: nothing approved, activated, spent or selected by the merge. | the label |
| W-057 | 2026-10-29T12:50:17Z | Merge | Merge | Merge the head branch to main. | the label |
| W-058 | 2026-10-29T12:54:50Z | Hold | Hold | Hold. Do not scope the real-text step yet. | the label |
