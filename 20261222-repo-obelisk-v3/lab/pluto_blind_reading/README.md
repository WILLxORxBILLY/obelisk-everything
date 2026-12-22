# Can Obelisk read the role of an unseen passage?

**Blind pilot, 2 December 2026.** The hand-written context reader made fewer false endorsements than a keyword rule but did not identify the one agreed genuine endorsement. Giving that same reader its own earlier Obelisk state made **no difference to any of its 30 labels or confidence scores**. The engine did register the consequences of different inputs; that is not evidence that it inferred their meaning.

[Sealed protocol](protocol.md) · [frozen readers](readers/README.md) · [source audit](evidence/source/audit.json) · [case-level scores and exact passages](evidence/scores-0.json) · [open the offline 3D replay](replay.html)

## What was blind

30 new targets from 11 English Wikipedia articles and six talk threads, each from a different page; 11 groups had multiple targets. They are a curated challenge sample, not a random population sample. The offline packet reconstruction verified 51 capture receipts and flagged no remaining overlaps against the declared prior inventory. This does not exclude common source origins or model pretraining exposure. The old 47 annotated passages were not test cases. Two agents (Megatron and Quintus) independently read the same target and context without the predictions or each other's answers. They agreed on 27 roles; P015, P018 and P024 remain disputed, not adjudicated into convenient answers. They are not two human raters. This tests document reading, not whether a Wikipedia save introduced new text.

## Results

| Frozen reader | False present endorsements at matched coverage (21 answers each) | Correct roles on all 27 agreed cases | Genuine endorsements detected | Abstentions on those 27 |
| --- | ---: | ---: | ---: | ---: |
| Keywords | 9 | 13 | 1/1 | 0 |
| Context rules | 0 | 15 | 0/1 | 4 |
| Identical context rules + prior native state | 0 | 15 | 0/1 | 4 |

At matched coverage the arms can answer different cases. Among the **16 IDs selected by both** keywords and context, the false-endorsement counts were **5 versus 0** (correct roles 9 versus 11). Among all 23 consensus cases all arms answered, the same counts were 5 versus 0 (correct roles 13 versus 15). Using either entire review rather than just consensus gives 11 versus 0 false endorsements at 24 answers each; the context reader got 16/30 roles right against either key. The full table and individual errors are in the case-level score file. The two prediction passes and their scoring outputs matched byte for byte in this environment.

| Agreed role | Number | Keywords correct | Context correct | With prior state correct |
| --- | ---: | ---: | ---: | ---: |
| Current endorsement | 1 | 1 | 0 | 0 |
| Rejection | 4 | 0 | 0 | 0 |
| Former classification / memory | 6 | 0 | 3 | 3 |
| Attributed statement | 3 | 0 | 0 | 0 |
| Qualified | 1 | 0 | 0 | 0 |
| Not about the full claim | 12 | 12 | 12 | 12 |
| Question / unclear | 0 / 0 | — | — | — |

The contextual arms **never predicted `affirm`**. The one agreed endorsement was embedded in a question about renaming a page: “why should it be moved to a title already occupied by Pluto, the ninth planet?” (P029). Both readers mistook the question about the title for a question about Pluto's rank. Both agents saw an attribution in “K-9 refers to Pluto as ‘the ninth planet’” (P030); the text/lag rules returned `unclear`. Calling a whole target the evidence span guarantees a literal match, not a useful pinpoint or a correct attribution.

In a separate **post-score** review on all 30 passages, the source curator found the reader's named speaker plausible in 18, implausible in 8 and indeterminate in 4. The curator rated the role supported by the supplied span as plausible in 22, implausible in 6 and indeterminate in 2. Plausibility is not exact agreement or a new answer key. This reviewer saw the predictions and curated the sources; these are diagnostics, not blind human validation. [Case-by-case attribution and support audit](evidence/support-audit.jsonl)

