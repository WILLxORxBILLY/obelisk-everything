# Blinding check (tracker #92)

Reader protocol v3.7 §7.3 on the blinded chosen paragraphs, by side (defenders: Publius; opponents: Brutus, Cato, the Federal Farmer). No words enter the classifier; rates per 1,000 words. Script: blinding_check.py.

Paragraphs: 461 defender, 211 opponent; words 78729 / 35798.

| type | defender n | opponent n | defender /1k | opponent /1k | ratio | check |
|---|---|---|---|---|---|---|
| `capitalised` | 2226 | 755 | 28.27 | 21.09 | 1.34 | ok |
| `char:!` | 8 | 3 | 0.10 | 0.08 | 1.21 | ok |
| `char:"` | 78 | 50 | 0.99 | 1.40 | 0.71 | ok |
| `char:'` | 8 | 11 | 0.10 | 0.31 | 0.33 | ok |
| `char:(` | 21 | 7 | 0.27 | 0.20 | 1.36 | ok |
| `char:)` | 21 | 7 | 0.27 | 0.20 | 1.36 | ok |
| `char:,` | 5389 | 3441 | 68.45 | 96.12 | 0.71 | ok |
| `char:-` | 104 | 65 | 1.32 | 1.82 | 0.73 | ok |
| `char:.` | 2136 | 850 | 27.13 | 23.74 | 1.14 | ok |
| `char:;` | 614 | 453 | 7.80 | 12.65 | 0.62 | ok |
| `char:?` | 216 | 54 | 2.74 | 1.51 | 1.82 | ok |
| `char:[` | 35 | 23 | 0.44 | 0.64 | 0.69 | ok |
| `char:]` | 35 | 23 | 0.44 | 0.64 | 0.69 | ok |

Format-only Gaussian naive Bayes, 5-fold by document (70 documents, 13 features): side AUC = 0.652 (pass needs <= 0.60): FAIL.

**Blinding check: FAIL.** Failures: 

On failure only the normalisation (reader protocol §7.2 steps 2-5) may be changed and the check rerun; no paragraph may be dropped to pass (#91 PROTOCOL.md §4.1). Limit: the check is by side; it does not test whether a text gives away its date.

tracker #92
