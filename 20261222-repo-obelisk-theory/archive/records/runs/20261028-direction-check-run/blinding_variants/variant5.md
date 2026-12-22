# Blinding check: dash -> semicolon, colon -> semicolon (tracker #92)

Reader protocol v3.7 §7.3 on the blinded ELIGIBLE paragraphs (condition 3 passed, before any draw; #91 PROTOCOL.md v1.7 §4.1), by side (defenders: Publius; opponents: Brutus, Cato, the Federal Farmer). No words enter the classifier; rates per 1,000 words. Script: blinding_check.py, called by step0.py.

Paragraphs: 476 defender, 213 opponent; words 80907 / 36134.

| type | defender n | opponent n | defender /1k | opponent /1k | ratio | check |
|---|---|---|---|---|---|---|
| `capitalised` | 2291 | 762 | 28.32 | 21.09 | 1.34 | ok |
| `char:!` | 8 | 3 | 0.10 | 0.08 | 1.19 | ok |
| `char:"` | 78 | 50 | 0.96 | 1.38 | 0.70 | ok |
| `char:'` | 8 | 11 | 0.10 | 0.30 | 0.32 | ok |
| `char:(` | 21 | 7 | 0.26 | 0.19 | 1.34 | ok |
| `char:)` | 22 | 7 | 0.27 | 0.19 | 1.40 | ok |
| `char:,` | 5521 | 3368 | 68.24 | 93.21 | 0.73 | ok |
| `char:-` | 107 | 65 | 1.32 | 1.80 | 0.74 | ok |
| `char:.` | 2205 | 858 | 27.25 | 23.74 | 1.15 | ok |
| `char:;` | 661 | 597 | 8.17 | 16.52 | 0.49 | FAIL ratio |
| `char:?` | 218 | 54 | 2.69 | 1.49 | 1.80 | ok |
| `char:[` | 35 | 23 | 0.43 | 0.64 | 0.68 | ok |
| `char:]` | 35 | 23 | 0.43 | 0.64 | 0.68 | ok |

Format-only Gaussian naive Bayes, 5-fold by document (70 documents, 13 features): side AUC = 0.654 (pass needs <= 0.60): FAIL.

Diagnostic, not a criterion: the features whose own side AUC is farthest from 0.5 (above 0.5 = higher rate on the opponents' side): `char:,` 0.760; `capitalised` 0.292; `char:;` 0.682; `char:.` 0.405; `char:?` 0.471; `char:]` 0.520; `char:[` 0.520; `char:"` 0.514.

**Blinding check (dash -> semicolon, colon -> semicolon): FAIL.** Failures: char:; (FAIL ratio); classifier AUC 0.654 > 0.60

On failure only the normalisation (reader protocol §7.2 steps 2-5) may be fixed, once, committed before any draw; then blinding, condition 3 and the check are rerun once; a second failure stops before any draw (#91 PROTOCOL.md v1.7 §4.1). No paragraph may be dropped to pass. Limit: the check is by side; it does not test whether a text gives away its date.

tracker #92
