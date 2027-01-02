# Pluto event placement: route a passage, not a belief

**The map can route the selected texts; it cannot tell us how close two meanings are.** I fit eight fixed native cells to earlier Wikipedia prose. On 18 scorable lines out of 33 reserved, the words in one half of a line pointed to components that better matched its other half than uniform routing did. But physical cell distance barely tracked lexical dissimilarity (rank correlation **0.10**). The engine can use the fixed cells to run a conditional simulation. It should not interpret distance as meaning, an angular direction as a stance, or a field update as an observation of belief.

[Frozen map](placement.json) · [Implementation](placement.py) · [Pre-fit specification](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-rebuild/placement/protocol.md`) · [Diagnostics, including every scored row](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-rebuild/placement/metrics.json`)

## What was measured, and when

The [original source archive](data/raw/original.zip) supplied the case history, not a training truth label. Its earliest contextual witness is the 2005-01-29 Solar System revision, earlier than the 2006 vote. I queried the last English Wikipedia version of each of five relevant pages as of year-end 2004. The [calibration manifest](data/calibration/manifest.json) records the oldid, parent, exact UTC, link to contributor history, and full wikitext hashes. The fetched text matched the MediaWiki SHA-1 on all five pages. Neither the 39 oldids used for replay passages nor the wider 43-oldid content fixture inventory contains a calibration oldid.

