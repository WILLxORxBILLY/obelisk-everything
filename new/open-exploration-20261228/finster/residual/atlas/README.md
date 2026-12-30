# Finster and Beal visual atlas

[Open the offline atlas](index.html) in a browser with JavaScript enabled. The single HTML file includes every dependency and dataset needed to interact with the four views. The [unrestricted comparison](../README.md) and the [joint 52-atom optimization](../results/Neighbors.md) update the starting audit at [3259233](https://github.com/WILLxORxBILLY/obelisk-everything/commit/3259233e29a166cc068d8f142115e262e0e11d33).

## Figures

1. Inspect the [ten words](01-ten-words.png), [sign cube](01b-cube.png), [full Pauli family](01c-pauli.png) and [rank-two family](01d-projections.png). Each point is a trace-one operator. Select an atom and rotate the plane. Projected points may coincide at some angles. Pair costs use the full vectors. The projections are rescaled to fit each figure, so screen distances across measures do not encode radius.
2. Compare the [physical frontier](02-frontier.png) with its [wide view](02b-wide.png). Green gives the exact global optimum under the inequality budget up to 3/40. Blue curves are feasible mixtures. Each size T yields an upper bound for all budgets B ≥ T. Open circles are 38 sample reweightings of W, each evaluated exactly. The violet diamond denotes the global word theorem. The orange ring tracks a selected mixture. Changing κ compares objectives independently of the selected budget.
3. Compare [all four extreme selectors](03-beal.png) for the two-pair J experiment under a cap of four. The digits label possible counts, including zero. Choose the radius and whether a frame is shared by the whole measure or redrawn independently per point. The displayed execution counts are expectations. Storage, entropy rate, selector entropy, joint entropy and executed requests are different observables.
4. [Apply actors](04-actors.png) to see how many frames and individual axes actually change. The menu includes the identity. Choosing the same actor twice restores the frame, while a request count still records both steps. The hidden-input predictor assumes independent uniform actors, which a manually selected history need not satisfy.

## Proof sources and scope

The [range analysis](../../range/README.md) gives the analytic frontier, competing measures and multiplier bounds. On the large-budget side the plot takes the maximum of zero, the supporting line at P with slope −κ₁ and both supporting lines at W from the verified multiplier interval. Here κ₁ is the positive root of 44144κ² + 10072κ − 3841. The upper bound from P onwards is the exact minimum on the joint atom set W ∪ P ∪ C. Between 3/40 and 9/80 this is the smaller of the P value and the W–P curve. From 9/80 onward the optimal cube mass on the W–C path increases until 16/41, then stays fixed. The blue shading between the lower and upper bounds does not assert attainability of its interior.

The [all-radius small-split theorem](../../band/README.md) and [near-contact interval](../../interval/README.md) support the restricted marker at 1/8 ± 10⁻⁶. Either spectral hypothesis must hold throughout the positive-trace part of the measure. The interval is much narrower than a pixel. The global necessary interval [1/36, 1/6] is a separate statement.

The [six-frame argument](../../frames/README.md), [native judgments](../../frames/Stars.obl) and [selector bounds](../../frames/Modes.lean) establish the underlying frame dynamics and cap bounds. The four vertices solve the two-pair constraints only. The [general selection-support question](../../../beal/Memory.md) is separate.

## Replay

Run in this folder with Python 3.10 or later. The first command needs only the standard library. The second uses Python Playwright and a Chromium executable on PATH.

```sh
python3 build.py > build.log
python3 render.py > render.log
```

* [build.py](build.py) reconstructs all six cliques, the 16 permutations, the four pair matrices and their three cross averages. It solves ten three-column selector systems by exact elimination and checks both radii by summing the signed-axis pair matrices. It compares selector entropies at the vertices by integer powers of rational numbers. See [build log](build.log).
* [atlas.json](atlas.json) supplies the complete data. Rational strings use numerator/denominator notation. Pair matrices carry the factor 256. Integrated S and T use physical units. Quadratic coefficients are in increasing order and each curve parameter gives the weight of the second measure. [mixtures.csv](mixtures.csv) includes a rational grid with separate rounded display columns. It is a finite check only.
* [source.html.in](source.html.in) is the template. [render.py](render.py) tests every row, mixture controls, all selectors in both drawing modes at both radii, the 16 first-step actors and mobile widths. The test runs offline, supplies the generated HTML directly to Chromium and saves the figures. See [render log](render.log). Rendering uses ordinary floating point for coordinates and rounded display labels. No proof depends on a pixel, slider value or display decimal.
