# 22 · Which offers can change the state?

[Interactive atlas](index.html) · [Full matrix](plate.png) · [Offer table](offers.csv) · [Controller rows](../rows.json) · [Earlier prefix bank](../../closure21/prefix.json) · [Terminal words](../../closure21/transfer/data.json)

There is one cell per **signed state and offered letter**. The blocks are successive ranges of IDs, reading down each block. The ID is a label assigned in first-appearance order. It carries no distance or rank. Each cell displays its next ID or a symbol for a held state. Blue-green cells change grade, yellow cells commit E without changing grade, and refusals carry a dash. A cross marks the subset of refusals that pass the local test but have no legal completion.

Choose a cell or a raw prefix. The receiver shows both the present and proposed record. Choose a different prefix from the same class to test a different history with identical answers. Applying an offer adds a successful or refused step to a local model path. The path starts at the root and the selected history supplies its initial sequence. It is a computation on the supplied finite table. It supplies no evidence of a physical commitment, schedule or chosen policy.

The counts above the matrix give every state the same **one count** per offer. Bars start at zero and reach a maximum of 85 states. The 425 cells have 116 successes, including 18 E commitments, and 309 refusals, including 10 dead ends. At prefix resolution there are 231 × 5 = 1,155 rows, 230 successes, 24 E commitments and 925 refusals, including 18 dead ends. The two denominators measure different finite sets. They estimate no frequencies. Counting and transitions are exact under the recorded premises.

## Trace and reproduction

In [rows.json](../rows.json), use `states[i].next[j]`, with offers A through E numbered from zero. For the selected prefix m, the previous [prefix bank](../../closure21/prefix.json) gives `actions[j][m]`, where null means refusal. A letter may pass the local guard and quota rules but create a word absent from every complete path. [build.py](build.py) recomputes those exclusions, constructs all signed suffix sets from the 44 terminal words, and cross-checks every prefix and offer, grade, sign, occupancy and name against both records. The source drawer gives hashes and index locations. In [offers.csv](offers.csv), `root` means the empty prefix.

The [browser test](render.py) compares all 425 cells, inspects all 1,155 raw transitions and the displayed current and next fields, tests control actions including denials, measures bar lengths and checks for overflow at five viewport widths. Pixel comparisons depend on the local font set and Chromium build. [Assembly log](build.log) · [Browser log](render.log).

Use Python 3.12 with Playwright and Chromium at `/usr/bin/chromium`. From this directory run

```bash
set -o pipefail
python3 -IB build.py | diff -u build.log -
python3 -IB render.py | diff -u render.log -
```

Use `--write` with each script in a disposable copy only to regenerate the files. The interactive view uses only embedded data. Following links to other reports or opening the CSV requires the accompanying files.
