# 265–267 · Price corrections, finite tests and the failing cross probe

Open [Reserve.html](Reserve.html) locally. Each tab works offline, with keyboard and touch controls. Drag the projected sign configuration or use arrow keys. [Data](data.json) and [second atlas](../atlas/README.md) are included.

* [265](265.png) evaluates the exact balanced diagonal of [228 §2](../reserve/README.md). The secant divides the cubic slack above $84/53$ by the squared radius minus one. The marker is omitted when this denominator vanishes. Its limiting level at infinity fixes the sharp second coefficient.
* [266](266.png) reads [232's coverage ledger](../tail/coverage.csv). The strips count cells, with the minimum certified slack printed for each slab. The right panel plots the upper bound on the relative error in [232 §4](../tail/README.md), evaluated at the integer part of the slider's power of ten. It presumes the finite core test. It supplies no numerical value for the unknown response optimum.
* [267](267.png) computes 301 settings and all 77,056 ordered products independently of the pole calculation in [233](../unbounded/README.md). A three-dimensional linear projection places the signs for display. All costs use the original five coordinates. The vertical dashed line rounds the threshold to 1.0210. At 1.022 the displayed probe optimizes the aligned test, while the table in 233 uses a nearby rational specification. Both give the same iid price because the probe is external.

Run `bash verify.sh` for the 1,143 slider settings at each of two viewport widths, isolated HTML checks and deterministic raster comparison. Plotting values use decimal and browser arithmetic. Only the cited proof readers decide inequalities.
