# Blinding check: other single fixes, diagnostic only (tracker #92)

Not applied and not adoptable here: #91 PROTOCOL.md v1.7 §4.1 allows one normalisation fix, and F1 was it. Same 689 eligible paragraphs (condition 3 under the frozen steps; no variant changes a word count), same check. Script: blinding_variants.py.

| variant | classifier AUC | table failures | check |
|---|---|---|---|
| none (the frozen steps) | 0.732 | char:: (FAIL ratio), char:— (FAIL ratio) | FAIL |
| F1 as applied: dash -> comma, colon -> semicolon | 0.649 | none | FAIL |
| dash -> space, colon kept | 0.666 | char:: (FAIL ratio) | FAIL |
| dash -> space, colon -> semicolon | 0.641 | none | FAIL |
| dash -> space, colon -> comma | 0.643 | none | FAIL |
| dash -> semicolon, colon -> semicolon | 0.654 | char:; (FAIL ratio) | FAIL |
| dash, colon and semicolon -> comma | 0.656 | none | FAIL |

Reading: every variant fails the classifier line (AUC > 0.60). The remaining side signal is carried by the comma rate and the capitalised-word rate (after sentence case, a sentence-start count, i.e. sentence length); see the diagnostic line of blinding_check-2-fix-F1.md. Neither is typography: removing it would mean rewriting punctuation inside sentences or splitting sentences, which is a change to the instrument for the head and Will, not a builder fix.

tracker #92
