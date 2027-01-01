# Report 23 · From one signed state to several futures

[Interactive atlas](index.html) · [Static plate](plate.png) · [Raw traces](traces.json) · [Finite proof](../finite/README.md) · [Original controller](../../controller22/README.md)

Open the HTML directly. The six bars use the same scale from 0 to the 231 live prefixes. Select a horizon to see how many distinct classes remain within each original ID. The numbers in the grid identify the original 85 states, in first-appearance order. Neither distance nor area between IDs represents a quantity. Choose any state, compare any two raw prefixes in it and inspect each step of each common ending. The shading in the trace marks unequal gains. The absolute ranks supply context. **Only the new rank gain is requested alongside the old signed service.**

Start with old state 4. Prefixes AACB and CBAA have the same grade and signed future. The incidence of receipt 164 in the prior span differs. The final step of EBDDC is the first continuation that exposes this difference. Both absolute ranks end at four, yet their gains differ. Select horizon four to see that the pair is still together. At horizon five, old state 24 illustrates three-way refinement. At terminal states the span of possible later receipts is zero, so differences in earlier spans alone cannot distinguish a future.

## Evidence and limits

[build.py](build.py) reconstructs the receipts and every legal future gain trace from [the original rows](../../controller22/rows.json). The eight root comparisons form a binary linear transformation. The builder checks its bijectivity on all 256 masks, permitting rank and membership computations on the displayed profile masks. The new ID at each horizon groups raw prefixes by their previous signed state and the complete ordered list of truncated gain traces indexed by legal completion. Denials fix the entire state and add no gain. Every admitted successful continuation extends to a listed completion. Thus testing the live paths suffices for the horizon question.

The builder checks the independently computed [finite machine](../finite/data.json) on every receipt, history span, span of future receipts, intersection and final label. It also verifies pairwise shortest separation by comparing the labels with all allowed endings. [render.py](render.py) checks all 510 horizon/cell counts and the displayed values on all 440 prefix/completion incidences. It exercises the controls, verifies the bar scale and tests horizontal bounds at six viewport widths. The opening plate reproduces byte for byte in the tested Chromium environment. These are exact model computations. They establish no physical access to a past state, no empirical weights and no timing measurements.

Run in this folder with Python, Playwright and Chromium on `/usr/bin/chromium`.

```bash
set -eo pipefail
python3 -IB build.py | diff -u build.log -
python3 -IB render.py | diff -u render.log -
```

[Data log](build.log) · [Browser log](render.log) · [Template](page.html). Default runs compare the generated evidence without writing to the project.
