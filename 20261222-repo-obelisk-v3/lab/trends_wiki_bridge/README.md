# Trends / wiki bridge

Status: `explore`. Verdict: mapped, not placed.

Google Trends and English Wikipedia edits reduce to one pre-geometric atom (`adapt.py`). The atom has a subject, an order index, a provenance clock, and a non-negative channel. It does not have `(r, θ, h)`, a color, or `A`.

Hand-tuned coordinates stay refused (`[R-027]`). `L1 = 0` until Will declares `A`. Color is unset. Nothing in the ledger is written onto a cell.

## What was pulled

- English Wikipedia `list=recentchanges`, edits only, bots excluded. Live on 2026-11-25. User ids are not stored.
- Google Trends trending RSS, `geo=US`, HTTP 200 on 2026-11-25. Ten queries. `approx_traffic` is a floor such as `200+`, not the website 0-100 index. The explore endpoint returned HTTP 429 and was not used. News headlines are counted, not stored.

The witness is recent edits, not a chosen theme. A query string is not joined to a page title.

## Look

- `viewer.html` is the high-resolution primitive scene. The ledger is docked beside the cone and is not on it.
- `meridional.svg` is one cell's square in the `(r, h)` plane, with no source data on it.
- `theory/acquisition/trends-wiki-compatibility.md` is the map.

```sh
python3 lab/trends_wiki_bridge/test_adapt.py
python3 lab/trends_wiki_bridge/build_witness.py
```

Open `viewer.html` in a browser. Orbit with the pointer, wheel to zoom. The sliders move a geometric cell. They do not place an edit or a trend.
