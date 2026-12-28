# Blinding check: check 1, the frozen steps 2-5 (tracker #92)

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
| `char:,` | 5529 | 3372 | 68.34 | 93.32 | 0.73 | ok |
| `char:-` | 107 | 65 | 1.32 | 1.80 | 0.74 | ok |
| `char:.` | 2205 | 858 | 27.25 | 23.74 | 1.15 | ok |
| `char::` | 44 | 91 | 0.54 | 2.52 | 0.22 | FAIL ratio |
| `char:;` | 588 | 364 | 7.27 | 10.07 | 0.72 | ok |
| `char:?` | 218 | 54 | 2.69 | 1.49 | 1.80 | ok |
| `char:[` | 35 | 23 | 0.43 | 0.64 | 0.68 | ok |
| `char:]` | 35 | 23 | 0.43 | 0.64 | 0.68 | ok |
| `char:—` | 29 | 142 | 0.36 | 3.93 | 0.09 | FAIL ratio |

Format-only Gaussian naive Bayes, 5-fold by document (70 documents, 15 features): side AUC = 0.732 (pass needs <= 0.60): FAIL.

Diagnostic, not a criterion: the features whose own side AUC is farthest from 0.5 (above 0.5 = higher rate on the opponents' side): `char:,` 0.760; `capitalised` 0.292; `char:—` 0.678; `char::` 0.606; `char:.` 0.405; `char:;` 0.562; `char:?` 0.471; `char:]` 0.520.

**Blinding check (check 1, the frozen steps 2-5): FAIL.** Failures: char:: (FAIL ratio); char:— (FAIL ratio); classifier AUC 0.732 > 0.60

On failure only the normalisation (reader protocol §7.2 steps 2-5) may be fixed, once, committed before any draw; then blinding, condition 3 and the check are rerun once; a second failure stops before any draw (#91 PROTOCOL.md v1.7 §4.1). No paragraph may be dropped to pass. Limit: the check is by side; it does not test whether a text gives away its date.

tracker #92
