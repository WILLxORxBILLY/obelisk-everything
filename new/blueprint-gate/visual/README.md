# Blueprint 22 · Read the gate step by step

[Offline explorer](index.html) · [Eight print plates](plates.pdf) · [Audit output](audit.log)

Open the HTML in a browser with scripting enabled. No server or external assets are required. The explorer contains the two pinned collections of instructions. Its JavaScript computes both suffixes, the target, any preparation, address histories and sign calculations from those instructions. The [native compiler](../gate.py) executes separately. No browser event supplies a clock, port, physical phase read or independent source to that program.

1. **[Bank](roles.svg)** opens at the refusal in E36. The evolving comparison at P6, P7 is 0 although the static port lookup is 1. Each dot marks a changed entry. The step number counts attempts. P7·4 denotes the fourth successful grade write at P7. The program's distinct version name for the refusal aliases that value.
2. **[Axes](chart.svg)** shows the installed five-axis graph and the current target. Select any request to see which spokes are active before the comparison. The right-hand table uses the same axis order on all nine rows.
3. **[Histories](pair.svg)** shows every successful insertion into actor order. The new inversions sum to 9 or 12. This independently checks the sign relative to grouped squares.
4. **[Words](signed.svg)** multiplies the target by the current actor on hits. The sign restored before undo comes from comparing the formal entry and exit. To validate the distinct native predictor the audit also recomputes its live comparison toggles on C, D, E.
5. **[Undo](restore.svg)** pairs opposite ends of setup and teardown. Choose **Restored** to fill the write totals. The numbers exclude sign correction, comparisons, refusals and storage.
6. **[Seeds](census.svg)** counts each of the 270 installations once. **Prep · E191** exhibits the change from 1 to 37 at P0. Try E248, E255 or U191. Only the three named E paths require the extra turn in these data. The ten fixed layouts are a separate replay control.
7. **[Boundary](shift.svg)** holds the standard axes and the fixed grade 128 at entry, then adds the selected common shift to every axis. The table stops at the first refusal. An identical sequence of comparison bits need not give the same grade history.
8. **[Map](map.svg)** separates supplied data, scheduled steps, live comparison, receipt, sign and undo. Click a dependency to highlight the associated limitation.

## Reproduction

Run `python3 -B check.py` here with Node available. Add `--browser` to test offline interactions, eight viewport widths (320–1440), text bounds, overlap, trajectories and the print edition in Chromium through Python Playwright. The latter requires a `chromium` executable. Use `--snapshots DIRECTORY` to retain sample desktop and mobile screenshots. Run `python3 -B build.py` to regenerate the edition. The HTML and SVG files reproduce exactly. The browser-rendered PDF has normalized dates but its bytes may depend on installed fonts and browser versions.

The expected results in [the joint receipt](../pins/nine-role-gate-results-20270101.json) are used only in [the independent test](check.js). The explorer itself reconstructs both schedules from [the 270 shortest paths](../pins/all-seeds-shortest-replay.json) and [the ten fixed installations](../pins/simultaneous-axis-replay.json). The graph, live grade and signed calculations appear in [trace.js](trace.js). Figure sizes, styles and browser checks build on the previous Blueprint 21 atlas.
