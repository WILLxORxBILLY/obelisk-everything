---
title: Trends and Wikipedia edits as one pre-geometric atom
status: candidate-model
layer: acquisition
sources:
  - canon/geometry.md
  - canon/fields_and_state.md
  - canon/measurement.md
  - canon/rulings.jsonl
  - theory/DEAD_ENDS.md
  - engine/learned_map/README.md
  - lab/trends_wiki_bridge/adapt.py
---

# Trends and Wikipedia edits as one pre-geometric atom

Google Trends and Wikipedia edits can enter Obelisk through one record. That record is not a coordinate, not a color, and not `A`.

## What is compatible

A source is universally compatible, in the sense used here, when one map takes every subject and every window of that source into the same atom, and the map does not mention `A`, `(r, θ, h)`, or color. Both sources have that map. It is `lab/trends_wiki_bridge/adapt.py`.

The atom keeps:

- a subject token in its own namespace (`trends:query` or `wiki:title`)
- an order index inside that source's own cohort
- the source clock, as provenance only
- one declared non-negative channel
- missingness, and, for Trends, an ambiguous-zero flag
- the method id, including the request window
- a reliability sentence

It drops user ids. It does not join a query string to a page title. String equality is not a relation in `μ`.

The two channels from one Wikipedia edit share a `pair_id`. That is a within-source pair, not a cell.

## What each source actually is

Google's Trends help page says the public tool normalizes each point by the searches in its geography and time range, then scales the result from 0 to 100 inside that request. Terms with low volume appear as 0. The same page says Trends is not a poll. A 0 is therefore not a clean zero, and a 100 is not a capacity. The July 2025 Search Central post says an alpha API would scale consistently across requests and still would not return absolute counts; that API was limited to testers. This machine received HTTP 429 from the explore page and the explore endpoint on 2026-11-25. The feed that answered is `https://trends.google.com/trending/rss?geo=US`. Its `ht:approx_traffic` values are floors such as `200+`, not that 0-100 index. Geography stays in the provenance. News headlines are counted and not stored, so they cannot be matched to a Wikipedia title.

MediaWiki's RecentChanges module is a GET list of recent changes, the same list as Special:RecentChanges. A live call to the English Wikipedia action API on 2026-11-25 returned edits with `timestamp`, `title`, `revid`, `oldlen`, and `newlen`. That is an event and a byte change. It is not a census of the wiki, and it is not a location.

## What is refused

Canon already forbids the shortcuts that would make a picture today.

- `A` is given from outside. Nothing in either feed selects it (`geometry` 1.1). Until it does, `L1 = 0`, and `L2` and `L3` have no value (`measurement` 3.1).
- `θ` has no primitive pole label (`geometry` 1.5). A region code is not an angle.
- Cells do not hold content (`fields_and_state` 2.4). A title is not a cell. An unactivated cell does not write (`fields_and_state` 2.5).
- The geometry is not a box of moving points (`fields_and_state` 1.1). A time series is not a particle on the cone.
- Moments are ordered. The geometric scale `s` is not the clock (`fields_and_state` 4.1, `geometry` 4.1).
- Height and scale have no stipulated meaning (`geometry` scope table, `[R-017]`). Interest is not `h`. Edit size is not departure.
- Hand-tuned domain coordinates are a dead end. `[R-027]` says the per-domain design is supposed to be done via machine learning. `theory/DEAD_ENDS.md` records that hand-built `(r, θ, h)` formulas failed across domains. `engine/learned_map/` is the legal placement path, and it still needs a declared apex reference. This note does not train one.

So the atoms are not a configuration `Cfg(X)`. They are observations, in the sense of `measurement` 1.1: a method `M_φ` applied to something that is not yet the organization of a reference space. Statistical reliability stays on the atom as a sentence. It is not folded into the magnitude.

## What a later placement is allowed to see

A learned map, after `A` is declared, may see the subject token, the order index, the clock as a classical timestamp under `fields_and_state` 4.1, the channel, the magnitude, the missingness flag, and the method id. It may not be handed a formula that already put those numbers on the cone. Color is the same kind of external assignment. It is unset here, including as a hue for `θ`.

Cohort weights, magnitude over the sum inside one request, are defined only when every row is present and no Trends zero is in the cohort. They are not written onto cells. The live Wikipedia cohort does not get them either: the ledger sets `normalization` to withheld so a relative Trends index cannot be silently mixed with an edit count later.

## Standing state

`L1 = 0`. `A` is null. Color is null. Placement is null. The 3D scene in `lab/trends_wiki_bridge/viewer.html` draws the canonical geometry only. The ledger beside it holds 80 English Wikipedia edits and 10 Trends queries from the trending RSS. Nothing in either feed has been written into `I` or `E`. A headless shot on 2026-11-25 (`lab/trends_wiki_bridge/viewer-check.png`) shows the cone, the cutaway, the axle square, and both dock counts, with `A` and color still unset.
