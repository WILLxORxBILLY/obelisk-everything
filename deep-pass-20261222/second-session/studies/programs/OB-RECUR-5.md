## 3-studies/obl-language/exchange-concordance-285a9

- **What the programs are:** 24 generated files `Color_<hash>.obl`, one template, `model Color`. Flat finite tables: `read` rows and `covers`/`derive` lines.
- **What is declared:** cases 10 (3 files), 13 (1), 20 (2), 26 (5), 32, 38, 45, 48, 49 (1 each), 56 (2), 112, 305, 321, 347, 373, 659 (1 each). Readings: `lip` (5 to 633 distinct values), `arrive` (within 0..3), `answer` (0..3), `encoded` (a merging of `arrive` values), bits `out0,out1`, `p*` (3 to 10), `v*` (1 or 2), codes `code0..code7`. Values are unnamed.
- **What is built:** nothing with `other`, `change`, `turn`, `braid` or `compose`. No paid step is written.
- **What is judged:** 12 per file, 288 in all. Proved `covers([lip,encoded],answer)`, refuted `covers([lip],answer)` [001]. Two proved `derive` lines [002]. Eight `covers([lip,codeK],answer)`, each proved or refuted [003].
- **What varies** [004-027]: the colouring has 2 colours (8 files), 3 (10) or 4 (6). In each 2-colour file some one-bit code is proved. In the other 16 all eight are refuted.
- **In Lean:** no Lean file in this list.
- **What result of the study this carries:** no report states it. The folder has no Report, Read or README; its `Dictionary.md` explains words. The nearest prose found is `reciprocity-01a290db/Concordance.md`: "One half can be identical while its next state differs with the other participant." That is about another model.
- **What the programs show that no report says** (my own count over the table text, not a run): `code0..code7` are all the one-bit labellings of four values with value 0 fixed, so the one-bit test is exhaustive. In every file `encoded` uses the fewest colours that work beside `lip`. Neither `encoded` nor `arrive` alone determines `answer`. All 240 `covers` lines agree with the tables. So the retained reading and the arriving message are jointly needed, at 1 or 2 message bits by file.
- **Contradictions:** none found.
- **Not read:** none of the 24. In the five largest, rows were viewed with spaces removed and the `case` list as a count (checked to be s0..sN-1).
