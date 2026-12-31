# 11 · When does a rare error become impossible?

[Report](REPORT.md) · [Report 10](../guard/REPORT.md) · [Study](../../README.md) · [Sources](../../PROVENANCE.md)

* [Unknown error flats, rank and cost](BIAS.md) and [partial certificates, Fourier test and verification hardness](FLATS.md).
* [Overlapping flats](flats.py) · [Source data](flats.json) · [Log](flats.log). Run **python3 -IB flats.py** from this directory and compare stdout to flats.log.
* [Adaptive rank test](native/RANK.md) · [Native replay and prerequisites](native/README.md) · [Source judgments](native/Window.obl) · [40 reversals](native/verify.log) · [Lean](native/Pure.lean) · [Dependencies](native/Pure.lean.log).
* [Triple counts and Fourier bound](Triple.lean) · [Dependencies](Triple.log). The translations, complexity arguments, algorithmic guarantees, exceptional set estimate and asymptotics are written proofs.
* [Nine branch pins](pins.tsv) compare the starting inventory with the previous report. The three changes concern the framework walkthrough, language walkthrough and Turok files. The present proofs are new work in this study. No priority claim is intended.
