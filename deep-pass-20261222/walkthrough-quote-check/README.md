# Quote check of the three walkthroughs

Agent-written, 2026-12-23, about 21:30 UTC. This check only reads. It does not change the walkthroughs.

| Walkthrough | Branch | Commit checked |
|---|---|---|
| `framework-20261223/FRAMEWORK.md` | `claude/obelisk-framework-walkthrough` | 4593d267 (19:38 UTC) |
| `algorithm-20261223/ALGORITHM.md` | `claude/obelisk-algorithm-walkthrough` | e4d73184 (21:12 UTC) |
| `obl-20261223/OBL.md` | `claude/obl-language-walkthrough` | 9176cd59 (21:11 UTC) |

## Method

1. `../tools/doc_quote_check.py` takes each paragraph, list item and table row. It looks up every quoted string of 12 or more characters in the files and ids that the same block cites. If the block cites nothing, it uses what the same section cites. For `OBL.md`, the ids are its own `quotes.jsonl`. Output: `*-local.tsv`.
2. Quotes not matched in step 1 were looked up in the whole collection, in the zip members, and in the Drive files: first by a run of four to eight plain words, then whole. The same was done in the deep pass, the Drive syntheses and the walkthroughs themselves. Output: `second-pass.tsv`.
3. A sample of the rest was checked by hand.

## Results

| | Quotes | Matched in what the block or section cites | Matched elsewhere | Not matched by script |
|---|---:|---:|---:|---:|
| FRAMEWORK | 425 | 216 | 166 | 43 |
| ALGORITHM | 375 | 272 | 66 | 37 |
| OBL | 289 | 273 | 0 | 16 |

**No misquote was found.** The quotes that the script could not match are of three kinds:

- **Short or symbolic strings** with no run of four plain words, such as formulas and single terms (73). Not checked.
- **Paths the script cannot read**: short forms that the document defines (`SPEC/`, `V6/`, `FND/`), and PDFs. Checked again for 16, with the short forms written out: all 16 exact. They are in `SPEC/F3`, `F4`, `F14` to `F17`, `V6/README.md`, `V6/THEORY.md`, `DICTIONARY.md` and `GAMMA-FROM-RETENTION-TO-SELECTION.md` on the Drive.
- **The document's own words in quotation marks**: terms, plain-English glosses, and false pairs of quote marks that the script read as one quote.

**Quotes of agent-written text.** About 40 quotes in FRAMEWORK and ALGORITHM match only the deep pass (`WRITE-UP.md`, reader claims, belief tests) or the other walkthrough, not a primary source. Most are marked as such (for example "(WRITE-UP, `ov-fork-018`)", "(`r3-architecture`)"). Read them as readings, not as source text. They are listed in `second-pass.tsv` (rows with `found_in` under `deep-pass-20261222/` or `SCRATCH/wt/`).
