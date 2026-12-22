# Frozen blind scoring: how to run and read it

From the repository root, this safe example generates only invented blue-bell cases. No dependencies beyond Python 3.10+ stdlib. The scorer reads explicit paths only; it does not run readers, edit inputs or seal anything.

```sh
lab=lab/pluto_blind_reading
python3 -m unittest discover -s "$lab/scoring" -p 'test_*.py' -v
d=$(mktemp -d)/toy
python3 "$lab/scoring/fixture.py" "$d"
python3 "$lab/run.py" --packet "$d/packet.jsonl" --key1 "$d/key1.jsonl" --key2 "$d/key2.jsonl" \
  --keyword "$d/keyword.jsonl" --text "$d/context.jsonl" --state "$d/lag.jsonl" \
  --audit "$d/audit.jsonl" --out "$d/report.json"
```

For authorized scoring **after freeze**, substitute each actual stream's path and a new report path. Omit `--audit` when no independent case review is available. `--out` refuses to overwrite; omission writes JSON to stdout. Rejections exit 2; missing/extra IDs are listed, not counted as `unclear` or silently dropped. Retain the failed command/log and record any retries outside the scorer. A final submission alone cannot tell us how many attempts preceded it.

## Contract

- UTF-8 JSONL, one object per line, unique keys including within each object. Packet requires unique nonblank string `id`, nonblank string `group` and `text`, nonnegative integer `order` unique *within group*, and string `context` (may be empty). File order does not matter. IDs are opaque and case-sensitive. Each of five streams must cover exactly the packet IDs once. Extra metadata is permitted but never used to score roles.
- Reader filenames are bound explicitly: `keyword.jsonl` → `keyword`, `context.jsonl` → `text`, `lag.jsonl` → `state`. Swapped paths are rejected. These checks detect path mixups, not data relabeled before scoring: verify producer hashes independently.
- Each key and reader requires `id, role, speaker, span, confidence`; role is one of the eight [protocol roles](../protocol.md); speaker is free nonblank text (use `unknown` as necessary), confidence a finite JSON number in [0,1], span a string. Optional nonnegative integer `retries` is reported where supplied; unknown otherwise. Empty/whitespace/non-verbatim spans are recorded as evidence failures **without dropping the case or changing its role**. Missing span field is invalid. Malformed input is not a score of zero.
- Optional post-prediction review JSONL: one row per reviewed `(id,stream)`; stream is `key1/key2/keyword/text/state`. Rate `support` (does this excerpt actually warrant the role **of the target**?) and `attribution` (is the named voice responsible for the proposition/attitude?) separately as `plausible`, `implausible`, or `indeterminate`. `note` is a required nonblank explanation; use it to flag composite/ambiguous targets. Unreviewed pairs remain `not_reviewed`. For example, `{"id":"d","stream":"text","support":"implausible","attribution":"plausible","note":"Mira is the tally keeper, but the quoted context only records a tally."}`. See `cases` for raw text/context and each stream's output; `locations` checks only a literal contiguous match in each field. It neither proves that a span supports the role nor substitutes a speaker alias match for a review. Record reviewer identity/blinding separately. Optional reviews never change the role metrics.

## Denominators and decision

`evaluations.consensus` uses exact role agreement only, including `unclear/unclear`. All packet rows still appear in `cases`; `agreement` lists disagreements and the full key contingency table. `evaluations.key1` and `.key2` re-run **everything** against that entire key, including the disputed cases. They are sensitivity analyses, not independent replications. Missing denominators are JSON `null`, including macro-recall if no role is represented.

Within each evaluation, `full` scores every row; `top80` scores the first `4*n//5` by descending reader confidence then ascending Unicode ID, including `unclear`. `top80_non_unclear_over_reference_n` is actual coverage relative to the whole reference, not the top slice. `matched` skips `unclear` and takes the first `matched_k=min(4*n//5, answered_keyword, answered_text, answered_state)` for each arm. This matches **counts, not cases**. `pairs` includes all-row comparisons, intersections of full non-unclear IDs, and intersections of selected IDs; `common_answered_all` uses the non-unclear intersection across all three. Intersection accuracy is conditional on being answered. Always report its `n`. Do not pick the favorable comparison after seeing results.

A false endorsement is `prediction=affirm` with any other keyed role. A miss is keyed `affirm` with any other prediction, including `unclear`. Confusion rows are reference roles, columns are reader roles. Role recall is correct/support; macro-recall gives represented roles equal weight. Exact accuracy includes correct `unclear`. Answered accuracy does not. `matched_k=0` is no comparison, even though counts are zero.

Within each source group, subtract the state's selected false-affirm count from text's. These signed contributions sum to the primary difference; different selections can have different group coverage (see `matched_n`). Empty reference groups are shown but do not enter the test. The **two-sided exact sign test** counts independent nonzero source-group signs, excluding ties; the 95% exact binomial interval concerns the chance of improvement *among non-tied groups*, not the magnitude of the error reduction. Both rely on exchangeable independent signs under the null; dependence from global selection or related source groups and convenience sampling limit inference. With fewer than six nonzero signs the two-sided test cannot pass .05.

`numerical_gate` requires fewer selected false endorsements for state than text, a represented true affirm with no drop in its full recall, no drop in full accuracy, and a significant favorable group sign test. Equality on the primary count, zero common coverage and absent positives do not qualify. Passing these nested tests **does not establish state superiority**: key and reviewer independence and human confirmation cannot be authenticated by a JSON scorer. The automatic verdict remains inconclusive; only the study owner can report independent confirmation separately. Do not infer speaker identification, population belief, or a real reader's accuracy from the synthetic checks.
