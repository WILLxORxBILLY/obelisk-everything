# 11 · When does a rare error become impossible?

[Report](REPORT.md) · [Report 10](../guard/REPORT.md) · [Study](../../README.md) · [Sources](../../PROVENANCE.md)

* [Unknown error flats, rank and cost](BIAS.md) and [partial certificates, Fourier test and verification hardness](FLATS.md).
* [Overlapping flats](flats.py) · [Source data](flats.json) · [Log](flats.log). Run **python3 -IB flats.py** from this directory and compare stdout to flats.log.
* [Adaptive rank test](native/RANK.md) · [Native replay and prerequisites](native/README.md) · [Source judgments](native/Window.obl) · [40 reversals](native/verify.log) · [Lean](native/Pure.lean) · [Dependencies](native/Pure.lean.log).
* [Triple counts and Fourier bound](Triple.lean) · [Dependencies](Triple.log). The translations, complexity arguments, algorithmic guarantees, exceptional set estimate and asymptotics are written proofs.
* [Nine branch pins](pins.tsv) compare the starting inventory with the previous report. The three changes concern the framework walkthrough, language walkthrough and Turok files. The present proofs are new work in this study. No priority claim is intended.
* [Recognition gap and sharp rank boundary](COST.md) · [Cost proof](Cost.lean) · [Dependencies](Cost.log) · [Equal-length controls](gap.py) · [Data](gap.json) · [Replay](gap.log).
* [Affine readings and one-level barrier](ACCESS.md) · [Trace and compressor](Trace.lean) · [Dependencies](Trace.log) · [Controls](boundary.py) · [Data](boundary.json) · [Replay](boundary.log).
* [Implementation criterion](LEAKAGE.md) · [Disjoint bases](Bases.lean) · [Dependencies](Bases.log) · [Protocol](bases.py) · [Data](bases.json) · [Checks](bases.log).

## Rebuild

Use Python 3.12, Lean 4.36.0, Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 and the pinned [native setup](native/README.md). From here run the following.

~~~sh
set -eo pipefail
python3 -IB verify.py /path/to/mathlib4 | diff -u rebuild.log -
for name in flats boundary gap bases; do python3 -IB "$name.py" | diff -u "$name.log" -; done
(cd native && python3 -IB verify.py /path/to/obelisk-lang --kernel /path/to/dictionary | diff -u verify.log -)
~~~

[verify.py](verify.py) rebuilds all five handwritten modules together and checks every dependency report with warnings fatal. [Log](rebuild.log). The native certificate driver independently checks the unedited export in StandardReplay. Its isolated check with the unused import removed is recorded separately. The default Python runs compare the saved data byte for byte. Use --write on the four data generators for deliberate updates. The theorem statements indicate which steps have formal coverage. No general complexity implication is inferred from the finite runs.

## Visual atlas

[Offline interactive atlas](atlas.html) · [Exact source bundle](atlas.json) · [Template](template.html) · [Bundler](atlas.py) · [Data check](atlas.log) · [Render tests](render.py) · [Browser log](render.log)

[Recognition](figures/recognition.png) · [Access](figures/access.png) · [Votes](figures/votes.png) · [Overlap](figures/overlap.png) · [Triples](figures/triples.png) · [Cost](figures/cost.png) · [Bases](figures/bases.png) · [Limits](figures/limits.png)

Each view embeds the saved fixtures. The field view steps through all calls in either run. Coloured cells reveal legality for inspection only. The protocol does not receive these colours. The costs in the large panels are exact formula evaluations. The smaller examples include actual serialized circuits and the witness checks specified in their respective notes.

~~~sh
set -eo pipefail
python3 -IB atlas.py | diff -u atlas.log -
python3 -IB render.py | diff -u render.log -
~~~

The renderer injects the self-contained HTML into a blank Chromium page, requires matching PNG bytes and exercises the controls at narrow widths. For reproducible screenshots use Playwright 1.62.0, /usr/bin/chromium 156.0.8078.79 and Liberation fonts. To rebuild after an intentional change run the bundler then renderer with --write.