**Why the state arm tied:** it was allowed to resolve a narrow type of tenseless phrase, not to override every text rule. It made seven native writes. Only four targets qualified for the prior-based decision; both eligible boosts were zero for all four. Actual role flips: zero; informative group signs: zero (no significance test value). This rules out a gain on this packet for this integration; it is not a test of every way to use an Obelisk state. [Per-step audit](evidence/predictions/audit.jsonl)

## When a reading error mattered to the model

Every group restarted from the same stipulated prior. The reference used consensus roles and no write where the agents disagreed. Role phases, including a new opposite phase for rejection, were fixed modeling decisions. In packet order the **first wrong role was not the first changed field**: at P003 the reader returned `other` instead of `deny`, but the reference also made no write because the lexical address was ambiguous. At P007 the passage described “former planet Pluto”; the agents classified that as rejecting present ninth-planet status, while the context reader labeled it `other`. This time the reference could write. At that step the largest absolute differences were **3.743845** in interior intensity and **0.050394** in exterior activation (model units). Across the whole run the two reader arms, text and lag, had identical arrays in both fields; the maximum difference between the consensus trajectory and either was **13.367659** interior and **0.057830** exterior. A second consensus run matched exactly. These are consequences of the chosen reading and update law, not historical changes in belief. [Per-step comparisons](evidence/heldout-replay/comparison.json) · [raw arrays, coordinates and checks](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-blind-reading/heldout-replay`) · [replay method](replay/README.md)

## Human validation and next decision

Use the [blank packet](evidence/human/blank.jsonl) and [blind instructions](HUMAN_REVIEW.md) with two humans who have **not** seen this report, predictions, or either key. Preserve their original submissions and disagreements and rescore with the unchanged scorer. Recruit a fresh set of passages with more present endorsements, attributed speech and real questions before any general effectiveness claim. For engineering, fix the scope of the claim and the speaking voice first; do not tune thresholds on these now-unblinded cases and reuse them as a test.

## Reproduce

For the frozen December environment, capture archive, and full byte-for-byte check, use the [clean-checkout reproduction instructions](../../reviews/pluto-offline/README.md). The individual commands below run inside the restored replay workspace.

From repository root, with the project `.venv`, set `D=lab/pluto_blind_reading/evidence`, `L=lab/pluto_blind_reading`, and `T=$(mktemp -d)`. Use fresh output names. No network or training required. The shasum entries for `seal.sha256` are relative to the lab directory; the other two manifests use repo-relative paths.

```sh
(cd "$L" && shasum -a 256 -c seal.sha256) && shasum -a 256 -c "$L/readers/SHA256SUMS" && shasum -a 256 -c "$L/replay/FREEZE.sha256"
.venv/bin/python "$D/source/verify.py"
.venv/bin/python -m lab.pluto_blind_reading.readers.run --packet "$D/source/packet.jsonl" --out "$T/pred"
.venv/bin/python "$L/run.py" --packet "$D/source/packet.jsonl" --key1 "$D/key-a/labels.jsonl" --key2 "$D/key-b/labels.jsonl" --keyword "$T/pred/keyword.jsonl" --text "$T/pred/context.jsonl" --state "$T/pred/lag.jsonl" --out "$T/score.json"
cmp "$T/score.json" "$D/scores-0.json"
.venv/bin/python -m lab.pluto_blind_reading.replay.compare --packet "$D/source/packet.jsonl" --keys "$D/key-a/labels.jsonl" "$D/key-b/labels.jsonl" --stream keyword="$T/pred/keyword.jsonl" --stream text="$T/pred/context.jsonl" --stream lag="$T/pred/lag.jsonl" --out "$T/replay"
```

Before any held-out prediction, two invented fixture expectations failed because an expected boost was taken from before the model advanced, not at the actual prediction step. The failed run is retained; the final frozen tests check prior-before-current-write timing and prefix invariance. [Original failure](evidence/independent-reader-fixture.log) · [corrected freeze review](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/obel-11-independent-freeze-20261202T2151Z/report.md`). No reader tuning or retries on held-out labels.
