# Drift-check hits per page, before and after (tracker #233)

Agent-written. The drift check is tracker #229's `check_baseline.py` at commit `b7e0db29` of its worktree, run with
`--pictures` (its `theory/superseded-pictures.json`, which now includes the tent and drawing rules, W-085 to W-087, and
"nothing inside the cone", W-089) and `--only` on the eight pages. "Hits" counts findings (one per picture pattern per
paragraph); "lines" counts distinct lines.

| Page | Before, at `5ad45be9` (hits / lines) | First script version, before (hits / lines) | After (hits / lines) | Words moved to history |
|---|---|---|---|---|
| GAPS.md | 40 / 24 | 40 / 24 | 0 / 0 | 8,658 |
| ONTOLOGY.json | 33 / 23 | 35 / 25 | 0 / 0 | 322 (replaced values; marked fields keep their words in place) |
| ONTOLOGY.md | 8 / 7 | 8 / 7 | 0 / 0 | 1,140 |
| TRACE.md | 15 / 12 | 16 / 12 | 0 / 0 | 1,341 |
| SIGNATURE.md | 11 / 6 | 11 / 6 | 0 / 0 | 1,669 |
| SYNTAX.md | 7 / 3 | 7 / 3 | 0 / 0 | 513 |
| REVIEW.md | 0 / 0 | 2 / 1 | 0 / 0 | 201 |
| STATUS.md | 2 / 1 | 2 / 1 | 0 / 0 | 639 |

The "first script version" column is the check as first handed over (copied pictures file, no `--only`); its REVIEW.md
line 25 and ONTOLOGY.json `locatedIn` hits are cleared too (TC-047). The head's figures for `main` (GAPS 40,
ONTOLOGY.json 33, TRACE 15, SIGNATURE 11, ONTOLOGY.md 8, SYNTAX 7, REVIEW 2, STATUS 2) agree with the before column
except REVIEW.md, which this run of the newer check on the base tree does not report; the line it reported in the
first version is cleared either way. Logs: `evidence/drift-before-5ad45be9.txt`,
`evidence/drift-before-5ad45be9-first-script.txt`, `evidence/drift-after.txt`. No false alarm is claimed.

Operations (from `evidence/apply-log.txt`; GAPS.md and STATUS.md were rewritten by hand and their old text moved):

| Page | Removed to history | Restated (old words moved) | Restated in place | Marked |
|---|---|---|---|---|
| GAPS.md | the whole old body (one block) | the table, one row per gap | 0 | 0 |
| ONTOLOGY.json | 1 (the cylinder candidates) | 8 fields | 0 | 18 fields |
| ONTOLOGY.md | 5 passages and 6 diagram blocks or lines | 1 | 1 | 0 |
| TRACE.md | 4 | 7 rows | 2 | 0 |
| SIGNATURE.md | 12 | 2 rows | 5 | 0 (Σ-S8, Σ-P10 stay marked as they were) |
| SYNTAX.md | 6 | 0 | 1 | 0 |
| REVIEW.md | 0 | 2 sections | 1 | 0 |
| STATUS.md | the whole old page | the page | 0 | 0 |

State Law formulas (tracker #220's extended guard, `ddb2d60e`; the guard on this branch in brackets): before 42
compared, 1 differing [27, 0]; after 43 compared, 0 differing [28, 0]. Per page before -> after: SIGNATURE 5 -> 5,
SYNTAX 0 -> 0, ONTOLOGY.md 3 -> 3, ONTOLOGY.json 9 -> 9, GAPS 11 -> 12.