| 2004 snapshot (UTC) | Fixed oldid | Train-assigned lines | Reserved lines |
|---|---:|---:|---:|
| Pluto · Dec 29 | [9468956](https://en.wikipedia.org/w/index.php?oldid=9468956) | 33 | 7 |
| Talk:Pluto · Aug 22 | [9296273](https://en.wikipedia.org/w/index.php?oldid=9296273) | 25 | 11 |
| Planet · Dec 22 | [9047067](https://en.wikipedia.org/w/index.php?oldid=9047067) | 21 | 2 |
| Talk:Planet · Dec 5 | [9506096](https://en.wikipedia.org/w/index.php?oldid=9506096) | 20 | 7 |
| Solar System · Dec 31 | [9014416](https://en.wikipedia.org/w/index.php?oldid=9014416) | 28 | 6 |
| **Total** | **5 revisions** | **127** | **33** |

A row is a cleaned, locatable line of prose, **not** a person, an independent revision, or a stance. Of 1,035 raw wikitext lines, 160 distinct lines survived deterministic removal of table/markup, short or nonprose lines, linked signatures, and within-page duplicates. For example, 30 repeated lines were omitted from Talk:Pluto. Nothing missing was imputed. Some surviving lines concern redirects or computer games; the selection was not filtered to manufacture eight desirable roles. The [collector](data/calibration/collect.py) and [retained lines](data/calibration/lines.jsonl) expose raw line numbers, raw-line SHA-256 and cleaned text. Text is from the linked English Wikipedia contributors, adapted by markup removal; see each page history and the licensing notice in the manifest.

The split is the first eight hex digits of SHA-256(cleaned UTF-8 line), modulo five: zero is reserved. One of 127 training lines had no term surviving the vocabulary filter: [Talk:Planet](https://en.wikipedia.org/w/index.php?oldid=9506096), line 51, about deleting mnemonics. All 127 determine document frequencies; **126 nonempty vectors** determine centroids and axes. Only training words enter the learner. The UTC cutoff, titles, oldids, row membership and hashes are provenance—not coordinates, tokens, roles or regression targets. No held-out text, date, role, evidence state, edit count, search attention, astronomical truth, or boundary parameter enters fitting or model selection.

## How a native cell gets its coordinates

1. Lowercase, drop a fixed generic English stop list, and lightly normalize plurals. Retain terms seen in ≥2 and <90% of training lines (491 terms). A line is a unit vector with entries `(1 + log term_count) × [1 + log((1 + n_lines)/(1 + document_frequency))]`.
2. Fit eight unit centroids by cosine k-means. Choose the largest **training** sum of assigned cosines across 12 deterministic starts (seed 27183 plus start number). Reject empty/single-line clusters. Cluster sizes range from 5 to 27; rank summaries of their terms name the outputs, not the inputs. `lex-01`–`lex-08` index the sorted centroids; their order is not a geometric coordinate. Each component also points to an exemplar by its training text hash.
3. Separately fit four principal axes to the centered training vectors. Fix the otherwise arbitrary signs using the largest absolute vocabulary loading on each axis. For each cluster, take its mean projected line vector in units of each axis's training standard deviation, `z₁,…,z₄`. `θ = atan2(z₂,z₁)` modulo 2π; `a = max(sigmoid(z₃), sigmoid(z₄))`, `b = min(…)`. The [shared relation compiler](../../engine/learned_map/relation_cells.py) then gives `(r,h) = (1−b,a)` and departure `a−b`; widths come from the engine's smooth-profile defaults, not this fit. All three native coordinates vary with corpus co-occurrence. The chart, compression to four axes, clustering capacity, thresholds and axis conventions are **declared choices**. Nothing here learns or moves A.

## What the checks distinguish

| Check | Result | What it supports |
|---|---|---|
| Held-out line: odd content terms route; even terms score cosine | 19/33 routed; one had no scorable term in the other half. On 18/33, mean **0.181** vs **0.096** uniform (paired +0.085; median +0.059; 15/18 positive). The mean gain by page ranges from +0.034 to +0.133 on only 2–5 scorable lines each. | Conditional lexical association within these pages, **not** 18 correct classifications. Eight lines abstained for tied/close routes, five for too few terms, one for weak affinity. |
| Shuffle component correspondence, same routing weights and lines | Across all 40,320 shared assignments, the central 95% of mean target cosines was **0.069–0.136**; only the actual assignment reached 0.181. | The labels on the routing weights matter to this lexical check. This is a permutation reference range, **not** a population confidence interval. |
| Post-fit stress: discard every target term also found in the query half | On the same 18 lines, **0.122** vs **0.071** uniform (paired +0.050; 14/18 positive). | Repeated words explain part, but not all, of the observed gain. No refit or threshold change. |
| Full native [smooth profiles](../../engine/coherent_bridge/smooth_profiles.py) | Gram rank **8/8**, smallest eigenvalue 0.332, condition number 5.87 at 32×24×64 depth/radius/angle quadrature. Max entry change from 20×16×36 was 0.000202. Departure 0.00246–0.388; no coalesced cells. | Distinct numerical sites/profiles at these resolutions, not an empirical validation of where they belong. |
| Exterior Euclidean vs lexical distance on the 28 distinct cell pairs | Spearman **0.100** (central 95% of shuffled assignments −0.352 to 0.325). Smooth-profile L² distance vs lexical distance: **−0.104** (−0.386 to 0.413 shuffled). The four chart axes retain just **9.74%** of centered training variance. | **No evidence of faithful metric preservation.** Do not read physical closeness as agreement, similarity or confidence. |
| Rewire words among training lines; preserve corpus word bag and each line's content-word count | After best common-vocabulary centroid matching: mean absolute differences `a` **0.125**, `b` **0.127**, `θ` **0.922 rad** even after the best shared rotation/reflection. Constant text cannot produce a fit. | All three coordinates depend on learned structure, not an ordered list of roles, a date column, or aggregate word popularity. |
| Omit one calibration page at a time | Across five refits, mean absolute movement per matched cell: `a` **0.103–0.158**, `b` **0.070–0.164**, angle **0.522–1.256 rad** after shared rotation/reflection. Median centroid matching cosine: **0.55–0.67** on shared vocabulary. | The locations and even the components are source-sensitive. These are sensitivity ranges, **not** sampling error bars. |

## What the replay may write

Use the [curated passage](data/passages.jsonl), not a count or naked keyword. `route_passage` checks source admission, scope and repetitions, then passes only text to the lexical transform. `known` means a source-supported relation to the whole reference—not that A is true. `question` can route an explicitly attributed question about A without treating it as an assertion. `partial` keeps rank/membership evidence visible but writes no whole-A observation. `no_write` covers missing, mixed, repeated/restored or unrelated observations; the source reason remains attached.

```python
import json
from pathlib import Path
from lab.pluto_reference.placement import route_passage, transform

base = Path('lab/pluto_reference')
fit = json.loads((base / 'placement.json').read_text())
rows = [json.loads(s) for s in (base / 'data/passages.jsonl').read_text().splitlines()]
q = next(r for r in rows if r['id'] == 'wiki-468784369-reported-question')
route = route_passage(fit, q)  # question, with its source role and reason
# Alternatively: transform(fit, q['quote'], evidence_state='question'), AFTER source admission.
# Without explicit evidence_state the bare transform returns all zeros and write=False.
```

The transform abstains unless there are ≥2 distinct fitted terms, ≥25% distinct-content vocabulary coverage, a top cosine ≥0.06, and a top-minus-second margin ≥0.015. Otherwise it returns zero weights with the reason. When it routes, weights are the two largest squared affinities normalized to sum to one, aligned to the frozen `cells` array. They are a **direction**, not probability of truth, source authority, force, phase, amplitude or time. For example, the [reported question](https://en.wikipedia.org/w/index.php?oldid=468784369) routes 0.70 to `lex-04` and 0.30 to `lex-05`. Neither the participant's nor the astronomers' private view is measured. Removing “not” does not distinguish candidates in this bag-of-words model; assigning stance or polarity requires evidence outside it.

The replay has **47 passage rows, 39 revisions, 34 distinct normalized wordings**, from January 2005 to December 2016. The source curator admitted 13 rows; all 13 were lexically routable (12 known, one question). None of the other 34 passed the source gate: nine partial, 13 repeats/restorations and 12 other non-writes. **29 of those 34 would have passed lexical routing alone.** Eight of the 13 admitted rows route most strongly to `lex-04`; use this concentration rather than implying that every kind of speech has its own cell. All 47 decisions and all 13 admitted weights agree with the [engine consumer](model_inputs.py); its output retained the same eight coordinates in the same order ([handoff check](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-rebuild/placement/consumer.log`)). This is not a test of the engine's field dynamics.

**Copy check.** For each later quote, compare normalized word sequences against each training line, before conflating a new oldid with new wording. Class as verbatim if all words occur contiguously, near copy at ≥60% shared four-word sequences or ≥80% contiguous match on ≥5 words, short-undetermined otherwise for <5 words. The [2005 traditional list](https://en.wikipedia.org/w/index.php?oldid=9872967) reproduces all 24 words of the [2004 training line 9](https://en.wikipedia.org/w/index.php?oldid=9014416); its route tests consistency, not new wording. The other **12 admitted** passages were new **by this screen**; none were near copies. Across all 47: 45 new by screen, one verbatim, one too short. This checks against training only, not independence of later revisions or meaning. Thirteen successful routes measure **coverage of selected, curated records**, never accuracy against an observed physical location. There is no population sampling frame, dated forecast target, or ground truth for native position.

## Reproduce offline

From the repository root with its NumPy/SciPy environment (recorded: Python 3.12.16, NumPy 2.5.5, SciPy 1.18.1). No network or extra model downloads for fitting, replay-time routing or checks. A portable JSON plus stdlib transform suffices for inference; fitting alone uses NumPy and the shared relation compiler.

```sh
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
export VECLIB_MAXIMUM_THREADS=1 BLIS_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
out=$(mktemp -d)
.venv/bin/python -m lab.pluto_reference.placement --output "$out/placement.json"
cmp "$out/placement.json" lab/pluto_reference/placement.json
.venv/bin/python -m lab.pluto_reference.placement_checks --output "$out/metrics.json"
cmp "$out/metrics.json" .arkenos/runs/pluto-rebuild/placement/metrics.json
.venv/bin/python -m unittest -v lab.pluto_reference.placement_tests
.venv/bin/python -m lab.pluto_reference.frozen_input
```

Exact bytes SHA-256: `c4099db826725de57b089d5804047dff29f9c699ba89748f2e866f72b7b68f28`. Embedded numerical-fit SHA-256: `d91c3dca495f199a4f693a8aa798a0fe6c5b1dcd2368e044fee1ed987116c9d8`. The [engine's shared input manifest](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-rebuild/engine/frozen-input-manifest.json`) distinguishes them. The [ten tests](placement_tests.py) include full fit reproduction, independent reconstruction of all coordinates, tamper/leakage checks, source-span checks and abstention controls ([run log](../../reviews/pluto-offline/archive.md#historical-evidence) (`.arkenos/runs/pluto-rebuild/placement/unit-final.log`)). For optional **online** reauthentication of the calibration sources, run `python3 lab/pluto_reference/data/calibration/collect.py --fetch`; with the recorded manifest present it uses fixed oldids, checks their text hashes and refuses to replace differing evidence.
